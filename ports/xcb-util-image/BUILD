#!/bin/sh
# ports/xcb-util-image/BUILD

PKG_NAME="xcb-util-image"
PKG_VERSION="0.4.1"

build() (
    ./configure --prefix=/usr
    make
)

package() (
    make DESTDIR="$PKG_DEST" install
)
