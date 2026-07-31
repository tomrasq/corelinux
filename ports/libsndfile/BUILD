#!/bin/sh
# ports/libsndfile/BUILD

PKG_NAME="libsndfile"
PKG_VERSION="1.2.2"

build() (
    CFLAGS="-std=gnu11" ./configure \
        --prefix=/usr

    CFLAGS="$CFLAGS -std=gnu11" make
)

package() (
    make DESTDIR="$PKG_DEST" install
)
