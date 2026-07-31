#!/bin/sh
# ports/flex/BUILD

PKG_NAME="flex"
PKG_VERSION="2.6.4"

build() (
    if [ -d build ]; then
        make -C build clean 2>/dev/null || true
        rm -rf build
    fi

    mkdir -p build
    cd build

    ../configure \
        --host=x86_64-corelinux-linux-gnu \
        --prefix=/usr \
        --docdir=/usr/share/doc/flex \
        --disable-nls

    make -j$(nproc)
)

package() (
    cd build
    make DESTDIR="$PKG_DEST" install

    # Legacy symlink for build systems calling 'lex'
    ln -sf flex "$PKG_DEST/usr/bin/lex"
)
