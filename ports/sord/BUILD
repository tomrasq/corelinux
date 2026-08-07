#!/bin/sh
# ports/sord/BUILD

PKG_NAME="sord"
PKG_VERSION="0.16.22"

build() (
    export PKG_CONFIG_PATH="/usr/lib64/pkgconfig:$PKG_CONFIG_PATH"
    meson setup build \
            --prefix=/usr

    ninja -C build
)

package() (
    DESTDIR="$PKG_DEST" ninja -C build install
)
