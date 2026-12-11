import pathlib
import re
import shutil
import struct
import time
import zlib

# Targets in HD-Player.exe
BLK0_KEY = (0xED9910, 0xED7E90, 0xDF3FF0)
BLK2_KEY = (0x14AE1A0, 0x14A6CF0, 0x10253B0)


def qt_hash(s: str) -> int:
    h = 0
    for ch in s:
        h = (h << 4) + ord(ch)
        h ^= (h & 0xF0000000) >> 23
        h &= 0x0FFFFFFF
    return h


def build_rcc_block(root_dir: pathlib.Path, mtime_ms: int | None = None):
    """Build (tree_bytes, name_bytes, data_bytes) in Qt6 RCC v3 format."""
    if mtime_ms is None:
        mtime_ms = int(time.time() * 1000)

    # Recursively scan directory into tree dicts
    def scan(d: pathlib.Path):
        children = []
        for entry in d.iterdir():
            name = entry.name
            if entry.is_dir():
                children.append(
                    {
                        "name": name,
                        "hash": qt_hash(name),
                        "is_dir": True,
                        "children": scan(entry),
                    }
                )
            else:
                children.append(
                    {
                        "name": name,
                        "hash": qt_hash(name),
                        "is_dir": False,
                        "raw": entry.read_bytes(),
                    }
                )
        # Qt QResource binary-searches children ordered by qt_hash, then name
        children.sort(key=lambda c: (c["hash"], c["name"]))
        return children

    root = {"name": "", "hash": 0, "is_dir": True, "children": scan(root_dir)}

    # Flatten tree in BFS order so each directory's children occupy a contiguous slice
    nodes = []
    queue = [root]
    root["idx"] = 0
    while queue:
        cur = queue.pop(0)
        nodes.append(cur)
        if cur["is_dir"] and cur["children"]:
            cur["first_child_idx"] = len(nodes) + len(queue)
            for c in cur["children"]:
                c["idx"] = len(nodes) + len(queue)
                queue.append(c)
        else:
            cur["first_child_idx"] = 0

    # Serialize qt_resource_name & qt_resource_data
    name_buf = bytearray()
    name_cache = {}

    def intern_name(name: str) -> int:
        if name in name_cache:
            return name_cache[name]
        off = len(name_buf)
        enc = name.encode("utf-16-be")
        name_buf.extend(struct.pack(">HI", len(name), qt_hash(name)))
        name_buf.extend(enc)
        name_cache[name] = off
        return off

    data_buf = bytearray()

    def write_data(raw: bytes) -> tuple[int, int]:
        off = len(data_buf)
        comp = zlib.compress(raw, 6)
        payload = struct.pack(">I", len(raw)) + comp
        if len(payload) < len(raw):
            data_buf.extend(struct.pack(">I", len(payload)))
            data_buf.extend(payload)
            return 1, off  # compressed
        else:
            data_buf.extend(struct.pack(">I", len(raw)))
            data_buf.extend(raw)
            return 0, off  # raw

    tree_buf = bytearray()
    for i, node in enumerate(nodes):
        n_off = 0 if i == 0 else intern_name(node["name"])
        if node["is_dir"]:
            cnt = len(node["children"])
            fst = node["first_child_idx"]
            tree_buf.extend(struct.pack(">IHIIQ", n_off, 0x02, cnt, fst, 0))
        else:
            fl, d_off = write_data(node["raw"])
            tree_buf.extend(struct.pack(">IHIIQ", n_off, fl, 1, d_off, mtime_ms))

    return bytes(tree_buf), bytes(name_buf), bytes(data_buf)


def verify_rcc_lookup(tree: bytes, name: bytes, data: bytes, path_str: str) -> bytes:
    """Exact replica of Qt6 QResourcePrivate binary search lookup."""
    parts = [p for p in path_str.strip("/").split("/") if p]
    node_idx = 0
    for part in parts:
        _, fl, cnt, fst, _ = struct.unpack_from(">IHIIQ", tree, node_idx * 22)
        assert fl & 2, f"Expected dir for {path_str}"
        h = qt_hash(part)
        lo, hi = fst, fst + cnt - 1
        found = -1
        while lo <= hi:
            mid = (lo + hi) // 2
            no, _, _, _, _ = struct.unpack_from(">IHIIQ", tree, mid * 22)
            slen, shash = struct.unpack_from(">HI", name, no)
            if shash == h:
                sname = name[no + 6 : no + 6 + slen * 2].decode("utf-16-be")
                if sname == part:
                    found = mid
                    break
                elif sname < part:
                    lo = mid + 1
                else:
                    hi = mid - 1
            elif shash < h:
                lo = mid + 1
            else:
                hi = mid - 1
        assert found >= 0, f"Binary search failed for segment {part!r} in {path_str}"
        node_idx = found
    _, fl, ctry_lang, doff, _ = struct.unpack_from(">IHIIQ", tree, node_idx * 22)
    assert not (fl & 2), f"{path_str} is a dir"
    sz = struct.unpack_from(">I", data, doff)[0]
    payload = data[doff + 4 : doff + 4 + sz]
    if fl & 1:
        payload = zlib.decompress(payload[4:])
    return payload


def align_up(v: int, a: int) -> int:
    return (v + a - 1) & ~(a - 1)


def compute_pe_checksum(buf: bytearray, csum_off: int) -> int:
    # Zero out checksum field during calculation
    buf[csum_off : csum_off + 4] = b"\x00\x00\x00\x00"
    total = 0
    n = len(buf)
    limit = n & ~1
    for i in range(0, limit, 2):
        total += buf[i] | (buf[i + 1] << 8)
        total = (total & 0xFFFF) + (total >> 16)
    if n & 1:
        total += buf[-1]
        total = (total & 0xFFFF) + (total >> 16)
    total = (total & 0xFFFF) + (total >> 16)
    return (total & 0xFFFF) + n


def inject_rcc_into_exe(src_exe: pathlib.Path, out_exe: pathlib.Path, mod_root: pathlib.Path):
    exe = bytearray(src_exe.read_bytes())
    e_lfanew = struct.unpack_from("<I", exe, 0x3C)[0]
    num_sec = struct.unpack_from("<H", exe, e_lfanew + 6)[0]
    opt_sz = struct.unpack_from("<H", exe, e_lfanew + 20)[0]
    opt_off = e_lfanew + 24
    sec_off = opt_off + opt_sz
    sec_align, file_align = struct.unpack_from("<II", exe, opt_off + 32)
    size_img, size_hdr = struct.unpack_from("<II", exe, opt_off + 56)

    sec_end = sec_off + num_sec * 40
    assert size_hdr - sec_end >= 40, f"Not enough PE header space ({size_hdr - sec_end} bytes)"

    sections = []
    for i in range(num_sec):
        s = exe[sec_off + i * 40 : sec_off + (i + 1) * 40]
        sname = s[:8].rstrip(b"\x00").decode("latin1")
        vsize, va, raw_sz, raw_off = struct.unpack_from("<IIII", s, 8)
        sections.append((sname, va, vsize, raw_off, raw_sz))

    def off_to_rva(off: int):
        for _, va, _, ro, rsz in sections:
            if ro <= off < ro + rsz:
                return va + (off - ro)
        return None

    def rva_to_off(rva: int):
        for _, va, vsz, ro, rsz in sections:
            if va <= rva < va + max(vsize if False else vsz, rsz):
                return ro + (rva - va)
        return None

    # Locate ALL RIP-relative LEA instructions in .text targeting blk_0 and blk_2 pointers
    text_va, text_raw, text_vsz = sections[0][1], sections[0][3], sections[0][2]
    code = exe[text_raw : text_raw + text_vsz]

    def find_leas_for_off(target_file_off: int) -> list[tuple[int, int]]:
        tgt_rva = off_to_rva(target_file_off)
        hits = []
        for m in re.finditer(rb"[\x48\x4c]\x8d[\x05\x0d\x15\x1d\x25\x2d\x35\x3d]", code):
            off = text_raw + m.start()
            rva = off_to_rva(off)
            if off + 7 > text_raw + text_vsz:
                continue
            disp = struct.unpack_from("<i", exe, off + 3)[0]
            if rva + 7 + disp == tgt_rva:
                hits.append((off, rva))
        return hits

    lea_targets = {
        "B0_tree": find_leas_for_off(BLK0_KEY[0]),
        "B0_name": find_leas_for_off(BLK0_KEY[1]),
        "B0_data": find_leas_for_off(BLK0_KEY[2]),
        "B2_tree": find_leas_for_off(BLK2_KEY[0]),
        "B2_name": find_leas_for_off(BLK2_KEY[1]),
        "B2_data": find_leas_for_off(BLK2_KEY[2]),
    }
    for label, hits in lea_targets.items():
        print(f"Found {len(hits)} LEA sites for {label}: {[hex(x[0]) for x in hits]}")
        assert len(hits) == 4, f"Expected 4 LEA hits for {label}, got {len(hits)}"

    # Build packed RCC blobs
    t0, n0, d0 = build_rcc_block(mod_root / "blk_0_ed9910")
    t2, n2, d2 = build_rcc_block(mod_root / "blk_2_14ae1a0")

    # Exhaustively verify every single resource file in blk_0 and blk_2 matches via Qt6 binary search
    def verify_all_files(root_dir: pathlib.Path, tree: bytes, name: bytes, data: bytes):
        count = 0
        for fp in root_dir.rglob("*"):
            if fp.is_file():
                rel = "/" + fp.relative_to(root_dir).as_posix()
                got = verify_rcc_lookup(tree, name, data, rel)
                assert got == fp.read_bytes(), f"Content mismatch for {rel}"
                count += 1
        return count

    c0 = verify_all_files(mod_root / "blk_0_ed9910", t0, n0, d0)
    c2 = verify_all_files(mod_root / "blk_2_14ae1a0", t2, n2, d2)
    print(f"Verified 100% Qt6 binary search round-trip: blk_0={c0} files, blk_2={c2} files")

    # Lay out .vpui section cleanly at end of PE
    _, last_va, last_vsz, last_ro, last_rsz = sections[-1]
    vpui_va = align_up(last_va + max(last_vsz, last_rsz), sec_align)
    # Pad exe to file_align if needed
    vpui_raw = align_up(len(exe), file_align)
    if vpui_raw > len(exe):
        exe.extend(b"\x00" * (vpui_raw - len(exe)))

    vpui_buf = bytearray()

    def append_aligned(blob: bytes) -> int:
        pad = (-len(vpui_buf)) & 15
        if pad:
            vpui_buf.extend(b"\x00" * pad)
        rva = vpui_va + len(vpui_buf)
        vpui_buf.extend(blob)
        return rva

    rva_t0 = append_aligned(t0)
    rva_n0 = append_aligned(n0)
    rva_d0 = append_aligned(d0)
    rva_t2 = append_aligned(t2)
    rva_n2 = append_aligned(n2)
    rva_d2 = append_aligned(d2)

    vpui_vsize = len(vpui_buf)
    vpui_rsize = align_up(vpui_vsize, file_align)
    if vpui_rsize > len(vpui_buf):
        vpui_buf.extend(b"\x00" * (vpui_rsize - len(vpui_buf)))
    exe.extend(vpui_buf)

    # Append .vpui section header (IMAGE_SCN_CNT_CODE | IMAGE_SCN_CNT_INITIALIZED_DATA | IMAGE_SCN_MEM_EXECUTE | IMAGE_SCN_MEM_READ)
    hdr = struct.pack(
        "<8sIIIIIIHHI",
        b".vpui\x00\x00\x00",
        vpui_vsize,
        vpui_va,
        vpui_rsize,
        vpui_raw,
        0,
        0,
        0,
        0,
        0x60000060,
    )
    exe[sec_end : sec_end + 40] = hdr
    struct.pack_into("<H", exe, e_lfanew + 6, num_sec + 1)
    new_size_img = align_up(vpui_va + vpui_vsize, sec_align)
    struct.pack_into("<I", exe, opt_off + 56, new_size_img)

    # Patch every LEA instruction in .text
    def patch_leas(hits, new_rva, label):
        for l_off, l_rva in hits:
            disp = new_rva - (l_rva + 7)
            assert -(1 << 31) <= disp < (1 << 31), f"disp overflow at 0x{l_off:x}"
            struct.pack_into("<i", exe, l_off + 3, disp)
        print(f"Patched {len(hits)} LEAs for {label} -> rva=0x{new_rva:x}")

    patch_leas(lea_targets["B0_tree"], rva_t0, "B0_tree")
    patch_leas(lea_targets["B0_name"], rva_n0, "B0_name")
    patch_leas(lea_targets["B0_data"], rva_d0, "B0_data")
    patch_leas(lea_targets["B2_tree"], rva_t2, "B2_tree")
    patch_leas(lea_targets["B2_name"], rva_n2, "B2_name")
    patch_leas(lea_targets["B2_data"], rva_d2, "B2_data")

    # Patch OpenServiceW dwDesiredAccess at 0x4cdb10 from GENERIC_READ|GENERIC_EXECUTE (0xA0000000)
    # to GENERIC_READ|SERVICE_START (0x80000010) so non-elevated Desktop launches work with AU SDDL.
    open_svc_seq = bytes.fromhex("41b8000000a0488bd0488bcfff1536398e00")
    assert exe[0x4cdb10 : 0x4cdb10 + len(open_svc_seq)] == open_svc_seq, "Unexpected OpenServiceW opcode"
    exe[0x4cdb10 : 0x4cdb10 + 6] = bytes.fromhex("41b810000080")
    print("Patched utlLoadDriver OpenServiceW access mask -> 0x80000010 (GENERIC_READ | SERVICE_START)")

    # Update PE checksum
    new_csum = compute_pe_checksum(exe, opt_off + 64)
    struct.pack_into("<I", exe, opt_off + 64, new_csum)

    out_exe.write_bytes(exe)
    print(f"Wrote {out_exe} ({len(exe)} bytes, .vpui va=0x{vpui_va:x} vsize=0x{vpui_vsize:x}, csum=0x{new_csum:08x})")


if __name__ == "__main__":
    orig_backup = pathlib.Path(r"C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148\scratch\HD-Player.exe.orig")
    proj_exe = pathlib.Path(r"c:\Users\vik\Documents\VPhantom Emulator\VPhantom Project\ProgramFiles\HD-Player.exe")
    if not orig_backup.exists():
        shutil.copy2(proj_exe, orig_backup)
        print(f"Saved clean backup to {orig_backup}")
    mod_root = pathlib.Path(r"C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148\scratch\hd_rcc_mod")
    test_exe = pathlib.Path(r"C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148\scratch\HD-Player.patched.exe")
    inject_rcc_into_exe(orig_backup, test_exe, mod_root)
