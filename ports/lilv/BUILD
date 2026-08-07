#!/bin/sh
# ports/lilv/BUILD

PKG_NAME="lilv"
PKG_VERSION="0.28.0"

build() (
    # this fucking shit depends on zix-0 and serd-0
    export PKG_CONFIG_PATH="/usr/lib64/pkgconfig:$PKG_CONFIG_PATH"
    # export LD_LIBRARY_PATH="/usr/include"
    meson setup build \
            --prefix=/usr

    ninja -C build
)

package() (
    DESTDIR="$PKG_DEST" ninja -C build install
)
