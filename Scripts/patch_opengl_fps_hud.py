import pathlib
import shutil
import struct
from PIL import Image, ImageDraw, ImageFont

scratch = pathlib.Path(r"C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148\scratch")
pf = pathlib.Path(r"c:\Users\vik\Documents\VPhantom Emulator\VPhantom Project\ProgramFiles")
engine = pathlib.Path(r"C:\Users\vik\AppData\Local\Programs\VPhantom\Engine")


def compute_pe_checksum(buf: bytes, csum_off: int) -> int:
    total = 0
    n = len(buf)
    for i in range(0, n - (n & 1), 2):
        if i == csum_off or i == csum_off + 2:
            continue
        total += buf[i] | (buf[i + 1] << 8)
        total = (total & 0xFFFFFFFF) + (total >> 32)
    if n & 1:
        total += buf[-1]
    total = (total & 0xFFFF) + (total >> 16)
    total = (total & 0xFFFF) + (total >> 16)
    return (total + n) & 0xFFFFFFFF


def build_vphantom_atlas_top_half() -> bytes:
    """Render crisp 16x16 glyph cells (ASCII 0x20..0x7E) into rows 2..7 of a 256x256 GL_RGB atlas."""
    atlas = Image.new("RGB", (256, 128), (18, 13, 30))
    draw = ImageDraw.Draw(atlas)
    try:
        font = ImageFont.truetype(r"C:\Windows\Fonts\consolab.ttf", 12)
    except Exception:
        font = ImageFont.load_default()

    # Cell UV renders pixels dx=2..14 (width 12), dy=1..15 (height 14).
    # Draw dark obsidian-violet fill + top/bottom violet accent hairlines across rows 2..7.
    for code in range(0x20, 0x7F):
        r, c = code >> 4, code & 15
        cx, cy = c * 16, r * 16
        draw.rectangle((cx, cy, cx + 15, cy + 15), fill=(17, 13, 28))
        draw.line((cx, cy + 1, cx + 15, cy + 1), fill=(139, 92, 246))
        draw.line((cx, cy + 14, cx + 15, cy + 14), fill=(91, 33, 182))

        ch = chr(code)
        if ch == " ":
            continue
        # Bright ice-white for digits, soft lavender-violet for letters/symbols
        fg = (248, 250, 255) if ch.isdigit() else (196, 181, 253)
        bbox = draw.textbbox((0, 0), ch, font=font)
        tw, th = bbox[2] - bbox[0], bbox[3] - bbox[1]
        tx = cx + 2 + (12 - tw) // 2 - bbox[0]
        ty = cy + 2 + (11 - th) // 2 - bbox[1]
        draw.text((tx, ty), ch, font=font, fill=fg)

    atlas.save(scratch / "vphantom_font_atlas_top.png")
    return atlas.tobytes()


def encode_movss_rip(modrm_byte: int, instr_rva: int, target_rva: int) -> bytes:
    disp = target_rva - (instr_rva + 8)
    return bytes([0xF3, 0x0F, 0x10, modrm_byte]) + struct.pack("<i", disp)


def patch_dll(dll_name: str, is_og_native: bool):
    orig_bak = scratch / f"{dll_name}.orig"
    if not orig_bak.exists():
        shutil.copy2(pf / dll_name, orig_bak)
    buf = bytearray(orig_bak.read_bytes())

    pe_off = struct.unpack_from("<I", buf, 0x3C)[0]
    opt_off = pe_off + 24

    top_half = build_vphantom_atlas_top_half()

    if is_og_native:
        # Format string: "FPS %3d\0" -> "%3d FPS\0"
        fmt_off = 0x100680
        assert buf[fmt_off : fmt_off + 8] == b"FPS %3d\x00", buf[fmt_off : fmt_off + 8]
        buf[fmt_off : fmt_off + 8] = b"%3d FPS\x00"

        # Font atlas (.data VA 0x11a000, file offset 0x117e00, GL_RGB 3 bytes/px -> row stride 768)
        atlas_off = 0x117E00
        atlas_rva = 0x11A000
        # Overwrite rows 2..7 (0x20..0x7F -> offset 32*256*3 = 0x6000 .. 0x18000)
        buf[atlas_off + 0x6000 : atlas_off + 0x18000] = top_half[0x6000:0x18000]

        # Store 4 float32s in NUL cell 0x00 (byte 0..16): X, Y, charH (xmm3), charW ([rsp+20h])
        # Top-Right inset in OpenGL NDC [-1, +1]: 7 chars * 0.019 = 0.133 -> x=0.858..0.991, y=0.942..0.984
        struct.pack_into("<4f", buf, atlas_off, 0.858, 0.942, 0.042, 0.019)

        # Patch code block file 0x8759e..0x875d9 (RVA 0x8819e..0x881d9, 59 bytes)
        code_off = 0x8759E
        code_rva = 0x8819E
        orig_len = 0x875D9 - 0x8759E  # 59 bytes
        assert buf[code_off : code_off + 4] == b"\xf3\x0f\x10\x0d"

        patch = bytearray()
        patch += encode_movss_rip(0x0D, code_rva + len(patch), atlas_rva + 0)   # xmm1 = X
        patch += b"\x0f\x28\xb4\x24\xe0\x01\x00\x00"                          # movaps xmm6, [rsp+1e0h]
        patch += encode_movss_rip(0x15, code_rva + len(patch), atlas_rva + 4)   # xmm2 = Y
        patch += b"\x89\x7c\x24\x28"                                          # mov [rsp+28h], edi
        patch += encode_movss_rip(0x1D, code_rva + len(patch), atlas_rva + 8)   # xmm3 = charH
        patch += encode_movss_rip(0x05, code_rva + len(patch), atlas_rva + 12)  # xmm0 = charW -> [rsp+20h]
        assert len(patch) <= orig_len
        patch += b"\x90" * (orig_len - len(patch))
        buf[code_off : code_off + orig_len] = patch
    else:
        # libOpenglRender.dll
        fmt_off = 0x5743A8
        assert buf[fmt_off : fmt_off + 8] == b"FPS %3d\x00", buf[fmt_off : fmt_off + 8]
        buf[fmt_off : fmt_off + 8] = b"%3d FPS\x00"

        atlas_off = 0x6CA120
        atlas_rva = 0x6CC320
        buf[atlas_off + 0x6000 : atlas_off + 0x18000] = top_half[0x6000:0x18000]
        struct.pack_into("<4f", buf, atlas_off, 0.858, 0.942, 0.042, 0.019)

        # Preserve `lea rcx, [0x180bb7b50]` at file 0x1a9f4d..0x1a9f54 (exact 7 bytes!)
        code_off = 0x1A9F45
        code_rva = 0x1AAB45
        orig_len = 0x1A9F85 - 0x1A9F45  # 64 bytes
        lea_rcx_bytes = bytes(buf[0x1A9F4D:0x1A9F54])
        assert lea_rcx_bytes[:3] == b"\x48\x8d\x0d"

        patch = bytearray()
        patch += encode_movss_rip(0x0D, code_rva + len(patch), atlas_rva + 0)   # xmm1 = X (8 bytes -> lands exact at 0x1a9f4d!)
        assert len(patch) == 8
        patch += lea_rcx_bytes                                                # lea rcx, [...] (7 bytes)
        patch += b"\x0f\x28\xb4\x24\xe0\x01\x00\x00"                          # movaps xmm6, [rsp+1e0h]
        patch += encode_movss_rip(0x15, code_rva + len(patch), atlas_rva + 4)   # xmm2 = Y
        patch += encode_movss_rip(0x1D, code_rva + len(patch), atlas_rva + 8)   # xmm3 = charH
        patch += encode_movss_rip(0x05, code_rva + len(patch), atlas_rva + 12)  # xmm0 = charW -> [rsp+20h]
        assert len(patch) <= orig_len
        patch += b"\x90" * (orig_len - len(patch))
        buf[code_off : code_off + orig_len] = patch

    csum = compute_pe_checksum(buf, opt_off + 64)
    struct.pack_into("<I", buf, opt_off + 64, csum)

    for dst in (pf / dll_name, engine / dll_name):
        dst.write_bytes(buf)
    print(f"Patched {dll_name}: csum=0x{csum:08x}, len={len(buf)}")


if __name__ == "__main__":
    patch_dll("HD-Opengl-Native.dll", True)
    patch_dll("libOpenglRender.dll", False)
