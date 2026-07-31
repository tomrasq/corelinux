#!/bin/sh
# ports/lm-sensors/BUILD

PKG_NAME="lm-sensors"
PKG_VERSION="3.6.2"

build() {
    # No configure script. Pass PREFIX as a make argument.
    make PREFIX=/usr
}

package() {
    # Move DESTDIR *after* make so it is passed as a command-line argument!
    make PREFIX=/usr DESTDIR="$PKG_DEST" install
}
