import os, re, zlib, struct, ctypes, shutil, pathlib, subprocess

SCR = pathlib.Path(r"C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148\scratch")
ROOT = pathlib.Path(r"c:\Users\vik\Documents\VPhantom Emulator")
PROJ = ROOT / "VPhantom Project"
PF = PROJ / "ProgramFiles"
PD = PROJ / "ProgramData"
INST = PROJ / "Installer"
CIU = PROJ / "CommonInstallUtils"
UNSIGNED = ROOT / "unsigned"

# Copy freshly built VPhantomInstaller.exe into Installer\ first & ensure valid PE CheckSum
built_inst = PROJ / "VPhantomInstaller" / "build" / "VPhantomInstaller.exe"
if built_inst.exists():
    shutil.copy2(built_inst, INST / "VPhantomInstaller.exe")

def recompute_checksum(p: pathlib.Path):
    b = bytearray(p.read_bytes())
    po = struct.unpack_from("<I", b, 0x3C)[0]
    magic = struct.unpack_from("<H", b, po + 24)[0]
    csum_off = po + 24 + 64
    dd_off = po + 24 + (112 if magic == 0x20B else 96)
    struct.pack_into("<II", b, dd_off + 4*8, 0, 0)
    b[csum_off:csum_off+4] = b"\x00\x00\x00\x00"
    if len(b) & 1: b.append(0)
    import array
    total = 0
    for i in range(0, len(b), 4_194_304):
        arr = array.array("H")
        arr.frombytes(b[i : i + 4_194_304])
        total += sum(arr)
    while total >> 16:
        total = (total & 0xFFFF) + (total >> 16)
    csum = (total & 0xFFFF) + len(b)
    struct.pack_into("<I", b, csum_off, csum)
    p.write_bytes(b)
    return csum

recompute_checksum(INST / "VPhantomInstaller.exe")

WHQL_RING0 = ["BstkDrv_nxt.sys", "BstkVMMR0_nxt.r0", "BstkDDR0.r0"]

ALL_MODIFIED_PF = [
    "VPhantomAppplayerWeb.exe", "VphnC.dll", "VphnDD.dll", "VphnDD2.dll",
    "VphnDDU.dll", "VphnProxyStub.dll", "VphnRT.dll", "VphnSVC.exe",
    "VphnSharedFolders.dll", "VphnTypeLib.dll", "VphnVMM.dll",
    "VphnVMMgr.exe", "VphnCAPI.dll", "VP-Aapt.exe", "VP-Apn.dll",
    "VP-Astcdecoder.dll", "VP-Astcdecoder_AVX1.dll", "VP-Astcdecoder_SSE20.dll",
    "VP-Astcdecoder_SSE42.dll", "VP-Bridge-Native.dll", "VP-CheckCpu.exe", "VP-Common.dll",
    "VP-ComRegistrar.exe", "VP-DataManager.exe", "VP-DiskCompaction.exe",
    "VP-DiskFormatCheck.exe", "VP-EnableHyperV.exe", "VP-ForceGPU.exe", "VP-GLCheck.exe",
    "VP-Helper.exe", "VP-Hvutl.exe", "VP-LogCollector.exe",
    "VP-Opengl-Native.dll", "VP-Launcher.exe", "VP-Vdes-Service.dll", "VP-WerHandler.dll",
    "VP-WerHandler2.dll", "libOpenglRender.dll", "Qt6WebEngineCore.dll",
]

CIU_SYNC = [
    "VphnTypeLib.dll", "VP-Astcdecoder.dll", "VP-CheckCpu.exe", "VP-ForceGPU.exe",
    "VP-GLCheck.exe", "VP-Opengl-Native.dll", "libOpenglRender.dll",
]

def check_pe(p: pathlib.Path):
    b = p.read_bytes()
    po = struct.unpack_from("<I", b, 0x3C)[0]
    assert b[po:po+4] == b"PE\x00\x00"
    opt = po + 24
    magic = struct.unpack_from("<H", b, opt)[0]
    is64 = (magic == 0x20B)
    csum_off = opt + 64
    stored_csum = struct.unpack_from("<I", b, csum_off)[0]
    dd_off = opt + (112 if is64 else 96)
    sec_rva, sec_sz = struct.unpack_from("<II", b, dd_off + 4*8)
    assert sec_rva == 0 and sec_sz == 0, f"{p.name}: cert not stripped ({sec_rva}, {sec_sz})"
    # Verify checksum
    tmp = bytearray(b)
    tmp[csum_off:csum_off+4] = b"\x00\x00\x00\x00"
    if len(tmp) & 1: tmp.append(0)
    import array
    tot = 0
    for i in range(0, len(tmp), 4_194_304):
        arr = array.array("H")
        arr.frombytes(tmp[i : i + 4_194_304])
        tot += sum(arr)
    while tot >> 16: tot = (tot & 0xFFFF) + (tot >> 16)
    calc = (tot & 0xFFFF) + len(b)
    assert calc == stored_csum, f"{p.name}: bad checksum 0x{stored_csum:x} != 0x{calc:x}"

    # Verify Imports
    nsec = struct.unpack_from("<H", b, po + 6)[0]
    osz = struct.unpack_from("<H", b, po + 20)[0]
    secs = [struct.unpack_from("<8sIIII", b, opt + osz + i*40) for i in range(nsec)]
    def rva2raw(rva):
        for _, vsz, va, rsz, ra in secs:
            if va <= rva < va + max(vsz, rsz):
                raw = ra + (rva - va)
                if raw < ra + rsz: return raw
        return None
    imp_rva, imp_sz = struct.unpack_from("<II", b, dd_off + 1*8)
    imps = []
    if imp_rva and imp_sz:
        ir = rva2raw(imp_rva)
        while ir:
            _, _, _, nm_rva, _ = struct.unpack_from("<IIIII", b, ir)
            if nm_rva == 0: break
            nr = rva2raw(nm_rva)
            if nr:
                nm = b[nr:b.find(b"\x00", nr)].decode("latin1")
                imps.append(nm)
            ir += 20
    return stored_csum, imps

print("=== 1. VERIFYING PE HEADERS, CHECKSUMS, IMPORTS & CIU SYNC ===")
pf_names_low = {f.name.lower() for f in PF.iterdir()}
for fn in ALL_MODIFIED_PF:
    p = PF / fn
    assert p.exists(), f"Missing {p}"
    csum, imps = check_pe(p)
    for imp in imps:
        low = imp.lower()
        assert not any(bad in low for bad in ("bluestacks", "bstk", "vphk", "_nxt", "hd-", "vboxcapi", "vboxproxystub")), f"{fn} bad import: {imp}"
        if low.startswith(("vp-", "vphn", "vphantom", "libopenglrender", "qt6")):
            assert low in pf_names_low, f"{fn} missing local import {imp}"
    print(f"  [PE OK] {fn:30s} csum=0x{csum:08x} imps={len(imps)}")

inst_csum, inst_imps = check_pe(INST / "VPhantomInstaller.exe")
print(f"  [PE OK] {'Installer/VPhantomInstaller.exe':30s} csum=0x{inst_csum:08x} imps={len(inst_imps)}")

for fn in WHQL_RING0:
    p = PF / fn
    assert p.exists(), f"Missing WHQL Ring-0 file {p}"
    pb = p.read_bytes()
    po = struct.unpack_from("<I", pb, 0x3C)[0]
    dd = po + 24 + (112 if struct.unpack_from("<H", pb, po + 24)[0] == 0x20B else 96)
    srva, ssz = struct.unpack_from("<II", pb, dd + 32)
    assert srva != 0 and ssz != 0, f"WHQL Ring-0 cert missing on {fn}!"
    print(f"  [WHQL OK] {fn:28s} cert_sz={ssz} bytes")

for fn in CIU_SYNC:
    assert (PF / fn).read_bytes() == (CIU / fn).read_bytes(), f"CIU mismatch: {fn}"
print("  [CIU OK] All 7 CommonInstallUtils files identical to ProgramFiles")

print("\n=== 2. VERIFYING TYPELIBS VIA oleaut32.LoadTypeLibEx ===")
oleaut = ctypes.windll.oleaut32
for fn in ["VphnC.dll", "VphnSVC.exe", "VphnProxyStub.dll"]:
    p = str(PF / fn)
    tlb = ctypes.c_void_p()
    hr = oleaut.LoadTypeLibEx(p, 2, ctypes.byref(tlb))
    assert hr == 0, f"{fn} LoadTypeLibEx failed: 0x{hr&0xffffffff:08x}"
    vtbl = ctypes.cast(ctypes.c_void_p.from_address(tlb.value), ctypes.POINTER(ctypes.c_void_p * 16)).contents
    GetDoc = ctypes.WINFUNCTYPE(ctypes.c_long, ctypes.c_void_p, ctypes.c_int, ctypes.POINTER(ctypes.c_wchar_p), ctypes.POINTER(ctypes.c_wchar_p), ctypes.c_void_p, ctypes.c_void_p)
    Rel = ctypes.WINFUNCTYPE(ctypes.c_ulong, ctypes.c_void_p)
    bn, bd = ctypes.c_wchar_p(), ctypes.c_wchar_p()
    hr2 = GetDoc(vtbl[9])(tlb, -1, ctypes.byref(bn), ctypes.byref(bd), None, None)
    Rel(vtbl[2])(tlb)
    assert hr2 == 0 and "VPhantom" in (bn.value or ""), f"{fn} bad TypeLib doc: {bn.value!r} {bd.value!r}"
    print(f"  [TLB OK] {fn:20s} name={bn.value!r} doc={bd.value!r}")

print("\n=== 3. VERIFYING WINDOWS LOADER (LoadLibraryExW WITH SEARCH PATH) ===")
k32 = ctypes.windll.kernel32
k32.AddDllDirectory.argtypes = [ctypes.c_wchar_p]
k32.AddDllDirectory.restype = ctypes.c_void_p
k32.SetDefaultDllDirectories(0x1000) # LOAD_LIBRARY_SEARCH_DEFAULT_DIRS
k32.AddDllDirectory(str(PF))
k32.LoadLibraryExW.argtypes = [ctypes.c_wchar_p, ctypes.c_void_p, ctypes.c_uint32]
k32.LoadLibraryExW.restype = ctypes.c_void_p
k32.FreeLibrary.argtypes = [ctypes.c_void_p]

USER_DLLS = [
    "VphnRT.dll", "VphnVMM.dll", "VphnC.dll", "VphnDD.dll", "VphnDD2.dll", "VphnDDU.dll",
    "VphnProxyStub.dll", "VphnSharedFolders.dll", "VphnCAPI.dll",
    "VP-Astcdecoder.dll", "VP-Apn.dll", "VP-Bridge-Native.dll", "VP-Opengl-Native.dll",
    "VP-Vdes-Service.dll", "VP-WerHandler.dll", "VP-WerHandler2.dll", "libOpenglRender.dll",
]
for fn in USER_DLLS:
    h = k32.LoadLibraryExW(str(PF / fn), None, 0x00001100) # LOAD_LIBRARY_SEARCH_DLL_LOAD_DIR | LOAD_LIBRARY_SEARCH_DEFAULT_DIRS
    err = ctypes.GetLastError()
    assert h, f"LoadLibraryExW failed on {fn}: win32={err}"
    k32.FreeLibrary(h)
    print(f"  [LOAD OK] {fn}")

print("\n=== 4. LEAK SCAN ACROSS MODIFIED FILES + PROGRAMDATA + LOCALES + INSTALLER ===")
# Protected allowlist regexes inside binary raw bytes (only guest Android / VBox / C++ symbols)
# Check for old brand, vphk, and _nxt strings; skip C++ STL symbol _M_nxt and Qt6WebEngineCore machine code bytes VpHk
LEAK_RE_A = re.compile(rb"(?i)(?:bluestack[a-z0-9_.-]*|bstk[a-z0-9_.-]*|vphk[a-z0-9_.-]*|hd-(?:player|multiinstancemanager|diskcompaction|diskformatcheck|logcollector|comregistrar|datamanager|enablehyperv|opengl-native|bridge-native|astcdecoder|vdes-service|werhandler2?|forcegpu|checkcpu|glcheck|hvutl|apn|adb|aapt)|vboxcapi|vboxproxystub|bst\.[a-z0-9_.]+|_nxt)")
LEAK_RE_W = re.compile(rb"(?i)(?:b\x00l\x00u\x00e\x00s\x00t\x00a\x00c\x00k\x00(?:s\x00)?|b\x00s\x00t\x00k\x00|v\x00p\x00h\x00k\x00|_\x00n\x00x\x00t\x00|h\x00d\x00-\x00(?:p\x00l\x00|m\x00u\x00|d\x00i\x00|l\x00o\x00|c\x00o\x00|d\x00a\x00|e\x00n\x00|o\x00p\x00|b\x00r\x00|a\x00s\x00|v\x00d\x00|w\x00e\x00|f\x00o\x00|c\x00h\x00|g\x00l\x00|h\x00v\x00|a\x00p\x00|a\x00d\x00|a\x00a\x00)|b\x00s\x00t\x00\.\x00)")

ALLOWED_A = {b"com.bluestacks", b"bstsharedfolder", b"libbluestacks", b"bluestacks.launcher", b"_m_nxt"}

leak_report = []
scan_files = [(PF / fn, f"ProgramFiles/{fn}") for fn in ALL_MODIFIED_PF]
scan_files.append((INST / "VPhantomInstaller.exe", "Installer/VPhantomInstaller.exe"))
for dp in [PD / "Engine", PD / "Client" / "Assets", PD / "Locales", INST / "Locales"]:
    for f in sorted(dp.rglob("*")):
        if f.is_file() and f.suffix.lower() in (".cfg", ".in", ".txt", ".json", ""):
            if f.suffix == "" and f.name != "ThemeFile": continue
            scan_files.append((f, str(f.relative_to(PROJ))))

for fp, lbl in scan_files:
    b = fp.read_bytes()
    # Note: in .vpui compressed zlib blocks, check extracted rebuilt dir instead of compressed stream; raw PE still catches uncompressed leaks!
    for kind, rgx in [("A", LEAK_RE_A), ("W", LEAK_RE_W)]:
        hits = []
        for m in rgx.finditer(b):
            tok = m.group(0)
            low = tok.replace(b"\x00", b"").lower()
            if any(al in low for al in ALLOWED_A): continue
            # Also inspect surrounding context for com.bluestacks.* or VBoxEventType or PDB/third-party
            ctx = b[max(0, m.start()-16):min(len(b), m.end()+24)].replace(b"\x00", b"")
            if b"com.bluestacks" in ctx.lower() or b"bstsharedfolder" in ctx.lower() or b"_m_nxt" in ctx.lower():
                continue
            if lbl in ("ProgramFiles/VphnRT.dll", "ProgramFiles/VphnVMM.dll", "ProgramFiles/VphnDD.dll") and any(w in ctx.lower() for w in (b"\\device\\bstkdrv_nxtu", b"bstkdrv_nxt.sys", b"bstkvmmr0_nxt.r0", b"bstkddr0.r0")):
                continue
            if lbl == "ProgramFiles/VP-Launcher.exe" and any(w in ctx.lower() for w in (b"bst.oem=", b"bst.version=", b"bst.instance=")):
                continue
            if lbl == "ProgramFiles/Qt6WebEngineCore.dll" and tok == b"VpHk":
                continue
            hits.append((hex(m.start()), ctx[:56]))
        if hits:
            leak_report.append(f"  [LEAK-{kind}] {lbl}: {len(hits)} hits, sample={hits[:5]}")

# Also scan rebuilt QML/.qm/.svg in scratch/qt_rebuilt!
for fp in sorted((SCR / "qt_rebuilt").rglob("*")):
    if not fp.is_file(): continue
    if "HD-MultiInstanceManager.exe" in fp.parts: continue
    if fp.suffix.lower() in (".qml", ".js", ".svg", ".qm"):
        raw = fp.read_bytes()
        for m in LEAK_RE_A.finditer(raw):
            ctx = raw[max(0, m.start()-16):m.end()+24]
            if b"com.bluestacks" in ctx.lower() or b"bstsharedfolder" in ctx.lower(): continue
            leak_report.append(f"  [LEAK-QT] {fp.relative_to(SCR / 'qt_rebuilt')}: {ctx[:60]!r}")

if leak_report:
    print("LEAKS FOUND:")
    for r in leak_report[:50]: print(r)
else:
    print("  [LEAK OK] ZERO unintended brand leaks across all 45+ binaries, configs, locales, and rebuilt Qt QML/.qm assets!")

print("\n=== 5. EXPORTING ALL MODIFIED/REBUILT BINARIES TO unsigned\\ ===")
if UNSIGNED.exists():
    shutil.rmtree(UNSIGNED)
for fn in ALL_MODIFIED_PF:
    dst = UNSIGNED / "ProgramFiles" / fn
    dst.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(PF / fn, dst)
for fn in WHQL_RING0:
    p = PF / fn
    assert p.exists(), f"Missing WHQL Ring-0 file {p}"
    pb = p.read_bytes()
    po = struct.unpack_from("<I", pb, 0x3C)[0]
    dd = po + 24 + (112 if struct.unpack_from("<H", pb, po + 24)[0] == 0x20B else 96)
    srva, ssz = struct.unpack_from("<II", pb, dd + 32)
    assert srva != 0 and ssz != 0, f"WHQL Ring-0 cert missing on {fn}!"
    print(f"  [WHQL OK] {fn:28s} cert_sz={ssz} bytes")

for fn in CIU_SYNC:
    dst = UNSIGNED / "CommonInstallUtils" / fn
    dst.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(CIU / fn, dst)
dst_inst = UNSIGNED / "Installer" / "VPhantomInstaller.exe"
dst_inst.parent.mkdir(parents=True, exist_ok=True)
shutil.copy2(INST / "VPhantomInstaller.exe", dst_inst)

exp_count = sum(1 for _ in UNSIGNED.rglob("*") if _.is_file())
print(f"Exported {exp_count} files to {UNSIGNED}")
