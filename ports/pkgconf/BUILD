#!/bin/sh
# ports/pkgconf/BUILD

PKG_NAME="pkgconf"
PKG_VERSION="3.0.4"

build() (
    if [ -d build ]; then
        rm -rf build
    fi

    mkdir -p build
    cd build

    ../configure \
        --host=x86_64-corelinux-linux-gnu \
        --prefix=/usr \
        --sysconfdir=/etc \
        --localstatedir=/var \
        --disable-static

    make -j$(nproc)
)

package() (
    cd build
    make DESTDIR="$PKG_DEST" install

    # Create standard pkg-config symlinks for build system compatibility
    mkdir -p "$PKG_DEST/usr/bin"
    ln -sf pkgconf "$PKG_DEST/usr/bin/pkg-config"

    # Create standard system pkgconfig directory if it doesn't exist
    mkdir -p "$PKG_DEST/usr/lib/pkgconfig"
    mkdir -p "$PKG_DEST/usr/share/pkgconfig"
)
