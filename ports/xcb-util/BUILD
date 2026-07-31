#!/bin/sh
# ports/xcb-util/BUILD

PKG_NAME="xcb-util"
PKG_VERSION="0.4.1"

build() (
    ./configure --prefix=/usr
    make
)

package() (
    make DESTDIR="$PKG_DEST" install
)
