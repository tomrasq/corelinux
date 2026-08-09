#!/bin/sh
# ports/cpio/BUILD

PKG_NAME="cpio"
PKG_VERSION="2.15"
PKG_URL="https://ftp.gnu.org/gnu/cpio/cpio-2.15.tar.bz2"

build() {
    make clean

    sed -e "/^extern int (\*xstat)/s/()/(const char * restrict,  struct stat * restrict)/" \
        -i src/extern.h
    sed -e "/^int (\*xstat)/s/()/(const char * restrict,  struct stat * restrict)/" \
        -i src/global.c

    ./configure \
        --prefix=/usr \
        --disable-nls

    make
}
package() (
    make DESTDIR="$PKG_DEST" install
)
