@echo off
setlocal EnableExtensions EnableDelayedExpansion

set "PROJ=%~dp0"
if "%PROJ:~-1%"=="\" set "PROJ=%PROJ:~0,-1%"
for %%I in ("%PROJ%\..") do set "ROOT=%%~fI"
set "INST=%PROJ%\Installer"
set "BUILD_DIR=%PROJ%\VPhantomInstaller\build"
set "OUT_SETUP=%ROOT%\VPhantom-Setup.exe"
if not "%~1"=="" set "OUT_SETUP=%~f1"

echo ==================================================
echo  VPhantom Setup Builder ^(v1.0.0^)
echo ==================================================

rem --- Locate Visual Studio vcvars64.bat & CMake ---
set "VCVARS="
for %%P in (
    "C:\Program Files\Microsoft Visual Studio\18\Community\VC\Auxiliary\Build\vcvars64.bat"
    "C:\Program Files\Microsoft Visual Studio\18\BuildTools\VC\Auxiliary\Build\vcvars64.bat"
    "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars64.bat"
    "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvars64.bat"
) do (
    if not defined VCVARS if exist %%P set "VCVARS=%%~P"
)
if not defined VCVARS (
    echo [ERROR] vcvars64.bat not found. Install Visual Studio C++ x64 build tools.
    exit /b 1
)

set "CMAKE_EXE="
for %%C in (cmake.exe) do set "CMAKE_EXE=%%~$PATH:C"
if not defined CMAKE_EXE (
    for %%P in (
        "C:\Program Files\Microsoft Visual Studio\18\Community\Common7\IDE\CommonExtensions\Microsoft\CMake\CMake\bin\cmake.exe"
        "C:\Program Files\CMake\bin\cmake.exe"
        "C:\Program Files\Microsoft Visual Studio\2022\Community\Common7\IDE\CommonExtensions\Microsoft\CMake\CMake\bin\cmake.exe"
    ) do (
        if not defined CMAKE_EXE if exist %%P set "CMAKE_EXE=%%~P"
    )
)
if not defined CMAKE_EXE (
    echo [ERROR] cmake.exe not found.
    exit /b 1
)

echo [1/4] Initializing MSVC x64 toolchain...
call "%VCVARS%" >nul
if errorlevel 1 (
    echo [ERROR] Failed to initialize MSVC environment.
    exit /b 1
)

echo [2/4] Building VPhantomInstaller and VPhantomPacker...
if not exist "%BUILD_DIR%\CMakeCache.txt" (
    "%CMAKE_EXE%" -S "%PROJ%\VPhantomInstaller" -B "%BUILD_DIR%" -G "NMake Makefiles" -DCMAKE_BUILD_TYPE=Release
    if errorlevel 1 exit /b 1
)
"%CMAKE_EXE%" --build "%BUILD_DIR%" --target VPhantomInstaller VPhantomPacker
if errorlevel 1 (
    echo [ERROR] CMake build failed.
    exit /b 1
)

echo [3/4] Repacking payload archives ^(CommonInstallUtils.zip, PD.zip^)...
python -c "import pathlib, zipfile; proj=pathlib.Path(r'%PROJ%'); inst=proj/'Installer'; pairs=[('CommonInstallUtils.zip', proj/'CommonInstallUtils'), ('PD.zip', proj/'ProgramData')]; [(tmp:=inst/(z+'.tmp'), dst:=inst/z, zf:=zipfile.ZipFile(tmp,'w',zipfile.ZIP_DEFLATED,compresslevel=6), [zf.write(p, p.relative_to(s).as_posix()) for p in sorted(s.rglob('*'))], zf.close(), (dst.unlink() if dst.exists() else None), tmp.rename(dst)) for z,s in pairs]"
if errorlevel 1 (
    echo [ERROR] Archive repacking failed.
    exit /b 1
)

echo [4/4] Recomputing PE checksums and packing VPhantom-Setup.exe...
python "%PROJ%\Scripts\build_ring0_setup.py" "%OUT_SETUP%"
if errorlevel 1 (
    echo [ERROR] Setup packing failed.
    exit /b 1
)

if not exist "%OUT_SETUP%" (
    echo [ERROR] Expected output missing: %OUT_SETUP%
    exit /b 1
)

echo.
echo [DONE] Built %OUT_SETUP% cleanly!
exit /b 0
