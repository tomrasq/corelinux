#!/bin/sh
# ports/xz/BUILD

PKG_NAME="xz"
PKG_VERSION="5.8.3"

build() (
    if [ -d build ]; then
        rm -rf build
    fi

    mkdir -p build
    cd build

    ../configure \
        --host=x86_64-corelinux-linux-gnu \
        --prefix=/usr \
        --sysconfdir=/etc \
        --localstatedir=/var \
        --disable-static \
        --disable-nls \
        --docdir=/usr/share/doc/xz

    make -j$(nproc)
)

package() (
    cd build
    make DESTDIR="$PKG_DEST" install
)
