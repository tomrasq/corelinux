#!/bin/sh
# ports/coreutils/BUILD

PKG_NAME="iproute2"
PKG_VERSION="7.1.0"

build () {
    make clean

    LIBBPF_FORCE=off ./configure

    sed -i '/tirpc/d' config.mk
    sed -i 's/HAVE_RPC:=y/HAVE_RPC:=n/' config.mk

    # Only build the core library and the 'ip' binary itself
    make SUBDIRS="lib ip"
}

package () {
    make DESTDIR="$PKG_DEST" SBINDIR=/usr/bin install
}
