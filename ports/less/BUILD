#!/bin/sh
# ports/less/BUILD

PKG_NAME="less"
PKG_VERSION="710"
PKG_URL="https://greenwoodsoftware.com/less/less-704.tar.gz"

build() (
    make clean
    ./configure \
        --prefix=/usr \
        --sysconfdir=/etc \
        --localstatedir=/var
    make
)

package() (
    make DESTDIR="$PKG_DEST" install
)
