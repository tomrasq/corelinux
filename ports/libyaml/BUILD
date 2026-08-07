#!/bin/sh
# ports/libyaml/BUILD

PKG_NAME="libyaml"
PKG_VERSION="0.2.5"
PKG_URL="https://github.com/yaml/libyaml/releases/download/0.2.5/yaml-0.2.5.tar.gz"

build() (
    ./configure \
        --prefix=/usr \
        --sysconfdir=/etc \
        --disable-static

    make
)

package() (
    make DESTDIR="$PKG_DEST" install
)
