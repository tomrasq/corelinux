#!/bin/sh
# ports/awk/BUILD

PKG_NAME="awk"
PKG_VERSION="20260426"

build() (
    make clean
    make CC="${CC:-gcc}" CFLAGS="${CFLAGS:--O2}"
)

package() (
    # Create target directories
    mkdir -p "$PKG_DEST/usr/bin"
    mkdir -p "$PKG_DEST/usr/share/man/man1"

    # Copy binary and manual page
    cp a.out "$PKG_DEST/usr/bin/awk"
    cp awk.1 "$PKG_DEST/usr/share/man/man1/awk.1"

    # Set permissions (755 for binary, 644 for man page)
    chmod 755 "$PKG_DEST/usr/bin/awk"
    chmod 644 "$PKG_DEST/usr/share/man/man1/awk.1"
)
