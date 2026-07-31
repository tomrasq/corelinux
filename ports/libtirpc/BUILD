#!/bin/sh
# ports/coreutils/BUILD

PKG_NAME="libtirpc"
PKG_VERSION="1.3.7"

build() {
    ./configure

    make
}

package() {
    DESTDIR="$PKG_DEST" make install
}
