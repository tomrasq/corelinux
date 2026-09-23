#!/bin/sh
# ports/valgrind/BUILD

PKG_NAME="valgrind"
PKG_VERSION="3.27.1"
PKG_URL="https://sourceware.org/pub/valgrind/valgrind-3.27.1.tar.bz2"

build() (
    ./configure \
        --prefix=/usr \
        --sysconfdir=/etc \
        --localstatedir=/var \
        --disable-static

    make
)

package() (
    make DESTDIR="$PKG_DEST" install
)
