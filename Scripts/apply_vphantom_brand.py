import ctypes
from ctypes import wintypes
import io
import os
import re
import shutil
import struct
from PIL import Image, ImageDraw, ImageFilter, ImageFont

ROOT = r"c:\Users\vik\Documents\VPhantom Emulator"
PROJ = os.path.join(ROOT, "VPhantom Project")
LOGO_PNG = os.path.join(ROOT, "Logo.png")
WALL_INST = os.path.join(ROOT, "Installer Wallpaper.jpg")
WALL_EMU = os.path.join(ROOT, "Wallpaper Emulator.jpg")

FONT_BOLD = r"C:\Windows\Fonts\segoeuib.ttf"
FONT_SEMI = r"C:\Windows\Fonts\segoeuisl.ttf"

vp_logo = Image.open(LOGO_PNG).convert("RGBA")
wall_inst = Image.open(WALL_INST).convert("RGB")
wall_emu = Image.open(WALL_EMU).convert("RGB")


def fit_cover(im: Image.Image, target_w: int, target_h: int) -> Image.Image:
    sw, sh = im.size
    scale = max(target_w / sw, target_h / sh)
    nw, nh = int(round(sw * scale)), int(round(sh * scale))
    resized = im.resize((nw, nh), Image.Resampling.LANCZOS)
    left = (nw - target_w) // 2
    top = (nh - target_h) // 2
    return resized.crop((left, top, left + target_w, top + target_h))


def make_square_icon(size: int, mim: bool = False) -> Image.Image:
    if not mim:
        return vp_logo.resize((size, size), Image.Resampling.LANCZOS)
    canvas = Image.new("RGBA", (512, 512), (0, 0, 0, 0))
    main = vp_logo.resize((440, 440), Image.Resampling.LANCZOS)
    canvas.paste(main, (16, 16), main)
    dr = ImageDraw.Draw(canvas)
    dr.rounded_rectangle((340, 312, 476, 448), radius=24, fill=(109, 40, 217, 255), outline=(255, 255, 255, 240), width=8)
    dr.rounded_rectangle((310, 342, 446, 478), radius=24, fill=(168, 85, 247, 255), outline=(255, 255, 255, 255), width=8)
    return canvas.resize((size, size), Image.Resampling.LANCZOS)


def make_rect_icon(w: int, h: int) -> Image.Image:
    canvas = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    s = min(w, h)
    ic = vp_logo.resize((s, s), Image.Resampling.LANCZOS)
    canvas.paste(ic, ((w - s) // 2, (h - s) // 2), ic)
    return canvas


def save_ico(path: str, mim: bool = False, sizes=None):
    if sizes is None:
        sizes = [(16, 16), (24, 24), (32, 32), (48, 48), (64, 64), (96, 96), (128, 128), (256, 256)]
    base_im = make_square_icon(256, mim=mim)
    base_im.save(path, format="ICO", sizes=sizes)


def make_vp_svg(width: int, height: int, with_text: str = None, mim_badge: bool = False, cursor_only: bool = False) -> bytes:
    if cursor_only:
        svg = f'''<svg width="{width}" height="{height}" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
<defs><linearGradient id="vpc" x1="7" y1="21" x2="20" y2="3" gradientUnits="userSpaceOnUse"><stop offset="0%" stop-color="#4A1BF5"/><stop offset="100%" stop-color="#BD50FF"/></linearGradient></defs>
<path d="M7 21V3L20 16H12.5L7 21Z" fill="url(#vpc)" stroke="#FFFFFF" stroke-width="1.2" stroke-linejoin="round"/>
</svg>'''
        return svg.encode("utf-8")

    grad_defs = '''<defs>
<linearGradient id="vp_gv" x1="0" y1="613" x2="694" y2="0" gradientUnits="userSpaceOnUse">
<stop offset="0%" stop-color="#4A1BF5"/><stop offset="55%" stop-color="#762DF8"/><stop offset="100%" stop-color="#BA4CFF"/>
</linearGradient>
<linearGradient id="vp_gp" x1="439" y1="613" x2="1024" y2="0" gradientUnits="userSpaceOnUse">
<stop offset="0%" stop-color="#3C16F6"/><stop offset="55%" stop-color="#7D30FA"/><stop offset="100%" stop-color="#BD50FF"/>
</linearGradient>
</defs>'''
    vp_paths = '''<path d="M694 0H815C930 0 1022 92.5 1022 206.5C1022 320.5 930 413 815 413H682L570 612H439L614 297H815C865 297 905.5 256.5 905.5 206.5C905.5 156.5 865 116 815 116H628L694 0Z" fill="url(#vp_gp)"/>
<path d="M0 0H130L346 382L564 0H694L346 613L0 0Z" fill="url(#vp_gv)"/>'''

    if with_text:
        if height >= width * 0.6:
            # Stacked vertical lockup (like ProductLogoX 240x190 or boot_logo 359x202)
            icon_h = height * 0.48
            icon_w = icon_h * (1024.0 / 613.0)
            ix = (width - icon_w) / 2.0
            iy = height * 0.08
            sc = icon_h / 613.0
            font_sz = min(width * 0.16, height * 0.22)
            ty = iy + icon_h + font_sz * 1.15
            svg = f'''<svg width="{width}" height="{height}" viewBox="0 0 {width} {height}" fill="none" xmlns="http://www.w3.org/2000/svg">
{grad_defs}
<g transform="translate({ix:.2f},{iy:.2f}) scale({sc:.5f})">{vp_paths}</g>
<text x="{width/2:.1f}" y="{ty:.1f}" text-anchor="middle" fill="#FFFFFF" font-family="Segoe UI, Arial, sans-serif" font-weight="700" font-size="{font_sz:.1f}" letter-spacing="0.5">{with_text}</text>
</svg>'''
        else:
            # Horizontal lockup (like BlueStacks5Beta 158x48 or BlueStcaks LOGO 110x32)
            icon_h = height * 0.72
            icon_w = icon_h * (1024.0 / 613.0)
            iy = (height - icon_h) / 2.0
            ix = height * 0.10
            sc = icon_h / 613.0
            tx = ix + icon_w + height * 0.16
            avail_w = width - tx - 2
            font_sz = min(height * 0.44, avail_w / (len(with_text) * 0.56))
            svg = f'''<svg width="{width}" height="{height}" viewBox="0 0 {width} {height}" fill="none" xmlns="http://www.w3.org/2000/svg">
{grad_defs}
<g transform="translate({ix:.2f},{iy:.2f}) scale({sc:.5f})">{vp_paths}</g>
<text x="{tx:.1f}" y="{height*0.66:.1f}" fill="#FFFFFF" font-family="Segoe UI, Arial, sans-serif" font-weight="700" font-size="{font_sz:.1f}" letter-spacing="0.4">{with_text}</text>
</svg>'''
        return svg.encode("utf-8")
    else:
        pad = 0.84
        sc = min((width * pad) / 1024.0, (height * pad) / 613.0)
        tx = (width - 1024.0 * sc) / 2.0
        ty = (height - 613.0 * sc) / 2.0
        badge = ""
        if mim_badge:
            bw = min(width, height) * 0.30
            bx = width - bw - width * 0.04
            by = height - bw - height * 0.04
            sw = max(1.0, bw * 0.09)
            badge = (
                f'<rect x="{bx+bw*0.22:.1f}" y="{by:.1f}" width="{bw*0.78:.1f}" height="{bw*0.78:.1f}" rx="{bw*0.16:.1f}" fill="#6D28D9" stroke="#FFFFFF" stroke-width="{sw:.1f}"/>'
                f'<rect x="{bx:.1f}" y="{by+bw*0.22:.1f}" width="{bw*0.78:.1f}" height="{bw*0.78:.1f}" rx="{bw*0.16:.1f}" fill="#A855F7" stroke="#FFFFFF" stroke-width="{sw:.1f}"/>'
            )
        svg = f'''<svg width="{width}" height="{height}" viewBox="0 0 {width} {height}" fill="none" xmlns="http://www.w3.org/2000/svg">
{grad_defs}
<g transform="translate({tx:.2f},{ty:.2f}) scale({sc:.5f})">{vp_paths}</g>
{badge}
</svg>'''
        return svg.encode("utf-8")


def build_banners_and_loose_assets():
    print("--- 1. Replacing and renaming loose image/icon assets ---")
    # Helper to remove old file if it exists
    def rm(rel):
        p = os.path.join(PROJ, rel)
        if os.path.exists(p):
            os.remove(p)
            print("  removed:", rel)

    # Installer\Assets
    ia = os.path.join(PROJ, "Installer", "Assets")
    rm(r"Installer\Assets\BlueStacks.ico")
    save_ico(os.path.join(ia, "vphantom.ico"))
    rm(r"Installer\Assets\powered_by_bs.png")
    im_pb = Image.new("RGBA", (228 * 2, 54 * 2), (0, 0, 0, 0))
    ic_pb = vp_logo.resize((92, 92), Image.Resampling.LANCZOS)
    im_pb.paste(ic_pb, (16, 8), ic_pb)
    dr = ImageDraw.Draw(im_pb)
    dr.text((122, 16), "POWERED BY", font=ImageFont.truetype(FONT_SEMI, 20), fill=(200, 185, 230, 220))
    dr.text((120, 38), "VPHANTOM", font=ImageFont.truetype(FONT_BOLD, 46), fill=(255, 255, 255, 255))
    im_pb.resize((228, 54), Image.Resampling.LANCZOS).save(os.path.join(ia, "powered_by_vphantom.png"))

    make_rect_icon(118, 106).save(os.path.join(ia, "installer_logo.png"))

    im_lt = Image.new("RGBA", (196 * 2, 79 * 2), (0, 0, 0, 0))
    dr = ImageDraw.Draw(im_lt)
    dr.text((196, 54), "VPHANTOM", font=ImageFont.truetype(FONT_BOLD, 58), fill=(255, 255, 255, 255), anchor="mm")
    dr.text((196, 108), "ANDROID EMULATOR", font=ImageFont.truetype(FONT_SEMI, 22), fill=(185, 130, 255, 235), anchor="mm")
    im_lt.resize((196, 79), Image.Resampling.LANCZOS).save(os.path.join(ia, "logo_text.png"))

    fit_cover(wall_inst, 1320, 712).save(os.path.join(ia, "installer_bg.jpg"), "JPEG", quality=92)
    fit_cover(wall_inst, 1320, 880).save(os.path.join(ia, "installer_upgrade_image_bg.jpg"), "JPEG", quality=92)

    # ProgramFiles\Assets & ProgramFiles
    pfa = os.path.join(PROJ, "ProgramFiles", "Assets")
    rm(r"ProgramFiles\Assets\BlueStacks.ico")
    save_ico(os.path.join(pfa, "vphantom.ico"))
    rm(r"ProgramFiles\Assets\powered_by_bs.png")
    im_pb.resize((228, 54), Image.Resampling.LANCZOS).save(os.path.join(pfa, "powered_by_vphantom.png"))

    im_il = Image.new("RGBA", (315 * 2, 96 * 2), (0, 0, 0, 0))
    ic_il = vp_logo.resize((164, 164), Image.Resampling.LANCZOS)
    im_il.paste(ic_il, (14, 14), ic_il)
    dr = ImageDraw.Draw(im_il)
    dr.text((194, 40), "VPhantom", font=ImageFont.truetype(FONT_BOLD, 66), fill=(255, 255, 255, 255))
    dr.text((196, 120), "ANDROID ENGINE", font=ImageFont.truetype(FONT_SEMI, 24), fill=(185, 130, 255, 240))
    im_il.resize((315, 96), Image.Resampling.LANCZOS).save(os.path.join(pfa, "installer_logo.png"))

    bg_880 = fit_cover(wall_inst, 1320, 880)
    bg_880_blur = bg_880.filter(ImageFilter.GaussianBlur(18))
    fit_cover(wall_inst, 1320, 712).save(os.path.join(pfa, "installer_bg.jpg"), "JPEG", quality=92)
    bg_880.save(os.path.join(pfa, "installer_bg.png"), "PNG")
    bg_880_blur.save(os.path.join(pfa, "installer_bg_blurred.jpg"), "JPEG", quality=90)
    bg_880_blur.save(os.path.join(pfa, "installer_bg_blurred.png"), "PNG")
    bg_880.save(os.path.join(pfa, "installer_flash_background.jpg"), "JPEG", quality=92)

    rm(r"ProgramFiles\ProductLogo.ico")
    save_ico(os.path.join(PROJ, "ProgramFiles", "VPhantomApp.ico"))

    # ProgramData\Client\Assets
    pda = os.path.join(PROJ, "ProgramData", "Client", "Assets")
    rm(r"ProgramData\Client\Assets\BlueStacksMIM.ico")
    save_ico(os.path.join(pda, "VPhantomMulti.ico"), mim=True)
    rm(r"ProgramData\Client\Assets\BlueStacksMIM.png")
    make_square_icon(256, mim=True).save(os.path.join(pda, "VPhantomMulti.png"), "PNG")
    rm(r"ProgramData\Client\Assets\ProductLogo.ico")
    save_ico(os.path.join(pda, "VPhantomApp.ico"))
    rm(r"ProgramData\Client\Assets\ProductLogo.png")
    make_rect_icon(256, 228).save(os.path.join(pda, "VPhantomApp.png"), "PNG")

    # BSX icons & SVGs
    save_ico(os.path.join(PROJ, "BSX", "app.ico"))
    save_ico(os.path.join(PROJ, "BSX", "image", "MIM.ico"), mim=True)

    rm(r"BSX\image\BlueStacks5.svg")
    with open(os.path.join(PROJ, "BSX", "image", "VPhantomApp.svg"), "wb") as f:
        f.write(make_vp_svg(24, 24))
    rm(r"BSX\image\BS5Loading.svg")
    with open(os.path.join(PROJ, "BSX", "image", "VPLoading5.svg"), "wb") as f:
        f.write(make_vp_svg(200, 200))
    rm(r"BSX\image\NowBuxUser\BlueStcaks LOGO.svg")
    with open(os.path.join(PROJ, "BSX", "image", "NowBuxUser", "VPhantom_LOGO_X.svg"), "wb") as f:
        f.write(make_vp_svg(110, 32, with_text="VPhantom"))
    rm(r"BSX\image\NowBuxUser\BlueStacks Store.svg")
    with open(os.path.join(PROJ, "BSX", "image", "NowBuxUser", "VPhantom_Store_X.svg"), "wb") as f:
        f.write(make_vp_svg(62, 63))

    svg_replacements = [
        (r"BSX\image\logo.svg", 118, 37, "VPhantom", False),
        (r"BSX\image\boot_logo.svg", 359, 202, "VPhantom", False),
        (r"BSX\image\booting_logo.svg", 118, 37, "VPhantom", False),
        (r"BSX\image\settings\setting_logo.svg", 91, 74, "VPhantom", False),
        (r"BSX\image\AppPlayer.svg", 128, 129, None, False),
        (r"BSX\image\MIM Logo.svg", 24, 24, None, True),
        (r"BSX\image\Logo_Nowgg.svg", 200, 200, None, False),
        (r"BSX\image\NowBuxUser\Now.gg LOGO.svg", 100, 32, "VPhantom", False),
        (r"BSX\image\wallet\logo.svg", 24, 24, None, False),
    ]
    for rel, sw, sh, txt, is_mim in svg_replacements:
        with open(os.path.join(PROJ, rel), "wb") as f:
            f.write(make_vp_svg(sw, sh, with_text=txt, mim_badge=is_mim))

    # Replace Logo Mark inside BSX\www\images\noNetwork.svg & nxt-noNetwork.svg
    for nn_rel in [r"BSX\www\images\noNetwork.svg", r"BSX\www\images\nxt-noNetwork.svg"]:
        nn_p = os.path.join(PROJ, nn_rel)
        with open(nn_p, "r", encoding="utf-8") as f:
            txt = f.read()
        # Replace <g id="Logo Mark">...</g> (keeping outer wifi symbol before it!)
        idx_lm = txt.find('<g id="Logo Mark">')
        idx_defs = txt.find('<defs>')
        if idx_lm != -1 and idx_defs != -1:
            vp_group = (
                '<g id="Logo Mark" transform="translate(8, 92) scale(0.068)">'
                '<path d="M694 0H815C930 0 1022 92.5 1022 206.5C1022 320.5 930 413 815 413H682L570 612H439L614 297H815C865 297 905.5 256.5 905.5 206.5C905.5 156.5 865 116 815 116H628L694 0Z" fill="#A855F7"/>'
                '<path d="M0 0H130L346 382L564 0H694L346 613L0 0Z" fill="#7C3AED"/>'
                '</g>\n'
            )
            txt = txt[:idx_lm] + vp_group + txt[idx_defs:]
            with open(nn_p, "w", encoding="utf-8") as f:
                f.write(txt)
    print("  All loose assets updated & renamed cleanly.")


def patch_binary_strings():
    print("--- 2. Patching binary filename references ---")
    patches = [
        (r"Installer\BlueStacksInstaller.exe", [
            ("ProductLogo.ico".encode("utf-16le"), "VPhantomApp.ico".encode("utf-16le")),
            ("BlueStacksMIM.ico".encode("utf-16le"), "VPhantomMulti.ico".encode("utf-16le")),
        ]),
        (r"Installer\HD-Common.dll", [
            ("ProductLogo.ico".encode("utf-16le"), "VPhantomApp.ico".encode("utf-16le")),
            ("ProductLogo.png".encode("utf-16le"), "VPhantomApp.png".encode("utf-16le")),
        ]),
        (r"ProgramFiles\HD-Common.dll", [
            ("ProductLogo.ico".encode("utf-16le"), "VPhantomApp.ico".encode("utf-16le")),
            ("ProductLogo.png".encode("utf-16le"), "VPhantomApp.png".encode("utf-16le")),
        ]),
        (r"ProgramFiles\HD-EnableHyperV.exe", [
            ("ProductLogo.ico".encode("utf-16le"), "VPhantomApp.ico".encode("utf-16le")),
            ("ProductLogo.png".encode("utf-16le"), "VPhantomApp.png".encode("utf-16le")),
        ]),
        (r"ProgramFiles\HD-Player.exe", [
            (b"ProductLogo.png", b"VPhantomApp.png"),
        ]),
        (r"ProgramFiles\HD-MultiInstanceManager.exe", [
            (b"ProductLogo.ico", b"VPhantomApp.ico"),
            (b"BlueStacksMIM.png", b"VPhantomMulti.png"),
        ]),
        (r"ProgramFiles\HD-DiskCompaction.exe", [
            (b"ProductLogo.png", b"VPhantomApp.png"),
        ]),
        (r"ProgramFiles\HD-DiskFormatCheck.exe", [
            (b"ProductLogo.png", b"VPhantomApp.png"),
        ]),
        (r"BSX\xplugins\MyGamePlugin.dll", [
            (b"/image/BlueStacks5.svg", b"/image/VPhantomApp.svg"),
            (b"/image/BS5Loading.svg", b"/image/VPLoading5.svg"),
        ]),
        (r"BSX\xplugins\AccountPlugin.dll", [
            (b"/image/NowBuxUser/BlueStcaks LOGO.svg", b"/image/NowBuxUser/VPhantom_LOGO_X.svg"),
            (b"/image/NowBuxUser/BlueStacks Store.svg", b"/image/NowBuxUser/VPhantom_Store_X.svg"),
        ]),
    ]
    for rel, repls in patches:
        p = os.path.join(PROJ, rel)
        with open(p, "rb") as f:
            d = f.read()
        for old, new in repls:
            assert len(old) == len(new), f"Length mismatch {old!r} vs {new!r}"
            cnt = d.count(old)
            if cnt == 0 and new in d:
                print(f"  {rel}: already patched -> {new!r}")
                continue
            assert cnt >= 1, f"Missing {old!r} in {rel}"
            d = d.replace(old, new)
            print(f"  {rel}: replaced {cnt}x {old!r} -> {new!r}")
        with open(p, "wb") as f:
            f.write(d)


def patch_qt_rcc_and_dotnet():
    print("--- 3. Patching Qt RCC payloads and .NET embedded ICOs ---")

    def replace_rcc_slot(buf: bytearray, aoff: int, new_bytes: bytes, label: str):
        orig_sz = struct.unpack(">I", buf[aoff:aoff + 4])[0]
        if len(new_bytes) == orig_sz and buf[aoff + 4:aoff + 4 + orig_sz] == new_bytes:
            print(f"  RCC {label}: already patched ({orig_sz} bytes)")
            return
        # Allow re-runs when slot was already shrunk by checking slot capacity vs new_bytes
        if len(new_bytes) > orig_sz:
            # Check if trailing zero padding exists from an earlier shrink
            pad = 0
            while buf[aoff + 4 + orig_sz + pad] == 0 and pad < len(new_bytes):
                pad += 1
            assert len(new_bytes) <= orig_sz + pad, f"{label} too big: {len(new_bytes)} > {orig_sz}"
        buf[aoff:aoff + 4] = struct.pack(">I", len(new_bytes))
        buf[aoff + 4:aoff + 4 + len(new_bytes)] = new_bytes
        if len(new_bytes) < orig_sz:
            buf[aoff + 4 + len(new_bytes):aoff + 4 + orig_sz] = b"\x00" * (orig_sz - len(new_bytes))
        print(f"  RCC {label}: {orig_sz} -> {len(new_bytes)} bytes")

    # HD-Player.exe RCC
    hp_path = os.path.join(PROJ, r"ProgramFiles\HD-Player.exe")
    with open(hp_path, "rb") as f:
        hp = bytearray(f.read())

    replace_rcc_slot(hp, 0x1045e94, make_vp_svg(54, 48), "HD-Player/BlueStacksLogo.svg")
    replace_rcc_slot(hp, 0x1430744, make_vp_svg(158, 48, with_text="VPhantom"), "HD-Player/BlueStacks5Beta.svg")
    replace_rcc_slot(hp, 0x1030e89, make_vp_svg(240, 190, with_text="VPhantom"), "HD-Player/ProductLogoX.svg")
    replace_rcc_slot(hp, 0x143ac8b, make_vp_svg(24, 25), "HD-Player/BlueStacksXOption.svg")
    replace_rcc_slot(hp, 0x1036729, make_vp_svg(24, 24, cursor_only=True), "HD-Player/BlueStacksCursor.svg")

    # NowggIcon.png (40x40, <= 1328 bytes)
    b_now = io.BytesIO()
    vp_logo.resize((40, 40), Image.Resampling.LANCZOS).quantize(colors=64).save(b_now, "PNG", optimize=True)
    replace_rcc_slot(hp, 0x1038830, b_now.getvalue(), "HD-Player/NowggIcon.png")

    # bootBackgroundImage.jpg (1920x1080, <= 384803) & bootBackgroundImagePotrait.jpg (720x1280, <= 228974)
    b_land = io.BytesIO()
    fit_cover(wall_emu, 1920, 1080).save(b_land, "JPEG", quality=85, optimize=True)
    replace_rcc_slot(hp, 0x13c1b8c, b_land.getvalue(), "HD-Player/bootBackgroundImage.jpg")

    b_port = io.BytesIO()
    fit_cover(wall_emu, 720, 1280).save(b_port, "JPEG", quality=85, optimize=True)
    replace_rcc_slot(hp, 0x143e985, b_port.getvalue(), "HD-Player/bootBackgroundImagePotrait.jpg")

    with open(hp_path, "wb") as f:
        f.write(hp)

    # HD-MultiInstanceManager.exe RCC
    mim_path = os.path.join(PROJ, r"ProgramFiles\HD-MultiInstanceManager.exe")
    with open(mim_path, "rb") as f:
        mim = bytearray(f.read())

    replace_rcc_slot(mim, 0x381eef, make_vp_svg(158, 48, with_text="VPhantom"), "MIM/BlueStacks5Beta.svg")
    replace_rcc_slot(mim, 0x3807b2, make_vp_svg(48, 48, mim_badge=True), "MIM/BlueStacksMIMTitlebar.svg")

    # BlueStacksMIM.png (256x256, <= 44405 bytes)
    b_mim = io.BytesIO()
    make_square_icon(256, mim=True).save(b_mim, "PNG", optimize=True)
    mim_png = b_mim.getvalue()
    if len(mim_png) > 44405:
        b_mim = io.BytesIO()
        make_square_icon(256, mim=True).quantize(colors=256).save(b_mim, "PNG", optimize=True)
        mim_png = b_mim.getvalue()
    replace_rcc_slot(mim, 0x313850, mim_png, "MIM/BlueStacksMIM.png")

    with open(mim_path, "wb") as f:
        f.write(mim)

    # .NET .g.resources embedded ICOs (HD-DataManager.exe & BlueStacksHelper.exe)
    b_ico = io.BytesIO()
    make_square_icon(256).save(b_ico, format="ICO", sizes=[(16, 16), (24, 24), (32, 32), (48, 48), (64, 64), (96, 96), (128, 128), (256, 256)])
    vp_ico_bytes = b_ico.getvalue()

    for rel, ico_off in [(r"ProgramFiles\HD-DataManager.exe", 0xbca2), (r"ProgramFiles\BlueStacksHelper.exe", 0x5194)]:
        fp = os.path.join(PROJ, rel)
        with open(fp, "rb") as f:
            bd = bytearray(f.read())
        orig_len = struct.unpack("<I", bd[ico_off - 4:ico_off])[0]
        if orig_len == len(vp_ico_bytes) and bd[ico_off:ico_off + orig_len] == vp_ico_bytes:
            print(f"  .NET .g.resources {rel}: already patched ({orig_len} bytes)")
            continue
        assert orig_len >= len(vp_ico_bytes), f"{rel} ico too big"
        bd[ico_off - 4:ico_off] = struct.pack("<I", len(vp_ico_bytes))
        bd[ico_off:ico_off + len(vp_ico_bytes)] = vp_ico_bytes
        bd[ico_off + len(vp_ico_bytes):ico_off + orig_len] = b"\x00" * (orig_len - len(vp_ico_bytes))
        with open(fp, "wb") as f:
            f.write(bd)
        print(f"  .NET .g.resources {rel}: {orig_len} -> {len(vp_ico_bytes)} bytes")


def patch_pe_icons():
    print("--- 4. Replacing Win32 PE icons on all executables ---")
    k32 = ctypes.WinDLL("kernel32", use_last_error=True)
    k32.LoadLibraryExW.argtypes = [wintypes.LPCWSTR, wintypes.HANDLE, wintypes.DWORD]
    k32.LoadLibraryExW.restype = wintypes.HMODULE
    k32.FreeLibrary.argtypes = [wintypes.HMODULE]
    ENUMNAME = ctypes.WINFUNCTYPE(wintypes.BOOL, wintypes.HMODULE, ctypes.c_void_p, ctypes.c_void_p, ctypes.c_void_p)
    ENUMLANG = ctypes.WINFUNCTYPE(wintypes.BOOL, wintypes.HMODULE, ctypes.c_void_p, ctypes.c_void_p, wintypes.WORD, ctypes.c_void_p)
    k32.EnumResourceNamesW.argtypes = [wintypes.HMODULE, ctypes.c_void_p, ENUMNAME, ctypes.c_void_p]
    k32.EnumResourceLanguagesW.argtypes = [wintypes.HMODULE, ctypes.c_void_p, ctypes.c_void_p, ENUMLANG, ctypes.c_void_p]
    k32.BeginUpdateResourceW.argtypes = [wintypes.LPCWSTR, wintypes.BOOL]
    k32.BeginUpdateResourceW.restype = wintypes.HANDLE
    k32.UpdateResourceW.argtypes = [wintypes.HANDLE, ctypes.c_void_p, ctypes.c_void_p, wintypes.WORD, ctypes.c_void_p, wintypes.DWORD]
    k32.UpdateResourceW.restype = wintypes.BOOL
    k32.EndUpdateResourceW.argtypes = [wintypes.HANDLE, wintypes.BOOL]
    k32.EndUpdateResourceW.restype = wintypes.BOOL

    b_app = io.BytesIO()
    make_square_icon(256, mim=False).save(b_app, format="ICO", sizes=[(16, 16), (24, 24), (32, 32), (48, 48), (64, 64), (96, 96), (128, 128), (256, 256)])
    app_ico = b_app.getvalue()

    b_mim = io.BytesIO()
    make_square_icon(256, mim=True).save(b_mim, format="ICO", sizes=[(16, 16), (24, 24), (32, 32), (48, 48), (64, 64), (96, 96), (128, 128), (256, 256)])
    mim_ico = b_mim.getvalue()

    def parse_ico(ico_bytes):
        cnt = struct.unpack("<H", ico_bytes[4:6])[0]
        grp = bytearray(ico_bytes[:6])
        items = []
        for idx in range(cnt):
            e = ico_bytes[6 + idx * 16:6 + (idx + 1) * 16]
            bW, bH, bCC, bRes, wP, wB, dwBytes, dwOff = struct.unpack("<BBBBHHII", e)
            grp.extend(struct.pack("<BBBBHHIH", bW, bH, bCC, bRes, wP, wB, dwBytes, idx + 1))
            items.append((idx + 1, ico_bytes[dwOff:dwOff + dwBytes]))
        return bytes(grp), items

    exe_targets = [
        (r"Installer\BlueStacksInstaller.exe", False),
        (r"Installer\Bootstrapper.exe", False),
        (r"ProgramFiles\BlueStacksAppplayerWeb.exe", False),
        (r"ProgramFiles\BlueStacksHelper.exe", False),
        (r"ProgramFiles\BlueStacksUninstaller.exe", False),
        (r"ProgramFiles\BstkSVC.exe", False),
        (r"ProgramFiles\HD-DataManager.exe", False),
        (r"ProgramFiles\HD-DiskCompaction.exe", False),
        (r"ProgramFiles\HD-DiskFormatCheck.exe", False),
        (r"ProgramFiles\HD-EnableHyperV.exe", False),
        (r"ProgramFiles\HD-GLCheck.exe", False),
        (r"ProgramFiles\HD-Hvutl.exe", False),
        (r"ProgramFiles\HD-LogCollector.exe", False),
        (r"ProgramFiles\HD-MultiInstanceManager.exe", True),
        (r"ProgramFiles\HD-Player.exe", False),
        (r"CommonInstallUtils\HD-GLCheck.exe", False),
        (r"BSX\BlueStacks X.exe", False),
    ]

    for rel, use_mim in exe_targets:
        fp = os.path.join(PROJ, rel)
        # Strip Authenticode Security Directory cleanly before UpdateResource
        with open(fp, "r+b") as f:
            d = bytearray(f.read())
            pe = struct.unpack("<I", d[0x3c:0x40])[0]
            magic = struct.unpack("<H", d[pe + 24:pe + 26])[0]
            dd4 = pe + 24 + (96 if magic == 0x10b else 112) + 4 * 8
            coff, csz = struct.unpack("<II", d[dd4:dd4 + 8])
            if coff and csz and coff + csz <= len(d):
                d[dd4:dd4 + 8] = b"\x00" * 8
                d = d[:coff]
                f.seek(0)
                f.write(d)
                f.truncate()

        hm = k32.LoadLibraryExW(fp, None, 2)
        grp_info = []
        icon_info = []

        def enum_res(rtyp, out_list):
            def on_name(h, t, n, lp):
                langs = []
                def on_lang(h2, t2, n2, lang, lp2):
                    langs.append(lang)
                    return True
                fl = ENUMLANG(on_lang)
                k32.EnumResourceLanguagesW(h, t, n, fl, 0)
                nm = n if n < 0x10000 else ctypes.wstring_at(n)
                out_list.append((nm, langs))
                return True
            fn = ENUMNAME(on_name)
            k32.EnumResourceNamesW(hm, rtyp, fn, 0)

        enum_res(14, grp_info)
        enum_res(3, icon_info)
        k32.FreeLibrary(hm)

        grp_bytes, item_list = parse_ico(mim_ico if use_mim else app_ico)
        hu = k32.BeginUpdateResourceW(fp, False)
        assert hu, f"BeginUpdateResourceW failed on {rel}: {ctypes.get_last_error()}"

        # Delete existing RT_ICON entries so no orphan BlueStacks icon bitmaps remain
        for old_id, old_langs in icon_info:
            arg = ctypes.c_void_p(old_id) if isinstance(old_id, int) else ctypes.cast(ctypes.c_wchar_p(old_id), ctypes.c_void_p)
            for l in old_langs:
                k32.UpdateResourceW(hu, ctypes.c_void_p(3), arg, l, None, 0)

        grp_name, grp_langs = grp_info[0]
        lang = grp_langs[0] if grp_langs else 1033
        nm_arg = ctypes.c_void_p(grp_name) if isinstance(grp_name, int) else ctypes.cast(ctypes.c_wchar_p(grp_name), ctypes.c_void_p)
        b_g = (ctypes.c_ubyte * len(grp_bytes))(*grp_bytes)
        assert k32.UpdateResourceW(hu, ctypes.c_void_p(14), nm_arg, lang, b_g, len(grp_bytes))
        for iid, ibytes in item_list:
            b_i = (ctypes.c_ubyte * len(ibytes))(*ibytes)
            assert k32.UpdateResourceW(hu, ctypes.c_void_p(3), ctypes.c_void_p(iid), lang, b_i, len(ibytes))
        assert k32.EndUpdateResourceW(hu, False), f"EndUpdateResourceW failed on {rel}: {ctypes.get_last_error()}"
        print(f"  PE icon replaced: {rel} (group={grp_name}, lang={lang}, mim={use_mim})")

    # In-place DIB icon replacement for NSIS overlay BSX\BlueStacksXUninstaller.exe
    pu = os.path.join(PROJ, r"BSX\BlueStacksXUninstaller.exe")
    with open(pu, "rb") as f:
        du = bytearray(f.read())
    dib_slots = [
        (256, 0x8af8, 270376),
        (128, 0x4ab20, 67624),
        (64, 0x5b348, 16936),
        (48, 0x5f570, 9640),
        (32, 0x61b18, 4264),
        (24, 0x62bc0, 2440),
        (16, 0x63548, 1128),
    ]
    for sz, off, slot_len in dib_slots:
        # Preserve original 40-byte BITMAPINFOHEADER, overwrite BGRA bottom-up pixels + 1bpp AND mask
        hdr = du[off:off + 40]
        im = make_square_icon(sz)
        px = im.load()
        xor_rows = bytearray()
        and_rows = bytearray()
        and_row_stride = ((sz + 31) // 32) * 4
        for y in range(sz - 1, -1, -1):
            mask_row = bytearray(and_row_stride)
            for x in range(sz):
                r, g, b, a = px[x, y]
                xor_rows.extend((b, g, r, a))
                if a < 16:
                    mask_row[x // 8] |= (0x80 >> (x % 8))
            and_rows.extend(mask_row)
        payload = hdr + xor_rows + and_rows
        assert len(payload) == slot_len, f"DIB {sz} mismatch {len(payload)} != {slot_len}"
        du[off:off + slot_len] = payload
    with open(pu, "wb") as f:
        f.write(du)
    print("  PE DIB icons replaced in-place: BSX\\BlueStacksXUninstaller.exe (NSIS overlay intact)")


if __name__ == "__main__":
    build_banners_and_loose_assets()
    patch_binary_strings()
    patch_qt_rcc_and_dotnet()
    patch_pe_icons()
    print("=== DONE ===")
