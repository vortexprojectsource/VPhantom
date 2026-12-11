import pathlib
import struct
import capstone

IAT_GET_CURRENT_PROCESS = 0xDB22A0
IAT_GET_MODULE_HANDLE_A = 0xDB22C8
IAT_GET_PROC_ADDRESS    = 0xDB22D0
IAT_LOAD_LIBRARY_A      = 0xDB27C0

HOOK_RVA   = 0xC810D9   # `e9 e2 fd ff ff` (`jmp 0x140c80ec0`) right after __security_init_cookie
TARGET_RVA = 0xC80EC0   # `__scrt_common_main_seh`


def find_vpui_cave(buf: bytes, size_needed: int = 0x300):
    pe = struct.unpack_from("<I", buf, 0x3C)[0]
    nsec = struct.unpack_from("<H", buf, pe + 6)[0]
    opt = pe + 24
    osz = struct.unpack_from("<H", buf, pe + 20)[0]
    base = struct.unpack_from("<Q", buf, opt + 24)[0]
    sec0 = opt + osz
    for i in range(nsec):
        o = sec0 + i * 40
        nm = buf[o : o + 8].rstrip(b"\x00").decode("latin1")
        if nm == ".vpui":
            vsz, va, rsz, rp = struct.unpack_from("<4I", buf, o + 8)
            start = (rp + vsz - 0x900 + 15) & ~15
            end = rp + rsz - size_needed
            for off in range(max(rp, start), end + 1, 16):
                if buf[off : off + size_needed] == b"\x00" * size_needed:
                    return base, opt, off, va + (off - rp)
    raise RuntimeError("No free cave found in .vpui")


def compute_pe_checksum(buf: bytearray, csum_off: int) -> int:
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


def patch_host_perf(exe_path: pathlib.Path, verify_disasm: bool = True):
    buf = bytearray(exe_path.read_bytes())
    pe = struct.unpack_from("<I", buf, 0x3C)[0]
    nsec = struct.unpack_from("<H", buf, pe + 6)[0]
    opt = pe + 24
    osz = struct.unpack_from("<H", buf, pe + 20)[0]
    sec0 = opt + osz
    hook_foff = None
    for i in range(nsec):
        vsz, va, rsz, rp = struct.unpack_from("<4I", buf, sec0 + i * 40 + 8)
        if va <= HOOK_RVA < va + max(vsz, rsz):
            hook_foff = rp + (HOOK_RVA - va)
            break
    assert hook_foff is not None
    expected_jmp = b"\xe9" + struct.pack("<i", TARGET_RVA - (HOOK_RVA + 5))
    assert buf[hook_foff : hook_foff + 5] == expected_jmp, f"Hook bytes mismatch: {buf[hook_foff:hook_foff+5].hex()}"

    base, opt_off, cave_foff, cave_rva = find_vpui_cave(buf, 0x300)

    c = bytearray()
    labels = {}
    fixups = []  # (rel32_pos, ins_end_pos, target_lbl)

    def here():
        return cave_rva + len(c)

    def lbl(name):
        labels[name] = here()

    def rel32(op_rva, ins_len, target_rva):
        return struct.pack("<i", target_rva - (op_rva + ins_len))

    def call_iat(iat_rva):
        c.extend(b"\xff\x15" + rel32(here() - 2 + 2 - 2, 6, iat_rva))  # here()-0 is opcode start! Wait simplify:

    # Redefine cleanly without confusion
    c = bytearray()
    def cur_rva(): return cave_rva + len(c)
    def emit_call_iat(iat_rva):
        pos = cur_rva()
        c.extend(b"\xff\x15" + struct.pack("<i", iat_rva - (pos + 6)))
    def emit_lea_rdx_lbl(name):
        c.extend(b"\x48\x8d\x15")
        fixups.append((len(c), len(c) + 4, name))
        c.extend(b"\x00\x00\x00\x00")
    def emit_lea_rcx_lbl(name):
        c.extend(b"\x48\x8d\x0d")
        fixups.append((len(c), len(c) + 4, name))
        c.extend(b"\x00\x00\x00\x00")
    def emit_jcc8(op, target_offset):
        c.extend(bytes([op, (target_offset - (len(c) + 2)) & 0xFF]))
    def emit_jcc_lbl(op2, name):
        c.extend(op2)
        fixups.append((len(c), len(c) + 4, name))
        c.extend(b"\x00\x00\x00\x00")
    def emit_jmp_lbl(name):
        c.append(0xE9)
        fixups.append((len(c), len(c) + 4, name))
        c.extend(b"\x00\x00\x00\x00")

    # Entry stub at cave_rva
    c += b"\x53\x56\x57\x41\x54"                  # push rbx, rsi, rdi, r12
    c += b"\x48\x81\xec\x38\x08\x00\x00"          # sub rsp, 0x838 (16-byte aligned!)

    # rbx = GetCurrentProcess(), r12 = GetModuleHandleA("kernel32.dll")
    emit_call_iat(IAT_GET_CURRENT_PROCESS)
    c += b"\x48\x89\xc3"                          # mov rbx, rax
    emit_lea_rcx_lbl("s_k32")
    emit_call_iat(IAT_GET_MODULE_HANDLE_A)
    c += b"\x49\x89\xc4"                          # mov r12, rax
    c += b"\x4d\x85\xe4"                          # test r12, r12
    emit_jcc_lbl(b"\x0f\x84", "done_all")         # jz done_all

    # 1. SetPriorityClass(hProc, HIGH_PRIORITY_CLASS=0x80)
    c += b"\x4c\x89\xe1"                          # mov rcx, r12
    emit_lea_rdx_lbl("s_setprio")
    emit_call_iat(IAT_GET_PROC_ADDRESS)
    c += b"\x48\x85\xc0"                          # test rax, rax
    emit_jcc_lbl(b"\x0f\x84", "skip_prio")
    c += b"\x48\x89\xd9"                          # mov rcx, rbx
    c += b"\xba\x80\x00\x00\x00"                  # mov edx, 0x80 (HIGH_PRIORITY_CLASS)
    c += b"\xff\xd0"                              # call rax
    lbl("skip_prio")

    # 2. SetProcessInformation(hProc, 4, &pts={1,1,0}, 12)
    c += b"\x4c\x89\xe1"                          # mov rcx, r12
    emit_lea_rdx_lbl("s_setpinfo")
    emit_call_iat(IAT_GET_PROC_ADDRESS)
    c += b"\x48\x85\xc0"
    emit_jcc_lbl(b"\x0f\x84", "skip_pinfo")
    c += b"\xc7\x44\x24\x20\x01\x00\x00\x00"      # mov dword [rsp+0x20], 1 (Version=1)
    c += b"\xc7\x44\x24\x24\x01\x00\x00\x00"      # mov dword [rsp+0x24], 1 (ControlMask=1)
    c += b"\xc7\x44\x24\x28\x00\x00\x00\x00"      # mov dword [rsp+0x28], 0 (StateMask=0 -> disable EcoQoS!)
    c += b"\x48\x89\xd9"                          # mov rcx, rbx
    c += b"\xba\x04\x00\x00\x00"                  # mov edx, 4 (ProcessPowerThrottling)
    c += b"\x4c\x8d\x44\x24\x20"                  # lea r8, [rsp+0x20]
    c += b"\x41\xb9\x0c\x00\x00\x00"              # mov r9d, 12
    c += b"\xff\xd0"                              # call rax
    lbl("skip_pinfo")

    # 3. Allow Windows Thread Director to schedule across all P+E cores (avoid HT contention with vCPUs)
    # (P-core isolation skipped: SetPriorityClass=HIGH + NoEcoQoS + timeBeginPeriod(1) give best 1% Low)
    if False:
        c += b"\x4c\x89\xe1"                      # mov rcx, r12
        emit_lea_rdx_lbl("s_cpuset")
        emit_call_iat(IAT_GET_PROC_ADDRESS)
        c += b"\x48\x89\xc6"                      # mov rsi, rax
        c += b"\x48\x85\xf6"                      # test rsi, rsi
        emit_jcc_lbl(b"\x0f\x84", "skip_aff")
        c += b"\x4c\x89\xe1"                      # mov rcx, r12
        emit_lea_rdx_lbl("s_setaff")
        emit_call_iat(IAT_GET_PROC_ADDRESS)
        c += b"\x48\x89\xc7"                      # mov rdi, rax
        c += b"\x48\x85\xff"                      # test rdi, rdi
        emit_jcc_lbl(b"\x0f\x84", "skip_aff")

        c += b"\xc7\x44\x24\x2c\x00\x00\x00\x00"
        c += b"\x48\xc7\x44\x24\x20\x00\x00\x00\x00"
        c += b"\x48\x8d\x4c\x24\x30"
        c += b"\xba\x00\x08\x00\x00"
        c += b"\x4c\x8d\x44\x24\x2c"
        c += b"\x45\x31\xc9"
        c += b"\xff\xd6"
        c += b"\x85\xc0"
        emit_jcc_lbl(b"\x0f\x84", "skip_aff")
        c += b"\x44\x8b\x4c\x24\x2c"
        c += b"\x45\x85\xc9"
        emit_jcc_lbl(b"\x0f\x84", "skip_aff")
        c += b"\x41\x81\xf9\x00\x08\x00\x00"
        emit_jcc_lbl(b"\x0f\x87", "skip_aff")

        c += b"\x45\x31\xd2"
        c += b"\x45\x31\xdb"
        c += b"\x45\x31\xc0"
        c += b"\x31\xc0"
        c += b"\x48\x8d\x74\x24\x30"
        lbl("cpuset_loop")
        c += b"\x44\x39\xc8"
        emit_jcc_lbl(b"\x0f\x83", "cpuset_end")
        c += b"\x8b\x14\x06"
        c += b"\x83\xfa\x18"
        emit_jcc_lbl(b"\x0f\x82", "cpuset_end")
        c += b"\x0f\xb6\x4c\x06\x0e"
        c += b"\x83\xf9\x40"
        emit_jcc_lbl(b"\x0f\x83", "next_rec")
        c += b"\x49\x0f\xab\xca"
        c += b"\x80\x7c\x06\x12\x00"
        emit_jcc_lbl(b"\x0f\x84", "next_rec")
        c += b"\x49\x0f\xab\xcb"
        c += b"\x41\xff\xc0"
        lbl("next_rec")
        c += b"\x01\xd0"
        emit_jmp_lbl("cpuset_loop")

        lbl("cpuset_end")
        c += b"\x4d\x85\xdb"
        emit_jcc_lbl(b"\x0f\x84", "skip_aff")
        c += b"\x4d\x39\xd3"
        emit_jcc_lbl(b"\x0f\x84", "skip_aff")
        c += b"\x41\x83\xf8\x04"
        emit_jcc_lbl(b"\x0f\x82", "skip_aff")
        c += b"\x48\x89\xd9"
        c += b"\x4c\x89\xda"
        c += b"\xff\xd7"
        lbl("skip_aff")

    # 4. LoadLibraryA("winmm.dll") -> timeBeginPeriod(1)
    emit_lea_rcx_lbl("s_winmm")
    emit_call_iat(IAT_LOAD_LIBRARY_A)
    c += b"\x48\x85\xc0"
    emit_jcc_lbl(b"\x0f\x84", "done_all")
    c += b"\x48\x89\xc1"                          # mov rcx, rax
    emit_lea_rdx_lbl("s_tbp")
    emit_call_iat(IAT_GET_PROC_ADDRESS)
    c += b"\x48\x85\xc0"
    emit_jcc_lbl(b"\x0f\x84", "done_all")
    c += b"\xb9\x01\x00\x00\x00"                  # mov ecx, 1
    c += b"\xff\xd0"                              # call rax

    lbl("done_all")
    c += b"\x48\x81\xc4\x38\x08\x00\x00"          # add rsp, 0x838
    c += b"\x41\x5c\x5f\x5e\x5b"                  # pop r12, rdi, rsi, rbx
    end_rva = cur_rva()
    c += b"\xe9" + struct.pack("<i", TARGET_RVA - (end_rva + 5))

    code_end = len(c)
    # Null-terminated ASCII strings appended right after code
    for name, s in [
        ("s_k32",      b"kernel32.dll\x00"),
        ("s_setprio",  b"SetPriorityClass\x00"),
        ("s_setpinfo", b"SetProcessInformation\x00"),
        ("s_cpuset",   b"GetSystemCpuSetInformation\x00"),
        ("s_setaff",   b"SetProcessAffinityMask\x00"),
        ("s_winmm",    b"winmm.dll\x00"),
        ("s_tbp",      b"timeBeginPeriod\x00"),
    ]:
        lbl(name)
        c += s

    for fpos, fend, target_lbl in fixups:
        src_end_rva = cave_rva + fend
        struct.pack_into("<i", c, fpos, labels[target_lbl] - src_end_rva)

    assert len(c) <= 0x300, f"Stub size exceeded cave: {len(c)}"
    buf[cave_foff : cave_foff + len(c)] = c
    buf[hook_foff : hook_foff + 5] = b"\xe9" + struct.pack("<i", cave_rva - (HOOK_RVA + 5))

    csum = compute_pe_checksum(buf, opt_off + 64)
    struct.pack_into("<I", buf, opt_off + 64, csum)
    exe_path.write_bytes(buf)

    if verify_disasm:
        md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64)
        print(f"Patched host perf stub @ VA 0x{base + cave_rva:x} (code={code_end}B, total={len(c)}B, csum=0x{csum:08x})")
        for ins in md.disasm(bytes(c[:code_end]), base + cave_rva):
            print(f"  0x{ins.address:x}: {ins.mnemonic:8s} {ins.op_str}")


if __name__ == "__main__":
    p = pathlib.Path(r"C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148\scratch\HD-Player.patched.exe")
    patch_host_perf(p, verify_disasm=True)