set(CMAKE_SYSTEM_NAME Linux)
set(CMAKE_SYSTEM_PROCESSOR aarch64)

find_program(M8_TRIMUI_AARCH64_CC NAMES aarch64-linux-gnu-gcc-12 REQUIRED)
set(CMAKE_C_COMPILER "${M8_TRIMUI_AARCH64_CC}" CACHE FILEPATH
    "TrimUI Brick AArch64 C compiler" FORCE)

set(CMAKE_C_FLAGS_INIT "-march=armv8-a+crc -mtune=cortex-a53 -O3 -fno-lto")
set(CMAKE_EXE_LINKER_FLAGS_INIT "-fno-lto")
set(CMAKE_SHARED_LINKER_FLAGS_INIT "-fno-lto")
set(CMAKE_INTERPROCEDURAL_OPTIMIZATION OFF)

# Ubuntu multiarch headers are under /usr/include and target libraries under
# /usr/lib/aarch64-linux-gnu, while the compiler sysroot is /usr/aarch64-linux-gnu.
set(CMAKE_FIND_ROOT_PATH "/usr/aarch64-linux-gnu" "/")
set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_PACKAGE ONLY)

set(ENV{PKG_CONFIG_LIBDIR}
    "/usr/lib/aarch64-linux-gnu/pkgconfig:/usr/share/pkgconfig")
set(ENV{PKG_CONFIG_SYSROOT_DIR} "/")
