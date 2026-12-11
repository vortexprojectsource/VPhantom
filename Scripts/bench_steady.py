import json, pathlib, subprocess, sys, time

SCRATCH = pathlib.Path(r"C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148\scratch")
ART_DIR = pathlib.Path(r"C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148")
_log_f = (SCRATCH / "bench_steady.log").open("w", encoding="utf-8", buffering=1)
class _Tee:
    def write(self, s):
        _log_f.write(s); _log_f.flush()
    def flush(self):
        _log_f.flush()
sys.stdout = _Tee()
sys.stderr = _Tee()

sys.path.insert(0, str(SCRATCH))
import bench_compare as bc
import profile_threads_and_ab as p

msi_exe = r"C:\Program Files\BlueStacks_msi5\HD-Player.exe"
msi_adb = r"C:\Program Files\BlueStacks_msi5\HD-Adb.exe"
msi_conf = r"C:\ProgramData\BlueStacks_msi5\bluestacks.conf"

vp_exe = r"C:\Users\vik\AppData\Local\Programs\VPhantom\Engine\HD-Player.exe"
vp_adb = r"C:\Users\vik\AppData\Local\Programs\VPhantom\Engine\HD-Adb.exe"
vp_conf = r"C:\Users\vik\AppData\Local\Programs\VPhantom\Data\bluestacks.conf"
APK_PATH = SCRATCH / "vpbench" / "VPhantomBench.apk"

def apply_ovr(conf_path, ovr):
    txt = pathlib.Path(conf_path).read_text(encoding="utf-8").lstrip("\ufeff")
    kv, order = {}, []
    for ln in txt.splitlines():
        if "=" in ln:
            k, v = ln.split("=", 1); k, v = k.strip(), v.strip()
            kv[k] = v; order.append(k)
    for k, v in ovr.items():
        if k not in kv: order.append(k)
        kv[k] = f'"{v}"'
    pathlib.Path(conf_path).write_text("\n".join(f"{k}={kv[k]}" for k in order) + "\n", encoding="utf-8")

def bench_one(label, exe, adb_exe, conf_path, ovr, settle_first=0.0):
    print(f"\n==================== STEADY BENCH: {label} ====================", flush=True)
    p.kill_all()
    orig = pathlib.Path(conf_path).read_text(encoding="utf-8")
    if ovr:
        apply_ovr(conf_path, ovr)
    try:
        if settle_first > 0:
            subprocess.Popen([exe, "--instance", "Pie64"], cwd=str(pathlib.Path(exe).parent))
            t0 = time.perf_counter()
            while time.perf_counter() - t0 < 80:
                time.sleep(1.5)
                subprocess.run([adb_exe, "connect", "127.0.0.1:5555"], capture_output=True)
                if p.adb_cmd(adb_exe, "shell", "getprop", "sys.boot_completed").stdout.strip() == "1":
                    break
            time.sleep(settle_first)
            if "com.vphantom.bench" not in p.adb_cmd(adb_exe, "shell", "pm list packages com.vphantom.bench").stdout:
                p.adb_cmd(adb_exe, "install", "-r", str(APK_PATH), timeout=30)
            p.kill_all()

        t_b = time.perf_counter()
        subprocess.Popen([exe, "--instance", "Pie64"], cwd=str(pathlib.Path(exe).parent))
        while time.perf_counter() - t_b < 80:
            time.sleep(1.0)
            subprocess.run([adb_exe, "connect", "127.0.0.1:5555"], capture_output=True)
            if p.adb_cmd(adb_exe, "shell", "getprop", "sys.boot_completed").stdout.strip() == "1":
                break
        boot_s = round(time.perf_counter() - t_b, 1)

        if "com.vphantom.bench" not in p.adb_cmd(adb_exe, "shell", "pm list packages com.vphantom.bench").stdout:
            p.adb_cmd(adb_exe, "install", "-r", str(APK_PATH), timeout=30)

        time.sleep(12.0)
        idle_host = bc.measure_window(8.0, f"{label}_idle")
        ps_cnt = p.adb_cmd(adb_exe, "shell", "ps -A | wc -l").stdout.strip()
        props = p.adb_cmd(adb_exe, "shell", "getprop | grep -E 'vphantom|disable_backpressure|latch_unsignaled|swapinterval|pm\\.dexopt\\.(boot|first-boot)|dalvik\\.vm\\.heapsize'").stdout.strip()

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
        print(f"Boot: {boot_s}s  GuestProcs: {ps_cnt}", flush=True)
        print("Idle :", json.dumps({"cpu": idle_host["avg_cpu_pct"], "ws": idle_host["avg_ws_mb"], "priv": idle_host["avg_priv_mb"], "procs": idle_host["per_proc_cpu_pct"]}), flush=True)
        print("GL60 :", json.dumps({"host_cpu": gl60["host"]["avg_cpu_pct"], "ws": gl60["host"]["avg_ws_mb"], "priv": gl60["host"]["avg_priv_mb"], **gl60["bench"]}), flush=True)
        print("GL280:", json.dumps({"host_cpu": gl280["host"]["avg_cpu_pct"], "ws": gl280["host"]["avg_ws_mb"], "priv": gl280["host"]["avg_priv_mb"], **gl280["bench"]}), flush=True)
        print("Props:\n" + props, flush=True)
        return {"label": label, "boot_s": boot_s, "ps_count": ps_cnt, "props": props, "idle": idle_host, "gl60": gl60, "gl280": gl280}
    finally:
        p.kill_all()
        pathlib.Path(conf_path).write_text(orig, encoding="utf-8")

def capture_vp_desktop():
    # Launch once with default config (show FPS badge for verification), capture window, then clean uninstall bench APK and restore clean config
    p.kill_all()
    orig = pathlib.Path(vp_conf).read_text(encoding="utf-8")
    apply_ovr(vp_conf, {"bst.enable_adb_access": "1", "bst.show_fps": "1", "bst.instance.Pie64.show_fps": "1"})
    try:
        subprocess.Popen([vp_exe, "--instance", "Pie64"], cwd=str(pathlib.Path(vp_exe).parent))
        t0 = time.perf_counter()
        while time.perf_counter() - t0 < 60:
            time.sleep(1.5)
            subprocess.run([vp_adb, "connect", "127.0.0.1:5555"], capture_output=True)
            if p.adb_cmd(vp_adb, "shell", "getprop", "sys.boot_completed").stdout.strip() == "1":
                break
        time.sleep(6.0)
        # Uninstall test APK cleanly
        p.adb_cmd(vp_adb, "uninstall", "com.vphantom.bench")
        time.sleep(2.0)
        shot_host = ART_DIR / "vp_verified_desktop.png"
        ps_cap = f"""
Add-Type -AssemblyName System.Windows.Forms,System.Drawing
$pr = Get-Process -Name 'HD-Player' -ErrorAction SilentlyContinue | Where-Object {{ $_.MainWindowHandle -ne 0 }} | Select-Object -First 1
if ($pr) {{
    Add-Type 'using System; using System.Runtime.InteropServices; public struct R {{ public int l,t,r,b; }} public class W {{ [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr h, out R x); }}'
    $rc = New-Object R
    [W]::GetWindowRect($pr.MainWindowHandle, [ref]$rc) | Out-Null
    $w = $rc.r - $rc.l; $h = $rc.b - $rc.t
    if ($w -gt 100 -and $h -gt 100) {{
        $bmp = New-Object System.Drawing.Bitmap($w, $h)
        $g = [System.Drawing.Graphics]::FromImage($bmp)
        $g.CopyFromScreen($rc.l, $rc.t, 0, 0, $bmp.Size)
        $bmp.Save('{shot_host}', [System.Drawing.Imaging.ImageFormat]::Png)
        $g.Dispose(); $bmp.Dispose()
    }}
}}
"""
        subprocess.run(["powershell", "-NoProfile", "-Command", ps_cap], check=False)
        print("Desktop screenshot saved:", shot_host.exists(), flush=True)
    finally:
        p.kill_all()
        pathlib.Path(vp_conf).write_text(orig, encoding="utf-8")
        # Also remove benchmark package from MSI
    # Briefly clean bench APK from MSI too if present
    orig_m = pathlib.Path(msi_conf).read_text(encoding="utf-8")
    apply_ovr(msi_conf, {"bst.enable_adb_access": "1"})
    try:
        subprocess.Popen([msi_exe, "--instance", "Pie64"], cwd=str(pathlib.Path(msi_exe).parent))
        t0 = time.perf_counter()
        while time.perf_counter() - t0 < 45:
            time.sleep(1.5)
            subprocess.run([msi_adb, "connect", "127.0.0.1:5555"], capture_output=True)
            if p.adb_cmd(msi_adb, "shell", "getprop", "sys.boot_completed").stdout.strip() == "1":
                break
        p.adb_cmd(msi_adb, "uninstall", "com.vphantom.bench")
    finally:
        p.kill_all()
        pathlib.Path(msi_conf).write_text(orig_m, encoding="utf-8")

def main():
    msi_r = bench_one("MSI_App_Player_1600x900", msi_exe, msi_adb, msi_conf, {
        "bst.instance.Pie64.fb_width": "1600",
        "bst.instance.Pie64.fb_height": "900",
    })
    vp_def = bench_one("VPhantom_Opt_Default3GB_1600x900", vp_exe, vp_adb, vp_conf, {
        "bst.enable_adb_access": "1",
    }, settle_first=15.0)
    vp_8g = bench_one("VPhantom_Opt_Matched8GB_1600x900", vp_exe, vp_adb, vp_conf, {
        "bst.enable_adb_access": "1",
        "bst.instance.Pie64.cpus": "4",
        "bst.instance.Pie64.ram": "8192",
        "bst.instance.Pie64.graphics_renderer": "gl",
    })
    (SCRATCH / "bench_steady.json").write_text(json.dumps({"msi": msi_r, "vp_default": vp_def, "vp_matched": vp_8g}, indent=2), encoding="utf-8")
    capture_vp_desktop()
    print("\nBENCH_STEADY_DONE", flush=True)

if __name__ == "__main__":
    main()