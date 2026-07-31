#!/bin/sh
# ports/elfutils/BUILD

PKG_NAME="elfutils"
PKG_VERSION="0.195"

build () {
    make clean

    ./configure \
            --prefix=/usr \
            --disable-debuginfod \
            --disable-libdebuginfod \
            --disable-nls \
            --disable-valgrind \
            --disable-werror \
            --without-zstd \
            --without-bzlib

    make
}

package () {
    make DESTDIR="$PKG_DEST" install
}
