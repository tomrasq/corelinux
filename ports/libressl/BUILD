#!/bin/sh
# ports/libressl/BUILD

PKG_NAME="libressl"
PKG_VERSION="4.3.2"

build () {
    # Clean up any previous state
    make clean 2>/dev/null || true

    # LibreSSL uses standard autotools
    ./configure \
            --prefix=/usr \
            --sysconfdir=/etc \
            --localstatedir=/var \
            --disable-static \
            --enable-shared

    make
}

package () {
    make DESTDIR="$PKG_DEST" install
}
