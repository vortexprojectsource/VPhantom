import os, pathlib, shutil, subprocess

sevenz = r"C:\Users\vik\Documents\VPhantom Emulator\VPhantom Project\Installer\7zr.exe"
pie_dir = pathlib.Path(r"C:\Users\vik\Documents\VPhantom Emulator\Extracted BlueStacks\Images\Pie64")
out_7z = pathlib.Path(r"C:\Users\vik\Documents\VPhantom Emulator\Extracted BlueStacks\Images\Pie64.7z")
tmp_7z = pathlib.Path(r"C:\Users\vik\Documents\VPhantom Emulator\Extracted BlueStacks\Images\Pie64.tmp.7z")
if tmp_7z.exists(): tmp_7z.unlink()

print("Archiving Pie64/* -> Pie64.tmp.7z...", flush=True)
r = subprocess.run(
    [sevenz, "a", "-t7z", "-mx=5", "-m0=lzma2", "-mmt=on", str(tmp_7z),
     "Android.vphn.in", "Data.vhdx", "fastboot.vdi", "oem_Pie64.cfg", "Pie64.dsgn", "Root.vhd"],
    cwd=str(pie_dir), capture_output=True, text=True
)
print("7z pack rc=", r.returncode, flush=True)
assert r.returncode == 0, r.stderr + "\n" + r.stdout
shutil.move(str(tmp_7z), str(out_7z))
rt = subprocess.run([sevenz, "t", str(out_7z)], capture_output=True, text=True)
print("7z t Pie64.7z rc=", rt.returncode, "size=", out_7z.stat().st_size, flush=True)
assert rt.returncode == 0
