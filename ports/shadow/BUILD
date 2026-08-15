#!/bin/sh
# ports/shadow/BUILD

PKG_NAME="shadow"
PKG_VERSION="4.19.4"
PKG_URL="https://github.com/shadow-maint/shadow/releases/download/4.19.4/shadow-4.19.4.tar.xz"

build() (
    make clean

    ./configure \
            --prefix=/usr \
            --sysconfdir=/etc \
            --bindir=/usr/bin \
            --sbindir=/usr/sbin \
            --libdir=/usr/lib \
            --disable-shared \
            --disable-logind \
            --disable-nls \
            --with-libcrypt \
            --without-libbsd \
            --without-libpam \
            --without-selinux \
            --without-nologin \
            --without-acl \
            --without-attr \
            --without-nscd \
            --with-libsubid=no \
            --with-group-name-max-length=32

    make
)

package() (
    make DESTDIR="$PKG_DEST" install

    for cmd in su passwd newgrp; do
        chmod 4755 "$PKG_DEST/usr/bin/$cmd"
    done

    # Remove util-linux duplicate
    rm -f "$PKG_DEST/usr/sbin/nologin"
)
