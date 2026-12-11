// src/system_setup.h
// System-level installation, kernel driver service setup, COM registration,
// configuration generation, Apps & Features integration, and uninstallation.

#pragma once

#include <windows.h>
#include <intrin.h>
#include <objbase.h>
#include <sddl.h>
#include <shellapi.h>
#include <shlobj.h>
#include <tlhelp32.h>
#include <algorithm>
#include <atomic>
#include <cstdint>
#include <cstring>
#include <cwctype>
#include <filesystem>
#include <fstream>
#include <functional>
#include <iomanip>
#include <sstream>
#include <string>
#include <vector>

namespace vpsys {

namespace fs = std::filesystem;

inline std::wstring ToWide(const std::string& utf8) {
    if (utf8.empty()) return {};
    int len = MultiByteToWideChar(CP_UTF8, 0, utf8.data(), static_cast<int>(utf8.size()), nullptr, 0);
    std::wstring out(len, L'\0');
    MultiByteToWideChar(CP_UTF8, 0, utf8.data(), static_cast<int>(utf8.size()), out.data(), len);
    return out;
}

inline std::string ToUtf8(const std::wstring& wide) {
    if (wide.empty()) return {};
    int len = WideCharToMultiByte(CP_UTF8, 0, wide.data(), static_cast<int>(wide.size()), nullptr, 0, nullptr, nullptr);
    std::string out(len, '\0');
    WideCharToMultiByte(CP_UTF8, 0, wide.data(), static_cast<int>(wide.size()), out.data(), len, nullptr, nullptr);
    return out;
}

inline std::wstring JsonEscape(const std::wstring& s) {
    std::wstring out;
    out.reserve(s.size() + 16);
    for (wchar_t ch : s) {
        switch (ch) {
            case L'\\': out += L"\\\\"; break;
            case L'"':  out += L"\\\""; break;
            case L'\n': out += L"\\n"; break;
            case L'\r': out += L"\\r"; break;
            case L'\t': out += L"\\t"; break;
            default:    out += ch; break;
        }
    }
    return out;
}

inline std::wstring TrimTrailingSlash(std::wstring s) {
    while (s.size() > 3 && (s.back() == L'\\' || s.back() == L'/')) {
        s.pop_back();
    }
    return s;
}

inline std::wstring EnsureTrailingSlash(std::wstring s) {
    if (!s.empty() && s.back() != L'\\' && s.back() != L'/') s.push_back(L'\\');
    return s;
}

inline std::wstring ToLower(std::wstring s) {
    for (auto& ch : s) ch = static_cast<wchar_t>(towlower(ch));
    return s;
}

inline std::wstring NewGuidString() {
    GUID g{};
    CoCreateGuid(&g);
    wchar_t buf[64]{};
    swprintf_s(
        buf,
        L"%08x-%04x-%04x-%02x%02x-%02x%02x%02x%02x%02x%02x",
        g.Data1, g.Data2, g.Data3,
        g.Data4[0], g.Data4[1], g.Data4[2], g.Data4[3],
        g.Data4[4], g.Data4[5], g.Data4[6], g.Data4[7]
    );
    return buf;
}

inline std::wstring NewHex16() {
    GUID g{};
    CoCreateGuid(&g);
    const auto* b = reinterpret_cast<const uint8_t*>(&g);
    wchar_t buf[32]{};
    for (int i = 0; i < 8; ++i) {
        swprintf_s(buf + (i * 2), 3, L"%02x", b[i]);
    }
    return buf;
}

inline bool RunProcessHidden(
    const std::wstring& exePath,
    const std::wstring& args,
    const std::wstring& workDir,
    DWORD* outExitCode = nullptr,
    const std::atomic<bool>* cancelFlag = nullptr
) {
    std::wstring cmd = L"\"" + exePath + L"\"";
    if (!args.empty()) cmd += L" " + args;
    std::vector<wchar_t> cmdBuf(cmd.begin(), cmd.end());
    cmdBuf.push_back(L'\0');

    STARTUPINFOW si{};
    si.cb = sizeof(si);
    si.dwFlags = STARTF_USESHOWWINDOW;
    si.wShowWindow = SW_HIDE;

    PROCESS_INFORMATION pi{};
    const wchar_t* cwd = workDir.empty() ? nullptr : workDir.c_str();
    if (!CreateProcessW(nullptr, cmdBuf.data(), nullptr, nullptr, FALSE, CREATE_NO_WINDOW, nullptr, cwd, &si, &pi)) {
        return false;
    }

    while (WaitForSingleObject(pi.hProcess, 50) == WAIT_TIMEOUT) {
        if (cancelFlag && cancelFlag->load()) {
            TerminateProcess(pi.hProcess, 1);
            break;
        }
    }
    DWORD code = 1;
    GetExitCodeProcess(pi.hProcess, &code);
    CloseHandle(pi.hThread);
    CloseHandle(pi.hProcess);
    if (outExitCode) *outExitCode = code;
    return (!cancelFlag || !cancelFlag->load()) && code == 0;
}

// Compute exact byte size of PE image excluding appended VPHPKG01 overlay so
// Engine\VPhantomUninstaller.exe contains only the UI + core runtime stub (~3.5 MB).
inline uint64_t ComputePeImageSize(const fs::path& exePath) {
    HANDLE h = CreateFileW(exePath.c_str(), GENERIC_READ, FILE_SHARE_READ, nullptr, OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, nullptr);
    if (h == INVALID_HANDLE_VALUE) return 0;

    IMAGE_DOS_HEADER dos{};
    DWORD got = 0;
    if (!ReadFile(h, &dos, sizeof(dos), &got, nullptr) || got != sizeof(dos) || dos.e_magic != IMAGE_DOS_SIGNATURE) {
        CloseHandle(h);
        return 0;
    }

    LARGE_INTEGER pos{};
    pos.QuadPart = dos.e_lfanew;
    SetFilePointerEx(h, pos, nullptr, FILE_BEGIN);

    DWORD ntSig = 0;
    IMAGE_FILE_HEADER fh{};
    if (!ReadFile(h, &ntSig, sizeof(ntSig), &got, nullptr) || ntSig != IMAGE_NT_SIGNATURE ||
        !ReadFile(h, &fh, sizeof(fh), &got, nullptr) || got != sizeof(fh)) {
        CloseHandle(h);
        return 0;
    }

    pos.QuadPart = static_cast<LONGLONG>(dos.e_lfanew) + 4 + sizeof(IMAGE_FILE_HEADER) + fh.SizeOfOptionalHeader;
    SetFilePointerEx(h, pos, nullptr, FILE_BEGIN);

    uint64_t maxEnd = 0;
    for (WORD i = 0; i < fh.NumberOfSections; ++i) {
        IMAGE_SECTION_HEADER sec{};
        if (!ReadFile(h, &sec, sizeof(sec), &got, nullptr) || got != sizeof(sec)) break;
        if (sec.SizeOfRawData > 0) {
            uint64_t end = static_cast<uint64_t>(sec.PointerToRawData) + static_cast<uint64_t>(sec.SizeOfRawData);
            if (end > maxEnd) maxEnd = end;
        }
    }
    CloseHandle(h);
    return maxEnd;
}

inline bool WriteStubExecutable(const fs::path& selfExe, const fs::path& dstUninstaller) {
    uint64_t stubBytes = ComputePeImageSize(selfExe);
    std::error_code ec;
    uint64_t total = fs::file_size(selfExe, ec);
    if (stubBytes == 0 || stubBytes > total) stubBytes = total;

    HANDLE src = CreateFileW(selfExe.c_str(), GENERIC_READ, FILE_SHARE_READ, nullptr, OPEN_EXISTING, FILE_FLAG_SEQUENTIAL_SCAN, nullptr);
    if (src == INVALID_HANDLE_VALUE) return false;

    HANDLE dst = CreateFileW(dstUninstaller.c_str(), GENERIC_WRITE, 0, nullptr, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, nullptr);
    if (dst == INVALID_HANDLE_VALUE) {
        CloseHandle(src);
        return false;
    }

    constexpr size_t kBuf = 1024 * 1024;
    std::vector<char> buf(kBuf);
    uint64_t rem = stubBytes;
    bool ok = true;
    while (rem > 0) {
        DWORD chunk = static_cast<DWORD>(rem > kBuf ? kBuf : rem);
        DWORD got = 0;
        if (!ReadFile(src, buf.data(), chunk, &got, nullptr) || got == 0) { ok = false; break; }
        DWORD wrote = 0;
        if (!WriteFile(dst, buf.data(), got, &wrote, nullptr) || wrote != got) { ok = false; break; }
        rem -= got;
    }
    CloseHandle(dst);
    CloseHandle(src);
    return ok;
}

inline void DeployAstcDecoderLib(const fs::path& engineDir) {
    int info[4]{};
    __cpuid(info, 1);
    bool hasAvx = (info[2] & (1 << 28)) != 0;
    bool hasSse42 = (info[2] & (1 << 20)) != 0;
    bool hasSse2 = IsProcessorFeaturePresent(PF_XMMI64_INSTRUCTIONS_AVAILABLE) != FALSE;

    fs::path chosen;
    std::error_code ec;
    if (hasAvx && fs::exists(engineDir / L"VP-Astcdecoder_AVX1.dll", ec)) {
        chosen = engineDir / L"VP-Astcdecoder_AVX1.dll";
    } else if (hasSse42 && fs::exists(engineDir / L"VP-Astcdecoder_SSE42.dll", ec)) {
        chosen = engineDir / L"VP-Astcdecoder_SSE42.dll";
    } else if (hasSse2 && fs::exists(engineDir / L"VP-Astcdecoder_SSE20.dll", ec)) {
        chosen = engineDir / L"VP-Astcdecoder_SSE20.dll";
    }

    if (!chosen.empty()) {
        fs::copy_file(chosen, engineDir / L"VP-Astcdecoder.dll", fs::copy_options::overwrite_existing, ec);
    }
    fs::remove(engineDir / L"VP-Astcdecoder_AVX1.dll", ec);
    fs::remove(engineDir / L"VP-Astcdecoder_SSE42.dll", ec);
    fs::remove(engineDir / L"VP-Astcdecoder_SSE20.dll", ec);
}

inline void PatchOemCfg(const fs::path& cfgPath) {
    std::ifstream in(cfgPath, std::ios::binary);
    if (!in) return;
    std::string line;
    std::ostringstream out;
    while (std::getline(in, line)) {
        if (!line.empty() && line.back() == '\r') line.pop_back();
        if (line.rfind("DesktopShortcutFileName =", 0) == 0) {
            out << "DesktopShortcutFileName = VPhantom.lnk\r\n";
        } else if (line.rfind("ControlPanelDisplayName =", 0) == 0) {
            out << "ControlPanelDisplayName = VPhantom\r\n";
        } else {
            out << line << "\r\n";
        }
    }
    in.close();
    std::ofstream w(cfgPath, std::ios::binary | std::ios::trunc);
    std::string s = out.str();
    w.write(s.data(), static_cast<std::streamsize>(s.size()));
}

inline std::wstring RegReadString(HKEY root, const wchar_t* subKey, const wchar_t* valueName) {
    HKEY hk = nullptr;
    if (RegOpenKeyExW(root, subKey, 0, KEY_READ | KEY_WOW64_64KEY, &hk) != ERROR_SUCCESS) return {};
    wchar_t buf[2048]{};
    DWORD bytes = sizeof(buf);
    DWORD type = 0;
    LSTATUS st = RegQueryValueExW(hk, valueName, nullptr, &type, reinterpret_cast<BYTE*>(buf), &bytes);
    RegCloseKey(hk);
    if (st != ERROR_SUCCESS || (type != REG_SZ && type != REG_EXPAND_SZ)) return {};
    return buf;
}

inline bool RegSetSz(HKEY hk, const wchar_t* name, const std::wstring& val) {
    DWORD bytes = static_cast<DWORD>((val.size() + 1) * sizeof(wchar_t));
    return RegSetValueExW(hk, name, 0, REG_SZ, reinterpret_cast<const BYTE*>(val.c_str()), bytes) == ERROR_SUCCESS;
}

inline bool RegSetDword(HKEY hk, const wchar_t* name, DWORD val) {
    return RegSetValueExW(hk, name, 0, REG_DWORD, reinterpret_cast<const BYTE*>(&val), sizeof(val)) == ERROR_SUCCESS;
}

inline bool WriteVPhantomRegistry(
    const fs::path& installRoot,
    const fs::path& engineDir,
    const fs::path& dataDir,
    const std::wstring& userGuid,
    uint64_t installedBytes
) {
    HKEY hk = nullptr;
    if (RegCreateKeyExW(HKEY_LOCAL_MACHINE, L"SOFTWARE\\VPhantom", 0, nullptr, REG_OPTION_NON_VOLATILE,
        KEY_WRITE | KEY_WOW64_64KEY, nullptr, &hk, nullptr) != ERROR_SUCCESS) {
        return false;
    }

    RegSetSz(hk, L"InstallDir", EnsureTrailingSlash(engineDir.wstring()));
    RegSetSz(hk, L"DataDir", EnsureTrailingSlash((dataDir / L"Engine").wstring()));
    RegSetSz(hk, L"UserDefinedDir", TrimTrailingSlash(dataDir.wstring()));
    RegSetSz(hk, L"LogDir", EnsureTrailingSlash((dataDir / L"Logs").wstring()));
    RegSetSz(hk, L"USER_GUID", userGuid);
    RegSetSz(hk, L"Version", L"1.0.0");
    RegSetDword(hk, L"IsUpgrade", 0);
    RegSetSz(hk, L"CampaignJson", L"{}");

    for (const wchar_t* sub : { L"Client", L"Config", L"Guests" }) {
        HKEY sk = nullptr;
        if (RegCreateKeyExW(hk, sub, 0, nullptr, REG_OPTION_NON_VOLATILE, KEY_WRITE | KEY_WOW64_64KEY, nullptr, &sk, nullptr) == ERROR_SUCCESS) {
            RegCloseKey(sk);
        }
    }
    RegCloseKey(hk);

    // Ensure VPhantomInstaller GUID backup keys exist if none present
    HKEY bsi = nullptr;
    if (RegCreateKeyExW(HKEY_LOCAL_MACHINE, L"SOFTWARE\\VPhantomInstaller", 0, nullptr, REG_OPTION_NON_VOLATILE,
        KEY_READ | KEY_WRITE | KEY_WOW64_64KEY, nullptr, &bsi, nullptr) == ERROR_SUCCESS) {
        if (RegReadString(HKEY_LOCAL_MACHINE, L"SOFTWARE\\VPhantomInstaller", L"GUID").empty()) {
            RegSetSz(bsi, L"GUID", userGuid);
        }
        if (RegReadString(HKEY_LOCAL_MACHINE, L"SOFTWARE\\VPhantomInstaller", L"MachineID").empty()) {
            RegSetSz(bsi, L"MachineID", userGuid);
        }
        if (RegReadString(HKEY_LOCAL_MACHINE, L"SOFTWARE\\VPhantomInstaller", L"UniqueCheckID").empty()) {
            RegSetSz(bsi, L"UniqueCheckID", NewGuidString());
        }
        RegCloseKey(bsi);
    }

    // Apps & Features Uninstall Registration
    HKEY uninst = nullptr;
    if (RegCreateKeyExW(HKEY_LOCAL_MACHINE, L"SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Uninstall\\VPhantom",
        0, nullptr, REG_OPTION_NON_VOLATILE, KEY_WRITE | KEY_WOW64_64KEY, nullptr, &uninst, nullptr) == ERROR_SUCCESS) {
        fs::path uninstExe = engineDir / L"VPhantomUninstaller.exe";
        fs::path iconFile = engineDir / L"VPhantomApp.ico";
        RegSetSz(uninst, L"DisplayName", L"VPhantom");
        RegSetSz(uninst, L"DisplayVersion", L"1.0.0");
        RegSetSz(uninst, L"Publisher", L"VPhantom");
        RegSetSz(uninst, L"InstallLocation", TrimTrailingSlash(installRoot.wstring()));
        RegSetSz(uninst, L"DisplayIcon", iconFile.wstring());
        RegSetSz(uninst, L"UninstallString", L"\"" + uninstExe.wstring() + L"\" --uninstall");
        RegSetSz(uninst, L"QuietUninstallString", L"\"" + uninstExe.wstring() + L"\" --uninstall --silent");
        RegSetDword(uninst, L"NoModify", 1);
        RegSetDword(uninst, L"NoRepair", 1);
        DWORD sizeKb = static_cast<DWORD>(std::max<uint64_t>(installedBytes / 1024ULL, 1024ULL));
        RegSetDword(uninst, L"EstimatedSize", sizeKb);
        RegCloseKey(uninst);
    }

    // Purge stale Windows MuiCache display names so Taskbar / Task Manager show VPhantom PE descriptions
    HKEY mui = nullptr;
    if (RegOpenKeyExW(HKEY_CURRENT_USER,
        L"Software\\Classes\\Local Settings\\Software\\Microsoft\\Windows\\Shell\\MuiCache",
        0, KEY_READ | KEY_WRITE, &mui) == ERROR_SUCCESS) {
        std::vector<std::wstring> toDelete;
        DWORD idx = 0;
        wchar_t valName[2048]{};
        DWORD valLen = 2048;
        while (RegEnumValueW(mui, idx++, valName, &valLen, nullptr, nullptr, nullptr, nullptr) == ERROR_SUCCESS) {
            std::wstring vn(valName, valLen);
            if (vn.find(L"VP-Launcher.exe") != std::wstring::npos ||
                vn.find(L"VphnSVC.exe") != std::wstring::npos ||
                vn.find(L"VPhantom") != std::wstring::npos) {
                toDelete.push_back(vn);
            }
            valLen = 2048;
        }
        for (const auto& vn : toDelete) {
            RegDeleteValueW(mui, vn.c_str());
        }
        RegCloseKey(mui);
    }

    return true;
}

inline void ConfigureGpuPerformanceProfile(const fs::path& engineDir) {
    // Pin VP-Launcher.exe to High Performance GPU in Windows Graphics Settings
    HKEY gkey = nullptr;
    if (RegCreateKeyExW(HKEY_CURRENT_USER, L"Software\\Microsoft\\DirectX\\UserGpuPreferences",
        0, nullptr, REG_OPTION_NON_VOLATILE, KEY_WRITE, nullptr, &gkey, nullptr) == ERROR_SUCCESS) {
        std::wstring launcherPath = (engineDir / L"VP-Launcher.exe").wstring();
        RegSetSz(gkey, launcherPath.c_str(), L"GpuPreference=2;");
        RegCloseKey(gkey);
    }

    // Apply NVIDIA Driver Profile settings if nvapi64.dll is present (safe no-op on non-NVIDIA hosts)
    HMODULE nv = LoadLibraryW(L"nvapi64.dll");
    if (!nv) return;

    using FnQuery = void* (__cdecl*)(uint32_t);
    auto qi = reinterpret_cast<FnQuery>(GetProcAddress(nv, "nvapi_QueryInterface"));
    if (!qi) {
        FreeLibrary(nv);
        return;
    }

    using FnInit = int (__cdecl*)();
    using FnUnload = int (__cdecl*)();
    using FnCreateSess = int (__cdecl*)(void**);
    using FnSess = int (__cdecl*)(void*);
    using FnFindProf = int (__cdecl*)(void*, const wchar_t*, void**);
    using FnCreateProf = int (__cdecl*)(void*, void*, void**);
    using FnCreateApp = int (__cdecl*)(void*, void*, void*);
    using FnSetSetting = int (__cdecl*)(void*, void*, void*);

    auto nvInit = reinterpret_cast<FnInit>(qi(0x0150E828));
    auto nvUnload = reinterpret_cast<FnUnload>(qi(0xD22BDD7E));
    auto nvCreateSess = reinterpret_cast<FnCreateSess>(qi(0x0694D52E));
    auto nvDestroySess = reinterpret_cast<FnSess>(qi(0xDAD9CFF8));
    auto nvLoadSett = reinterpret_cast<FnSess>(qi(0x375DBD6B));
    auto nvSaveSett = reinterpret_cast<FnSess>(qi(0xFCBC7E14));
    auto nvFindProf = reinterpret_cast<FnFindProf>(qi(0x7E4A9A0B));
    auto nvCreateProf = reinterpret_cast<FnCreateProf>(qi(0xCC176068));
    auto nvCreateApp = reinterpret_cast<FnCreateApp>(qi(0x4347A9DE));
    auto nvSetSett = reinterpret_cast<FnSetSetting>(qi(0x577DD202));

    if (nvInit && nvCreateSess && nvLoadSett && nvSaveSett && nvFindProf && nvCreateProf && nvCreateApp && nvSetSett && nvInit() == 0) {
        void* sess = nullptr;
        if (nvCreateSess(&sess) == 0 && sess) {
            if (nvLoadSett(sess) == 0) {
                void* profHandle = nullptr;
                const wchar_t* profName = L"VPhantom Emulator";
                if (nvFindProf(sess, profName, &profHandle) != 0) {
                    std::vector<uint8_t> profBuf(4120, 0);
                    uint32_t ver = (1U << 16) | 4116U;
                    std::memcpy(profBuf.data(), &ver, sizeof(ver));
                    std::memcpy(profBuf.data() + 4, profName, (std::wcslen(profName) + 1) * sizeof(wchar_t));
                    nvCreateProf(sess, profBuf.data(), &profHandle);
                }
                if (profHandle) {
                    std::vector<uint8_t> appBuf(12296, 0);
                    uint32_t appVer = (1U << 16) | 12296U;
                    const wchar_t* exeName = L"vp-launcher.exe";
                    std::memcpy(appBuf.data(), &appVer, sizeof(appVer));
                    std::memcpy(appBuf.data() + 8, exeName, (std::wcslen(exeName) + 1) * sizeof(wchar_t));
                    nvCreateApp(sess, profHandle, appBuf.data());

                    auto setDword = [&](uint32_t sid, uint32_t val) {
                        std::vector<uint8_t> sb(12320, 0);
                        uint32_t sv = (1U << 16) | 12320U;
                        std::memcpy(sb.data(), &sv, sizeof(sv));
                        std::memcpy(sb.data() + 4100, &sid, sizeof(sid));
                        std::memcpy(sb.data() + 8220, &val, sizeof(val));
                        nvSetSett(sess, profHandle, sb.data());
                    };
                    setDword(0x10F9DC81, 0x00000011U); // Optimus High Performance
                    setDword(0x00A879CF, 0x08416747U); // VSync Force Off
                    setDword(0x1057EB71, 0x00000001U); // Power Management = Prefer Max Performance
                    setDword(0x208E55E3, 0x00000001U); // OpenGL Threaded Optimization = On
                    setDword(0x007BA09E, 0x00000001U); // Max Pre-Rendered Frames = 1
                    nvSaveSett(sess);
                }
            }
            if (nvDestroySess) nvDestroySess(sess);
        }
        if (nvUnload) nvUnload();
    }
    FreeLibrary(nv);
}

inline void GenerateVPhantomConf(
    const fs::path& confPath,
    const std::wstring& imageId,
    const std::wstring& userGuid,
    const std::wstring& installId,
    int ramMb,
    int cpus,
    bool createShortcut
) {
    std::wstring verMachId = NewGuidString();
    std::wstring androidId = NewHex16();
    std::wstring abiList = (imageId == L"Nougat32") ? L"x86,arm" : L"x86,x64,arm,arm64";

    SYSTEMTIME st{};
    GetLocalTime(&st);
    wchar_t dateBuf[32]{};
    swprintf_s(dateBuf, L"%02u/%02u/%04u", st.wDay, st.wMonth, st.wYear);

    MEMORYSTATUSEX ms{ sizeof(ms) };
    GlobalMemoryStatusEx(&ms);
    uint64_t totalRamMb = ms.ullTotalPhys / (1024ULL * 1024ULL);

    std::wostringstream ss;
    auto kv = [&](const std::wstring& k, const std::wstring& v) {
        ss << k << L"=\"" << v << L"\"\n";
    };

    kv(L"vph.vphantom_account_id", L"");
    kv(L"vph.vphantom_cdn_url", L"https://cdn3.vphantom.local");
    kv(L"vph.vphantom_cloud_url", L"https://cloud.vphantom.local");
    kv(L"vph.vphantom_cloud_url2", L"https://delegate.vphantom.local");
    kv(L"vph.vphantom_eb_url", L"https://eb.vphantom.local");
    kv(L"vph.campaign_hash", L"");
    kv(L"vph.campaign_name", L"");
    kv(L"vph.country", L"US");
    kv(L"vph.create_desktop_shortcuts", createShortcut ? L"1" : L"0");
    kv(L"vph.crosshair_onboarding_popup_shown", L"0");
    kv(L"vph.custom_cursor_enabled", L"1");
    kv(L"vph.custom_resolutions", L"");
    kv(L"vph.dns_server", L"8.8.8.8");
    kv(L"vph.dns_server2", L"10.0.2.3");
    kv(L"vph.enable_adb_access", L"0");
    kv(L"vph.enable_adb_remote_access", L"0");
    kv(L"vph.enable_android_ads_test_app", L"0");
    kv(L"vph.enable_bsx_app_shortcuts", L"0");
    kv(L"vph.enable_discord_integration", L"0");
    kv(L"vph.enable_esc_fullscreen", L"1");
    kv(L"vph.enable_esc_mousecursor", L"1");
    kv(L"vph.enable_gamepad_detection", L"1");
    kv(L"vph.enable_gamepad_vibration", L"1");
    kv(L"vph.enable_image_detection", L"0");
    kv(L"vph.enable_mem_dedup", L"0");
    kv(L"vph.enable_native_gamepad", L"2");
    kv(L"vph.enable_navigationbar", L"0");
    kv(L"vph.enable_programmatic_ads", L"0");
    kv(L"vph.enable_sigin_gamelaunch", L"0");
    kv(L"vph.enable_statusbar", L"1");
    kv(L"vph.enable_webengine_console_log", L"0");
    kv(L"vph.feature.android_ads_stats", L"0");
    kv(L"vph.feature.app_install_stats", L"0");
    kv(L"vph.feature.auto_upload_nowgg_moments", L"0");
    kv(L"vph.feature.auto_upload_nowgg_recording", L"0");
    kv(L"vph.feature.vphantomX", L"0");
    kv(L"vph.feature.creator_studio", L"0");
    kv(L"vph.feature.enable_debug_info", L"");
    kv(L"vph.feature.live_stream", L"0");
    kv(L"vph.feature.macros", L"0");
    kv(L"vph.feature.nowbux", L"0");
    kv(L"vph.feature.nowgg_cloud_upload_enabled", L"0");
    kv(L"vph.feature.nowgg_login_popup", L"0");
    kv(L"vph.feature.programmatic_ads", L"0");
    kv(L"vph.feature.quicklaunch", L"1");
    kv(L"vph.feature.rooting", L"0");
    kv(L"vph.feature.send_internal_notification_stats", L"0");
    kv(L"vph.feature.send_notification_stats", L"0");
    kv(L"vph.feature.send_nowbux_login_boot_stats", L"0");
    kv(L"vph.feature.send_offer_stats", L"0");
    kv(L"vph.feature.send_programmatic_ads_boot_stats", L"0");
    kv(L"vph.feature.send_programmatic_ads_click_stats", L"0");
    kv(L"vph.feature.send_programmatic_ads_fill_stats", L"0");
    kv(L"vph.feature.show_boot_banner_preference", L"0");
    kv(L"vph.feature.show_cloud_instance", L"0");
    kv(L"vph.feature.show_gp_ads", L"0");
    kv(L"vph.feature.show_moments", L"0");
    kv(L"vph.feature.show_programmatic_ads_preference", L"0");
    kv(L"vph.feature.show_quest_icon", L"0");
    kv(L"vph.feature.show_sdk_gp_popup", L"0");
    kv(L"vph.feature.usage_stats", L"0");
    kv(L"vph.guid", userGuid);
    kv(L"vph.host_user_agent", L"Windows NT 10.0; Win64; x64");
    kv(L"vph.install_date", dateBuf);
    kv(L"vph.install_id", installId);
    kv(L"vph.installed_images", imageId);
    kv(L"vph.launch_store_on_boot", L"0");
    kv(L"vph.locale", L"en-US");
    kv(L"vph.log_levels", L"*:E");
    kv(L"vph.machine_id", userGuid);
    kv(L"vph.mem_opt_mode", L"0");
    kv(L"vph.mem_pcd_enabled", L"0");
    kv(L"vph.mem_pcr_enabled", L"0");
    kv(L"vph.mem_pcr_pclimit", L"96");
    kv(L"vph.mem_swap_enabled", L"0");
    kv(L"vph.next_vm_id", L"1");
    kv(L"vph.prefer_dedicated_gpu", L"1");
    kv(L"vph.qt_renderer", L"Software");
    kv(L"vph.raw_incompatible_cpu", L"0");
    kv(L"vph.shared_folders", L"Documents,Pictures,InputMapper,BstSharedFolder");
    kv(L"vph.status.hypervisor", L"vbox");
    kv(L"vph.status.raw_mode", L"0");
    kv(L"vph.status.sse4_available", L"1");
    kv(L"vph.status.ssse3_available", L"1");
    kv(L"vph.system_ram", std::to_wstring(totalRamMb));
    kv(L"vph.usage_stats_interval", L"0");
    kv(L"vph.version_machine_id", verMachId);

    const std::wstring p = L"vph.instance." + imageId + L".";
    kv(p + L"abi_list", abiList);
    kv(p + L"adb_port", L"5555");
    kv(p + L"ads_app_activity", L"");
    kv(p + L"ads_app_package", L"");
    kv(p + L"ads_screen_width", L"0");
    kv(p + L"airplane_mode_active", L"0");
    kv(p + L"android_google_ad_id", L"");
    kv(p + L"android_id", androidId);
    kv(p + L"android_sound_while_tapping", L"1");
    kv(p + L"astc_decoding_mode", L"disabled");
    kv(p + L"autohide_notifications", L"0");
    kv(p + L"boot_duration", L"-1");
    kv(p + L"camera_backend", L"qt");
    kv(p + L"camera_device", L"Windows default");
    kv(p + L"cpus", std::to_wstring(cpus));
    kv(p + L"custom_resolution_selected", L"0");
    kv(p + L"device_carrier_code", L"se_310410");
    kv(p + L"device_country_code", L"840");
    kv(p + L"device_profile_code", L"optr");
    kv(p + L"display_name", L"VPhantom");
    kv(p + L"dpi", L"240");
    kv(p + L"eco_mode_max_fps", L"5");
    kv(p + L"enable_fps_display", L"0");
    kv(p + L"enable_fullscreen_all_apps", L"0");
    kv(p + L"enable_high_fps", L"1");
    kv(p + L"enable_notifications", L"1");
    kv(p + L"enable_root_access", L"0");
    kv(p + L"enable_vsync", L"0");
    kv(p + L"fb_height", L"900");
    kv(p + L"fb_width", L"1600");
    kv(p + L"first_boot", L"1");
    kv(p + L"game_controls_enabled", L"1");
    kv(p + L"graphics_engine", L"aga");
    kv(p + L"graphics_renderer", L"gl");
    kv(p + L"libc_mem_allocator", L"jem");
    kv(p + L"max_fps", L"240");
    kv(p + L"pin_to_top", L"0");
    kv(p + L"ram", std::to_wstring(ramMb));
    kv(p + L"show_sidebar", L"1");
    kv(p + L"split_ad_enabled", L"0");
    kv(p + L"status.ip_addr_prefix_len", L"24");
    kv(p + L"status.ip_gateway_addr", L"10.0.2.2");
    kv(p + L"status.ip_guest_addr", L"10.0.2.15");
    kv(p + L"status.session_id", L"0");
    kv(p + L"vulkan_supported", L"1");

    std::string utf8 = ToUtf8(ss.str());
    std::ofstream f(confPath, std::ios::binary | std::ios::trunc);
    f.write(utf8.data(), static_cast<std::streamsize>(utf8.size()));
}

inline void StopAndDeleteService(const wchar_t* serviceName) {
    SC_HANDLE scm = OpenSCManagerW(nullptr, nullptr, SC_MANAGER_ALL_ACCESS);
    if (!scm) return;
    SC_HANDLE svc = OpenServiceW(scm, serviceName, SERVICE_STOP | SERVICE_QUERY_STATUS | DELETE);
    if (svc) {
        SERVICE_STATUS status{};
        ControlService(svc, SERVICE_CONTROL_STOP, &status);
        for (int i = 0; i < 40; ++i) {
            if (!QueryServiceStatus(svc, &status) || status.dwCurrentState == SERVICE_STOPPED) break;
            Sleep(150);
        }
        DeleteService(svc);
        CloseServiceHandle(svc);
    }
    CloseServiceHandle(scm);
}

inline bool InstallAndStartDriver(const fs::path& sysPath, std::wstring& outErr) {
    std::error_code ec;
    if (!fs::exists(sysPath, ec)) {
        outErr = L"Kernel driver file " + sysPath.filename().wstring() + L" was not found.";
        return false;
    }

    StopAndDeleteService(L"VPhantomDrv");

    SC_HANDLE scm = OpenSCManagerW(nullptr, nullptr, SC_MANAGER_ALL_ACCESS);
    if (!scm) {
        outErr = L"Unable to open Service Control Manager (admin privileges required).";
        return false;
    }

    SC_HANDLE svc = CreateServiceW(
        scm,
        L"VPhantomDrv",
        L"VPhantom Hypervisor",
        SERVICE_ALL_ACCESS,
        SERVICE_KERNEL_DRIVER,
        SERVICE_AUTO_START,
        SERVICE_ERROR_NORMAL,
        sysPath.c_str(),
        nullptr, nullptr, nullptr, nullptr, nullptr
    );
    if (!svc && GetLastError() == ERROR_SERVICE_MARKED_FOR_DELETE) {
        Sleep(400);
        svc = CreateServiceW(
            scm,
            L"VPhantomDrv",
            L"VPhantom Hypervisor",
            SERVICE_ALL_ACCESS,
            SERVICE_KERNEL_DRIVER,
            SERVICE_AUTO_START,
            SERVICE_ERROR_NORMAL,
            sysPath.c_str(),
            nullptr, nullptr, nullptr, nullptr, nullptr
        );
    }
    if (!svc) {
        DWORD err = GetLastError();
        CloseServiceHandle(scm);
        outErr = L"Failed to create VPhantomDrv kernel service (Win32 error " + std::to_wstring(err) + L").";
        return false;
    }

    // Grant Authenticated Users permission to query, start, stop, pause/continue the hypervisor driver
    PSECURITY_DESCRIPTOR sd = nullptr;
    if (ConvertStringSecurityDescriptorToSecurityDescriptorW(
        L"D:(A;;CCLCSWRPWPDTLOCRRC;;;SY)(A;;CCDCLCSWRPWPDTLOCRSDRCWDWO;;;BA)(A;;CCLCSWRPWPDTLOCRRC;;;AU)",
        SDDL_REVISION_1, &sd, nullptr)) {
        SetServiceObjectSecurity(svc, DACL_SECURITY_INFORMATION, sd);
        LocalFree(sd);
    }

    BOOL started = StartServiceW(svc, 0, nullptr);
    DWORD startErr = started ? ERROR_SUCCESS : GetLastError();
    CloseServiceHandle(svc);
    CloseServiceHandle(scm);

    if (!started && startErr != ERROR_SERVICE_ALREADY_RUNNING) {
        outErr = L"Failed to start VPhantomDrv kernel driver (Win32 error " + std::to_wstring(startErr) + L").";
        return false;
    }
    return true;
}

inline void KillProcessesInsideRoot(const fs::path& installRoot) {
    std::wstring prefix = ToLower(TrimTrailingSlash(installRoot.wstring())) + L"\\";
    HANDLE snap = CreateToolhelp32Snapshot(TH32CS_SNAPPROCESS, 0);
    if (snap == INVALID_HANDLE_VALUE) return;

    DWORD selfPid = GetCurrentProcessId();
    PROCESSENTRY32W pe{ sizeof(pe) };
    if (Process32FirstW(snap, &pe)) {
        do {
            if (pe.th32ProcessID == selfPid || pe.th32ProcessID <= 4) continue;
            HANDLE proc = OpenProcess(PROCESS_QUERY_LIMITED_INFORMATION | PROCESS_TERMINATE, FALSE, pe.th32ProcessID);
            if (!proc) continue;
            wchar_t exeBuf[2048]{};
            DWORD len = 2048;
            if (QueryFullProcessImageNameW(proc, 0, exeBuf, &len)) {
                std::wstring low = ToLower(std::wstring(exeBuf, len));
                if (low.rfind(prefix, 0) == 0) {
                    TerminateProcess(proc, 0);
                    WaitForSingleObject(proc, 2000);
                }
            }
            CloseHandle(proc);
        } while (Process32NextW(snap, &pe));
    }
    CloseHandle(snap);
}

inline bool CreateShellShortcut(
    const fs::path& lnkPath,
    const std::wstring& targetExe,
    const std::wstring& args,
    const std::wstring& workDir,
    const std::wstring& iconPath,
    const std::wstring& description
) {
    std::error_code ec;
    fs::create_directories(lnkPath.parent_path(), ec);

    IShellLinkW* link = nullptr;
    if (FAILED(CoCreateInstance(CLSID_ShellLink, nullptr, CLSCTX_INPROC_SERVER, IID_PPV_ARGS(&link)))) {
        return false;
    }
    link->SetPath(targetExe.c_str());
    if (!args.empty()) link->SetArguments(args.c_str());
    link->SetWorkingDirectory(workDir.c_str());
    link->SetDescription(description.c_str());
    if (!iconPath.empty()) link->SetIconLocation(iconPath.c_str(), 0);

    IPersistFile* pf = nullptr;
    bool ok = false;
    if (SUCCEEDED(link->QueryInterface(IID_PPV_ARGS(&pf)))) {
        ok = SUCCEEDED(pf->Save(lnkPath.c_str(), TRUE));
        pf->Release();
    }
    link->Release();
    return ok;
}

inline void RemoveShortcutsForInstallRoot(const fs::path& installRoot) {
    std::wstring prefix = ToLower(TrimTrailingSlash(installRoot.wstring())) + L"\\";
    std::vector<fs::path> dirs;

    auto addKnown = [&](REFKNOWNFOLDERID id) {
        wchar_t* p = nullptr;
        if (SUCCEEDED(SHGetKnownFolderPath(id, 0, nullptr, &p)) && p) {
            dirs.emplace_back(p);
            CoTaskMemFree(p);
        }
    };
    addKnown(FOLDERID_Desktop);
    addKnown(FOLDERID_PublicDesktop);
    addKnown(FOLDERID_Programs);
    addKnown(FOLDERID_CommonPrograms);

    std::error_code ec;
    for (const auto& d : dirs) {
        for (const auto& entry : fs::recursive_directory_iterator(d, ec)) {
            if (!entry.is_regular_file(ec)) continue;
            if (_wcsicmp(entry.path().extension().c_str(), L".lnk") != 0) continue;

            IShellLinkW* link = nullptr;
            if (FAILED(CoCreateInstance(CLSID_ShellLink, nullptr, CLSCTX_INPROC_SERVER, IID_PPV_ARGS(&link)))) continue;
            IPersistFile* pf = nullptr;
            bool match = false;
            if (SUCCEEDED(link->QueryInterface(IID_PPV_ARGS(&pf)))) {
                if (SUCCEEDED(pf->Load(entry.path().c_str(), STGM_READ))) {
                    wchar_t target[MAX_PATH]{};
                    if (SUCCEEDED(link->GetPath(target, MAX_PATH, nullptr, 0))) {
                        std::wstring low = ToLower(target);
                        if (low.rfind(prefix, 0) == 0) match = true;
                    }
                }
                pf->Release();
            }
            link->Release();
            if (match) fs::remove(entry.path(), ec);
        }
        fs::remove_all(d / L"VPhantom", ec);
    }
}

inline void GrantUsersWriteAccess(const fs::path& dir) {
    std::wstring icacls = L"C:\\Windows\\System32\\icacls.exe";
    std::wstring args = L"\"" + TrimTrailingSlash(dir.wstring()) + L"\" /grant *S-1-5-32-545:(OI)(CI)F /T /Q";
    DWORD code = 0;
    RunProcessHidden(icacls, args, {}, &code);
}

inline void AddFirewallRules(const fs::path& engineDir) {
    std::wstring netsh = L"C:\\Windows\\System32\\netsh.exe";
    DWORD code = 0;
    RunProcessHidden(netsh, L"advfirewall firewall delete rule name=\"VPhantom Player\"", {}, &code);
    RunProcessHidden(netsh, L"advfirewall firewall add rule name=\"VPhantom Player\" dir=in action=allow program=\"" + (engineDir / L"VP-Launcher.exe").wstring() + L"\" enable=yes", {}, &code);
    RunProcessHidden(netsh, L"advfirewall firewall delete rule name=\"VPhantom Web\"", {}, &code);
    RunProcessHidden(netsh, L"advfirewall firewall add rule name=\"VPhantom Web\" dir=in action=allow program=\"" + (engineDir / L"VPhantomAppplayerWeb.exe").wstring() + L"\" enable=yes", {}, &code);
}

inline void DeleteFirewallRules() {
    std::wstring netsh = L"C:\\Windows\\System32\\netsh.exe";
    DWORD code = 0;
    RunProcessHidden(netsh, L"advfirewall firewall delete rule name=\"VPhantom Player\"", {}, &code);
    RunProcessHidden(netsh, L"advfirewall firewall delete rule name=\"VPhantom Web\"", {}, &code);
}

} // namespace vpsys
