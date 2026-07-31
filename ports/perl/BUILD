#!/bin/sh
# ports/perl/BUILD

PKG_NAME="perl"
PKG_VERSION="5.44.0"

build() (
    ./Configure -des -Duseshrplib

    make -j$(nproc)
)

package() (
    make DESTDIR="$PKG_DEST" install
    find "$PKG_DEST" -maxdepth 1 -type f -name "*.0" -delete
)
