cmake_minimum_required(VERSION 3.16)
project(lumen-browser-lite LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTOMOC ON)

find_package(Qt6 REQUIRED COMPONENTS Core Gui Quick Qml WebEngineQuick WebEngineCore)
# Qt Multimedia is NOT available on Ubuntu Touch 24.04 system image.
# Do not link it — otherwise the binary fails with:
#   libQt6Multimedia.so.6: cannot open shared object file
# QR scanner will simply report as unsupported.
# find_package(Qt6 QUIET COMPONENTS Multimedia)
find_package(ZXing QUIET)

add_executable(lumen-browser main.cpp)
target_link_libraries(lumen-browser PRIVATE
    Qt6::Core
    Qt6::Gui
    Qt6::Quick
    Qt6::Qml
    Qt6::WebEngineQuick
    Qt6::WebEngineCore
)

# Multimedia intentionally disabled for UT compatibility
# if(Qt6Multimedia_FOUND)
#     target_link_libraries(lumen-browser PRIVATE Qt6::Multimedia)
#     target_compile_definitions(lumen-browser PRIVATE HAS_QT_MULTIMEDIA=1)
# endif()

if(ZXing_FOUND)
    target_link_libraries(lumen-browser PRIVATE ZXing::ZXing)
    target_compile_definitions(lumen-browser PRIVATE HAS_ZXING=1)
    set_target_properties(lumen-browser PROPERTIES
        INSTALL_RPATH "$ORIGIN/lib"
        BUILD_WITH_INSTALL_RPATH TRUE
    )
    get_target_property(_zxing_loc ZXing::ZXing IMPORTED_LOCATION_NONE)
    if(NOT _zxing_loc)
        get_target_property(_zxing_loc ZXing::ZXing IMPORTED_LOCATION_RELEASE)
    endif()
    if(NOT _zxing_loc)
        get_target_property(_zxing_loc ZXing::ZXing IMPORTED_LOCATION)
    endif()
    if(_zxing_loc)
        get_filename_component(_zxing_dir "${_zxing_loc}" DIRECTORY)
        file(GLOB _zxing_libs "${_zxing_dir}/libZXing.so*")
        if(_zxing_libs)
            install(FILES ${_zxing_libs} DESTINATION lib)
        endif()
    endif()
endif()

if(DEFINED ENV{CLICK_ARCH} AND NOT "$ENV{CLICK_ARCH}" STREQUAL "")
    set(CLICK_ARCH "$ENV{CLICK_ARCH}")
elseif(DEFINED ENV{ARCH} AND NOT "$ENV{ARCH}" STREQUAL "")
    set(CLICK_ARCH "$ENV{ARCH}")
elseif(CMAKE_CXX_LIBRARY_ARCHITECTURE STREQUAL "aarch64-linux-gnu")
    set(CLICK_ARCH "arm64")
elseif(CMAKE_CXX_LIBRARY_ARCHITECTURE STREQUAL "arm-linux-gnueabihf")
    set(CLICK_ARCH "armhf")
elseif(CMAKE_CXX_LIBRARY_ARCHITECTURE STREQUAL "x86_64-linux-gnu")
    set(CLICK_ARCH "amd64")
else()
    set(CLICK_ARCH "@CLICK_ARCH@")
endif()

if(DEFINED ENV{CLICK_FRAMEWORK} AND NOT "$ENV{CLICK_FRAMEWORK}" STREQUAL "")
    set(CLICK_FRAMEWORK "$ENV{CLICK_FRAMEWORK}")
else()
    set(CLICK_FRAMEWORK "ubuntu-touch-24.04-2.x")
endif()

configure_file(manifest.json.in manifest.json @ONLY)

install(TARGETS lumen-browser RUNTIME DESTINATION .)
install(FILES
    ${CMAKE_CURRENT_BINARY_DIR}/manifest.json
    lumen.desktop
    lumen.apparmor
    DESTINATION .
)
install(DIRECTORY qml assets DESTINATION .)

