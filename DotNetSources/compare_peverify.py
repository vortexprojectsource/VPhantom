import os, shutil, subprocess

PEVERIFY = r"C:\Program Files (x86)\Microsoft SDKs\Windows\v10.0A\bin\NETFX 4.8 Tools\peverify.exe"
PF = r"C:\Users\vik\Documents\VPhantom Emulator\VPhantom Project\ProgramFiles"
OUT = r"C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148\scratch\dotnet_rebuilt"

DEPS = ["Newtonsoft.Json.dll", "Microsoft.WindowsAPICodePack.dll", "Microsoft.WindowsAPICodePack.Shell.dll", "Microsoft.Win32.TaskScheduler.dll"]
for d in DEPS:
    shutil.copy2(os.path.join(PF, d), os.path.join(OUT, d))

try:
    pairs = [
        ("HD-Common.dll", "VP-Common.dll"),
        ("BstkTypeLib.dll", "VPhkTypeLib.dll"),
        ("HD-ComRegistrar.exe", "VP-ComRegistrar.exe"),
        ("HD-DataManager.exe", "VP-DataManager.exe"),
        ("HD-EnableHyperV.exe", "VP-EnableHyperV.exe"),
        ("HD-LogCollector.exe", "VP-LogCollector.exe"),
        ("BlueStacksHelper.exe", "VP-Helper.exe"),
    ]
    for orig, newf in pairs:
        r1 = subprocess.run([PEVERIFY, "/NOLOGO", os.path.join(PF, orig)], cwd=PF, capture_output=True, text=True)
        r2 = subprocess.run([PEVERIFY, "/NOLOGO", os.path.join(OUT, newf)], cwd=OUT, capture_output=True, text=True)
        print(f"=== {orig} (rc={r1.returncode}) -> {newf} (rc={r2.returncode}) ===")
        print("ORIG:", r1.stdout.strip())
        print("NEW :", r2.stdout.strip())
finally:
    for d in DEPS:
        dp = os.path.join(OUT, d)
        if os.path.exists(dp): os.remove(dp)
