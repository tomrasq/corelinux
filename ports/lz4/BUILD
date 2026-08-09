#!/bin/sh
# ports/lz4/BUILD

PKG_NAME="lz4"
PKG_VERSION="1.10.0"
PKG_URL="https://github.com/lz4/lz4/releases/download/v1.10.0/lz4-1.10.0.tar.gz"

build() (
    make clean && make
)

package() (
    make PREFIX=/usr DESTDIR="$PKG_DEST" install
)
