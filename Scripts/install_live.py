import ctypes, pathlib, subprocess, sys
from ctypes import wintypes

SCR = pathlib.Path(r"C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148\scratch")
LOG = SCR / "install_live.log"
SETUP = r"c:\Users\vik\Documents\VPhantom Emulator\VPhantom-Setup.exe"
TARGET = r"C:\Users\vik\AppData\Local\Programs\VPhantom"

if "--elevated" not in sys.argv:
    if LOG.exists():
        LOG.unlink()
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
    if LOG.exists():
        print(LOG.read_text(encoding="utf-8", errors="replace"))
    sys.exit(ec.value)

import shutil, time
for proc in ("VP-Launcher.exe", "VphnSVC.exe", "VphnVMMgr.exe"):
    subprocess.run(["taskkill", "/F", "/IM", proc], capture_output=True)
time.sleep(0.5)
tpath = pathlib.Path(TARGET)
if tpath.exists():
    shutil.rmtree(tpath, ignore_errors=True)
r = subprocess.run([SETUP, "--worker-install", "--target", TARGET, "--image", "Pie64", "--shortcut", "1"], capture_output=True, text=True)
LOG.write_text(f"rc={r.returncode}\nstdout={r.stdout}\nstderr={r.stderr}\n", encoding="utf-8")
sys.exit(r.returncode)
