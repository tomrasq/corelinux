#!/bin/sh
# ports/kbd/BUILD

PKG_NAME="kbd"
PKG_VERSION="2.10.0"

build() (
    make clean

    if [ ! -f "./configure" ]; then
        ./autogen.sh
    fi

    CFLAGS="-O2 -pipe" \
    # disabling vlock so pam is not required
    ./configure \
        --prefix=/usr \
        --sysconfdir=/etc \
        --localstatedir=/var \
        --datadir=/usr/share/kbd \
        --disable-vlock \
        --disable-xkb \
        --disable-tests \
        --disable-nls \
        --disable-static

    make
)

package() (
    make DESTDIR="$PKG_DEST" install
)
