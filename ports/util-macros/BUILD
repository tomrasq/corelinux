#!/bin/sh
# ports/util-macros/BUILD

PKG_NAME="util-macros"
PKG_VERSION="1.20.2"
PKG_URL="https://xorg.freedesktop.org/archive/individual/util/util-macros-1.20.2.tar.xz"

build() (
    ./configure --prefix=/usr
    make
)

package() (
    make DESTDIR="$PKG_DEST" install
)
