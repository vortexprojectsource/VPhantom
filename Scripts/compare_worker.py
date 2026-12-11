import ctypes, json, mmap, pathlib, psutil, statistics, struct, subprocess, sys, time

PROJ = pathlib.Path(__file__).resolve().parent.parent
LOG_DIR = pathlib.Path(r"C:\Users\vik\AppData\Local\Temp")
LOGF = (LOG_DIR / "compare_msi_vs_vp.log").open("w", encoding="utf-8", buffering=1)
class _Tee:
    def write(self, s): LOGF.write(s); LOGF.flush()
    def flush(self): LOGF.flush()
sys.stdout = _Tee(); sys.stderr = _Tee()

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import bench_compare as bc
import profile_threads_and_ab as p

APK = str(PROJ / "Android" / "VPhantomBench" / "VPhantomBench.apk")

VP = {
    "name": "VPhantom",
    "exe": r"C:\Users\vik\AppData\Local\Programs\VPhantom\Engine\VP-Launcher.exe",
    "adb": r"C:\Program Files\BlueStacks_msi5\HD-Adb.exe",
    "conf": r"C:\Users\vik\AppData\Local\Programs\VPhantom\Data\vphantom.conf",
    "prefix": "vph",
    "ovr": {
        "vph.enable_adb_access": "1",
        "vph.instance.Pie64.cpus": "4",
        "vph.instance.Pie64.ram": "4096",
        "vph.instance.Pie64.fb_width": "1600",
        "vph.instance.Pie64.fb_height": "900",
        "vph.instance.Pie64.gl_win_height": "779",
        "vph.instance.Pie64.dpi": "240",
        "vph.instance.Pie64.graphics_engine": "aga",
        "vph.instance.Pie64.graphics_renderer": "gl",
        "vph.instance.Pie64.astc_decoding_mode": "disabled",
        "vph.instance.Pie64.max_fps": "240",
        "vph.instance.Pie64.enable_high_fps": "1",
        "vph.instance.Pie64.enable_vsync": "0",
        "vph.instance.Pie64.enable_fps_display": "0",
    },
}
MSI = {
    "name": "MSI_AppPlayer",
    "exe": r"C:\Program Files\BlueStacks_msi5\HD-Player.exe",
    "adb": r"C:\Program Files\BlueStacks_msi5\HD-Adb.exe",
    "conf": r"C:\ProgramData\BlueStacks_msi5\bluestacks.conf",
    "prefix": "bst",
    "ovr": {
        "bst.enable_adb_access": "1",
        "bst.instance.Pie64.cpus": "4",
        "bst.instance.Pie64.ram": "4096",
        "bst.instance.Pie64.fb_width": "1600",
        "bst.instance.Pie64.fb_height": "900",
        "bst.instance.Pie64.gl_win_height": "779",
        "bst.instance.Pie64.dpi": "240",
        "bst.instance.Pie64.graphics_engine": "aga",
        "bst.instance.Pie64.graphics_renderer": "gl",
        "bst.instance.Pie64.astc_decoding_mode": "disabled",
        "bst.instance.Pie64.max_fps": "240",
        "bst.instance.Pie64.enable_high_fps": "1",
        "bst.instance.Pie64.enable_vsync": "0",
        "bst.instance.Pie64.enable_fps_display": "0",
    },
}

def set_conf(path_str, ovr):
    txt = pathlib.Path(path_str).read_text(encoding="utf-8").lstrip("\ufeff")
    kv, order = {}, []
    for ln in txt.splitlines():
        if "=" in ln:
            k, v = ln.split("=", 1); k, v = k.strip(), v.strip()
            kv[k] = v; order.append(k)
    for k, v in ovr.items():
        if k not in kv: order.append(k)
        kv[k] = f'"{v}"'
    pathlib.Path(path_str).write_text("\n".join(f"{k}={kv[k]}" for k in order) + "\n", encoding="utf-8")

def get_port(conf_path):
    for ln in pathlib.Path(conf_path).read_text(encoding="utf-8").splitlines():
        if "Pie64.status.adb_port=" in ln or "Pie64.adb_port=" in ln:
            v = ln.split("=", 1)[1].strip().strip('"')
            if v.isdigit(): return int(v)
    return 5555

def adb_run(adb_exe, port, *args, timeout=20):
    return subprocess.run([adb_exe, "-s", f"127.0.0.1:{port}", *args], capture_output=True, text=True, timeout=timeout, errors="replace")

def wait_boot(adb_exe, conf_path, limit=75):
    t0 = time.perf_counter()
    while time.perf_counter() - t0 < limit:
        time.sleep(1.5)
        port = get_port(conf_path)
        try:
            subprocess.run([adb_exe, "connect", f"127.0.0.1:{port}"], capture_output=True, timeout=10)
            r = adb_run(adb_exe, port, "shell", "getprop sys.boot_completed", timeout=6)
            if r.stdout.strip() == "1":
                return round(time.perf_counter() - t0, 1), port
        except Exception:
            pass
    return round(time.perf_counter() - t0, 1), get_port(conf_path)

def get_host_sched():
    k32 = ctypes.windll.kernel32
    for proc in psutil.process_iter(["pid", "name"]):
        if proc.info["name"] and proc.info["name"].lower() in ("hd-player.exe", "vp-launcher.exe"):
            h = k32.OpenProcess(0x1000, False, proc.pid)
            pc = k32.GetPriorityClass(h)
            k32.CloseHandle(h)
            aff = hex(sum(1 << c for c in proc.cpu_affinity()))
            return {"pid": proc.pid, "prio": pc, "aff": aff, "threads": proc.num_threads()}
    return {}

def run_gl(adb_exe, port, draws, sec, label):
    adb_run(adb_exe, port, "shell", "am force-stop com.vphantom.bench")
    adb_run(adb_exe, port, "logcat", "-c")
    adb_run(adb_exe, port, "shell", "rm -f /sdcard/Android/data/com.vphantom.bench/files/result.json")
    adb_run(adb_exe, port, "shell", f"am start -n com.vphantom.bench/.MainActivity --ei warmup 3 --ei sec {sec} --ei draws {draws}")
    time.sleep(3.5)
    hm = bc.measure_window(sec + 0.5, label)
    time.sleep(2.0)
    rf = adb_run(adb_exe, port, "shell", "cat /sdcard/Android/data/com.vphantom.bench/files/result.json").stdout.strip()
    if not rf:
        for ln in adb_run(adb_exe, port, "logcat", "-d", "-s", "VPBench:I").stdout.splitlines():
            if "VPBENCH_JSON=" in ln:
                rf = ln.split("VPBENCH_JSON=", 1)[1].strip()
    adb_run(adb_exe, port, "shell", "am force-stop com.vphantom.bench")
    return {"cpu": hm["avg_cpu_pct"], "ws": hm["avg_ws_mb"], "priv": hm["avg_priv_mb"], **(json.loads(rf) if rf else {})}

def sample_live_fps(dur=16.0):
    vals = []
    try:
        mm = mmap.mmap(-1, 16, tagname="Local\\VPhantomLiveFps", access=mmap.ACCESS_READ)
    except Exception:
        return {}
    try:
        t0 = time.perf_counter()
        while time.perf_counter() - t0 < dur:
            mm.seek(0); v = struct.unpack("<i", mm.read(4))[0]
            if v > 0: vals.append(v)
            time.sleep(0.25)
    finally:
        mm.close()
    if not vals: return {"samples": 0}
    sr = sorted(vals)
    return {"samples": len(vals), "avg": round(statistics.mean(vals), 1), "min": sr[0], "p10": sr[int(0.1*len(sr))], "med": round(statistics.median(sr), 1), "max": sr[-1], "stdev": round(statistics.pstdev(vals), 1)}

def bench_target(cfg):
    print(f"\n=== BENCHMARKING {cfg['name']} (1600x900) ===", flush=True)
    orig_conf = pathlib.Path(cfg["conf"]).read_text(encoding="utf-8")
    p.kill_all()
    bc.kill_all()
    time.sleep(1.5)
    set_conf(cfg["conf"], cfg["ovr"])
    res = {"name": cfg["name"]}
    try:
        subprocess.Popen([cfg["exe"], "--instance", "Pie64"], cwd=str(pathlib.Path(cfg["exe"]).parent))
        boot_s, port = wait_boot(cfg["adb"], cfg["conf"], 75)
        res["boot_s"] = boot_s
        res["sched"] = get_host_sched()
        print(f"Boot={boot_s}s port={port} sched={res['sched']}", flush=True)

        # Wait up to 45s for Play Store/init background load to settle below 6% host CPU
        idle_m = None
        for i in range(9):
            time.sleep(2.0)
            m = bc.measure_window(4.0, f"{cfg['name']}_IdleProbe_{i}")
            idle_m = m
            if m["avg_cpu_pct"] < 6.0 and i >= 2:
                break
        idle_m = bc.measure_window(8.0, f"{cfg['name']}_Idle")
        res["ps"] = adb_run(cfg["adb"], port, "shell", "ps -A | wc -l").stdout.strip()
        res["idle"] = {"cpu": idle_m["avg_cpu_pct"], "ws": idle_m["avg_ws_mb"], "priv": idle_m["avg_priv_mb"]}
        print(f"Idle={res['idle']} ps={res['ps']}", flush=True)

        # Conf meta
        ctxt = pathlib.Path(cfg["conf"]).read_text(encoding="utf-8")
        for key in ["cpus", "ram", "fb_width", "fb_height", "graphics_renderer", "astc_decoding_mode", "max_fps", "enable_vsync"]:
            for ln in ctxt.splitlines():
                if f"Pie64.{key}=" in ln:
                    res[key] = ln.split("=", 1)[1].strip().strip('"')

        # OpenGL Benchmarks
        adb_run(cfg["adb"], port, "install", "-r", "-g", APK, timeout=30)
        res["gl60"] = run_gl(cfg["adb"], port, 60, 12, f"{cfg['name']}_GL60")
        print("GL60:", json.dumps(res["gl60"]), flush=True)
        res["gl280"] = run_gl(cfg["adb"], port, 280, 10, f"{cfg['name']}_GL280")
        print("GL280:", json.dumps(res["gl280"]), flush=True)
        adb_run(cfg["adb"], port, "uninstall", "com.vphantom.bench")

        # Free Fire Check & Steady Lobby Benchmark (if installed)
        if "com.dts.freefireth" in adb_run(cfg["adb"], port, "shell", "pm list packages com.dts.freefireth").stdout:
            adb_run(cfg["adb"], port, "shell", "monkey -p com.dts.freefireth -c android.intent.category.LAUNCHER 1")
            time.sleep(48.0)
            fps = sample_live_fps(16.0) if cfg["name"] == "VPhantom" else {}
            hm = bc.measure_window(10.0, f"{cfg['name']}_FreeFire")
            top = adb_run(cfg["adb"], port, "shell", "top -b -n 1 -m 6").stdout.strip()
            adb_run(cfg["adb"], port, "shell", "am force-stop com.dts.freefireth")
            res["ff"] = {"cpu": hm["avg_cpu_pct"], "max_cpu": hm["max_cpu_pct"], "ws": hm["avg_ws_mb"], "priv": hm["avg_priv_mb"], **fps}
            print("FF:", json.dumps(res["ff"]), flush=True)
            print("FF_Top:\n" + top, flush=True)
    finally:
        p.kill_all()
        bc.kill_all()
        time.sleep(1.5)
        pathlib.Path(cfg["conf"]).write_text(orig_conf, encoding="utf-8")
    return res

def main():
    print("IsAdmin=", ctypes.windll.shell32.IsUserAnAdmin(), flush=True)
    vp_res = bench_target(VP)
    msi_res = bench_target(MSI)
    out = {"vp": vp_res, "msi": msi_res}
    (LOG_DIR / "compare_msi_vs_vp.json").write_text(json.dumps(out, indent=2), encoding="utf-8")
    print("\n=== FINAL COMPARE SUMMARY JSON ===", flush=True)
    print(json.dumps(out, indent=2), flush=True)
    print("COMPARE_MSI_VS_VP_OK", flush=True)

if __name__ == "__main__":
    main()
