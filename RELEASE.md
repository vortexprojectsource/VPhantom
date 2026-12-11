# VPhantom v1.0.0 — Lightweight Android Emulator Release

## Release Title
`VPhantom v1.0.0 — Lightweight Debloated Android Pie64 Emulator`

## Tag
`v1.0.0`

---

## Release Description (Copy & Paste to GitHub Releases)

```markdown
## VPhantom v1.0.0

**VPhantom** is a lightweight, performance-tuned, ad-free modification of **BlueStacks 5 (App Player 5.22.140.1032)** engineered specifically for clean desktop gaming, lower memory footprint, fewer background processes, and tighter OpenGL frame pacing on Windows 10/11 x64.

### Highlights & What Was Modified
- **Zero Bloatware & Web Shells**: Completely removed `BlueStacks X`, ad/promo overlays, `nowBux`, cloud uploaders, Moments capture daemons, and background telemetry reporting.
- **Lean Android Pie64 Guest (`148` vs `172` processes)**: `vphantom_init.sh` shuts down 20 unused background HAL/tracing services and disables 13 unnecessary system apps + 13 GMS telemetry services while keeping Google Play Store and account sign-in working.
- **Dark-Violet Custom UI & Launcher**: Redesigned Qt6 QML interface (`VP-Launcher`) with WebM animated splash screens and custom `VPhantomLauncher` (`Nova Launcher 9.0.5` base + dark wallpaper enforcer).
- **Auto GPU Boost Profile**: Installer pins `VP-Launcher.exe` to High Performance GPU (`UserGpuPreferences`) and configures an NVIDIA DRS profile (`Prefer Maximum Performance`, `Threaded Optimization On`, `VSync Off`, `Max Pre-Rendered Frames = 1`) automatically on NVIDIA hosts alongside `HIGH_PRIORITY_CLASS` (`prio=128`) scheduling.
- **Live OpenGL FPS Telemetry**: Built-in shared-memory FPS bridge (`Local\VPhantomLiveFps`) displaying smooth live FPS in the player footer.
- **Fast Graphics & VM Tuning**: Configured `pm.dexopt=extract`, SurfaceFlinger zero-phase offsets, `egl.swapinterval=0`, HWUI VSync off, system blur removal, and `performance` CPU scaling governors.
- **Secure Boot Friendly**: Preserves original Microsoft WHQL-signed Ring-0 drivers (`BstkDrv_nxt.sys`, `BstkVMMR0_nxt.r0`, `BstkDDR0.r0`) — no Test Signing Mode needed.
- **Custom C++20 / WebView2 Standalone Setup**: Offline single-file installer/uninstaller branded and versioned cleanly as `VPhantom 1.0.0`.

### Fresh Head-to-Head Benchmark (`VPhantom v1.0.0` vs `MSI App Player 5`)
Tested on **Windows 11 x64 (Intel Core 7 240H, RTX 3050 Laptop 6GB)** with matched VM allocation (**4 vCPU**, **4096 MB RAM**, **1600x900**, **OpenGL**, **ASTC Off**, **VSync Off**, **Max FPS 240**):

| Metric | VPhantom v1.0.0 | MSI App Player 5 | Delta |
|---|---:|---:|---|
| **Guest Processes (`ps -A`)** | **148** | 172 | **-24 (-14.0%)** |
| **Idle CPU / Private RAM** | **0.06% / 1,040.4 MB** | 0.19% / 1,156.9 MB | **3.2x lower CPU / -116.5 MB** |
| **GL60 (60 draws) Avg / 1% Low FPS** | **423.05 / 221.77 FPS** | 400.14 / 215.19 FPS | **+5.7% Avg / +3.1% 1% Low (`0.0%` jank)** |
| **GL60 Private RAM / Max Frame Time** | **1,246.6 MB / 6.980 ms** | 1,354.1 MB / 66.967 ms | **-107.5 MB / 9.6x lower spike** |
| **GL280 (280 draws) Avg / 1% Low FPS** | **375.76 / 220.43 FPS** | 342.95 / 191.71 FPS | **+9.6% Avg / +15.0% 1% Low (`0.0%` jank)** |
| **GL280 Private RAM / Working Set** | **1,264.3 MB / 389.8 MB** | 1,546.4 MB / 459.3 MB | **-282.1 MB (-18.2%) / -69.5 MB (-15.1%)** |
| **GL280 Host CPU** | **8.05%** | 9.27% | **-13.2% lower CPU** |

### Download & File Verification
- **Installer**: `VPhantom-Setup.exe`
- **Size**: `830,696,252` bytes (`792.21 MB` offline all-in-one package incl. Pie64 image)
- **SHA-256**: `95B918E91D846737AA09E813B6E5A34B585B35B28DCA5099740FE35D51B04767`

### System Requirements & Installation
- **OS**: Windows 10 / 11 (64-bit) with CPU Virtualization (`Intel VT-x` / `AMD-V`) enabled in BIOS/UEFI
- **RAM**: 8 GB minimum (4 GB allocated to guest)
- **GPU**: OpenGL / Vulkan capable GPU drivers
- **Install**: Download and run `VPhantom-Setup.exe` as Administrator, pick your installation path, and launch **VPhantom** from the desktop shortcut.
```
