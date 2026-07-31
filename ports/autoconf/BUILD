#!/bin/sh
# ports/autoconf/BUILD

PKG_NAME="autoconf"
PKG_VERSION="2.73"

build() (
    if [ -d build ]; then
        rm -rf build
    fi

    mkdir -p build
    cd build

    ../configure \
        --host=x86_64-corelinux-linux-gnu \
        --prefix=/usr \
        --sysconfdir=/etc

    make -j$(nproc)
)

package() (
    cd build
    make DESTDIR="$PKG_DEST" install
)
