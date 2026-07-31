#!/bin/sh
# ports/libmnl/BUILD

PKG_NAME="libmnl"
PKG_VERSION="1.5.0"

build () {
    ./configure --prefix=/usr --enable-static
    make
}

package () {
    make DESTDIR="$PKG_DEST" SBINDIR=/usr/bin install
}
