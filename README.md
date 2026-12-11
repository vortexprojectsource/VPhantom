# VPhantom v1.0.0

**VPhantom** is a heavily modified, debloated, and performance-tuned edition of **BlueStacks 5 (App Player 5.22.140.1032)** redesigned to run as a standalone, ad-free, low-overhead Windows Android gaming emulator (`1.0.0`).

> **Transparency & Heritage Notice**: VPhantom is built upon the BlueStacks 5 VirtualBox Ring-0 hypervisor (`BstkDrv_nxt.sys`, `BstkVMMR0_nxt.r0`, `BstkDDR0.r0`) and host/guest runtime foundation. Telemetry sinks, advertising modules, web-shell wrappers (`BlueStacks X`), background companion daemons, and unnecessary Android services have been stripped or disabled to minimize RAM commit, background CPU wakeups, and heavy OpenGL frame latency.

---

## Key Modifications vs Stock BlueStacks / App Player

### 1. Debloating & Telemetry Removal
- **No `BlueStacks X` / Web Launcher**: Eliminated the redundant Electron/Qt `BSX` storefront/ad shell (`~500+ MB` runtime web stack). `VP-Launcher.exe` boots straight into the Android instance.
- **No Adware or Cloud Bloat**: Disabled programmatic ads, `nowBux`, `now.gg` login popups, auto-recording/Moments uploads, and usage stats pipelines (remapped to `.local` non-routable hosts).
- **Cleaned Host Toolset**: Removed `HD-Adb`, `MultiInstanceManager` standalone shortcuts, and uninstaller wrapper bloat; rebuilt all 7 `.NET` support tools (`VP-Common`, `VP-ComRegistrar`, `VP-DataManager`, `VP-EnableHyperV`, `VP-Helper`, `VP-LogCollector`, `VphnTypeLib`) from IL/BAML at version `1.0.0`.
- **Leaner Guest Services (`150` vs `174` processes)**: `vphantom_init.sh` (`Root.vhd` `/system/bin/vphantom_init.sh`) stops 20 unused Android daemons (`pagefusion`, `perfprofd`, `incidentd`, `dumpstate`, `traced`, `cameraserver`, `drm`, `mdnsd`, `thermalservice`, `wificond`, etc.) and disables 13 redundant system apps + 13 Google Mobile Services telemetry/nearby/wearable receivers on first provisioning—preserving Google Play Store and Play Games login intact.

### 2. Performance & Frame-Pacing Engineering
- **NVIDIA & Windows GPU Performance Profile**: `VPhantomInstaller` configures Windows `UserGpuPreferences` (`GpuPreference=2`) and creates an NVIDIA DRS profile for `vp-launcher.exe` (`Prefer Maximum Performance`, `Threaded Optimization On`, `VSync Force Off`, `Max Pre-Rendered Frames = 1`) via `nvapi64.dll` (safely skipped on non-NVIDIA GPUs) so the discrete GPU stays boosted cleanly across both light and heavy OpenGL loads.
- **Automatic Host Boost**: `VP-Launcher.exe` locks `HIGH_PRIORITY_CLASS` (`prio=128`) at startup for predictable thread scheduling against Windows background load.
- **Real-Time OpenGL FPS Bridge**: Custom shared-memory telemetry (`Local\VPhantomLiveFps`) hooks frame presentation in `libOpenglRender.dll` / `VP-Opengl-Native.dll` and feeds live FPS directly into the Qt6 footer HUD (`VP-Launcher.exe`).
- **Guest Zero-Jitter Graphics Properties**: Configures SurfaceFlinger (`debug.sf.latch_unsignaled=1`, zero phase offsets), disables HWUI/RenderThread VSync locks (`debug.egl.swapinterval=0`, `debug.hwui.disable_vsync=true`), turns off system blurs (`persist.sys.sf.disable_blurs=1`), sets CPU scaling governors to `performance`, and switches `pm.dexopt` to `extract` for faster APK installs.

### 3. Custom Installer, UI Theme & Secure Boot Compatibility
- **C++20 / WebView2 Standalone Installer (`VPhantomInstaller`)**: Single self-extracting `VPhantom-Setup.exe` (`VPhantomPacker`) with animated WebM dark-violet UI, progress telemetry, clean Registry & Apps registration (`1.0.0`), and full uninstaller support.
- **Custom Qt6 Dark-Violet Chrome & Android Launcher**: Rebuilt QML/RCC skins (`VP-Launcher_RCC`, `MIM_RCC`) and privileged `VPhantomLauncher` (`Nova Launcher 9.0.5` + `VPhantomWallpaperEnforcer`).
- **Signed WHQL Ring-0 Drivers Preserved**: Keeps original Microsoft WHQL-signed hypervisor kernel binaries (`BstkDrv_nxt.sys`, `BstkVMMR0_nxt.r0`, `BstkDDR0.r0`) unmodified so **Windows Secure Boot remains ON** without requiring Test Signing Mode.

---

## Live Benchmark Comparison: VPhantom v1.0.0 vs MSI App Player 5

All measurements were captured back-to-back on the same host (**Windows 11 x64**, **Intel Core 7 240H**, **NVIDIA GeForce RTX 3050 6GB Laptop GPU**) under identical VM settings (`4 vCPU`, `4096 MB RAM`, `1600x900`, `240 DPI`, `OpenGL`, `ASTC Disabled`, `VSync Off`, `Max FPS = 240`) using `Scripts/compare_worker.py` and `VPhantomBench.apk`.

| Metric | VPhantom v1.0.0 | MSI App Player 5 | Difference |
|---|---:|---:|---|
| **Host Priority Class** | `128` (`HIGH`) | `32` (`NORMAL`) | Higher scheduling priority |
| **Guest Background Processes (`ps -A`)** | **148** | 172 | **-24 processes (-14.0%)** |
| **Idle Host CPU** | **0.06%** | 0.19% | **3.2x lower idle CPU** |
| **Idle Host Private RAM** | **1,040.4 MB** | 1,156.9 MB | **-116.5 MB (-10.1%)** |
| **GL60 Light Load Avg FPS** | **423.05 FPS** | 400.14 FPS | **+5.7% faster** |
| **GL60 Light Load 1% Low FPS** | **221.77 FPS** | 215.19 FPS | **+3.1% higher 1% low** |
| **GL60 Mean / Max Frame Time** | **2.364 ms / 6.980 ms** | 2.499 ms / 66.967 ms | **0.0% jank** vs 0.02% |
| **GL60 Host Private RAM** | **1,246.6 MB** | 1,354.1 MB | **-107.5 MB (-7.9%)** |
| **GL280 Heavy Load Avg FPS** | **375.76 FPS** | 342.95 FPS | **+9.6% faster** |
| **GL280 Heavy Load 1% Low FPS** | **220.43 FPS** | 191.71 FPS | **+15.0% higher 1% low** |
| **GL280 Mean / p99 / Max Frame Time** | **2.661 / 4.537 / 7.829 ms** | 2.916 / 5.216 / 19.769 ms | **0.0% jank** vs 0.03% |
| **GL280 Host Private RAM** | **1,264.3 MB** | 1,546.4 MB | **-282.1 MB (-18.2%)** |
| **GL280 Host Working Set** | **389.8 MB** | 459.3 MB | **-69.5 MB (-15.1%)** |
| **GL280 Host CPU Utilization** | **8.05%** | 9.27% | **-13.2% lower CPU** |
| **Steady Boot (`sys.boot_completed=1`)** | 8.2 s (up to 6.6 s) | 6.6 s | Clean init provisioning |
| **Total Clean Install Footprint** | **369 files / 4,043.80 MB** | 411 files / 8,562.76 MB* | Compact single-runtime layout |

*\*Note: Active MSI App Player reference installation included cached user app/game data (`BlueStacks_msi5` `ProgramFiles` alone = 280 files / 283.32 MB + `ProgramData` 8,279.43 MB).*

---

## Project Structure

```text
VPhantom Project/
├── build-setup.bat           # One-click Windows MSVC + Packer script to build VPhantom-Setup.exe
├── .gitignore                # Ignores build intermediates, logs, and >100 MB release payloads
├── README.md                 # Project architecture, benchmarks, and build guide
├── RELEASE.md                # Ready-to-publish GitHub Release notes & SHA-256 verification
├── Android/
│   ├── VPhantomLauncher/     # VPhantomWallpaperEnforcer.java, Nova base, priv-app XML, built APK & assets
│   ├── VPhantomBench/        # Custom OpenGL ES 2.0 frame-time benchmark Java app & build script
│   └── GuestSystem/          # vphantom_init.sh, build.prop, offline VHD/ext4 patchers & e2fs tools
├── CommonInstallUtils/       # Shared installer runtime helpers & VC++/Qt/ANGLE dependencies
├── DotNetSources/            # Rebuilt IL + WPF BAML sources for 7 .NET tools & rebuild_dotnet.py
├── EngineUI/                 # Qt6 QML/RCC skins (VP-Launcher_RCC, MIM_RCC, Qt_Rebuilt) & WebM/image assets
├── Images/                   # Android Pie64 VM disk images (Pie64.7z + Root.vhd / Data.vhdx / fastboot.vdi)
├── Installer/                # Runtime archives (PF.zip, PD.zip, CommonInstallUtils.zip), UI & 7zr.exe
├── ProgramData/              # Default Engine config templates (Oem.cfg, VphnGlobal.xml.in), InputMapper
├── ProgramFiles/             # Native Windows engine binaries (VP-Launcher.exe, VphnSVC.exe, WHQL drivers)
├── Scripts/                  # Python tooling for branding, patching, RCC packing, setup & benchmarking
└── VPhantomInstaller/        # C++20 / Win32 / WebView2 setup stub & VPhantomPacker CMake source
```

> **GitHub Upload Note**: Files above GitHub's 100 MB limit (`Images/Pie64/Root.vhd`, `Images/Pie64.7z`, `Installer/PF.zip`, `ProgramFiles/Qt6WebEngineCore.dll`, and the built `VPhantom-Setup.exe`) are excluded in `.gitignore`. Upload `VPhantom-Setup.exe` cleanly via **GitHub Releases** (or track `Images/` and `Qt6WebEngineCore.dll` with **Git LFS**).

---

## Building from Source (Windows x64)

### Prerequisites
- Windows 10 / 11 x64
- Visual Studio 2022 / 2026 C++ Desktop toolchain (`cl.exe`, CMake)
- Python 3.10+ (plus `capstone` / `Pillow` / `psutil` for optional patching & benchmark scripts)
- .NET Framework 4.x (`ilasm.exe`, only required when rebuilding `DotNetSources/`)
- Android SDK Build-Tools (only required when rebuilding `Android/VPhantomBench/`)

### Build Standalone Installer (`VPhantom-Setup.exe`)
Run inside `VPhantom Project\`:
```bat
build-setup.bat
```
Optional custom output path:
```bat
build-setup.bat dist\VPhantom-Setup.exe
```

What `build-setup.bat` performs automatically:
1. Initializes the MSVC x64 developer environment and configures/builds `VPhantomInstaller.exe` + `VPhantomPacker.exe` via CMake.
2. Repacks `CommonInstallUtils.zip` and `PD.zip` while preserving empty runtime directories (`SharedFolder`, `Dumps`, `Logs`).
3. Recomputes valid PE checksums on modified unsigned binaries, rebuilds `PF.zip`, and packages the single offline executable `VPhantom-Setup.exe`.

### Rebuild `VPhantomBench.apk`
```bat
python Android\VPhantomBench\build_vpbench.py
```

### Run Live Comparison Benchmark
Requires both VPhantom and MSI App Player 5 installed:
```bat
python Scripts\compare_worker.py
```
