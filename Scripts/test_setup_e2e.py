import ctypes, pathlib, shutil, subprocess, sys, time, traceback, winreg
from ctypes import wintypes

SCR = pathlib.Path(r"C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148\scratch")
LOG = SCR / "test_setup_e2e.log"

if "--elevated" not in sys.argv:
    if LOG.exists(): LOG.unlink()
    class SHELLEXECUTEINFOW(ctypes.Structure):
        _fields_ = [
            ("cbSize", wintypes.DWORD), ("fMask", wintypes.ULONG), ("hwnd", wintypes.HWND),
            ("lpVerb", wintypes.LPCWSTR), ("lpFile", wintypes.LPCWSTR), ("lpParameters", wintypes.LPCWSTR),
            ("lpDirectory", wintypes.LPCWSTR), ("nShow", ctypes.c_int), ("hInstApp", wintypes.HINSTANCE),
            ("lpIDList", ctypes.c_void_p), ("lpClass", wintypes.LPCWSTR), ("hkeyClass", wintypes.HKEY),
            ("dwHotKey", wintypes.DWORD), ("hIconOrMonitor", wintypes.HANDLE), ("hProcess", wintypes.HANDLE),
        ]
    sei = SHELLEXECUTEINFOW()
    sei.cbSize = ctypes.sizeof(SHELLEXECUTEINFOW)
    sei.fMask = 0x40
    sei.lpVerb = "runas"
    sei.lpFile = sys.executable
    sei.lpParameters = f'"{__file__}" --elevated'
    sei.nShow = 0
    assert ctypes.windll.shell32.ShellExecuteExW(ctypes.byref(sei)) and sei.hProcess
    ctypes.windll.kernel32.WaitForSingleObject(sei.hProcess, 180_000)
    ec = wintypes.DWORD(0)
    ctypes.windll.kernel32.GetExitCodeProcess(sei.hProcess, ctypes.byref(ec))
    ctypes.windll.kernel32.CloseHandle(sei.hProcess)
    print(LOG.read_text(encoding="utf-8", errors="replace"))
    sys.exit(ec.value)

_logf = LOG.open("w", encoding="utf-8", buffering=1)
def p(msg):
    _logf.write(str(msg) + "\n")
    _logf.flush()
    try:
        print(msg)
    except Exception:
        pass

SETUP = r"c:\Users\vik\Documents\VPhantom Emulator\VPhantom-Setup.exe"
TARGET = pathlib.Path(r"C:\Users\vik\AppData\Local\Temp\vp_e2e_test")
DIAG = pathlib.Path(r"C:\Users\vik\AppData\Local\Temp\vp_diag2")
CAP = SCR / "ui_balanced_e2e"
CAP.mkdir(parents=True, exist_ok=True)
if TARGET.exists(): shutil.rmtree(TARGET, ignore_errors=True)
if DIAG.exists(): shutil.rmtree(DIAG, ignore_errors=True)

try:
    p("IsAdmin=" + str(ctypes.windll.shell32.IsUserAnAdmin()))
    k32 = ctypes.windll.kernel32
    k32.CreateNamedPipeW.argtypes = [wintypes.LPCWSTR, wintypes.DWORD, wintypes.DWORD, wintypes.DWORD, wintypes.DWORD, wintypes.DWORD, wintypes.DWORD, ctypes.c_void_p]
    k32.CreateNamedPipeW.restype = wintypes.HANDLE
    k32.ConnectNamedPipe.argtypes = [wintypes.HANDLE, ctypes.c_void_p]
    k32.ReadFile.argtypes = [wintypes.HANDLE, ctypes.c_void_p, wintypes.DWORD, ctypes.POINTER(wintypes.DWORD), ctypes.c_void_p]
    k32.CloseHandle.argtypes = [wintypes.HANDLE]
    pn = r"\\.\pipe\vp_e2e_pipe"
    hp = k32.CreateNamedPipeW(pn, 1, 0, 1, 65536, 65536, 0, None)
    p1 = subprocess.Popen([SETUP, "--worker-install", "--pipe", pn, "--target", str(TARGET), "--image", "Pie64", "--shortcut", "0"])
    k32.ConnectNamedPipe(hp, None)
    buf = ctypes.create_string_buffer(65536)
    rd = wintypes.DWORD(0)
    while k32.ReadFile(hp, buf, 65536, ctypes.byref(rd), None) and rd.value > 0:
        for line in buf.raw[:rd.value].decode("utf-8", "replace").splitlines():
            p(f"[PIPE] {line}")
    k32.CloseHandle(hp)
    rc1 = p1.wait()
    p(f"Install exit={rc1}")
    assert rc1 == 0
    p("STEP 1: checking uninst")
    uninst = TARGET / "Engine" / "VPhantomUninstaller.exe"
    p(f"uninst exists={uninst.exists()}")
    assert uninst.exists() and uninst.stat().st_size > 3_000_000, f"Bad stub: exists={uninst.exists()} size={uninst.stat().st_size if uninst.exists() else 0}"
    p("STEP 2: checking req files")
    for req in [
        TARGET / "Engine" / "VP-Launcher.exe",
        TARGET / "Engine" / "VphnSVC.exe",
        TARGET / "Engine" / "BstkDrv_nxt.sys",
        TARGET / "Engine" / "BstkVMMR0_nxt.r0",
        TARGET / "Engine" / "BstkDDR0.r0",
        TARGET / "Engine" / "VphnTypeLib.dll",
        TARGET / "Engine" / "VP-Common.dll",
        TARGET / "Data" / "Engine" / "Pie64" / "Root.vhd",
        TARGET / "Data" / "Engine" / "Pie64" / "Pie64.vphn",
        TARGET / "Data" / "Engine" / "Manager" / "VphnGlobal.xml",
        TARGET / "Data" / "vphantom.conf",
    ]:
        assert req.exists(), f"Missing deployed file: {req}"
    p("STEP 3: checking stale")

    WHQL_ALLOW = {"bstkdrv_nxt.sys", "bstkvmmr0_nxt.r0", "bstkddr0.r0"}
    stale = []
    for fp in (TARGET / "Engine").rglob("*"):
        fn = fp.name.lower()
        if fn in WHQL_ALLOW: continue
        if any(tok in fn for tok in ("bluestacks", "bstk", "vphk", "hd-", "adb", "multiinstance", "_nxt", "vhndrv", "vphndrv", "vphnvmmr0", "vphnddr0")):
            stale.append(str(fp.relative_to(TARGET)))
    assert not stale, f"Stale files deployed: {stale}"
    assert not pathlib.Path(r"C:\Users\vik\AppData\Local\VPhantom\Staging\WebView2").exists()
    p(f"Verified deployed Engine+Data, stub={uninst.stat().st_size}B, zero stale files!")

    drv_up = subprocess.run(["sc", "query", "VPhantomDrv"], capture_output=True, text=True)
    p(f"VPhantomDrv after install rc={drv_up.returncode} running={'RUNNING' in drv_up.stdout}")
    assert drv_up.returncode == 0 and "RUNNING" in drv_up.stdout, drv_up.stdout

    for kpath in [r"SOFTWARE\VPhantom", r"SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\VPhantom"]:
        with winreg.OpenKey(winreg.HKEY_LOCAL_MACHINE, kpath):
            pass
    p("Verified HKLM\\SOFTWARE\\VPhantom + Uninstall\\VPhantom keys present")

    # Launch VP-Launcher.exe to verify startup, COM, Qt, VphnSVC, Ring-0 driver, and Android Ready boot
    launcher = subprocess.Popen([str(TARGET / "Engine" / "VP-Launcher.exe"), "--instance", "Pie64"], cwd=str(TARGET / "Engine"))
    plr_log = TARGET / "Data" / "Logs" / "Player.log"
    ready_seen = False
    for _ in range(25):
        time.sleep(2.0)
        if plr_log.exists():
            ptxt = plr_log.read_text(encoding="utf-8", errors="replace")
            if "[Ready]" in ptxt:
                ready_seen = True
                time.sleep(6.0)
                break
        if launcher.poll() is not None:
            break
    alive = launcher.poll() is None
    svc_ps = subprocess.run(["tasklist", "/FI", "IMAGENAME eq VphnSVC.exe"], capture_output=True, text=True)
    p(f"Launch check: VP-Launcher alive={alive}, ready_seen={ready_seen}, VphnSVC running={'VphnSVC.exe' in svc_ps.stdout}")
    logs = list((TARGET / "Data" / "Logs").glob("*.log"))
    p(f"Logs generated: {[x.name for x in logs]}")
    for lp in logs:
        txt = lp.read_text(encoding="utf-8", errors="replace").splitlines()
        errs = [ln for ln in txt if "fatal" in ln.lower() or "crash" in ln.lower()][:5]
        if errs:
            p(f"  [{lp.name} warn]: {errs}")
        assert not errs, f"Fatal/crash in {lp.name}: {errs}"
    core_log = TARGET / "Data" / "Engine" / "Pie64" / "Logs" / "VphnCore.log"
    p(f"VphnCore.log exists={core_log.exists()}")
    if core_log.exists():
        clines = core_log.read_text(encoding="utf-8", errors="replace").splitlines()
        p(f"  VphnCore.log lines={len(clines)}")
        for ln in clines:
            if any(k in ln for k in ("SUP: Loaded", "Changing the VM state", "Assertion Failed", "Power up failed", "VERR_", "ACPI: Reset", "ERROR [COM]", "VMMDev: Guest Log")):
                p(f"  [CORE] {ln}")
    assert alive and ready_seen, f"VP-Launcher failed boot: alive={alive} ready={ready_seen} rc={launcher.returncode}"

    subprocess.run(["taskkill", "/F", "/IM", "VP-Launcher.exe"], capture_output=True)
    subprocess.run(["taskkill", "/F", "/IM", "VphnSVC.exe"], capture_output=True)
    subprocess.run(["taskkill", "/F", "/IM", "ffmpeg.exe"], capture_output=True)
    time.sleep(2.0)

    # Capture VPhantomUninstaller.exe WITHOUT passing --uninstall
    r2 = subprocess.run([str(uninst), "--verify-capture", str(CAP)], capture_output=True, text=True, timeout=15)
    p(f"Auto-detect Uninstaller capture rc={r2.returncode}")
    assert r2.returncode == 0

    # Silent uninstall & verify full cleanup
    r3 = subprocess.run([str(uninst), "--uninstall", "--silent"], capture_output=True, text=True, timeout=60)
    p(f"Silent uninstall rc={r3.returncode}")
    assert r3.returncode == 0
    time.sleep(3.5)
    p(f"Target dir removed={not TARGET.exists()}")
    assert not TARGET.exists()
    for kpath in [r"SOFTWARE\VPhantom", r"SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\VPhantom", r"SOFTWARE\BlueStacks_nxt"]:
        absent = False
        try:
            with winreg.OpenKey(winreg.HKEY_LOCAL_MACHINE, kpath): pass
        except FileNotFoundError:
            absent = True
        p(f"HKLM\\{kpath} absent={absent}")
        assert absent
    for sname in ("VPhantomDrv", "BlueStacksDrv_nxt"):
        drv = subprocess.run(["sc", "query", sname], capture_output=True, text=True)
        p(f"{sname} sc query rc={drv.returncode}")
        assert drv.returncode == 1060
    p("SETUP_UNINST_E2E_OK")
except BaseException as exc:
    p(f"CAUGHT {type(exc).__name__}: {exc}\n" + traceback.format_exc())
    raise
finally:
    subprocess.run(["taskkill", "/F", "/IM", "VP-Launcher.exe"], capture_output=True)
    subprocess.run(["taskkill", "/F", "/IM", "VphnSVC.exe"], capture_output=True)
    if TARGET.exists(): shutil.rmtree(TARGET, ignore_errors=True)
    _logf.close()
