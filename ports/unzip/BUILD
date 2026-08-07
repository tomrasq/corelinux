#!/bin/sh
# ports/unzip/BUILD

PKG_NAME="unzip"
PKG_VERSION="6.0"


build() (
    # 1. Strip the outdated time functions that conflict with modern <time.h>
    sed -i 's/struct tm \*gmtime(), \*localtime();//' unix/unxcfg.h

    # 2. Bypass 'generic' and build the binaries ('unzips') directly with modern flags
    make -f unix/Makefile unzips \
        CFLAGS="$CFLAGS -O2 -Wall -DUNIX -I. -D_FILE_OFFSET_BITS=64 -DLARGEFILE_SOURCE -DZIP64_SUPPORT -DUNICODE_SUPPORT"
)

package() (
    make -f unix/Makefile install \
        prefix="$PKG_DEST/usr" \
        MANDIR="$PKG_DEST/usr/share/man/man1"
)
