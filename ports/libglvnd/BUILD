#!/bin/sh
# ports/libglvnd/BUILD

PKG_NAME="libglvnd"
PKG_VERSION="1.2.0"
PKG_URL="https://github.com/NVIDIA/libglvnd/releases/download/v1.2.0/libglvnd-1.2.0.tar.gz"

build() (
    meson setup build --prefix=/usr -Dheaders=true
    ninja -C build
)

package() (
    DESTDIR="$PKG_DEST" ninja -C build install
)
