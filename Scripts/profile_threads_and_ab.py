import ctypes
import ctypes.wintypes as wt
import json
import os
import pathlib
import subprocess
import time

k32 = ctypes.WinDLL("kernel32", use_last_error=True)
nt = ctypes.WinDLL("ntdll", use_last_error=True)
psapi = ctypes.WinDLL("psapi", use_last_error=True)

NCPU = os.cpu_count() or 16
SCRATCH = pathlib.Path(r"C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148\scratch")
APK_PATH = SCRATCH / "vpbench" / "VPhantomBench.apk"

TH32CS_SNAPTHREAD = 0x00000004
THREAD_QUERY_INFORMATION = 0x0040
PROCESS_QUERY_INFORMATION = 0x0400
PROCESS_VM_READ = 0x0010

class THREADENTRY32(ctypes.Structure):
    _fields_ = [
        ("dwSize", wt.DWORD), ("cntUsage", wt.DWORD), ("th32ThreadID", wt.DWORD),
        ("th32OwnerProcessID", wt.DWORD), ("tpBasePri", wt.LONG),
        ("tpDeltaPri", wt.LONG), ("dwFlags", wt.DWORD),
    ]

class FILETIME(ctypes.Structure):
    _fields_ = [("dwLowDateTime", wt.DWORD), ("dwHighDateTime", wt.DWORD)]

class PROCESS_MEMORY_COUNTERS_EX(ctypes.Structure):
    _fields_ = [
        ("cb", wt.DWORD), ("PageFaultCount", wt.DWORD),
        ("PeakWorkingSetSize", ctypes.c_size_t), ("WorkingSetSize", ctypes.c_size_t),
        ("QuotaPeakPagedPoolUsage", ctypes.c_size_t), ("QuotaPagedPoolUsage", ctypes.c_size_t),
        ("QuotaPeakNonPagedPoolUsage", ctypes.c_size_t), ("QuotaNonPagedPoolUsage", ctypes.c_size_t),
        ("PagefileUsage", ctypes.c_size_t), ("PeakPagefileUsage", ctypes.c_size_t),
        ("PrivateUsage", ctypes.c_size_t),
    ]

k32.CreateToolhelp32Snapshot.restype = wt.HANDLE
k32.Thread32First.argtypes = [wt.HANDLE, ctypes.POINTER(THREADENTRY32)]
k32.Thread32Next.argtypes = [wt.HANDLE, ctypes.POINTER(THREADENTRY32)]
k32.OpenThread.restype = wt.HANDLE
k32.OpenProcess.restype = wt.HANDLE
k32.GetThreadTimes.argtypes = [wt.HANDLE, ctypes.POINTER(FILETIME), ctypes.POINTER(FILETIME), ctypes.POINTER(FILETIME), ctypes.POINTER(FILETIME)]
k32.GetProcessTimes.argtypes = [wt.HANDLE, ctypes.POINTER(FILETIME), ctypes.POINTER(FILETIME), ctypes.POINTER(FILETIME), ctypes.POINTER(FILETIME)]
psapi.GetProcessMemoryInfo.argtypes = [wt.HANDLE, ctypes.POINTER(PROCESS_MEMORY_COUNTERS_EX), wt.DWORD]
psapi.EnumProcessModules.argtypes = [wt.HANDLE, ctypes.POINTER(wt.HMODULE), wt.DWORD, ctypes.POINTER(wt.DWORD)]
psapi.GetModuleFileNameExW.argtypes = [wt.HANDLE, wt.HMODULE, wt.LPWSTR, wt.DWORD]

class MODULEINFO(ctypes.Structure):
    _fields_ = [("lpBaseOfDll", ctypes.c_void_p), ("SizeOfImage", wt.DWORD), ("EntryPoint", ctypes.c_void_p)]
psapi.GetModuleInformation.argtypes = [wt.HANDLE, wt.HMODULE, ctypes.POINTER(MODULEINFO), wt.DWORD]

def ft_sec(ft):
    return ((ft.dwHighDateTime << 32) | ft.dwLowDateTime) * 1e-7

def get_mod_map(hproc):
    arr = (wt.HMODULE * 512)()
    needed = wt.DWORD()
    mods = []
    if psapi.EnumProcessModules(hproc, arr, ctypes.sizeof(arr), ctypes.byref(needed)):
        cnt = min(512, needed.value // ctypes.sizeof(wt.HMODULE))
        buf = ctypes.create_unicode_buffer(512)
        for i in range(cnt):
            mi = MODULEINFO()
            if psapi.GetModuleInformation(hproc, arr[i], ctypes.byref(mi), ctypes.sizeof(mi)):
                psapi.GetModuleFileNameExW(hproc, arr[i], buf, 512)
                base = mi.lpBaseOfDll or 0
                mods.append((base, base + mi.SizeOfImage, pathlib.Path(buf.value).name))
    return mods

def resolve_addr(mods, addr):
    for b, e, nm in mods:
        if b <= addr < e:
            return f"{nm}+0x{addr-b:x}"
    return f"0x{addr:x}"

def get_pid(name):
    out = subprocess.check_output(
        ["powershell", "-NoProfile", "-Command",
         f"(Get-Process -Name '{name}' -ErrorAction SilentlyContinue | Select-Object -First 1).Id"],
        text=True
    ).strip()
    return int(out) if out else None

def profile_threads(pid, dur=8.0):
    hproc = k32.OpenProcess(PROCESS_QUERY_INFORMATION | PROCESS_VM_READ, False, pid)
    mods = get_mod_map(hproc)

    def read_t():
        snap = k32.CreateToolhelp32Snapshot(TH32CS_SNAPTHREAD, 0)
        te = THREADENTRY32()
        te.dwSize = ctypes.sizeof(te)
        res = {}
        ok = k32.Thread32First(snap, ctypes.byref(te))
        while ok:
            if te.th32OwnerProcessID == pid:
                ht = k32.OpenThread(THREAD_QUERY_INFORMATION, False, te.th32ThreadID)
                if ht:
                    ct, et, kt, ut = FILETIME(), FILETIME(), FILETIME(), FILETIME()
                    if k32.GetThreadTimes(ht, ctypes.byref(ct), ctypes.byref(et), ctypes.byref(kt), ctypes.byref(ut)):
                        sa = ctypes.c_uint64(0)
                        nt.NtQueryInformationThread(ht, 9, ctypes.byref(sa), ctypes.sizeof(sa), None)
                        res[te.th32ThreadID] = (ft_sec(kt) + ft_sec(ut), sa.value)
                    k32.CloseHandle(ht)
            ok = k32.Thread32Next(snap, ctypes.byref(te))
        k32.CloseHandle(snap)
        return res

    t0 = time.perf_counter()
    s0 = read_t()
    time.sleep(dur)
    s1 = read_t()
    elapsed = time.perf_counter() - t0
    pmc = PROCESS_MEMORY_COUNTERS_EX()
    pmc.cb = ctypes.sizeof(pmc)
    psapi.GetProcessMemoryInfo(hproc, ctypes.byref(pmc), pmc.cb)
    k32.CloseHandle(hproc)

    diffs = []
    for tid, (t_end, sa) in s1.items():
        t_start = s0[tid][0] if tid in s0 else 0.0
        dt = max(0.0, t_end - t_start)
        if dt > 0.005:
            diffs.append((dt, round((dt / elapsed) * 100.0, 2), round((dt / (elapsed * NCPU)) * 100.0, 2), tid, resolve_addr(mods, sa)))
    diffs.sort(reverse=True)
    return {
        "thread_count": len(s1),
        "ws_mb": round(pmc.WorkingSetSize / (1024 * 1024), 1),
        "priv_mb": round(pmc.PrivateUsage / (1024 * 1024), 1),
        "total_cpu_pct": round(sum(x[2] for x in diffs), 2),
        "top_threads": [{"core_pct": x[1], "sys_pct": x[2], "tid": x[3], "start": x[4]} for x in diffs[:15]],
    }

def kill_all():
    subprocess.run(
        ["powershell", "-NoProfile", "-Command",
         "Get-Process | Where-Object { $_.ProcessName -match '^(HD-|Bstk|BlueStacks|VPhantom)' -and $_.ProcessName -ne 'VPhantomBench' } | Stop-Process -Force -ErrorAction SilentlyContinue"],
        capture_output=True
    )
    time.sleep(2.5)

def adb_cmd(adb_exe, *args, timeout=20):
    return subprocess.run([adb_exe, "-s", "127.0.0.1:5555", *args], capture_output=True, text=True, timeout=timeout, errors="replace")

def run_test(label, player_exe, adb_exe, conf_path, overrides=None, grab_internals=False):
    print(f"\n=== RUN {label} ===", flush=True)
    kill_all()
    orig = pathlib.Path(conf_path).read_text(encoding="utf-8")
    txt = orig.lstrip("\ufeff")
    if overrides:
        lines = txt.splitlines()
        kv = {}
        order = []
        for ln in lines:
            if "=" in ln:
                k, v = ln.split("=", 1)
                kv[k.strip()] = v.strip()
                order.append(k.strip())
        for k, v in overrides.items():
            if k not in kv:
                order.append(k)
            kv[k] = f'"{v}"'
        txt = "\n".join(f"{k}={kv[k]}" for k in order) + "\n"
        pathlib.Path(conf_path).write_text(txt, encoding="utf-8")

    try:
        t0 = time.perf_counter()
        subprocess.Popen([player_exe, "--instance", "Pie64"], cwd=str(pathlib.Path(player_exe).parent))
        boot = False
        while time.perf_counter() - t0 < 100:
            time.sleep(1.5)
            subprocess.run([adb_exe, "connect", "127.0.0.1:5555"], capture_output=True)
            if adb_cmd(adb_exe, "shell", "getprop", "sys.boot_completed").stdout.strip() == "1":
                boot = True
                break
        if not boot:
            raise RuntimeError(f"{label} boot timeout")
        boot_s = round(time.perf_counter() - t0, 1)
        time.sleep(6.0)

        internals = {}
        if grab_internals:
            internals["vphantom_init"] = adb_cmd(adb_exe, "shell", "cat /system/bin/vphantom_init.sh 2>/dev/null").stdout
            internals["pkgs"] = adb_cmd(adb_exe, "shell", "pm list packages -3; pm list packages -s | grep -E 'bluestacks|vphantom|gms|vending|launcher'").stdout
            internals["services"] = adb_cmd(adb_exe, "shell", "service list").stdout[:4000]
            internals["dumpsys_mem"] = adb_cmd(adb_exe, "shell", "dumpsys meminfo --local | head -n 55").stdout
            internals["df"] = adb_cmd(adb_exe, "shell", "df -h").stdout

        # Install if needed
        if "com.vphantom.bench" not in adb_cmd(adb_exe, "shell", "pm list packages com.vphantom.bench").stdout:
            adb_cmd(adb_exe, "install", "-r", str(APK_PATH), timeout=30)

        adb_cmd(adb_exe, "logcat", "-c")
        adb_cmd(adb_exe, "shell", "rm -f /sdcard/Android/data/com.vphantom.bench/files/result.json")
        adb_cmd(adb_exe, "shell", "am start -n com.vphantom.bench/.MainActivity --ei warmup 3 --ei sec 12 --ei draws 160")
        time.sleep(3.5)
        pid = get_pid("HD-Player")
        th_prof = profile_threads(pid, 10.0) if pid else {}
        time.sleep(3.0)

        res_file = adb_cmd(adb_exe, "shell", "cat /sdcard/Android/data/com.vphantom.bench/files/result.json").stdout.strip()
        if not res_file:
            for ln in adb_cmd(adb_exe, "logcat", "-d", "-s", "VPBench:I").stdout.splitlines():
                if "VPBENCH_JSON=" in ln:
                    res_file = ln.split("VPBENCH_JSON=", 1)[1].strip()
        bench = json.loads(res_file) if res_file else {}
        print(f"Boot={boot_s}s Bench={json.dumps(bench)}", flush=True)
        print(f"ThreadProf={json.dumps(th_prof)}", flush=True)
        adb_cmd(adb_exe, "shell", "am force-stop com.vphantom.bench")
        return {"label": label, "boot_s": boot_s, "bench": bench, "threads": th_prof, "internals": internals}
    finally:
        kill_all()
        pathlib.Path(conf_path).write_text(orig, encoding="utf-8")

def main():
    msi_exe = r"C:\Program Files\BlueStacks_msi5\HD-Player.exe"
    msi_adb = r"C:\Program Files\BlueStacks_msi5\HD-Adb.exe"
    msi_conf = r"C:\ProgramData\BlueStacks_msi5\bluestacks.conf"

    vp_exe = r"C:\Users\vik\AppData\Local\Programs\VPhantom\Engine\HD-Player.exe"
    vp_adb = r"C:\Users\vik\AppData\Local\Programs\VPhantom\Engine\HD-Adb.exe"
    vp_conf = r"C:\Users\vik\AppData\Local\Programs\VPhantom\Data\bluestacks.conf"

    # 1. MSI matched to 1600x900 + draws=160
    r_msi = run_test("MSI_1600x900", msi_exe, msi_adb, msi_conf, {
        "bst.instance.Pie64.fb_width": "1600",
        "bst.instance.Pie64.fb_height": "900",
    }, grab_internals=True)

    # 2. VPhantom current defaults (with adb=1) + draws=160 + internals dump
    r_vp_def = run_test("VP_Default_1600x900", vp_exe, vp_adb, vp_conf, {
        "bst.enable_adb_access": "1",
    }, grab_internals=True)

    # 3. VPhantom with qt_renderer=Software + astc=disabled + bloat flags off!
    r_vp_tuned_conf = run_test("VP_TunedConf_1600x900", vp_exe, vp_adb, vp_conf, {
        "bst.enable_adb_access": "1",
        "bst.qt_renderer": "Software",
        "bst.instance.Pie64.astc_decoding_mode": "disabled",
        "bst.enable_programmatic_ads": "0",
        "bst.launch_store_on_boot": "0",
        "bst.feature.programmatic_ads": "0",
        "bst.feature.show_gp_ads": "0",
        "bst.feature.show_sdk_gp_popup": "0",
        "bst.feature.nowbux": "0",
        "bst.feature.nowgg_cloud_upload_enabled": "0",
        "bst.feature.nowgg_login_popup": "0",
        "bst.feature.auto_upload_nowgg_moments": "0",
        "bst.feature.auto_upload_nowgg_recording": "0",
        "bst.feature.live_stream": "0",
        "bst.feature.show_moments": "0",
        "bst.feature.enable_debug_info": "",
        "bst.feature.send_internal_notification_stats": "0",
        "bst.feature.send_nowbux_login_boot_stats": "0",
        "bst.feature.send_programmatic_ads_boot_stats": "0",
        "bst.feature.send_programmatic_ads_click_stats": "0",
        "bst.usage_stats_interval": "0",
        "bst.feature.app_install_stats": "0",
        "bst.feature.usage_stats": "0",
        "bst.enable_auto_upload_recording": "0",
        "bst.enable_image_detection": "0",
        "bst.mem_pcr_pclimit": "96",
    })

    out = SCRATCH / "profile_ab.json"
    out.write_text(json.dumps({"msi": r_msi, "vp_default": r_vp_def, "vp_tuned_conf": r_vp_tuned_conf}, indent=2), encoding="utf-8")
    print("Saved", out, flush=True)

if __name__ == "__main__":
    main()
