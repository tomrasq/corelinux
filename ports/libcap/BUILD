#!/bin/sh
# ports/libcap/BUILD

PKG_NAME="libcap"
PKG_VERSION="2.24"

build() (
    make clean && make
)

package() (
    make FAKEROOT="$PKG_DEST" \
        prefix=/usr \
        lib=lib \
        RAISE_SETFCAP=no \
        install
)
