#!/bin/sh
# ports/libconfig/BUILD

PKG_NAME="libconfig"
PKG_VERSION="1.8.2"

build() (
    make clean

    autoreconf -fi

    ./configure \
        --prefix=/usr \
        --disable-doc

    make -j$(nproc)
)

package() (
    make DESTDIR="$PKG_DEST" install
)
