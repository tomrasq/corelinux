#!/bin/sh
# ports/serd/BUILD

PKG_NAME="serd"
PKG_VERSION="0.32.10"

build() (
    meson setup build \
            --prefix=/usr

    ninja -C build
)

package() (
    DESTDIR="$PKG_DEST" ninja -C build install
)
