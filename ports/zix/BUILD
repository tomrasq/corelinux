#!/bin/sh
# ports/zix/BUILD

PKG_NAME="zix"
PKG_VERSION="0.8.2"

build() (
    meson setup build \
            --prefix=/usr

    ninja -C build
)

package() (
    DESTDIR="$PKG_DEST" ninja -C build install
)
