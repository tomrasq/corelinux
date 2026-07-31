#!/bin/sh
# ports/libxcrypt/BUILD

PKG_NAME="libxcrypt"
PKG_VERSION="4.5.2"

build() (
    make clean

    ./configure \
            --prefix=/usr \
            --disable-werror
    make
)

package() (
    make DESTDIR="$PKG_DEST" install
)
