#!/bin/sh
# ports/libffi/BUILD

PKG_NAME="libffi"
PKG_VERSION="2.8.0"

build() (
    ./configure \
        --prefix=/usr \
        --sysconfdir=/etc \
        --localstatedir=/var \
        --disable-static

    make
)

package() (
    make DESTDIR="$PKG_DEST" install
)
