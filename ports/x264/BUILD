#!/bin/sh
# ports/x264/BUILD

PKG_NAME="x264"
PKG_VERSION="master"

build() (
    ./configure --prefix=/usr --enable-shared --enable-pic

    make
)

package() (
    make DESTDIR="$PKG_DEST" install
)
