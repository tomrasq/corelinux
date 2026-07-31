#!/bin/sh
# ports/zip/BUILD

PKG_NAME="zip"
PKG_VERSION="3.0"
PKG_URL="https://downloads.sourceforge.net/infozip/zip30.tar.gz"

build() (
    # Clear stale cached flags from previous failed runs
    make -f unix/Makefile clean
    rm -f flags

    # 1. Patch unix/configure so GCC 14+ includes proper headers during probes
    sed -i 's|int main(){ char k; memset|#include <string.h>\nint main(){ char k; memset|' unix/configure
    sed -i 's|int main() { return closedir(opendir(".")); }|#include <dirent.h>\nint main() { return closedir(opendir(".")); }|' unix/configure

    # 2. Build with legacy C89 flags and explicit -DDIRENT
    make -f unix/Makefile \
        CC="gcc -std=gnu89 -fcommon" \
        LOCAL_ZIP="-DDIRENT -D_FILE_OFFSET_BITS=64" \
        generic_gcc
)

package() (
    mkdir -p "$PKG_DEST/usr/bin" "$PKG_DEST/usr/share/man/man1"
    make -f unix/Makefile \
        prefix="$PKG_DEST/usr" \
        BINDIR="$PKG_DEST/usr/bin" \
        MANDIR="$PKG_DEST/usr/share/man/man1" \
        install
)
