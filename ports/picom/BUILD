#!/bin/sh
# ports/picom/BUILD

PKG_NAME="picom"
PKG_VERSION="13"

build() (
    meson setup \
            --buildtype=release \
            -Ddbus=false \
            build

    ninja -C build
)

package() (
    DESTDIR="$PKG_DEST" ninja -C build install
)
