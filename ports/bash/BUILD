#!/bin/sh
# ports/bash/BUILD

PKG_NAME="bash"
PKG_VERSION="5.3"

build() (
    make distclean

    ./configure \
            --prefix=/usr \
            --sysconfdir=/etc \
            --localstatedir=/var \
            --disable-nls \
            --disable-rpath \
            --without-bash-malloc

    make -j4
)

package() (
    make DESTDIR="$PKG_DEST" install

    ln -sf bash "$PKG_DEST/usr/bin/sh"
)
