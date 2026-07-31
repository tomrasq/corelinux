#!/bin/sh
# ports/python/BUILD

PKG_NAME="python"
PKG_VERSION="3.13.14"

build() (
    make clean

    ./configure

    make -s -j $(nproc)
)

package() (
    make DESTDIR="$PKG_DEST" install
)
