#!/bin/sh
# ports/x11/dhcpcd/BUILD

PKG_NAME="dhcpcd"
PKG_VERSION="10.3.2"
PKG_SRC="https://github.com/NetworkConfiguration/dhcpcd/releases/download/v10.3.2/dhcpcd-10.3.2.tar.xz"

build() {
    # Ensure a clean starting line
    make clean 2>/dev/null || true

    ./configure \
            --prefix=/usr \
            --sysconfdir=/etc \
            --sbindir=/usr/bin \
            --libexecdir=/usr/lib/dhcpcd \
            --dbdir=/var/lib/dhcpcd \
            --rundir=/run \
            --privsepuser=dhcpcd \
            --without-udev

    make
}

package() {
    make DESTDIR="$PKG_DEST" install
}
