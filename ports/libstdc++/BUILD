#!/bin/sh
# ports/coreutils/BUILD

PKG_NAME="libstdc++"

build () {
    echo "Nothing to build. Skipping."
}

package () {
    # only copies the libs to staging dir
    INS_DIR="$PKG_DEST/usr/lib"
    mkdir -p "$INS_DIR"
    cp -rv ./* "$INS_DIR"
}
