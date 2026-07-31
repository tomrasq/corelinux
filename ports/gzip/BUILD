#!/bin/sh
# ports/gzip/BUILD

PKG_NAME="gzip"
PKG_VERSION="1.14"

build() (
    if [ -d build ]; then
        rm -rf build
    fi

    mkdir -p build
    cd build

    ../configure \
        --host=x86_64-corelinux-linux-gnu \
        --prefix=/usr \
        --disable-nls

    make -j$(nproc)
)

package() (
    cd build
    make DESTDIR="$PKG_DEST" install
)
