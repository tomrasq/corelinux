#!/bin/sh
# ports/bison/BUILD

PKG_NAME="bison"
PKG_VERSION="3.8"

build() (
    if [ -d build ]; then
        make -C build clean 2>/dev/null || true
        rm -rf build
    fi

    mkdir -p build
    cd build

    ../configure \
        --host=x86_64-corelinux-linux-gnu \
        --prefix=/usr \
        --docdir=/usr/share/doc/bison \
        --disable-nls

    make -j$(nproc)
)

package() (
    cd build
    make DESTDIR="$PKG_DEST" install
)
