import ctypes
import ctypes.wintypes as wt
import json
import os
import pathlib
import subprocess
import time

# ---- Win32 Process Telemetry via ctypes (zero external dependencies) ----
psapi = ctypes.WinDLL("psapi", use_last_error=True)
k32 = ctypes.WinDLL("kernel32", use_last_error=True)

PROCESS_QUERY_INFORMATION = 0x0400
PROCESS_VM_READ = 0x0010

class PROCESS_MEMORY_COUNTERS_EX(ctypes.Structure):
    _fields_ = [
        ("cb", wt.DWORD),
        ("PageFaultCount", wt.DWORD),
        ("PeakWorkingSetSize", ctypes.c_size_t),
        ("WorkingSetSize", ctypes.c_size_t),
        ("QuotaPeakPagedPoolUsage", ctypes.c_size_t),
        ("QuotaPagedPoolUsage", ctypes.c_size_t),
        ("QuotaPeakNonPagedPoolUsage", ctypes.c_size_t),
        ("QuotaNonPagedPoolUsage", ctypes.c_size_t),
        ("PagefileUsage", ctypes.c_size_t),
        ("PeakPagefileUsage", ctypes.c_size_t),
        ("PrivateUsage", ctypes.c_size_t),
    ]

class FILETIME(ctypes.Structure):
    _fields_ = [("dwLowDateTime", wt.DWORD), ("dwHighDateTime", wt.DWORD)]

def ft_to_sec(ft: FILETIME) -> float:
    val = (ft.dwHighDateTime << 32) | ft.dwLowDateTime
    return val * 1e-7

k32.OpenProcess.restype = wt.HANDLE
k32.GetProcessTimes.argtypes = [wt.HANDLE, ctypes.POINTER(FILETIME), ctypes.POINTER(FILETIME), ctypes.POINTER(FILETIME), ctypes.POINTER(FILETIME)]
psapi.GetProcessMemoryInfo.argtypes = [wt.HANDLE, ctypes.POINTER(PROCESS_MEMORY_COUNTERS_EX), wt.DWORD]

NCPU = os.cpu_count() or 16
SCRATCH = pathlib.Path(r"C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148\scratch")
APK_PATH = SCRATCH / "vpbench" / "VPhantomBench.apk"

def list_target_pids():
    # Enumerate running processes matching emulator binaries
    out = subprocess.check_output(
        ["powershell", "-NoProfile", "-Command",
         "Get-Process | Where-Object { $_.ProcessName -match '^(HD-|Bstk|BlueStacks|VPhantom|VP-|Vphn)' } | Select-Object Id,ProcessName | ConvertTo-Json -Compress"],
        text=True
    ).strip()
    if not out:
        return []
    data = json.loads(out)
    if isinstance(data, dict):
        data = [data]
    return [(int(x["Id"]), x["ProcessName"]) for x in data]

def sample_host_metrics():
    pids = list_target_pids()
    total_ws = 0
    total_priv = 0
    per_proc = {}
    cpu_times = {}
    for pid, name in pids:
        h = k32.OpenProcess(PROCESS_QUERY_INFORMATION | PROCESS_VM_READ, False, pid)
        if not h:
            continue
        try:
            pmc = PROCESS_MEMORY_COUNTERS_EX()
            pmc.cb = ctypes.sizeof(pmc)
            if psapi.GetProcessMemoryInfo(h, ctypes.byref(pmc), pmc.cb):
                ws_mb = pmc.WorkingSetSize / (1024 * 1024)
                priv_mb = pmc.PrivateUsage / (1024 * 1024)
                total_ws += ws_mb
                total_priv += priv_mb
                per_proc[f"{name}:{pid}"] = (round(ws_mb, 1), round(priv_mb, 1))
            ct, et, kt, ut = FILETIME(), FILETIME(), FILETIME(), FILETIME()
            if k32.GetProcessTimes(h, ctypes.byref(ct), ctypes.byref(et), ctypes.byref(kt), ctypes.byref(ut)):
                cpu_times[pid] = (name, ft_to_sec(kt) + ft_to_sec(ut))
        finally:
            k32.CloseHandle(h)
    return total_ws, total_priv, per_proc, cpu_times

def measure_window(duration_s: float, label: str):
    t0 = time.perf_counter()
    _, _, _, prev_cpu = sample_host_metrics()
    prev_t = t0
    ws_samples = []
    priv_samples = []
    sys_cpu_samples = []
    last_procs = {}
    proc_cpu_acc = {}

    while time.perf_counter() - t0 < duration_s:
        time.sleep(0.5)
        now = time.perf_counter()
        dt = now - prev_t
        ws, priv, procs, cur_cpu = sample_host_metrics()
        ws_samples.append(ws)
        priv_samples.append(priv)
        last_procs = procs
        tot_dcpu = 0.0
        for pid, (nm, tcpu) in cur_cpu.items():
            if pid in prev_cpu:
                d = max(0.0, tcpu - prev_cpu[pid][1])
                tot_dcpu += d
                proc_cpu_acc[nm] = proc_cpu_acc.get(nm, 0.0) + d
        sys_pct = (tot_dcpu / (dt * NCPU)) * 100.0 if dt > 0 else 0.0
        sys_cpu_samples.append(sys_pct)
        prev_cpu = cur_cpu
        prev_t = now

    elapsed = time.perf_counter() - t0
    per_proc_pct = {k: round((v / (elapsed * NCPU)) * 100.0, 2) for k, v in proc_cpu_acc.items()}
    return {
        "label": label,
        "duration_s": round(elapsed, 2),
        "avg_cpu_pct": round(sum(sys_cpu_samples) / max(1, len(sys_cpu_samples)), 2),
        "max_cpu_pct": round(max(sys_cpu_samples, default=0.0), 2),
        "per_proc_cpu_pct": per_proc_pct,
        "avg_ws_mb": round(sum(ws_samples) / max(1, len(ws_samples)), 1),
        "max_ws_mb": round(max(ws_samples, default=0.0), 1),
        "avg_priv_mb": round(sum(priv_samples) / max(1, len(priv_samples)), 1),
        "max_priv_mb": round(max(priv_samples, default=0.0), 1),
        "last_procs_mem_mb": last_procs,
    }

def kill_all():
    subprocess.run(
        ["powershell", "-NoProfile", "-Command",
         "Get-Process | Where-Object { $_.ProcessName -match '^(HD-|Bstk|BlueStacks|VPhantom|VP-|Vphn)' -and $_.ProcessName -ne 'VPhantomBench' } | Stop-Process -Force -ErrorAction SilentlyContinue"],
        capture_output=True
    )
    time.sleep(2.5)

def adb_cmd(adb_exe, *args, timeout=15):
    return subprocess.run([adb_exe, "-s", "127.0.0.1:5555", *args], capture_output=True, text=True, timeout=timeout, errors="replace")

def run_suite(name, player_exe, adb_exe, conf_path, enable_adb_Temporarily=False):
    print(f"\n==================== BENCHMARKING {name} ====================", flush=True)
    kill_all()
    orig_conf = None
    if conf_path and enable_adb_Temporarily:
        orig_conf = pathlib.Path(conf_path).read_text(encoding="utf-8")
        c = orig_conf.lstrip("\ufeff").replace('bst.enable_adb_access="0"', 'bst.enable_adb_access="1"')
        pathlib.Path(conf_path).write_text(c, encoding="utf-8")

    try:
        t_launch = time.perf_counter()
        subprocess.Popen([player_exe, "--instance", "Pie64"], cwd=str(pathlib.Path(player_exe).parent))
        boot_ok = False
        while time.perf_counter() - t_launch < 110:
            time.sleep(2.0)
            subprocess.run([adb_exe, "connect", "127.0.0.1:5555"], capture_output=True)
            r = subprocess.run([adb_exe, "-s", "127.0.0.1:5555", "shell", "getprop", "sys.boot_completed"], capture_output=True, text=True)
            if r.stdout.strip() == "1":
                boot_ok = True
                break
        boot_s = round(time.perf_counter() - t_launch, 1)
        print(f"Boot: ok={boot_ok}, time={boot_s}s", flush=True)
        if not boot_ok:
            raise RuntimeError(f"{name} boot failed")

        # Settle desktop for 8s so post-boot services finish initializing
        time.sleep(8.0)
        idle_host = measure_window(8.0, f"{name}_idle")
        print("Idle host:", json.dumps(idle_host), flush=True)

        # Guest idle snapshot
        meminfo = adb_cmd(adb_exe, "shell", "head -n 15 /proc/meminfo").stdout.strip()
        top_out = adb_cmd(adb_exe, "shell", "top -n 1 -b -m 20").stdout.strip()
        ps_cnt = adb_cmd(adb_exe, "shell", "ps -A | wc -l").stdout.strip()
        ps_list = adb_cmd(adb_exe, "shell", "ps -A -o PID,RSS,NAME").stdout.strip()
        props_out = adb_cmd(adb_exe, "shell", "getprop | grep -E 'qemu|hw|bst|renderer|heap|fps|surface_flinger|dalvik|ro\\.build\\.version|ro\\.product'").stdout.strip()

        # Install and run VPhantomBench.apk (warmup 3s + measured 12s + 3s buffer)
        adb_cmd(adb_exe, "install", "-r", str(APK_PATH), timeout=30)
        adb_cmd(adb_exe, "logcat", "-c")
        adb_cmd(adb_exe, "shell", "rm -f /sdcard/Android/data/com.vphantom.bench/files/result.json")
        adb_cmd(adb_exe, "shell", "am start -n com.vphantom.bench/.MainActivity --ei warmup 3 --ei sec 12 --ei draws 60")
        time.sleep(3.5)  # wait through warmup
        load_host = measure_window(12.5, f"{name}_gl_load")
        time.sleep(1.5)

        res_file = adb_cmd(adb_exe, "shell", "cat /sdcard/Android/data/com.vphantom.bench/files/result.json").stdout.strip()
        if not res_file:
            res_log = adb_cmd(adb_exe, "logcat", "-d", "-s", "VPBench:I").stdout
            for ln in res_log.splitlines():
                if "VPBENCH_JSON=" in ln:
                    res_file = ln.split("VPBENCH_JSON=", 1)[1].strip()
        bench_res = json.loads(res_file) if res_file else {}
        print("3D Load host:", json.dumps(load_host), flush=True)
        print("3D Load guest bench:", json.dumps(bench_res), flush=True)

        adb_cmd(adb_exe, "shell", "am force-stop com.vphantom.bench")
        return {
            "name": name,
            "boot_s": boot_s,
            "idle_host": idle_host,
            "load_host": load_host,
            "bench_res": bench_res,
            "guest_ps_count": ps_cnt,
            "guest_meminfo": meminfo,
            "guest_top": top_out,
            "guest_ps": ps_list,
            "guest_props": props_out,
        }
    finally:
        kill_all()
        if orig_conf is not None and conf_path:
            pathlib.Path(conf_path).write_text(orig_conf, encoding="utf-8")

def main():
    msi_res = run_suite(
        "MSI_App_Player",
        r"C:\Program Files\BlueStacks_msi5\HD-Player.exe",
        r"C:\Program Files\BlueStacks_msi5\HD-Adb.exe",
        r"C:\ProgramData\BlueStacks_msi5\bluestacks.conf",
        enable_adb_Temporarily=False,
    )
    vp_res = run_suite(
        "VPhantom_Baseline",
        r"C:\Users\vik\AppData\Local\Programs\VPhantom\Engine\HD-Player.exe",
        r"C:\Users\vik\AppData\Local\Programs\VPhantom\Engine\HD-Adb.exe",
        r"C:\Users\vik\AppData\Local\Programs\VPhantom\Data\bluestacks.conf",
        enable_adb_Temporarily=True,
    )
    out_path = SCRATCH / "bench_baseline.json"
    out_path.write_text(json.dumps({"msi": msi_res, "vphantom": vp_res}, indent=2), encoding="utf-8")
    print(f"\nSaved full baseline benchmark to {out_path}")

if __name__ == "__main__":
    main()
