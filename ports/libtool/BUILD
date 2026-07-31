#!/bin/sh
# ports/libtool/BUILD

PKG_NAME="libtool"
PKG_VERSION="2.6.2"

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
        --enable-shared \
        --enable-static

    make -j$(nproc)
)

package() (
    cd build
    make DESTDIR="$PKG_DEST" install
)
