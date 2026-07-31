#!/bin/sh
# ports/findutils/BUILD

PKG_NAME="findutils"
PKG_VERSION="4.10.0"

build () (
    unset CFLAGS CXXFLAGS LDFLAGS CPPFLAGS

    mkdir -p build
    cd build

    ../configure \
        --prefix=/usr \
        --bindir=/usr/bin \
        --libexecdir=/usr/lib/findutils \
        --localstatedir=/var/build \
        --with-sysroot="$CORELINUX_DIST" \
        --disable-nls

    make -j$(nproc)
)

package () (
    cd build
    make DESTDIR="$PKG_DEST" install
)
