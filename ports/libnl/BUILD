#!/bin/sh
PKG_NAME="libnl"
PKG_VER="3.12.0"

build () {
    ./configure \
        --prefix=/usr \
        --sysconfdir=/etc \
        --disable-static

    make
}

package () {
    make DESTDIR="$PKG_DEST" install
}
