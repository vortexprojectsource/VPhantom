#!/system/bin/sh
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
                for cmp in \
                    com.google.android.gms/.nearby.sharing.ReceiveSurfaceService \
                    com.google.android.gms/.nearby.sharing.SendSurfaceService \
                    com.google.android.gms/.nearby.discovery.service.DiscoveryService \
                    com.google.android.gms/.findmydevice.spot.bleadvertising.OfflineBeaconService \
                    com.google.android.gms/.icing.service.AppIndexingService \
                    com.google.android.gms/.icing.service.IndexService \
                    com.google.android.gms/.icing.service.IndexWorkerService \
                    com.google.android.gms/.measurement.service.MeasurementBrokerService \
                    com.google.android.gms/.clearcut.debug.ClearcutDebugDumpService \
                    com.google.android.gms/.clearcut.uploader.QosUploaderService \
                    com.google.android.gms/.tron.CollectionService \
                    com.google.android.gms/.common.stats.GmsCoreStatsService \
                    com.google.android.gms/.thunderbird.EmergencyPersistentService \
                    com.google.android.gms/.personalsafety.service.PersonalSafetyService \
                    com.google.android.gms/.wearable.service.WearableService \
                    com.google.android.gms/.lockbox.service.LockboxBrokerService \
                    com.google.android.gms/.reminders.sync.RemindersSyncService \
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
