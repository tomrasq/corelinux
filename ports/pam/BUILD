#!/bin/sh
# ports/pam/BUILD

PKG_NAME="pam"
PKG_VERSION="1.7.3"
PKG_URL="https://github.com/linux-pam/linux-pam/releases/download/v1.7.3/Linux-PAM-1.7.3.tar.xz"

build() (
    meson setup build \
        --prefix=/usr \
        --libdir=/usr/lib \
        --sysconfdir=/etc \
        --buildtype=release \
        -Di18n=disabled \
        -Ddocs=disabled \
        -Dexamples=false \
        -Dselinux=disabled \
        -Daudit=disabled \
        -Dlogind=disabled \
        -Delogind=disabled \
        -Dpam_lastlog=disabled \
        -Dxtests=false

    ninja -C build
)

package() (
    DESTDIR="$PKG_DEST" ninja -C build install
)
