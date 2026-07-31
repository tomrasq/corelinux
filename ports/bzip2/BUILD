#!/bin/sh
# ports/bzip2/BUILD

PKG_NAME="bzip2"
PKG_VERSION="1.0.8"

build() (
    # bzip2 builds in-tree due to its custom Makefile setup

    # 1. Clean previous build artifacts
    make clean 2>/dev/null || true

    # 2. Build shared library first (-f Makefile-libbz2_so forces PIC)
    make -f Makefile-libbz2_so CC="${CC:-gcc}"

    # 3. Clean object files before building static lib & binaries
    make clean

    # 4. Build standard binaries and static library
    make CC="${CC:-gcc}" -j$(nproc)
)

package() (
    # Install binaries, libraries, and headers into $PKG_DEST
    make PREFIX="$PKG_DEST/usr" install

    # Install the shared library manually (Makefile-libbz2_so doesn't have an install target)
    mkdir -p "$PKG_DEST/usr/lib"
    cp -av libbz2.so.1.0* "$PKG_DEST/usr/lib/"
    ln -sf libbz2.so.1.0.8 "$PKG_DEST/usr/lib/libbz2.so.1.0"
    ln -sf libbz2.so.1.0.8 "$PKG_DEST/usr/lib/libbz2.so"

    # Fix relative symlinks in bin to ensure bzcmp, bzegrep, etc. work properly
    cd "$PKG_DEST/usr/bin"
    ln -sf bzdiff bzcmp
    ln -sf bzgrep bzegrep
    ln -sf bzgrep bzfgrep
    ln -sf bzmore bzless

        # Generate and install bzip2.pc for pkg-config
    mkdir -p "$PKG_DEST/usr/lib/pkgconfig"
    cat << 'EOF' > "$PKG_DEST/usr/lib/pkgconfig/bzip2.pc"
prefix=/usr
exec_prefix=${prefix}
libdir=${exec_prefix}/lib
includedir=${prefix}/include

Name: bzip2
Description: bzip2 loss-less data compression library
Version: 1.0.8
Libs: -L${libdir} -lbz2
Cflags: -I${includedir}
EOF
)
