cmake_minimum_required(VERSION 3.20)
project(VPhantomInstaller LANGUAGES CXX RC)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

set_source_files_properties(src/resource.rc PROPERTIES OBJECT_DEPENDS
    "${CMAKE_CURRENT_SOURCE_DIR}/src/resource_ids.h;${CMAKE_CURRENT_SOURCE_DIR}/src/app.manifest;${CMAKE_CURRENT_SOURCE_DIR}/../Installer/Assets/vphantom.ico;${CMAKE_CURRENT_SOURCE_DIR}/../Installer/ui/logo.png;${CMAKE_CURRENT_SOURCE_DIR}/../Installer/ui/anim_masuk.png;${CMAKE_CURRENT_SOURCE_DIR}/../Installer/ui/anim_keluar.png;${CMAKE_CURRENT_SOURCE_DIR}/../Installer/7zr.exe"
)

add_executable(VPhantomInstaller WIN32
    src/main.cpp
    src/resource.rc
)

target_compile_definitions(VPhantomInstaller PRIVATE
    UNICODE
    _UNICODE
    WIN32_LEAN_AND_MEAN
    NOMINMAX
)

if(MSVC)
    target_compile_options(VPhantomInstaller PRIVATE /W4 /O2 /EHsc /utf-8)
    target_link_options(VPhantomInstaller PRIVATE /MANIFEST:NO)
endif()

target_link_libraries(VPhantomInstaller PRIVATE
    user32
    gdi32
    gdiplus
    msimg32
    ole32
    oleaut32
    shell32
    shlwapi
    dwmapi
    comdlg32
    uuid
    advapi32
    winmm
)

add_executable(VPhantomPacker
    tools/pack_setup.cpp
)

target_compile_definitions(VPhantomPacker PRIVATE
    UNICODE
    _UNICODE
    WIN32_LEAN_AND_MEAN
    NOMINMAX
)

if(MSVC)
    target_compile_options(VPhantomPacker PRIVATE /W4 /O2 /EHsc /utf-8)
endif()
