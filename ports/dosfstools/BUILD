#!/bin/sh
# ports/dosfstools/BUILD

PKG_NAME="dosfstools"
PKG_VERSION="4.2"
PKG_URL="https://github.com/dosfstools/dosfstools/releases/download/v4.2/dosfstools-4.2.tar.gz"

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
