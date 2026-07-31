#!/bin/sh
# ports/attr/BUILD

PKG_NAME="attr"
PKG_VERSION="2.6.0"

build() (
    make clean
    ./configure \
            --prefix=/usr \
            --disable-static \
            --sysconfdir=/etc

    make
)

package() (
    make DESTDIR="$PKG_DEST" install
)
