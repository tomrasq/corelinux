#!/bin/sh
# ports/binutils/BUILD

PKG_NAME="binutils"
PKG_VERSION="2.46.1"

build () {
    (
    rm -rf build
    mkdir -p build && cd build

    # Explicitly clear and export to override the parent build script's exports
    export CPPFLAGS=""
    export LDFLAGS=""
    export CFLAGS="-O2 -pipe"
    export CXXFLAGS="-O2 -pipe"

    ../configure \
        --prefix=/usr \
        --libdir=/usr/lib \
        --with-sysroot="$CORELINUX_DIST" \
        --disable-nls \
        --disable-werror \
        --enable-gprofng=no

    make -j$(nproc)
    )
}

package () {
    (
    cd build
    make DESTDIR="$PKG_DEST" install
    )
}
