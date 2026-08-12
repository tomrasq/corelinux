#!/bin/sh
# ports/bc/BUILD

PKG_NAME="bc"
PKG_VERSION="1.08.1"


build() (
    make clean

    ./configure \
        --prefix=/usr \
        --sysconfdir=/etc \
        --localstatedir=/var \
        --disable-static \

    MAKEINFO=true make
)

package() (
    make DESTDIR="$PKG_DEST" install
)
