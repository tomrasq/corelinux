#!/bin/sh
# ports/lv2/BUILD

PKG_NAME="lv2"
PKG_VERSION="1.18.10"

build() (
    meson setup build \
        --prefix=/usr \
        --sysconfdir=/etc \
        --localstatedir=/var \
        --buildtype=release

    ninja -C build
)

package() (
    DESTDIR="$PKG_DEST" ninja -C build install
)

