#!/bin/sh
# ports/xclip/BUILD

PKG_NAME="xclip"
PKG_VERSION="0.13"

build() (
    autoreconf -i
    make clean

    ./configure --prefix=/usr

    make
)

package() (
    make DESTDIR="$PKG_DEST" install
)
