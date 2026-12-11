import pathlib
import re
import shutil
import struct
import sys

sys.path.insert(0, str(pathlib.Path(__file__).parent))
from pack_rcc_pe import align_up, build_rcc_block, compute_pe_checksum, verify_rcc_lookup

MIM_BLK0_KEY = (0x1C6D80, 0x1C64E0, 0x16A210)
MIM_BLK2_KEY = (0x388FF0, 0x387830, 0x312020)


def inject_mim_rcc(src_exe: pathlib.Path, out_exe: pathlib.Path, mod_root: pathlib.Path):
    exe = bytearray(src_exe.read_bytes())
    e_lfanew = struct.unpack_from("<I", exe, 0x3C)[0]
    num_sec = struct.unpack_from("<H", exe, e_lfanew + 6)[0]
    opt_sz = struct.unpack_from("<H", exe, e_lfanew + 20)[0]
    opt_off = e_lfanew + 24
    sec_off = opt_off + opt_sz
    sec_align, file_align = struct.unpack_from("<II", exe, opt_off + 32)
    size_img, size_hdr = struct.unpack_from("<II", exe, opt_off + 56)

    sec_end = sec_off + num_sec * 40
    assert size_hdr - sec_end >= 40, f"Insufficient PE header room ({size_hdr - sec_end})"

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

    text_va, text_raw, text_vsz = sections[0][1], sections[0][3], sections[0][2]
    code = exe[text_raw : text_raw + text_vsz]

    def find_leas_for_off(target_file_off: int):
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
        "B0_tree": find_leas_for_off(MIM_BLK0_KEY[0]),
        "B0_name": find_leas_for_off(MIM_BLK0_KEY[1]),
        "B0_data": find_leas_for_off(MIM_BLK0_KEY[2]),
        "B2_tree": find_leas_for_off(MIM_BLK2_KEY[0]),
        "B2_name": find_leas_for_off(MIM_BLK2_KEY[1]),
        "B2_data": find_leas_for_off(MIM_BLK2_KEY[2]),
    }
    for label, hits in lea_targets.items():
        print(f"MIM Found {len(hits)} LEA sites for {label}: {[hex(x[0]) for x in hits]}")
        assert len(hits) == 4, f"Expected 4 LEA hits for {label}, got {len(hits)}"

    t0, n0, d0 = build_rcc_block(mod_root / "blk_0_1c6d80")
    t2, n2, d2 = build_rcc_block(mod_root / "blk_2_388ff0")

    def verify_all(root_dir: pathlib.Path, tree: bytes, name: bytes, data: bytes):
        cnt = 0
        for fp in root_dir.rglob("*"):
            if fp.is_file():
                rel = "/" + fp.relative_to(root_dir).as_posix()
                got = verify_rcc_lookup(tree, name, data, rel)
                assert got == fp.read_bytes(), f"Mismatch {rel}"
                cnt += 1
        return cnt

    c0 = verify_all(mod_root / "blk_0_1c6d80", t0, n0, d0)
    c2 = verify_all(mod_root / "blk_2_388ff0", t2, n2, d2)
    print(f"Verified MIM Qt6 binary search round-trip: blk_0={c0} files, blk_2={c2} files")

    _, last_va, last_vsz, last_ro, last_rsz = sections[-1]
    vpui_va = align_up(last_va + max(last_vsz, last_rsz), sec_align)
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
    rva_vph_title = append_aligned(b"VPhantom\x00")

    vpui_vsize = len(vpui_buf)
    vpui_rsize = align_up(vpui_vsize, file_align)
    if vpui_rsize > len(vpui_buf):
        vpui_buf.extend(b"\x00" * (vpui_rsize - len(vpui_buf)))
    exe.extend(vpui_buf)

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
        0x40000040,
    )
    exe[sec_end : sec_end + 40] = hdr
    struct.pack_into("<H", exe, e_lfanew + 6, num_sec + 1)
    struct.pack_into("<I", exe, opt_off + 56, align_up(vpui_va + vpui_vsize, sec_align))

    def patch_leas(hits, new_rva, label):
        for l_off, l_rva in hits:
            disp = new_rva - (l_rva + 7)
            struct.pack_into("<i", exe, l_off + 3, disp)
        print(f"MIM Patched {len(hits)} LEAs for {label} -> rva=0x{new_rva:x}")

    patch_leas(lea_targets["B0_tree"], rva_t0, "B0_tree")
    patch_leas(lea_targets["B0_name"], rva_n0, "B0_name")
    patch_leas(lea_targets["B0_data"], rva_d0, "B0_data")
    patch_leas(lea_targets["B2_tree"], rva_t2, "B2_tree")
    patch_leas(lea_targets["B2_name"], rva_n2, "B2_name")
    patch_leas(lea_targets["B2_data"], rva_d2, "B2_data")

    # Patch MIM native HWND title ("BlueStacks" + " Multi Instance Manager" -> "VPhantom Instance Studio")
    t_va, t_ra = sections[0][1], sections[0][3]
    lea_off = 0x55587
    assert exe[lea_off : lea_off + 3] == b"\x48\x8d\x15", "Unexpected MIM title lea bytes"
    lea_next_rva = t_va + (lea_off + 7 - t_ra)
    struct.pack_into("<i", exe, lea_off + 3, rva_vph_title - lea_next_rva)
    mim_suffix_off = exe.find(b" Multi Instance Manager\x00")
    assert mim_suffix_off != -1, "Missing MIM title suffix"
    exe[mim_suffix_off : mim_suffix_off + 24] = b" Instance Studio\x00".ljust(24, b"\x00")
    print(f"Patched MIM native HWND title -> VPhantom Instance Studio")

    text_replacements = [
        (b"BlueStacks multi-instance manager\x00", b"VPhantom Instance Studio\x00"),
        (b"Starting BlueStacks, please wait.\x00", b"Initializing VPhantom...\x00"),
        (b"Unfortunately, BlueStacks could not create an instance.\x00", b"Unable to create new VPhantom instance.\x00"),
        (b"To use BlueStacks 5, please disable Hyper-V first.\x00", b"Disable Windows Hyper-V to launch VPhantom.\x00"),
        (b"Please do not launch BlueStacks until this process is complete.\x00", b"Wait for VPhantom setup to finish.\x00"),
        (b"Cannot start BlueStacks. Please send a problem report.\x00", b"Unable to start VPhantom runtime.\x00"),
    ]
    for old_b, new_b in text_replacements:
        assert len(new_b) <= len(old_b)
        pos = exe.find(old_b)
        while pos >= 0:
            exe[pos : pos + len(old_b)] = new_b.ljust(len(old_b), b"\x00")
            pos = exe.find(old_b, pos + len(old_b))

    new_csum = compute_pe_checksum(exe, opt_off + 64)
    struct.pack_into("<I", exe, opt_off + 64, new_csum)
    out_exe.write_bytes(exe)
    print(f"Wrote {out_exe} ({len(exe)} bytes, .vpui va=0x{vpui_va:x} csum=0x{new_csum:08x})")


if __name__ == "__main__":
    orig = pathlib.Path(r"C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148\scratch\HD-MultiInstanceManager.exe.orig")
    proj = pathlib.Path(r"c:\Users\vik\Documents\VPhantom Emulator\VPhantom Project\ProgramFiles\HD-MultiInstanceManager.exe")
    if not orig.exists():
        shutil.copy2(proj, orig)
    mod = pathlib.Path(r"C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148\scratch\mim_rcc_mod")
    out = pathlib.Path(r"C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148\scratch\HD-MultiInstanceManager.patched.exe")
    inject_mim_rcc(orig, out, mod)
