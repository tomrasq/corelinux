#!/bin/sh
# ports/zstd/BUILD

PKG_NAME="zstd"
PKG_VERSION="1.5.7"

build() (
    # Clean previous build artifacts
    make clean 2>/dev/null || true

    # Build the library and binaries with parallel compilation
    make -j$(nproc) CC="${CC:-gcc}" PREFIX=/usr
)

package() (
    # Install binaries, headers, libraries, and libzstd.pc into $PKG_DEST
    make DESTDIR="$PKG_DEST" PREFIX=/usr install

    # Remove static library if generated to keep staging dynamic-only
    rm -f "$PKG_DEST/usr/lib/libzstd.a"

    # Remove NLS / manual pages if you want a minimal footprint, or keep man
)
