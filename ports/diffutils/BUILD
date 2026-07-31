#!/bin/sh
# ports/diffutils/BUILD

PKG_NAME="diffutils"
PKG_VERSION="3.12"

build() (
    make clean

    ./configure \
        --disable-nls \
        --prefix=/usr

    make
)

package() (
    make DESTDIR="$PKG_DEST" install
)
