#!/bin/sh
# ports/unrar/BUILD

PKG_NAME="unrar"
PKG_VERSION="7.13.0"
PKG_URL="https://github.com/aawc/unrar/archive/refs/tags/v7.13.0.tar.gz"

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
