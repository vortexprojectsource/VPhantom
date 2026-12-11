package com.vphantom.launcher;

import android.app.WallpaperManager;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.Build;
import android.preference.PreferenceManager;
import java.io.InputStream;
import java.util.concurrent.atomic.AtomicBoolean;

public final class VPhantomWallpaperEnforcer {
    private static final AtomicBoolean sBusy = new AtomicBoolean(false);

    public static void applyDefaultsIfFirstRun(final Context ctx) {
        if (ctx == null) return;
        try {
            Context appCtx = ctx.getApplicationContext();
            SharedPreferences vpSp = appCtx.getSharedPreferences("vphantom_prefs", Context.MODE_PRIVATE);
            if (!vpSp.getBoolean("vp_theme_defaults_v2", false)) {
            if (!vpSp.getBoolean("vp_theme_defaults_v4", false)) {
                SharedPreferences novaSp = appCtx.getSharedPreferences("nova", Context.MODE_PRIVATE);
                novaSp.edit()
                    .putString("night_mode", "ALWAYS")
                    .putString("searchbar_placement", "NONE")
                    .putBoolean("night_mode_auto_drawer", false)
                    .putBoolean("night_mode_auto_drawer_searchbar", true)
                    .putBoolean("night_mode_auto_folder", true)
                    .putBoolean("night_mode_auto_search_window", true)
                    .putInt("night_mode_bg_color", 0xFF141022)
                    .putInt("drawer_background_color", 0xB80B0914)
                    .apply();
                SharedPreferences defSp = PreferenceManager.getDefaultSharedPreferences(appCtx);
                defSp.edit()
                    .putString("night_mode", "ALWAYS")
                    .putBoolean("night_mode_auto_drawer", true)
                    .putString("searchbar_placement", "NONE")
                    .putBoolean("night_mode_auto_drawer", false)
                    .putBoolean("night_mode_auto_drawer_searchbar", true)
                    .putBoolean("night_mode_auto_folder", true)
                    .putBoolean("night_mode_auto_search_window", true)
                    .putInt("night_mode_bg_color", 0xFF100D1B)
                    .putInt("drawer_background_color", 0xDC0B0914)
                    .putInt("night_mode_bg_color", 0xFF141022)
                    .putInt("drawer_background_color", 0xB80B0914)
                    .apply();
                vpSp.edit().putBoolean("vp_theme_defaults_v2", true).apply();
                vpSp.edit().putBoolean("vp_theme_defaults_v4", true).apply();
            }
        } catch (Throwable ignored) {
        }
    }

    public static void ensureLockedWallpaperAsync(final Context ctx) {
        if (ctx == null) return;
        applyDefaultsIfFirstRun(ctx);
        if (!sBusy.compareAndSet(false, true)) return;
        final Context appCtx = ctx.getApplicationContext();
        Thread t = new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    SharedPreferences sp = appCtx.getSharedPreferences("vphantom_prefs", Context.MODE_PRIVATE);
                    WallpaperManager wm = WallpaperManager.getInstance(appCtx);
                    if (wm == null) return;
                    if (Build.VERSION.SDK_INT >= 24 && !wm.isWallpaperSupported()) return;

                    boolean needApply = !sp.getBoolean("wallpaper_applied_v1", false);
                    if (!needApply && Build.VERSION.SDK_INT >= 24) {
                        int savedId = sp.getInt("vp_wp_id", -1);
                        int curId = wm.getWallpaperId(WallpaperManager.FLAG_SYSTEM);
                        if (savedId <= 0 || curId != savedId) {
                            needApply = true;
                        }
                    }
                    if (needApply) {
                        InputStream is = appCtx.getAssets().open("vphantom_wallpaper.jpg");
                        try {
                            if (Build.VERSION.SDK_INT >= 24) {
                                wm.setStream(is, null, true, WallpaperManager.FLAG_SYSTEM | WallpaperManager.FLAG_LOCK);
                            } else {
                                wm.setStream(is);
                            }
                        } finally {
                            is.close();
                        }
                        int newId = (Build.VERSION.SDK_INT >= 24) ? wm.getWallpaperId(WallpaperManager.FLAG_SYSTEM) : 1;
                        sp.edit()
                            .putBoolean("wallpaper_applied_v1", true)
                            .putInt("vp_wp_id", newId)
                            .apply();
                    }
                } catch (Throwable ignored) {
                } finally {
                    sBusy.set(false);
                }
            }
        }, "vp-wall-lock");
        t.start();
    }
}
