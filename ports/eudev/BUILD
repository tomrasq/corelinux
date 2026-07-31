#!/bin/sh
# ports/eudev/BUILD

PKG_NAME="eudev"
PKG_VERSION="3.2.14"

build() {
    ./configure \
            --prefix=/usr \
            --sysconfdir=/etc \
            --enable-split-usr

    make
}

package() {
    make DESTDIR="$PKG_DEST" install
}
