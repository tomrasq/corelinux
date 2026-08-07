#!/bin/sh
# ports/fftw/BUILD

PKG_NAME="fftw"
PKG_VERSION="3.3.11"

build() (
    ./configure \
        --prefix=/usr \
        --sysconfdir=/etc \
        --localstatedir=/var \
        --disable-static \
        --enable-float \
        --enable-shared

    make
)

package() (
    make DESTDIR="$PKG_DEST" install
)
