#!/bin/sh
# ports/gperf/BUILD

PKG_NAME="gperf"
PKG_VERSION="3.3"
PKG_URL="http://ftp.gnu.org/pub/gnu/gperf/gperf-3.3.tar.gz"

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
