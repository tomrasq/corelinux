#!/bin/sh
# ports/grep/BUILD

PKG_NAME="grep"
PKG_VERSION="3.12"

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
