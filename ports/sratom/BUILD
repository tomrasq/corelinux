#!/bin/sh
# ports/sratom/BUILD

PKG_NAME="sratom"
PKG_VERSION="0.6.22"

build() (
    export PKG_CONFIG_PATH="/usr/lib64/pkgconfig:$PKG_CONFIG_PATH"
    meson setup build \
            --prefix=/usr \
            -Dtests=disabled

    ninja -C build
)

package() (
    DESTDIR="$PKG_DEST" ninja -C build install
)
