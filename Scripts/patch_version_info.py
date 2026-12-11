import pathlib
import shutil
import struct
import subprocess
import sys

def pad4(n: int) -> int:
    return (n + 3) & ~3


def parse_node(buf: bytes, off: int):
    wLength, wValueLength, wType = struct.unpack_from("<HHH", buf, off)
    # key is UTF-16LE null terminated starting at off + 6
    end_k = off + 6
    while buf[end_k : end_k + 2] != b"\x00\x00":
        end_k += 2
    key = buf[off + 6 : end_k].decode("utf-16-le")
    val_off = pad4(end_k + 2)
    val_byte_len = wValueLength * (2 if wType == 1 else 1)
    if key == "VS_VERSION_INFO":
        val_byte_len = wValueLength  # VS_FIXEDFILEINFO size in bytes (52)
    val = buf[val_off : val_off + val_byte_len]
    child_off = pad4(val_off + val_byte_len)
    children = []
    node_end = off + wLength
    cur = child_off
    while cur < node_end and key in ("VS_VERSION_INFO", "StringFileInfo", "040904b0", "000004b0", "040904E4", "VarFileInfo"):
        if cur + 6 > node_end:
            break
        c_len = struct.unpack_from("<H", buf, cur)[0]
        if c_len < 6:
            break
        children.append(parse_node(buf, cur))
        cur = pad4(cur + c_len)
    return {"key": key, "wType": wType, "wValueLength": wValueLength, "val": val, "children": children}


def build_node(node: dict) -> bytes:
    key_bytes = node["key"].encode("utf-16-le") + b"\x00\x00"
    hdr_and_key = bytearray(6) + bytearray(key_bytes)
    while (len(hdr_and_key)) % 4 != 0:
        hdr_and_key.append(0)
    val_bytes = node["val"]
    out = bytearray(hdr_and_key)
    out.extend(val_bytes)
    if node["children"]:
        while len(out) % 4 != 0:
            out.append(0)
        for idx, ch in enumerate(node["children"]):
            if idx > 0:
                while len(out) % 4 != 0:
                    out.append(0)
            out.extend(build_node(ch))
    wLength = len(out)
    struct.pack_into("<HHH", out, 0, wLength, node["wValueLength"], node["wType"])
    return bytes(out)


def rewrite_tree(node: dict, updates: dict):
    k = node["key"]
    if k in updates and node["wType"] == 1:
        new_str = updates[k]
        raw = new_str.encode("utf-16-le") + b"\x00\x00"
        node["val"] = raw
        node["wValueLength"] = len(new_str) + 1
    for ch in node["children"]:
        rewrite_tree(ch, updates)


def patch_pe_version(exe_path: pathlib.Path, updates: dict):
    data = bytearray(exe_path.read_bytes())
    sig = "VS_VERSION_INFO".encode("utf-16-le") + b"\x00\x00"
    idx = data.find(sig)
    assert idx != -1, f"No VS_VERSION_INFO in {exe_path}"
    start = idx - 6
    orig_wlen = struct.unpack_from("<H", data, start)[0]
    root = parse_node(bytes(data), start)
    rewrite_tree(root, updates)
    rebuilt = build_node(root)
    assert len(rebuilt) <= orig_wlen, f"{exe_path.name}: rebuilt {len(rebuilt)} > orig {orig_wlen}"
    # Preserve RT_VERSION section slack untouched beyond rebuilt; zero-pad remainder
    data[start : start + orig_wlen] = rebuilt + b"\x00" * (orig_wlen - len(rebuilt))
    # Recalc PE checksum if present
    e_lfanew = struct.unpack_from("<I", data, 0x3C)[0]
    csum_off = e_lfanew + 24 + 64
    struct.pack_into("<I", data, csum_off, 0)
    # Wait: leave checksum 0 or recalc properly; standard checksum:
    from pack_rcc_pe import compute_pe_checksum
    struct.pack_into("<I", data, csum_off, compute_pe_checksum(data, csum_off))
    exe_path.write_bytes(data)


DESCRIPTIONS = {
    "HD-Player.exe": "VPhantom",
    "HD-MultiInstanceManager.exe": "VPhantom Multi-Instance Manager",
    "BstkSVC.exe": "VPhantom Hypervisor Service",
    "BstkVMMgr.exe": "VPhantom VM Manager Tool",
    "BlueStacksHelper.exe": "VPhantom Helper",
    "BlueStacksAppplayerWeb.exe": "VPhantom Web Host",
    "BlueStacksUninstaller.exe": "VPhantom Uninstaller",
    "HD-ComRegistrar.exe": "VPhantom COM Utility",
    "HD-DataManager.exe": "VPhantom Storage Utility",
    "HD-DiskCompaction.exe": "VPhantom Disk Compactor",
    "HD-DiskFormatCheck.exe": "VPhantom Disk Verifier",
    "HD-EnableHyperV.exe": "VPhantom Hyper-V Tool",
    "HD-GLCheck.exe": "VPhantom Graphics Probe",
    "HD-Hvutl.exe": "VPhantom Hypervisor Tool",
    "HD-LogCollector.exe": "VPhantom Diagnostics",
}

if __name__ == "__main__":
    scratch = pathlib.Path(r"C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148\scratch")
    orig_dir = pathlib.Path(r"c:\Users\vik\Documents\VPhantom Emulator\Extracted BlueStacks\ProgramFiles")
    pf_dir = pathlib.Path(r"c:\Users\vik\Documents\VPhantom Emulator\VPhantom Project\ProgramFiles")
    inst_dir = pathlib.Path(r"C:\Users\vik\AppData\Local\Programs\VPhantom\Engine")

    sys.path.insert(0, str(scratch))
    subprocess.run(["taskkill", "/F", "/IM", "HD-Player.exe"], capture_output=True)
    subprocess.run(["taskkill", "/F", "/IM", "HD-MultiInstanceManager.exe"], capture_output=True)

    # First ensure clean .orig backups have patched VersionInfo BEFORE pack_rcc_pe.py reads them!
    for base_exe in ["HD-Player.exe", "HD-MultiInstanceManager.exe"]:
        orig_file = scratch / f"{base_exe}.orig"
        # Restore pristine from Extracted BlueStacks first so edits stay idempotent
        shutil.copy2(orig_dir / base_exe, orig_file)
        patch_pe_version(orig_file, {
            "CompanyName": "VPhantom Project",
            "LegalCopyright": "Copyright 2025-2026 VPhantom Project",
            "ProductName": "VPhantom",
            "FileDescription": DESCRIPTIONS[base_exe],
            "InternalName": "VPhantom",
        })
        print(f"Patched base {orig_file.name}: FileDescription={DESCRIPTIONS[base_exe]!r}")

    # Patch all standalone tools in both VPhantom Project/ProgramFiles & installed Engine
    for exe_name, desc in DESCRIPTIONS.items():
        if exe_name in ("HD-Player.exe", "HD-MultiInstanceManager.exe"):
            continue
        src = orig_dir / exe_name
        if not src.exists():
            continue
        for dst_root in (pf_dir, inst_dir):
            dst = dst_root / exe_name
            shutil.copy2(src, dst)
            patch_pe_version(dst, {
                "CompanyName": "VPhantom Project",
                "LegalCopyright": "Copyright 2025-2026 VPhantom Project",
                "ProductName": "VPhantom",
                "FileDescription": desc,
            })
        print(f"Patched {exe_name}: {desc!r}")
