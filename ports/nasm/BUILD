#!/bin/sh
# ports/nasm/BUILD

PKG_NAME="nasm"
PKG_VERSION="3.02"
PKG_URL="https://www.nasm.us/pub/nasm/releasebuilds/3.02/nasm-3.02.tar.xz"

build() (
    ./configure \
        --prefix=/usr

    make
)

package() (
    make DESTDIR="$PKG_DEST" install
)
