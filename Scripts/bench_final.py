import json, pathlib, subprocess, sys, time

SCRATCH = pathlib.Path(r"C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148\scratch")
_log_f = (SCRATCH / "bench_final.log").open("w", encoding="utf-8", buffering=1)
class _Tee:
    def write(self, s):
        _log_f.write(s)
        _log_f.flush()
    def flush(self):
        _log_f.flush()
sys.stdout = _Tee()
sys.stderr = _Tee()

sys.path.insert(0, str(SCRATCH))
import bench_compare as bc
import profile_threads_and_ab as p

SETUP_EXE = r"c:\Users\vik\Documents\VPhantom Emulator\VPhantom-Setup.exe"
APK_PATH = SCRATCH / "vpbench" / "VPhantomBench.apk"

msi_exe = r"C:\Program Files\BlueStacks_msi5\HD-Player.exe"
msi_adb = r"C:\Program Files\BlueStacks_msi5\HD-Adb.exe"
msi_conf = r"C:\ProgramData\BlueStacks_msi5\bluestacks.conf"

vp_exe = r"C:\Users\vik\AppData\Local\Programs\VPhantom\Engine\HD-Player.exe"
vp_adb = r"C:\Users\vik\AppData\Local\Programs\VPhantom\Engine\HD-Adb.exe"
vp_conf = r"C:\Users\vik\AppData\Local\Programs\VPhantom\Data\bluestacks.conf"

def apply_ovr(conf_path, ovr):
    txt = pathlib.Path(conf_path).read_text(encoding="utf-8").lstrip("\ufeff")
    lines = txt.splitlines()
    kv, order = {}, []
    for ln in lines:
        if "=" in ln:
            k, v = ln.split("=", 1); k, v = k.strip(), v.strip()
            kv[k] = v; order.append(k)
    for k, v in ovr.items():
        if k not in kv: order.append(k)
        kv[k] = f'"{v}"'
    pathlib.Path(conf_path).write_text("\n".join(f"{k}={kv[k]}" for k in order) + "\n", encoding="utf-8")

def bench_one(label, exe, adb_exe, conf_path, ovr, warmup_boot=True):
    print(f"\n==================== FINAL BENCH: {label} ====================", flush=True)
    p.kill_all()
    orig = pathlib.Path(conf_path).read_text(encoding="utf-8")
    if ovr:
        apply_ovr(conf_path, ovr)
    try:
        # Optional quick boot+settle if fresh install so warm boot is measured cleanly too
        t0 = time.perf_counter()
        subprocess.Popen([exe, "--instance", "Pie64"], cwd=str(pathlib.Path(exe).parent))
        while time.perf_counter() - t0 < 160:
            time.sleep(1.5)
            subprocess.run([adb_exe, "connect", "127.0.0.1:5555"], capture_output=True)
            if p.adb_cmd(adb_exe, "shell", "getprop", "sys.boot_completed").stdout.strip() == "1":
                break
        first_boot = round(time.perf_counter() - t0, 1)

        if warmup_boot:
            time.sleep(5.0)
            # Install APK during warm-up boot so 2nd boot is a clean warm boot without APK install bias
            if "com.vphantom.bench" not in p.adb_cmd(adb_exe, "shell", "pm list packages com.vphantom.bench").stdout:
                p.adb_cmd(adb_exe, "install", "-r", str(APK_PATH), timeout=30)
            p.kill_all()
            t1 = time.perf_counter()
            subprocess.Popen([exe, "--instance", "Pie64"], cwd=str(pathlib.Path(exe).parent))
            while time.perf_counter() - t1 < 95:
                time.sleep(1.0)
                subprocess.run([adb_exe, "connect", "127.0.0.1:5555"], capture_output=True)
                if p.adb_cmd(adb_exe, "shell", "getprop", "sys.boot_completed").stdout.strip() == "1":
                    break
            warm_boot = round(time.perf_counter() - t1, 1)
        else:
            warm_boot = first_boot

        if "com.vphantom.bench" not in p.adb_cmd(adb_exe, "shell", "pm list packages com.vphantom.bench").stdout:
            p.adb_cmd(adb_exe, "install", "-r", str(APK_PATH), timeout=30)

        time.sleep(7.0)
        idle_host = bc.measure_window(8.0, f"{label}_idle")
        meminfo = p.adb_cmd(adb_exe, "shell", "head -n 6 /proc/meminfo").stdout.strip()
        ps_cnt = p.adb_cmd(adb_exe, "shell", "ps -A | wc -l").stdout.strip()
        opt_props = p.adb_cmd(adb_exe, "shell", "getprop | grep -E 'vphantom|disable_backpressure|latch_unsignaled|swapinterval|pm\\.dexopt\\.|dalvik\\.vm\\.heapsize'").stdout.strip()

        def run_gl(draws, sec=12):
            p.adb_cmd(adb_exe, "shell", "am force-stop com.vphantom.bench")
            p.adb_cmd(adb_exe, "logcat", "-c")
            p.adb_cmd(adb_exe, "shell", "rm -f /sdcard/Android/data/com.vphantom.bench/files/result.json")
            p.adb_cmd(adb_exe, "shell", f"am start -n com.vphantom.bench/.MainActivity --ei warmup 3 --ei sec {sec} --ei draws {draws}")
            time.sleep(3.5)
            h_m = bc.measure_window(sec + 0.5, f"{label}_d{draws}")
            time.sleep(1.5)
            rf = p.adb_cmd(adb_exe, "shell", "cat /sdcard/Android/data/com.vphantom.bench/files/result.json").stdout.strip()
            if not rf:
                for ln in p.adb_cmd(adb_exe, "logcat", "-d", "-s", "VPBench:I").stdout.splitlines():
                    if "VPBENCH_JSON=" in ln:
                        rf = ln.split("VPBENCH_JSON=", 1)[1].strip()
            p.adb_cmd(adb_exe, "shell", "am force-stop com.vphantom.bench")
            return {"host": h_m, "bench": json.loads(rf) if rf else {}}

        gl60 = run_gl(60, 12)
        gl280 = run_gl(280, 10)
        print(f"Boot: cold/1st={first_boot}s warm={warm_boot}s ps={ps_cnt}", flush=True)
        print("Idle :", json.dumps({"cpu": idle_host["avg_cpu_pct"], "ws": idle_host["avg_ws_mb"], "priv": idle_host["avg_priv_mb"]}), flush=True)
        print("GL60 :", json.dumps({"host_cpu": gl60["host"]["avg_cpu_pct"], "ws": gl60["host"]["avg_ws_mb"], "priv": gl60["host"]["avg_priv_mb"], **gl60["bench"]}), flush=True)
        print("GL280:", json.dumps({"host_cpu": gl280["host"]["avg_cpu_pct"], "ws": gl280["host"]["avg_ws_mb"], "priv": gl280["host"]["avg_priv_mb"], **gl280["bench"]}), flush=True)
        print("Props:\n" + opt_props, flush=True)
        return {"label": label, "first_boot_s": first_boot, "warm_boot_s": warm_boot, "ps_count": ps_cnt, "meminfo": meminfo, "props": opt_props, "idle": idle_host, "gl60": gl60, "gl280": gl280}
    finally:
        p.kill_all()
        pathlib.Path(conf_path).write_text(orig, encoding="utf-8")

def main():
    import shutil
    p.kill_all()
    vp_root = pathlib.Path(r"C:\Users\vik\AppData\Local\Programs\VPhantom")
    for sub in ("Data", "Engine"):
        dp = vp_root / sub
        if dp.exists():
            shutil.rmtree(dp, ignore_errors=True)
    print("=== Fresh silent worker install from VPhantom-Setup.exe ===", flush=True)
    r_inst = subprocess.run([SETUP_EXE, "--worker-install", "--target", str(vp_root), "--image", "Pie64", "--shortcut", "1"], capture_output=True, text=True)
    print(f"Install exit={r_inst.returncode}", flush=True)
    assert r_inst.returncode == 0, f"Install failed: {r_inst.stdout} {r_inst.stderr}"

    conf_txt = pathlib.Path(vp_conf).read_text(encoding="utf-8")
    for must in ['bst.qt_renderer="Software"', 'astc_decoding_mode="disabled"', 'max_fps="240"', 'bst.feature.programmatic_ads="0"', 'bst.launch_store_on_boot="0"']:
        assert must in conf_txt, f"Missing expected default {must} in bluestacks.conf"
    print("Verified fresh bluestacks.conf defaults CLEAN!", flush=True)
    for ln in conf_txt.splitlines():
        if any(k in ln for k in ("cpus=", "ram=", "max_fps=", "fb_", "graphics_", "astc_", "qt_renderer", "mem_pcr")):
            print("  CONF:", ln, flush=True)

    msi_r = bench_one("MSI_App_Player_1600x900", msi_exe, msi_adb, msi_conf, {
        "bst.instance.Pie64.fb_width": "1600",
        "bst.instance.Pie64.fb_height": "900",
    }, warmup_boot=True)

    vp_opt_def = bench_one("VPhantom_Optimized_Default_1600x900", vp_exe, vp_adb, vp_conf, {
        "bst.enable_adb_access": "1",
    }, warmup_boot=True)

    # Also test matched 4CPU/8GB/gl config vs MSI's 4CPU/8GB/gl for apples-to-apples engine parity
    vp_opt_8g = bench_one("VPhantom_Optimized_MatchedMSI_1600x900", vp_exe, vp_adb, vp_conf, {
        "bst.enable_adb_access": "1",
        "bst.instance.Pie64.cpus": "4",
        "bst.instance.Pie64.ram": "8192",
        "bst.instance.Pie64.graphics_renderer": "gl",
    }, warmup_boot=False)

    (SCRATCH / "bench_final.json").write_text(json.dumps({"msi": msi_r, "vp_default": vp_opt_def, "vp_matched": vp_opt_8g}, indent=2), encoding="utf-8")
    print("\nSAVED bench_final.json", flush=True)

if __name__ == "__main__":
    main()
