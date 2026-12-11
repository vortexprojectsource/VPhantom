import os, pathlib, shutil, subprocess

SDK = pathlib.Path(os.environ["LOCALAPPDATA"]) / "Android" / "Sdk"
BT = SDK / "build-tools" / "36.0.0"
PLAT = SDK / "platforms" / "android-37.0" / "android.jar"
JBR = pathlib.Path(r"C:\Program Files\Android\Android Studio\jbr\bin")
os.environ["JAVA_HOME"] = str(JBR.parent)
os.environ["PATH"] = str(JBR) + os.pathsep + os.environ.get("PATH", "")
OUT = pathlib.Path(r"C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148\scratch\vpbench")
OUT.mkdir(parents=True, exist_ok=True)
SRC = OUT / "src" / "com" / "vphantom" / "bench"
SRC.mkdir(parents=True, exist_ok=True)

MANIFEST = """<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android"
    package="com.vphantom.bench"
    android:versionCode="1"
    android:versionName="1.0">
    <uses-sdk android:minSdkVersion="24" android:targetSdkVersion="28" />
    <uses-feature android:glEsVersion="0x00020000" android:required="true" />
    <application android:label="VPBench" android:hardwareAccelerated="true">
        <activity android:name=".MainActivity"
            android:exported="true"
            android:screenOrientation="landscape"
            android:theme="@android:style/Theme.NoTitleBar.Fullscreen">
            <intent-filter>
                <action android:name="android.intent.action.MAIN" />
                <category android:name="android.intent.category.LAUNCHER" />
            </intent-filter>
        </activity>
    </application>
</manifest>
"""

JAVA = r"""package com.vphantom.bench;

import android.app.Activity;
import android.opengl.GLES20;
import android.opengl.GLSurfaceView;
import android.opengl.Matrix;
import android.os.Bundle;
import android.util.Log;
import java.io.File;
import java.io.FileOutputStream;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.FloatBuffer;
import java.util.Arrays;
import javax.microedition.khronos.egl.EGLConfig;
import javax.microedition.khronos.opengles.GL10;

public class MainActivity extends Activity implements GLSurfaceView.Renderer {
    private static final String TAG = "VPBench";
    private GLSurfaceView view;
    private int draws = 160;
    private double warmupSec = 3.0;
    private double measureSec = 10.0;

    private int prog, uMvp, uColor, aPos;
    private FloatBuffer vbuf;
    private final float[] proj = new float[16], mv = new float[16], mvp = new float[16];
    private long startNs = 0, prevNs = 0, measureStartNs = 0;
    private boolean finished = false;
    private final double[] dts = new double[32768];
    private int count = 0;
    private long acc = 0;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        draws = getIntent().getIntExtra("draws", 160);
        warmupSec = getIntent().getIntExtra("warmup", 3);
        measureSec = getIntent().getIntExtra("sec", 10);

        view = new GLSurfaceView(this);
        view.setEGLContextClientVersion(2);
        view.setRenderer(this);
        view.setRenderMode(GLSurfaceView.RENDERMODE_CONTINUOUSLY);
        setContentView(view);
    }

    @Override
    public void onSurfaceCreated(GL10 gl, EGLConfig config) {
        String vs = "uniform mat4 uMvp; attribute vec3 aPos; void main(){ gl_Position = uMvp * vec4(aPos,1.0); }";
        String fs = "precision mediump float; uniform vec4 uColor; void main(){ gl_FragColor = uColor; }";
        int vsh = compile(GLES20.GL_VERTEX_SHADER, vs);
        int fsh = compile(GLES20.GL_FRAGMENT_SHADER, fs);
        prog = GLES20.glCreateProgram();
        GLES20.glAttachShader(prog, vsh);
        GLES20.glAttachShader(prog, fsh);
        GLES20.glLinkProgram(prog);
        aPos = GLES20.glGetAttribLocation(prog, "aPos");
        uMvp = GLES20.glGetUniformLocation(prog, "uMvp");
        uColor = GLES20.glGetUniformLocation(prog, "uColor");

        float[] verts = new float[6 * 3 * 3];
        int k = 0;
        for (int i = 0; i < 6; i++) {
            double a0 = i * Math.PI / 3.0, a1 = (i + 1) * Math.PI / 3.0;
            verts[k++] = 0f; verts[k++] = 0f; verts[k++] = 0.25f;
            verts[k++] = (float)Math.cos(a0)*0.35f; verts[k++] = (float)Math.sin(a0)*0.35f; verts[k++] = -0.25f;
            verts[k++] = (float)Math.cos(a1)*0.35f; verts[k++] = (float)Math.sin(a1)*0.35f; verts[k++] = -0.25f;
        }
        vbuf = ByteBuffer.allocateDirect(verts.length * 4).order(ByteOrder.nativeOrder()).asFloatBuffer();
        vbuf.put(verts).position(0);
        GLES20.glEnable(GLES20.GL_DEPTH_TEST);
        startNs = System.nanoTime();
        prevNs = startNs;
    }

    @Override
    public void onSurfaceChanged(GL10 gl, int w, int h) {
        GLES20.glViewport(0, 0, w, h);
        float ratio = (float)w / Math.max(1, h);
        Matrix.perspectiveM(proj, 0, 50f, ratio, 0.5f, 50f);
    }

    @Override
    public void onDrawFrame(GL10 gl) {
        long now = System.nanoTime();
        double dtMs = (now - prevNs) / 1e6;
        prevNs = now;

        GLES20.glClearColor(0.06f, 0.05f, 0.12f, 1f);
        GLES20.glClear(GLES20.GL_COLOR_BUFFER_BIT | GLES20.GL_DEPTH_BUFFER_BIT);
        GLES20.glUseProgram(prog);
        GLES20.glEnableVertexAttribArray(aPos);
        GLES20.glVertexAttribPointer(aPos, 3, GLES20.GL_FLOAT, false, 12, vbuf);

        float t = (float)((now - startNs) / 1e9);
        for (int i = 0; i < draws; i++) {
            Matrix.setIdentityM(mv, 0);
            Matrix.translateM(mv, 0, ((i % 16) - 7.5f) * 0.4f, ((i / 16) - 5.0f) * 0.4f, -7.5f - (i % 5) * 0.4f);
            Matrix.rotateM(mv, 0, t * 90f + i * 7f, 0.3f, 1.0f, 0.2f);
            Matrix.multiplyMM(mvp, 0, proj, 0, mv, 0);
            GLES20.glUniformMatrix4fv(uMvp, 1, false, mvp, 0);
            GLES20.glUniform4f(uColor, ((i * 37) & 255) / 255f, ((i * 73) & 255) / 255f, 0.9f, 1f);
            GLES20.glDrawArrays(GLES20.GL_TRIANGLES, 0, 18);
            acc += (i & 7);
        }

        double elapsed = (now - startNs) / 1e9;
        if (!finished && elapsed >= warmupSec) {
            if (measureStartNs == 0) {
                measureStartNs = now;
            } else {
                if (count < dts.length) dts[count++] = dtMs;
                double mElapsed = (now - measureStartNs) / 1e9;
                if (mElapsed >= measureSec) {
                    finished = true;
                    reportAndExit(mElapsed);
                }
            }
        }
    }

    private void reportAndExit(double sec) {
        if (count == 0) return;
        double[] sr = Arrays.copyOf(dts, count);
        Arrays.sort(sr);
        double sum = 0;
        int jank = 0;
        for (int i = 0; i < count; i++) {
            sum += dts[i];
            if (dts[i] > 16.67) jank++;
        }
        double mean = sum / count;
        double var = 0;
        for (int i = 0; i < count; i++) {
            double d = dts[i] - mean;
            var += d * d;
        }
        double stdev = Math.sqrt(var / count);
        double med = sr[count / 2];
        double p95 = sr[Math.min(count - 1, (int)(0.95 * count))];
        double p99 = sr[Math.min(count - 1, (int)(0.99 * count))];
        double maxMs = sr[count - 1];
        double avgFps = count / sec;
        double low1Fps = p99 > 0 ? 1000.0 / p99 : 0;
        String json = String.format(
            java.util.Locale.US,
            "{\"frames\":%d,\"sec\":%.3f,\"avg_fps\":%.2f,\"low1_fps\":%.2f,\"mean_ms\":%.3f,\"med_ms\":%.3f,\"p95_ms\":%.3f,\"p99_ms\":%.3f,\"max_ms\":%.3f,\"stdev_ms\":%.3f,\"jank_pct\":%.2f,\"acc\":%d}",
            count, sec, avgFps, low1Fps, mean, med, p95, p99, maxMs, stdev, (jank * 100.0) / count, acc
        );
        Log.i(TAG, "VPBENCH_JSON=" + json);
        try {
            File dir = getExternalFilesDir(null);
            if (dir != null) {
                dir.mkdirs();
                File f = new File(dir, "result.json");
                try (FileOutputStream fos = new FileOutputStream(f)) {
                    fos.write(json.getBytes("UTF-8"));
                }
            }
        } catch (Exception e) {
            Log.e(TAG, "write fail", e);
        }
        runOnUiThread(this::finish);
    }

    private int compile(int type, String src) {
        int s = GLES20.glCreateShader(type);
        GLES20.glShaderSource(s, src);
        GLES20.glCompileShader(s);
        return s;
    }
}
"""

(OUT / "AndroidManifest.xml").write_text(MANIFEST, encoding="utf-8")
(SRC / "MainActivity.java").write_text(JAVA, encoding="utf-8")
cls = OUT / "classes"
if cls.exists(): shutil.rmtree(cls)
cls.mkdir()

subprocess.run([str(JBR / "javac.exe"), "--release", "8", "-classpath", str(PLAT), "-d", str(cls), str(SRC / "MainActivity.java")], check=True)
class_files = [str(p) for p in cls.rglob("*.class")]
subprocess.run([str(BT / "d8.bat"), "--min-api", "24", "--output", str(OUT), *class_files], check=True)
unaligned = OUT / "unaligned.apk"
aligned = OUT / "aligned.apk"
final_apk = OUT / "VPhantomBench.apk"
subprocess.run([str(BT / "aapt.exe"), "package", "-f", "-M", str(OUT / "AndroidManifest.xml"), "-I", str(PLAT), "-F", str(unaligned)], check=True)
subprocess.run([str(BT / "aapt.exe"), "add", str(unaligned), "classes.dex"], cwd=str(OUT), check=True)
subprocess.run([str(BT / "zipalign.exe"), "-f", "4", str(unaligned), str(aligned)], check=True)

ks = OUT / "debug.keystore"
if not ks.exists():
    subprocess.run([str(JBR / "keytool.exe"), "-genkeypair", "-v", "-keystore", str(ks), "-storepass", "android", "-alias", "androiddebugkey", "-keypass", "android", "-keyalg", "RSA", "-keysize", "2048", "-validity", "10000", "-dname", "CN=Android Debug,O=Android,C=US"], check=True)
subprocess.run([str(BT / "apksigner.bat"), "sign", "--ks", str(ks), "--ks-pass", "pass:android", "--out", str(final_apk), str(aligned)], check=True)
print("BUILT:", final_apk, final_apk.stat().st_size)