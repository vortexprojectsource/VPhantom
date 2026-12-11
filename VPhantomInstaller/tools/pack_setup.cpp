// tools/pack_setup.cpp
// Builds a single self-contained VPhantom-Setup.exe by appending payload archives
// plus a 64-bit VPHPKG01 TOC trailer onto VPhantomInstaller.exe.

#include <windows.h>
#include <cstdint>
#include <cstring>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <sstream>
#include <string>
#include <vector>

namespace fs = std::filesystem;

namespace {

struct InputSpec {
    std::string pkgName;
    fs::path filePath;
    uint64_t skipOffset = 0;
    uint64_t readSize = 0;
    uint64_t installedSize = 0;
};

struct TocEntry {
    std::string pkgName;
    uint64_t offset = 0;
    uint64_t size = 0;
    uint64_t installedSize = 0;
};

bool CopySlice(HANDLE dst, uint64_t& dstPos, const fs::path& srcPath, uint64_t skipOffset, uint64_t expectedSize) {
    HANDLE src = CreateFileW(srcPath.c_str(), GENERIC_READ, FILE_SHARE_READ, nullptr, OPEN_EXISTING, FILE_FLAG_SEQUENTIAL_SCAN, nullptr);
    if (src == INVALID_HANDLE_VALUE) {
        std::wcerr << L"Failed to open input: " << srcPath.wstring() << L"\n";
        return false;
    }

    LARGE_INTEGER liFileSize{};
    if (!GetFileSizeEx(src, &liFileSize)) {
        CloseHandle(src);
        return false;
    }
    uint64_t totalFile = static_cast<uint64_t>(liFileSize.QuadPart);
    if (skipOffset > totalFile) {
        CloseHandle(src);
        return false;
    }
    uint64_t toCopy = expectedSize > 0 ? expectedSize : (totalFile - skipOffset);
    if (skipOffset + toCopy > totalFile) {
        CloseHandle(src);
        return false;
    }

    LARGE_INTEGER liSeek{};
    liSeek.QuadPart = static_cast<LONGLONG>(skipOffset);
    if (!SetFilePointerEx(src, liSeek, nullptr, FILE_BEGIN)) {
        CloseHandle(src);
        return false;
    }

    constexpr size_t kBufSize = 8 * 1024 * 1024;
    std::vector<char> buf(kBufSize);
    uint64_t remaining = toCopy;
    while (remaining > 0) {
        DWORD chunk = static_cast<DWORD>(remaining > kBufSize ? kBufSize : remaining);
        DWORD got = 0;
        if (!ReadFile(src, buf.data(), chunk, &got, nullptr) || got == 0) {
            CloseHandle(src);
            return false;
        }
        DWORD wrote = 0;
        if (!WriteFile(dst, buf.data(), got, &wrote, nullptr) || wrote != got) {
            CloseHandle(src);
            return false;
        }
        remaining -= got;
        dstPos += got;
    }

    CloseHandle(src);
    return true;
}

uint64_t FolderBytes(const fs::path& dir) {
    std::error_code ec;
    uint64_t total = 0;
    for (const auto& e : fs::recursive_directory_iterator(dir, ec)) {
        if (e.is_regular_file(ec)) total += e.file_size(ec);
    }
    return total;
}

uint64_t FindSevenZipSignature(const fs::path& exePath, uint64_t& outPhysicalSize) {
    outPhysicalSize = 0;
    HANDLE h = CreateFileW(exePath.c_str(), GENERIC_READ, FILE_SHARE_READ, nullptr, OPEN_EXISTING, FILE_FLAG_SEQUENTIAL_SCAN, nullptr);
    if (h == INVALID_HANDLE_VALUE) return UINT64_MAX;

    LARGE_INTEGER li{};
    GetFileSizeEx(h, &li);
    uint64_t total = static_cast<uint64_t>(li.QuadPart);

    // Search first 2 MiB for 7z signature 37 7A BC AF 27 1C
    size_t scanLen = static_cast<size_t>(total < (2 * 1024 * 1024) ? total : (2 * 1024 * 1024));
    std::vector<uint8_t> hdr(scanLen);
    DWORD got = 0;
    ReadFile(h, hdr.data(), static_cast<DWORD>(scanLen), &got, nullptr);
    CloseHandle(h);

    const uint8_t sig[6] = { 0x37, 0x7A, 0xBC, 0xAF, 0x27, 0x1C };
    for (size_t i = 0; i + 32 <= got; ++i) {
        if (std::memcmp(hdr.data() + i, sig, 6) == 0 && hdr[i + 6] == 0x00 && hdr[i + 7] >= 0x02 && hdr[i + 7] <= 0x05) {
            uint64_t nextOff = 0;
            uint64_t nextSz = 0;
            std::memcpy(&nextOff, hdr.data() + i + 12, sizeof(uint64_t));
            std::memcpy(&nextSz, hdr.data() + i + 20, sizeof(uint64_t));
            uint64_t rem = total - static_cast<uint64_t>(i);
            if (nextOff > 0 && nextSz > 0 && nextOff < rem && nextSz <= rem - 32 - nextOff && (32 + nextOff + nextSz) == rem) {
                outPhysicalSize = rem;
                return static_cast<uint64_t>(i);
            }
        }
    }
    return UINT64_MAX;
}

} // namespace

int wmain(int argc, wchar_t** argv) {
    if (argc < 4) {
        std::wcerr << L"Usage: VPhantomPacker <stub.exe> <project_dir> <out_setup.exe>\n";
        return 1;
    }

    fs::path stubPath = argv[1];
    fs::path projectDir = argv[2];
    fs::path outPath = argv[3];
    fs::path rootDir = projectDir.parent_path();
    fs::path installerDir = projectDir / L"Installer";
    fs::path extractedDir = rootDir / L"Extracted VPhantom";
    {
        std::error_code ecTmp;
        if (!fs::exists(extractedDir, ecTmp)) extractedDir = rootDir / L"Extracted BlueStacks";
    }
    fs::path imagesDir = projectDir / L"Images";
    {
        std::error_code ecTmp;
        if (!fs::exists(imagesDir, ecTmp)) imagesDir = extractedDir / L"Images";
    }

    std::vector<InputSpec> specs;

    auto addSimple = [&](const std::string& name, const fs::path& p) {
        std::error_code ec;
        if (fs::exists(p, ec)) {
            uint64_t sz = fs::file_size(p, ec);
            specs.push_back({ name, p, 0, sz, sz });
        }
    };

    addSimple("CommonInstallUtils.zip", installerDir / L"CommonInstallUtils.zip");
    addSimple("PD.zip", installerDir / L"PD.zip");
    addSimple("PF.zip", installerDir / L"PF.zip");

    const char* imgs[] = { "Pie64" };
    for (const char* id : imgs) {
        std::wstring wid(id, id + std::strlen(id));
        fs::path archiveFile = imagesDir / (wid + L".7z");
        std::error_code ec;
        if (fs::is_regular_file(archiveFile, ec)) {
            uint64_t phys = fs::file_size(archiveFile, ec);
            uint64_t unpacked = FolderBytes(imagesDir / wid);
            if (unpacked == 0) unpacked = phys * 3;
            specs.push_back({ std::string("Images/") + id + ".7z", archiveFile, 0, phys, unpacked });
            continue;
        }
        fs::path foundExe;
        for (const auto& e : fs::directory_iterator(extractedDir, ec)) {
            if (!e.is_regular_file(ec)) continue;
            std::wstring fn = e.path().filename().wstring();
            if (fn.rfind(wid + L"_", 0) == 0 && e.path().extension() == L".exe") {
                foundExe = e.path();
                break;
            }
        }
        if (foundExe.empty()) {
            std::wcerr << L"Warning: missing image archive for " << wid << L"\n";
            continue;
        }
        uint64_t phys = 0;
        uint64_t sigOff = FindSevenZipSignature(foundExe, phys);
        if (sigOff == UINT64_MAX) {
            std::wcerr << L"Failed to locate 7z signature in " << foundExe.wstring() << L"\n";
            return 2;
        }
        uint64_t unpacked = FolderBytes(imagesDir / wid);
        if (unpacked == 0) unpacked = phys * 3;
        specs.push_back({ std::string("Images/") + id + ".7z", foundExe, sigOff, phys, unpacked });
    }

    std::error_code ec;
    fs::remove(outPath, ec);

    HANDLE dst = CreateFileW(outPath.c_str(), GENERIC_WRITE, 0, nullptr, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, nullptr);
    if (dst == INVALID_HANDLE_VALUE) {
        std::wcerr << L"Failed to create output: " << outPath.wstring() << L"\n";
        return 3;
    }

    uint64_t cursor = 0;
    if (!CopySlice(dst, cursor, stubPath, 0, 0)) {
        CloseHandle(dst);
        return 4;
    }
    std::cout << "Stub written: " << cursor << " bytes\n";

    std::vector<TocEntry> toc;
    for (const auto& s : specs) {
        uint64_t startOff = cursor;
        if (!CopySlice(dst, cursor, s.filePath, s.skipOffset, s.readSize)) {
            CloseHandle(dst);
            return 5;
        }
        toc.push_back({ s.pkgName, startOff, cursor - startOff, s.installedSize });
        std::cout << "Packed " << s.pkgName << " (" << (cursor - startOff) << " bytes @ " << startOff << ")\n";
    }

    std::ostringstream tocStream;
    for (const auto& t : toc) {
        tocStream << t.pkgName << "|" << t.offset << "|" << t.size << "|" << t.installedSize << "\n";
    }
    std::string tocStr = tocStream.str();
    uint64_t tocOffset = cursor;
    uint32_t tocSize = static_cast<uint32_t>(tocStr.size());

    DWORD wrote = 0;
    if (!WriteFile(dst, tocStr.data(), tocSize, &wrote, nullptr) || wrote != tocSize) {
        CloseHandle(dst);
        return 6;
    }
    cursor += tocSize;

#pragma pack(push, 1)
    struct Footer {
        char magic[8];
        uint64_t tocOffset;
        uint32_t tocSize;
        char tail[4];
    } footer{};
#pragma pack(pop)
    std::memcpy(footer.magic, "VPHPKG01", 8);
    footer.tocOffset = tocOffset;
    footer.tocSize = tocSize;
    std::memcpy(footer.tail, "VPE!", 4);

    if (!WriteFile(dst, &footer, sizeof(footer), &wrote, nullptr) || wrote != sizeof(footer)) {
        CloseHandle(dst);
        return 7;
    }
    cursor += sizeof(footer);

    CloseHandle(dst);
    std::cout << "Final installer built: " << cursor << " bytes\n";
    return 0;
}
