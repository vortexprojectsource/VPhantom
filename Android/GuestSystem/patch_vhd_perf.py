import gzip
import pathlib
import struct
import subprocess
import sys
import uuid

VHD = pathlib.Path(r"C:\Users\vik\Documents\VPhantom Emulator\Extracted BlueStacks\Images\Pie64\Root.vhd")
EXPECTED_UUID = "8e0166f0-8566-4448-a32b-b7142ff58539"
E2FS = pathlib.Path(r"C:\Users\vik\AppData\Local\Temp\opencode\vp_tools\e2fs")
DEBUGFS = str(E2FS / "debugfs.exe")
E2FSCK = str(E2FS / "e2fsck.exe")
SEVENZ = r"C:\Users\vik\Documents\VPhantom Emulator\Extracted BlueStacks\BSX\7z.exe"
SCRATCH = pathlib.Path(r"C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148\scratch")

def to_cyg(p: pathlib.Path) -> str:
    s = str(p.resolve()).replace("\\", "/")
    assert len(s) >= 2 and s[1] == ":"
    return f"/cygdrive/{s[0].lower()}{s[2:]}"

def read_vhd_uuid(vhd_path: pathlib.Path) -> str:
    with vhd_path.open("rb") as f:
        f.seek(-512, 2)
        ftr = f.read(512)
    assert ftr[:8] == b"conectix"
    return str(uuid.UUID(bytes_le=ftr[68:84]))

def update_vhd_checksum(ftr: bytearray) -> bytes:
    ftr[64:68] = b"\x00\x00\x00\x00"
    s = sum(ftr)
    struct.pack_into(">I", ftr, 64, (~s) & 0xFFFFFFFF)
    return bytes(ftr)

def vhd_to_sparse_ext4(vhd_path: pathlib.Path, out_raw: pathlib.Path):
    with open(vhd_path, "rb") as vf:
        vf.seek(0, 2); sz = vf.tell()
        vf.seek(sz - 512); ftr = vf.read(512)
        assert ftr[:8] == b"conectix" and struct.unpack_from(">I", ftr, 60)[0] == 3
        vf.seek(struct.unpack_from(">Q", ftr, 16)[0])
        dh = vf.read(1024); assert dh[:8] == b"cxsparse"
        bat_off = struct.unpack_from(">Q", dh, 16)[0]
        max_bat, bs = struct.unpack_from(">II", dh, 28)
        vf.seek(bat_off)
        bat = struct.unpack(f">{max_bat}I", vf.read(max_bat * 4))
        bmp_sz = (((bs // 512 + 7) // 8 + 511) // 512) * 512

        vf.seek(bat[0] * 512 + bmp_sz)
        mbr = vf.read(512)
        pt, lba, secs = struct.unpack("<B3xII", mbr[450:462])
        assert pt == 0x83, f"Unexpected MBR partition type: {hex(pt)}"
        part_off, part_sz = lba * 512, secs * 512

        if out_raw.exists():
            out_raw.unlink()
        with open(out_raw, "wb") as rf:
            rf.truncate(part_sz)
        subprocess.run(["fsutil", "sparse", "setflag", str(out_raw)], check=True, capture_output=True)
        with open(out_raw, "r+b") as rf:
            end_v = part_off + part_sz
            for b in range(part_off // bs, (end_v + bs - 1) // bs):
                if b >= max_bat or bat[b] == 0xFFFFFFFF:
                    continue
                vs = max(b * bs, part_off)
                ve = min((b + 1) * bs, end_v)
                vf.seek(bat[b] * 512 + bmp_sz + (vs - b * bs))
                chunk = vf.read(ve - vs)
                if any(chunk):
                    rf.seek(vs - part_off)
                    rf.write(chunk)
        return part_off, part_sz

def sync_raw_to_vhd(raw_path: pathlib.Path, vhd_path: pathlib.Path):
    with open(vhd_path, "r+b") as vf, open(raw_path, "rb") as rf:
        vf.seek(0, 2); sz = vf.tell()
        vf.seek(sz - 512); ftr = bytearray(vf.read(512))
        assert ftr[:8] == b"conectix" and struct.unpack_from(">I", ftr, 60)[0] == 3
        vf.seek(struct.unpack_from(">Q", ftr, 16)[0])
        dh = vf.read(1024); assert dh[:8] == b"cxsparse"
        bat_off = struct.unpack_from(">Q", dh, 16)[0]
        max_bat, bs = struct.unpack_from(">II", dh, 28)
        vf.seek(bat_off)
        bat = list(struct.unpack(f">{max_bat}I", vf.read(max_bat * 4)))
        bmp_sz = (((bs // 512 + 7) // 8 + 511) // 512) * 512
        vf.seek(bat[0] * 512 + bmp_sz)
        blk0 = vf.read(bs)
        pt, lba, secs = struct.unpack("<B3xII", blk0[450:462])
        part_off, part_sz = lba * 512, secs * 512
        eof_pos = sz - 512
        assert eof_pos % 512 == 0
        updated = alloc = 0
        for b in range(part_off // bs, (part_off + part_sz + bs - 1) // bs):
            vs = b * bs; ve = vs + bs
            ovs = max(vs, part_off); ove = min(ve, part_off + part_sz)
            rf.seek(ovs - part_off)
            chunk = rf.read(ove - ovs)
            if ovs == vs and len(chunk) == bs:
                new_blk = chunk
            else:
                cur = bytearray(bs)
                if bat[b] != 0xFFFFFFFF:
                    vf.seek(bat[b] * 512 + bmp_sz)
                    cur = bytearray(vf.read(bs))
                cur[ovs - vs : ove - vs] = chunk
                new_blk = bytes(cur)
            if bat[b] == 0xFFFFFFFF:
                if not any(new_blk):
                    continue
                vf.seek(eof_pos)
                vf.write(b"\xff" * bmp_sz)
                vf.write(new_blk)
                bat[b] = eof_pos // 512
                eof_pos += bmp_sz + bs
                alloc += 1; updated += 1
            else:
                vf.seek(bat[b] * 512 + bmp_sz)
                if vf.read(bs) != new_blk:
                    vf.seek(bat[b] * 512)
                    vf.write(b"\xff" * bmp_sz)
                    vf.seek(bat[b] * 512 + bmp_sz)
                    vf.write(new_blk)
                    updated += 1
        if alloc > 0:
            vf.seek(bat_off)
            vf.write(struct.pack(f">{max_bat}I", *bat))
            vf.seek(eof_pos)
            vf.write(update_vhd_checksum(ftr))
            vf.truncate(eof_pos + 512)
        return updated, alloc

NEW_BUILD_PROP_TAIL = """
# VPhantom Performance & Graphics Tuning
dalvik.vm.heapstartsize=12m
dalvik.vm.heapgrowthlimit=256m
dalvik.vm.heapsize=384m
dalvik.vm.heaptargetutilization=0.75
dalvik.vm.lockprof.threshold=0
dalvik.vm.checkjni=false
ro.kernel.android.checkjni=0
ro.kernel.checkjni=0
ro.art.hiddenapi.warning=0
ro.bionic.ld.warning=0
pm.dexopt.boot=extract
pm.dexopt.first-boot=extract
ro.config.max_starting_bg=3
ro.sys.fw.bg_apps_limit=4
ro.logd.size=64K
persist.logd.size=64K
logd.logpersistd.enable=false
ro.statsd.enable=false
persist.traced.enable=0
persist.debug.dalvik.vm.jdwp.enabled=0
ro.config.hw_fast_dormancy=1
ro.config.hw_quickpoweron=true
profiler.force_disable_err_rpt=1
profiler.force_disable_ulog=1
tombstoned.max_tombstone_count=0
log.tag.stats_log=OFF
persist.sys.vphantom.optimized=3
"""

NEW_VPHANTOM_INIT = """#!/system/bin/sh
WP_SRC="/system/etc/vphantom_wallpaper.jpg"
WP_DIR="/data/system/users/0"
MARK="/data/system/.vp_boot_v4"

enforce_wallpaper_files() {
    if [ ! -s "$WP_SRC" ]; then
        return 0
    fi
    if [ -s "$WP_DIR/wallpaper" ] && grep -q 'width="1600"' "$WP_DIR/wallpaper_info.xml" 2>/dev/null; then
        return 0
    fi
    mkdir -p "$WP_DIR"
    chown 1000.1000 /data/system /data/system/users "$WP_DIR" 2>/dev/null
    chmod 0775 /data/system /data/system/users "$WP_DIR" 2>/dev/null
    for f in wallpaper wallpaper_orig wallpaper_lock wallpaper_lock_orig; do
        cp "$WP_SRC" "$WP_DIR/$f"
        chown 1000.1000 "$WP_DIR/$f" 2>/dev/null
        chmod 0600 "$WP_DIR/$f" 2>/dev/null
    done
    cat > "$WP_DIR/wallpaper_info.xml" <<'EOF'
<?xml version='1.0' encoding='utf-8' standalone='yes' ?>
<wp id="9001" width="1600" height="900" name="vphantom" />
EOF
    chown 1000.1000 "$WP_DIR/wallpaper_info.xml" 2>/dev/null
    chmod 0600 "$WP_DIR/wallpaper_info.xml" 2>/dev/null
    restorecon -R "$WP_DIR" 2>/dev/null
}

case "$1" in
    pre)
        enforce_wallpaper_files
        ;;
    boot)
        enforce_wallpaper_files
        # Kernel & VM low-jitter tuning (<5ms)
        for g in /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor; do
            [ -w "$g" ] && echo performance > "$g" 2>/dev/null
        done
        [ -w /proc/sys/kernel/sched_schedstats ] && echo 0 > /proc/sys/kernel/sched_schedstats 2>/dev/null
        [ -w /sys/kernel/debug/tracing/tracing_on ] && echo 0 > /sys/kernel/debug/tracing/tracing_on 2>/dev/null
        [ -w /sys/kernel/tracing/tracing_on ] && echo 0 > /sys/kernel/tracing/tracing_on 2>/dev/null
        [ -w /proc/sys/vm/swappiness ] && echo 10 > /proc/sys/vm/swappiness 2>/dev/null
        [ -w /proc/sys/vm/vfs_cache_pressure ] && echo 50 > /proc/sys/vm/vfs_cache_pressure 2>/dev/null
        [ -w /proc/sys/vm/dirty_background_ratio ] && echo 10 > /proc/sys/vm/dirty_background_ratio 2>/dev/null
        [ -w /proc/sys/vm/dirty_ratio ] && echo 20 > /proc/sys/vm/dirty_ratio 2>/dev/null
        [ -w /proc/sys/vm/dirty_expire_centisecs ] && echo 600 > /proc/sys/vm/dirty_expire_centisecs 2>/dev/null
        [ -w /proc/sys/vm/dirty_writeback_centisecs ] && echo 500 > /proc/sys/vm/dirty_writeback_centisecs 2>/dev/null
        [ -w /proc/sys/kernel/sched_migration_cost_ns ] && echo 5000000 > /proc/sys/kernel/sched_migration_cost_ns 2>/dev/null
        # Ensure unused background daemons stay stopped
        for svc in pagefusion perfprofd incidentd dumpstate report_daemon traced traced_probes cameraserver vendor.camera-provider-2-4 vendor.cas-hal-1-0 vendor.dumpstate-1-0 vendor.light-hal-2-0 vendor.gnss_service vendor.drm-widevine-hal-1-1 vendor.drm-clearkey-hal-1-1 vendor.drm-hal-1-0 drm mediadrm mdnsd storaged thermalservice wificond; do
            stop "$svc" 2>/dev/null
        done
        # One-time provisioning & bloatware service strip asynchronously so boot never stalls
        if [ ! -f "$MARK" ]; then
            (
                settings put global device_provisioned 1
                settings put secure user_setup_complete 1
                cmd package set-home-activity com.vphantom.launcher/.NovaLauncher 2>/dev/null
                pm set-home-activity com.vphantom.launcher/.NovaLauncher 2>/dev/null
                settings put global window_animation_scale 0.25
                settings put global transition_animation_scale 0.25
                settings put global animator_duration_scale 0.35
                settings put global low_power 0
                settings put global low_power_sticky 0
                settings put secure install_non_market_apps 1
                settings put global package_verifier_enable 0
                settings put global verifier_verify_adb_installs 0
                settings put global wifi_scan_always_enabled 0
                settings put global ble_scan_always_enabled 0
                appops set com.vphantom.launcher SYSTEM_ALERT_WINDOW allow 2>/dev/null
                # Disable redundant non-gaming system packages safely (Play Store & Login untouched)
                for pkg in com.google.android.partnersetup com.google.android.onetimeinitializer com.google.android.backuptransport com.android.captiveportallogin com.android.pacprocessor com.android.carrierconfig com.android.bookmarkprovider com.android.bips com.android.printspooler com.android.printservice.recommendation com.android.traceur com.android.wallpaperpicker com.android.wallpaper.livepicker; do
                    pm disable "$pkg" 2>/dev/null
                done
                # Trim unused GMS telemetry/nearby/wearable/emergency/beacon services
                for cmp in \\
                    com.google.android.gms/.nearby.sharing.ReceiveSurfaceService \\
                    com.google.android.gms/.nearby.sharing.SendSurfaceService \\
                    com.google.android.gms/.nearby.discovery.service.DiscoveryService \\
                    com.google.android.gms/.findmydevice.spot.bleadvertising.OfflineBeaconService \\
                    com.google.android.gms/.icing.service.AppIndexingService \\
                    com.google.android.gms/.icing.service.IndexService \\
                    com.google.android.gms/.icing.service.IndexWorkerService \\
                    com.google.android.gms/.measurement.service.MeasurementBrokerService \\
                    com.google.android.gms/.clearcut.debug.ClearcutDebugDumpService \\
                    com.google.android.gms/.clearcut.uploader.QosUploaderService \\
                    com.google.android.gms/.tron.CollectionService \\
                    com.google.android.gms/.common.stats.GmsCoreStatsService \\
                    com.google.android.gms/.thunderbird.EmergencyPersistentService \\
                    com.google.android.gms/.personalsafety.service.PersonalSafetyService \\
                    com.google.android.gms/.wearable.service.WearableService \\
                    com.google.android.gms/.lockbox.service.LockboxBrokerService \\
                    com.google.android.gms/.reminders.sync.RemindersSyncService \\
                    com.google.android.gms/com.google.android.location.reporting.service.ReportingAndroidService; do
                    pm disable "$cmp" 2>/dev/null
                done
                am force-stop com.google.android.partnersetup 2>/dev/null
                am force-stop com.google.android.onetimeinitializer 2>/dev/null
                touch "$MARK"
            ) &
        fi
        setprop debug.sf.latch_unsignaled 1
        setprop debug.sf.early_phase_offset_ns 0
        setprop debug.sf.early_app_phase_offset_ns 0
        setprop debug.sf.early_gl_phase_offset_ns 0
        setprop debug.sf.early_gl_app_phase_offset_ns 0
        setprop debug.sf.high_fps_early_phase_offset_ns 0
        setprop debug.sf.high_fps_early_gl_phase_offset_ns 0
        setprop debug.sf.high_fps_late_app_phase_offset_ns 0
        setprop debug.sf.high_fps_late_sf_phase_offset_ns 0
        setprop debug.egl.swapinterval 0
        setprop debug.hwui.disable_vsync true
        setprop debug.cpurend.vsync false
        setprop persist.sys.sf.disable_blurs 1
        setprop debug.sf.disable_client_composition_cache 0
        setprop vphantom.tweaks.applied 1
        ;;
esac
exit 0
"""

def add_disabled_to_rc(rc_text: str) -> str:
    lines = rc_text.replace("\r\n", "\n").splitlines()
    out = []
    in_service = False
    cont_hdr = False
    has_disabled = False
    pending_insert_idx = -1
    for ln in lines:
        s = ln.strip()
        if cont_hdr:
            out.append(ln)
            if not ln.rstrip().endswith("\\"):
                cont_hdr = False
                pending_insert_idx = len(out)
            continue
        if ln.startswith("service "):
            if in_service and not has_disabled and pending_insert_idx >= 0:
                out.insert(pending_insert_idx, "    disabled")
            in_service = True
            has_disabled = False
            out.append(ln)
            if ln.rstrip().endswith("\\"):
                cont_hdr = True
                pending_insert_idx = -1
            else:
                pending_insert_idx = len(out)
            continue
        if in_service and (ln == "" or (not ln.startswith(" ") and not ln.startswith("\t") and not s.startswith("#"))):
            if not has_disabled and pending_insert_idx >= 0:
                out.insert(pending_insert_idx, "    disabled")
            in_service = False
        if in_service and s == "disabled":
            has_disabled = True
        out.append(ln)
    if in_service and not has_disabled and pending_insert_idx >= 0:
        out.insert(pending_insert_idx, "    disabled")
    return "\n".join(out) + "\n"

def patch_ramdisk_bytes(raw_gz: bytes) -> bytes:
    """Update default.prop, init.rc, and init.pie.rc inside ramdisk.img preserving all other cpio entries verbatim."""
    data = gzip.decompress(raw_gz) if raw_gz[:2] == b"\x1f\x8b" else raw_gz
    pos = 0
    out_chunks = []
    found_dp = False
    while pos + 110 <= len(data):
        hdr = data[pos:pos + 110]
        assert hdr[:6] in (b"070701", b"070702"), f"bad cpio magic at {pos}: {hdr[:8]!r}"
        namesize = int(hdr[94:102], 16)
        filesize = int(hdr[54:62], 16)
        name_start = pos + 110
        name = data[name_start:name_start + namesize - 1].decode("utf-8", "replace")
        data_start = (name_start + namesize + 3) & ~3
        fbytes = data[data_start:data_start + filesize]
        next_pos = (data_start + filesize + 3) & ~3

        if name == "TRAILER!!!":
            out_chunks.append(data[pos:])
            break
        new_fb = None
        if name == "default.prop":
            found_dp = True
            txt = fbytes.decode("utf-8", "strict")
            txt = txt.replace("pm.dexopt.first-boot=quicken", "pm.dexopt.first-boot=extract")
            txt = txt.replace("pm.dexopt.boot=verify", "pm.dexopt.boot=extract")
            extra = [
                ("pm.dexopt.first-boot=", "pm.dexopt.first-boot=extract"),
                ("pm.dexopt.boot=", "pm.dexopt.boot=extract"),
                ("ro.logd.size=", "ro.logd.size=64K"),
                ("persist.logd.size=", "persist.logd.size=64K"),
                ("logd.logpersistd.enable=", "logd.logpersistd.enable=false"),
                ("ro.statsd.enable=", "ro.statsd.enable=false"),
                ("persist.traced.enable=", "persist.traced.enable=0"),
                ("persist.debug.dalvik.vm.jdwp.enabled=", "persist.debug.dalvik.vm.jdwp.enabled=0"),
            ]
            if not txt.endswith("\n"): txt += "\n"
            for k, kv in extra:
                if k not in txt:
                    txt += kv + "\n"
            new_fb = txt.encode("utf-8")
        elif name == "init.rc":
            txt = fbytes.decode("utf-8", "strict")
            txt = txt.replace("    mkdir /data/bootchart 0755 shell shell\n", "    # bootchart disabled\n")
            txt = txt.replace("    bootchart start\n", "    # bootchart start disabled\n")
            txt = txt.replace("    bootchart stop\n", "    # bootchart stop disabled\n")
            txt = txt.replace("service imeservice /system/bin/logwrapper /system/bin/bstime", "service imeservice /system/bin/bstime")
            new_fb = txt.encode("utf-8")
        elif name == "init.pie.rc":
            txt = fbytes.decode("utf-8", "strict")
            if "service pagefusion /system/bin/pagefusion\n    class main" in txt and "service pagefusion /system/bin/pagefusion\n    disabled" not in txt:
                txt = txt.replace("service pagefusion /system/bin/pagefusion\n", "service pagefusion /system/bin/pagefusion\n    disabled\n")
            new_fb = txt.encode("utf-8")

        if new_fb is not None:
            new_hdr = bytearray(hdr)
            new_hdr[54:62] = f"{len(new_fb):08x}".encode("ascii")
            pad_len = (-len(new_fb)) & 3
            out_chunks.append(bytes(new_hdr))
            out_chunks.append(data[name_start:data_start])
            out_chunks.append(new_fb)
            out_chunks.append(b"\x00" * pad_len)
        else:
            out_chunks.append(data[pos:next_pos])
        pos = next_pos

    assert found_dp, "default.prop missing in ramdisk.img"
    rebuilt_cpio = b"".join(out_chunks)
    p2 = 0; cnt = 0
    while p2 + 110 <= len(rebuilt_cpio):
        h = rebuilt_cpio[p2:p2 + 110]
        assert h[:6] in (b"070701", b"070702"), f"verify magic failed at {p2}"
        ns = int(h[94:102], 16); fs = int(h[54:62], 16)
        nm = rebuilt_cpio[p2 + 110:p2 + 110 + ns - 1].decode("utf-8", "replace")
        ds = (p2 + 110 + ns + 3) & ~3
        if nm == "TRAILER!!!": break
        if nm == "default.prop":
            dp_chk = rebuilt_cpio[ds:ds + fs].decode("utf-8", "strict")
            assert "pm.dexopt.first-boot=extract" in dp_chk and "pm.dexopt.boot=extract" in dp_chk
        p2 = (ds + fs + 3) & ~3
        cnt += 1
    assert cnt >= 40, f"unexpectedly few cpio entries: {cnt}"
    gz_out = bytearray(gzip.compress(rebuilt_cpio, compresslevel=9, mtime=0))
    gz_out[9] = 3
    return bytes(gz_out)


SYS_RC_DISABLE = [
    "cameraserver.rc",
    "drmserver.rc",
    "mediadrmserver.rc",
    "thermalservice.rc",
    "storaged.rc",
    "wificond.rc",
    "mdnsd.rc",
]
VENDOR_RC_DISABLE = [
    "android.hardware.camera.provider@2.4-service.rc",
    "android.hardware.cas@1.0-service.rc",
    "android.hardware.dumpstate@1.0-service.rc",
    "android.hardware.light@2.0-service.rc",
    "android.hardware.gnss@1.0-service.rc",
    "android.hardware.drm@1.0-service.rc",
    "android.hardware.drm@1.1-service.clearkey.rc",
    "android.hardware.drm@1.1-service.widevine.rc",
]

def main():
    log_path = SCRATCH / "patch_vhd_perf.log"
    logs = []
    def log(msg):
        print(msg)
        logs.append(str(msg))

    raw_work = SCRATCH / "master_ext4_work.raw"
    try:
        assert VHD.exists(), f"Missing {VHD}"
        before_uuid = read_vhd_uuid(VHD)
        log(f"Original VHD UUID: {before_uuid}")
        assert before_uuid.lower() == EXPECTED_UUID.lower()

        vhd_to_sparse_ext4(VHD, raw_work)
        dev = str(raw_work)
        log(f"Extracted sparse ext4 workspace: {dev}")

        r_pre = subprocess.run([E2FSCK, "-fn", dev], capture_output=True, text=True)
        log(f"e2fsck pre rc= {r_pre.returncode} {r_pre.stdout.strip()}")
        assert r_pre.returncode == 0, f"Pre e2fsck failed: {r_pre.stdout} {r_pre.stderr}"

        orig_bp = SCRATCH / "orig_build.prop"
        orig_rd = SCRATCH / "orig_ramdisk.img"
        # Preserve clean backed-up originals if already dumped! Only dump missing ones.
        dump_lines = []
        if not orig_bp.exists():
            dump_lines.append(f"dump /android/system/build.prop {to_cyg(orig_bp)}")
        if not orig_rd.exists():
            dump_lines.append(f"dump /android/ramdisk.img {to_cyg(orig_rd)}")
        if dump_lines:
            dump_cmd = SCRATCH / "dbg_dump.txt"
            dump_cmd.write_text("\n".join(dump_lines) + "\n", encoding="ascii")
            r_d = subprocess.run([DEBUGFS, "-f", str(dump_cmd), dev], capture_output=True, text=True)
            assert r_d.returncode == 0

        assert (SCRATCH / "orig_servicemanager.rc").exists(), "Missing clean orig_servicemanager.rc"
        assert (SCRATCH / "orig_wifi-events.rc").exists(), "Missing clean orig_wifi-events.rc"
        assert (SCRATCH / "orig_atrace.rc").exists(), "Missing clean orig_atrace.rc"

        bp_text = orig_bp.read_text(encoding="utf-8", errors="replace").replace("\r\n", "\n")
        marker = "# VPhantom Performance & Graphics Tuning"
        bp_head = (bp_text.split(marker, 1)[0] if marker in bp_text else bp_text).rstrip() + "\n"
        new_bp_text = bp_head + NEW_BUILD_PROP_TAIL.lstrip("\n").replace("\r\n", "\n")
        if not new_bp_text.endswith("\n"): new_bp_text += "\n"

        new_bp = SCRATCH / "new_build.prop"
        new_vi = SCRATCH / "new_vphantom_init.sh"
        new_rd = SCRATCH / "new_ramdisk.img"
        new_bp.write_bytes(new_bp_text.encode("utf-8"))
        new_vi.write_bytes(NEW_VPHANTOM_INIT.replace("\r\n", "\n").encode("utf-8"))
        patched_rd_bytes = patch_ramdisk_bytes(orig_rd.read_bytes())
        new_rd.write_bytes(patched_rd_bytes)
        log(f"Ramdisk patched: {orig_rd.stat().st_size} -> {len(patched_rd_bytes)} bytes")

        wr_lines = [
            "cd /android/system",
            "rm build.prop",
            f"write {to_cyg(new_bp)} build.prop",
            "sif build.prop mode 0100644", "sif build.prop uid 0", "sif build.prop gid 0",
            "cd /android/system/bin",
            "rm vphantom_init.sh",
            f"write {to_cyg(new_vi)} vphantom_init.sh",
            "sif vphantom_init.sh mode 0100755", "sif vphantom_init.sh uid 0", "sif vphantom_init.sh gid 0",
            "cd /android",
            "rm ramdisk.img",
            f"write {to_cyg(new_rd)} ramdisk.img",
            "sif ramdisk.img mode 0100644", "sif ramdisk.img uid 1000", "sif ramdisk.img gid 1000",
        ]

        def stage_rc(dir_in_img, filename, new_content, mode="0100664"):
            tmpf = SCRATCH / f"new_rc_{filename}"
            tmpf.write_bytes(new_content.replace("\r\n", "\n").encode("utf-8"))
            wr_lines.extend([
                f"cd {dir_in_img}",
                f"rm {filename}",
                f"write {to_cyg(tmpf)} {filename}",
                f"sif {filename} mode {mode}",
                f"sif {filename} uid 1000",
                f"sif {filename} gid 1000",
            ])

        # Restore stock servicemanager.rc & wifi-events.rc (keeping VINTF/init/adbd 100% healthy!)
        stage_rc("/android/system/etc/init", "servicemanager.rc", (SCRATCH / "orig_servicemanager.rc").read_text(encoding="utf-8"))
        stage_rc("/android/system/etc/init", "wifi-events.rc", (SCRATCH / "orig_wifi-events.rc").read_text(encoding="utf-8"))

        # Keep atrace sched_schedstats=0 (saves scheduler stat overhead cleanly!)
        at_txt = (SCRATCH / "orig_atrace.rc").read_text(encoding="utf-8")
        at_txt = at_txt.replace("write /proc/sys/kernel/sched_schedstats 1", "write /proc/sys/kernel/sched_schedstats 0")
        stage_rc("/android/system/etc/init", "atrace.rc", at_txt, mode="0100644")

        # Restore stock system/vendor HAL .rc files so boot never stalls waiting for VINTF interfaces
        # (vphantom_init.sh stops these redundant runtime daemons right after sys.boot_completed=1)
        for f in SYS_RC_DISABLE:
            p_orig = SCRATCH / ("orig_s_" + f)
            assert p_orig.exists(), f"Missing {p_orig}"
            stage_rc("/android/system/etc/init", f, p_orig.read_text(encoding="utf-8"))

        for f in VENDOR_RC_DISABLE:
            p_orig = SCRATCH / ("orig_v_" + f)
            assert p_orig.exists(), f"Missing {p_orig}"
            stage_rc("/android/system/vendor/etc/init", f, p_orig.read_text(encoding="utf-8"))

        wr_cmd = SCRATCH / "dbg_write.txt"
        wr_cmd.write_text("\n".join(wr_lines) + "\n", encoding="ascii")
        r_w = subprocess.run([DEBUGFS, "-w", "-f", str(wr_cmd), dev], capture_output=True, text=True)
        log(f"debugfs write rc={r_w.returncode} lines={len(wr_lines)}")
        if r_w.returncode != 0:
            raise RuntimeError(f"debugfs write failed: {r_w.stderr}")

        r_post = subprocess.run([E2FSCK, "-fn", dev], capture_output=True, text=True)
        log(f"e2fsck post rc= {r_post.returncode} {r_post.stdout.strip()}")
        assert r_post.returncode == 0, f"Post e2fsck failed: {r_post.stdout} {r_post.stderr}"

        upd, alloc = sync_raw_to_vhd(raw_work, VHD)
        log(f"Synced RAW -> VHD: updated_blks={upd} alloc_blks={alloc}")

        r_7z = subprocess.run([SEVENZ, "t", str(VHD)], capture_output=True, text=True)
        log(f"7z t VHD rc={r_7z.returncode}")
        assert r_7z.returncode == 0

        after_uuid = read_vhd_uuid(VHD)
        log(f"Post-sync VHD UUID: {after_uuid}")
        assert after_uuid.lower() == EXPECTED_UUID.lower()
        log("PATCH_VHD_PERF_OK")
    finally:
        for tmp_raw in (raw_work, SCRATCH / "vp_work_ext4.raw"):
            if tmp_raw.exists():
                tmp_raw.unlink()
        log_path.write_text("\n".join(logs), encoding="utf-8")

if __name__ == "__main__":
    main()
