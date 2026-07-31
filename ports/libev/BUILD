#!/bin/sh
# ports/libev/BUILD

PKG_NAME="libev"
PKG_VERSION="4.33"

build() (
    ./configure --prefix=/usr

    make
)

package() (
    make DESTDIR="$PKG_DEST" install
)
