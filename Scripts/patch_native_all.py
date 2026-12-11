import os, re, sys, zlib, time, ctypes, shutil, struct, pathlib, capstone
from ctypes import wintypes

SCR = pathlib.Path(r"C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148\scratch")
ROOT = pathlib.Path(r"c:\Users\vik\Documents\VPhantom Emulator")
PROJ = ROOT / "VPhantom Project"
PF = PROJ / "ProgramFiles"
PD = PROJ / "ProgramData"
INST = PROJ / "Installer"
CIU = PROJ / "CommonInstallUtils"
DOTNET_SRC = SCR / "dotnet_rebuilt"
ORIG_BAK = SCR / "orig_backup" / "ProgramFiles"

md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64)
md.detail = True

# Protected substrings that must NEVER be broken
PROTECTED = [
    "BstSharedFolder",
    "com.bluestacks",
    "in_bst_",
    "bst_texture",
    "bstaudio",
    "bstcamera",
    "bstvmsg",
    "bstserial",
    "bstpgaipc",
    "bstdevices",
    "\\Device\\BstkDrv_nxtU",
    "BstkDrv_nxt.sys",
    "BstkVMMR0_nxt.r0",
    "BstkDDR0.r0",
]

# Replacement rules (longest-first ordering!)
PAIRS = [
    ("bluestacks.com", "vphantom.local"),
    ("BlueStacks.com", "vphantom.local"),
    ("BluestacksSetup", "VPhantomSetup"),
    ("BlueStacksSetup", "VPhantomSetup"),
    ("BlueStacksAppplayerWeb", "VPhantomAppplayerWeb"),
    ("BlueStacksServices", "VPhantomServices"),
    ("BlueStacksInstaller", "VPhantomInstaller"),
    ("BlueStacksUninstaller", "VPhantomUninstaller"),
    ("BlueStacks Hypervisor_nxt", "VPhantom Hypervisor"),
    ("BlueStacksDrv_nxt", "VPhantomDrv"),
    ("bluestacksdrv_nxt", "vphantomdrv"),
    ("BlueStacksHelper_nxt", "VP-Helper"),
    ("BlueStacksHelper", "VP-Helper"),
    ("BlueStacksMultiInstanceManager", "VP-Launcher"),
    ("BlueStacks_nxt", "VPhantom"),
    ("BlueStacks 5", "VPhantom"),
    ("BlueStacks X", "VPhantom X"),
    ("BlueStack Systems, Inc.", "VPhantom Systems"),
    ("Bluestacks Systems.", "VPhantom Systems."),
    ("Bluestacks Systems", "VPhantom Systems"),
    ("Bluestack System Inc.", "VPhantom Systems"),
    ("BlueStack Systems", "VPhantom Systems"),
    ("Bluestack Hypervisor", "VPhantom Hypervisor"),
    ("Bluestacks Interface", "VPhantom Interface"),
    ("Bluestacks Support Driver", "VPhantom Support Driver"),
    ("Bluestacks COM Proxy Stub", "VPhantom COM Proxy Stub"),
    ("LIBID_BlueStacks", "LIBID_VPhantom01"),
    ("BlueStacks", "VPhantom"),
    ("Bluestacks", "VPhantom"),
    ("BlueStack", "VPhantom"),
    ("Bluestack", "VPhantom"),
    ("bluestacks", "vphantom"),
    ("bluestack", "vphantom"),
    ("BLUESTACKS", "VPHANTOM"),
    ("BLUESTACK", "VPHANTOM"),
    ("HD-Player", "VP-Launcher"),
    ("HD-MultiInstanceManager", "VP-Launcher"),
    ("HD-DiskCompaction", "VP-DiskCompaction"),
    ("HD-DiskFormatCheck", "VP-DiskFormatCheck"),
    ("HD-LogCollector", "VP-LogCollector"),
    ("HD-ComRegistrar", "VP-ComRegistrar"),
    ("HD-DataManager", "VP-DataManager"),
    ("HD-EnableHyperV", "VP-EnableHyperV"),
    ("HD-Opengl-Native", "VP-Opengl-Native"),
    ("HD-Bridge-Native", "VP-Bridge-Native"),
    ("HD-Astcdecoder", "VP-Astcdecoder"),
    ("HD-Vdes-Service", "VP-Vdes-Service"),
    ("HD-WerHandler2", "VP-WerHandler2"),
    ("HD-WerHandler", "VP-WerHandler"),
    ("HD-ForceGPU", "VP-ForceGPU"),
    ("HD-CheckCpu", "VP-CheckCpu"),
    ("HD-GLCheck", "VP-GLCheck"),
    ("HD-GlCheck", "VP-GLCheck"),
    ("HD-Hvutl", "VP-Hvutl"),
    ("HD-Apn", "VP-Apn"),
    ("HD-Adb", "VP-Adb"),
    ("HD-Aapt", "VP-Aapt"),
    ("VBoxCAPI", "VphnCAPI"),
    ("VBoxProxyStub", "VphnProxyStub"),
    ("Android.bstk.in", "Android.vphn.in"),
    (".bstk-prev", ".vphn-prev"),
    (".bstk", ".vphn"),
    ("BstkDrv_nxtU", "VphnDrvU"),
    ("BstkDrv_nxt", "VphnDrv"),
    ("BstkVMMR0_nxt", "VphnVMMR0"),
    ("_Locknxt", "_Lock"),
    ("_nxt.sys", ".sys"),
    ("_nxt.r0", ".r0"),
    ("_nxt", ""),
    ("nxt_cn", "vph_cn"),
    ("Bstk", "Vphn"),
    ("bstk", "vphn"),
    ("BSTK", "VPHN"),
    ("bst.bluestacks_", "vph.vphantom_"),
    ("bst.instance.", "vph.instance."),
    ("bst.", "vph."),
    ("bst_", "vph_"),
    ("Bst_", "VPh_"),
]

FILE_RENAMES = {
    "BlueStacksAppplayerWeb.exe": "VPhantomAppplayerWeb.exe",
    "BstkC.dll": "VphnC.dll",
    "BstkDD.dll": "VphnDD.dll",
    "BstkDD2.dll": "VphnDD2.dll",
    "BstkDDU.dll": "VphnDDU.dll",
    "BstkProxyStub.dll": "VphnProxyStub.dll",
    "BstkRT.dll": "VphnRT.dll",
    "BstkSVC.exe": "VphnSVC.exe",
    "BstkSharedFolders.dll": "VphnSharedFolders.dll",
    "BstkTypeLib.dll": "VphnTypeLib.dll",
    "BstkVMM.dll": "VphnVMM.dll",
    "BstkVMMgr.exe": "VphnVMMgr.exe",
    "VBoxCAPI.dll": "VphnCAPI.dll",
    "HD-Aapt.exe": "VP-Aapt.exe",
    "HD-Apn.dll": "VP-Apn.dll",
    "HD-Astcdecoder.dll": "VP-Astcdecoder.dll",
    "HD-Astcdecoder_AVX1.dll": "VP-Astcdecoder_AVX1.dll",
    "HD-Astcdecoder_SSE20.dll": "VP-Astcdecoder_SSE20.dll",
    "HD-Astcdecoder_SSE42.dll": "VP-Astcdecoder_SSE42.dll",
    "HD-Bridge-Native.dll": "VP-Bridge-Native.dll",
    "HD-CheckCpu.exe": "VP-CheckCpu.exe",
    "HD-Common.dll": "VP-Common.dll",
    "HD-ComRegistrar.exe": "VP-ComRegistrar.exe",
    "HD-DataManager.exe": "VP-DataManager.exe",
    "HD-DiskCompaction.exe": "VP-DiskCompaction.exe",
    "HD-DiskFormatCheck.exe": "VP-DiskFormatCheck.exe",
    "HD-EnableHyperV.exe": "VP-EnableHyperV.exe",
    "HD-ForceGPU.exe": "VP-ForceGPU.exe",
    "HD-GLCheck.exe": "VP-GLCheck.exe",
    "HD-Hvutl.exe": "VP-Hvutl.exe",
    "HD-LogCollector.exe": "VP-LogCollector.exe",
    "HD-Opengl-Native.dll": "VP-Opengl-Native.dll",
    "HD-Player.exe": "VP-Launcher.exe",
    "HD-Vdes-Service.dll": "VP-Vdes-Service.dll",
    "HD-WerHandler.dll": "VP-WerHandler.dll",
    "HD-WerHandler2.dll": "VP-WerHandler2.dll",
    "BlueStacksHelper.exe": "VP-Helper.exe",
}

def apply_pairs_safe(s: str, skip_com_check=True) -> str:
    # Mask protected tokens temporarily using placeholders so substrings around them still transform cleanly
    if any(p in s for p in ("in_bst_", "bst_texture")):
        # GLSL shader attribute/uniform names
        return s
    # Keep "vbox" exact hypervisor mode string untouched
    if s.lower() == "vbox":
        return s
    # Keep MSFT Typelib VirtualBox internal enum/coclass names (handled separately, not matched by PAIRS anyway)
    masks = {}
    out = s
    for idx, p in enumerate(PROTECTED):
        if p in out:
            tok = f"\x01PROT{idx}\x02"
            masks[tok] = p
            out = out.replace(p, tok)
    for a, b in PAIRS:
        if a in out:
            out = out.replace(a, b)
    for tok, p in masks.items():
        out = out.replace(tok, p)
    return out

# --- PE Utilities ---
def align_up(v: int, a: int) -> int:
    return (v + a - 1) & ~(a - 1)

def parse_pe_info(b: bytearray):
    pe = struct.unpack_from("<I", b, 0x3C)[0]
    mach, nsec = struct.unpack_from("<HH", b, pe + 4)
    opt_sz = struct.unpack_from("<H", b, pe + 20)[0]
    opt_off = pe + 24
    magic = struct.unpack_from("<H", b, opt_off)[0]
    is64 = (magic == 0x20B)
    sec_align, file_align = struct.unpack_from("<II", b, opt_off + 32)
    size_img, size_hdr, csum = struct.unpack_from("<III", b, opt_off + 56)
    dd_off = opt_off + (112 if is64 else 96)
    sec_off = opt_off + opt_sz
    secs = []
    for i in range(nsec):
        so = sec_off + i * 40
        nm = b[so:so+8].rstrip(b"\x00").decode("latin1")
        vsz, va, rsz, ra = struct.unpack_from("<IIII", b, so + 8)
        chars = struct.unpack_from("<I", b, so + 36)[0]
        secs.append({"idx": i, "so": so, "name": nm, "vsz": vsz, "va": va, "rsz": rsz, "ra": ra, "chars": chars})
    return {"pe": pe, "nsec": nsec, "opt_off": opt_off, "is64": is64, "sec_align": sec_align,
            "file_align": file_align, "size_img": size_img, "size_hdr": size_hdr, "csum_off": opt_off + 64,
            "dd_off": dd_off, "sec_off": sec_off, "secs": secs}

def raw_to_rva(secs, off):
    for s in secs:
        if s["ra"] <= off < s["ra"] + s["rsz"]:
            return s["va"] + (off - s["ra"])
    return None

def rva_to_raw(secs, rva):
    for s in secs:
        if s["va"] <= rva < s["va"] + max(s["vsz"], s["rsz"]):
            raw = s["ra"] + (rva - s["va"])
            if raw < s["ra"] + s["rsz"]:
                return raw
    return None

def strip_cert_and_checksum(b: bytearray) -> bytearray:
    info = parse_pe_info(b)
    cert_dd = info["dd_off"] + 4 * 8
    cert_off, cert_sz = struct.unpack_from("<II", b, cert_dd)
    if cert_off and cert_sz:
        struct.pack_into("<II", b, cert_dd, 0, 0)
        # Only truncate if cert sits at end of image
        max_raw_end = max((s["ra"] + s["rsz"] for s in info["secs"]), default=len(b))
        if cert_off >= max_raw_end and cert_off + cert_sz == len(b):
            b = b[:cert_off]
    # Recompute PE CheckSum (skip checksum field at csum_off)
    csum_off = info["csum_off"]
    b[csum_off:csum_off+4] = b"\x00\x00\x00\x00"
    if len(b) & 1:
        b.append(0)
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
    return b

ICON_TARGET_FILES = {
    "BlueStacksAppplayerWeb.exe", "BstkSVC.exe", "BstkVMMgr.exe",
    "HD-Aapt.exe", "HD-CheckCpu.exe", "HD-DiskCompaction.exe", "HD-DiskFormatCheck.exe",
    "HD-ForceGPU.exe", "HD-GLCheck.exe", "HD-Hvutl.exe",
    "HD-Opengl-Native.dll", "HD-Player.exe", "HD-Vdes-Service.dll", "libOpenglRender.dll",
    "VP-Common.dll", "VP-ComRegistrar.exe", "VP-DataManager.exe", "VP-EnableHyperV.exe",
    "VP-LogCollector.exe", "VP-Helper.exe",
}

def replace_pe_icon_file(fp: pathlib.Path, ico_path: pathlib.Path):
    k32 = ctypes.WinDLL("kernel32", use_last_error=True)
    k32.LoadLibraryExW.argtypes = [wintypes.LPCWSTR, wintypes.HANDLE, wintypes.DWORD]
    k32.LoadLibraryExW.restype = wintypes.HMODULE
    k32.FreeLibrary.argtypes = [wintypes.HMODULE]
    k32.BeginUpdateResourceW.argtypes = [wintypes.LPCWSTR, wintypes.BOOL]
    k32.BeginUpdateResourceW.restype = wintypes.HANDLE
    k32.UpdateResourceW.argtypes = [wintypes.HANDLE, ctypes.c_void_p, ctypes.c_void_p, wintypes.WORD, ctypes.c_void_p, wintypes.DWORD]
    k32.UpdateResourceW.restype = wintypes.BOOL
    k32.EndUpdateResourceW.argtypes = [wintypes.HANDLE, wintypes.BOOL]
    k32.EndUpdateResourceW.restype = wintypes.BOOL
    ENUMNAME = ctypes.WINFUNCTYPE(wintypes.BOOL, wintypes.HMODULE, ctypes.c_void_p, ctypes.c_void_p, ctypes.c_void_p)
    ENUMLANG = ctypes.WINFUNCTYPE(wintypes.BOOL, wintypes.HMODULE, ctypes.c_void_p, ctypes.c_void_p, wintypes.WORD, ctypes.c_void_p)
    k32.EnumResourceNamesW.argtypes = [wintypes.HMODULE, ctypes.c_void_p, ENUMNAME, ctypes.c_void_p]
    k32.EnumResourceLanguagesW.argtypes = [wintypes.HMODULE, ctypes.c_void_p, ctypes.c_void_p, ENUMLANG, ctypes.c_void_p]

    hm = k32.LoadLibraryExW(str(fp), None, 2)
    assert hm, f"LoadLibraryExW failed on {fp}"
    grp_info, icon_info = [], []
    def enum_res(rt, ol):
        def on_n(h, t, n, lp):
            ls = []
            def on_l(h2, t2, n2, l, lp2): ls.append(l); return True
            fl = ENUMLANG(on_l)
            k32.EnumResourceLanguagesW(h, t, n, fl, 0)
            nm = n if n < 0x10000 else ctypes.wstring_at(n)
            ol.append((nm, ls))
            return True
        fn_cb = ENUMNAME(on_n)
        k32.EnumResourceNamesW(hm, rt, fn_cb, 0)
    enum_res(14, grp_info)
    enum_res(3, icon_info)
    k32.FreeLibrary(hm)
    if not grp_info:
        grp_info = [(1, [1033])]

    ico_b = ico_path.read_bytes()
    cnt = struct.unpack("<H", ico_b[4:6])[0]
    grp = bytearray(ico_b[:6])
    items = []
    for idx in range(cnt):
        bW, bH, bCC, bRes, wP, wB, dwB, dwO = struct.unpack("<BBBBHHII", ico_b[6 + idx * 16 : 6 + (idx + 1) * 16])
        grp.extend(struct.pack("<BBBBHHIH", bW, bH, bCC, bRes, wP, wB, dwB, idx + 1))
        items.append((idx + 1, ico_b[dwO : dwO + dwB]))

    hu = k32.BeginUpdateResourceW(str(fp), False)
    assert hu, f"BeginUpdateResourceW failed on {fp}"
    for oid, ols in icon_info:
        arg = ctypes.c_void_p(oid) if isinstance(oid, int) else ctypes.cast(ctypes.c_wchar_p(oid), ctypes.c_void_p)
        for l in ols:
            k32.UpdateResourceW(hu, ctypes.c_void_p(3), arg, l, None, 0)
    for gn, gl in grp_info[:1]:
        lang = gl[0] if gl else 1033
        nm_arg = ctypes.c_void_p(gn) if isinstance(gn, int) else ctypes.cast(ctypes.c_wchar_p(gn), ctypes.c_void_p)
        bg = (ctypes.c_ubyte * len(grp))(*grp)
        assert k32.UpdateResourceW(hu, ctypes.c_void_p(14), nm_arg, lang, bg, len(grp))
        for iid, ib in items:
            bi = (ctypes.c_ubyte * len(ib))(*ib)
            assert k32.UpdateResourceW(hu, ctypes.c_void_p(3), ctypes.c_void_p(iid), lang, bi, len(ib))
    assert k32.EndUpdateResourceW(hu, False), f"EndUpdateResourceW failed on {fp}: {ctypes.get_last_error()}"

# --- Qt .qm & .rcc Builders ---
QM_MAGIC = bytes.fromhex("3cb86418caef9c95cd211cbf60a1bddd")

def qm_elf_hash(b: bytes) -> int:
    h = 0
    for c in b:
        h = (h << 4) + c
        g = h & 0xF0000000
        if g:
            h ^= g >> 24
        h &= ~g
        h &= 0xFFFFFFFF
    return 1 if h == 0 else h

def rebuild_qm_bytes(orig: bytes) -> bytes:
    assert orig[:16] == QM_MAGIC
    pos = 16
    secs = []
    sec_map = {}
    while pos < len(orig):
        tag = orig[pos]; slen = struct.unpack_from(">I", orig, pos+1)[0]
        body = orig[pos+5 : pos+5+slen]
        secs.append((tag, body))
        sec_map[tag] = body
        pos += 5 + slen

    msgs = sec_map[0x69]
    mp = 0
    new_msgs = bytearray()
    hash_entries = []
    while mp < len(msgs):
        entry_off = len(new_msgs)
        src_val = b""
        while mp < len(msgs):
            sub = msgs[mp]; mp += 1
            if sub == 1:
                new_msgs.append(1)
                break
            elif sub == 5:
                v = msgs[mp:mp+4]; mp += 4
                new_msgs.append(5); new_msgs.extend(v)
            else:
                ln = struct.unpack_from(">I", msgs, mp)[0]; mp += 4
                val = msgs[mp:mp+ln]; mp += ln
                if sub == 3:  # translation UTF-16BE
                    s = val.decode("utf-16-be", "replace")
                    ns = apply_pairs_safe(s)
                    val = ns.encode("utf-16-be")
                elif sub == 6:  # source UTF-8 with trailing NUL
                    has_nul = val.endswith(b"\x00")
                    s = (val[:-1] if has_nul else val).decode("utf-8", "replace")
                    ns = apply_pairs_safe(s)
                    val = ns.encode("utf-8") + (b"\x00" if has_nul else b"")
                    src_val = val
                elif sub == 7:  # context
                    has_nul = val.endswith(b"\x00")
                    s = (val[:-1] if has_nul else val).decode("utf-8", "replace")
                    ns = apply_pairs_safe(s)
                    val = ns.encode("utf-8") + (b"\x00" if has_nul else b"")
                new_msgs.append(sub)
                new_msgs.extend(struct.pack(">I", len(val)))
                new_msgs.extend(val)
        h = qm_elf_hash(src_val)
        hash_entries.append((h, entry_off))

    hash_entries.sort(key=lambda x: (x[0], x[1]))
    new_hashes = b"".join(struct.pack(">II", h, off) for h, off in hash_entries)
    out = bytearray(QM_MAGIC)
    for tag, body in secs:
        if tag == 0x42: body = new_hashes
        elif tag == 0x69: body = bytes(new_msgs)
        out.append(tag)
        out.extend(struct.pack(">I", len(body)))
        out.extend(body)
    return bytes(out)

def qt_rcc_hash(s: str) -> int:
    h = 0
    for ch in s:
        h = (h << 4) + ord(ch)
        h ^= (h & 0xF0000000) >> 23
        h &= 0x0FFFFFFF
    return h

def build_rcc_block(root_dir: pathlib.Path, mtime_ms: int = 1765000000000):
    def scan(d: pathlib.Path):
        children = []
        for entry in d.iterdir():
            nm = entry.name
            if entry.is_dir():
                children.append({"name": nm, "hash": qt_rcc_hash(nm), "is_dir": True, "children": scan(entry)})
            else:
                children.append({"name": nm, "hash": qt_rcc_hash(nm), "is_dir": False, "raw": entry.read_bytes()})
        children.sort(key=lambda c: (c["hash"], c["name"]))
        return children
    root = {"name": "", "hash": 0, "is_dir": True, "children": scan(root_dir)}
    nodes = []; q = [root]; root["idx"] = 0
    while q:
        cur = q.pop(0); nodes.append(cur)
        if cur["is_dir"] and cur["children"]:
            cur["first"] = len(nodes) + len(q)
            for c in cur["children"]:
                c["idx"] = len(nodes) + len(q)
                q.append(c)
        else:
            cur["first"] = 0
    nb = bytearray(); nc = {}
    def intern(nm: str) -> int:
        if nm in nc: return nc[nm]
        o = len(nb); nc[nm] = o
        nb.extend(struct.pack(">HI", len(nm), qt_rcc_hash(nm)))
        nb.extend(nm.encode("utf-16-be"))
        return o
    db = bytearray()
    def wdata(raw: bytes):
        o = len(db)
        comp = zlib.compress(raw, 6)
        pay = struct.pack(">I", len(raw)) + comp
        if len(pay) < len(raw):
            db.extend(struct.pack(">I", len(pay))); db.extend(pay)
            return 1, o
        db.extend(struct.pack(">I", len(raw))); db.extend(raw)
        return 0, o
    tb = bytearray()
    for i, node in enumerate(nodes):
        no = 0 if i == 0 else intern(node["name"])
        if node["is_dir"]:
            tb.extend(struct.pack(">IHIIQ", no, 0x02, len(node["children"]), node["first"], 0))
        else:
            fl, do = wdata(node["raw"])
            tb.extend(struct.pack(">IHIIQ", no, fl, 1, do, mtime_ms))
    return bytes(tb), bytes(nb), bytes(db)

def verify_rcc_lookup(tree: bytes, name: bytes, data: bytes, path_str: str) -> bytes:
    parts = [p for p in path_str.strip("/").split("/") if p]
    idx = 0
    for part in parts:
        _, fl, cnt, fst, _ = struct.unpack_from(">IHIIQ", tree, idx * 22)
        assert fl & 2
        h = qt_rcc_hash(part)
        lo, hi = fst, fst + cnt - 1
        found = -1
        while lo <= hi:
            mid = (lo + hi) // 2
            no = struct.unpack_from(">I", tree, mid * 22)[0]
            sl, sh = struct.unpack_from(">HI", name, no)
            if sh == h:
                sn = name[no + 6 : no + 6 + sl * 2].decode("utf-16-be")
                if sn == part: found = mid; break
                elif sn < part: lo = mid + 1
                else: hi = mid - 1
            elif sh < h: lo = mid + 1
            else: hi = mid - 1
        assert found >= 0, f"RCC lookup failed {part!r} in {path_str}"
        idx = found
    _, fl, _, doff, _ = struct.unpack_from(">IHIIQ", tree, idx * 22)
    sz = struct.unpack_from(">I", data, doff)[0]
    pay = data[doff + 4 : doff + 4 + sz]
    return zlib.decompress(pay[4:]) if (fl & 1) else pay

# --- Step 2A: Prepare transformed Qt RCC trees + inject into 4 Qt EXEs ---
QT_RCC_SPECS = {
    "HD-Player.exe": [
        ("blk0", 0x1a16a00, 0x1a17520, 0x1a18a80, False),
        ("blk1", 0x1025220, 0x1025000, 0xeda650,  True),
        ("blk2", 0x1a75dd0, 0x1a79a30, 0x1a81390, False),
    ],
    "HD-MultiInstanceManager.exe": [
        ("blk0", 0x426800, 0x426d40, 0x4275e0, False),
        ("blk1", 0x311e90, 0x311c70, 0x1c72c0, True),
        ("blk2", 0x45cd60, 0x45db20, 0x45f560, False),
    ],
    "HD-DiskCompaction.exe": [
        ("blk0", 0x13d660, 0x13d320, 0xf44e0,  True),
        ("blk1", 0x2884f0, 0x2882d0, 0x13d920, True),
        ("blk2", 0x289f00, 0x289cb0, 0x288680, True),
    ],
    "HD-DiskFormatCheck.exe": [
        ("blk0", 0x141d90, 0x141a50, 0xf8b80,  True),
        ("blk1", 0x28cc20, 0x28ca00, 0x142050, True),
        ("blk2", 0x28ed20, 0x28ea40, 0x28cdb0, True),
    ],
}

# Dead unreferenced pre-vpui .rdata RCC blocks in HD-Player.exe and HD-MultiInstanceManager.exe
DEAD_RDATA_RCC = {
    "HD-Player.exe": [
        (0xED9910, 0xED7E90, 0xDF3FF0),
        (0x14AE1A0, 0x14A6CF0, 0x10253B0),
    ],
    "HD-MultiInstanceManager.exe": [
        (0x1C6D80, 0x1C64E0, 0x16A210),
        (0x388FF0, 0x387830, 0x312020),
    ],
}

def transform_qt_tree(exe_name: str):
    src_dir = SCR / "qt_extract" / exe_name
    dst_dir = SCR / "qt_rebuilt" / exe_name
    if dst_dir.exists(): shutil.rmtree(dst_dir)
    shutil.copytree(src_dir, dst_dir)

    # blk0: QML/JS text files
    for p in list((dst_dir / "blk0").rglob("*")):
        if not p.is_file(): continue
        if p.suffix.lower() in (".qml", ".js", ".txt", ".json"):
            s = p.read_text(encoding="utf-8", errors="replace")
            ns = apply_pairs_safe(s)
            # Also clean leftover sweep_qml_branding vphantom.gg -> vphantom.local? Keep both clean, unify brand IDs in QML!
            ns = ns.replace("iBlueStacksXRow", "iVPhantomXRow")
            ns = ns.replace("iBlueStacksXBtn", "iVPhantomXBtn")
            ns = ns.replace("iBlueStacksWebsite", "iVPhantomWebsite")
            ns = ns.replace("pBlueStacksStoreWindow", "pVPhantomStoreWindow")
            ns = ns.replace("fOpenBlueStacksStoreWindow", "fOpenVPhantomStoreWindow")
            ns = ns.replace("iEnableBluestacks", "iEnableVPhantom")
            ns = ns.replace("runBlueStacksServicesNotificationManager", "runVPhantomServicesNotificationManager")
            if ns != s:
                p.write_text(ns, encoding="utf-8")

    # blk1: 17 .qm files
    for p in sorted((dst_dir / "blk1").rglob("*.qm")):
        p.write_bytes(rebuild_qm_bytes(p.read_bytes()))

    # blk2: UiThemeObject.qml + BlueStacks*.svg / BlueStacksMIM.png filenames + content
    for p in sorted((dst_dir / "blk2").rglob("*")):
        if not p.is_file(): continue
        if p.suffix.lower() in (".qml", ".js", ".svg"):
            s = p.read_text(encoding="utf-8", errors="replace")
            ns = apply_pairs_safe(s)
            if ns != s:
                p.write_text(ns, encoding="utf-8")
        # Rename BlueStacks* asset files -> VPhantom*
        new_name = apply_pairs_safe(p.name)
        if new_name != p.name:
            p.rename(p.with_name(new_name))
    return dst_dir

def rcc_bounds(b: bytearray, t: int, n: int, d: int):
    max_t = 0; max_n = 0; max_d = 0
    q = [0]
    while q:
        idx = q.pop(0)
        max_t = max(max_t, (idx+1)*22)
        o = t + idx*22
        no, fl = struct.unpack_from(">IH", b, o)
        if idx > 0:
            nl = struct.unpack_from(">H", b, n + no)[0]
            max_n = max(max_n, no + 6 + nl*2)
        if fl & 2:
            cnt, fst = struct.unpack_from(">II", b, o+6)
            for k in range(cnt): q.append(fst+k)
        else:
            do = struct.unpack_from(">I", b, o+10)[0]
            sz = struct.unpack_from(">I", b, d + do)[0]
            max_d = max(max_d, do + 4 + sz)
    return (t, t + max_t), (n, n + max_n), (d, d + max_d)

def collect_qt_leas(fn: str, b: bytearray):
    specs = QT_RCC_SPECS[fn]
    info = parse_pe_info(b)
    secs = info["secs"]
    tsec = secs[0]
    code = b[tsec["ra"]:tsec["ra"]+tsec["rsz"]]
    def find_leas(target_off):
        trva = raw_to_rva(secs, target_off)
        hits = []
        for m in re.finditer(rb"[\x48\x4c]\x8d[\x05\x0d\x15\x1d\x25\x2d\x35\x3d]", code):
            p = tsec["ra"] + m.start()
            if p + 7 > tsec["ra"] + tsec["rsz"]: continue
            disp = struct.unpack_from("<i", b, p + 3)[0]
            if tsec["va"] + m.start() + 7 + disp == trva:
                hits.append(p)
        return hits

    lea_map = {}
    zero_ranges = []
    for bname, toff, noff, doff, zero_old in specs:
        th = find_leas(toff); nh = find_leas(noff); dh = find_leas(doff)
        assert len(th) >= 2 and len(nh) >= 2 and len(dh) >= 2, f"{fn} {bname} LEAs: {len(th)},{len(nh)},{len(dh)}"
        lea_map[bname] = (th, nh, dh)
        if zero_old:
            zero_ranges.extend(rcc_bounds(b, toff, noff, doff))
    for dt, dn, dd in DEAD_RDATA_RCC.get(fn, []):
        zero_ranges.extend(rcc_bounds(b, dt, dn, dd))
    return lea_map, zero_ranges

def inject_qt_rcc_and_dmp(fn: str, b: bytearray, pre_qt=None) -> bytearray:
    dst_dir = transform_qt_tree(fn)
    specs = QT_RCC_SPECS[fn]
    if pre_qt is None:
        lea_map, zero_ranges = collect_qt_leas(fn, b)
    else:
        lea_map, zero_ranges = pre_qt
    info = parse_pe_info(b)
    secs = info["secs"]

    # Build packed blocks & verify lookup
    vpui = bytearray()
    def app16(blob: bytes) -> int:
        pad = (-len(vpui)) & 15
        if pad: vpui.extend(b"\x00" * pad)
        rel = len(vpui)
        vpui.extend(blob)
        return rel

    has_vpui = (secs[-1]["name"] == ".vpui")
    if has_vpui:
        vpui_sec = secs[-1]
        vpui_va = vpui_sec["va"]
        vpui_ra = vpui_sec["ra"]
        b = bytearray(b[:vpui_ra])  # strip old .vpui cleanly
    else:
        assert info["size_hdr"] - (info["sec_off"] + info["nsec"]*40) >= 40, f"{fn}: no section header room"
        last = secs[-1]
        vpui_va = align_up(last["va"] + max(last["vsz"], last["rsz"]), info["sec_align"])
        vpui_ra = align_up(len(b), info["file_align"])
        if vpui_ra > len(b):
            b.extend(b"\x00" * (vpui_ra - len(b)))

    for bname, _, _, _, _ in specs:
        t_bytes, n_bytes, d_bytes = build_rcc_block(dst_dir / bname)
        for fp in (dst_dir / bname).rglob("*"):
            if fp.is_file():
                rel_p = "/" + fp.relative_to(dst_dir / bname).as_posix()
                assert verify_rcc_lookup(t_bytes, n_bytes, d_bytes, rel_p) == fp.read_bytes(), f"Verify failed {rel_p}"
        t_rva = vpui_va + app16(t_bytes)
        n_rva = vpui_va + app16(n_bytes)
        d_rva = vpui_va + app16(d_bytes)
        th, nh, dh = lea_map[bname]
        for hits, new_rva in [(th, t_rva), (nh, n_rva), (dh, d_rva)]:
            for p in hits:
                irva = raw_to_rva(secs, p)
                struct.pack_into("<i", b, p + 3, new_rva - (irva + 7))

    # Relocate HD-Player.exe tight .dmp format string (0xde8600 -> .vpui) and 0x14b53b5 QMetaObject
    if fn == "HD-Player.exe":
        dmp_new = b"VP-Launcher.exe_%04d-%02d-%02d_%02d-%02d-%02d.dmp\x00"
        dmp_rva = vpui_va + app16(dmp_new)
        old_dmp_rva = raw_to_rva(secs, 0xde8600)
        p_lea = 0x10694b
        irva = raw_to_rva(secs, p_lea)
        assert irva + 7 + struct.unpack_from("<i", b, p_lea + 3)[0] == old_dmp_rva
        struct.pack_into("<i", b, p_lea + 3, dmp_rva - (irva + 7))
        b[0xde8600 : 0xde8600 + 48] = b"\x00" * 48

        # QMetaObject stringdata length & string for runBlueStacksServicesNotificationManager
        assert b[0x14b53b5 : 0x14b53b5 + 40] == b"runBlueStacksServicesNotificationManager"
        assert struct.unpack_from("<I", b, 0x14b3fb4)[0] == 40
        new_slot = b"runVPhantomServicesNotificationManager"
        b[0x14b53b5 : 0x14b53b5 + 40] = new_slot + b"\x00\x00"
        struct.pack_into("<I", b, 0x14b3fb4, len(new_slot))

        # Relocate executable 0x1000-byte keymap/vault/startup code stub from orig .vpui (0x1e5fc00..0x1e60c00)
        pad_4k = (-len(vpui)) & 0xfff
        if pad_4k:
            vpui.extend(b"\x00" * pad_4k)
        stub_new_rva = vpui_va + len(vpui)
        OLD_STUB_RVA, OLD_STUB_END = 0x1e5fc00, 0x1e60c00
        delta = stub_new_rva - OLD_STUB_RVA
        orig_hdr_player = (ORIG_BAK / "HD-Player.exe").read_bytes()
        stub = bytearray(orig_hdr_player[0x1e3f600 : 0x1e40600])
        assert stub[:32] == b"VPhantom#KMM2026!VaultKey$9x4Qm!"
        for crva in (0x39459e, 0x3c1ac5, 0x3c1b0b, 0x3c3270, 0x3c37b5, 0xc810d9):
            cra = rva_to_raw(secs, crva)
            assert b[cra] in (0xe8, 0xe9), f"Unexpected opcode @0x{crva:x}: 0x{b[cra]:02x}"
            orig_d = struct.unpack_from("<i", b, cra + 1)[0]
            assert OLD_STUB_RVA <= crva + 5 + orig_d < OLD_STUB_END, f"Bad caller @0x{crva:x}"
            struct.pack_into("<i", b, cra + 1, orig_d + delta)
        reloc_cnt = 0
        for s0, s1 in ((0x20, 0x701), (0x800, 0xa02)):
            insns = list(md.disasm(bytes(stub[s0:s1]), OLD_STUB_RVA + s0))
            assert insns and (insns[-1].address + insns[-1].size) == OLD_STUB_RVA + s1, f"Partial disasm in stub 0x{s0:x}..0x{s1:x}"
            for ins in insns:
                off_s = ins.address - OLD_STUB_RVA
                for op in ins.operands:
                    if op.type == capstone.x86.X86_OP_IMM and ins.mnemonic.startswith(("j", "call")):
                        if not (OLD_STUB_RVA <= op.imm < OLD_STUB_END):
                            orig_d = struct.unpack_from("<i", stub, off_s + ins.size - 4)[0]
                            assert ins.address + ins.size + orig_d == op.imm
                            struct.pack_into("<i", stub, off_s + ins.size - 4, orig_d - delta)
                            reloc_cnt += 1
                    elif op.type == capstone.x86.X86_OP_MEM and op.mem.base == capstone.x86.X86_REG_RIP:
                        tgt = ins.address + ins.size + op.mem.disp
                        if not (OLD_STUB_RVA <= tgt < OLD_STUB_END):
                            doff = ins.disp_offset
                            assert ins.disp_size == 4 and struct.unpack_from("<i", stub, off_s + doff)[0] == op.mem.disp
                            struct.pack_into("<i", stub, off_s + doff, op.mem.disp - delta)
                            reloc_cnt += 1
        vpui.extend(stub)
        print(f"  [VP-CAVE] Relocated 0x1000 code stub 0x{OLD_STUB_RVA:x}->0x{stub_new_rva:x} (delta=+0x{delta:x}, {reloc_cnt} refs)")

        # Bridge plrGetPropsHcall guest properties back from vph.* -> bst.* (for Android /boot/bstsetconf.sh)
        bst_dot_rva = vpui_va + app16(b"bst.\x00")
        pad_g = (-len(vpui)) & 15
        if pad_g:
            vpui.extend(b"\x00" * pad_g)
        gstub_rva = vpui_va + len(vpui)
        gstub = bytearray(bytes.fromhex("534883ec204889cb"))
        gstub += b"\xe8" + struct.pack("<i", 0x10100 - (gstub_rva + len(gstub) + 5))
        gstub += bytes.fromhex("48837b1004721b4889d948837b18107203488b0b81397670682e7506c7016273742e4889d84883c4205bc3")
        vpui.extend(gstub)
        off_call = rva_to_raw(secs, 0x205198)
        assert b[off_call : off_call + 5] == bytes.fromhex("e863afe0ff")
        struct.pack_into("<i", b, off_call + 1, gstub_rva - 0x20519d)
        off_lea = rva_to_raw(secs, 0x205599)
        assert b[off_lea : off_lea + 3] == bytes.fromhex("4c8d05")
        struct.pack_into("<i", b, off_lea + 3, bst_dot_rva - 0x2055a0)
        for tr_rva, old_tr, new_tr in (
            (0x14c3d98, b"vph.oem=\x00", b"bst.oem=\x00"),
            (0x14c3da8, b"vph.version=\x00", b"bst.version=\x00"),
            (0x14c3db8, b"vph.instance=\x00", b"bst.instance=\x00"),
        ):
            off_tr = rva_to_raw(secs, tr_rva)
            assert b[off_tr : off_tr + len(old_tr)] == old_tr, f"Unexpected trailer @0x{tr_rva:x}: {b[off_tr:off_tr+len(old_tr)]!r}"
            b[off_tr : off_tr + len(new_tr)] = new_tr
        print(f"  [GUEST-PROPS] Bridged plrGetPropsHcall vph.* -> bst.* (gstub=0x{gstub_rva:x}, bst.=0x{bst_dot_rva:x})")

    # Zero old .rdata RCC/QM blobs
    for z0, z1 in zero_ranges:
        b[z0:z1] = b"\x00" * (z1 - z0)

    # Finalize .vpui section & headers
    vpui_vsz = len(vpui)
    vpui_rsz = align_up(vpui_vsz, info["file_align"])
    if vpui_rsz > len(vpui):
        vpui.extend(b"\x00" * (vpui_rsz - len(vpui)))
    b.extend(vpui)

    if has_vpui:
        so = info["sec_off"] + (info["nsec"] - 1) * 40
    else:
        so = info["sec_off"] + info["nsec"] * 40
        struct.pack_into("<H", b, info["pe"] + 6, info["nsec"] + 1)
    vpui_chars = 0x60000060 if fn == "HD-Player.exe" else 0x40000040
    b[so:so+40] = struct.pack("<8sIIIIIIHHI", b".vpui\x00\x00\x00", vpui_vsz, vpui_va, vpui_rsz, vpui_ra, 0, 0, 0, 0, vpui_chars)
    new_simg = align_up(vpui_va + vpui_vsz, info["sec_align"])
    struct.pack_into("<I", b, info["opt_off"] + 56, new_simg)
    print(f"  [Qt-RCC] {fn}: packed blk0/1/2 into .vpui (vsz=0x{vpui_vsz:x}, new_SizeOfImage=0x{new_simg:x})")
    return b

# --- Step 2B: VS_VERSION_INFO parser & serializer ---
def parse_ver_node(buf: bytes, off: int):
    wLen, wValLen, wType = struct.unpack_from("<HHH", buf, off)
    end = off + wLen
    p = off + 6
    k_end = buf.find(b"\x00\x00", p)
    while (k_end - p) % 2: k_end = buf.find(b"\x00\x00", k_end + 1)
    key = buf[p:k_end].decode("utf-16-le")
    p = align_up(k_end + 2, 4)
    val = b""
    if wValLen > 0:
        vbytes = wValLen if wType == 0 else wValLen * 2
        val = buf[p : p + vbytes]
        p = align_up(p + vbytes, 4)
    children = []
    while p < end:
        p = align_up(p, 4)
        if p >= end: break
        ch, ch_end = parse_ver_node(buf, p)
        children.append(ch)
        p = ch_end
    return {"key": key, "type": wType, "val": val, "children": children}, end

def build_ver_node(node) -> bytes:
    key_b = node["key"].encode("utf-16-le") + b"\x00\x00"
    val = node["val"]
    wType = node["type"]
    if wType == 1 and val:
        wValLen = len(val) // 2
    else:
        wValLen = len(val)
    body = bytearray()
    body.extend(key_b)
    if val or node["children"]:
        while (6 + len(body)) % 4: body.append(0)
    if val:
        body.extend(val)
    for idx, ch in enumerate(node["children"]):
        while (6 + len(body)) % 4: body.append(0)
        body.extend(build_ver_node(ch))
    wLen = 6 + len(body)
    return struct.pack("<HHH", wLen, wValLen, wType) + bytes(body)

def transform_ver_node(node):
    if node["type"] == 1 and node["val"]:
        s = node["val"].decode("utf-16-le", "replace").rstrip("\x00")
        ns = apply_pairs_safe(s)
        # Also map VBoxRT / VBoxVMM in InternalName/OriginalFilename
        if node["key"] in ("InternalName", "OriginalFilename", "OriginalFileName", "FileDescription", "ProductName"):
            ns = ns.replace("VBoxRT", "VphnRT").replace("VBoxVMM", "VphnVMM")
        node["val"] = ns.encode("utf-16-le") + b"\x00\x00"
    for ch in node["children"]:
        transform_ver_node(ch)

def patch_rsrc_version_and_manifest(fn: str, b: bytearray):
    info = parse_pe_info(b)
    secs = info["secs"]
    rsrc = next((s for s in secs if s["name"] == ".rsrc"), None)
    if not rsrc: return
    base_raw = rsrc["ra"]
    base_rva = rsrc["va"]

    def walk_rsrc(tbl_off, rtype=None, depth=0):
        n_named, n_id = struct.unpack_from("<HH", b, tbl_off + 12)
        p = tbl_off + 16
        for _ in range(n_named + n_id):
            nid, off = struct.unpack_from("<II", b, p); p += 8
            cur_type = nid if depth == 0 else rtype
            if off & 0x80000000:
                walk_rsrc(base_raw + (off & 0x7FFFFFFF), cur_type, depth + 1)
            else:
                de_off = base_raw + off
                drva, dsz = struct.unpack_from("<II", b, de_off)
                draw = rva_to_raw(secs, drva)
                if draw is None: continue
                if cur_type == 16:  # RT_VERSION
                    blob = bytes(b[draw : draw + dsz])
                    try:
                        tree, _ = parse_ver_node(blob, 0)
                        transform_ver_node(tree)
                        new_blob = build_ver_node(tree)
                        if len(new_blob) <= len(blob):
                            b[draw : draw + len(blob)] = new_blob + b"\x00" * (len(blob) - len(new_blob))
                            struct.pack_into("<I", b, de_off + 4, len(new_blob))
                        else:
                            print(f"  [WARN] {fn} RT_VERSION grew {len(blob)}->{len(new_blob)}, skipping shrink-only")
                    except Exception as e:
                        print(f"  [WARN] {fn} RT_VERSION parse err: {e}")
                elif cur_type == 24:  # RT_MANIFEST
                    txt = b[draw : draw + dsz].decode("utf-8", "replace")
                    ntxt = apply_pairs_safe(txt).encode("utf-8")
                    if len(ntxt) <= dsz:
                        b[draw : draw + dsz] = ntxt + b"\x00" * (dsz - len(ntxt))
                        struct.pack_into("<I", b, de_off + 4, len(ntxt))
    walk_rsrc(base_raw)

# --- Step 2C: Semantic length-immediate updater & MSFT TypeLib updater ---
def patch_semantic_len_imms(fn: str, b: bytearray):
    info = parse_pe_info(b)
    if not info["is64"]: return
    secs = info["secs"]
    # Patch inline .text `mov reg, imm64` ("bst.guid" -> "vph.guid")
    tsec = secs[0]
    tchunk = b[tsec["ra"]:tsec["ra"]+tsec["rsz"]]
    pos = 0
    mov_patched = 0
    while True:
        idx = tchunk.find(b"bst.guid", pos)
        if idx == -1: break
        if idx >= 2 and tchunk[idx-2] in (0x48, 0x49) and 0xB8 <= tchunk[idx-1] <= 0xBF:
            b[tsec["ra"] + idx : tsec["ra"] + idx + 8] = b"vph.guid"
            mov_patched += 1
        pos = idx + 8
    if mov_patched:
        print(f"  [MOVABS] {fn}: patched {mov_patched} inline bst.guid -> vph.guid")
    r2_list = [s for s in secs if s["name"] in (".rdata", ".data") and s["rsz"] > 0]
    code_secs = [s for s in secs if s["name"] in (".text", "PAGE", "INIT") and s["rsz"] > 0]

    # Pre-scan C strings (ASCII & UTF-16LE) in .rdata / .data whose transformed length changes
    len_changes = {}  # rva -> (is_w, off, old_s, new_s)
    for s_sec in r2_list:
        ra, rsz, va = s_sec["ra"], s_sec["rsz"], s_sec["va"]
        chunk = b[ra : ra + rsz]
        for m in re.finditer(rb"[\x20-\x7e]{4,}\x00", chunk):
            s = m.group(0)[:-1].decode("latin1")
            ns = apply_pairs_safe(s)
            if len(ns) != len(s):
                len_changes[va + m.start()] = (False, ra + m.start(), s, ns)
        for m in re.finditer(rb"(?:[\x20-\x7e]\x00){4,}\x00\x00", chunk):
            if (ra + m.start()) % 2: continue
            s = m.group(0)[:-2].decode("utf-16-le")
            ns = apply_pairs_safe(s)
            if len(ns) != len(s):
                len_changes[va + m.start()] = (True, ra + m.start(), s, ns)

    if not len_changes: return

    # Explicit known inline movups STL _Mysize sites (from capstone_summary + capstone_wide_check)
    STL_MYSIZ_PATCHES = {
        "HD-Apn.dll": [(0x08b766 + 5, 0x0f, 0x0d)],
        "HD-Bridge-Native.dll": [(0x06a926 + 5, 0x0f, 0x0d)],
        "HD-DiskCompaction.exe": [(0x06d136 + 5, 0x0f, 0x0d)],
        "HD-DiskFormatCheck.exe": [(0x09dd46 + 5, 0x0f, 0x0d)],
        "HD-WerHandler2.dll": [(0x050736 + 5, 0x0f, 0x0d)],
        "HD-Player.exe": [
            (0x03fe0d + 4, 0x0c, 0x0a),   # BlueStacks X
            (0x12308c + 7, 0x16, 0x14),   # BlueStacksAppplayerWeb
            (0x123142 + 7, 0x16, 0x14),
            (0x1237d6 + 5, 0x16, 0x14),
            (0x123a78 + 5, 0x16, 0x14),
            (0x1ba8d0 + 4, 0x17, 0x15),   # BlueStacks Audio Device
            (0x1c6f88 + 4, 0x18, 0x16),   # BlueStacks Camera Device
            (0x305b2c + 4, 0x15, 0x13),   # BlueStacks HST Device
            (0x452708 + 5, 0x18, 0x16),   # BlueStacks Serial Device
            (0x4c9ee6 + 5, 0x0f, 0x0d),   # BluestacksSetup
            (0x4d5e76 + 5, 0x11, 0x0b),   # bluestacksdrv_nxt -> vphantomdrv
            (0x4dc075 + 4, 0x23, 0x21),   # BlueStacks Virtual Messaging Device
            (0x106864 + 5, 0x10, 0x12),   # Dumps\HD-Player\ -> Dumps\VP-Launcher\ realloc append
        ],
    }
    if fn == "HD-Player.exe":
        for boff in (0x10682b + 3, 0x106831 + 3, 0x10685e + 2):
            assert b[boff] == 0x10, f"Expected 0x10 @0x{boff:x}, got 0x{b[boff]:x}"
            b[boff] = 0x12
        # 0x140074f81: lea r8d, [rdi+0x18] with rdi=1 -> bst.bluestacks_account_id (25) -> vph.vphantom_account_id (23 = 1 + 0x16)
        assert b[0x74381 : 0x74385] == bytes.fromhex("448d4718"), b[0x74381 : 0x74385].hex()
        b[0x74384] = 0x16
        patched_count = 1
    else:
        patched_count = 0
    for patch_off, old_v, new_v in STL_MYSIZ_PATCHES.get(fn, []):
        cur = struct.unpack_from("<I", b, patch_off)[0]
        assert cur == old_v, f"{fn} @0x{patch_off:x} expected 0x{old_v:x}, got 0x{cur:x}"
        struct.pack_into("<I", b, patch_off, new_v)

    patched_count += len(STL_MYSIZ_PATCHES.get(fn, []))
    # Parse .pdata function boundaries so Capstone never mis-resynchronizes over 00 00 00 bytes
    import bisect
    pdata_sec = next((s for s in secs if s["name"] == ".pdata"), None)
    pdata_begs, pdata_funcs = [], []
    if pdata_sec and pdata_sec["rsz"] >= 12:
        p_raw, p_sz = pdata_sec["ra"], min(pdata_sec["vsz"], pdata_sec["rsz"])
        raw_funcs = []
        for pi in range(0, p_sz - 11, 12):
            fbeg, fend, _ = struct.unpack_from("<3I", b, p_raw + pi)
            if fbeg and fend > fbeg:
                raw_funcs.append((fbeg, fend))
        raw_funcs.sort()
        pdata_funcs = raw_funcs
        pdata_begs = [f[0] for f in pdata_funcs]
    func_ins_cache = {}

    def disasm_around(csec, p_off, w_back, w_fwd):
        cra, cva, crsz = csec["ra"], csec["va"], csec["rsz"]
        seg = b[cra : cra + crsz]
        target_rva = cva + p_off
        if pdata_begs:
            idx_f = bisect.bisect_right(pdata_begs, target_rva) - 1
            if idx_f >= 0:
                fbeg, fend = pdata_funcs[idx_f]
                if fbeg <= target_rva < fend and cva <= fbeg and fend <= cva + crsz:
                    f_ins = func_ins_cache.get((cva, fbeg))
                    if f_ins is None:
                        f_ins = list(md.disasm(seg[fbeg - cva : fend - cva], fbeg))
                        func_ins_cache[(cva, fbeg)] = f_ins
                    lo_rva, hi_rva = target_rva - w_back, target_rva + w_fwd
                    cand = [ins for ins in f_ins if lo_rva <= ins.address <= hi_rva]
                    if any(ci.address == target_rva for ci in cand):
                        return cand
        for wb in range(w_back, 10, -1):
            w0 = max(0, p_off - wb); w1 = min(len(seg), p_off + w_fwd)
            cand = list(md.disasm(seg[w0:w1], cva + w0))
            if any(ci.address == target_rva for ci in cand):
                return cand
        w0 = max(0, p_off - 24); w1 = min(len(seg), p_off + w_fwd)
        return list(md.disasm(seg[w0:w1], cva + w0))

    # Scan LEA xrefs with capstone semantics
    for csec in code_secs:
        cra, cva, crsz = csec["ra"], csec["va"], csec["rsz"]
        seg = b[cra : cra + crsz]
        for lm in re.finditer(rb"[\x48\x4c\x44\x41]?\x8d[\x05\x0d\x15\x1d\x25\x2d\x35\x3d]", seg):
            p = lm.start()
            ilen = 7 if seg[p] in (0x48,0x4c,0x44,0x41) else 6
            if p + ilen > len(seg): continue
            trva = cva + p + ilen + struct.unpack_from("<i", seg, p + ilen - 4)[0]
            if trva not in len_changes: continue
            is_w, off, old_s, new_s = len_changes[trva]
            step = 2 if is_w else 1
            old_c, new_c = len(old_s), len(new_s)
            old_b, new_b = old_c * step, new_c * step
            insns_ok = disasm_around(csec, p, 28, 40)
            w1 = min(len(seg), p + 40)
            for ins in insns_ok:
                iraw = cra + (ins.address - cva)
                # Skip unrelated insns (only match mov dst, IMM or lea r8d/r9d/edx/ecx, [reg + disp8])
                if ins.mnemonic == "mov" and len(ins.operands) == 2 and ins.operands[1].type == capstone.x86.X86_OP_IMM:
                    imm = ins.operands[1].imm
                    # Match imm in window: skip _Myres=0xf SSO capacity unless string itself is length 15!
                    # Notice: in MSVC SSO, `mov qword [rsp+off], 0xf` ALWAYS appears BEFORE `mov qword [rsp+off2], len`!
                    # Safe rule: skip `_Myres=0xf` when next instruction or nearby instruction initializes SSO capacity and string len != 0xf,
                    # AND if string len == 0xf (like 'bluestacks.conf' or 'BluestacksSetup'), verify the instruction isn't setting _Myres ([rbp-0x40] when _Mysize is [rbp-0x48])!
                    # Even cleaner: verify exact encoding length at tail of insn (imm32 is last 4 bytes of mov)
                    target_val = None
                    if imm == old_c and old_c >= 5: target_val = new_c
                    elif is_w and imm == old_b and old_b >= 5: target_val = new_b
                    if target_val is not None:
                        # Guard: ignore mov ..., 0xf IF it's initializing _Myres alongside XOR/c6=0 before strlen/assign
                        # Wait: all our 0xf hits in verify_len_insns.txt (`0x1d3cf`, `0x181bd`, `0x1ce7f`, `0x2027a`, `0x52eaa`, `0x50c6b`, `0xa8656`, `0x15219`) WERE immediately after LEA (`bluestacks.conf`/`BlueStacksSetup`)!
                        # Check distance from LEA: LEA must be within [-18, +14] bytes!
                        dist = iraw - (cra + p)
                        if -18 <= dist <= 18 and ins.size >= 5 and struct.unpack_from("<i", ins.bytes, ins.size - 4)[0] == imm:
                            # Also double check SSO init guard: SSO _Myres=0xf followed directly by `mov byte ptr [..], 0` (c6 .. 00) before LEA!
                            if imm == 0xf and dist < 0 and ins.address + ins.size < cva + w1:
                                next_b = b[iraw + ins.size : iraw + ins.size + 4]
                                if next_b[:1] == b"\xc6" and 0 in next_b:
                                    continue
                            struct.pack_into("<I", b, iraw + ins.size - 4, target_val)
                            patched_count += 1
                elif ins.mnemonic == "lea" and len(ins.operands) == 2 and ins.operands[1].type == capstone.x86.X86_OP_MEM:
                    mem = ins.operands[1].mem
                    if mem.base != 0 and mem.index == 0 and mem.disp == old_c and old_c >= 8:
                        # Check destination register is 32-bit length arg (r8d, r9d, edx, ecx) and right before LEA
                        reg_nm = ins.reg_name(ins.operands[0].reg)
                        dist = iraw - (cra + p)
                        if reg_nm in ("r8d", "r9d", "edx", "ecx") and -12 <= dist <= 12 and ins.size == 4:
                            assert b[iraw + 3] == old_c
                            b[iraw + 3] = new_c
                            patched_count += 1
        # Also scan inline MSVC std::string movups/movaps/movdqu [rip + disp32] copies (>= 16B)
        for lm in re.finditer(rb"(?:[\x40-\x4f]?\x0f[\x10\x28][\x05\x0d\x15\x1d\x25\x2d\x35\x3d]|[\xf3\x66][\x40-\x4f]?\x0f\x6f[\x05\x0d\x15\x1d\x25\x2d\x35\x3d])", seg):
            p = lm.start()
            ilen = len(lm.group(0)) + 4
            if p + ilen > len(seg): continue
            trva = cva + p + ilen + struct.unpack_from("<i", seg, p + ilen - 4)[0]
            if trva not in len_changes: continue
            is_w, off, old_s, new_s = len_changes[trva]
            old_c, new_c = len(old_s), len(new_s)
            old_b, new_b = old_c * (2 if is_w else 1), new_c * (2 if is_w else 1)
            if old_b < 16: continue
            insns_ok = disasm_around(csec, p, 28, 24)
            if not insns_ok: continue
            for ins in insns_ok:
                iraw = cra + (ins.address - cva)
                dist = iraw - (cra + p)
                if -26 <= dist <= 16 and ins.mnemonic == "mov" and len(ins.operands) == 2 and ins.operands[1].type == capstone.x86.X86_OP_IMM:
                    imm = ins.operands[1].imm
                    target_val = None
                    if imm == old_c and old_c >= 16: target_val = new_c
                    elif is_w and imm == old_b and old_b >= 16: target_val = new_b
                    if target_val is not None and ins.size >= 5 and struct.unpack_from("<i", ins.bytes, ins.size - 4)[0] == imm:
                        struct.pack_into("<I", b, iraw + ins.size - 4, target_val)
                        patched_count += 1
    if patched_count:
        print(f"  [LEN-IMM] {fn}: patched {patched_count} length immediates")

def patch_msft_typelib(fn: str, b: bytearray):
    import ctypes
    idx = 0
    while True:
        m = b.find(b"MSFT\x02\x00\x01\x00", idx)
        if m == -1: break
        nr_ti = struct.unpack_from("<I", b, m + 0x20)[0]
        seg_off = 0x54 + nr_ti * 4
        segs = [struct.unpack_from("<4I", b, m + seg_off + i*16) for i in range(15)]
        nt_hit = b.find(b"BlueStacksWW", m)
        st_hit = b.find(b"\x17\x00BlueStacks Type Library", m)
        if nt_hit != -1:
            rec_abs = nt_hit - 12
            rel_rec = rec_abs - m
            nt_seg = next(s for s in segs if s[0] != 0xFFFFFFFF and s[0] <= rel_rec < s[0] + s[1])
            nh_seg = next(s for s in segs if s[1] == 0x200 and s[0] != 0xFFFFFFFF)
            rec_off = rel_rec - nt_seg[0]
            lcid = struct.unpack_from("<I", b, m + 12)[0]
            h_old = ctypes.windll.oleaut32.LHashValOfNameSys(1, lcid, "BlueStacks") & 0xFFFF
            h_new = ctypes.windll.oleaut32.LHashValOfNameSys(1, lcid, "VPhantom") & 0xFFFF
            bk_old, bk_new = h_old & 0x7F, h_new & 0x7F
            next_h = struct.unpack_from("<i", b, rec_abs + 4)[0]
            # Unlink from bk_old
            cur = struct.unpack_from("<i", b, m + nh_seg[0] + bk_old*4)[0]
            prev_rec = -1
            while cur != -1 and cur != rec_off:
                prev_rec = cur
                cur = struct.unpack_from("<i", b, m + nt_seg[0] + cur + 4)[0]
            assert cur == rec_off, f"{fn} MSFT bucket unlink failed"
            if prev_rec == -1:
                struct.pack_into("<i", b, m + nh_seg[0] + bk_old*4, next_h)
            else:
                struct.pack_into("<i", b, m + nt_seg[0] + prev_rec + 4, next_h)
            # Link into bk_new
            struct.pack_into("<i", b, rec_abs + 4, struct.unpack_from("<i", b, m + nh_seg[0] + bk_new*4)[0])
            struct.pack_into("<I", b, m + nh_seg[0] + bk_new*4, rec_off)
            struct.pack_into("<BBH", b, rec_abs + 8, 8, 0, h_new)
            b[rec_abs + 12 : rec_abs + 24] = b"VPhantom\x00\x00\x00\x00"
        if st_hit != -1:
            b[st_hit : st_hit + 28] = b"\x15\x00VPhantom Type LibraryW\x00\x00\x00\x00"
        print(f"  [MSFT] {fn}: updated TypeLib NameTable/HashTable/StringTable @0x{m:x}")
        idx = m + 8

def patch_forcegpu_special(b: bytearray):
    info = parse_pe_info(b)
    secs = info["secs"]
    rdata = next(s for s in secs if s["name"] == ".rdata")
    # Put '\\VP-Launcher.exe\0' at 16B-aligned slack inside .rdata tail
    slot_raw = rdata["ra"] + 0x3910  # 0x25d10 (after vsz=0x38f6, before rsz=0x3a00)
    assert b[slot_raw : slot_raw + 32] == b"\x00" * 32
    b[slot_raw : slot_raw + 17] = b"\\VP-Launcher.exe\x00"
    new_vsz = max(rdata["vsz"], 0x3930)
    struct.pack_into("<I", b, rdata["so"] + 8, new_vsz)
    slot_rva = rdata["va"] + 0x3910

    # Patch 0x1e23f: lea r13, [r15 + 0xe] -> +0x10
    assert b[0x1e23f : 0x1e243] == b"\x4d\x8d\x6f\x0e"
    b[0x1e242] = 0x10
    # Patch 0x1e2ef..0x1e315 (38 bytes) -> movups xmm0, [rip+disp32] + movups [rsi+r15], xmm0 + NOPs
    irva = raw_to_rva(secs, 0x1e2ef)
    disp = slot_rva - (irva + 7)
    patch = b"\x0f\x10\x05" + struct.pack("<i", disp) + b"\x42\x0f\x11\x04\x3e"
    assert len(patch) <= 38
    b[0x1e2ef : 0x1e315] = patch + b"\x90" * (38 - len(patch))
    # Clear old '\\HD-Player.exe' at 0x22ad0
    assert b[0x22ad0 : 0x22adf] == b"\\HD-Player.exe\x00"
    b[0x22ad0 : 0x22adf] = b"\x00" * 15
    print(f"  [ForceGPU] Relocated \\\\VP-Launcher.exe -> 0x{slot_raw:x} (rva=0x{slot_rva:x}), patched 0x1e23f & 0x1e2ef")

def patch_sys_unicode_strings(b: bytearray):
    # BstkDrv_nxt.sys UNICODE_STRING at 0x43a70 (len=0x3a, max=0x3c -> L'\\VPhantom\\VP-Launcher.exe' is 50B = 0x32!)
    assert struct.unpack_from("<HH", b, 0x43a70) == (0x3a, 0x3c)
    assert b[0x43a80 : 0x43a80 + 0x3a] == "\\BlueStacks_nxt\\HD-Player.exe".encode("utf-16-le")
    new_u = "\\VPhantom\\VP-Launcher.exe".encode("utf-16-le")
    assert len(new_u) == 0x32
    b[0x43a80 : 0x43a80 + 0x3a] = new_u + b"\x00" * (0x3a - len(new_u))
    struct.pack_into("<H", b, 0x43a70, len(new_u))
    # Global pointer/UNICODE_STRING for BlueStacksInstaller.exe (23->21 chars, look for len=0x2e max=0x30)
    for k in range(0x43aa0, 0x43b50, 2):
        ln, mx = struct.unpack_from("<HH", b, k)
        if ln == 0x2e and mx == 0x30:
            struct.pack_into("<H", b, k, 0x2a)  # len("VPhantomInstaller.exe")*2 = 42 = 0x2a
            print(f"  [SYS] Updated UNICODE_STRING len 0x2e->0x2a @0x{k:x}")

def patch_inline_nxt(fn: str, b: bytearray):
    info = parse_pe_info(b)
    if not info["is64"]: return
    secs = info["secs"]
    tsec = secs[0]
    cra, cva, crsz = tsec["ra"], tsec["va"], tsec["rsz"]

    # 1. Patch inline `mov dword ptr [...], 0x74786e5f` ("_nxt") in .text
    pos = 0
    mov_cnt = 0
    while True:
        idx = b.find(b"\x5f\x6e\x78\x74", cra + pos, cra + crsz)
        if idx == -1: break
        matched = False
        for back in range(2, 8):
            w0 = idx - back
            insns = list(md.disasm(bytes(b[w0 : idx + 6]), cva + (w0 - cra)))
            if insns and insns[0].mnemonic == "mov" and len(insns[0].operands) == 2 and insns[0].operands[1].type == capstone.x86.X86_OP_IMM and insns[0].operands[1].imm == 0x74786e5f:
                ins = insns[0]
                op_s = ins.op_str
                # Clear 0x74786e5f -> 0x00000000
                struct.pack_into("<I", b, w0 + ins.size - 4, 0)
                if "+ 0x13]" in op_s:
                    # Preceding `mov qword ptr [...], 0x17` -> 0x11 ("SOFTWARE\\VPhantom")
                    win = list(md.disasm(bytes(b[w0 - 24 : w0]), cva + (w0 - 24 - cra)))
                    for wi in reversed(win):
                        if wi.mnemonic == "mov" and len(wi.operands) == 2 and wi.operands[1].type == capstone.x86.X86_OP_IMM and wi.operands[1].imm == 0x17:
                            ioff = cra + (wi.address - cva)
                            assert struct.unpack_from("<I", b, ioff + wi.size - 4)[0] == 0x17
                            struct.pack_into("<I", b, ioff + wi.size - 4, 0x11)
                            break
                elif "[rsp + 0x28]" in op_s:
                    # Preceding `mov qword ptr [rsp + 0x38], 4` -> 0
                    win = list(md.disasm(bytes(b[w0 - 16 : w0]), cva + (w0 - 16 - cra)))
                    for wi in reversed(win):
                        if wi.mnemonic == "mov" and len(wi.operands) == 2 and wi.operands[1].type == capstone.x86.X86_OP_IMM and wi.operands[1].imm == 4:
                            ioff = cra + (wi.address - cva)
                            assert struct.unpack_from("<I", b, ioff + wi.size - 4)[0] == 4
                            struct.pack_into("<I", b, ioff + wi.size - 4, 0)
                            break
                elif "[rax + rcx]" in op_s:
                    # Preceding `lea rax, [rcx + 4]` -> +0, and fallback `mov qword/edx, 4` -> 0
                    win = list(md.disasm(bytes(b[w0 - 32 : w0]), cva + (w0 - 32 - cra)))
                    for wi in reversed(win):
                        if wi.mnemonic == "lea" and len(wi.operands) == 2 and wi.operands[1].type == capstone.x86.X86_OP_MEM and wi.operands[1].mem.disp == 4:
                            ioff = cra + (wi.address - cva)
                            assert b[ioff + wi.size - 1] == 4
                            b[ioff + wi.size - 1] = 0
                            break
                    # Check fallback `lea reg, "_nxt"` right after `jmp`
                    win2 = list(md.disasm(bytes(b[w0 + ins.size : w0 + ins.size + 48]), cva + (w0 + ins.size - cra)))
                    for wi in win2:
                        if wi.mnemonic == "mov" and len(wi.operands) == 2 and wi.operands[1].type == capstone.x86.X86_OP_IMM and wi.operands[1].imm == 4:
                            ioff = cra + (wi.address - cva)
                            assert struct.unpack_from("<I", b, ioff + wi.size - 4)[0] == 4
                            struct.pack_into("<I", b, ioff + wi.size - 4, 0)
                mov_cnt += 1
                matched = True
                break
        pos = (idx - cra) + 4
    if mov_cnt:
        print(f"  [NXT-INLINE] {fn}: patched {mov_cnt} inline _nxt sites")

    # 2. Patch `mov r8d, 4` / `mov edx, 4` right before `lea rdx, "_nxt"` (before `_nxt` is cleared in .rdata!)
    nxt_rvas = set()
    for s_sec in secs:
        if s_sec["name"] in (".rdata", ".data") and s_sec["rsz"] > 0:
            p0 = s_sec["ra"]; p1 = p0 + s_sec["rsz"]
            p = p0
            while True:
                hit = b.find(b"\x00_nxt\x00", p, p1)
                if hit == -1: break
                nxt_rvas.add(s_sec["va"] + (hit + 1 - s_sec["ra"]))
                p = hit + 1
    if nxt_rvas:
        lea_cnt = 0
        seg = bytes(b[cra : cra + crsz])
        for m in re.finditer(rb"[\x48\x4c\x44\x41]?\x8d[\x05\x0d\x15\x1d\x25\x2d\x35\x3d]", seg):
            p = m.start()
            ilen = 7 if seg[p] in (0x48,0x4c,0x44,0x41) else 6
            if p + ilen > len(seg): continue
            trva = cva + p + ilen + struct.unpack_from("<i", seg, p + ilen - 4)[0]
            if trva in nxt_rvas:
                w0 = max(0, p - 14)
                for wi in md.disasm(seg[w0 : p], cva + w0):
                    if wi.mnemonic == "mov" and len(wi.operands) == 2 and wi.operands[1].type == capstone.x86.X86_OP_IMM and wi.operands[1].imm == 4:
                        ioff = cra + (wi.address - cva)
                        struct.pack_into("<I", b, ioff + wi.size - 4, 0)
                        lea_cnt += 1
        if lea_cnt:
            print(f"  [NXT-LEA] {fn}: zeroed {lea_cnt} '_nxt' len imms")

    # 3. Replace standalone "nxt\0" -> "vph\0" in .rdata/.data (DefaultOem)
    oem_cnt = 0
    for s_sec in secs:
        if s_sec["name"] in (".rdata", ".data") and s_sec["rsz"] > 0:
            p0 = s_sec["ra"]; p1 = p0 + s_sec["rsz"]
            p = p0
            while True:
                hit = b.find(b"\x00nxt\x00", p, p1)
                if hit == -1: break
                b[hit + 1 : hit + 4] = b"vph"
                oem_cnt += 1
                p = hit + 4
    if oem_cnt:
        print(f"  [OEM-NXT] {fn}: replaced {oem_cnt} standalone 'nxt' -> 'vph'")

def patch_debug_pdb_and_sections(fn: str, b: bytearray):
    info = parse_pe_info(b)
    secs = info["secs"]
    # 1. Update IMAGE_DEBUG_DIRECTORY SizeOfData if PDB string changed length
    dbg_rva, dbg_sz = struct.unpack_from("<II", b, info["dd_off"] + 6 * 8)
    pdb_ranges = []
    if dbg_rva and dbg_sz:
        dbg_raw = rva_to_raw(secs, dbg_rva)
        if dbg_raw:
            for off in range(dbg_raw, dbg_raw + dbg_sz, 28):
                dtype = struct.unpack_from("<I", b, off + 12)[0]
                if dtype == 2:  # CodeView RSDS
                    dsz, _, draw = struct.unpack_from("<III", b, off + 16)
                    if draw and b[draw:draw+4] == b"RSDS":
                        old_p = b[draw+24 : draw+dsz].split(b"\x00", 1)[0].decode("latin1")
                        new_p = apply_pairs_safe(old_p)
                        new_b = b"RSDS" + b[draw+4:draw+24] + new_p.encode("latin1") + b"\x00"
                        if len(new_b) <= dsz or b[draw+dsz : draw+len(new_b)] == b"\x00" * (len(new_b) - dsz):
                            b[draw : draw + len(new_b)] = new_b
                            if len(new_b) < dsz:
                                b[draw+len(new_b) : draw+dsz] = b"\x00" * (dsz - len(new_b))
                            struct.pack_into("<I", b, off + 16, len(new_b))
                            pdb_ranges.append((draw, draw + max(dsz, len(new_b))))

    # 2. Apply PAIRS in-place on safe .rdata / .data / .edata / .idata / PAGE / INIT C-strings (ONLY null-terminated ASCII & UTF-16LE!)
    # Precompute protected offsets so we skip CodeView PDB already handled
    skip_secs = {".text", ".pdata", ".reloc", ".rsrc", ".vpui"}
    for s in secs:
        if s["name"] in skip_secs or s["rsz"] == 0: continue
        # Also if PAGE/INIT code section, do NOT touch machine code — only .rdata / .data / .edata / .idata!
        if s["name"] not in (".rdata", ".data", ".edata", ".idata", "CONST"): continue
        ra, rsz = s["ra"], s["rsz"]
        chunk = bytes(b[ra : ra + rsz])

        # ASCII C-strings (include tab/LF/CR for multiline usage/copyright blocks!)
        for m in re.finditer(rb"[\x09\x0a\x0d\x20-\x7e]{4,}\x00", chunk):
            off = ra + m.start()
            if fn == "HD-Player.exe" and off in (0xde8600, 0x14b53b5): continue
            if any(p0 <= off < p1 for p0, p1 in pdb_ranges): continue
            orig_s = m.group(0)[:-1].decode("latin1")
            if not any(kw in orig_s.lower() for kw in ("bluestack", "bstk", "hd-", "vboxcapi", "vboxproxystub", "bst.", "bst_", "_nxt", "nxt_cn")):
                continue
            new_s = apply_pairs_safe(orig_s)
            if new_s == orig_s: continue
            old_b = orig_s.encode("latin1") + b"\x00"
            new_b = new_s.encode("latin1") + b"\x00"
            if len(new_b) <= len(old_b):
                b[off : off + len(old_b)] = new_b + b"\x00" * (len(old_b) - len(new_b))
            else:
                extra = len(new_b) - len(old_b)
                if off + len(old_b) + extra <= ra + rsz and b[off + len(old_b) : off + len(old_b) + extra] == b"\x00" * extra:
                    b[off : off + len(new_b)] = new_b
                else:
                    raise RuntimeError(f"{fn} ({s['name']}) A @0x{off:x} OVERFLOW: {orig_s!r} -> {new_s!r}")

        # Re-read modified chunk before UTF-16LE scan so ASCII pass doesn't overlap UTF-16LE
        chunk2 = bytes(b[ra : ra + rsz])
        for m in re.finditer(rb"(?:[\x20-\x7e]\x00){4,}\x00\x00", chunk2):
            off = ra + m.start()
            if off % 2: continue
            orig_s = m.group(0)[:-2].decode("utf-16-le")
            if not any(kw in orig_s.lower() for kw in ("bluestack", "bstk", "hd-", "vboxcapi", "vboxproxystub", "bst.", "bst_", "_nxt", "nxt_cn")):
                continue
            new_s = apply_pairs_safe(orig_s)
            if new_s == orig_s: continue
            old_b = orig_s.encode("utf-16-le") + b"\x00\x00"
            new_b = new_s.encode("utf-16-le") + b"\x00\x00"
            if len(new_b) <= len(old_b):
                b[off : off + len(old_b)] = new_b + b"\x00" * (len(old_b) - len(new_b))
            else:
                extra = len(new_b) - len(old_b)
                if off + len(old_b) + extra <= ra + rsz and b[off + len(old_b) : off + len(old_b) + extra] == b"\x00" * extra:
                    b[off : off + len(new_b)] = new_b
                else:
                    raise RuntimeError(f"{fn} ({s['name']}) W @0x{off:x} OVERFLOW: {orig_s!r} -> {new_s!r}")

    # 3. Ensure .text/.rdata strings inside PAGE or INIT (driver/R0?) if any: BstkDrv_nxt check already verified everything was in .rdata & .rsrc!
    # Also check Import Directory & Export Directory DLL/Module names specifically (in case in .idata or inside table!)
    imp_rva, imp_sz = struct.unpack_from("<II", b, info["dd_off"] + 1 * 8)
    if imp_rva and imp_sz:
        iraw = rva_to_raw(secs, imp_rva)
        if iraw:
            p = iraw
            while True:
                oft, ts, fc, nm_rva, ft = struct.unpack_from("<IIIII", b, p)
                if nm_rva == 0: break
                nraw = rva_to_raw(secs, nm_rva)
                if nraw:
                    en = b.find(b"\x00", nraw)
                    nm = b[nraw:en].decode("latin1")
                    nnm = apply_pairs_safe(nm)
                    if nnm != nm:
                        assert len(nnm) <= len(nm), f"Import DLL grew: {nm} -> {nnm}"
                        b[nraw:en+1] = nnm.encode("latin1") + b"\x00" + b"\x00" * (len(nm) - len(nnm))
                p += 20

    exp_rva, exp_sz = struct.unpack_from("<II", b, info["dd_off"] + 0 * 8)
    if exp_rva and exp_sz:
        eraw = rva_to_raw(secs, exp_rva)
        if eraw:
            nm_rva = struct.unpack_from("<I", b, eraw + 12)[0]
            nraw = rva_to_raw(secs, nm_rva)
            if nraw:
                en = b.find(b"\x00", nraw)
                nm = b[nraw:en].decode("latin1")
                nnm = apply_pairs_safe(nm)
                if nnm != nm:
                    assert len(nnm) <= len(nm), f"Export DLL name grew: {nm} -> {nnm}"
                    b[nraw:en+1] = nnm.encode("latin1") + b"\x00" + b"\x00" * (len(nm) - len(nnm))

def main():
    # Backup originals cleanly once
    if not ORIG_BAK.exists():
        print("Creating pristine backup in scratch/orig_backup/ProgramFiles ...")
        ORIG_BAK.mkdir(parents=True, exist_ok=True)
        for p in PF.iterdir():
            if p.is_file() and p.suffix.lower() in (".exe", ".dll", ".sys", ".r0", ".config"):
                shutil.copy2(p, ORIG_BAK / p.name)

    # Set of .NET assemblies handled by Step 1
    DOTNET_OLD = {"BstkTypeLib.dll", "HD-Common.dll", "HD-ComRegistrar.exe", "HD-DataManager.exe",
                  "HD-EnableHyperV.exe", "HD-LogCollector.exe", "BlueStacksHelper.exe"}

    # Native targets (25 active + HD-Aapt, HD-CheckCpu + Qt6WebEngineCore.dll; MultiInstance & Adb removed)
    NATIVE_FILES = [
        "BlueStacksAppplayerWeb.exe", "BstkC.dll", "BstkDD.dll", "BstkDD2.dll", "BstkDDR0.r0",
        "BstkDDU.dll", "BstkDrv_nxt.sys", "BstkProxyStub.dll", "BstkRT.dll", "BstkSVC.exe",
        "BstkSharedFolders.dll", "BstkVMM.dll", "BstkVMMR0_nxt.r0", "BstkVMMgr.exe",
        "HD-Apn.dll", "HD-Astcdecoder.dll", "HD-Astcdecoder_AVX1.dll", "HD-Astcdecoder_SSE20.dll",
        "HD-Astcdecoder_SSE42.dll", "HD-Bridge-Native.dll", "HD-DiskCompaction.exe",
        "HD-DiskFormatCheck.exe", "HD-ForceGPU.exe", "HD-GLCheck.exe", "HD-Hvutl.exe",
        "HD-Opengl-Native.dll", "HD-Player.exe",
        "HD-Vdes-Service.dll", "HD-WerHandler.dll", "HD-WerHandler2.dll",
        "VBoxCAPI.dll", "libOpenglRender.dll",
        "HD-Aapt.exe", "HD-CheckCpu.exe", "Qt6WebEngineCore.dll",
    ]
    ico_path = PF / "Assets" / "vphantom.ico"
    assert ico_path.exists(), f"Missing {ico_path}"

    print("\n=== PATCHING NATIVE PE FILES ===")
    for fn in NATIVE_FILES:
        src = ORIG_BAK / fn
        assert src.exists(), f"Missing {src}"
        b = bytearray(src.read_bytes())

        new_fn = FILE_RENAMES.get(fn, fn)
        out_p = PF / new_fn

        if fn in ("BstkDrv_nxt.sys", "BstkVMMR0_nxt.r0", "BstkDDR0.r0"):
            # Keep untouched original Microsoft WHQL Ring-0 files so SUP_IOCTL_LDR_OPEN passes with Secure Boot ON
            shutil.copy2(src, out_p)
            if new_fn != fn and (PF / fn).exists():
                (PF / fn).unlink()
            print(f"  -> Copied untouched WHQL {new_fn} ({out_p.stat().st_size} bytes)")
            continue

        if fn == "HD-ForceGPU.exe":
            patch_forcegpu_special(b)
        if fn in ("BstkC.dll", "BstkSVC.exe", "BstkProxyStub.dll"):
            patch_msft_typelib(fn, b)

        if fn not in ("HD-Aapt.exe", "HD-CheckCpu.exe", "Qt6WebEngineCore.dll"):
            patch_semantic_len_imms(fn, b)
            patch_inline_nxt(fn, b)
            patch_rsrc_version_and_manifest(fn, b)
            patch_debug_pdb_and_sections(fn, b)
        elif fn == "Qt6WebEngineCore.dll":
            # Exact targeted patch for BlueStacksAppplayerWeb at 0x7506a38
            idx = b.find(b"BlueStacksAppplayerWeb\x00")
            assert idx != -1
            b[idx : idx + 23] = b"VPhantomAppplayerWeb\x00\x00\x00"
            print(f"  [Qt6WebEngineCore] patched app name @0x{idx:x}")

        pre_qt = collect_qt_leas(fn, b) if fn in QT_RCC_SPECS else None

        if fn in ICON_TARGET_FILES:
            # For EXEs that will get a .vpui section, strip any existing .vpui first before UpdateResourceW!
            if fn in QT_RCC_SPECS:
                pinfo = parse_pe_info(b)
                if pinfo["secs"][-1]["name"] == ".vpui":
                    vsec = pinfo["secs"][-1]
                    reloc = pinfo["secs"][-2]
                    b = bytearray(b[:vsec["ra"]])
                    b[vsec["so"] : vsec["so"] + 40] = b"\x00" * 40
                    struct.pack_into("<H", b, pinfo["pe"] + 6, pinfo["nsec"] - 1)
                    struct.pack_into("<I", b, pinfo["opt_off"] + 56, align_up(reloc["va"] + max(reloc["vsz"], reloc["rsz"]), pinfo["sec_align"]))
            # Clear cert directory before BeginUpdateResourceW
            b = strip_cert_and_checksum(b)
            tmp_p = SCR / f"_ico_tmp_{new_fn}"
            tmp_p.write_bytes(b)
            replace_pe_icon_file(tmp_p, ico_path)
            b = bytearray(tmp_p.read_bytes())
            tmp_p.unlink()
            print(f"  [PE-ICON] {new_fn}: replaced RT_ICON with vphantom.ico")

        if fn in QT_RCC_SPECS:
            b = inject_qt_rcc_and_dmp(fn, b, pre_qt=pre_qt)

        b = strip_cert_and_checksum(b)
        out_p.write_bytes(b)
        if new_fn != fn and (PF / fn).exists():
            (PF / fn).unlink()
        print(f"  -> Wrote {new_fn} ({len(b)} bytes)")

    print("\n=== DEPLOYING STEP 1 .NET ASSEMBLIES & CONFIGS ===")
    for old_fn in DOTNET_OLD:
        new_fn = FILE_RENAMES[old_fn]
        out_p = PF / new_fn
        shutil.copy2(DOTNET_SRC / new_fn, out_p)
        if new_fn in ICON_TARGET_FILES:
            replace_pe_icon_file(out_p, ico_path)
            out_p.write_bytes(strip_cert_and_checksum(bytearray(out_p.read_bytes())))
            print(f"  [PE-ICON] {new_fn}: replaced RT_ICON with vphantom.ico")
        if (PF / old_fn).exists():
            (PF / old_fn).unlink()
        cfg_old = PF / f"{old_fn}.config"
        if cfg_old.exists():
            cfg_new = PF / f"{new_fn}.config"
            txt = apply_pairs_safe(cfg_old.read_text(encoding="utf-8", errors="replace"))
            cfg_new.write_text(txt, encoding="utf-8")
            cfg_old.unlink()
        print(f"  -> Deployed .NET {new_fn}")

    print("\n=== REMOVING DEAD FILES & SYNCING CommonInstallUtils ===")
    stale_vphk = list(PF.glob("VPhk*")) + list(CIU.glob("VPhk*"))
    for dead in [
        PF / "BlueStacksUninstaller.exe", PF / "BlueStacksUninstaller.exe.config",
        PF / "VP-MultiInstanceManager.exe", PF / "HD-MultiInstanceManager.exe",
        PF / "VphnDrv.sys", PF / "VphnVMMR0.r0", PF / "VphnDDR0.r0",
        PF / "VP-Adb.exe", PF / "HD-Adb.exe",
        PD / "Client" / "Assets" / "VPhantomMulti.ico",
        PD / "Client" / "Assets" / "VPhantomMulti.png",
        PROJ / "VPhantomInstaller" / "build" / "BSX.7z",
        INST / "BlueStacksInstaller.exe", INST / "BlueStacksInstaller.exe.config",
        INST / "Bootstrapper.exe", INST / "Bootstrapper.exe.config",
        INST / "oem.cfg", INST / "HD-Common.dll", INST / "HD-Bridge-Native.dll",
    ] + stale_vphk:
        if dead.exists(): dead.unlink(); print(f"  Removed {dead.relative_to(PROJ)}")
    if (PROJ / "BSX").exists():
        shutil.rmtree(PROJ / "BSX")
        print("  Removed BSX/")
    if (PF / "tag.txt").exists():
        (PF / "tag.txt").write_bytes(b"")
        print("  Cleared ProgramFiles\\tag.txt")

    # Sync CommonInstallUtils\
    ciu_map = [
        ("VphnTypeLib.dll", "BstkTypeLib.dll"),
        ("VP-Astcdecoder.dll", "HD-Astcdecoder.dll"),
        ("VP-CheckCpu.exe", "HD-CheckCpu.exe"),
        ("VP-ForceGPU.exe", "HD-ForceGPU.exe"),
        ("VP-GLCheck.exe", "HD-GLCheck.exe"),
        ("VP-Opengl-Native.dll", "HD-Opengl-Native.dll"),
        ("libOpenglRender.dll", "libOpenglRender.dll"),
    ]
    for new_nm, old_nm in ciu_map:
        shutil.copy2(PF / new_nm, CIU / new_nm)
        if new_nm != old_nm and (CIU / old_nm).exists():
            (CIU / old_nm).unlink()
        print(f"  Synced CommonInstallUtils\\{new_nm}")

    print("\n=== UPDATING PROGRAMDATA, TEMPLATES, LOCALES & IMAGES ===")
    # 1. ProgramFiles/*.txt/*.rtf
    for p in [PF / "ffmpeg_command_template.txt", PF / "EULA.rtf"]:
        if p.exists():
            t = p.read_text(encoding="utf-8", errors="replace")
            p.write_text(apply_pairs_safe(t), encoding="utf-8")

    # 2. Oem.cfg, VphnGlobal.xml.in, ThemeFile, InputMapper/*.cfg
    oem = PD / "Engine" / "Oem.cfg"
    if oem.exists():
        otxt = apply_pairs_safe(oem.read_text(encoding="utf-8", errors="replace"))
        otxt = otxt.replace("OEM = nxt", "OEM = vph").replace("CreateMultiInstanceManagerIcon = true", "CreateMultiInstanceManagerIcon = false")
        oem.write_text(otxt, encoding="utf-8")

    mgr_dir = PD / "Engine" / "Manager"
    for gname in ("BstkGlobal.xml.in", "VPhkGlobal.xml.in"):
        bg_old = mgr_dir / gname
        bg_new = mgr_dir / "VphnGlobal.xml.in"
        if bg_old.exists():
            bg_new.write_text(bg_old.read_text(encoding="utf-8", errors="replace"), encoding="utf-8")
            bg_old.unlink()

    tf = PD / "Client" / "Assets" / "ThemeFile"
    if tf.exists():
        t = tf.read_text(encoding="utf-8", errors="replace")
        nt = (t.replace("BluestacksUIColor", "VPhantomUIColor")
               .replace("clr-namespace:BlueStacks.Common;assembly=HD-Common", "clr-namespace:VPhantom.Common;assembly=VP-Common")
               .replace("BluestacksTitleColor", "VPhantomTitleColor"))
        nt = apply_pairs_safe(nt)
        tf.write_text(nt, encoding="utf-8")

    for cfg in (PD / "Engine" / "UserData" / "InputMapper").rglob("*.cfg"):
        s = cfg.read_text(encoding="utf-8", errors="replace")
        ns = s.replace(", Bluestacks\"", ", VPhantom\"").replace(", BlueStacks\"", ", VPhantom\"")
        if ns != s:
            cfg.write_text(ns, encoding="utf-8")

    # 3. Locales (ProgramData & Installer): update value text and unused legacy key names cleanly
    for loc_dir in [PD / "Locales", INST / "Locales"]:
        for p in sorted(loc_dir.glob("i18n.*.txt")):
            s = p.read_text(encoding="utf-8-sig", errors="replace")
            out_lines = []
            for ln in s.splitlines():
                if "=" in ln and not ln.strip().startswith("#"):
                    k, v = ln.split("=", 1)
                    ks = k.strip()
                    if ks == "STRING_BST_SUPPORT_UTILITY": ks = "STRING_VPH_SUPPORT_UTILITY"
                    else: ks = apply_pairs_safe(ks)
                    nv = apply_pairs_safe(v)
                    out_lines.append(f"{ks} ={nv}" if v.startswith(" ") else f"{ks}={nv}")
                else:
                    out_lines.append(ln)
            p.write_text("\r\n".join(out_lines) + "\r\n", encoding="utf-8")

    # 4. ProblemCategories JSONs
    for p in sorted((PD / "Locales" / "ProblemCategories").glob("*.Json")):
        s = p.read_text(encoding="utf-8-sig", errors="replace")
        ns = apply_pairs_safe(s)
        p.write_text(ns, encoding="utf-8")

    # 5. Images/Pie64 templates (Android.vphn.in & oem_Pie64.cfg)
    pie_dir = ROOT / "Extracted BlueStacks" / "Images" / "Pie64"
    for tpl_name in ("Android.bstk.in", "Android.vphk.in"):
        ab_old = pie_dir / tpl_name
        ab_new = pie_dir / "Android.vphn.in"
        if ab_old.exists():
            txt = ab_old.read_text(encoding="utf-8", errors="replace")
            txt = txt.replace("@@BST_VM_MEMORY_SIZE@@", "@@VPH_VM_MEMORY_SIZE@@").replace("@@HD_VDES_SERVICE_DLL_PATH@@", "@@VP_VDES_SERVICE_DLL_PATH@@")
            ab_new.write_text(txt, encoding="utf-8")
            ab_old.unlink()
            print("  Updated Android.vphn.in")
    po = pie_dir / "oem_Pie64.cfg"
    if po.exists():
        ptxt = apply_pairs_safe(po.read_text(encoding="utf-8", errors="replace"))
        ptxt = ptxt.replace("OEM = nxt", "OEM = vph").replace("CreateMultiInstanceManagerIcon = true", "CreateMultiInstanceManagerIcon = false")
        po.write_text(ptxt, encoding="utf-8")
        print("  Updated oem_Pie64.cfg")

    print("\nALL STEP 2 TASKS COMPLETED CLEANLY!")

if __name__ == "__main__":
    main()
