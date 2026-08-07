#!/bin/sh
# ports/gdb/BUILD

PKG_NAME="gdb"
PKG_VERSION="17.2"

build() (
    make clean

    ./configure \
        --prefix=/usr \
        --sysconfdir=/etc

    make -j$(nproc)
)

package() (
    make DESTDIR="$PKG_DEST" install
)
