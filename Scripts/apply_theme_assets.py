import pathlib
import re
import shutil
from PIL import Image, ImageDraw

SRC = pathlib.Path(r"C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148\scratch\hd_rcc")
DST = pathlib.Path(r"C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148\scratch\hd_rcc_mod")

if DST.exists():
    shutil.rmtree(DST)
shutil.copytree(SRC, DST)

assets = DST / "blk_2_14ae1a0" / "qrcAssets"

# 1. Create crisp 256x256 VPhantomBootLogo.png (cropped tightly to visible glyph)
logo = Image.open("Logo.png").convert("RGBA")
bbox = logo.getbbox()
cropped = logo.crop(bbox)
w, h = cropped.size
scale = 236 / max(w, h)
nw, nh = int(round(w * scale)), int(round(h * scale))
resized = cropped.resize((nw, nh), Image.Resampling.LANCZOS)
canvas = Image.new("RGBA", (256, 256), (0, 0, 0, 0))
canvas.paste(resized, ((256 - nw) // 2, (256 - nh) // 2), resized)
canvas.save(assets / "VPhantomBootLogo.png")
print(f"Saved VPhantomBootLogo.png (bbox={bbox}, inner={(nw, nh)})")

# 2. Remap SidebarControls*.png from warm orange/gold to VPhantom violet
for pname in [
    "SidebarControls.png",
    "SidebarControls_hover.png",
    "SidebarControls_click.png",
    "SidebarControlsSmall.png",
    "SidebarControlsIntroduction.png",
]:
    p = assets / pname
    if not p.exists():
        continue
    im = Image.open(p).convert("RGBA")
    px = im.load()
    iw, ih = im.size
    for y in range(ih):
        for x in range(iw):
            r, g, b, a = px[x, y]
            if a == 0:
                continue
            if r > b + 20:
                lum = (0.299 * r + 0.587 * g + 0.114 * b) / 255.0
                nr = min(255, int(172 * (0.45 + 0.72 * lum)))
                ng = min(255, int(102 * (0.35 + 0.65 * lum)))
                nb = min(255, int(255 * (0.58 + 0.45 * lum)))
                px[x, y] = (nr, ng, nb, a)
            elif b > r + 15 and r < 90 and g < 90:
                px[x, y] = (min(255, r + 10), max(0, g - 8), min(255, b), a)
    # Round 32x32 hover/click backgrounds cleanly
    if ("_hover" in pname or "_click" in pname) and iw == 32 and ih == 32:
        mask = Image.new("L", (32, 32), 0)
        ImageDraw.Draw(mask).rounded_rectangle((2, 2, 29, 29), radius=7, fill=255)
        r_ch, g_ch, b_ch, a_ch = im.split()
        # Preserve original interior pixels multiplied by rounded rect mask
        new_a = Image.composite(a_ch, Image.new("L", (32, 32), 0), mask)
        im = Image.merge("RGBA", (r_ch, g_ch, b_ch, new_a))
    im.save(p)
print("Recolored SidebarControls PNGs")

# 3. Retheme all SVGs (keep BlueStacksLogo.svg, BlueStacks5Beta.svg intact since they already hold VP vector logos)
color_map = {
    "#1A90FF": "#7C3AED",
    "#1990FF": "#7C3AED",
    "#2EA4FF": "#8B5CF6",
    "#057CEB": "#6D28D9",
    "#007AFF": "#7C3AED",
    "#373A58": "#241C3A",
    "#2B2E4C": "#1D1730",
    "#272A4A": "#1A1429",
    "#232642": "#171225",
    "#1B1E38": "#120E1D",
    "#17182A": "#0F0C18",
    "#080A1F": "#08060D",
    "#B6B8CD": "#A79EC0",
    "#B6B8CC": "#A79EC0",
    "#7F82A0": "#6E6687",
    "#F7FAFF": "#F4F0FF",
    "#FFB54D": "#A855F7",
    "#FFB689": "#C084FC",
    "#F77602": "#8B5CF6",
    "#FEDB75": "#C4B5FD",
}

preserve = {"BlueStacksLogo.svg", "BlueStacks5Beta.svg"}
svg_count = 0
for sp in assets.glob("*.svg"):
    if sp.name in preserve:
        continue
    t = sp.read_text(encoding="utf-8", errors="replace")
    orig = t
    for old_c, new_c in color_map.items():
        t = re.sub(re.escape(old_c), new_c, t, flags=re.IGNORECASE)
    # Round sharp 32x32 hover/click background rects and 14x14 checkbox rects
    t = re.sub(
        r'<rect\s+width="32"\s+height="32"\s+(fill="#[0-9A-Fa-f]{6}")\s*/?>',
        r'<rect x="2" y="2" width="28" height="28" rx="7" \1/>',
        t,
    )
    t = re.sub(
        r'<rect\s+width="14"\s+height="14"\s+(fill="#[0-9A-Fa-f]{6}")\s*/?>',
        r'<rect width="14" height="14" rx="3.5" \1/>',
        t,
    )
    if t != orig:
        sp.write_text(t, encoding="utf-8")
        svg_count += 1
print(f"Updated {svg_count} SVGs in blk_2_14ae1a0")
