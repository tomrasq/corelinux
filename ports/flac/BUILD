#!/bin/sh
# ports/flac/BUILD

PKG_NAME="flac"
PKG_VERSION="1.5.0"
PKG_URL="https://ftp.osuosl.org/pub/xiph/releases/flac/flac-1.5.0.tar.xz"

build() (
    ./configure \
        --prefix=/usr \
        --sysconfdir=/etc \
        --localstatedir=/var \
        --disable-static \
        --disable-nls

    make
)

package() (
    make DESTDIR="$PKG_DEST" install
)
