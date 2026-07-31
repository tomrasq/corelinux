#!/bin/sh
# ports/alsa-lib/BUILD

PKG_NAME="alsa-lib"
PKG_VERSION="1.2.16.1"

build() (
    ./gitcompile

    ./configure

    make
)

package() (
    make DESTDIR="$PKG_DEST" install
)
