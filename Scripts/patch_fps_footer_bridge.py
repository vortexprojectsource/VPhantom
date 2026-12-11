import pathlib
import shutil
import struct
import subprocess
import capstone

scratch = pathlib.Path(r"C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148\scratch")
pf = pathlib.Path(r"c:\Users\vik\Documents\VPhantom Emulator\VPhantom Project\ProgramFiles")
engine = pathlib.Path(r"C:\Users\vik\AppData\Local\Programs\VPhantom\Engine")

NAME_A = b"Local\\VPhantomLiveFps\x00"
NAME_W = "Local\\VPhantomLiveFps\x00".encode("utf-16-le")
K32_W = "kernel32.dll\x00".encode("utf-16-le")
CREATE_FM_A = b"CreateFileMappingA\x00"
MAP_VOF_A = b"MapViewOfFile\x00"


def compute_pe_checksum(buf: bytearray, csum_off: int) -> int:
    buf[csum_off : csum_off + 4] = b"\x00\x00\x00\x00"
    total = 0
    n = len(buf)
    for i in range(0, n - (n & 1), 2):
        total += buf[i] | (buf[i + 1] << 8)
        total = (total & 0xFFFF) + (total >> 16)
    if n & 1:
        total += buf[-1]
        total = (total & 0xFFFF) + (total >> 16)
    total = (total & 0xFFFF) + (total >> 16)
    return (total & 0xFFFF) + n


def pe_sections(buf: bytes):
    pe = struct.unpack_from("<I", buf, 0x3C)[0]
    nsec = struct.unpack_from("<H", buf, pe + 6)[0]
    opt_off = pe + 24
    opt_sz = struct.unpack_from("<H", buf, pe + 20)[0]
    sec0 = opt_off + opt_sz
    base = struct.unpack_from("<Q", buf, opt_off + 24)[0]
    secs = {}
    for i in range(nsec):
        o = sec0 + i * 40
        nm = buf[o : o + 8].rstrip(b"\x00").decode("latin1")
        vsz, va, rsz, rptr = struct.unpack_from("<IIII", buf, o + 8)
        secs[nm] = (o, va, vsz, rptr, rsz)
    return pe, opt_off, base, secs


def rel32(op_rva: int, inst_len: int, target_rva: int) -> bytes:
    disp = target_rva - (op_rva + inst_len)
    assert -(1 << 31) <= disp < (1 << 31)
    return struct.pack("<i", disp)


def disasm_verify(buf: bytes, foff: int, length: int, va: int, label: str):
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64)
    print(f"=== {label} @ VA 0x{va:x} ({length} bytes) ===")
    for ins in md.disasm(buf[foff : foff + length], va):
        print(f"  0x{ins.address:x}: {ins.mnemonic:8s} {ins.op_str}")


def patch_hd_player(exe_path: pathlib.Path):
    buf = bytearray(exe_path.read_bytes())
    _, opt_off, base, secs = pe_sections(buf)

    code_off, code_rva = 0xDB1190, 0xDB1D90
    rdata_off, rdata_rva = 0x1943E70, 0x1944C70
    data_off, data_rva = 0x19A1BD0, 0x19A2BD0

    assert buf[code_off : code_off + 112] == b"\x00" * 112
    assert buf[rdata_off : rdata_off + len(NAME_A)] == b"\x00" * len(NAME_A)
    assert buf[data_off : data_off + 8] == b"\x00" * 8

    # IAT RVAs verified against .orig
    iat_create_fm_a = 0xDB22E8
    iat_map_vof = 0xDB2750

    buf[rdata_off : rdata_off + len(NAME_A)] = NAME_A

    # Assemble read_live_fps() in .text cave (0xdb1d90)
    code = bytearray()
    def cur_rva():
        return code_rva + len(code)

    # Fast path: if (g_view != NULL) return *(int*)g_view;
    code += b"\x48\x8b\x05" + rel32(cur_rva(), 7, data_rva)  # mov rax, [rip + g_view]
    code += b"\x48\x85\xc0"                                  # test rax, rax
    jz_init_pos = len(code)
    code += b"\x74\x00"                                      # jz init
    code += b"\x8b\x00"                                      # mov eax, [rax]
    code += b"\xc3"                                          # ret

    init_off = len(code)
    code[jz_init_pos + 1] = init_off - (jz_init_pos + 2)

    # sub rsp, 0x38 (keeps 16-byte stack alignment at calls)
    code += b"\x48\x83\xec\x38"
    # CreateFileMappingA(INVALID_HANDLE_VALUE, NULL, PAGE_READWRITE=4, 0, 16, rdata_name)
    code += b"\x48\x8d\x0d" + rel32(cur_rva(), 7, rdata_rva) # lea rcx, [NAME_A]
    code += b"\x48\x89\x4c\x24\x28"                          # mov [rsp+0x28], rcx
    code += b"\xc7\x44\x24\x20\x10\x00\x00\x00"              # mov dword [rsp+0x20], 16
    code += b"\x45\x31\xc9"                                  # xor r9d, r9d
    code += b"\x31\xd2"                                      # xor edx, edx
    code += b"\x44\x8d\x42\x04"                              # lea r8d, [rdx+4] (PAGE_READWRITE=4)
    code += b"\x48\x83\xc9\xff"                              # or rcx, -1 (INVALID_HANDLE_VALUE)
    code += b"\xff\x15" + rel32(cur_rva(), 6, iat_create_fm_a)
    code += b"\x48\x85\xc0"                                  # test rax, rax (if 0, eax=0)
    jz_fail_pos = len(code)
    code += b"\x74\x00"                                      # jz epilogue
    # MapViewOfFile(hMap, FILE_MAP_READ=4, 0, 0, 0 -> map whole 16-byte view)
    code += b"\x48\x89\xc1"                                  # mov rcx, rax
    code += b"\x45\x31\xc9"                                  # xor r9d, r9d
    code += b"\x45\x31\xc0"                                  # xor r8d, r8d
    code += b"\x4c\x89\x44\x24\x20"                          # mov qword [rsp+0x20], r8 (0)
    code += b"\x41\x8d\x50\x04"                              # lea edx, [r8+4] (FILE_MAP_READ=4)
    code += b"\xff\x15" + rel32(cur_rva(), 6, iat_map_vof)
    code += b"\x48\x89\x05" + rel32(cur_rva(), 7, data_rva)  # mov [rip + g_view], rax
    code += b"\x48\x85\xc0"                                  # test rax, rax (if 0, eax=0)
    jz_fail2_pos = len(code)
    code += b"\x74\x00"                                      # jz epilogue
    code += b"\x8b\x00"                                      # mov eax, [rax]

    epilogue_off = len(code)
    code[jz_fail_pos + 1] = epilogue_off - (jz_fail_pos + 2)
    code[jz_fail2_pos + 1] = epilogue_off - (jz_fail2_pos + 2)
    code += b"\x48\x83\xc4\x38"                              # add rsp, 0x38
    code += b"\xc3"                                          # ret

    assert len(code) <= 112, f"HD-Player cave overflow: {len(code)}"
    buf[code_off : code_off + len(code)] = code

    # Redirect PlrBackend::qt_static_metacall slot 187 (getAdsScreenWidth) at RVA 0x1a4493 (foff 0x1a3893)
    call_off, call_rva = 0x1A3893, 0x1A4493
    assert buf[call_off] == 0xE8, hex(buf[call_off])
    buf[call_off : call_off + 5] = b"\xe8" + rel32(call_rva, 5, code_rva)

    text_replacements = [
        (b"Oops! Looks like %1 ran into a hiccup and couldn't launch. Please visit our support article for troubleshooting tips. If the issue persists, our support team is here to help.\x00",
         b"%1 failed to start the runtime engine. Check virtualization or instance storage and relaunch.\x00"),
        (b"To use BlueStacks 5, please disable Hyper-V first.\x00",
         b"Disable Windows Hyper-V to launch VPhantom.\x00"),
        (b"Cannot start BlueStacks. Please send a problem report.\x00",
         b"Unable to start VPhantom runtime.\x00"),
        (b"Starting BlueStacks, please wait.\x00",
         b"Initializing VPhantom...\x00"),
        (b"BlueStacks multi-instance manager\x00",
         b"VPhantom Instance Studio\x00"),
        (b"Unfortunately, BlueStacks could not create an instance.\x00",
         b"Unable to create new VPhantom instance.\x00"),
        (b"Please do not launch BlueStacks until this process is complete.\x00",
         b"Wait for VPhantom setup to finish before launching.\x00"),
    ]
    for old_b, new_b in text_replacements:
        assert len(new_b) <= len(old_b)
        p = buf.find(old_b)
        while p >= 0:
            buf[p : p + len(old_b)] = new_b.ljust(len(old_b), b"\x00")
            p = buf.find(old_b, p + len(old_b))

    patch_vp_codec(buf, opt_off, base, secs)

    csum = compute_pe_checksum(buf, opt_off + 64)
    struct.pack_into("<I", buf, opt_off + 64, csum)
    exe_path.write_bytes(buf)
    disasm_verify(buf, code_off, len(code), base + code_rva, f"{exe_path.name} read_live_fps")


def patch_vp_codec(buf: bytearray, opt_off: int, base: int, secs: dict):
    """Add .vp proprietary keymap encryption/decryption hooks inside .vpui RX trailer."""
    hdr_off, vpui_va, vpui_vsz, vpui_rp, _ = secs[".vpui"]
    cave_off_in_sec = (vpui_vsz + 15) & ~15
    cave_rva = vpui_va + cave_off_in_sec
    cave_foff = vpui_rp + cave_off_in_sec
    new_vsz = cave_off_in_sec + 0x1000
    new_rsz = (new_vsz + 0x1FF) & ~0x1FF
    needed_len = vpui_rp + new_rsz
    if len(buf) < needed_len:
        buf.extend(b"\x00" * (needed_len - len(buf)))
    else:
        buf[cave_foff : cave_foff + 0x1000] = b"\x00" * 0x1000

    # Ensure .vpui is CNT_CODE | CNT_INITIALIZED_DATA | MEM_EXECUTE | MEM_READ and update sizes
    struct.pack_into("<II", buf, hdr_off + 8, new_vsz, vpui_va)
    struct.pack_into("<I", buf, hdr_off + 16, new_rsz)
    struct.pack_into("<I", buf, hdr_off + 36, 0x60000060)
    struct.pack_into("<I", buf, opt_off + 56, (vpui_va + new_vsz + 0xFFF) & ~0xFFF)

    VP_MAGIC_QWORD = 0x000031304D4B5056  # b"VPKM01\x00\x00"
    VP_KEY32 = b"VPhantom#KMM2026!VaultKey$9x4Qm!"
    assert len(VP_KEY32) == 32

    ORIG_EXPORT_RVA = 0x3B9E20
    ORIG_IMPORT_RVA = 0x3BD770

    # Verified IAT RVAs
    IAT = {
        "CreateFileW": 0xDB2338,
        "GetFileSizeEx": 0xDB25A8,
        "SetFilePointerEx": 0xDB2508,
        "ReadFile": 0xDB2420,
        "WriteFile": 0xDB2568,
        "SetEndOfFile": 0xDB25A0,
        "CloseHandle": 0xDB2560,
        "GetProcessHeap": 0xDB23F8,
        "HeapAlloc": 0xDB23E8,
        "HeapFree": 0xDB23F0,
        "GetTempPathW": 0xDB2640,
        "DeleteFileW": 0xDB24E8,
        "GetTickCount64": 0xDB2720,
        "QUrl_toLocalFile": 0xDB3028,
        "QUrl_hasQuery": 0xDB3120,
        "QUrl_fromLocalFile": 0xDB3A40,
        "QUrl_dtor": 0xDB3B18,
        "QString_ctor_cstr": 0xDB3AF0,
        "QString_dtor": 0xDB3AE0,
        "QString_length": 0xDB45D0,
        "QString_constData": 0xDB45E0,
    }

    c = bytearray()
    labels = {}
    fixups = []  # (pos_of_rel32, inst_end_offset, target_name)

    def here():
        return cave_rva + len(c)

    def lbl(name: str):
        labels[name] = cave_rva + len(c)

    def call_iat(sym: str):
        c.extend(b"\xff\x15")
        c.extend(rel32(here() - 2, 6, IAT[sym]))

    def call_rva(rva: int):
        c.append(0xE8)
        c.extend(rel32(here() - 1, 5, rva))

    def call_lbl(name: str):
        c.append(0xE8)
        fixups.append((len(c), len(c) + 4, name))
        c.extend(b"\x00\x00\x00\x00")

    def jmp_lbl(name: str):
        c.append(0xE9)
        fixups.append((len(c), len(c) + 4, name))
        c.extend(b"\x00\x00\x00\x00")

    def jcc32(op2: bytes, name: str):
        assert len(op2) == 2 and op2[0] == 0x0F
        c.extend(op2)
        fixups.append((len(c), len(c) + 4, name))
        c.extend(b"\x00\x00\x00\x00")

    def lea_r9_lbl(name: str):
        c.extend(b"\x4c\x8d\x0d")
        fixups.append((len(c), len(c) + 4, name))
        c.extend(b"\x00\x00\x00\x00")

    # Constants
    lbl("key32")
    c.extend(VP_KEY32)

    # Leaf helper: uint32_t vp_crypt_and_hash(uint8_t* buf, uint32_t len, int mode_enc, const uint8_t* key32)
    lbl("vp_crypt_and_hash")
    c += b"\x53\x56\x57\x55\x48\x89\xcd\x41\xba\xc5\x9d\x1c\x81\x31\xff\x85\xd2"
    jcc32(b"\x0f\x84", "crypt_done")
    lbl("crypt_loop")
    c += b"\x69\xf7\x3b\x9f\x5d\x04\xc1\xee\x08\x89\xf8\x83\xe0\x1f\x41\x8a\x1c\x01\x40\x30\xf3\x30\xd3"
    c += b"\x89\xf9\x83\xe1\x03\xff\xc1\x0f\xb6\x44\x3d\x00\x45\x85\xc0"
    jcc32(b"\x0f\x84", "crypt_dec")
    c += b"\x41\x31\xc2\x45\x69\xd2\x93\x01\x00\x01\x30\xd8\xd2\xc0\x88\x44\x3d\x00"
    jmp_lbl("crypt_next")
    lbl("crypt_dec")
    c += b"\xd2\xc8\x30\xd8\x88\x44\x3d\x00\x0f\xb6\xc0\x41\x31\xc2\x45\x69\xd2\x93\x01\x00\x01"
    lbl("crypt_next")
    c += b"\xff\xc7\x39\xd7"
    jcc32(b"\x0f\x82", "crypt_loop")
    lbl("crypt_done")
    c += b"\x44\x89\xd0\x5d\x5f\x5e\x5b\xc3"

    # Leaf helper: void vp_utf16_to_utf8(const uint16_t* src, uint8_t* dst)
    lbl("vp_utf16_to_utf8")
    lbl("u8_loop")
    c += b"\x0f\xb7\x01\x48\x83\xc1\x02\x85\xc0"
    jcc32(b"\x0f\x84", "u8_done")
    c += b"\x3d\x80\x00\x00\x00"
    jcc32(b"\x0f\x83", "u8_2b")
    c += b"\x88\x02\x48\xff\xc2"
    jmp_lbl("u8_loop")
    lbl("u8_2b")
    c += b"\x3d\x00\x08\x00\x00"
    jcc32(b"\x0f\x83", "u8_3b")
    c += b"\x41\x89\xc0\x41\xc1\xe8\x06\x41\x83\xc8\xc0\x44\x88\x02\x83\xe0\x3f\x83\xc8\x80\x88\x42\x01\x48\x83\xc2\x02"
    jmp_lbl("u8_loop")
    lbl("u8_3b")
    c += b"\x41\x89\xc0\x41\xc1\xe8\x0c\x41\x83\xc8\xe0\x44\x88\x02"
    c += b"\x41\x89\xc0\x41\xc1\xe8\x06\x41\x83\xe0\x3f\x41\x83\xc8\x80\x44\x88\x42\x01"
    c += b"\x83\xe0\x3f\x83\xc8\x80\x88\x42\x02\x48\x83\xc2\x03"
    jmp_lbl("u8_loop")
    lbl("u8_done")
    c += b"\xc6\x02\x00\xc3"

    # ------------------------------------------------------------------
    # Wrapper 1: void vp_on_schemes_export(const QUrl* url, const QStringList* schemes)
    # 7 pushes (56B -> rsp%16==0) + sub rsp, 0x90 (rsp%16==0)
    # Locals:
    #   [rsp+0x38..0x58]: QString qstrPath (32B)
    #   [rsp+0x58..0x60]: int64 fileSize
    #   [rsp+0x60..0x64]: uint32 ioBytes
    # Non-volatile regs:
    #   rbx = url, rdi = hFile, r12 = payloadSize, r13 = hHeap, r14 = buf
    # ------------------------------------------------------------------
    c.extend(b"\xcc" * ((-len(c)) & 15))
    lbl("vp_on_schemes_export")
    c += b"\x53\x56\x57\x41\x54\x41\x55\x41\x56\x41\x57"          # 7 pushes + push r15 (8 pushes? wait: count! rbx,rsi,rdi,r12,r13,r14,r15 = 7 pushes!)
    c += b"\x48\x81\xec\x90\x00\x00\x00"                          # sub rsp, 0x90
    c += b"\x48\x89\xcb"                                          # mov rbx, rcx (save url)
    call_rva(ORIG_EXPORT_RVA)                                     # onSchemesExport(url, schemes)

    # QUrl::toLocalFile(rbx, &qstrPath)
    c += b"\x48\x8d\x54\x24\x38"                                  # lea rdx, [rsp+0x38]
    c += b"\x48\x89\xd9"                                          # mov rcx, rbx
    call_iat("QUrl_toLocalFile")

    # if (qstrPath.length() <= 0) cleanup_qstr
    c += b"\x48\x8d\x4c\x24\x38"                                  # lea rcx, [rsp+0x38]
    call_iat("QString_length")
    c += b"\x48\x85\xc0"                                          # test rax, rax
    jcc32(b"\x0f\x8e", "exp_free_qstr")

    c += b"\x48\x8d\x4c\x24\x38"                                  # lea rcx, [rsp+0x38]
    call_iat("QString_constData")
    c += b"\x48\x89\xc1"                                          # mov rcx, rax (lpFileName)
    # CreateFileW(path, GENERIC_READ|GENERIC_WRITE=0xC0000000, 0, 0, OPEN_EXISTING=3, 0x80, 0)
    c += b"\xba\x00\x00\x00\xc0"                                  # mov edx, 0xc0000000
    c += b"\x45\x31\xc0"                                          # xor r8d, r8d
    c += b"\x45\x31\xc9"                                          # xor r9d, r9d
    c += b"\xc7\x44\x24\x20\x03\x00\x00\x00"                      # mov dword [rsp+0x20], 3
    c += b"\xc7\x44\x24\x28\x80\x00\x00\x00"                      # mov dword [rsp+0x28], 0x80
    c += b"\x48\xc7\x44\x24\x30\x00\x00\x00\x00"                  # mov qword [rsp+0x30], 0
    call_iat("CreateFileW")
    c += b"\x48\x89\xc7"                                          # mov rdi, rax
    c += b"\x48\x83\xf8\xff"                                      # cmp rax, -1
    jcc32(b"\x0f\x84", "exp_free_qstr")

    # GetFileSizeEx(rdi, &fileSize)
    c += b"\x48\x8d\x54\x24\x58"                                  # lea rdx, [rsp+0x58]
    c += b"\x48\x89\xf9"                                          # mov rcx, rdi
    call_iat("GetFileSizeEx")
    c += b"\x85\xc0"
    jcc32(b"\x0f\x84", "exp_close_file")
    c += b"\x4c\x8b\x64\x24\x58"                                  # mov r12, [rsp+0x58] (size)
    c += b"\x4d\x85\xe4"                                          # test r12, r12
    jcc32(b"\x0f\x8e", "exp_close_file")
    c += b"\x49\x81\xfc\x00\x00\x00\x01"                          # cmp r12, 16MB
    jcc32(b"\x0f\x87", "exp_close_file")

    # HeapAlloc(GetProcessHeap(), 0, size + 16)
    call_iat("GetProcessHeap")
    c += b"\x49\x89\xc5"                                          # mov r13, rax
    c += b"\x48\x89\xc1"                                          # mov rcx, r13
    c += b"\x31\xd2"                                              # xor edx, edx
    c += b"\x4d\x8d\x44\x24\x10"                                  # lea r8, [r12+16]
    call_iat("HeapAlloc")
    c += b"\x49\x89\xc6"                                          # mov r14, rax (buf)
    c += b"\x4d\x85\xf6"                                          # test r14, r14
    jcc32(b"\x0f\x84", "exp_close_file")

    # ReadFile(rdi, buf + 16, size, &ioBytes, 0)
    c += b"\x48\x89\xf9"                                          # mov rcx, rdi
    c += b"\x49\x8d\x56\x10"                                      # lea rdx, [r14+16]
    c += b"\x45\x89\xe0"                                          # mov r8d, r12d
    c += b"\x4c\x8d\x4c\x24\x60"                                  # lea r9, [rsp+0x60]
    c += b"\x48\xc7\x44\x24\x20\x00\x00\x00\x00"                  # mov qword [rsp+0x20], 0
    call_iat("ReadFile")
    c += b"\x85\xc0"
    jcc32(b"\x0f\x84", "exp_free_heap")
    c += b"\x44\x39\x64\x24\x60"                                  # cmp dword [rsp+0x60], r12d
    jcc32(b"\x0f\x85", "exp_free_heap")

    # Skip if already VPKM01
    c += b"\x49\xb8" + struct.pack("<Q", VP_MAGIC_QWORD)          # mov r8, VP_MAGIC
    c += b"\x4d\x39\x46\x10"                                      # cmp [r14+16], r8
    jcc32(b"\x0f\x84", "exp_free_heap")
    c += b"\x4d\x89\x06"                                          # mov [r14], r8 (magic)
    c += b"\x45\x89\x66\x08"                                      # mov [r14+8], r12d (payload_len)

    # Encrypt payload in buf+16 and write FNV-1a crc_tag at [r14+12]
    lea_r9_lbl("key32")
    c += b"\x41\xb8\x01\x00\x00\x00"                              # mov r8d, 1 (encrypt)
    c += b"\x44\x89\xe2"                                          # mov edx, r12d
    c += b"\x49\x8d\x4e\x10"                                      # lea rcx, [r14+16]
    call_lbl("vp_crypt_and_hash")
    c += b"\x41\x89\x46\x0c"                                      # mov [r14+12], eax

    # SetFilePointerEx(rdi, 0, 0, 0)
    c += b"\x48\x89\xf9\x31\xd2\x45\x31\xc0\x45\x31\xc9"
    call_iat("SetFilePointerEx")
    c += b"\x85\xc0"
    jcc32(b"\x0f\x84", "exp_free_heap")

    # WriteFile(rdi, buf, size + 16, &ioBytes, 0)
    c += b"\x48\x89\xf9"                                          # mov rcx, rdi
    c += b"\x4c\x89\xf2"                                          # mov rdx, r14
    c += b"\x45\x8d\x44\x24\x10"                                  # lea r8d, [r12+16]
    c += b"\x4c\x8d\x4c\x24\x60"                                  # lea r9, [rsp+0x60]
    c += b"\x48\xc7\x44\x24\x20\x00\x00\x00\x00"
    call_iat("WriteFile")
    c += b"\x85\xc0"
    jcc32(b"\x0f\x84", "exp_free_heap")
    c += b"\x48\x89\xf9"
    call_iat("SetEndOfFile")

    lbl("exp_free_heap")
    c += b"\x4c\x89\xe9\x31\xd2\x4d\x89\xf0"                      # mov rcx, r13; xor edx, edx; mov r8, r14
    call_iat("HeapFree")
    lbl("exp_close_file")
    c += b"\x48\x89\xf9"                                          # mov rcx, rdi
    call_iat("CloseHandle")
    lbl("exp_free_qstr")
    c += b"\x48\x8d\x4c\x24\x38"                                  # lea rcx, [rsp+0x38]
    call_iat("QString_dtor")
    c += b"\x48\x81\xc4\x90\x00\x00\x00"
    c += b"\x41\x5f\x41\x5e\x41\x5d\x41\x5c\x5f\x5e\x5b\xc3"

    # ------------------------------------------------------------------
    # Wrapper 2: bool vp_get_import_schemes_model(const QUrl* url)
    # 7 pushes (56B -> rsp%16==0) + sub rsp, 0x600 (rsp%16==0)
    # Locals:
    #   [rsp+0x40..0x60]: QString qstrPath (32B)
    #   [rsp+0x60..0x68]: int64 fileSize
    #   [rsp+0x68..0x6C]: uint32 ioBytes
    #   [rsp+0x70..0x80]: uint8 hdr[16]
    #   [rsp+0x80..0xA0]: QString tmpQStr (32B)
    #   [rsp+0xA0..0xB0]: QUrl tmpUrl (16B)
    #   [rsp+0xC0..0x320]: wchar_t tmpPathW[304]
    #   [rsp+0x320..0x5F0]: char tmpPathU8[720]
    # Non-volatile regs:
    #   rbx = url, rbp = tmpFileCreateOrRes, rsi = pathW, rdi = hFile,
    #   r12 = payloadLen, r13 = heap, r14 = buf, r15b = isVpMode / retBool
    # ------------------------------------------------------------------
    c.extend(b"\xcc" * ((-len(c)) & 15))
    lbl("vp_get_import_schemes_model")
    c += b"\x53\x56\x57\x41\x54\x41\x55\x41\x56\x41\x57"          # push rbx,rsi,rdi,r12,r13,r14,r15 (7 pushes -> rsp%16==0)
    c += b"\x48\x81\xec\x00\x06\x00\x00"                          # sub rsp, 0x600
    c += b"\x48\x89\xcb"                                          # mov rbx, rcx (url)

    # r15d = QUrl::hasQuery(url) ? 1 : 0  (1 = Import VPhantom, 0 = Import .cfg)
    call_iat("QUrl_hasQuery")
    c += b"\x44\x0f\xb6\xf8"                                      # movzx r15d, al

    # QUrl::toLocalFile(rbx, &qstrPath)
    c += b"\x48\x8d\x54\x24\x40"
    c += b"\x48\x89\xd9"
    call_iat("QUrl_toLocalFile")

    c += b"\x48\x8d\x4c\x24\x40"
    call_iat("QString_length")
    c += b"\x48\x85\xc0"
    jcc32(b"\x0f\x8e", "imp_ret_false_qstr")

    c += b"\x48\x8d\x4c\x24\x40"
    call_iat("QString_constData")
    c += b"\x48\x89\xc1"                                          # rcx = pathW
    # CreateFileW(pathW, GENERIC_READ=0x80000000, FILE_SHARE_READ=1, 0, OPEN_EXISTING=3, 0x80, 0)
    c += b"\xba\x00\x00\x00\x80"                                  # edx = 0x80000000
    c += b"\x41\xb8\x01\x00\x00\x00"                              # r8d = 1
    c += b"\x45\x31\xc9"                                          # r9d = 0
    c += b"\xc7\x44\x24\x20\x03\x00\x00\x00"
    c += b"\xc7\x44\x24\x28\x80\x00\x00\x00"
    c += b"\x48\xc7\x44\x24\x30\x00\x00\x00\x00"
    call_iat("CreateFileW")
    c += b"\x48\x89\xc7"                                          # rdi = hFile
    c += b"\x48\x83\xf8\xff"
    jcc32(b"\x0f\x84", "imp_open_failed")

    # GetFileSizeEx(rdi, &fileSize)
    c += b"\x48\x8d\x54\x24\x60"
    c += b"\x48\x89\xf9"
    call_iat("GetFileSizeEx")
    c += b"\x85\xc0"
    jcc32(b"\x0f\x84", "imp_ret_false_close")

    # Check mode: if r15d == 0 (.cfg mode), read up to 8 bytes to block VPKM01 files!
    c += b"\x45\x85\xff"
    jcc32(b"\x0f\x85", "imp_vp_mode")

    # .cfg mode: if size < 8 -> valid cfg candidate -> call orig
    c += b"\x48\x83\x7c\x24\x60\x08"                              # cmp qword [rsp+0x60], 8
    jcc32(b"\x0f\x82", "imp_fallback_cfg")
    c += b"\x48\x89\xf9"
    c += b"\x48\x8d\x54\x24\x70"                                  # hdr
    c += b"\x41\xb8\x08\x00\x00\x00"
    c += b"\x4c\x8d\x4c\x24\x68"
    c += b"\x48\xc7\x44\x24\x20\x00\x00\x00\x00"
    call_iat("ReadFile")
    c += b"\x48\x89\xf9"
    call_iat("CloseHandle")
    c += b"\x48\xb8" + struct.pack("<Q", VP_MAGIC_QWORD)
    c += b"\x48\x39\x44\x24\x70"                                  # cmp [rsp+0x70], VP_MAGIC
    jcc32(b"\x0f\x84", "imp_ret_false_qstr")                      # reject .vp under Import .cfg!
    lbl("imp_call_orig_qstr")
    c += b"\x48\x8d\x4c\x24\x40"
    call_iat("QString_dtor")
    c += b"\x48\x89\xd9"                                          # rcx = url
    call_rva(ORIG_IMPORT_RVA)
    c += b"\x0f\xb6\xf8"                                          # movzx edi, al
    jmp_lbl("imp_exit_with_edi")

    lbl("imp_fallback_cfg")
    c += b"\x48\x89\xf9"
    call_iat("CloseHandle")
    jmp_lbl("imp_call_orig_qstr")

    lbl("imp_open_failed")
    c += b"\x45\x85\xff"
    jcc32(b"\x0f\x84", "imp_call_orig_qstr")
    jmp_lbl("imp_ret_false_qstr")

    # VPhantom .vp mode (r15d != 0)
    lbl("imp_vp_mode")
    c += b"\x48\x8b\x44\x24\x60"                                  # rax = fileSize
    c += b"\x48\x83\xf8\x10"                                      # >= 16
    jcc32(b"\x0f\x82", "imp_ret_false_close")
    c += b"\x48\x83\xe8\x10"                                      # payloadLen = fileSize - 16
    c += b"\x48\x85\xc0"
    jcc32(b"\x0f\x8e", "imp_ret_false_close")
    c += b"\x48\x3d\x00\x00\x00\x01"                              # <= 16MB
    jcc32(b"\x0f\x87", "imp_ret_false_close")
    c += b"\x49\x89\xc4"                                          # r12 = payloadLen

    # Read 16-byte header
    c += b"\x48\x89\xf9"
    c += b"\x48\x8d\x54\x24\x70"
    c += b"\x41\xb8\x10\x00\x00\x00"
    c += b"\x4c\x8d\x4c\x24\x68"
    c += b"\x48\xc7\x44\x24\x20\x00\x00\x00\x00"
    call_iat("ReadFile")
    c += b"\x85\xc0"
    jcc32(b"\x0f\x84", "imp_ret_false_close")
    c += b"\x83\x7c\x24\x68\x10"
    jcc32(b"\x0f\x85", "imp_ret_false_close")
    c += b"\x48\xb8" + struct.pack("<Q", VP_MAGIC_QWORD)
    c += b"\x48\x39\x44\x24\x70"
    jcc32(b"\x0f\x85", "imp_ret_false_close")
    c += b"\x44\x39\x64\x24\x78"                                  # hdr.payload_len == fileSize-16
    jcc32(b"\x0f\x85", "imp_ret_false_close")

    # HeapAlloc(GetProcessHeap(), 0, r12)
    call_iat("GetProcessHeap")
    c += b"\x49\x89\xc5\x48\x89\xc1\x31\xd2\x4d\x89\xe0"
    call_iat("HeapAlloc")
    c += b"\x49\x89\xc6\x4d\x85\xf6"
    jcc32(b"\x0f\x84", "imp_ret_false_close")

    # Read payloadLen bytes & close source file
    c += b"\x48\x89\xf9\x4c\x89\xf2\x45\x89\xe0"
    c += b"\x4c\x8d\x4c\x24\x68\x48\xc7\x44\x24\x20\x00\x00\x00\x00"
    call_iat("ReadFile")
    c += b"\x41\x89\xc7"                                          # save ok in r15d temporarily
    c += b"\x48\x89\xf9"
    call_iat("CloseHandle")
    c += b"\x45\x85\xff"
    jcc32(b"\x0f\x84", "imp_free_heap_false")
    c += b"\x44\x39\x64\x24\x68"
    jcc32(b"\x0f\x85", "imp_free_heap_false")

    # Decrypt + verify CRC tag
    lea_r9_lbl("key32")
    c += b"\x45\x31\xc0"                                          # r8d = 0 (decrypt)
    c += b"\x44\x89\xe2"
    c += b"\x4c\x89\xf1"
    call_lbl("vp_crypt_and_hash")
    c += b"\x3b\x44\x24\x7c"                                      # cmp eax, hdr.crc_tag
    jcc32(b"\x0f\x85", "imp_free_heap_false")

    # Build temp file path in %TEMP%: GetTempPathW(260, &tmpPathW) -> eax wchar len
    c += b"\xb9\x04\x01\x00\x00"                                  # ecx = 260
    c += b"\x48\x8d\x94\x24\xc0\x00\x00\x00"                      # rdx = &tmpPathW
    call_iat("GetTempPathW")
    c += b"\x85\xc0"
    jcc32(b"\x0f\x84", "imp_free_heap_false")
    c += b"\x3d\x04\x01\x00\x00"                                  # cmp eax, 260
    jcc32(b"\x0f\x83", "imp_free_heap_false")
    c += b"\x48\x8d\xb4\x44\xc0\x00\x00\x00"                      # lea rsi, [rsp+rax*2+0xc0]
    call_iat("GetTickCount64")
    c += b"\x48\xba" + struct.pack("<Q", 0x005F006900700076)      # L"vpi_"
    c += b"\x48\x89\x16\x48\x83\xc6\x08"                          # mov [rsi], rdx; add rsi, 8
    c += b"\xb9\x08\x00\x00\x00"                                  # 8 nibbles
    lbl("hex_loop")
    c += b"\xc1\xc0\x04"                                          # rol eax, 4
    c += b"\x89\xc2\x83\xe2\x0f\x83\xfa\x09"
    jcc32(b"\x0f\x87", "hex_alpha")
    c += b"\x83\xc2\x30"                                          # +'0'
    jmp_lbl("hex_store")
    lbl("hex_alpha")
    c += b"\x83\xc2\x57"                                          # +'a'-10
    lbl("hex_store")
    c += b"\x66\x89\x16\x48\x83\xc6\x02\xff\xc9"
    jcc32(b"\x0f\x85", "hex_loop")
    c += b"\x48\xba" + struct.pack("<Q", 0x006700660063002e)      # '.','c','f','g' UTF-16LE
    c += b"\x48\x89\x16\x66\xc7\x46\x08\x00\x00"                  # null wchar at +8

    # CreateFileW(&tmpPathW, GENERIC_WRITE=0x40000000, 0, 0, CREATE_ALWAYS=2, 0x100=TEMPORARY, 0)
    c += b"\x48\x8d\x8c\x24\xc0\x00\x00\x00"
    c += b"\xba\x00\x00\x00\x40\x45\x31\xc0\x45\x31\xc9"
    c += b"\xc7\x44\x24\x20\x02\x00\x00\x00"
    c += b"\xc7\x44\x24\x28\x00\x01\x00\x00"
    c += b"\x48\xc7\x44\x24\x30\x00\x00\x00\x00"
    call_iat("CreateFileW")
    c += b"\x48\x89\xc7\x48\x83\xf8\xff"
    jcc32(b"\x0f\x84", "imp_free_heap_false")

    # WriteFile(hTmp, buf, payloadLen, &ioBytes, 0)
    c += b"\x48\x89\xf9\x4c\x89\xf2\x45\x89\xe0"
    c += b"\x4c\x8d\x4c\x24\x68\x48\xc7\x44\x24\x20\x00\x00\x00\x00"
    call_iat("WriteFile")
    c += b"\x41\x89\xc7"                                          # ok
    c += b"\x48\x89\xf9"
    call_iat("CloseHandle")
    # Free decrypted heap buf immediately
    c += b"\x4c\x89\xe9\x31\xd2\x4d\x89\xf0"
    call_iat("HeapFree")
    c += b"\x45\x85\xff"
    jcc32(b"\x0f\x84", "imp_del_tmp_false")

    # Convert tmpPathW -> tmpPathU8, construct QString & QUrl::fromLocalFile
    c += b"\x48\x8d\x8c\x24\xc0\x00\x00\x00"
    c += b"\x48\x8d\x94\x24\x20\x03\x00\x00"
    call_lbl("vp_utf16_to_utf8")
    c += b"\x48\x8d\x8c\x24\x80\x00\x00\x00"                      # QString* tmpQStr
    c += b"\x48\x8d\x94\x24\x20\x03\x00\x00"                      # char* tmpPathU8
    call_iat("QString_ctor_cstr")
    c += b"\x48\x8d\x8c\x24\xa0\x00\x00\x00"                      # QUrl* tmpUrl
    c += b"\x48\x8d\x94\x24\x80\x00\x00\x00"                      # const QString* tmpQStr
    call_iat("QUrl_fromLocalFile")
    c += b"\x48\x8d\x8c\x24\xa0\x00\x00\x00"
    call_rva(ORIG_IMPORT_RVA)
    c += b"\x44\x0f\xb6\xf8"                                      # r15d = bool result
    c += b"\x48\x8d\x8c\x24\xa0\x00\x00\x00"
    call_iat("QUrl_dtor")
    c += b"\x48\x8d\x8c\x24\x80\x00\x00\x00"
    call_iat("QString_dtor")
    c += b"\x48\x8d\x8c\x24\xc0\x00\x00\x00"
    call_iat("DeleteFileW")
    c += b"\x44\x89\xff"                                          # edi = r15d
    c += b"\x48\x8d\x4c\x24\x40"
    call_iat("QString_dtor")
    jmp_lbl("imp_exit_with_edi")

    lbl("imp_del_tmp_false")
    c += b"\x48\x8d\x8c\x24\xc0\x00\x00\x00"
    call_iat("DeleteFileW")
    jmp_lbl("imp_ret_false_qstr")

    lbl("imp_free_heap_false")
    c += b"\x4c\x89\xe9\x31\xd2\x4d\x89\xf0"
    call_iat("HeapFree")
    jmp_lbl("imp_ret_false_qstr")

    lbl("imp_ret_false_close")
    c += b"\x48\x89\xf9"
    call_iat("CloseHandle")
    lbl("imp_ret_false_qstr")
    c += b"\x48\x8d\x4c\x24\x40"
    call_iat("QString_dtor")
    c += b"\x31\xff"                                              # xor edi, edi
    lbl("imp_exit_with_edi")
    c += b"\x89\xf8"                                              # mov eax, edi
    c += b"\x48\x81\xc4\x00\x06\x00\x00"
    c += b"\x41\x5f\x41\x5e\x41\x5d\x41\x5c\x5f\x5e\x5b\xc3"

    # Patch internal label fixups
    for fix_pos, end_pos, tgt in fixups:
        disp = labels[tgt] - (cave_rva + end_pos)
        struct.pack_into("<i", c, fix_pos, disp)

    assert len(c) <= 0x1000, f".vpui codec overflow: {len(c)}"
    buf[cave_foff : cave_foff + len(c)] = c

    # Redirect KmmBackend callers in .text -> .vpui wrappers
    for call_site_rva, orig_target, hook_lbl in [
        (0x3C1AC5, ORIG_EXPORT_RVA, "vp_on_schemes_export"),
        (0x3C37B5, ORIG_EXPORT_RVA, "vp_on_schemes_export"),
        (0x3C1B0B, ORIG_IMPORT_RVA, "vp_get_import_schemes_model"),
        (0x3C3270, ORIG_IMPORT_RVA, "vp_get_import_schemes_model"),
    ]:
        site_off = call_site_rva - 0xC00
        assert buf[site_off] == 0xE8
        got_tgt = call_site_rva + 5 + struct.unpack_from("<i", buf, site_off + 1)[0]
        assert got_tgt == orig_target, f"Unexpected target at 0x{call_site_rva:x}: 0x{got_tgt:x}"
        buf[site_off + 1 : site_off + 5] = rel32(call_site_rva, 5, labels[hook_lbl])
    print(f"Injected .vp codec @ RVA 0x{cave_rva:x} ({len(c)} bytes): export=0x{labels['vp_on_schemes_export']:x}, import=0x{labels['vp_get_import_schemes_model']:x}")


def patch_og_native():
    orig = scratch / "HD-Opengl-Native.dll.orig"
    buf = bytearray(orig.read_bytes())
    _, opt_off, base, secs = pe_sections(buf)

    code_off, code_rva = 0xC8AB0, 0xC96B0
    data_off, data_rva = 0x5B60C0, 0x5B82C0
    fps_rva = 0x638768
    iat_gpa = 0xCA088
    iat_gmhw = 0xCA1B8

    assert buf[code_off : code_off + 336] == b"\x00" * 336
    assert buf[data_off : data_off + 200] == b"\x00" * 200

    # Data layout in .data cave (0x5b82c0):
    # +0x00: qword g_view
    # +0x10: K32_W
    # +0x30: CREATE_FM_A
    # +0x50: MAP_VOF_A
    # +0x68: NAME_A
    off_k32 = 0x10
    off_cfm = 0x30
    off_mvof = 0x50
    off_name = 0x68
    buf[data_off + off_k32 : data_off + off_k32 + len(K32_W)] = K32_W
    buf[data_off + off_cfm : data_off + off_cfm + len(CREATE_FM_A)] = CREATE_FM_A
    buf[data_off + off_mvof : data_off + off_mvof + len(MAP_VOF_A)] = MAP_VOF_A
    buf[data_off + off_name : data_off + off_name + len(NAME_A)] = NAME_A

    code = bytearray()
    def cur_rva():
        return code_rva + len(code)

    # Fast path
    code += b"\x48\x8b\x05" + rel32(cur_rva(), 7, data_rva)  # mov rax, [g_view]
    code += b"\x48\x85\xc0"                                  # test rax, rax
    jz_init = len(code)
    code += b"\x74\x00"                                      # jz init
    code += b"\x8b\x0d" + rel32(cur_rva(), 6, fps_rva)       # mov ecx, [fps_rva]
    code += b"\x89\x08"                                      # mov [rax], ecx
    code += b"\xc3"                                          # ret

    init_off = len(code)
    code[jz_init + 1] = init_off - (jz_init + 2)
    # Slow init: push rbx; sub rsp, 0x40
    code += b"\x53"                                          # push rbx
    code += b"\x48\x83\xec\x40"                              # sub rsp, 0x40
    code += b"\x48\x8d\x0d" + rel32(cur_rva(), 7, data_rva + off_k32)
    code += b"\xff\x15" + rel32(cur_rva(), 6, iat_gmhw)      # GetModuleHandleW(L"kernel32.dll")
    code += b"\x48\x89\xc3"                                  # mov rbx, rax
    code += b"\x48\x85\xc0"                                  # test rax, rax
    jz_fail1 = len(code)
    code += b"\x0f\x84\x00\x00\x00\x00"
    # Resolve MapViewOfFile -> save at [rsp+0x30]
    code += b"\x48\x89\xd9"                                  # mov rcx, rbx
    code += b"\x48\x8d\x15" + rel32(cur_rva(), 7, data_rva + off_mvof)
    code += b"\xff\x15" + rel32(cur_rva(), 6, iat_gpa)
    code += b"\x48\x85\xc0"
    jz_fail2 = len(code)
    code += b"\x0f\x84\x00\x00\x00\x00"
    code += b"\x48\x89\x44\x24\x30"                          # mov [rsp+0x30], rax
    # Resolve CreateFileMappingA
    code += b"\x48\x89\xd9"                                  # mov rcx, rbx
    code += b"\x48\x8d\x15" + rel32(cur_rva(), 7, data_rva + off_cfm)
    code += b"\xff\x15" + rel32(cur_rva(), 6, iat_gpa)
    code += b"\x48\x85\xc0"
    jz_fail3 = len(code)
    code += b"\x0f\x84\x00\x00\x00\x00"
    # CreateFileMappingA(-1, 0, 4, 0, 16, NAME_A)
    code += b"\x48\x8d\x0d" + rel32(cur_rva(), 7, data_rva + off_name)
    code += b"\x48\x89\x4c\x24\x28"                          # mov [rsp+0x28], rcx
    code += b"\xc7\x44\x24\x20\x10\x00\x00\x00"              # mov dword [rsp+0x20], 16
    code += b"\x45\x31\xc9"                                  # xor r9d, r9d
    code += b"\x41\xb8\x04\x00\x00\x00"                      # mov r8d, 4
    code += b"\x31\xd2"                                      # xor edx, edx
    code += b"\x48\x83\xc9\xff"                              # or rcx, -1
    code += b"\xff\xd0"                                      # call rax
    code += b"\x48\x85\xc0"
    jz_fail4 = len(code)
    code += b"\x74\x00"
    # MapViewOfFile(hMap, 6=READ|WRITE, 0, 0, 0)
    code += b"\x48\x89\xc1"                                  # mov rcx, rax
    code += b"\x45\x31\xc9"
    code += b"\x45\x31\xc0"
    code += b"\x4c\x89\x44\x24\x20"                          # mov qword [rsp+0x20], r8 (0)
    code += b"\xba\x06\x00\x00\x00"                          # mov edx, 6
    code += b"\xff\x54\x24\x30"                              # call qword [rsp+0x30]
    code += b"\x48\x89\x05" + rel32(cur_rva(), 7, data_rva)  # mov [g_view], rax
    code += b"\x48\x85\xc0"
    jz_fail5 = len(code)
    code += b"\x74\x00"
    code += b"\x8b\x0d" + rel32(cur_rva(), 6, fps_rva)       # mov ecx, [fps_rva]
    code += b"\x89\x08"                                      # mov [rax], ecx

    out_off = len(code)
    for pos in (jz_fail1, jz_fail2, jz_fail3):
        struct.pack_into("<i", code, pos + 2, out_off - (pos + 6))
    for pos in (jz_fail4, jz_fail5):
        code[pos + 1] = out_off - (pos + 2)
    code += b"\x48\x83\xc4\x40"                              # add rsp, 0x40
    code += b"\x5b"                                          # pop rbx
    code += b"\xc3"                                          # ret

    assert len(code) <= 336, f"HD-Opengl-Native cave overflow: {len(code)}"
    buf[code_off : code_off + len(code)] = code

    # Replace drawText call at RVA 0x881df (foff 0x875df) -> publish_fps_hook (skipping pixel HUD)
    call_off, call_rva = 0x875DF, 0x881DF
    assert buf[call_off] == 0xE8, hex(buf[call_off])
    buf[call_off : call_off + 5] = b"\xe8" + rel32(call_rva, 5, code_rva)

    csum = compute_pe_checksum(buf, opt_off + 64)
    struct.pack_into("<I", buf, opt_off + 64, csum)
    for dst in (pf / "HD-Opengl-Native.dll", engine / "HD-Opengl-Native.dll"):
        dst.write_bytes(buf)
    disasm_verify(buf, code_off, len(code), base + code_rva, "HD-Opengl-Native publish_fps")


def patch_lib_opengl_render():
    orig = scratch / "libOpenglRender.dll.orig"
    buf = bytearray(orig.read_bytes())
    _, opt_off, base, secs = pe_sections(buf)

    code_off, code_rva = 0x470B80, 0x471780
    rdata_off, rdata_rva = 0x6C9D00, 0x6CB100
    data_off, data_rva = 0xBB3FD0, 0xBB61D0
    fps_rva = 0xBB7BC8
    iat_create_fm_w = 0x472248
    iat_map_vof = 0x472250

    assert buf[code_off : code_off + 128] == b"\x00" * 128
    assert buf[rdata_off : rdata_off + len(NAME_W)] == b"\x00" * len(NAME_W)
    assert buf[data_off : data_off + 8] == b"\x00" * 8

    buf[rdata_off : rdata_off + len(NAME_W)] = NAME_W

    code = bytearray()
    def cur_rva():
        return code_rva + len(code)

    code += b"\x48\x8b\x05" + rel32(cur_rva(), 7, data_rva)
    code += b"\x48\x85\xc0"
    jz_init = len(code)
    code += b"\x74\x00"
    code += b"\x8b\x0d" + rel32(cur_rva(), 6, fps_rva)
    code += b"\x89\x08"
    code += b"\xc3"

    init_off = len(code)
    code[jz_init + 1] = init_off - (jz_init + 2)
    code += b"\x48\x83\xec\x38"
    # CreateFileMappingW(-1, 0, 4, 0, 16, L"Local\\VPhantomLiveFps")
    code += b"\x48\x8d\x0d" + rel32(cur_rva(), 7, rdata_rva)
    code += b"\x48\x89\x4c\x24\x28"
    code += b"\xc7\x44\x24\x20\x10\x00\x00\x00"
    code += b"\x45\x31\xc9"
    code += b"\x41\xb8\x04\x00\x00\x00"
    code += b"\x31\xd2"
    code += b"\x48\x83\xc9\xff"
    code += b"\xff\x15" + rel32(cur_rva(), 6, iat_create_fm_w)
    code += b"\x48\x85\xc0"
    jz_fail1 = len(code)
    code += b"\x74\x00"
    # MapViewOfFile(hMap, 6=READ|WRITE, 0, 0, 0)
    code += b"\x48\x89\xc1"
    code += b"\x45\x31\xc9"
    code += b"\x45\x31\xc0"
    code += b"\x4c\x89\x44\x24\x20"
    code += b"\xba\x06\x00\x00\x00"
    code += b"\xff\x15" + rel32(cur_rva(), 6, iat_map_vof)
    code += b"\x48\x89\x05" + rel32(cur_rva(), 7, data_rva)
    code += b"\x48\x85\xc0"
    jz_fail2 = len(code)
    code += b"\x74\x00"
    code += b"\x8b\x0d" + rel32(cur_rva(), 6, fps_rva)
    code += b"\x89\x08"

    out_off = len(code)
    code[jz_fail1 + 1] = out_off - (jz_fail1 + 2)
    code[jz_fail2 + 1] = out_off - (jz_fail2 + 2)
    code += b"\x48\x83\xc4\x38"
    code += b"\xc3"

    assert len(code) <= 128, f"libOpenglRender cave overflow: {len(code)}"
    buf[code_off : code_off + len(code)] = code

    call_off, call_rva = 0x1A9F8B, 0x1AAB8B
    assert buf[call_off] == 0xE8, hex(buf[call_off])
    buf[call_off : call_off + 5] = b"\xe8" + rel32(call_rva, 5, code_rva)

    csum = compute_pe_checksum(buf, opt_off + 64)
    struct.pack_into("<I", buf, opt_off + 64, csum)
    for dst in (pf / "libOpenglRender.dll", engine / "libOpenglRender.dll"):
        dst.write_bytes(buf)
    disasm_verify(buf, code_off, len(code), base + code_rva, "libOpenglRender publish_fps")


if __name__ == "__main__":
    subprocess.run(["taskkill", "/F", "/IM", "HD-Player.exe"], capture_output=True)
    subprocess.run(["python", str(scratch / "check_qml_edits.py")], check=True)
    subprocess.run(["python", str(scratch / "pack_rcc_pe.py")], check=True)
    patched_hd = scratch / "HD-Player.patched.exe"
    patch_hd_player(patched_hd)
    for dst in (pf / "HD-Player.exe", engine / "HD-Player.exe"):
        shutil.copy2(patched_hd, dst)
    patch_og_native()
    patch_lib_opengl_render()
    print("All FPS footer bridge binaries patched and deployed!")
