#!/bin/sh
# ports/procps/BUILD

PKG_NAME="procps"
PKG_VERSION="4.0.6"

build() (
    ./autogen.sh

    ./configure \
        --prefix=/usr \
        --sysconfdir=/etc \
        --localstatedir=/var \
        --disable-static \
        --disable-nls

    make -j$(nproc)
)

package() (
    make DESTDIR="$PKG_DEST" install
)
