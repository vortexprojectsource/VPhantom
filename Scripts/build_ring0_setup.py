import sys, shutil, pathlib, struct, zipfile, subprocess, array

PROJ = pathlib.Path(__file__).resolve().parent.parent
ROOT = PROJ.parent
PF = PROJ / "ProgramFiles"
INST = PROJ / "Installer"
BUILD = PROJ / "VPhantomInstaller" / "build"

def recompute_checksum(p: pathlib.Path):
    b = bytearray(p.read_bytes())
    po = struct.unpack_from("<I", b, 0x3C)[0]
    magic = struct.unpack_from("<H", b, po + 24)[0]
    csum_off = po + 24 + 64
    dd_off = po + 24 + (112 if magic == 0x20B else 96)
    sec_rva, sec_sz = struct.unpack_from("<II", b, dd_off + 32)
    if sec_sz != 0:
        return None  # keep existing Authenticode signature intact
    b[csum_off:csum_off+4] = b"\x00\x00\x00\x00"
    if len(b) & 1:
        b.append(0)
    tot = 0
    for i in range(0, len(b), 4_194_304):
        arr = array.array("H")
        arr.frombytes(b[i:i+4_194_304])
        tot += sum(arr)
    while tot >> 16:
        tot = (tot & 0xFFFF) + (tot >> 16)
    csum = (tot & 0xFFFF) + len(b)
    struct.pack_into("<I", b, csum_off, csum)
    p.write_bytes(bytes(b[:p.stat().st_size]))
    return csum

shutil.copy2(BUILD / "VPhantomInstaller.exe", INST / "VPhantomInstaller.exe")
inst_cs = recompute_checksum(INST / "VPhantomInstaller.exe")
print(f"Copied VPhantomInstaller.exe to Installer\\ (csum=0x{inst_cs:08x})")

for p in sorted(PF.iterdir()):
    if p.is_file() and p.suffix.lower() in (".exe", ".dll"):
        cs = recompute_checksum(p)
        if cs is not None:
            print(f"  Recomputed PE checksum for unsigned {p.name}: 0x{cs:08x}")

# Rebuild PF.zip
pf_zip = INST / "PF.zip"
tmp_zip = INST / "PF.zip.tmp"
count = 0
with zipfile.ZipFile(tmp_zip, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=6) as zf:
    for p in sorted(PF.rglob("*")):
        if p.is_file():
            rel = p.relative_to(PF).as_posix()
            zf.write(p, rel)
            count += 1
if pf_zip.exists():
    pf_zip.unlink()
tmp_zip.rename(pf_zip)
print(f"Rebuilt {pf_zip} ({count} entries, {pf_zip.stat().st_size:,} bytes)")

out_setup = pathlib.Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else (ROOT / "VPhantom-Setup.exe")
cmd = [str(BUILD / "VPhantomPacker.exe"), str(INST / "VPhantomInstaller.exe"), str(PROJ), str(out_setup)]
print("Running:", " ".join(cmd))
res = subprocess.run(cmd, check=True, capture_output=True, text=True)
print(res.stdout)
print(f"Built {out_setup} ({out_setup.stat().st_size:,} bytes)")
