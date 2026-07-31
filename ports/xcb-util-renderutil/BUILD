#!/bin/sh
# ports/xcb-util-renderutil/BUILD

PKG_NAME="xcb-util-renderutil"
PKG_VERSION="0.3.10"

build() (
    ./configure --prefix=/usr

    make
)

package() (
    make DESTDIR="$PKG_DEST" install
)
