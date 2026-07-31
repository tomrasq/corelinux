#!/bin/sh
# ports/acl/BUILD

PKG_NAME="acl"
PKG_VERSION="2.4.0"

build() (
    make clean

    ./configure \
            --prefix=/usr \
            --disable-static \
            --libexecdir=/usr/lib \
            --sysconfdir=/etc

    make
)

package() (
    make DESTDIR="$PKG_DEST" install
)
