#!/bin/sh
# ports/coreutils/BUILD

PKG_NAME="coreutils"
PKG_VERSION="9.11"

build() {
    ./configure --prefix=/usr \
                --sysconfdir=/etc \
                --localstatedir=/var \
                --disable-nls \
                --disable-acl \
                --disable-xattr
    make -j4
}

package() {
    make DESTDIR="$PKG_DEST" install-strip
}
