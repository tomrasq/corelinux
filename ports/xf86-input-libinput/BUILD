#!/bin/sh
# ports/x11/xf86-input-libinput/

PKG_NAME="xf86-input-libinput"
PKG_VERSION="1.5.2" # for XLibre 25.0.0
PKG_URL="https://github.com/X11Libre/xf86-input-libinput/archive/refs/tags/xlibre-xf86-input-libinput-25.0.0.tar.gz"

build () (
    make clean
    autoreconf -vif

    ./configure \
            --prefix=/usr \
            --libdir=/usr/lib64 \
            --with-xorg-module-dir=/usr/lib64/xorg/modules/xlibre-25
    make
)

package() (
    make DESTDIR="$PKG_DEST" install
)
