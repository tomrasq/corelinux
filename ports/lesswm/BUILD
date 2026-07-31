#!/bin/sh
# ports/lesswm/BUILD

PKG_NAME="lesswm"
PKG_VERSION="0.1.0"

build() {
    make clean
    make
}

package() {
    mkdir -p "$PKG_DEST/usr/bin"
    cp lesswm "$PKG_DEST/usr/bin"
}
