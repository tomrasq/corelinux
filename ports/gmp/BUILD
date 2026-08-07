#!/bin/sh
# ports/gmp/BUILD

PKG_NAME="gmp"
PKG_VERSION="6.3.0"

build() (
    make clean
    CC="gcc -std=gnu17" ./configure --prefix=/usr

    make
)

package() (
    make DESTDIR="$PKG_DEST" install
)
