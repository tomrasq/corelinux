#!/bin/sh
# ports/ncurses/BUILD

PKG_NAME="ncurses"
PKG_VERSION="6.6"

build() (
    if [ -d build ]; then
        rm -rf build
    fi

    mkdir -p build
    cd build

    if [ -e Makefile ]; then
        make distclean
    fi

    # CLEAR host LDFLAGS that point to /usr/lib
    unset LDFLAGS

    ../configure \
            --prefix=/usr \
            --with-shared \
            --with-termlib \
            --enable-widec \
            --with-versioned-syms \
            --enable-pc-files \
            --without-debug \
            CFLAGS="-O2 -fPIC" \
            CXXFLAGS="-O2 -fPIC"

    make CFLAGS="-O2 -fPIC" CXXFLAGS="-O2 -fPIC"
)

package() (
    cd build
    make DESTDIR="$PKG_DEST" install

    local termdir="$PKG_DEST/usr/share/terminfo"

    if [ -d "$termdir" ]; then
        # Prune all top-level single-letter directories EXCEPT x, s, f, l
        find "$termdir" -mindepth 1 -maxdepth 1 -type d \
            ! -name 'x' \
            ! -name 's' \
            ! -name 'f' \
            ! -name 'l' \
            -exec rm -rf {} +

        # Keep only the essentials inside those remaining directories
        find "$termdir" -type f \
            ! -name 'xterm*' \
            ! -name 'st*' \
            ! -name 'screen*' \
            ! -name 'tmux*' \
            ! -name 'foot*' \
            ! -name 'linux*' \
            -delete
    fi
)
