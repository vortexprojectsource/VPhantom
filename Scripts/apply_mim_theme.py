import pathlib
import re
import shutil

SRC = pathlib.Path(r"C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148\scratch\mim_rcc")
DST = pathlib.Path(r"C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148\scratch\mim_rcc_mod")
HD_MOD = pathlib.Path(r"C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148\scratch\hd_rcc_mod")

if DST.exists():
    shutil.rmtree(DST)
shutil.copytree(SRC, DST)

# 1. Copy overhauled UiThemeObject.qml + shared UI control components where identical in API
shared_ui_controls = [
    "UiButton.qml",
    "UiComboBox.qml",
    "UiDialog.qml",
    "UiImageButton.qml",
    "UiImageLabel.qml",
    "UiProgressBar.qml",
    "UiScrollBar.qml",
    "UiSettingsButton.qml",
    "UiSlider.qml",
    "UiTextField.qml",
    "UiToggleButton.qml",
]

mim_b0 = DST / "blk_0_1c6d80"
mim_b2 = DST / "blk_2_388ff0"

# Use updated UiThemeObject from HD-Player
shutil.copy2(HD_MOD / "blk_2_14ae1a0" / "UiThemeObject.qml", mim_b2 / "UiThemeObject.qml")

for fname in shared_ui_controls:
    src_f = HD_MOD / "blk_0_ed9910" / fname
    dst_f = mim_b0 / fname
    if src_f.exists() and dst_f.exists():
        shutil.copy2(src_f, dst_f)

# Also polish MIM UiSettingsWindow rounded backdrop if same pattern
sw = mim_b0 / "UiSettingsWindow.qml"
if sw.exists():
    st = sw.read_text(encoding="utf-8")
    st = st.replace(
        "        Rectangle {\n            anchors.fill: parent\n            color: UiTheme.colors.primary80",
        "        Rectangle {\n            anchors.fill: parent\n            radius: 12\n            border.width: 1\n            border.color: UiTheme.colors.primary60\n            color: UiTheme.colors.primary80",
    )
    sw.write_text(st, encoding="utf-8")

# 2. Replace hardcoded colors and BlueStacks copy in MIM QMLs
color_swaps = {
    "#17182A": "#0E0A16",
    "#272A4A": "#1B152A",
    "#FBD123": "#A855F7",
    "#080A1F": "#07050C",
    "#1A90FF": "#7C3AED",
}

for p in sorted(mim_b0.glob("*.qml")):
    t = p.read_text(encoding="utf-8", errors="replace")
    orig = t
    for old_c, new_c in color_swaps.items():
        t = re.sub(re.escape(old_c), new_c, t, flags=re.IGNORECASE)
    t = t.replace("uiBackend.productName", '"VPhantom"')
    t = t.replace('"Only applies to the size of text and icons in App Player and not within apps."',
                  '"Only applies to the size of text and icons in VPhantom and not within apps."')
    t = t.replace("current BlueStacks account", "current VPhantom account")
    t = t.replace("App Player restart", "VPhantom restart")
    if t != orig:
        p.write_text(t, encoding="utf-8")

# 3. Retheme MIM SVGs (preserve BlueStacksMIMTitlebar.svg and BlueStacksLogo.svg which already have VP logos)
svg_color_map = {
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
    "#F77602": "#8B5CF6",
}

preserve = {"BlueStacksLogo.svg", "BlueStacks5Beta.svg", "BlueStacksMIMTitlebar.svg"}
svg_cnt = 0
for sp in (mim_b2 / "qrcAssets").glob("*.svg"):
    if sp.name in preserve:
        continue
    t = sp.read_text(encoding="utf-8", errors="replace")
    orig = t
    for old_c, new_c in svg_color_map.items():
        t = re.sub(re.escape(old_c), new_c, t, flags=re.IGNORECASE)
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
        svg_cnt += 1

print(f"MIM rethemed cleanly (SVGs updated: {svg_cnt})")
