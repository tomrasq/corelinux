#!/bin/sh
# ports/tree/BUILD

PKG_NAME="tree"
PKG_VERSION="2.3.2"
PKG_URL="https://gitlab.com/OldManProgrammer/unix-tree/-/archive/2.3.2/unix-tree-2.3.2.tar.bz2"

build() (
    make clean
    make
)

package() (
    make PREFIX="/usr" \
         DESTDIR="$PKG_DEST/usr/bin" \
         MANDIR="$PKG_DEST/usr/share/man" \
         install
)
