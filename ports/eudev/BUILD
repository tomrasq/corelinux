#!/bin/sh
# ports/eudev/BUILD

PKG_NAME="eudev"
PKG_VERSION="3.2.14"

build() {
    make clean

    export BLKID_CFLAGS="-I${SYSROOT}/usr/include/blkid"
    export BLKID_LIBS="-lblkid"
    ./configure \
        --prefix=/usr \
        --bindir=/usr/bin \
        --sbindir=/usr/sbin \
        --libdir=/usr/lib \
        --sysconfdir=/etc \
        --enable-split-usr \
        --enable-kmod \
        --enable-blkid \
        --disable-static \
        LIBS="-lblkid"

    make
}

package() {
    make DESTDIR="$PKG_DEST" install
}
