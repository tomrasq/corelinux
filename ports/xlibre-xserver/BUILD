#!/bin/sh
# ports/x11/xlibre-xserver/

PKG_NAME="xlibre-xserver"
PKG_VERSION="25.1.9"
PKG_URL="https://github.com/X11Libre/xserver/archive/refs/tags/xlibre-xserver-25.1.9.tar.gz"

build () {
    if [ -d build ]; then
        rm -rf build
    fi

    meson setup build \
            --prefix=/usr \
            --sysconfdir=/etc \
            --localstatedir=/var \
            -Dbuildtype=release \
            -Dxorg=true \
            -Dglamor=true \
            -Ddri1=false \
            -Ddri2=true \
            -Ddri3=true \
            -Dglx=true \
            -Dudev=true \
            -Dudev_kms=true \
            -Dxvfb=false \
            -Dxnest=false \
            -Ddocs=false \
            -Ddevel-docs=false \
            -Dxkb_dir=/usr/share/X11/xkb \
            -Dxkb_output_dir=/var/lib/xkb

    ninja -C build
}

package() {
    DESTDIR="$PKG_DEST" ninja -C build install
}
