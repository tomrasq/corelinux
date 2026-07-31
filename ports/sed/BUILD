#!/bin/sh
# ports/sed/BUILD

PKG_NAME="sed"
PKG_VERSION="4.10"

build () (
    unset CFLAGS CXXFLAGS LDFLAGS CPPFLAGS

    mkdir -p build
    cd build

    ../configure \
        --prefix=/usr \
        --bindir=/usr/bin \
        --with-sysroot="$CORELINUX_DIST" \
        --disable-nls

    make -j$(nproc)
)

package () (
    cd build
    make DESTDIR="$PKG_DEST" install
)
