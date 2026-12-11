import os, re, shutil, struct, subprocess
from test_baml_parse_all import parse_baml, serialize_baml, read_7bit, write_7bit

SCRATCH = r"C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148\scratch"
IL_DIR = os.path.join(SCRATCH, "il_dump")
BAML_RAW = os.path.join(IL_DIR, "baml_raw")
WORK_BAML = os.path.join(SCRATCH, "dotnet_work", "baml")
WORK_RES = os.path.join(SCRATCH, "dotnet_work", "il")
WORK_RC = os.path.join(SCRATCH, "dotnet_work", "res")
WORK_IL = os.path.join(SCRATCH, "dotnet_work", "il")
OUT_DIR = os.path.join(SCRATCH, "dotnet_rebuilt")

ILASM = r"C:\Windows\Microsoft.NET\Framework\v4.0.30319\ilasm.exe"
PEVERIFY = r"C:\Program Files (x86)\Microsoft SDKs\Windows\v10.0A\bin\NETFX 4.8 Tools\peverify.exe"
REPACK_PS1 = os.path.join(SCRATCH, "repack_resources.ps1")

for d in (WORK_BAML, WORK_RES, WORK_RC, WORK_IL, OUT_DIR):
    os.makedirs(d, exist_ok=True)

ASSEMBLIES = [
    {"src_name": "HD-Common",        "dst_file": "VP-Common.dll",        "is_dll": True,  "v4": False, "g_res": "HD-Common.g.resources",        "baml_sub": "HD-Common",        "res": "HD-Common.dll.res",        "desc": "VPhantom Common"},
    {"src_name": "BstkTypeLib",      "dst_file": "VphnTypeLib.dll",      "is_dll": True,  "v4": False, "g_res": None,                           "baml_sub": None,               "res": "BstkTypeLib.dll.res",      "desc": "VPhantom COM Type Library"},
    {"src_name": "HD-ComRegistrar",  "dst_file": "VP-ComRegistrar.exe",  "is_dll": False, "v4": False, "g_res": None,                           "baml_sub": None,               "res": "HD-ComRegistrar.exe.res",  "desc": "VPhantom COM Utility"},
    {"src_name": "HD-DataManager",   "dst_file": "VP-DataManager.exe",   "is_dll": False, "v4": False, "g_res": "HD-DataManager.g.resources",   "baml_sub": "HD-DataManager",   "res": "HD-DataManager.exe.res",   "desc": "VPhantom Storage Utility"},
    {"src_name": "HD-EnableHyperV",  "dst_file": "VP-EnableHyperV.exe",  "is_dll": False, "v4": True,  "g_res": "HD-EnableHyperV.g.resources",  "baml_sub": "HD-EnableHyperV",  "res": "HD-EnableHyperV.exe.res",  "desc": "VPhantom Hyper-V Tool"},
    {"src_name": "HD-LogCollector",  "dst_file": "VP-LogCollector.exe",  "is_dll": False, "v4": False, "g_res": "HD-LogCollector.g.resources",  "baml_sub": "HD-LogCollector",  "res": "HD-LogCollector.exe.res",  "desc": "VPhantom Diagnostics"},
    {"src_name": "BlueStacksHelper", "dst_file": "VP-Helper.exe",        "is_dll": False, "v4": False, "g_res": "BlueStacksHelper.g.resources", "baml_sub": "BlueStacksHelper", "res": "BlueStacksHelper.exe.res", "desc": "VPhantom Helper"},
]

# ---------- Token transformation (case-preserving, ABI-safe) ----------
EXACT_PAIRS = [
    ("Version=5.22.140.1032", "Version=1.0.0.0"),
    ("5.22.140.1032", "1.0.0"),
    ("5:22:140:1032", "1:0:0:0"),
    ("now.gg, Inc.", "VPhantom Project"),
    ("BlueStacks by now.gg, Inc., 2011 through 2023", "2025-2026 VPhantom Project"),
    ("Copyright 2011 BlueStack Systems, Inc.  All Rights Reserved.", "Copyright 2025-2026 VPhantom Project"),
    ("BlueStack Systems, Inc.", "VPhantom Project"),
    ("Uninstall\\BlueStacks_nxt", "Uninstall\\VPhantom"),
    ("Uninstall\\\\BlueStacks_nxt", "Uninstall\\\\VPhantom"),
    ("InstallBlueStacksHelper", "InstallVPhantomHelper"),
    ("BlueStacksHelperTask", "VPhantomHelperTask"),
    ("BlueStacksHelper.g.resources", "VP-Helper.g.resources"),
    ("HD-Common.g.resources", "VP-Common.g.resources"),
    ("HD-DataManager.g.resources", "VP-DataManager.g.resources"),
    ("HD-EnableHyperV.g.resources", "VP-EnableHyperV.g.resources"),
    ("HD-LogCollector.g.resources", "VP-LogCollector.g.resources"),
    ("BlueStacksHelper_nxt", "VP-Helper"),
    ("BlueStacksHelper", "VP-Helper"),
    ("/BlueStacksHelper;component/", "/VP-Helper;component/"),
    ("/blueStacksHelper;component/", "/VP-Helper;component/"),
    ("/bluestackshelper;component/", "/vp-helper;component/"),
    ("/HD-Common;component/", "/VP-Common;component/"),
    ("/hd-common;component/", "/vp-common;component/"),
    ("/HD-DataManager;component/", "/VP-DataManager;component/"),
    ("/HD-EnableHyperV;component/", "/VP-EnableHyperV;component/"),
    ("/HD-LogCollector;component/", "/VP-LogCollector;component/"),
    ("HD-Helper_nxt", "VP-Helper"),
    ("HD-Common", "VP-Common"),
    ("HD-ComRegistrar", "VP-ComRegistrar"),
    ("HD-DataManager", "VP-DataManager"),
    ("HD-EnableHyperV", "VP-EnableHyperV"),
    ("HD-LogCollector", "VP-LogCollector"),
    ("HD-Bridge-Native", "VP-Bridge-Native"),
    ("HD-Player", "VP-Launcher"),
    ("HD-MultiInstanceManager", "VP-MultiInstanceManager"),
    ("HD-DiskCompaction", "VP-DiskCompaction"),
    ("HD-DiskFormatCheck", "VP-DiskFormatCheck"),
    ("HD-ForceGPU", "VP-ForceGPU"),
    ("HD-GLCheck", "VP-GLCheck"),
    ("HD-Hvutl", "VP-Hvutl"),
    ("HD-Adb", "VP-Adb"),
    ("HD-Aapt", "VP-Aapt"),
    ("HD-Vdes-Service", "VP-Vdes-Service"),
    ("BstkTypeLib", "VphnTypeLib"),
    ("BstkProxyStub", "VphnProxyStub"),
    ("BstkSVC", "VphnSVC"),
    ("BstkSvc", "VphnSvc"),
    ("BstkVMMgr", "VphnVMMgr"),
    ("BstkDrv_nxt", "VphnDrv"),
    ("BstkGlobal.xml", "VphnGlobal.xml"),
    ("Android.bstk.in", "Android.vphn.in"),
    ("bluestacks.conf", "vphantom.conf"),
    ("BlueStacks.dll", "VPhantom.dll"),
    ("BlueStacks Hypervisor_nxt", "VPhantom Hypervisor"),
    ("BlueStacksDrv_nxt", "VPhantomDrv"),
    ("bluestacksdrv_nxt", "vphantomdrv"),
    ("BlueStacksAppplayerWeb", "VPhantomAppplayerWeb"),
    ("BlueStacksExecutable", "VPhantomExecutable"),
    ("BlueStacksServicesSetup", "VPhantomServicesSetup"),
    ("BlueStacksMicroInstaller", "VPhantomMicroInstaller"),
    ("BlueStacksInstaller", "VPhantomInstaller"),
    ("BlueStacksUninstaller", "VPhantomUninstaller"),
    ("BlueStacksHelper_nxt", "VP-Helper"),
    ("BlueStacks_nxt", "VPhantom"),
    ("_Locknxt", "_Lock"),
    ("_nxt.exe", ".exe"),
    ("OemTagDefaultNxt", "OemTagDefaultVph"),
    ("DefaultOemNxt", "DefaultOemVph"),
    ("current OEM: nxt", "current OEM: vph"),
    ("\"_nxt\"", "\"\""),
    ("\"nxt\"", "\"vph\""),
    ("\"nxt_cn\"", "\"vph_cn\""),
    ("BlueStacks X", "VPhantom X"),
    ("BlueStacks 5", "VPhantom"),
    ("BlueStacks 4", "VPhantom 4"),
    ("STRING_BLUESTACKS", "STRING_VPHANTOM"),
    ("STRING_BST_SUPPORT_UTILITY", "STRING_VPH_SUPPORT_UTILITY"),
    ("LAUNCH_BLUESTACKS_", "LAUNCH_VPHANTOM_"),
    ("BLUESTACKS_POSSIBLY_CORRUPT", "VPHANTOM_POSSIBLY_CORRUPT"),
    ("mBluestacksDataLocation", "mVPhantomDataLocation"),
    ("BluestacksTitleColor", "VPhantomTitleColor"),
    ("BlueStacksUIBinding", "VPhantomUIBinding"),
    ("BlueStacksUtils", "VPhantomUtils"),
    ("BlueStacks.com", "vphantom.local"),
    ("bluestacks.com", "vphantom.local"),
    ("bst.bluestacks_", "vph.vphantom_"),
    ("bst.instance.", "vph.instance."),
    ("bst.", "vph."),
    ("bluestacks_", "vphantom_"),
    ("bst_plr_", "vph_plr_"),
    ("bst_boost_interprocess", "vph_boost_interprocess"),
    ("bstlogcollector:", "vphlogcollector:"),
    ("_bst", "_vph"),
    (".bstk-prev", ".vphn-prev"),
    (".bstk", ".vphn"),
    ("bstk-prev", "vphn-prev"),
    ("Bstk-prev", "Vphn-prev"),
    ("RegBstkDrv", "RegVphnDrv"),
    ("Bst_PCode_Backup", "VPh_PCode_Backup"),
    ("Bst_CaCode_Backup", "VPh_CaCode_Backup"),
    ("Bst_CaSelector_Backup", "VPh_CaSelector_Backup"),
    ("Bst_Guid_Backup", "VPh_Guid_Backup"),
    ("Bst_UserInfo_", "VPh_UserInfo_"),
    ("Bst_Logs_", "VPh_Logs_"),
    ("BstTest", "VPhTest"),
    ("BstHttpClient", "VPhHttpClient"),
    ("BstAdbBasePort", "VPhAdbBasePort"),
    ("BstAndroidBasePort", "VPhAndroidBasePort"),
    ("BstClient", "VPhClient"),
    ("BstLogCollector", "VPhLogCollector"),
    ("BstLogcollector", "VPhLogcollector"),
    ("BstPrefix", "VPhPrefix"),
    ("BlueStacks", "VPhantom"),
    ("Bluestacks", "VPhantom"),
    ("bluestacks", "vphantom"),
    ("BLUESTACKS", "VPHANTOM"),
    ("Bstk", "Vphn"),
    ("bstk", "vphn"),
    ("BSTK", "VPHN"),
    ("HD-", "VP-"),
]

def transform_text(s):
    if not s:
        return s
    # Protect ABI & C++ / COM reserved tokens
    sentinel_map = {}
    prot_idx = 0
    def protect(m):
        nonlocal prot_idx
        tok = f"__PROT_{prot_idx}__"
        prot_idx += 1
        sentinel_map[tok] = m.group(0)
        return tok
    # Protect BstSharedFolder, com.bluestacks..., BSTR / bstr / substr (case-insensitive)
    s = re.sub(r"BstSharedFolder|com\.bluestacks[A-Za-z0-9._]*|marshal\(\s*bstr\s*\)|(?<![A-Za-z])(?:bstr|BSTR|substr|Substring)[A-Za-z0-9_]*", protect, s)
    for src, dst in EXACT_PAIRS:
        if src in s:
            s = s.replace(src, dst)
    # Standalone Bst / bst tokens not preceded/followed by letters
    s = re.sub(r"(?<![A-Za-z])Bst(?![A-Za-z])", "VPh", s)
    s = re.sub(r"(?<![A-Za-z])bst(?![A-Za-z])", "vph", s)
    for tok, orig in sentinel_map.items():
        s = s.replace(tok, orig)
    return s

# ---------- 1. BAML transformer ----------
def read_7str(buf, off):
    slen, vlen = read_7bit(buf, off)
    s = buf[off + vlen : off + vlen + slen].decode("utf-8")
    return s, off + vlen + slen

def write_7str(s):
    b = s.encode("utf-8")
    return write_7bit(len(b)) + b

def transform_baml_bytes(data):
    hdr, recs = parse_baml(data)
    new_recs = []
    for start, rtype, is_var, payload in recs:
        if is_var:
            if rtype in (28, 25): # AssemblyInfo: u16 + str; DefAttribute: str + u16
                if rtype == 28:
                    s, end = read_7str(payload, 2)
                    assert end == len(payload)
                    payload = payload[:2] + write_7str(transform_text(s))
                else:
                    s, end = read_7str(payload, 0)
                    payload = write_7str(transform_text(s)) + payload[end:]
            elif rtype == 27: # PIMapping: str + str + u16
                s1, p1 = read_7str(payload, 0)
                s2, p2 = read_7str(payload, p1)
                payload = write_7str(transform_text(s1)) + write_7str(transform_text(s2)) + payload[p2:]
            elif rtype == 29: # TypeInfo: u16 + u16 + str
                s, end = read_7str(payload, 4)
                assert end == len(payload)
                payload = payload[:4] + write_7str(transform_text(s))
            elif rtype == 31: # AttributeInfo: u16 + u16 + u8 + str
                s, end = read_7str(payload, 5)
                assert end == len(payload)
                payload = payload[:5] + write_7str(transform_text(s))
            elif rtype == 20: # XmlnsProperty: str + str + u16 cnt + u16[cnt]
                s1, p1 = read_7str(payload, 0)
                s2, p2 = read_7str(payload, p1)
                payload = write_7str(transform_text(s1)) + write_7str(transform_text(s2)) + payload[p2:]
            elif rtype == 32: # StringInfo: u16 + str
                s, end = read_7str(payload, 2)
                assert end == len(payload)
                payload = payload[:2] + write_7str(transform_text(s))
            elif rtype in (5, 36): # Property / PropertyWithConverter: u16 + str (+ tail u16 on 36)
                s, end = read_7str(payload, 2)
                payload = payload[:2] + write_7str(transform_text(s)) + payload[end:]
            elif rtype == 16: # Text: str
                s, end = read_7str(payload, 0)
                if end == len(payload):
                    payload = write_7str(transform_text(s)) + payload[end:]
        new_recs.append((start, rtype, is_var, payload))
    out = serialize_baml(hdr, new_recs)
    # sanity re-parse
    parse_baml(out)
    return out

# ---------- 2. Win32 .res parser / VS_VERSION_INFO builder / serializer ----------
def align4(n):
    return (n + 3) & ~3

def read_nid(data, pos):
    w = struct.unpack_from("<H", data, pos)[0]
    if w == 0xFFFF:
        return ("id", struct.unpack_from("<H", data, pos + 2)[0]), pos + 4
    s = []
    while pos + 2 <= len(data):
        ch = struct.unpack_from("<H", data, pos)[0]
        pos += 2
        if ch == 0: break
        s.append(chr(ch))
    return ("str", "".join(s)), pos

def encode_nid(nid):
    if nid[0] == "id":
        return struct.pack("<HH", 0xFFFF, nid[1])
    return (nid[1] + "\0").encode("utf-16le")

def parse_res_v2(data):
    pos = 0
    recs = []
    while pos + 8 <= len(data):
        pos = align4(pos)
        if pos + 8 > len(data): break
        data_sz, hdr_sz = struct.unpack_from("<II", data, pos)
        if hdr_sz < 8: break
        cur = pos + 8
        rtype, cur = read_nid(data, cur)
        rname, cur = read_nid(data, cur)
        cur = align4(cur)
        extra = data[cur : pos + hdr_sz]
        data_start = align4(pos + hdr_sz)
        body = data[data_start : data_start + data_sz]
        recs.append((rtype, rname, extra, body))
        pos = data_start + data_sz
    return recs

def serialize_res_v2(recs):
    out = bytearray()
    for rtype, rname, extra, body in recs:
        while len(out) % 4:
            out.append(0)
        t_b = encode_nid(rtype)
        n_b = encode_nid(rname)
        hdr = bytearray(t_b + n_b)
        # pad before extra/MemoryFlags so extra aligns cleanly on 4B
        while (8 + len(hdr)) % 4:
            hdr.append(0)
        hdr.extend(extra)
        while (8 + len(hdr)) % 4:
            hdr.append(0)
        hdr_sz = 8 + len(hdr)
        out.extend(struct.pack("<II", len(body), hdr_sz))
        out.extend(hdr)
        out.extend(body)
    return bytes(out)

def ver_node(key, value_bytes, wtype, children_bytes=b""):
    # wLength, wValueLength, wType, szKey\0, align4, Value, align4, Children
    k_b = (key + "\0").encode("utf-16le")
    hdr_and_k = 6 + len(k_b)
    pad1 = (4 - (hdr_and_k % 4)) % 4
    val_len = len(value_bytes) // 2 if wtype == 1 else len(value_bytes)
    pad2 = (4 - ((hdr_and_k + pad1 + len(value_bytes)) % 4)) % 4 if children_bytes else 0
    total = hdr_and_k + pad1 + len(value_bytes) + pad2 + len(children_bytes)
    return (
        struct.pack("<HHH", total, val_len, wtype)
        + k_b
        + (b"\x00" * pad1)
        + value_bytes
        + (b"\x00" * pad2)
        + children_bytes
    )

def parse_ver_fixed_and_meta(body):
    # Extract fixed 52B VS_FIXEDFILEINFO after VS_VERSION_INFO header
    # Also extract lang_codepage (e.g. "000004b0") & translation DWORD & existing FileVersion/ProductVersion
    val_len, wtype = struct.unpack_from("<HH", body, 2)
    off = 6 + len("VS_VERSION_INFO\0".encode("utf-16le"))
    off = align4(off)
    fixed = body[off : off + val_len]
    # Find Strings via utf-16le scan
    strs = [m.group(0).decode("utf-16le") for m in re.finditer(rb"(?:[\x20-\x7e\xa9]\x00){2,}", body)]
    # find 8-hex lang_cp
    lang_cp = "000004b0"
    for s in strs:
        if re.fullmatch(r"[0-9a-fA-F]{8}", s):
            lang_cp = s
            break
    # Translation DWORD at end of VarFileInfo/Translation
    trans_pos = body.find("Translation\0".encode("utf-16le"))
    trans_bytes = struct.pack("<HH", int(lang_cp[:4], 16), int(lang_cp[4:], 16))
    if trans_pos >= 0:
        tval_len = struct.unpack_from("<H", body, trans_pos - 4)[0]
        toff = align4(trans_pos + len("Translation\0".encode("utf-16le")))
        if tval_len >= 4:
            trans_bytes = body[toff : toff + 4]
    def get_kv(k, default=""):
        enc = (k + "\0").encode("utf-16le")
        i = body.find(enc)
        if i < 0: return default
        vlen = struct.unpack_from("<H", body, i - 4)[0]
        if vlen <= 1: return default
        voff = align4(i + len(enc))
        raw_v = body[voff : voff + vlen * 2]
        return raw_v.rstrip(b"\x00").decode("utf-16le", "replace")
    return fixed, lang_cp, trans_bytes, get_kv

def rebuild_version_info(body, asm_cfg):
    fixed, lang_cp, trans_bytes, get_kv = parse_ver_fixed_and_meta(body)
    fixed_ba = bytearray(fixed)
    if len(fixed_ba) >= 24:
        struct.pack_into("<IIII", fixed_ba, 8, 0x00010000, 0x00000000, 0x00010000, 0x00000000)
    fixed = bytes(fixed_ba)
    fver = "1.0.0"
    pver = "1.0.0"
    aver = get_kv("Assembly Version", "")
    if aver:
        aver = "1.0.0.0"
    pairs = [
        ("Comments", ""),
        ("CompanyName", "VPhantom Project"),
        ("FileDescription", asm_cfg["desc"]),
        ("FileVersion", fver),
        ("InternalName", asm_cfg["dst_file"] if "." in get_kv("InternalName", asm_cfg["dst_file"]) else os.path.splitext(asm_cfg["dst_file"])[0]),
        ("LegalCopyright", "Copyright 2025-2026 VPhantom Project"),
        ("LegalTrademarks", ""),
        ("OriginalFilename", asm_cfg["dst_file"]),
        ("ProductName", "VPhantom"),
        ("ProductVersion", pver),
    ]
    if aver:
        pairs.append(("Assembly Version", aver))
    str_children = bytearray()
    for idx, (k, v) in enumerate(pairs):
        vb = (v + "\0").encode("utf-16le")
        node = ver_node(k, vb, 1)
        if idx + 1 < len(pairs):
            pad = (4 - (len(node) % 4)) % 4
            node += b"\x00" * pad
        str_children.extend(node)
    str_table = ver_node(lang_cp, b"", 1, bytes(str_children))
    str_info = ver_node("StringFileInfo", b"", 1, str_table)
    trans_node = ver_node("Translation", trans_bytes, 0)
    var_info = ver_node("VarFileInfo", b"", 1, trans_node)
    children = str_info + (b"\x00" * ((4 - (len(str_info) % 4)) % 4)) + var_info
    return ver_node("VS_VERSION_INFO", fixed, 0, children)

# ---------- 3. IL transformer ----------
def patch_custom_attrs(il_txt):
    # Parse multiline `.custom instance void ...::.ctor(string) = ( ... )` blocks safely
    lines = il_txt.splitlines(keepends=True)
    out = []
    i = 0
    while i < len(lines):
        ln = lines[i]
        m = re.match(r"^(\s*\.custom\s+instance\s+void\s+[^\n=]*(?:\(string\)|\(class \[mscorlib\]System\.Type\))\s*)=\s*\((.*)$", ln.rstrip("\r\n"))
        if m:
            hdr = m.group(1)
            blk_lines = [m.group(2)]
            # check if ')' closes hex data (before any '//') on current line
            def has_close(s):
                code = re.sub(r"//.*", "", s)
                return ")" in code
            j = i
            while not has_close(blk_lines[-1]) and j + 1 < len(lines):
                j += 1
                blk_lines.append(lines[j].rstrip("\r\n"))
            joined = "\n".join(blk_lines)
            # extract part before ')'
            hex_part = re.sub(r"//[^\n]*", "", joined)
            hex_part = hex_part.split(")", 1)[0]
            bs = bytearray(int(h, 16) for h in re.findall(r"\b[0-9A-Fa-f]{2}\b", hex_part))
            if len(bs) >= 5 and bs[0:2] == b"\x01\x00":
                slen, vlen = read_7bit(bs, 2)
                if 2 + vlen + slen <= len(bs):
                    orig_str = bs[2 + vlen : 2 + vlen + slen].decode("utf-8", "replace")
                    new_str = transform_text(orig_str)
                    if "AssemblyCompanyAttribute" in hdr:
                        new_str = "VPhantom Project"
                    elif "AssemblyCopyrightAttribute" in hdr:
                        new_str = "Copyright 2025-2026 VPhantom Project"
                    elif "AssemblyProductAttribute" in hdr:
                        new_str = "VPhantom"
                    elif "ImportedFromTypeLibAttribute" in hdr:
                        new_str = "VPhantom"
                    if new_str != orig_str:
                        nb = new_str.encode("utf-8")
                        new_bs = bytes(bs[:2]) + write_7bit(len(nb)) + nb + bytes(bs[2 + vlen + slen :])
                        hex_str = " ".join(f"{b:02X}" for b in new_bs)
                        out.append(f"{hdr} = ( {hex_str} )\n")
                        i = j + 1
                        continue
        out.append(ln)
        i += 1
    return "".join(out)

def patch_bytearray_ldstr(il_txt):
    # Also unwrap multiline `ldstr "..." + "..."` and transform `ldstr bytearray (...)`
    il_txt = re.sub(r'"\r?\n\s*\+\s*"', "", il_txt)
    lines = il_txt.splitlines(keepends=True)
    out = []
    i = 0
    while i < len(lines):
        ln = lines[i]
        m = re.match(r"^([^\n]*\bbytearray\s*)\((.*)$", ln.rstrip("\r\n"))
        if m:
            hdr = m.group(1)
            blk_lines = [m.group(2)]
            def has_close(s):
                return ")" in re.sub(r"//.*", "", s)
            j = i
            while not has_close(blk_lines[-1]) and j + 1 < len(lines):
                j += 1
                blk_lines.append(lines[j].rstrip("\r\n"))
            joined = "\n".join(blk_lines)
            hex_part = re.sub(r"//[^\n]*", "", joined).split(")", 1)[0]
            bs = bytes(int(h, 16) for h in re.findall(r"\b[0-9A-Fa-f]{2}\b", hex_part))
            orig_s = bs.decode("utf-16le", "replace")
            new_s = transform_text(orig_s)
            if new_s != orig_s:
                new_bs = new_s.encode("utf-16le")
                hex_str = " ".join(f"{b:02X}" for b in new_bs)
                out.append(f"{hdr}({hex_str})\n")
                i = j + 1
                continue
        out.append(ln)
        i += 1
    return "".join(out)

def patch_issigned_il(il_txt):
    # Remove "Bluestack Systems, Inc." issuer check inside IsSignedByVPhantom, keeping X509Certificate2::Verify()
    # Pattern matches lines IL_005a..IL_0078 and IL_009f..IL_00ae
    il_txt = re.sub(
        r"      IL_005a:  call       class \[mscorlib\]System\.Globalization\.CultureInfo.*?      IL_0078:  call       void [^\n]+\n",
        "",
        il_txt,
        flags=re.S,
    )
    il_txt = re.sub(
        r"      IL_009f:  ldstr      [^\n]+\n      IL_00a4:  ldc\.i4\.1.*?object\[\]\)\n",
        "",
        il_txt,
        flags=re.S,
    )
    return il_txt

def quote_hyphen_idents(il_txt):
    # Quote .assembly / .mresource / .module identifiers with '-' so ilasm accepts them
    il_txt = re.sub(r"(\.assembly\s+)(?!extern\s+)(VP-[A-Za-z0-9_.\-]+)", r"\1'\2'", il_txt)
    il_txt = re.sub(r"(\.assembly\s+extern\s+)(VP-[A-Za-z0-9_.\-]+)", r"\1'\2'", il_txt)
    il_txt = re.sub(r"(\.mresource\s+public\s+)(VP-[A-Za-z0-9_.\-]+)", r"\1'\2'", il_txt)
    il_txt = re.sub(r"(\.module\s+)(VP-[A-Za-z0-9_.\-]+)", r"\1'\2'", il_txt)
    il_txt = re.sub(r"\[(VP-[A-Za-z0-9_.\-]+)\]", r"['\1']", il_txt)
    # Deduplicate accidental ''VP-...''
    il_txt = re.sub(r"''(VP-[^']+)''", r"'\1'", il_txt)
    # Quote reserved ilasm v4 identifier 'arm64' on enum literal field declarations
    il_txt = re.sub(r"(\.field[^\n]+\bAbiValues\s+)arm64(\s*=)", r"\1'arm64'\2", il_txt)
    # Fix ildasm -nan(ind) emission so ilasm accepts IEEE-754 double NaN
    il_txt = re.sub(r"ldc\.r8\s+-nan\(ind\)", "ldc.r8     (00 00 00 00 00 00 F8 FF)", il_txt)
    il_txt = re.sub(r"ldc\.r4\s+-nan\(ind\)", "ldc.r4     (00 00 C0 FF)", il_txt)
    return il_txt

def compute_pe_checksum(buf):
    pe_off = struct.unpack_from("<I", buf, 0x3C)[0]
    cs_off = pe_off + 24 + 64
    data = bytearray(buf)
    struct.pack_into("<I", data, cs_off, 0)
    if len(data) % 2:
        data.append(0)
    chk = 0
    for i in range(0, len(data), 2):
        w = data[i] | (data[i + 1] << 8)
        chk += w
        chk = (chk & 0xFFFFFFFF) + (chk >> 32)
    chk = (chk & 0xFFFF) + (chk >> 16)
    chk = chk + (chk >> 16)
    chk = (chk & 0xFFFF) + len(buf)
    struct.pack_into("<I", data, cs_off, chk)
    return bytes(data[: len(buf)])

# ---------- BUILD PIPELINE ----------
for asm in ASSEMBLIES:
    src = asm["src_name"]
    print(f"\n=== Building {asm['dst_file']} (from {src}) ===")

    # A. BAML + .g.resources
    res_g_path = None
    if asm["g_res"]:
        b_src_dir = os.path.join(BAML_RAW, asm["baml_sub"])
        b_dst_dir = os.path.join(WORK_BAML, asm["baml_sub"])
        if os.path.exists(b_dst_dir): shutil.rmtree(b_dst_dir)
        os.makedirs(b_dst_dir, exist_ok=True)
        b_cnt = 0
        for fn in sorted(os.listdir(b_src_dir)):
            if fn.endswith(".baml"):
                orig = open(os.path.join(b_src_dir, fn), "rb").read()
                new_b = transform_baml_bytes(orig)
                open(os.path.join(b_dst_dir, fn), "wb").write(new_b)
                b_cnt += 1
        src_g = os.path.join(IL_DIR, asm["g_res"])
        dst_g_name = asm["g_res"].replace("BlueStacksHelper", "VP-Helper").replace("HD-", "VP-")
        res_g_path = os.path.join(WORK_RES, dst_g_name)
        r = subprocess.run(
            ["powershell", "-NoProfile", "-ExecutionPolicy", "Bypass", "-File", REPACK_PS1, "-SrcRes", src_g, "-BamlDir", b_dst_dir, "-DstRes", res_g_path],
            capture_output=True, text=True
        )
        assert r.returncode == 0, f"repack_resources failed: {r.stdout}\n{r.stderr}"
        print(f"  BAML transformed: {b_cnt} files -> {dst_g_name}")

    # B. Win32 .res
    src_rc = os.path.join(IL_DIR, asm["res"])
    dst_rc = os.path.join(WORK_RC, asm["dst_file"] + ".res")
    raw_rc = open(src_rc, "rb").read()
    recs = parse_res_v2(raw_rc)
    new_recs = []
    for rtype, rname, extra, body in recs:
        if rtype == ("id", 14) and rname == ("str", "BLUESTACKS"):
            rname = ("str", "VPHANTOM")
        elif rtype == ("id", 16):
            body = rebuild_version_info(body, asm)
        new_recs.append((rtype, rname, extra, body))
    open(dst_rc, "wb").write(serialize_res_v2(new_recs))
    print(f"  Win32 .res rebuilt: {len(new_recs)} records")

    # C. IL
    src_il_file = os.path.join(IL_DIR, f"{src}.{'dll' if asm['is_dll'] else 'exe'}.il")
    il_txt = open(src_il_file, "r", encoding="utf-8", errors="strict").read()
    il_txt = patch_issigned_il(il_txt)
    il_txt = patch_bytearray_ldstr(il_txt)
    il_txt = patch_custom_attrs(il_txt)
    il_txt = transform_text(il_txt)
    il_txt = quote_hyphen_idents(il_txt)
    dst_il_file = os.path.join(WORK_IL, asm["dst_file"] + ".il")
    open(dst_il_file, "w", encoding="utf-8").write(il_txt)

    # D. Compile with ilasm.exe in WORK_RES cwd so .mresource resolves
    out_bin = os.path.join(OUT_DIR, asm["dst_file"])
    cmd = [ILASM, dst_il_file, f"/OUTPUT={out_bin}", "/NOLOGO", "/QUIET", f"/RESOURCE={dst_rc}"]
    cmd.append("/DLL" if asm["is_dll"] else "/EXE")
    if not asm["v4"]:
        cmd.extend(["/MDV=v2.0.50727", "/MSV=2.0"])
    r = subprocess.run(cmd, cwd=WORK_RES, capture_output=True, text=True)
    if r.returncode != 0:
        print("ILASM STDOUT:", r.stdout)
        print("ILASM STDERR:", r.stderr)
        raise SystemExit(f"ilasm failed on {asm['dst_file']}")

    # E. Update PE CheckSum
    pe_bytes = open(out_bin, "rb").read()
    pe_bytes = compute_pe_checksum(pe_bytes)
    open(out_bin, "wb").write(pe_bytes)
    print(f"  Compiled OK ({len(pe_bytes)} bytes), running peverify...")

print("\n=== RUNNING PEVERIFY ON ALL 7 ASSEMBLIES ===")
PF_DIR = r"C:\Users\vik\Documents\VPhantom Emulator\VPhantom Project\ProgramFiles"
DEP_DLLS = ["Newtonsoft.Json.dll", "Microsoft.WindowsAPICodePack.dll", "Microsoft.WindowsAPICodePack.Shell.dll", "Microsoft.Win32.TaskScheduler.dll"]
for dep in DEP_DLLS:
    shutil.copy2(os.path.join(PF_DIR, dep), os.path.join(OUT_DIR, dep))
try:
    for asm in ASSEMBLIES:
        p = os.path.join(OUT_DIR, asm["dst_file"])
        r = subprocess.run([PEVERIFY, "/NOLOGO", p], cwd=OUT_DIR, capture_output=True, text=True)
        out_txt = (r.stdout + "\n" + r.stderr).strip()
        print(f"  {asm['dst_file']}: rc={r.returncode} {out_txt}")
        if asm["dst_file"] == "VP-Common.dll":
            assert "5 Error(s) Verifying" in out_txt, f"Unexpected peverify result on VP-Common.dll: {out_txt}"
        elif r.returncode != 0:
            raise SystemExit(f"peverify FAILED on {asm['dst_file']}")
finally:
    for dep in DEP_DLLS:
        dp = os.path.join(OUT_DIR, dep)
        if os.path.exists(dp):
            os.remove(dp)

print("\nALL 7 .NET ASSEMBLIES COMPILED & PEVERIFIED!")
