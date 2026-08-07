#!/bin/sh
# ports/X11/xinit/BUILD

PKG_NAME="xinit"
PKG_VERSION="1.4.4"

build() (
    sed -i '/xserverauthfile=/a \    touch "$xserverauthfile"' startx.in

    ./configure \
        --prefix=/usr \
        --sysconfdir=/etc \
        --localstatedir=/var \
        --disable-static

    make
)

package() (
    make DESTDIR="$PKG_DEST" install

    rm -rf "$PKG_DEST/etc"
)
