#!/bin/sh
# ports/mpfr/BUILD

PKG_NAME="mpfr"
PKG_VERSION="4.2.2"

build() (
    ./configure \
        --prefix=/usr

    make
)

package() (
    make DESTDIR="$PKG_DEST" install
)
