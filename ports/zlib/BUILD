#!/bin/sh
# ports/zlib/BUILD

PKG_NAME="zlib"
PKG_VERSION="1.3.2"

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
        --disable-static

    make -j$(nproc)
)

package() (
    cd build
    make DESTDIR="$PKG_DEST" install
)
