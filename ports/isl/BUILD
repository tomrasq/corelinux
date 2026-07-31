#!/bin/sh
# ports/isl/BUILD

PKG_NAME="isl"
PKG_VERSION="0.24"

build() (
    ./configure \
        --prefix=/usr \
        --disable-static \
        --with-gmp-prefix=/usr

    make
)

package() (
    make DESTDIR="$PKG_DEST" install
)
