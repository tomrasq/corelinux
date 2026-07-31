#!/bin/sh
# ports/lm-sensors/BUILD

PKG_NAME="seatd"
PKG_VERSION="0.9.3"

build() {
    # Meson configures the project inside a separate build directory.
    # We disable logind explicitly to keep it lean and independent.
    meson setup build \
        --prefix=/usr \
        --buildtype=release \
        -Dlibseat-logind=disabled \
        -Dlibseat-seatd=enabled \
        -Dwerror=false

    # Compile the project using Ninja within the build directory
    ninja -C build
}

package() {
    # Meson/Ninja uses DESTDIR as an environment variable for staging installs
    mkdir -p "$PKG_DEST/usr/include" 2>/dev/null || true

    DESTDIR="$PKG_DEST" ninja -C build install
}
