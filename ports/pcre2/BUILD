#!/bin/sh
# ports/pcre2/BUILD

PKG_NAME="pcre2"
PKG_VERSION="10.47"

build() (
    ./configure \
            --prefix=/usr \
            --enable-pcre2-8 \
            --enable-pcre2-16 \
            --enable-pcre2-32 \
            --enable-jit \
            --disable-static
    make
)

package() (
    make DESTDIR="$PKG_DEST" install
)
