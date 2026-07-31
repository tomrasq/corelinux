#!/bin/sh
# ports/bash/BUILD

PKG_NAME="bash"
PKG_VERSION="5.3"

build() (
    make distclean

    ./configure \
            --prefix=/usr \
            --bindir=/bin \
            --sysconfdir=/etc \
            --localstatedir=/var \
            --disable-nls \
            --disable-rpath \
            --without-bash-malloc

    make -j$(nproc)
)

package() (
    make DESTDIR="$PKG_DEST" install
)
