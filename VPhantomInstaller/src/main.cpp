// src/main.cpp
// Sleek Compact Native Win32 + 60 FPS Double-Buffered GDI+ Installer & Uninstaller

#include <windows.h>
#include <dwmapi.h>
#include <mmsystem.h>
#include <shlobj.h>
#include <shlwapi.h>
#include <shellapi.h>
#include <objbase.h>

#ifndef min
#define VP_DEF_MINMAX
#define min(a,b) (((a) < (b)) ? (a) : (b))
#define max(a,b) (((a) > (b)) ? (a) : (b))
#endif
#include <gdiplus.h>
#ifdef VP_DEF_MINMAX
#undef min
#undef max
#undef VP_DEF_MINMAX
#endif

#include <algorithm>
#include <atomic>
#include <cmath>
#include <cstdint>
#include <cstring>
#include <cwctype>
#include <filesystem>
#include <fstream>
#include <memory>
#include <mutex>
#include <sstream>
#include <string>
#include <thread>
#include <vector>

#include "resource_ids.h"
#include "system_setup.h"

namespace fs = std::filesystem;

namespace {

constexpr UINT WM_APP_WORKER_EVENT = WM_APP + 101;

constexpr int kInstallLogicalW   = 660;
constexpr int kInstallLogicalH   = 400;
constexpr int kUninstallLogicalW = 520;
constexpr int kUninstallLogicalH = 300;

// 60fps sprite sheet parameters (cropped 240..840 x 320..740 -> 200x140 source @ 13 cols)
constexpr int kAnimCellW = 200;
constexpr int kAnimCellH = 140;
constexpr int kSplashCellLogicalW = 144;
constexpr int kSplashCellLogicalH = 100;
constexpr int kAnimCols  = 13;
constexpr int kAnimRows  = 12;
constexpr int kMasukFrames  = 156;
constexpr int kKeluarFrames = 144;
constexpr float kVideoFps   = 60.0f;

enum class ViewState {
    Splash,
    Setup,
    Progress,
    Done,
    Error,
    Uninstall
};

enum class SplashPhase {
    Masuk,
    Hold,
    Keluar,
    Finished
};

enum class HitId : int {
    None = 0,
    TitleDrag,
    BtnMin,
    BtnClose,
    BtnBrowse,
    ToggleShortcut,
    BtnInstall,
    BtnLaunch,
    BtnDoneClose,
    BtnRetry,
    BtnErrorClose,
    BtnConfirmUninstall,
    BtnCancelUninstall,
    Count
};

struct HitZone {
    HitId id = HitId::None;
    Gdiplus::RectF rect;
};

struct ImageEntry {
    std::wstring id;
    std::wstring label;
    std::wstring sourcePath;
    bool isArchive = false;
    bool isFromPackage = false;
    uint64_t sizeBytes = 0;
};

struct PackageEntry {
    std::wstring name;
    uint64_t offset = 0;
    uint64_t size = 0;
    uint64_t installedSize = 0;
};

// Runtime & State
HWND g_hwnd = nullptr;
std::wstring g_exePath;
std::wstring g_exeDir;
std::wstring g_sevenZrPath;
std::wstring g_stagingDir;
std::wstring g_installedDir;
std::wstring g_installedImage = L"Pie64";
std::wstring g_captureDir;
std::wstring g_verifyInstallDir;
std::wstring g_uninstallRoot;
std::wstring g_deferredCleanupRoot;
HANDLE g_pipeOut = INVALID_HANDLE_VALUE;
bool g_uninstallMode = false;
bool g_silentMode = false;
bool g_isUninstallFlow = false;
std::vector<ImageEntry> g_images;
std::vector<PackageEntry> g_pkgEntries;
std::atomic<bool> g_workerActive{false};
std::atomic<bool> g_workerFailed{false};
std::atomic<bool> g_cancelRequested{false};
std::atomic<bool> g_extractDone{false};
std::mutex g_stageMtx;

// Native GDI+ Assets, Caches & Animation State
ULONG_PTR g_gdipToken = 0;
std::unique_ptr<Gdiplus::Bitmap> g_bmpLogo;
std::unique_ptr<Gdiplus::Bitmap> g_bmpMasukSrc;
std::unique_ptr<Gdiplus::Bitmap> g_bmpKeluarSrc;

// Pre-baked offscreen caches (exact client pixel dimensions -> <0.1ms blit)
HDC g_bbDC = nullptr;
HBITMAP g_bbBmp = nullptr;
HGDIOBJ g_bbOld = nullptr;
int g_bbW = 0;
int g_bbH = 0;
float g_bbScale = 1.0f;
std::unique_ptr<Gdiplus::Graphics> g_bbGfx;
std::unique_ptr<Gdiplus::Bitmap> g_bmpBackdrop;
std::unique_ptr<Gdiplus::Bitmap> g_bmpLogoSm;
std::unique_ptr<Gdiplus::Bitmap> g_bmpLogoMd;
std::unique_ptr<Gdiplus::Bitmap> g_bmpMasukFast;
std::unique_ptr<Gdiplus::Bitmap> g_bmpKeluarFast;
int g_fastCellW = 0;
int g_fastCellH = 0;

struct FontCache {
    std::unique_ptr<Gdiplus::FontFamily> family;
    std::unique_ptr<Gdiplus::Font> title;      // 9.6pt Bold
    std::unique_ptr<Gdiplus::Font> headingSm;  // 9.2pt Bold
    std::unique_ptr<Gdiplus::Font> btnPrimary; // 7.9pt Bold
    std::unique_ptr<Gdiplus::Font> body;       // 7.6pt Regular
    std::unique_ptr<Gdiplus::Font> bodyBold;   // 7.5pt Bold
    std::unique_ptr<Gdiplus::Font> caption;    // 7.1pt Regular
};
FontCache g_fonts;

std::vector<HitZone> g_hitZones;
HitId g_hoverId = HitId::None;
HitId g_pressId = HitId::None;
bool g_trackingMouse = false;

ViewState g_view = ViewState::Splash;
SplashPhase g_splashPhase = SplashPhase::Masuk;

// VSync frame timing & smooth animation state
LARGE_INTEGER g_qpcFreq{};
LARGE_INTEGER g_qpcLast{};
bool g_animating = false;

float g_splashElapsed = 0.0f;
float g_hairlineOpacity = 1.0f;
float g_chromeAlpha = 0.0f;
float g_cardReveal = 0.0f;      // 0..1 slide-up & fade for active view
float g_knobAnim = 1.0f;        // 0..1 switch toggle knob position
float g_hoverAnim[static_cast<int>(HitId::Count)]{};
float g_pressAnim[static_cast<int>(HitId::Count)]{};
float g_extractTarget = 0.08f;
float g_extractDisplay = 0.08f;
float g_shimmerPos = 0.0f;
float g_spinnerDeg = 0.0f;
float g_checkDraw = 0.0f;       // 0..1 checkmark stroke draw animation

// View content
std::wstring g_installPath;
std::wstring g_freeSpaceStr;
double g_freeSpaceGb = 0.0;
bool g_createShortcut = true;

std::wstring g_progressTitle = L"Installing VPhantom";
std::wstring g_statusLabel   = L"Preparing files...";
int g_targetPct = 0;
float g_displayPct = 0.0f;

std::wstring g_doneTitle    = L"Installation complete";
std::wstring g_doneSubtitle;
std::wstring g_errorTitle   = L"Installation failed";
std::wstring g_errorText;

inline int GetLogicalW() { return g_uninstallMode ? kUninstallLogicalW : kInstallLogicalW; }
inline int GetLogicalH() { return g_uninstallMode ? kUninstallLogicalH : kInstallLogicalH; }

// Helpers
inline float EaseOutCubic(float t) {
    float u = 1.0f - std::clamp(t, 0.0f, 1.0f);
    return 1.0f - u * u * u;
}

inline BYTE LerpByte(BYTE a, BYTE b, float t) {
    float u = std::clamp(t, 0.0f, 1.0f);
    return static_cast<BYTE>(std::round(a + (b - a) * u));
}

inline Gdiplus::Color LerpColor(const Gdiplus::Color& a, const Gdiplus::Color& b, float t) {
    return Gdiplus::Color(
        LerpByte(a.GetA(), b.GetA(), t),
        LerpByte(a.GetR(), b.GetR(), t),
        LerpByte(a.GetG(), b.GetG(), t),
        LerpByte(a.GetB(), b.GetB(), t)
    );
}

std::wstring ToWide(const std::string& utf8) { return vpsys::ToWide(utf8); }
std::string ToUtf8(const std::wstring& wide) { return vpsys::ToUtf8(wide); }
std::wstring JsonEscape(const std::wstring& s) { return vpsys::JsonEscape(s); }

std::wstring ExtractJsonString(const std::wstring& json, const std::wstring& key) {
    std::wstring needle = L"\"" + key + L"\"";
    size_t pos = json.find(needle);
    if (pos == std::wstring::npos) return {};
    pos = json.find(L':', pos + needle.size());
    if (pos == std::wstring::npos) return {};
    pos = json.find(L'"', pos);
    if (pos == std::wstring::npos) return {};
    ++pos;
    std::wstring out;
    while (pos < json.size() && json[pos] != L'"') {
        if (json[pos] == L'\\' && pos + 1 < json.size()) {
            ++pos;
            switch (json[pos]) {
                case L'\\': out += L'\\'; break;
                case L'"':  out += L'"'; break;
                case L'n':  out += L'\n'; break;
                case L'r':  out += L'\r'; break;
                case L't':  out += L'\t'; break;
                default:    out += json[pos]; break;
            }
        } else {
            out += json[pos];
        }
        ++pos;
    }
    return out;
}

int ExtractJsonInt(const std::wstring& json, const std::wstring& key, int fallback) {
    std::wstring needle = L"\"" + key + L"\"";
    size_t pos = json.find(needle);
    if (pos == std::wstring::npos) return fallback;
    pos = json.find(L':', pos + needle.size());
    if (pos == std::wstring::npos) return fallback;
    while (pos < json.size() && (json[pos] == L':' || json[pos] == L' ')) ++pos;
    if (pos >= json.size()) return fallback;
    wchar_t* endPtr = nullptr;
    long v = std::wcstol(json.c_str() + pos, &endPtr, 10);
    return (endPtr != json.c_str() + pos) ? static_cast<int>(v) : fallback;
}

void PostJsonToUI(const std::wstring& json) {
    if (g_pipeOut != INVALID_HANDLE_VALUE) {
        std::string line = ToUtf8(json) + "\n";
        DWORD wrote = 0;
        WriteFile(g_pipeOut, line.data(), static_cast<DWORD>(line.size()), &wrote, nullptr);
        FlushFileBuffers(g_pipeOut);
        return;
    }
    if (!g_hwnd) return;
    auto* heapStr = new std::wstring(json);
    if (!PostMessageW(g_hwnd, WM_APP_WORKER_EVENT, 0, reinterpret_cast<LPARAM>(heapStr))) {
        delete heapStr;
    }
}

std::wstring GetSelfExePath() {
    std::vector<wchar_t> buf(4096, L'\0');
    DWORD n = GetModuleFileNameW(nullptr, buf.data(), static_cast<DWORD>(buf.size()));
    return std::wstring(buf.data(), n);
}

std::wstring GetExeDirectory() {
    return fs::path(GetSelfExePath()).parent_path().wstring();
}

std::unique_ptr<Gdiplus::Bitmap> LoadBitmapFromResource(UINT resId, bool fastBlitPARGB = false) {
    HRSRC hr = FindResourceW(nullptr, MAKEINTRESOURCEW(resId), RT_RCDATA);
    if (!hr) return nullptr;
    DWORD sz = SizeofResource(nullptr, hr);
    HGLOBAL hg = LoadResource(nullptr, hr);
    if (!hg || sz == 0) return nullptr;
    const BYTE* raw = static_cast<const BYTE*>(LockResource(hg));
    if (!raw) return nullptr;

    IStream* st = SHCreateMemStream(raw, sz);
    if (!st) return nullptr;
    std::unique_ptr<Gdiplus::Bitmap> bmp(Gdiplus::Bitmap::FromStream(st));
    st->Release();
    if (!bmp || bmp->GetLastStatus() != Gdiplus::Ok) return nullptr;

    if (fastBlitPARGB && bmp->GetPixelFormat() != PixelFormat32bppPARGB) {
        std::unique_ptr<Gdiplus::Bitmap> pargb(bmp->Clone(0, 0, bmp->GetWidth(), bmp->GetHeight(), PixelFormat32bppPARGB));
        if (pargb && pargb->GetLastStatus() == Gdiplus::Ok) return pargb;
    }
    return bmp;
}

bool WriteResourceToFile(UINT resId, const fs::path& dstPath) {
    HRSRC hr = FindResourceW(nullptr, MAKEINTRESOURCEW(resId), RT_RCDATA);
    if (!hr) return false;
    DWORD sz = SizeofResource(nullptr, hr);
    HGLOBAL hg = LoadResource(nullptr, hr);
    if (!hg) return false;
    const void* data = LockResource(hg);
    if (!data || sz == 0) return false;

    std::error_code ec;
    fs::create_directories(dstPath.parent_path(), ec);
    if (fs::exists(dstPath, ec) && fs::file_size(dstPath, ec) == sz) {
        return true;
    }

    HANDLE h = CreateFileW(dstPath.c_str(), GENERIC_WRITE, 0, nullptr, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, nullptr);
    if (h == INVALID_HANDLE_VALUE) return false;
    DWORD wrote = 0;
    BOOL ok = WriteFile(h, data, sz, &wrote, nullptr);
    CloseHandle(h);
    return ok && wrote == sz;
}

void EnsureRuntimeResources() {
    std::error_code ec;
    fs::path local7zr = fs::path(g_exeDir) / L"7zr.exe";
    if (fs::exists(local7zr, ec)) {
        g_sevenZrPath = local7zr.wstring();
        return;
    }
    fs::path rt7zr = fs::path(g_stagingDir) / L"_runtime" / L"7zr.exe";
    WriteResourceToFile(IDR_7ZR_EXE, rt7zr);
    g_sevenZrPath = rt7zr.wstring();
}

bool LoadEmbeddedPackageIndex() {
    g_pkgEntries.clear();
    HANDLE h = CreateFileW(g_exePath.c_str(), GENERIC_READ, FILE_SHARE_READ, nullptr, OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, nullptr);
    if (h == INVALID_HANDLE_VALUE) return false;

    LARGE_INTEGER fileSize{};
    if (!GetFileSizeEx(h, &fileSize) || fileSize.QuadPart < 24) {
        CloseHandle(h);
        return false;
    }

#pragma pack(push, 1)
    struct Footer {
        char magic[8];
        uint64_t tocOffset;
        uint32_t tocSize;
        char tail[4];
    } footer{};
#pragma pack(pop)

    LARGE_INTEGER seekPos{};
    seekPos.QuadPart = fileSize.QuadPart - static_cast<LONGLONG>(sizeof(footer));
    if (!SetFilePointerEx(h, seekPos, nullptr, FILE_BEGIN)) {
        CloseHandle(h);
        return false;
    }
    DWORD got = 0;
    if (!ReadFile(h, &footer, sizeof(footer), &got, nullptr) || got != sizeof(footer)) {
        CloseHandle(h);
        return false;
    }
    if (std::memcmp(footer.magic, "VPHPKG01", 8) != 0 || std::memcmp(footer.tail, "VPE!", 4) != 0) {
        CloseHandle(h);
        return false;
    }
    if (footer.tocSize == 0 || footer.tocSize > 4 * 1024 * 1024 ||
        footer.tocOffset + footer.tocSize > static_cast<uint64_t>(fileSize.QuadPart - sizeof(footer))) {
        CloseHandle(h);
        return false;
    }

    seekPos.QuadPart = static_cast<LONGLONG>(footer.tocOffset);
    if (!SetFilePointerEx(h, seekPos, nullptr, FILE_BEGIN)) {
        CloseHandle(h);
        return false;
    }
    std::string tocData(footer.tocSize, '\0');
    if (!ReadFile(h, tocData.data(), footer.tocSize, &got, nullptr) || got != footer.tocSize) {
        CloseHandle(h);
        return false;
    }
    CloseHandle(h);

    std::istringstream ss(tocData);
    std::string line;
    while (std::getline(ss, line)) {
        if (!line.empty() && line.back() == '\r') line.pop_back();
        if (line.empty()) continue;
        size_t p1 = line.find('|');
        size_t p2 = line.find('|', p1 == std::string::npos ? p1 : p1 + 1);
        size_t p3 = line.find('|', p2 == std::string::npos ? p2 : p2 + 1);
        if (p1 == std::string::npos || p2 == std::string::npos || p3 == std::string::npos) continue;

        PackageEntry pe;
        pe.name = ToWide(line.substr(0, p1));
        pe.offset = std::strtoull(line.substr(p1 + 1, p2 - p1 - 1).c_str(), nullptr, 10);
        pe.size = std::strtoull(line.substr(p2 + 1, p3 - p2 - 1).c_str(), nullptr, 10);
        pe.installedSize = std::strtoull(line.substr(p3 + 1).c_str(), nullptr, 10);
        g_pkgEntries.push_back(std::move(pe));
    }
    return !g_pkgEntries.empty();
}

const PackageEntry* FindPackageEntry(const std::wstring& pkgName) {
    for (const auto& e : g_pkgEntries) {
        if (_wcsicmp(e.name.c_str(), pkgName.c_str()) == 0) return &e;
    }
    return nullptr;
}

bool ExtractPackageSliceToFile(const PackageEntry& pe, const fs::path& outPath) {
    std::error_code ec;
    fs::create_directories(outPath.parent_path(), ec);

    HANDLE src = CreateFileW(g_exePath.c_str(), GENERIC_READ, FILE_SHARE_READ, nullptr, OPEN_EXISTING, FILE_FLAG_SEQUENTIAL_SCAN, nullptr);
    if (src == INVALID_HANDLE_VALUE) return false;

    LARGE_INTEGER seekPos{};
    seekPos.QuadPart = static_cast<LONGLONG>(pe.offset);
    if (!SetFilePointerEx(src, seekPos, nullptr, FILE_BEGIN)) {
        CloseHandle(src);
        return false;
    }

    HANDLE dst = CreateFileW(outPath.c_str(), GENERIC_WRITE, 0, nullptr, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, nullptr);
    if (dst == INVALID_HANDLE_VALUE) {
        CloseHandle(src);
        return false;
    }

    constexpr size_t kBufSize = 4 * 1024 * 1024;
    std::vector<char> buf(kBufSize);
    uint64_t remaining = pe.size;
    bool ok = true;
    while (remaining > 0) {
        if (g_cancelRequested.load()) { ok = false; break; }
        DWORD chunk = static_cast<DWORD>(remaining > kBufSize ? kBufSize : remaining);
        DWORD got = 0;
        if (!ReadFile(src, buf.data(), chunk, &got, nullptr) || got == 0) { ok = false; break; }
        DWORD wrote = 0;
        if (!WriteFile(dst, buf.data(), got, &wrote, nullptr) || wrote != got) { ok = false; break; }
        remaining -= got;
    }

    CloseHandle(dst);
    CloseHandle(src);
    if (!ok) fs::remove(outPath, ec);
    return ok;
}

std::wstring GetDefaultInstallPath() {
    wchar_t* localApp = nullptr;
    std::wstring base = L"C:\\VPhantom";
    if (SUCCEEDED(SHGetKnownFolderPath(FOLDERID_LocalAppData, 0, nullptr, &localApp)) && localApp) {
        base = std::wstring(localApp) + L"\\Programs\\VPhantom";
        CoTaskMemFree(localApp);
    }
    return base;
}

std::wstring GetStagingDirectory() {
    wchar_t* localApp = nullptr;
    std::wstring base = g_exeDir + L"\\_staging";
    if (SUCCEEDED(SHGetKnownFolderPath(FOLDERID_LocalAppData, 0, nullptr, &localApp)) && localApp) {
        base = std::wstring(localApp) + L"\\VPhantom\\Staging";
        CoTaskMemFree(localApp);
    }
    return base;
}

double GetFreeSpaceGb(const std::wstring& targetPath) {
    std::wstring probe = targetPath;
    std::error_code ec;
    while (!probe.empty() && !fs::exists(probe, ec)) {
        auto parent = fs::path(probe).parent_path().wstring();
        if (parent == probe) break;
        probe = parent;
    }
    if (probe.empty()) probe = L"C:\\";
    ULARGE_INTEGER avail{};
    if (GetDiskFreeSpaceExW(probe.c_str(), &avail, nullptr, nullptr)) {
        return static_cast<double>(avail.QuadPart) / (1024.0 * 1024.0 * 1024.0);
    }
    return 0.0;
}

std::wstring FormatGb(double gb) {
    wchar_t buf[64]{};
    swprintf_s(buf, L"%.1f GB", gb);
    return buf;
}

uint64_t FolderSizeBytes(const fs::path& dir) {
    std::error_code ec;
    uint64_t total = 0;
    for (const auto& entry : fs::recursive_directory_iterator(dir, ec)) {
        if (entry.is_regular_file(ec)) {
            total += entry.file_size(ec);
        }
    }
    return total;
}

void ScanAvailableImages() {
    g_images.clear();
    fs::path projDir = fs::path(g_exeDir).parent_path();
    fs::path rootDir = projDir.parent_path();

    std::vector<fs::path> imageDirs = {
        fs::path(g_exeDir) / L"Images",
        projDir / L"Images",
        rootDir / L"Extracted VPhantom" / L"Images"
    };

    const std::wstring id = L"Pie64";
    std::error_code ec;

    if (const PackageEntry* pe = FindPackageEntry(L"Images/" + id + L".7z")) {
        ImageEntry e;
        e.id = id;
        e.label = L"Android 9 (Pie64)";
        e.sourcePath = pe->name;
        e.isArchive = true;
        e.isFromPackage = true;
        e.sizeBytes = pe->installedSize > 0 ? pe->installedSize : pe->size;
        g_images.push_back(std::move(e));
        return;
    }

    for (const auto& base : imageDirs) {
        fs::path cand = base / id;
        if (fs::is_directory(cand, ec) && fs::exists(cand / L"Root.vhd", ec)) {
            ImageEntry e;
            e.id = id;
            e.label = L"Android 9 (Pie64)";
            e.sourcePath = cand.wstring();
            e.isArchive = false;
            e.sizeBytes = FolderSizeBytes(cand);
            g_images.push_back(std::move(e));
            return;
        }
    }

    ImageEntry fallback;
    fallback.id = L"Pie64";
    fallback.label = L"Android 9 (Pie64)";
    fallback.sizeBytes = 2149067602ULL;
    g_images.push_back(std::move(fallback));
}

bool RunHiddenProcess(const std::wstring& exePath, const std::wstring& args, DWORD* outExitCode = nullptr) {
    std::wstring cmd = L"\"" + exePath + L"\" " + args;
    std::vector<wchar_t> cmdBuf(cmd.begin(), cmd.end());
    cmdBuf.push_back(L'\0');

    STARTUPINFOW si{};
    si.cb = sizeof(si);
    si.dwFlags = STARTF_USESHOWWINDOW;
    si.wShowWindow = SW_HIDE;

    PROCESS_INFORMATION pi{};
    if (!CreateProcessW(nullptr, cmdBuf.data(), nullptr, nullptr, FALSE, CREATE_NO_WINDOW, nullptr, nullptr, &si, &pi)) {
        return false;
    }

    while (WaitForSingleObject(pi.hProcess, 50) == WAIT_TIMEOUT) {
        if (g_cancelRequested.load()) {
            TerminateProcess(pi.hProcess, 1);
            break;
        }
    }
    DWORD exitCode = 1;
    GetExitCodeProcess(pi.hProcess, &exitCode);
    CloseHandle(pi.hThread);
    CloseHandle(pi.hProcess);
    if (outExitCode) *outExitCode = exitCode;
    return !g_cancelRequested.load() && exitCode == 0;
}

bool ExtractArchiveWith7zr(const std::wstring& archivePath, const std::wstring& destDir) {
    fs::path sevenZr = g_sevenZrPath.empty() ? (fs::path(g_exeDir) / L"7zr.exe") : fs::path(g_sevenZrPath);
    std::error_code ec;
    fs::create_directories(destDir, ec);
    if (!fs::exists(sevenZr, ec) || !fs::exists(archivePath, ec)) return false;

    std::wstring args = L"x -y -aoa \"-o" + destDir + L"\" \"" + archivePath + L"\"";
    DWORD code = 1;
    return RunHiddenProcess(sevenZr.wstring(), args, &code);
}

void CopyDirectoryWithProgress(
    const fs::path& src,
    const fs::path& dst,
    int pctStart,
    int pctEnd,
    const std::wstring& stageLabel
) {
    std::error_code ec;
    fs::create_directories(dst, ec);
    std::vector<fs::directory_entry> files;
    uint64_t totalBytes = 0;

    for (const auto& entry : fs::recursive_directory_iterator(src, ec)) {
        if (entry.is_directory(ec)) {
            fs::create_directories(dst / fs::relative(entry.path(), src, ec), ec);
        } else if (entry.is_regular_file(ec)) {
            files.push_back(entry);
            totalBytes += entry.file_size(ec);
        }
    }
    if (totalBytes == 0) totalBytes = 1;

    uint64_t copiedBytes = 0;
    int lastReportedPct = -1;
    for (const auto& entry : files) {
        if (g_cancelRequested.load()) return;
        fs::path rel = fs::relative(entry.path(), src, ec);
        fs::path outFile = dst / rel;
        fs::create_directories(outFile.parent_path(), ec);
        fs::copy_file(entry.path(), outFile, fs::copy_options::overwrite_existing, ec);
        copiedBytes += entry.file_size(ec);

        int pct = pctStart + static_cast<int>((static_cast<double>(copiedBytes) / totalBytes) * (pctEnd - pctStart));
        if (pct != lastReportedPct) {
            lastReportedPct = pct;
            PostJsonToUI(
                L"{\"event\":\"install_progress\",\"percent\":" + std::to_wstring(pct) +
                L",\"label\":\"" + JsonEscape(stageLabel) + L"\"}"
            );
        }
    }
}

void GenerateVphnFromTemplate(const fs::path& templatePath, const fs::path& outVphn, const fs::path& vdesDll, int ramMb) {
    std::ifstream in(templatePath, std::ios::binary);
    if (!in) return;
    std::ostringstream ss;
    ss << in.rdbuf();
    std::string content = ss.str();

    auto replaceAll = [&](const std::string& key, const std::string& val) {
        size_t pos = 0;
        while ((pos = content.find(key, pos)) != std::string::npos) {
            content.replace(pos, key.size(), val);
            pos += val.size();
        }
    };
    replaceAll("@@VPH_VM_MEMORY_SIZE@@", std::to_string(ramMb));
    replaceAll("@@VP_VDES_SERVICE_DLL_PATH@@", ToUtf8(vdesDll.wstring()));

    std::ofstream out(outVphn, std::ios::binary | std::ios::trunc);
    out.write(content.data(), static_cast<std::streamsize>(content.size()));
}

void InvalidateStaleStagingCache() {
    if (g_stagingDir.empty() || g_pkgEntries.empty()) return;
    std::wstring stamp;
    for (const auto& e : g_pkgEntries) {
        stamp += e.name + L"=" + std::to_wstring(e.size) + L";";
    }
    std::error_code ec;
    fs::create_directories(g_stagingDir, ec);
    fs::path stampPath = fs::path(g_stagingDir) / L".pkg_stamp";
    std::string curStamp;
    if (fs::exists(stampPath, ec)) {
        std::ifstream in(stampPath, std::ios::binary);
        std::ostringstream ss;
        ss << in.rdbuf();
        curStamp = ss.str();
    }
    std::string targetStamp = ToUtf8(stamp);
    if (curStamp == targetStamp) return;

    for (const wchar_t* sub : { L"ProgramFiles", L"ProgramData", L"CommonInstallUtils", L"Images", L"_pkg" }) {
        fs::remove_all(fs::path(g_stagingDir) / sub, ec);
    }
    std::ofstream out(stampPath, std::ios::binary | std::ios::trunc);
    out.write(targetStamp.data(), static_cast<std::streamsize>(targetStamp.size()));
}

void RunStagingWorker() {
    std::lock_guard<std::mutex> lk(g_stageMtx);
    std::error_code ec;
    InvalidateStaleStagingCache();
    fs::create_directories(g_stagingDir, ec);
    fs::path pkgTmpDir = fs::path(g_stagingDir) / L"_pkg";

    struct StageJob { std::wstring zipName; std::wstring subDir; int pct; std::wstring label; };
    std::vector<StageJob> jobs = {
        { L"CommonInstallUtils.zip", L"CommonInstallUtils", 24, L"Extracting runtime helpers..." },
        { L"PD.zip",                 L"ProgramData",        45, L"Preparing configuration..." },
        { L"PF.zip",                 L"ProgramFiles",       96, L"Extracting VPhantom engine..." }
    };

    for (const auto& j : jobs) {
        if (g_cancelRequested.load()) break;
        PostJsonToUI(
            L"{\"event\":\"extract_progress\",\"percent\":" + std::to_wstring(std::max(10, j.pct / 2)) +
            L",\"label\":\"" + JsonEscape(j.label) + L"\"}"
        );
        fs::path dstStage = fs::path(g_stagingDir) / j.subDir;
        if (!fs::is_directory(dstStage, ec)) {
            fs::path zp = fs::path(g_exeDir) / j.zipName;
            bool stagedTemp = false;
            if (!fs::exists(zp, ec)) {
                if (const PackageEntry* pe = FindPackageEntry(j.zipName)) {
                    zp = pkgTmpDir / j.zipName;
                    stagedTemp = ExtractPackageSliceToFile(*pe, zp);
                }
            }
            if (fs::exists(zp, ec)) {
                ExtractArchiveWith7zr(zp.wstring(), dstStage.wstring());
                if (stagedTemp) fs::remove(zp, ec);
            }
        }
        PostJsonToUI(
            L"{\"event\":\"extract_progress\",\"percent\":" + std::to_wstring(j.pct) +
            L",\"label\":\"" + JsonEscape(j.label) + L"\"}"
        );
    }

    PostJsonToUI(L"{\"event\":\"extract_done\"}");
}

void RunInstallWorker(
    const std::wstring& targetPath,
    const std::wstring& imageId,
    bool createShortcut,
    const std::wstring& explicitSrc = {},
    bool explicitArchive = false,
    bool explicitFromPkg = false
) {
    g_workerActive.store(true);
    g_workerFailed.store(false);
    CoInitializeEx(nullptr, COINIT_APARTMENTTHREADED);

    std::error_code ec;
    fs::path installRoot(vpsys::TrimTrailingSlash(targetPath));
    fs::path engineDst = installRoot / L"Engine";
    fs::path dataDst = installRoot / L"Data";

    auto failInstall = [&](const std::wstring& errMsg) {
        g_workerFailed.store(true);
        PostJsonToUI(L"{\"event\":\"install_error\",\"message\":\"" + JsonEscape(errMsg) + L"\"}");
        CoUninitialize();
        g_workerActive.store(false);
    };

    PostJsonToUI(L"{\"event\":\"install_progress\",\"percent\":4,\"label\":\"Preparing target folder...\"}");
    vpsys::KillProcessesInsideRoot(installRoot);
    if (IsUserAnAdmin()) {
        vpsys::StopAndDeleteService(L"VPhantomDrv");
    }

    fs::create_directories(engineDst, ec);
    fs::create_directories(dataDst, ec);
    fs::create_directories(dataDst / L"Dumps", ec);
    fs::create_directories(dataDst / L"Logs", ec);
    fs::create_directories(dataDst / L"Engine" / L"UserData" / L"SharedFolder", ec);

    fs::path projDir = fs::path(g_exeDir).parent_path();
    fs::path stagedPF = fs::path(g_stagingDir) / L"ProgramFiles";
    fs::path stagedPD = fs::path(g_stagingDir) / L"ProgramData";
    fs::path stagedCU = fs::path(g_stagingDir) / L"CommonInstallUtils";
    {
        std::lock_guard<std::mutex> lk(g_stageMtx);
        InvalidateStaleStagingCache();
        auto ensureStage = [&](const wchar_t* zipName, const fs::path& dstStage, int pct, const std::wstring& lbl) {
            if (fs::is_directory(dstStage, ec)) return;
            if (const PackageEntry* pe = FindPackageEntry(zipName)) {
                PostJsonToUI(L"{\"event\":\"install_progress\",\"percent\":" + std::to_wstring(pct) + L",\"label\":\"" + JsonEscape(lbl) + L"\"}");
                fs::path tmpZip = fs::path(g_stagingDir) / L"_pkg" / zipName;
                if (ExtractPackageSliceToFile(*pe, tmpZip)) {
                    ExtractArchiveWith7zr(tmpZip.wstring(), dstStage.wstring());
                    fs::remove(tmpZip, ec);
                }
            }
        };
        if (!fs::is_directory(stagedPF, ec) && !fs::is_directory(projDir / L"ProgramFiles", ec)) {
            ensureStage(L"CommonInstallUtils.zip", stagedCU, 8,  L"Extracting runtime helpers...");
            ensureStage(L"PD.zip",                 stagedPD, 12, L"Extracting configuration...");
            ensureStage(L"PF.zip",                 stagedPF, 16, L"Extracting VPhantom engine...");
        }
    }

    fs::path srcPF = fs::is_directory(stagedPF, ec) ? stagedPF : (projDir / L"ProgramFiles");
    fs::path srcPD = fs::is_directory(stagedPD, ec) ? stagedPD : (projDir / L"ProgramData");
    fs::path srcCU = fs::is_directory(stagedCU, ec) ? stagedCU : (projDir / L"CommonInstallUtils");

    if (fs::is_directory(srcCU, ec)) {
        CopyDirectoryWithProgress(srcCU, engineDst, 18, 24, L"Installing runtime helpers...");
    }
    if (!g_cancelRequested.load() && fs::is_directory(srcPF, ec)) {
        CopyDirectoryWithProgress(srcPF, engineDst, 24, 48, L"Deploying VPhantom engine...");
    }
    if (!g_cancelRequested.load() && fs::is_directory(srcPD, ec)) {
        CopyDirectoryWithProgress(srcPD, dataDst, 48, 56, L"Writing client assets...");
    }
    if (g_cancelRequested.load()) { failInstall(L"Installation cancelled."); return; }

    vpsys::DeployAstcDecoderLib(engineDst);
    vpsys::WriteStubExecutable(g_exePath, engineDst / L"VPhantomUninstaller.exe");
    vpsys::PatchOemCfg(dataDst / L"Engine" / L"Oem.cfg");
    if (g_cancelRequested.load()) { failInstall(L"Installation cancelled."); return; }

    ImageEntry selected;
    for (const auto& img : g_images) {
        if (img.id == imageId) { selected = img; break; }
    }
    if (selected.id.empty() && !explicitSrc.empty()) {
        selected.id = imageId.empty() ? L"Pie64" : imageId;
        selected.label = L"Android 9 (Pie64)";
        selected.sourcePath = explicitSrc;
        selected.isArchive = explicitArchive;
        selected.isFromPackage = explicitFromPkg;
    } else if (selected.id.empty() && !g_images.empty()) {
        selected = g_images[0];
    }
    if (selected.id.empty()) {
        selected.id = L"Pie64";
        selected.label = L"Android 9 (Pie64)";
    }

    fs::path imgDst = dataDst / L"Engine" / selected.id;
    fs::create_directories(imgDst, ec);
    if (!selected.sourcePath.empty()) {
        if (selected.isFromPackage) {
            if (const PackageEntry* pe = FindPackageEntry(selected.sourcePath)) {
                PostJsonToUI(L"{\"event\":\"install_progress\",\"percent\":66,\"label\":\"Extracting Android 9 image...\"}");
                fs::path tmpArc = fs::path(g_stagingDir) / L"_pkg" / (selected.id + L".7z");
                if (ExtractPackageSliceToFile(*pe, tmpArc)) {
                    PostJsonToUI(L"{\"event\":\"install_progress\",\"percent\":74,\"label\":\"Unpacking Android 9 runtime...\"}");
                    ExtractArchiveWith7zr(tmpArc.wstring(), imgDst.wstring());
                    fs::remove(tmpArc, ec);
                }
            }
        } else if (selected.isArchive) {
            PostJsonToUI(L"{\"event\":\"install_progress\",\"percent\":70,\"label\":\"Unpacking Android 9 runtime...\"}");
            ExtractArchiveWith7zr(selected.sourcePath, imgDst.wstring());
        } else {
            CopyDirectoryWithProgress(selected.sourcePath, imgDst, 64, 82, L"Deploying Android 9 runtime...");
        }
    }
    if (g_cancelRequested.load()) { failInstall(L"Installation cancelled."); return; }

    if (!fs::exists(imgDst / L"Root.vhd", ec) || !fs::exists(imgDst / L"Data.vhdx", ec)) {
        failInstall(L"Failed to extract Android image (" + selected.id + L"). Please check free disk space.");
        return;
    }

    PostJsonToUI(L"{\"event\":\"install_progress\",\"percent\":84,\"label\":\"Configuring VM & presets...\"}");
    fs::copy_file(imgDst / L"Data.vhdx", imgDst / L"Data_orig.vhdx", fs::copy_options::overwrite_existing, ec);

    MEMORYSTATUSEX mem{ sizeof(mem) };
    GlobalMemoryStatusEx(&mem);
    uint64_t totalRamMb = mem.ullTotalPhys / (1024ULL * 1024ULL);
    int vmRamMb = (totalRamMb >= 10240) ? 4096 : 2048;
    SYSTEM_INFO sysInfo{};
    GetSystemInfo(&sysInfo);
    int vmCpus = (sysInfo.dwNumberOfProcessors >= 8) ? 4 : 2;

    fs::path tplVphn = imgDst / L"Android.vphn.in";
    fs::path outVphn = imgDst / (selected.id + L".vphn");
    if (fs::exists(tplVphn, ec)) {
        GenerateVphnFromTemplate(tplVphn, outVphn, engineDst / L"VP-Vdes-Service.dll", vmRamMb);
    }

    fs::path mgrDir = dataDst / L"Engine" / L"Manager";
    fs::path tplGlobal = mgrDir / L"VphnGlobal.xml.in";
    fs::copy_file(tplGlobal, mgrDir / L"VphnGlobal.xml", fs::copy_options::overwrite_existing, ec);

    std::wstring userGuid = vpsys::RegReadString(HKEY_LOCAL_MACHINE, L"SOFTWARE\\VPhantomInstaller", L"GUID");
    if (userGuid.empty()) userGuid = vpsys::NewGuidString();
    std::wstring installId = vpsys::NewGuidString();
    vpsys::GenerateVPhantomConf(dataDst / L"vphantom.conf", selected.id, userGuid, installId, vmRamMb, vmCpus, createShortcut);

    if (IsUserAnAdmin()) {
        PostJsonToUI(L"{\"event\":\"install_progress\",\"percent\":88,\"label\":\"Installing hypervisor driver...\"}");
        vpsys::GrantUsersWriteAccess(dataDst);

        uint64_t totalInstalledBytes = FolderSizeBytes(installRoot);
        if (!vpsys::WriteVPhantomRegistry(installRoot, engineDst, dataDst, userGuid, totalInstalledBytes)) {
            failInstall(L"Failed to write VPhantom system registry keys.");
            return;
        }

        std::wstring drvErr;
        if (!vpsys::InstallAndStartDriver(engineDst / L"BstkDrv_nxt.sys", drvErr)) {
            failInstall(drvErr);
            return;
        }

        PostJsonToUI(L"{\"event\":\"install_progress\",\"percent\":93,\"label\":\"Registering COM & Android VM...\"}");
        DWORD code = 0;
        vpsys::RunProcessHidden((engineDst / L"VP-ComRegistrar.exe").wstring(), L"-unreg", engineDst.wstring(), &code);
        if (!vpsys::RunProcessHidden((engineDst / L"VP-ComRegistrar.exe").wstring(), L"-reg", engineDst.wstring(), &code) || code != 0) {
            failInstall(L"VP-ComRegistrar failed to register emulator COM interfaces.");
            return;
        }

        vpsys::RunProcessHidden((engineDst / L"VphnVMMgr.exe").wstring(),
            L"internalcommands sethduuid \"" + (imgDst / L"Data_orig.vhdx").wstring() + L"\"", engineDst.wstring(), &code);

        if (!vpsys::RunProcessHidden((engineDst / L"VphnVMMgr.exe").wstring(),
            L"registervm \"" + outVphn.wstring() + L"\"", engineDst.wstring(), &code) || code != 0) {
            failInstall(L"Failed to register Android VM (" + selected.id + L") with hypervisor service.");
            return;
        }

        vpsys::RunProcessHidden((engineDst / L"VP-ForceGPU.exe").wstring(),
            L"1 \"" + engineDst.wstring() + L"\"", engineDst.wstring(), &code);
        vpsys::ConfigureGpuPerformanceProfile(engineDst);
        vpsys::AddFirewallRules(engineDst);
    } else {
        vpsys::ConfigureGpuPerformanceProfile(engineDst);
    }

    PostJsonToUI(L"{\"event\":\"install_progress\",\"percent\":97,\"label\":\"Creating shortcuts...\"}");
    fs::path playerExe = engineDst / L"VP-Launcher.exe";
    fs::path iconPath = engineDst / L"VPhantomApp.ico";
    if (!fs::exists(iconPath, ec)) iconPath = dataDst / L"Client" / L"Assets" / L"VPhantomApp.ico";
    std::wstring launchArgs = L"--instance " + selected.id;

    wchar_t* progPath = nullptr;
    if (SUCCEEDED(SHGetKnownFolderPath(IsUserAnAdmin() ? FOLDERID_CommonPrograms : FOLDERID_Programs, 0, nullptr, &progPath)) && progPath) {
        fs::path smDir = fs::path(progPath) / L"VPhantom";
        CoTaskMemFree(progPath);
        vpsys::CreateShellShortcut(smDir / L"VPhantom.lnk", playerExe.wstring(), launchArgs, engineDst.wstring(), iconPath.wstring(), L"VPhantom Android Emulator");
        vpsys::CreateShellShortcut(smDir / L"Uninstall VPhantom.lnk", (engineDst / L"VPhantomUninstaller.exe").wstring(), L"--uninstall", engineDst.wstring(), iconPath.wstring(), L"Uninstall VPhantom");
    }

    if (createShortcut) {
        wchar_t* desktopPath = nullptr;
        if (SUCCEEDED(SHGetKnownFolderPath(FOLDERID_Desktop, 0, nullptr, &desktopPath)) && desktopPath) {
            fs::path lnk = fs::path(desktopPath) / L"VPhantom.lnk";
            CoTaskMemFree(desktopPath);
            vpsys::CreateShellShortcut(lnk, playerExe.wstring(), launchArgs, engineDst.wstring(), iconPath.wstring(), L"VPhantom Android Emulator");
        }
    }

    std::ofstream manifest(installRoot / L"vphantom-install.json", std::ios::trunc);
    manifest << "{\n"
             << "  \"product\": \"VPhantom\",\n"
             << "  \"version\": \"1.0.0\",\n"
             << "  \"image\": \"" << ToUtf8(selected.id) << "\",\n"
             << "  \"engineDir\": \"" << ToUtf8(JsonEscape(engineDst.wstring())) << "\",\n"
             << "  \"dataDir\": \"" << ToUtf8(JsonEscape(dataDst.wstring())) << "\"\n"
             << "}\n";

    g_installedDir = installRoot.wstring();
    g_installedImage = selected.id;
    PostJsonToUI(L"{\"event\":\"install_progress\",\"percent\":100,\"label\":\"Installation complete\"}");
    PostJsonToUI(L"{\"event\":\"install_done\",\"path\":\"" + JsonEscape(g_installedDir) + L"\",\"image\":\"" + JsonEscape(selected.id) + L"\"}");

    CoUninitialize();
    g_workerActive.store(false);
}

void RunUninstallWorker(const fs::path& installRoot) {
    g_workerActive.store(true);
    g_workerFailed.store(false);
    CoInitializeEx(nullptr, COINIT_APARTMENTTHREADED);
    std::error_code ec;

    fs::path engineDir = installRoot / L"Engine";
    PostJsonToUI(L"{\"event\":\"install_progress\",\"percent\":15,\"label\":\"Stopping VPhantom processes...\"}");
    vpsys::KillProcessesInsideRoot(installRoot);

    if (fs::exists(engineDir / L"VP-ComRegistrar.exe", ec)) {
        PostJsonToUI(L"{\"event\":\"install_progress\",\"percent\":32,\"label\":\"Unregistering COM components...\"}");
        DWORD code = 0;
        vpsys::RunProcessHidden((engineDir / L"VP-ComRegistrar.exe").wstring(), L"-unreg", engineDir.wstring(), &code);
    }

    PostJsonToUI(L"{\"event\":\"install_progress\",\"percent\":50,\"label\":\"Removing driver service...\"}");
    vpsys::StopAndDeleteService(L"VPhantomDrv");
    vpsys::DeleteFirewallRules();

    PostJsonToUI(L"{\"event\":\"install_progress\",\"percent\":68,\"label\":\"Cleaning shortcuts & registry...\"}");
    vpsys::RemoveShortcutsForInstallRoot(installRoot);

    RegDeleteTreeW(HKEY_LOCAL_MACHINE, L"SOFTWARE\\VPhantom");
    RegDeleteTreeW(HKEY_CURRENT_USER, L"SOFTWARE\\VPhantom");
    RegDeleteTreeW(HKEY_LOCAL_MACHINE, L"SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Uninstall\\VPhantom");

    PostJsonToUI(L"{\"event\":\"install_progress\",\"percent\":85,\"label\":\"Removing files...\"}");
    fs::remove_all(installRoot / L"BSX", ec);
    fs::remove_all(installRoot / L"Data", ec);
    fs::remove(installRoot / L"vphantom-install.json", ec);

    for (const auto& entry : fs::recursive_directory_iterator(engineDir, ec)) {
        if (entry.is_regular_file(ec)) {
            fs::remove(entry.path(), ec);
        }
    }
    g_deferredCleanupRoot = installRoot.wstring();

    PostJsonToUI(L"{\"event\":\"install_progress\",\"percent\":100,\"label\":\"Uninstall complete\"}");
    PostJsonToUI(L"{\"event\":\"uninstall_done\"}");
    CoUninitialize();
    g_workerActive.store(false);
}

bool LaunchElevatedWorkerPipe(const std::wstring& extraArgs, std::wstring& outInstallPathDone, std::wstring& outImageDone) {
    wchar_t pipeBuf[128]{};
    swprintf_s(pipeBuf, L"\\\\.\\pipe\\VPhantomSetup_%lu_%llu", GetCurrentProcessId(), GetTickCount64());
    std::wstring pipeName = pipeBuf;

    PSECURITY_DESCRIPTOR sd = nullptr;
    SECURITY_ATTRIBUTES sa{ sizeof(sa), nullptr, FALSE };
    if (ConvertStringSecurityDescriptorToSecurityDescriptorW(L"D:(A;;GA;;;SY)(A;;GA;;;BA)(A;;GA;;;IU)", SDDL_REVISION_1, &sd, nullptr)) {
        sa.lpSecurityDescriptor = sd;
    }

    HANDLE pipe = CreateNamedPipeW(
        pipeName.c_str(),
        PIPE_ACCESS_INBOUND,
        PIPE_TYPE_BYTE | PIPE_READMODE_BYTE | PIPE_WAIT,
        1, 65536, 65536, 0, sd ? &sa : nullptr
    );
    if (sd) LocalFree(sd);
    if (pipe == INVALID_HANDLE_VALUE) return false;

    std::wstring fullParams = L"--pipe \"" + pipeName + L"\" " + extraArgs;
    SHELLEXECUTEINFOW sei{ sizeof(sei) };
    sei.fMask = SEE_MASK_NOCLOSEPROCESS;
    sei.hwnd = g_hwnd;
    sei.lpVerb = L"runas";
    sei.lpFile = g_exePath.c_str();
    sei.lpParameters = fullParams.c_str();
    sei.nShow = SW_HIDE;

    if (!ShellExecuteExW(&sei)) {
        DWORD err = GetLastError();
        CloseHandle(pipe);
        PostJsonToUI(
            L"{\"event\":\"install_error\",\"message\":\"" +
            std::wstring(err == ERROR_CANCELLED
                ? L"Administrator approval (UAC) is required to install VPhantom drivers and services."
                : L"Failed to launch elevated worker.") +
            L"\"}"
        );
        return false;
    }

    if (!ConnectNamedPipe(pipe, nullptr) && GetLastError() != ERROR_PIPE_CONNECTED) {
        CloseHandle(pipe);
        if (sei.hProcess) CloseHandle(sei.hProcess);
        return false;
    }

    std::string pending;
    char buf[4096];
    DWORD got = 0;
    while (ReadFile(pipe, buf, sizeof(buf), &got, nullptr) && got > 0) {
        pending.append(buf, got);
        size_t pos = 0;
        while ((pos = pending.find('\n')) != std::string::npos) {
            std::string line = pending.substr(0, pos);
            pending.erase(0, pos + 1);
            if (!line.empty() && line.back() == '\r') line.pop_back();
            if (!line.empty()) {
                std::wstring wline = ToWide(line);
                if (wline.find(L"\"install_done\"") != std::string::npos) {
                    std::wstring p = ExtractJsonString(wline, L"path");
                    std::wstring im = ExtractJsonString(wline, L"image");
                    if (!p.empty()) outInstallPathDone = p;
                    if (!im.empty()) outImageDone = im;
                }
                PostJsonToUI(wline);
            }
        }
    }

    CloseHandle(pipe);
    if (sei.hProcess) {
        WaitForSingleObject(sei.hProcess, 5000);
        CloseHandle(sei.hProcess);
    }
    return true;
}

std::wstring PickFolderDialog(HWND owner, const std::wstring& initial) {
    IFileOpenDialog* dlg = nullptr;
    if (FAILED(CoCreateInstance(CLSID_FileOpenDialog, nullptr, CLSCTX_INPROC_SERVER, IID_PPV_ARGS(&dlg)))) {
        return {};
    }
    DWORD opts = 0;
    dlg->GetOptions(&opts);
    dlg->SetOptions(opts | FOS_PICKFOLDERS | FOS_FORCEFILESYSTEM | FOS_PATHMUSTEXIST);
    dlg->SetTitle(L"Select VPhantom Install Folder");

    IShellItem* initItem = nullptr;
    if (!initial.empty() && SUCCEEDED(SHCreateItemFromParsingName(initial.c_str(), nullptr, IID_PPV_ARGS(&initItem)))) {
        dlg->SetFolder(initItem);
        initItem->Release();
    }

    std::wstring selected;
    if (SUCCEEDED(dlg->Show(owner))) {
        IShellItem* item = nullptr;
        if (SUCCEEDED(dlg->GetResult(&item))) {
            LPWSTR path = nullptr;
            if (SUCCEEDED(item->GetDisplayName(SIGDN_FILESYSPATH, &path)) && path) {
                selected = path;
                CoTaskMemFree(path);
            }
            item->Release();
        }
    }
    dlg->Release();
    return selected;
}

// ---------- Native GDI+ VSync-Paced Vector & Pre-Scaled Sprite Scene ----------

void InitFonts() {
    if (g_fonts.family) return;
    g_fonts.family     = std::make_unique<Gdiplus::FontFamily>(L"Segoe UI");
    g_fonts.title      = std::make_unique<Gdiplus::Font>(g_fonts.family.get(), 9.6f, Gdiplus::FontStyleBold, Gdiplus::UnitPoint);
    g_fonts.headingSm  = std::make_unique<Gdiplus::Font>(g_fonts.family.get(), 9.2f, Gdiplus::FontStyleBold, Gdiplus::UnitPoint);
    g_fonts.btnPrimary = std::make_unique<Gdiplus::Font>(g_fonts.family.get(), 7.9f, Gdiplus::FontStyleBold, Gdiplus::UnitPoint);
    g_fonts.body       = std::make_unique<Gdiplus::Font>(g_fonts.family.get(), 7.6f, Gdiplus::FontStyleRegular, Gdiplus::UnitPoint);
    g_fonts.bodyBold   = std::make_unique<Gdiplus::Font>(g_fonts.family.get(), 7.5f, Gdiplus::FontStyleBold, Gdiplus::UnitPoint);
    g_fonts.caption    = std::make_unique<Gdiplus::Font>(g_fonts.family.get(), 7.1f, Gdiplus::FontStyleRegular, Gdiplus::UnitPoint);
}

void ReleaseOffscreenBuffers() {
    g_bbGfx.reset();
    g_bmpBackdrop.reset();
    g_bmpLogoSm.reset();
    g_bmpLogoMd.reset();
    g_bmpMasukFast.reset();
    g_bmpKeluarFast.reset();
    if (g_bbDC) {
        if (g_bbOld) SelectObject(g_bbDC, g_bbOld);
        DeleteDC(g_bbDC);
        g_bbDC = nullptr;
        g_bbOld = nullptr;
    }
    if (g_bbBmp) {
        DeleteObject(g_bbBmp);
        g_bbBmp = nullptr;
    }
    g_bbW = 0;
    g_bbH = 0;
}

std::unique_ptr<Gdiplus::Bitmap> BakeScaledSpriteSheet(Gdiplus::Bitmap* src, int numFrames, int dstCellW, int dstCellH) {
    if (!src || dstCellW <= 0 || dstCellH <= 0) return nullptr;
    auto out = std::make_unique<Gdiplus::Bitmap>(dstCellW * kAnimCols, dstCellH * kAnimRows, PixelFormat32bppPARGB);
    Gdiplus::Graphics g(out.get());
    g.SetCompositingMode(Gdiplus::CompositingModeSourceCopy);
    g.SetInterpolationMode(Gdiplus::InterpolationModeHighQualityBicubic);
    g.SetPixelOffsetMode(Gdiplus::PixelOffsetModeHalf);
    Gdiplus::ImageAttributes ia;
    ia.SetWrapMode(Gdiplus::WrapModeTileFlipXY);
    for (int f = 0; f < numFrames; ++f) {
        int col = f % kAnimCols;
        int row = f / kAnimCols;
        g.DrawImage(
            src,
            Gdiplus::RectF(static_cast<float>(col * dstCellW), static_cast<float>(row * dstCellH),
                           static_cast<float>(dstCellW), static_cast<float>(dstCellH)),
            static_cast<float>(col * kAnimCellW),
            static_cast<float>(row * kAnimCellH),
            static_cast<float>(kAnimCellW),
            static_cast<float>(kAnimCellH),
            Gdiplus::UnitPixel,
            &ia
        );
    }
    return out;
}

void AddRoundRectToPath(Gdiplus::GraphicsPath& path, const Gdiplus::RectF& r, float radius) {
    float d = std::min(radius * 2.0f, std::min(r.Width, r.Height));
    if (d <= 0.5f) { path.AddRectangle(r); return; }
    path.AddArc(r.X, r.Y, d, d, 180.0f, 90.0f);
    path.AddArc(r.X + r.Width - d, r.Y, d, d, 270.0f, 90.0f);
    path.AddArc(r.X + r.Width - d, r.Y + r.Height - d, d, d, 0.0f, 90.0f);
    path.AddArc(r.X, r.Y + r.Height - d, d, d, 90.0f, 90.0f);
    path.CloseFigure();
}

std::unique_ptr<Gdiplus::Bitmap> BakeStudioBackdrop(int cw, int ch, float scale) {
    auto bmp = std::make_unique<Gdiplus::Bitmap>(cw, ch, PixelFormat32bppPARGB);
    Gdiplus::Graphics g(bmp.get());
    g.SetSmoothingMode(Gdiplus::SmoothingModeHighQuality);

    Gdiplus::LinearGradientBrush baseBr(
        Gdiplus::PointF(0.0f, 0.0f), Gdiplus::PointF(0.0f, static_cast<float>(ch)),
        Gdiplus::Color(255, 11, 9, 18), Gdiplus::Color(255, 7, 5, 12)
    );
    g.FillRectangle(&baseBr, 0, 0, cw, ch);

    // Subtle top-center studio violet glow (zero cluttered watermarks)
    Gdiplus::GraphicsPath gp;
    gp.AddEllipse(-cw * 0.25f, -ch * 0.72f, cw * 1.50f, ch * 1.38f);
    Gdiplus::PathGradientBrush rad(&gp);
    rad.SetCenterPoint(Gdiplus::PointF(cw * 0.5f, 0.0f));
    rad.SetCenterColor(Gdiplus::Color(40, 124, 58, 237));
    Gdiplus::Color edges[] = { Gdiplus::Color(0, 124, 58, 237) };
    INT cnt = 1;
    rad.SetSurroundColors(edges, &cnt);
    g.FillPath(&rad, &gp);

    // Subtle crisp rounded border matching Windows 11 DWM rounded window chrome
    Gdiplus::GraphicsPath rimPath;
    float pad = std::max(0.5f, scale * 0.5f);
    AddRoundRectToPath(rimPath, Gdiplus::RectF(pad, pad, cw - pad * 2.0f, ch - pad * 2.0f), 8.0f * scale);
    Gdiplus::Pen rimPen(Gdiplus::Color(255, 31, 25, 48), std::max(1.0f, scale));
    g.DrawPath(&rimPen, &rimPath);

    Gdiplus::LinearGradientBrush topEdge(
        Gdiplus::PointF(cw * 0.15f, 0.0f), Gdiplus::PointF(cw * 0.85f, 0.0f),
        Gdiplus::Color(0, 168, 85, 247), Gdiplus::Color(0, 168, 85, 247)
    );
    Gdiplus::Color blendCols[] = { Gdiplus::Color(0, 168, 85, 247), Gdiplus::Color(48, 192, 132, 252), Gdiplus::Color(0, 168, 85, 247) };
    Gdiplus::REAL blendPos[] = { 0.0f, 0.5f, 1.0f };
    topEdge.SetInterpolationColors(blendCols, blendPos, 3);
    g.FillRectangle(&topEdge, cw * 0.12f, 0.0f, cw * 0.76f, std::max(1.0f, scale));

    return bmp;
}

bool EnsureOffscreenBuffers(int cw, int ch) {
    if (cw <= 0 || ch <= 0) return false;
    InitFonts();
    float scale = static_cast<float>(cw) / static_cast<float>(GetLogicalW());
    if (g_bbDC && g_bbW == cw && g_bbH == ch && std::fabs(g_bbScale - scale) < 0.01f) {
        return true;
    }
    ReleaseOffscreenBuffers();

    HDC screenDC = GetDC(nullptr);
    g_bbDC = CreateCompatibleDC(screenDC);
    ReleaseDC(nullptr, screenDC);
    if (!g_bbDC) return false;

    BITMAPINFO bmi{};
    bmi.bmiHeader.biSize = sizeof(BITMAPINFOHEADER);
    bmi.bmiHeader.biWidth = cw;
    bmi.bmiHeader.biHeight = -ch; // top-down DIB
    bmi.bmiHeader.biPlanes = 1;
    bmi.bmiHeader.biBitCount = 32;
    bmi.bmiHeader.biCompression = BI_RGB;

    void* pvBits = nullptr;
    g_bbBmp = CreateDIBSection(g_bbDC, &bmi, DIB_RGB_COLORS, &pvBits, nullptr, 0);
    if (!g_bbBmp) {
        DeleteDC(g_bbDC);
        g_bbDC = nullptr;
        return false;
    }
    g_bbOld = SelectObject(g_bbDC, g_bbBmp);
    g_bbW = cw;
    g_bbH = ch;
    g_bbScale = scale;

    g_bbGfx = std::make_unique<Gdiplus::Graphics>(g_bbDC);
    g_bmpBackdrop = BakeStudioBackdrop(cw, ch, scale);

    auto bakeLogoPx = [&](int px) -> std::unique_ptr<Gdiplus::Bitmap> {
        if (!g_bmpLogo || px <= 0) return nullptr;
        auto dst = std::make_unique<Gdiplus::Bitmap>(px, px, PixelFormat32bppPARGB);
        Gdiplus::Graphics lg(dst.get());
        lg.SetCompositingMode(Gdiplus::CompositingModeSourceCopy);
        lg.SetInterpolationMode(Gdiplus::InterpolationModeHighQualityBicubic);
        lg.SetPixelOffsetMode(Gdiplus::PixelOffsetModeHalf);
        lg.DrawImage(g_bmpLogo.get(), Gdiplus::RectF(0.0f, 0.0f, static_cast<float>(px), static_cast<float>(px)),
                     0.0f, 0.0f, static_cast<float>(g_bmpLogo->GetWidth()), static_cast<float>(g_bmpLogo->GetHeight()),
                     Gdiplus::UnitPixel);
        return dst;
    };
    g_bmpLogoSm = bakeLogoPx(static_cast<int>(std::lround(14.0f * scale)));
    g_bmpLogoMd = bakeLogoPx(static_cast<int>(std::lround(18.0f * scale)));

    if (!g_uninstallMode) {
        g_fastCellW = static_cast<int>(std::lround(kSplashCellLogicalW * scale));
        g_fastCellH = static_cast<int>(std::lround(kSplashCellLogicalH * scale));
        if (g_bmpMasukSrc)  g_bmpMasukFast  = BakeScaledSpriteSheet(g_bmpMasukSrc.get(),  kMasukFrames,  g_fastCellW, g_fastCellH);
        if (g_bmpKeluarSrc) g_bmpKeluarFast = BakeScaledSpriteSheet(g_bmpKeluarSrc.get(), kKeluarFrames, g_fastCellW, g_fastCellH);
    }
    return true;
}

void FillRoundRect(Gdiplus::Graphics& g, const Gdiplus::RectF& r, float radius, const Gdiplus::Color& c) {
    Gdiplus::GraphicsPath p;
    AddRoundRectToPath(p, r, radius);
    Gdiplus::SolidBrush br(c);
    g.FillPath(&br, &p);
}

void StrokeRoundRect(Gdiplus::Graphics& g, const Gdiplus::RectF& r, float radius, const Gdiplus::Color& c, float width = 1.0f) {
    Gdiplus::GraphicsPath p;
    AddRoundRectToPath(p, r, radius);
    Gdiplus::Pen pen(c, width);
    g.DrawPath(&pen, &p);
}

void FillGradientRoundRect(
    Gdiplus::Graphics& g,
    const Gdiplus::RectF& r,
    float radius,
    const Gdiplus::Color& c1,
    const Gdiplus::Color& c2,
    Gdiplus::LinearGradientMode mode = Gdiplus::LinearGradientModeVertical
) {
    Gdiplus::GraphicsPath p;
    AddRoundRectToPath(p, r, radius);
    Gdiplus::LinearGradientBrush br(r, c1, c2, mode);
    g.FillPath(&br, &p);
}

void DrawFastSpriteCell(Gdiplus::Graphics& g, Gdiplus::Bitmap* fastSheet, int frameIdx, int maxFrames, int dstX, int dstY) {
    if (!fastSheet || g_fastCellW <= 0 || g_fastCellH <= 0) return;
    int idx = std::clamp(frameIdx, 0, maxFrames - 1);
    int col = idx % kAnimCols;
    int row = idx / kAnimCols;

    Gdiplus::Matrix prevMat;
    g.GetTransform(&prevMat);
    g.ResetTransform();
    auto prevInterp = g.GetInterpolationMode();
    auto prevPixOff = g.GetPixelOffsetMode();
    g.SetInterpolationMode(Gdiplus::InterpolationModeNearestNeighbor);
    g.SetPixelOffsetMode(Gdiplus::PixelOffsetModeNone);
    g.DrawImage(
        fastSheet,
        dstX, dstY,
        col * g_fastCellW, row * g_fastCellH,
        g_fastCellW, g_fastCellH,
        Gdiplus::UnitPixel
    );
    g.SetInterpolationMode(prevInterp);
    g.SetPixelOffsetMode(prevPixOff);
    g.SetTransform(&prevMat);
}

void DrawTextCached(
    Gdiplus::Graphics& g,
    Gdiplus::Font* font,
    const std::wstring& text,
    const Gdiplus::RectF& rc,
    const Gdiplus::Color& color,
    Gdiplus::StringAlignment hAlign = Gdiplus::StringAlignmentNear,
    Gdiplus::StringAlignment vAlign = Gdiplus::StringAlignmentCenter,
    Gdiplus::StringTrimming trim = Gdiplus::StringTrimmingEllipsisCharacter,
    bool singleLine = true
) {
    if (!font || color.GetA() < 2 || text.empty()) return;
    Gdiplus::StringFormat fmt;
    fmt.SetAlignment(hAlign);
    fmt.SetLineAlignment(vAlign);
    fmt.SetTrimming(trim);
    if (singleLine) fmt.SetFormatFlags(Gdiplus::StringFormatFlagsNoWrap);
    Gdiplus::SolidBrush br(color);
    g.DrawString(text.c_str(), static_cast<INT>(text.size()), font, rc, &fmt, &br);
}

void AddHitZone(HitId id, const Gdiplus::RectF& rc) {
    g_hitZones.push_back({ id, rc });
}

void DrawSlimButton(
    Gdiplus::Graphics& g,
    HitId id,
    const Gdiplus::RectF& baseRc,
    const std::wstring& text,
    int variant, // 0=primary violet, 1=secondary subtle, 2=crimson danger
    float fadeAlpha = 1.0f
) {
    int idx = static_cast<int>(id);
    float hov = g_hoverAnim[idx];
    float prs = g_pressAnim[idx];
    float lift = 0.8f * prs;
    Gdiplus::RectF rc(baseRc.X, baseRc.Y + lift, baseRc.Width, baseRc.Height);
    float rad = 6.0f;

    auto mulA = [&](BYTE a) -> BYTE { return static_cast<BYTE>(a * std::clamp(fadeAlpha, 0.0f, 1.0f)); };

    if (variant == 0) {
        Gdiplus::Color c1 = LerpColor(Gdiplus::Color(mulA(255), 109, 40, 217), Gdiplus::Color(mulA(255), 124, 58, 237), hov);
        Gdiplus::Color c2 = LerpColor(Gdiplus::Color(mulA(255), 124, 58, 237), Gdiplus::Color(mulA(255), 139, 92, 246), hov);
        c1 = LerpColor(c1, Gdiplus::Color(mulA(255), 91, 33, 182), prs * 0.75f);
        c2 = LerpColor(c2, Gdiplus::Color(mulA(255), 109, 40, 217), prs * 0.75f);
        FillGradientRoundRect(g, rc, rad, c1, c2, Gdiplus::LinearGradientModeVertical);
        StrokeRoundRect(g, rc, rad, Gdiplus::Color(static_cast<BYTE>((48 + 36 * hov) * fadeAlpha), 192, 132, 252), 1.0f);
    } else if (variant == 2) {
        Gdiplus::Color c1 = LerpColor(Gdiplus::Color(mulA(255), 220, 38, 38), Gdiplus::Color(mulA(255), 239, 68, 68), hov);
        Gdiplus::Color c2 = LerpColor(Gdiplus::Color(mulA(255), 185, 28, 28), Gdiplus::Color(mulA(255), 220, 38, 38), hov);
        c1 = LerpColor(c1, Gdiplus::Color(mulA(255), 153, 27, 27), prs * 0.75f);
        FillGradientRoundRect(g, rc, rad, c1, c2, Gdiplus::LinearGradientModeVertical);
        StrokeRoundRect(g, rc, rad, Gdiplus::Color(static_cast<BYTE>((46 + 34 * hov) * fadeAlpha), 252, 165, 165), 1.0f);
    } else {
        Gdiplus::Color fill = LerpColor(Gdiplus::Color(mulA(255), 26, 21, 38), Gdiplus::Color(mulA(255), 37, 30, 54), hov);
        fill = LerpColor(fill, Gdiplus::Color(mulA(255), 20, 16, 30), prs * 0.75f);
        FillRoundRect(g, rc, rad, fill);
        StrokeRoundRect(g, rc, rad, Gdiplus::Color(static_cast<BYTE>((26 + 34 * hov) * fadeAlpha), 255, 255, 255), 1.0f);
    }

    Gdiplus::Color fg = (variant == 1)
        ? LerpColor(Gdiplus::Color(mulA(255), 190, 180, 216), Gdiplus::Color(mulA(255), 245, 242, 251), hov)
        : Gdiplus::Color(mulA(255), 255, 255, 255);
    DrawTextCached(g, variant == 1 ? g_fonts.bodyBold.get() : g_fonts.btnPrimary.get(),
                   text, rc, fg, Gdiplus::StringAlignmentCenter, Gdiplus::StringAlignmentCenter);
    AddHitZone(id, baseRc);
}

void DrawScene(Gdiplus::Graphics& g, float scale, int clientW, int clientH) {
    g_hitZones.clear();
    InitFonts();

    g.ResetTransform();
    if (g_bmpBackdrop) {
        g.SetCompositingMode(Gdiplus::CompositingModeSourceCopy);
        g.SetInterpolationMode(Gdiplus::InterpolationModeNearestNeighbor);
        g.DrawImage(g_bmpBackdrop.get(), 0, 0, clientW, clientH);
    } else {
        Gdiplus::SolidBrush bgBr(Gdiplus::Color(255, 9, 7, 14));
        g.FillRectangle(&bgBr, 0, 0, clientW, clientH);
    }

    g.SetCompositingMode(Gdiplus::CompositingModeSourceOver);
    g.SetSmoothingMode(Gdiplus::SmoothingModeHighQuality);
    g.SetTextRenderingHint(Gdiplus::TextRenderingHintAntiAliasGridFit);
    g.SetInterpolationMode(Gdiplus::InterpolationModeHighQualityBilinear);
    g.SetPixelOffsetMode(Gdiplus::PixelOffsetModeHighQuality);
    g.ScaleTransform(scale, scale);

    const float W = static_cast<float>(GetLogicalW());
    const float H = static_cast<float>(GetLogicalH());

    // 1. Subtle Breathable Top Chrome
    AddHitZone(HitId::TitleDrag, Gdiplus::RectF(0.0f, 0.0f, W - 64.0f, 36.0f));
    float chromeAlpha = (g_view == ViewState::Splash) ? g_chromeAlpha : 1.0f;
    if (chromeAlpha > 0.02f) {
        if (auto* logo = g_bmpLogoSm.get()) {
            Gdiplus::ImageAttributes ia;
            Gdiplus::ColorMatrix cm = {{ {1,0,0,0,0},{0,1,0,0,0},{0,0,1,0,0},{0,0,0,chromeAlpha,0},{0,0,0,0,1} }};
            ia.SetColorMatrix(&cm, Gdiplus::ColorMatrixFlagsDefault, Gdiplus::ColorAdjustTypeBitmap);
            g.DrawImage(logo, Gdiplus::RectF(16.0f, 11.0f, 14.0f, 14.0f),
                        0.0f, 0.0f, static_cast<float>(logo->GetWidth()), static_cast<float>(logo->GetHeight()),
                        Gdiplus::UnitPixel, &ia);
        }
        if (!g_isUninstallFlow) {
            DrawTextCached(g, g_fonts.bodyBold.get(), L"VPhantom",
                           Gdiplus::RectF(36.0f, 7.0f, 140.0f, 22.0f),
                           Gdiplus::Color(static_cast<BYTE>(180 * chromeAlpha), 146, 136, 174));
        }
    }

    // Minimize
    {
        Gdiplus::RectF rMin(W - 58.0f, 7.0f, 22.0f, 20.0f);
        float h = g_hoverAnim[static_cast<int>(HitId::BtnMin)];
        if (h > 0.02f) FillRoundRect(g, rMin, 5.0f, Gdiplus::Color(static_cast<BYTE>(24 * h), 255, 255, 255));
        Gdiplus::Pen p(LerpColor(Gdiplus::Color(255, 128, 118, 156), Gdiplus::Color(255, 245, 242, 251), h), 1.25f);
        g.DrawLine(&p, rMin.X + 7.0f, rMin.Y + 10.0f, rMin.X + 15.0f, rMin.Y + 10.0f);
        AddHitZone(HitId::BtnMin, rMin);
    }
    // Close
    {
        Gdiplus::RectF rClose(W - 30.0f, 7.0f, 22.0f, 20.0f);
        float h = g_hoverAnim[static_cast<int>(HitId::BtnClose)];
        if (h > 0.02f) FillRoundRect(g, rClose, 5.0f, Gdiplus::Color(static_cast<BYTE>(64 * h), 239, 68, 68));
        Gdiplus::Pen p(LerpColor(Gdiplus::Color(255, 128, 118, 156), Gdiplus::Color(255, 254, 202, 202), h), 1.25f);
        g.DrawLine(&p, rClose.X + 7.5f, rClose.Y + 6.5f, rClose.X + 14.5f, rClose.Y + 13.5f);
        g.DrawLine(&p, rClose.X + 14.5f, rClose.Y + 6.5f, rClose.X + 7.5f, rClose.Y + 13.5f);
        AddHitZone(HitId::BtnClose, rClose);
    }

    // 2. Phase 1: Spacious VSync Animated Splash (vp-logo-masuk -> hold -> vp-logo-keluar)
    if (g_view == ViewState::Splash) {
        int dstX = (clientW - g_fastCellW) / 2;
        int dstY = (clientH - g_fastCellH) / 2 - static_cast<int>(std::lround(14.0f * scale));

        if (g_splashPhase == SplashPhase::Masuk) {
            int f = static_cast<int>(g_splashElapsed * kVideoFps);
            DrawFastSpriteCell(g, g_bmpMasukFast.get(), f, kMasukFrames, dstX, dstY);
        } else if (g_splashPhase == SplashPhase::Hold) {
            DrawFastSpriteCell(g, g_bmpMasukFast.get(), kMasukFrames - 1, kMasukFrames, dstX, dstY);
        } else {
            int f = static_cast<int>(g_splashElapsed * kVideoFps);
            DrawFastSpriteCell(g, g_bmpKeluarFast.get(), f, kKeluarFrames, dstX, dstY);
        }

        if (g_hairlineOpacity > 0.02f) {
            float trkW = 120.0f;
            float trkX = (W - trkW) * 0.5f;
            float trkY = 252.0f;
            Gdiplus::RectF trk(trkX, trkY, trkW, 2.0f);
            FillRoundRect(g, trk, 1.0f, Gdiplus::Color(static_cast<BYTE>(28 * g_hairlineOpacity), 255, 255, 255));
            float fw = std::max(8.0f, trkW * std::clamp(g_extractDisplay, 0.05f, 1.0f));
            FillGradientRoundRect(
                g, Gdiplus::RectF(trkX, trkY, fw, 2.0f), 1.0f,
                Gdiplus::Color(static_cast<BYTE>(255 * g_hairlineOpacity), 109, 40, 217),
                Gdiplus::Color(static_cast<BYTE>(255 * g_hairlineOpacity), 192, 132, 252),
                Gdiplus::LinearGradientModeHorizontal
            );
            DrawTextCached(g, g_fonts.caption.get(), g_statusLabel, Gdiplus::RectF(80.0f, 262.0f, W - 160.0f, 16.0f),
                           Gdiplus::Color(static_cast<BYTE>(200 * g_hairlineOpacity), 120, 108, 148),
                           Gdiplus::StringAlignmentCenter, Gdiplus::StringAlignmentCenter);
        }
        return;
    }

    // 3. Delicate Compact Floating UI Card centered inside Spacious Studio Window
    float reveal = EaseOutCubic(g_cardReveal);
    float slideY = (1.0f - reveal) * 8.0f;
    auto A = [&](BYTE baseA) -> BYTE { return static_cast<BYTE>(baseA * reveal); };

    float cardW = g_isUninstallFlow ? 312.0f : 348.0f;
    float cardH = g_isUninstallFlow ? 142.0f : 192.0f;
    Gdiplus::RectF card((W - cardW) * 0.5f, 34.0f + ((H - 34.0f - cardH) * 0.5f) + slideY, cardW, cardH);

    // Subtle soft ambient drop shadow under card
    for (int s = 2; s >= 1; --s) {
        float padS = s * 5.0f;
        FillRoundRect(g, Gdiplus::RectF(card.X - padS * 0.35f, card.Y + padS * 0.65f, card.Width + padS * 0.7f, card.Height + padS * 0.5f),
                      12.0f + s * 2.0f, Gdiplus::Color(A(static_cast<BYTE>(24 - s * 7)), 0, 0, 0));
    }
    FillGradientRoundRect(g, card, 11.0f,
                          Gdiplus::Color(A(236), 19, 15, 31),
                          Gdiplus::Color(A(245), 14, 11, 23));
    StrokeRoundRect(g, card, 11.0f, Gdiplus::Color(A(38), 168, 85, 247), 1.0f);
    StrokeRoundRect(g, Gdiplus::RectF(card.X + 1.0f, card.Y + 1.0f, card.Width - 2.0f, card.Height - 2.0f),
                    10.0f, Gdiplus::Color(A(12), 255, 255, 255), 1.0f);

    const float ix = card.X + 20.0f;
    const float iw = card.Width - 40.0f;
    const float cyTop = card.Y;

    if (g_view == ViewState::Setup) {
        if (auto* logo = g_bmpLogoMd.get()) {
            Gdiplus::ImageAttributes ia;
            Gdiplus::ColorMatrix cm = {{ {1,0,0,0,0},{0,1,0,0,0},{0,0,1,0,0},{0,0,0,reveal,0},{0,0,0,0,1} }};
            ia.SetColorMatrix(&cm, Gdiplus::ColorMatrixFlagsDefault, Gdiplus::ColorAdjustTypeBitmap);
            g.DrawImage(logo, Gdiplus::RectF(ix, cyTop + 19.0f, 18.0f, 18.0f),
                        0.0f, 0.0f, static_cast<float>(logo->GetWidth()), static_cast<float>(logo->GetHeight()),
                        Gdiplus::UnitPixel, &ia);
        }
        DrawTextCached(g, g_fonts.title.get(), L"Install VPhantom",
                       Gdiplus::RectF(ix + 25.0f, cyTop + 17.0f, iw - 25.0f, 22.0f),
                       Gdiplus::Color(A(255), 245, 242, 251));

        float ly = cyTop + 52.0f;
        DrawTextCached(g, g_fonts.bodyBold.get(), L"Location",
                       Gdiplus::RectF(ix, ly, 110.0f, 14.0f),
                       Gdiplus::Color(A(255), 156, 145, 184));
        bool lowSpace = (g_freeSpaceGb > 0.0 && g_freeSpaceGb < 6.0);
        Gdiplus::Color spaceCol = lowSpace ? Gdiplus::Color(A(255), 248, 113, 113) : Gdiplus::Color(A(255), 116, 106, 144);
        DrawTextCached(g, g_fonts.caption.get(), g_freeSpaceStr.empty() ? L"" : (g_freeSpaceStr + L" free"),
                       Gdiplus::RectF(ix + 110.0f, ly, iw - 110.0f, 14.0f),
                       spaceCol, Gdiplus::StringAlignmentFar);

        Gdiplus::RectF pathBox(ix, ly + 17.0f, iw, 26.0f);
        FillRoundRect(g, pathBox, 6.0f, Gdiplus::Color(A(255), 22, 17, 36));
        StrokeRoundRect(g, pathBox, 6.0f, Gdiplus::Color(A(26), 255, 255, 255), 1.0f);
        DrawTextCached(g, g_fonts.body.get(), g_installPath,
                       Gdiplus::RectF(pathBox.X + 9.0f, pathBox.Y, pathBox.Width - 64.0f, pathBox.Height),
                       Gdiplus::Color(A(255), 232, 226, 245),
                       Gdiplus::StringAlignmentNear, Gdiplus::StringAlignmentCenter, Gdiplus::StringTrimmingEllipsisPath);

        Gdiplus::RectF rBrowse(pathBox.X + pathBox.Width - 52.0f, pathBox.Y + 4.0f, 48.0f, 18.0f);
        float bh = g_hoverAnim[static_cast<int>(HitId::BtnBrowse)];
        FillRoundRect(g, rBrowse, 4.0f, LerpColor(Gdiplus::Color(A(255), 34, 27, 54), Gdiplus::Color(A(255), 50, 39, 78), bh));
        StrokeRoundRect(g, rBrowse, 4.0f, Gdiplus::Color(A(static_cast<BYTE>(26 + 48 * bh)), 168, 85, 247), 1.0f);
        DrawTextCached(g, g_fonts.caption.get(), L"Browse", rBrowse,
                       LerpColor(Gdiplus::Color(A(255), 184, 173, 212), Gdiplus::Color(A(255), 245, 242, 251), bh),
                       Gdiplus::StringAlignmentCenter, Gdiplus::StringAlignmentCenter);
        AddHitZone(HitId::BtnBrowse, rBrowse);

        // Smooth Compact Toggle Switch Row
        float sy = cyTop + 106.0f;
        Gdiplus::RectF rowRect(ix, sy, iw, 24.0f);
        float sh = g_hoverAnim[static_cast<int>(HitId::ToggleShortcut)];
        if (sh > 0.02f) {
            FillRoundRect(g, rowRect, 5.0f, Gdiplus::Color(static_cast<BYTE>(10 * sh * reveal), 255, 255, 255));
        }
        DrawTextCached(g, g_fonts.body.get(), L"Create desktop shortcut",
                       Gdiplus::RectF(ix + 2.0f, sy, 220.0f, 24.0f),
                       Gdiplus::Color(A(255), 202, 193, 222));

        Gdiplus::RectF swTrack(ix + iw - 28.0f, sy + 5.0f, 26.0f, 14.0f);
        FillRoundRect(g, swTrack, 7.0f,
                      LerpColor(Gdiplus::Color(A(255), 38, 30, 56), Gdiplus::Color(A(255), 124, 58, 237), g_knobAnim));
        float thumbX = swTrack.X + 2.0f + g_knobAnim * (swTrack.Width - 14.0f);
        Gdiplus::SolidBrush thumbBr(Gdiplus::Color(A(255), 255, 255, 255));
        g.FillEllipse(&thumbBr, thumbX, swTrack.Y + 2.0f, 10.0f, 10.0f);
        AddHitZone(HitId::ToggleShortcut, rowRect);

        DrawSlimButton(g, HitId::BtnInstall, Gdiplus::RectF(ix, cyTop + 144.0f, iw, 28.0f), L"Install", 0, reveal);

    } else if (g_view == ViewState::Progress) {
        int showPct = std::clamp(static_cast<int>(std::round(g_displayPct)), 0, 100);
        auto drawProgressBar = [&](const Gdiplus::RectF& barTrack) {
            FillRoundRect(g, barTrack, 1.5f, Gdiplus::Color(A(26), 255, 255, 255));
            float fillW = std::max(8.0f, barTrack.Width * (std::clamp(g_displayPct, 2.0f, 100.0f) / 100.0f));
            Gdiplus::RectF barFill(barTrack.X, barTrack.Y, fillW, barTrack.Height);
            FillGradientRoundRect(g, barFill, 1.5f,
                                  Gdiplus::Color(A(255), 109, 40, 217), Gdiplus::Color(A(255), 192, 132, 252),
                                  Gdiplus::LinearGradientModeHorizontal);
            if (fillW > 20.0f) {
                Gdiplus::GraphicsPath clipPath;
                AddRoundRectToPath(clipPath, barFill, 1.5f);
                Gdiplus::Region oldClip;
                g.GetClip(&oldClip);
                g.SetClip(&clipPath, Gdiplus::CombineModeIntersect);
                float gx = barFill.X + (g_shimmerPos - 0.25f) * fillW;
                Gdiplus::RectF glintRc(gx, barFill.Y, std::max(20.0f, fillW * 0.28f), barFill.Height);
                Gdiplus::LinearGradientBrush gb(glintRc, Gdiplus::Color(0, 255, 255, 255), Gdiplus::Color(0, 255, 255, 255),
                                                Gdiplus::LinearGradientModeHorizontal);
                Gdiplus::Color gCols[] = { Gdiplus::Color(0, 255, 255, 255), Gdiplus::Color(A(72), 255, 255, 255), Gdiplus::Color(0, 255, 255, 255) };
                Gdiplus::REAL gPos[] = { 0.0f, 0.5f, 1.0f };
                gb.SetInterpolationColors(gCols, gPos, 3);
                g.FillRectangle(&gb, glintRc);
                g.SetClip(&oldClip);
            }
        };

        if (!g_isUninstallFlow) {
            float cx = card.X + card.Width * 0.5f;
            float cy = cyTop + 52.0f;
            Gdiplus::Pen trackPen(Gdiplus::Color(A(38), 168, 85, 247), 1.8f);
            g.DrawEllipse(&trackPen, cx - 17.0f, cy - 17.0f, 34.0f, 34.0f);

            Gdiplus::Pen arc1(Gdiplus::Color(A(255), 168, 85, 247), 2.0f);
            arc1.SetStartCap(Gdiplus::LineCapRound);
            arc1.SetEndCap(Gdiplus::LineCapRound);
            g.DrawArc(&arc1, cx - 17.0f, cy - 17.0f, 34.0f, 34.0f, g_spinnerDeg, 105.0f);

            Gdiplus::Pen arc2(Gdiplus::Color(A(150), 192, 132, 252), 1.6f);
            arc2.SetStartCap(Gdiplus::LineCapRound);
            arc2.SetEndCap(Gdiplus::LineCapRound);
            g.DrawArc(&arc2, cx - 17.0f, cy - 17.0f, 34.0f, 34.0f, g_spinnerDeg + 185.0f, 65.0f);

            if (auto* logo = g_bmpLogoSm.get()) {
                g.DrawImage(logo, Gdiplus::RectF(cx - 7.5f, cy - 7.5f, 15.0f, 15.0f));
            }

            DrawTextCached(g, g_fonts.headingSm.get(), g_progressTitle,
                           Gdiplus::RectF(ix, cyTop + 82.0f, iw, 20.0f),
                           Gdiplus::Color(A(255), 245, 242, 251), Gdiplus::StringAlignmentCenter, Gdiplus::StringAlignmentCenter);
            DrawTextCached(g, g_fonts.body.get(), g_statusLabel,
                           Gdiplus::RectF(ix, cyTop + 104.0f, iw, 16.0f),
                           Gdiplus::Color(A(255), 152, 141, 182), Gdiplus::StringAlignmentCenter, Gdiplus::StringAlignmentCenter);

            DrawTextCached(g, g_fonts.caption.get(), L"Progress",
                           Gdiplus::RectF(ix, cyTop + 138.0f, 120.0f, 14.0f),
                           Gdiplus::Color(A(255), 120, 108, 148));
            DrawTextCached(g, g_fonts.bodyBold.get(), std::to_wstring(showPct) + L"%",
                           Gdiplus::RectF(ix + iw - 70.0f, cyTop + 138.0f, 70.0f, 14.0f),
                           Gdiplus::Color(A(255), 216, 180, 254), Gdiplus::StringAlignmentFar);

            drawProgressBar(Gdiplus::RectF(ix, cyTop + 157.0f, iw, 3.0f));
        } else {
            float scx = ix + 12.0f;
            float scy = cyTop + 34.0f;
            Gdiplus::Pen trackPen(Gdiplus::Color(A(38), 168, 85, 247), 1.8f);
            g.DrawEllipse(&trackPen, scx - 11.0f, scy - 11.0f, 22.0f, 22.0f);
            Gdiplus::Pen arc1(Gdiplus::Color(A(255), 168, 85, 247), 2.0f);
            arc1.SetStartCap(Gdiplus::LineCapRound);
            arc1.SetEndCap(Gdiplus::LineCapRound);
            g.DrawArc(&arc1, scx - 11.0f, scy - 11.0f, 22.0f, 22.0f, g_spinnerDeg, 110.0f);

            DrawTextCached(g, g_fonts.headingSm.get(), g_progressTitle,
                           Gdiplus::RectF(ix + 31.0f, cyTop + 21.0f, iw - 31.0f, 18.0f),
                           Gdiplus::Color(A(255), 245, 242, 251));
            DrawTextCached(g, g_fonts.caption.get(), g_statusLabel,
                           Gdiplus::RectF(ix + 31.0f, cyTop + 40.0f, iw - 31.0f, 14.0f),
                           Gdiplus::Color(A(255), 152, 141, 182));

            DrawTextCached(g, g_fonts.bodyBold.get(), std::to_wstring(showPct) + L"%",
                           Gdiplus::RectF(ix + iw - 70.0f, cyTop + 82.0f, 70.0f, 14.0f),
                           Gdiplus::Color(A(255), 216, 180, 254), Gdiplus::StringAlignmentFar);

            drawProgressBar(Gdiplus::RectF(ix, cyTop + 101.0f, iw, 3.0f));
        }

    } else if (g_view == ViewState::Done) {
        auto drawCheck = [&](float cx, float cy, float radius) {
            FillRoundRect(g, Gdiplus::RectF(cx - radius, cy - radius, radius * 2.0f, radius * 2.0f), radius, Gdiplus::Color(A(28), 139, 92, 246));
            StrokeRoundRect(g, Gdiplus::RectF(cx - radius + 1.0f, cy - radius + 1.0f, radius * 2.0f - 2.0f, radius * 2.0f - 2.0f), radius - 1.0f,
                            Gdiplus::Color(A(105), 192, 132, 252), 1.3f);
            float t = EaseOutCubic(g_checkDraw);
            if (t > 0.01f) {
                Gdiplus::Pen chkPen(Gdiplus::Color(A(255), 216, 180, 254), 1.9f);
                chkPen.SetStartCap(Gdiplus::LineCapRound);
                chkPen.SetEndCap(Gdiplus::LineCapRound);
                chkPen.SetLineJoin(Gdiplus::LineJoinRound);
                float k = radius / 16.0f;
                float x0 = cx - 5.2f * k, y0 = cy + 0.4f * k;
                float x1 = cx - 1.2f * k, y1 = cy + 4.4f * k;
                float x2 = cx + 6.0f * k, y2 = cy - 3.8f * k;
                if (t <= 0.42f) {
                    float u = t / 0.42f;
                    g.DrawLine(&chkPen, x0, y0, x0 + (x1 - x0) * u, y0 + (y1 - y0) * u);
                } else {
                    float u = (t - 0.42f) / 0.58f;
                    Gdiplus::PointF pts[3] = { {x0, y0}, {x1, y1}, {x1 + (x2 - x1) * u, y1 + (y2 - y1) * u} };
                    g.DrawLines(&chkPen, pts, 3);
                }
            }
        };

        if (!g_isUninstallFlow) {
            drawCheck(card.X + card.Width * 0.5f, cyTop + 50.0f, 16.0f);
            DrawTextCached(g, g_fonts.title.get(), g_doneTitle,
                           Gdiplus::RectF(ix, cyTop + 78.0f, iw, 20.0f),
                           Gdiplus::Color(A(255), 245, 242, 251), Gdiplus::StringAlignmentCenter, Gdiplus::StringAlignmentCenter);
            DrawTextCached(g, g_fonts.body.get(), g_doneSubtitle,
                           Gdiplus::RectF(ix + 6.0f, cyTop + 102.0f, iw - 12.0f, 18.0f),
                           Gdiplus::Color(A(255), 148, 137, 178), Gdiplus::StringAlignmentCenter, Gdiplus::StringAlignmentCenter,
                           Gdiplus::StringTrimmingEllipsisPath);

            DrawSlimButton(g, HitId::BtnLaunch,    Gdiplus::RectF(ix,         cyTop + 144.0f, 206.0f,       28.0f), L"Launch", 0, reveal);
            DrawSlimButton(g, HitId::BtnDoneClose, Gdiplus::RectF(ix + 214.0f, cyTop + 144.0f, iw - 214.0f, 28.0f), L"Close",  1, reveal);
        } else {
            drawCheck(ix + 12.0f, cyTop + 34.0f, 12.0f);
            DrawTextCached(g, g_fonts.headingSm.get(), g_doneTitle,
                           Gdiplus::RectF(ix + 31.0f, cyTop + 21.0f, iw - 31.0f, 18.0f),
                           Gdiplus::Color(A(255), 245, 242, 251));
            DrawTextCached(g, g_fonts.body.get(), g_doneSubtitle,
                           Gdiplus::RectF(ix + 31.0f, cyTop + 42.0f, iw - 31.0f, 16.0f),
                           Gdiplus::Color(A(255), 152, 141, 182));
            DrawSlimButton(g, HitId::BtnDoneClose, Gdiplus::RectF(ix + iw - 86.0f, cyTop + 94.0f, 86.0f, 28.0f), L"Close", 0, reveal);
        }

    } else if (g_view == ViewState::Error) {
        if (!g_isUninstallFlow) {
            float cx = card.X + card.Width * 0.5f;
            float cy = cyTop + 48.0f;
            FillRoundRect(g, Gdiplus::RectF(cx - 15.0f, cy - 15.0f, 30.0f, 30.0f), 15.0f, Gdiplus::Color(A(34), 239, 68, 68));
            StrokeRoundRect(g, Gdiplus::RectF(cx - 14.0f, cy - 14.0f, 28.0f, 28.0f), 14.0f, Gdiplus::Color(A(110), 248, 113, 113), 1.3f);
            Gdiplus::Pen exPen(Gdiplus::Color(A(255), 252, 165, 165), 1.9f);
            exPen.SetStartCap(Gdiplus::LineCapRound);
            exPen.SetEndCap(Gdiplus::LineCapRound);
            g.DrawLine(&exPen, cx, cy - 5.0f, cx, cy + 1.5f);
            Gdiplus::SolidBrush dotBr(Gdiplus::Color(A(255), 252, 165, 165));
            g.FillEllipse(&dotBr, cx - 1.3f, cy + 4.5f, 2.6f, 2.6f);

            DrawTextCached(g, g_fonts.title.get(), g_errorTitle,
                           Gdiplus::RectF(ix, cyTop + 74.0f, iw, 20.0f),
                           Gdiplus::Color(A(255), 245, 242, 251), Gdiplus::StringAlignmentCenter, Gdiplus::StringAlignmentCenter);
            DrawTextCached(g, g_fonts.body.get(), g_errorText,
                           Gdiplus::RectF(ix + 6.0f, cyTop + 98.0f, iw - 12.0f, 38.0f),
                           Gdiplus::Color(A(255), 254, 202, 202), Gdiplus::StringAlignmentCenter, Gdiplus::StringAlignmentNear,
                           Gdiplus::StringTrimmingWord, false);

            DrawSlimButton(g, HitId::BtnRetry,      Gdiplus::RectF(ix,         cyTop + 144.0f, 150.0f,       28.0f), L"Retry", 0, reveal);
            DrawSlimButton(g, HitId::BtnErrorClose, Gdiplus::RectF(ix + 158.0f, cyTop + 144.0f, iw - 158.0f, 28.0f), L"Close", 1, reveal);
        } else {
            DrawTextCached(g, g_fonts.headingSm.get(), g_errorTitle,
                           Gdiplus::RectF(ix, cyTop + 20.0f, iw, 20.0f),
                           Gdiplus::Color(A(255), 245, 242, 251));
            DrawTextCached(g, g_fonts.body.get(), g_errorText,
                           Gdiplus::RectF(ix, cyTop + 44.0f, iw, 40.0f),
                           Gdiplus::Color(A(255), 254, 202, 202), Gdiplus::StringAlignmentNear, Gdiplus::StringAlignmentNear,
                           Gdiplus::StringTrimmingWord, false);

            DrawSlimButton(g, HitId::BtnRetry,      Gdiplus::RectF(ix + iw - 170.0f, cyTop + 94.0f, 82.0f, 28.0f), L"Retry", 0, reveal);
            DrawSlimButton(g, HitId::BtnErrorClose, Gdiplus::RectF(ix + iw - 80.0f,  cyTop + 94.0f, 80.0f, 28.0f), L"Close", 1, reveal);
        }

    } else if (g_view == ViewState::Uninstall) {
        if (auto* logo = g_bmpLogoMd.get()) {
            Gdiplus::ImageAttributes ia;
            Gdiplus::ColorMatrix cm = {{ {1,0,0,0,0},{0,1,0,0,0},{0,0,1,0,0},{0,0,0,reveal,0},{0,0,0,0,1} }};
            ia.SetColorMatrix(&cm, Gdiplus::ColorMatrixFlagsDefault, Gdiplus::ColorAdjustTypeBitmap);
            g.DrawImage(logo, Gdiplus::RectF(ix, cyTop + 20.0f, 18.0f, 18.0f),
                        0.0f, 0.0f, static_cast<float>(logo->GetWidth()), static_cast<float>(logo->GetHeight()),
                        Gdiplus::UnitPixel, &ia);
        }
        DrawTextCached(g, g_fonts.title.get(), L"Uninstall VPhantom",
                       Gdiplus::RectF(ix + 25.0f, cyTop + 18.0f, iw - 25.0f, 20.0f),
                       Gdiplus::Color(A(255), 245, 242, 251));
        DrawTextCached(g, g_fonts.body.get(), L"Remove VPhantom from your computer?",
                       Gdiplus::RectF(ix, cyTop + 48.0f, iw, 20.0f),
                       Gdiplus::Color(A(255), 156, 145, 184));

        DrawSlimButton(g, HitId::BtnCancelUninstall,  Gdiplus::RectF(ix + iw - 172.0f, cyTop + 94.0f, 76.0f, 28.0f), L"Cancel",    1, reveal);
        DrawSlimButton(g, HitId::BtnConfirmUninstall, Gdiplus::RectF(ix + iw - 88.0f,  cyTop + 94.0f, 88.0f, 28.0f), L"Uninstall", 2, reveal);
    }
}

void PresentToHDC(HDC targetDC, int cw, int ch) {
    if (!EnsureOffscreenBuffers(cw, ch) || !g_bbGfx) return;
    DrawScene(*g_bbGfx, g_bbScale, cw, ch);
    BitBlt(targetDC, 0, 0, cw, ch, g_bbDC, 0, 0, SRCCOPY);
}

void PresentFrame(HWND hwnd) {
    if (!hwnd) return;
    RECT rc{};
    GetClientRect(hwnd, &rc);
    int cw = rc.right - rc.left;
    int ch = rc.bottom - rc.top;
    if (cw <= 0 || ch <= 0) return;
    HDC hdc = GetDC(hwnd);
    if (hdc) {
        PresentToHDC(hdc, cw, ch);
        ReleaseDC(hwnd, hdc);
    }
    ValidateRect(hwnd, nullptr);
}

void WakeAnimation() {
    if (!g_animating) {
        QueryPerformanceCounter(&g_qpcLast);
        g_animating = true;
    }
}

void SwitchView(HWND hwnd, ViewState nextView) {
    g_view = nextView;
    g_cardReveal = 0.0f;
    if (nextView == ViewState::Done) g_checkDraw = 0.0f;
    WakeAnimation();
    if (hwnd) InvalidateRect(hwnd, nullptr, FALSE);
}

int GetEncoderClsid(const wchar_t* mimeType, CLSID* pClsid) {
    UINT num = 0, size = 0;
    Gdiplus::GetImageEncodersSize(&num, &size);
    if (size == 0) return -1;
    std::vector<BYTE> buf(size);
    auto* pInfo = reinterpret_cast<Gdiplus::ImageCodecInfo*>(buf.data());
    Gdiplus::GetImageEncoders(num, size, pInfo);
    for (UINT j = 0; j < num; ++j) {
        if (wcscmp(pInfo[j].MimeType, mimeType) == 0) {
            *pClsid = pInfo[j].Clsid;
            return static_cast<int>(j);
        }
    }
    return -1;
}

void CaptureViewToPng(const fs::path& outPath, int clientW, int clientH) {
    if (clientW <= 0 || clientH <= 0) return;
    std::error_code ec;
    fs::create_directories(outPath.parent_path(), ec);
    if (!EnsureOffscreenBuffers(clientW, clientH)) return;
    DrawScene(*g_bbGfx, g_bbScale, clientW, clientH);

    // Copy DIBSection bits directly into ARGB Bitmap for crisp PNG export
    Gdiplus::Bitmap outBmp(clientW, clientH, PixelFormat32bppARGB);
    {
        Gdiplus::Graphics gOut(&outBmp);
        HDC outDC = gOut.GetHDC();
        BitBlt(outDC, 0, 0, clientW, clientH, g_bbDC, 0, 0, SRCCOPY);
        gOut.ReleaseHDC(outDC);
    }
    CLSID pngClsid{};
    if (GetEncoderClsid(L"image/png", &pngClsid) >= 0) {
        outBmp.Save(outPath.c_str(), &pngClsid, nullptr);
    }
}

HitId HitTestLogical(float lx, float ly) {
    for (auto it = g_hitZones.rbegin(); it != g_hitZones.rend(); ++it) {
        if (it->rect.Contains(lx, ly)) return it->id;
    }
    return HitId::None;
}

void StartInstallFlow(const std::wstring& path, bool shortcut) {
    if (g_workerActive.load()) return;
    g_isUninstallFlow = false;
    g_progressTitle = L"Installing VPhantom";
    g_statusLabel = L"Preparing environment...";
    g_targetPct = 2;
    g_displayPct = 2.0f;
    SwitchView(g_hwnd, ViewState::Progress);

    std::wstring target = path.empty() ? GetDefaultInstallPath() : path;
    bool needElevation = !IsUserAnAdmin() && g_verifyInstallDir.empty();
    if (!needElevation) {
        std::thread([target, shortcut]() {
            RunInstallWorker(target, L"Pie64", shortcut);
        }).detach();
    } else {
        ImageEntry sel;
        if (!g_images.empty()) sel = g_images[0];
        std::thread([target, shortcut, sel]() {
            g_workerActive.store(true);
            std::wstring args =
                L"--worker-install"
                L" --target \"" + target + L"\""
                L" --image \"Pie64\""
                L" --shortcut " + std::wstring(shortcut ? L"1" : L"0") +
                L" --staging \"" + g_stagingDir + L"\""
                L" --runtime-7zr \"" + g_sevenZrPath + L"\""
                L" --source \"" + sel.sourcePath + L"\""
                L" --is-arch " + std::wstring(sel.isArchive ? L"1" : L"0") +
                L" --from-pkg " + std::wstring(sel.isFromPackage ? L"1" : L"0");
            LaunchElevatedWorkerPipe(args, g_installedDir, g_installedImage);
            g_workerActive.store(false);
        }).detach();
    }
}

void StartUninstallFlow() {
    if (g_workerActive.load()) return;
    g_isUninstallFlow = true;
    g_progressTitle = L"Uninstalling VPhantom";
    g_statusLabel = L"Preparing cleanup...";
    g_targetPct = 6;
    g_displayPct = 6.0f;
    SwitchView(g_hwnd, ViewState::Progress);

    std::wstring uroot = g_uninstallRoot;
    if (IsUserAnAdmin()) {
        std::thread([uroot]() { RunUninstallWorker(uroot); }).detach();
    } else {
        std::thread([uroot]() {
            g_workerActive.store(true);
            std::wstring d1, d2;
            std::wstring args = L"--worker-uninstall --target \"" + uroot + L"\"";
            if (LaunchElevatedWorkerPipe(args, d1, d2)) {
                g_deferredCleanupRoot = uroot;
            }
            g_workerActive.store(false);
        }).detach();
    }
}

void HandleWorkerJson(const std::wstring& json) {
    std::wstring ev = ExtractJsonString(json, L"event");
    if (ev == L"extract_progress") {
        int pct = ExtractJsonInt(json, L"percent", 10);
        g_extractTarget = std::clamp(pct / 100.0f, 0.08f, 0.98f);
        std::wstring lbl = ExtractJsonString(json, L"label");
        if (!lbl.empty() && g_view == ViewState::Splash) g_statusLabel = lbl;
    } else if (ev == L"extract_done") {
        g_extractTarget = 1.0f;
        g_extractDone.store(true);
    } else if (ev == L"install_progress") {
        g_targetPct = ExtractJsonInt(json, L"percent", g_targetPct);
        std::wstring lbl = ExtractJsonString(json, L"label");
        if (!lbl.empty()) g_statusLabel = lbl;
    } else if (ev == L"install_done") {
        std::wstring p = ExtractJsonString(json, L"path");
        std::wstring im = ExtractJsonString(json, L"image");
        if (!p.empty()) g_installedDir = p;
        if (!im.empty()) g_installedImage = im;
        g_targetPct = 100;
        g_displayPct = 100.0f;
        g_doneTitle = L"Installation complete";
        g_doneSubtitle = g_installedDir;
        SwitchView(g_hwnd, ViewState::Done);
    } else if (ev == L"uninstall_done") {
        g_targetPct = 100;
        g_displayPct = 100.0f;
        g_doneTitle = L"Uninstall complete";
        g_doneSubtitle = L"VPhantom has been removed.";
        SwitchView(g_hwnd, ViewState::Done);
    } else if (ev == L"install_error") {
        g_errorTitle = g_isUninstallFlow ? L"Uninstall failed" : L"Installation failed";
        std::wstring msg = ExtractJsonString(json, L"message");
        g_errorText = msg.empty() ? L"An unexpected setup error occurred." : msg;
        SwitchView(g_hwnd, ViewState::Error);
    }
}

void HandleControlClick(HWND hwnd, HitId id) {
    switch (id) {
        case HitId::BtnMin:
            ShowWindow(hwnd, SW_MINIMIZE);
            break;
        case HitId::BtnClose:
        case HitId::BtnDoneClose:
        case HitId::BtnErrorClose:
        case HitId::BtnCancelUninstall:
            g_cancelRequested.store(true);
            PostMessageW(hwnd, WM_CLOSE, 0, 0);
            break;
        case HitId::BtnBrowse: {
            std::wstring picked = PickFolderDialog(hwnd, g_installPath);
            if (!picked.empty()) {
                if (picked.size() < 9 || _wcsicmp(picked.substr(picked.size() - 8).c_str(), L"VPhantom") != 0) {
                    if (picked.back() != L'\\') picked += L'\\';
                    picked += L"VPhantom";
                }
                g_installPath = picked;
                g_freeSpaceGb = GetFreeSpaceGb(g_installPath);
                g_freeSpaceStr = FormatGb(g_freeSpaceGb);
                InvalidateRect(hwnd, nullptr, FALSE);
            }
            break;
        }
        case HitId::ToggleShortcut:
            g_createShortcut = !g_createShortcut;
            WakeAnimation();
            break;
        case HitId::BtnInstall:
            StartInstallFlow(g_installPath, g_createShortcut);
            break;
        case HitId::BtnConfirmUninstall:
            StartUninstallFlow();
            break;
        case HitId::BtnRetry:
            SwitchView(hwnd, g_isUninstallFlow ? ViewState::Uninstall : ViewState::Setup);
            break;
        case HitId::BtnLaunch:
            if (!g_installedDir.empty()) {
                fs::path engineDir = fs::path(g_installedDir) / L"Engine";
                fs::path player = engineDir / L"VP-Launcher.exe";
                if (fs::exists(player)) {
                    ShellExecuteW(nullptr, L"open", player.c_str(), L"--instance Pie64", engineDir.c_str(), SW_SHOWNORMAL);
                }
            }
            PostMessageW(hwnd, WM_CLOSE, 0, 0);
            break;
        default:
            break;
    }
}

void StepAnimations(HWND hwnd, float dt) {
    bool keepGoing = false;

    auto damp = [&](float cur, float target, float speed) -> float {
        float k = 1.0f - std::exp(-speed * dt);
        float nxt = cur + (target - cur) * k;
        if (std::fabs(target - nxt) < 0.002f) return target;
        keepGoing = true;
        return nxt;
    };

    for (int i = 1; i < static_cast<int>(HitId::Count); ++i) {
        HitId hid = static_cast<HitId>(i);
        g_hoverAnim[i] = damp(g_hoverAnim[i], (g_hoverId == hid) ? 1.0f : 0.0f, 18.0f);
        g_pressAnim[i] = damp(g_pressAnim[i], (g_pressId == hid) ? 1.0f : 0.0f, 24.0f);
    }

    g_knobAnim = damp(g_knobAnim, g_createShortcut ? 1.0f : 0.0f, 20.0f);

    if (g_view == ViewState::Splash) {
        keepGoing = true;
        g_splashElapsed += dt;
        g_extractDisplay = damp(g_extractDisplay, g_extractTarget, 12.0f);

        if (g_splashPhase == SplashPhase::Masuk) {
            if (g_splashElapsed >= (kMasukFrames - 1) / kVideoFps) {
                g_splashPhase = g_extractDone.load() ? SplashPhase::Keluar : SplashPhase::Hold;
                if (g_splashPhase == SplashPhase::Keluar) {
                    g_splashElapsed = 0.0f;
                }
            }
        } else if (g_splashPhase == SplashPhase::Hold) {
            if (g_extractDone.load() && g_extractDisplay > 0.96f) {
                g_splashPhase = SplashPhase::Keluar;
                g_splashElapsed = 0.0f;
            }
        } else if (g_splashPhase == SplashPhase::Keluar) {
            g_hairlineOpacity = std::max(0.0f, g_hairlineOpacity - dt * 5.0f);
            float keluarDur = (kKeluarFrames - 1) / kVideoFps;
            if (g_splashElapsed > keluarDur * 0.68f) {
                g_chromeAlpha = std::min(1.0f, g_chromeAlpha + dt * 4.0f);
            }
            if (g_splashElapsed >= keluarDur * 0.90f) {
                g_splashPhase = SplashPhase::Finished;
                g_chromeAlpha = 1.0f;
                SwitchView(hwnd, ViewState::Setup);
            }
        }
    } else {
        g_chromeAlpha = 1.0f;
        if (g_cardReveal < 1.0f) {
            g_cardReveal = std::min(1.0f, g_cardReveal + dt * 3.4f);
            if (g_cardReveal < 1.0f) keepGoing = true;
        }
        if (g_view == ViewState::Progress) {
            keepGoing = true;
            g_spinnerDeg = std::fmod(g_spinnerDeg + dt * 230.0f, 360.0f);
            g_shimmerPos = std::fmod(g_shimmerPos + dt * 0.95f, 1.45f);
            g_displayPct = damp(g_displayPct, static_cast<float>(g_targetPct), 8.5f);
        } else if (g_view == ViewState::Done && g_checkDraw < 1.0f) {
            g_checkDraw = std::min(1.0f, g_checkDraw + dt * 3.1f);
            keepGoing = true;
        }
    }

    g_animating = keepGoing;
}

void RunVerifyCaptureSequence(HWND hwnd) {
    RECT rc{};
    GetClientRect(hwnd, &rc);
    int cw = rc.right - rc.left;
    int ch = rc.bottom - rc.top;
    fs::path capDir(g_captureDir);

    if (g_uninstallMode) {
        g_chromeAlpha = 1.0f; g_cardReveal = 1.0f;
        g_view = ViewState::Uninstall;
        CaptureViewToPng(capDir / L"08_uninstall.png", cw, ch);

        g_view = ViewState::Progress;
        g_progressTitle = L"Uninstalling VPhantom";
        g_statusLabel = L"Removing files & driver service...";
        g_displayPct = 68.0f; g_spinnerDeg = 75.0f;
        CaptureViewToPng(capDir / L"09_uninstall_progress.png", cw, ch);

        g_view = ViewState::Done;
        g_isUninstallFlow = true; g_checkDraw = 1.0f;
        g_doneTitle = L"Uninstall complete";
        g_doneSubtitle = L"VPhantom has been removed.";
        CaptureViewToPng(capDir / L"10_uninstall_done.png", cw, ch);
        PostMessageW(hwnd, WM_CLOSE, 0, 0);
        return;
    }

    // Splash Masuk (mid draw)
    g_view = ViewState::Splash; g_splashPhase = SplashPhase::Masuk;
    g_splashElapsed = 65.0f / kVideoFps; g_extractDisplay = 0.42f; g_hairlineOpacity = 1.0f;
    g_chromeAlpha = 0.0f;
    CaptureViewToPng(capDir / L"01_splash_masuk.png", cw, ch);

    // Splash Hold (VP full logo + extracting)
    g_splashPhase = SplashPhase::Hold; g_extractDisplay = 0.78f;
    CaptureViewToPng(capDir / L"02_splash_hold.png", cw, ch);

    // Splash Keluar (mid outro)
    g_splashPhase = SplashPhase::Keluar; g_splashElapsed = 72.0f / kVideoFps;
    g_hairlineOpacity = 0.0f; g_chromeAlpha = 0.25f;
    CaptureViewToPng(capDir / L"03_splash_keluar.png", cw, ch);

    // Setup Revealed
    g_chromeAlpha = 1.0f; g_cardReveal = 1.0f; g_knobAnim = 1.0f;
    g_view = ViewState::Setup;
    CaptureViewToPng(capDir / L"04_setup.png", cw, ch);

    // Progress
    g_view = ViewState::Progress;
    g_progressTitle = L"Installing VPhantom";
    g_statusLabel = L"Deploying VPhantom engine...";
    g_displayPct = 62.0f; g_spinnerDeg = 45.0f;
    CaptureViewToPng(capDir / L"05_progress.png", cw, ch);

    // Done
    g_view = ViewState::Done;
    g_isUninstallFlow = false; g_checkDraw = 1.0f;
    g_doneTitle = L"Installation complete";
    g_doneSubtitle = g_installPath;
    CaptureViewToPng(capDir / L"06_done.png", cw, ch);

    // Error
    g_view = ViewState::Error;
    g_errorTitle = L"Installation failed";
    g_errorText = L"Insufficient disk space on the target drive.";
    CaptureViewToPng(capDir / L"07_error.png", cw, ch);

    PostMessageW(hwnd, WM_CLOSE, 0, 0);
}

LRESULT CALLBACK WndProc(HWND hwnd, UINT msg, WPARAM wParam, LPARAM lParam) {
    switch (msg) {
        case WM_ERASEBKGND:
            return 1;

        case WM_PAINT: {
            PAINTSTRUCT ps{};
            HDC hdc = BeginPaint(hwnd, &ps);
            RECT rc{};
            GetClientRect(hwnd, &rc);
            int w = rc.right - rc.left;
            int h = rc.bottom - rc.top;
            if (w > 0 && h > 0) {
                PresentToHDC(hdc, w, h);
            }
            EndPaint(hwnd, &ps);
            return 0;
        }

        case WM_MOUSEMOVE: {
            if (!g_trackingMouse) {
                TRACKMOUSEEVENT tme{ sizeof(tme), TME_LEAVE, hwnd, 0 };
                TrackMouseEvent(&tme);
                g_trackingMouse = true;
            }
            RECT rc{};
            GetClientRect(hwnd, &rc);
            float scale = rc.right > 0 ? static_cast<float>(rc.right) / static_cast<float>(GetLogicalW()) : 1.0f;
            float lx = static_cast<float>(static_cast<short>(LOWORD(lParam))) / scale;
            float ly = static_cast<float>(static_cast<short>(HIWORD(lParam))) / scale;
            HitId hit = HitTestLogical(lx, ly);
            if (hit != g_hoverId) {
                g_hoverId = hit;
                WakeAnimation();
            }
            return 0;
        }

        case WM_MOUSELEAVE:
            g_trackingMouse = false;
            if (g_hoverId != HitId::None || g_pressId != HitId::None) {
                g_hoverId = HitId::None;
                g_pressId = HitId::None;
                WakeAnimation();
            }
            return 0;

        case WM_SETCURSOR:
            if (LOWORD(lParam) == HTCLIENT) {
                bool hand = (g_hoverId != HitId::None && g_hoverId != HitId::TitleDrag);
                SetCursor(LoadCursorW(nullptr, hand ? IDC_HAND : IDC_ARROW));
                return TRUE;
            }
            return DefWindowProcW(hwnd, msg, wParam, lParam);

        case WM_LBUTTONDOWN: {
            RECT rc{};
            GetClientRect(hwnd, &rc);
            float scale = rc.right > 0 ? static_cast<float>(rc.right) / static_cast<float>(GetLogicalW()) : 1.0f;
            float lx = static_cast<float>(static_cast<short>(LOWORD(lParam))) / scale;
            float ly = static_cast<float>(static_cast<short>(HIWORD(lParam))) / scale;
            HitId hit = HitTestLogical(lx, ly);
            if (hit == HitId::TitleDrag) {
                ReleaseCapture();
                SendMessageW(hwnd, WM_NCLBUTTONDOWN, HTCAPTION, 0);
                return 0;
            }
            if (hit != HitId::None) {
                g_pressId = hit;
                SetCapture(hwnd);
                WakeAnimation();
            }
            return 0;
        }

        case WM_LBUTTONUP: {
            HitId wasPressed = g_pressId;
            if (GetCapture() == hwnd) ReleaseCapture();
            g_pressId = HitId::None;
            RECT rc{};
            GetClientRect(hwnd, &rc);
            float scale = rc.right > 0 ? static_cast<float>(rc.right) / static_cast<float>(GetLogicalW()) : 1.0f;
            float lx = static_cast<float>(static_cast<short>(LOWORD(lParam))) / scale;
            float ly = static_cast<float>(static_cast<short>(HIWORD(lParam))) / scale;
            HitId upHit = HitTestLogical(lx, ly);
            WakeAnimation();
            if (wasPressed != HitId::None && wasPressed == upHit) {
                HandleControlClick(hwnd, upHit);
            }
            return 0;
        }

        case WM_KEYDOWN:
            if (wParam == VK_ESCAPE && g_view != ViewState::Progress && g_view != ViewState::Splash) {
                PostMessageW(hwnd, WM_CLOSE, 0, 0);
            } else if (wParam == VK_RETURN) {
                if (g_view == ViewState::Setup) HandleControlClick(hwnd, HitId::BtnInstall);
                else if (g_view == ViewState::Done) HandleControlClick(hwnd, g_isUninstallFlow ? HitId::BtnDoneClose : HitId::BtnLaunch);
                else if (g_view == ViewState::Error) HandleControlClick(hwnd, HitId::BtnRetry);
            }
            return 0;

        case WM_TIMER:
            if (wParam == 3 && !g_captureDir.empty()) {
                KillTimer(hwnd, 3);
                RunVerifyCaptureSequence(hwnd);
            }
            return 0;

        case WM_APP_WORKER_EVENT: {
            std::unique_ptr<std::wstring> payload(reinterpret_cast<std::wstring*>(lParam));
            if (payload) {
                HandleWorkerJson(*payload);
                WakeAnimation();
            }
            return 0;
        }

        case WM_CLOSE:
            g_cancelRequested.store(true);
            DestroyWindow(hwnd);
            return 0;

        case WM_DESTROY:
            g_animating = false;
            PostQuitMessage(0);
            return 0;

        default:
            return DefWindowProcW(hwnd, msg, wParam, lParam);
    }
}

} // namespace

int WINAPI wWinMain(HINSTANCE hInstance, HINSTANCE, PWSTR, int) {
    SetProcessDpiAwarenessContext(DPI_AWARENESS_CONTEXT_PER_MONITOR_AWARE_V2);
    CoInitializeEx(nullptr, COINIT_APARTMENTTHREADED);
    QueryPerformanceFrequency(&g_qpcFreq);
    timeBeginPeriod(1);

    bool workerInstall = false;
    bool workerUninstall = false;
    std::wstring pipeName, targetArg, imageArg, stagingArg, sevenZrArg, srcArg;
    bool shortcutArg = true;
    bool archArg = false;
    bool fromPkgArg = false;

    int argc = 0;
    if (LPWSTR* argv = CommandLineToArgvW(GetCommandLineW(), &argc)) {
        for (int i = 1; i < argc; ++i) {
            auto hasNext = [&]() { return i + 1 < argc; };
            if (_wcsicmp(argv[i], L"--verify-capture") == 0 && hasNext()) {
                g_captureDir = argv[++i];
            } else if (_wcsicmp(argv[i], L"--verify-install") == 0 && hasNext()) {
                g_verifyInstallDir = argv[++i];
            } else if (_wcsicmp(argv[i], L"--uninstall") == 0) {
                g_uninstallMode = true;
            } else if (_wcsicmp(argv[i], L"--silent") == 0) {
                g_silentMode = true;
            } else if (_wcsicmp(argv[i], L"--worker-install") == 0) {
                workerInstall = true;
            } else if (_wcsicmp(argv[i], L"--worker-uninstall") == 0) {
                workerUninstall = true;
            } else if (_wcsicmp(argv[i], L"--pipe") == 0 && hasNext()) {
                pipeName = argv[++i];
            } else if (_wcsicmp(argv[i], L"--target") == 0 && hasNext()) {
                targetArg = argv[++i];
            } else if (_wcsicmp(argv[i], L"--image") == 0 && hasNext()) {
                imageArg = argv[++i];
            } else if (_wcsicmp(argv[i], L"--shortcut") == 0 && hasNext()) {
                shortcutArg = (_wcsicmp(argv[++i], L"0") != 0);
            } else if (_wcsicmp(argv[i], L"--staging") == 0 && hasNext()) {
                stagingArg = argv[++i];
            } else if (_wcsicmp(argv[i], L"--runtime-7zr") == 0 && hasNext()) {
                sevenZrArg = argv[++i];
            } else if (_wcsicmp(argv[i], L"--source") == 0 && hasNext()) {
                srcArg = argv[++i];
            } else if (_wcsicmp(argv[i], L"--is-arch") == 0 && hasNext()) {
                archArg = (_wcsicmp(argv[++i], L"1") == 0);
            } else if (_wcsicmp(argv[i], L"--from-pkg") == 0 && hasNext()) {
                fromPkgArg = (_wcsicmp(argv[++i], L"1") == 0);
            }
        }
        LocalFree(argv);
    }

    g_exePath = GetSelfExePath();
    g_exeDir = GetExeDirectory();
    g_stagingDir = stagingArg.empty() ? GetStagingDirectory() : stagingArg;

    bool hasPkg = LoadEmbeddedPackageIndex();
    if (!g_uninstallMode && !workerInstall && !workerUninstall && !hasPkg) {
        std::wstring fnLower = vpsys::ToLower(fs::path(g_exePath).filename().wstring());
        if (fnLower.find(L"uninstall") != std::wstring::npos) {
            g_uninstallMode = true;
        }
    }

    if (workerInstall || workerUninstall) {
        if (!pipeName.empty()) {
            g_pipeOut = CreateFileW(pipeName.c_str(), GENERIC_WRITE, 0, nullptr, OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, nullptr);
        }
        if (!sevenZrArg.empty()) {
            g_sevenZrPath = sevenZrArg;
        } else {
            EnsureRuntimeResources();
        }
        ScanAvailableImages();
        if (workerInstall) {
            RunInstallWorker(targetArg, imageArg, shortcutArg, srcArg, archArg, fromPkgArg);
        } else {
            RunUninstallWorker(targetArg);
        }
        if (g_pipeOut != INVALID_HANDLE_VALUE) {
            CloseHandle(g_pipeOut);
            g_pipeOut = INVALID_HANDLE_VALUE;
        }
        timeEndPeriod(1);
        CoUninitialize();
        return g_workerFailed.load() ? 1 : 0;
    }

    if (g_uninstallMode) {
        std::wstring regLoc = vpsys::RegReadString(HKEY_LOCAL_MACHINE, L"SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Uninstall\\VPhantom", L"InstallLocation");
        if (!regLoc.empty()) {
            g_uninstallRoot = regLoc;
        } else {
            fs::path p(g_exeDir);
            g_uninstallRoot = (_wcsicmp(p.filename().c_str(), L"Engine") == 0) ? p.parent_path().wstring() : g_exeDir;
        }
        if (g_silentMode) {
            if (!IsUserAnAdmin()) {
                SHELLEXECUTEINFOW sei{ sizeof(sei) };
                sei.fMask = SEE_MASK_NOCLOSEPROCESS;
                sei.lpVerb = L"runas";
                sei.lpFile = g_exePath.c_str();
                sei.lpParameters = L"--uninstall --silent";
                sei.nShow = SW_HIDE;
                if (ShellExecuteExW(&sei) && sei.hProcess) {
                    WaitForSingleObject(sei.hProcess, INFINITE);
                    CloseHandle(sei.hProcess);
                }
            } else {
                RunUninstallWorker(g_uninstallRoot);
                if (!g_deferredCleanupRoot.empty()) {
                    std::wstring cmd = L"C:\\Windows\\System32\\cmd.exe /c ping 127.0.0.1 -n 2 >nul & rmdir /s /q \"" + g_deferredCleanupRoot + L"\" & rmdir /s /q \"" + g_stagingDir + L"\"";
                    STARTUPINFOW si{ sizeof(si) };
                    PROCESS_INFORMATION pi{};
                    std::vector<wchar_t> cb(cmd.begin(), cmd.end()); cb.push_back(L'\0');
                    if (CreateProcessW(nullptr, cb.data(), nullptr, nullptr, FALSE, CREATE_NO_WINDOW, nullptr, nullptr, &si, &pi)) {
                        CloseHandle(pi.hThread);
                        CloseHandle(pi.hProcess);
                    }
                }
            }
            timeEndPeriod(1);
            CoUninitialize();
            return 0;
        }
    }

    EnsureRuntimeResources();
    ScanAvailableImages();

    Gdiplus::GdiplusStartupInput gdipIn{};
    Gdiplus::GdiplusStartup(&g_gdipToken, &gdipIn, nullptr);
    g_bmpLogo = LoadBitmapFromResource(IDR_UI_LOGO_PNG, true);
    if (!g_uninstallMode) {
        g_bmpMasukSrc  = LoadBitmapFromResource(IDR_UI_ANIM_MASUK, true);
        g_bmpKeluarSrc = LoadBitmapFromResource(IDR_UI_ANIM_KELUAR, true);
    }

    if (g_uninstallMode) {
        g_isUninstallFlow = true;
        g_view = ViewState::Uninstall;
        g_chromeAlpha = 1.0f;
        g_cardReveal = 0.0f;
    } else {
        g_isUninstallFlow = false;
        g_view = ViewState::Splash;
        g_splashPhase = SplashPhase::Masuk;
        g_splashElapsed = 0.0f;
        g_chromeAlpha = 0.0f;
        g_installPath = GetDefaultInstallPath();
        g_freeSpaceGb = GetFreeSpaceGb(g_installPath);
        g_freeSpaceStr = FormatGb(g_freeSpaceGb);
    }

    WNDCLASSEXW wc{};
    wc.cbSize = sizeof(wc);
    wc.lpfnWndProc = WndProc;
    wc.hInstance = hInstance;
    wc.hIcon = LoadIconW(hInstance, MAKEINTRESOURCEW(1));
    wc.hCursor = LoadCursorW(nullptr, IDC_ARROW);
    wc.lpszClassName = L"VPhantomNativeSetupWnd";
    RegisterClassExW(&wc);

    UINT dpi = GetDpiForSystem();
    int w = MulDiv(GetLogicalW(), dpi, 96);
    int h = MulDiv(GetLogicalH(), dpi, 96);

    RECT wa{};
    SystemParametersInfoW(SPI_GETWORKAREA, 0, &wa, 0);
    int x = wa.left + ((wa.right - wa.left) - w) / 2;
    int y = wa.top + ((wa.bottom - wa.top) - h) / 2;

    g_hwnd = CreateWindowExW(
        WS_EX_APPWINDOW,
        wc.lpszClassName,
        g_uninstallMode ? L"VPhantom Uninstaller" : L"VPhantom Setup",
        WS_POPUP | WS_MINIMIZEBOX | WS_VISIBLE,
        x, y, w, h,
        nullptr, nullptr, hInstance, nullptr
    );
    if (!g_hwnd) {
        Gdiplus::GdiplusShutdown(g_gdipToken);
        timeEndPeriod(1);
        CoUninitialize();
        return 1;
    }

    DWORD cornerPref = 2; // DWMWCP_ROUND
    DwmSetWindowAttribute(g_hwnd, 33, &cornerPref, sizeof(cornerPref));
    BOOL darkMode = TRUE;
    DwmSetWindowAttribute(g_hwnd, 20, &darkMode, sizeof(darkMode));
    MARGINS shadow{ 1, 1, 1, 1 };
    DwmExtendFrameIntoClientArea(g_hwnd, &shadow);

    EnsureOffscreenBuffers(w, h);
    PresentFrame(g_hwnd);

    int exitCode = 0;
    if (!g_captureDir.empty()) {
        SetTimer(g_hwnd, 3, 180, nullptr);
        MSG msg{};
        while (GetMessageW(&msg, nullptr, 0, 0) > 0) {
            TranslateMessage(&msg);
            DispatchMessageW(&msg);
        }
        exitCode = static_cast<int>(msg.wParam);
    } else {
        WakeAnimation();
        if (!g_uninstallMode) {
            std::thread(RunStagingWorker).detach();
        }
        MSG msg{};
        bool running = true;
        while (running) {
            while (PeekMessageW(&msg, nullptr, 0, 0, PM_REMOVE)) {
                if (msg.message == WM_QUIT) {
                    running = false;
                    exitCode = static_cast<int>(msg.wParam);
                    break;
                }
                TranslateMessage(&msg);
                DispatchMessageW(&msg);
            }
            if (!running) break;

            if (g_animating && IsWindowVisible(g_hwnd) && !IsIconic(g_hwnd)) {
                LARGE_INTEGER now{};
                QueryPerformanceCounter(&now);
                float dt = static_cast<float>(now.QuadPart - g_qpcLast.QuadPart) / static_cast<float>(g_qpcFreq.QuadPart);
                g_qpcLast = now;
                dt = std::clamp(dt, 0.001f, 0.033f);
                StepAnimations(g_hwnd, dt);
                PresentFrame(g_hwnd);
                DwmFlush();
            } else {
                WaitMessage();
            }
        }
    }

    ReleaseOffscreenBuffers();
    g_fonts = FontCache{};
    g_bmpLogo.reset();
    g_bmpMasukSrc.reset();
    g_bmpKeluarSrc.reset();
    Gdiplus::GdiplusShutdown(g_gdipToken);
    timeEndPeriod(1);
    CoUninitialize();

    if (!g_deferredCleanupRoot.empty()) {
        std::wstring cmd = L"C:\\Windows\\System32\\cmd.exe /c ping 127.0.0.1 -n 2 >nul & rmdir /s /q \"" + g_deferredCleanupRoot + L"\" & rmdir /s /q \"" + g_stagingDir + L"\"";
        STARTUPINFOW si{ sizeof(si) };
        PROCESS_INFORMATION pi{};
        std::vector<wchar_t> cb(cmd.begin(), cmd.end()); cb.push_back(L'\0');
        if (CreateProcessW(nullptr, cb.data(), nullptr, nullptr, FALSE, CREATE_NO_WINDOW, nullptr, nullptr, &si, &pi)) {
            CloseHandle(pi.hThread);
            CloseHandle(pi.hProcess);
        }
    }
    return exitCode;
}
