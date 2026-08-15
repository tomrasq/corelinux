#!/bin/sh
# ports/ncurses/BUILD

PKG_NAME="ncurses"
PKG_VERSION="6.6"

build() (
    rm -rf build
    mkdir -p build && cd build

    # Append -fPIC without stripping --sysroot from bin/env
    export CFLAGS="${CFLAGS} -fPIC"
    export CXXFLAGS="${CXXFLAGS} -fPIC"

    ../configure \
        --prefix=/usr \
        --with-shared \
        --with-termlib \
        --enable-widec \
        --enable-overwrite \
        --with-versioned-syms \
        --enable-pc-files \
        --without-debug \
        --mandir=/usr/share/man

    make
)

package() (
    cd build
    # Suppress HOME lookup during tic database compilation
    HOME=/dev/null make DESTDIR="$PKG_DEST" install

    # Nuke home/ if ncurses still tried to create it
    rm -rf "$PKG_DEST/home"

    # Terminfo pruning logic (keeps image lean for Phase 1)
    local termdir="$PKG_DEST/usr/share/terminfo"

    if [ -d "$termdir" ]; then
        find "$termdir" -mindepth 1 -maxdepth 1 -type d \
            ! -name 'x' \
            ! -name 's' \
            ! -name 'f' \
            ! -name 'l' \
            -exec rm -rf {} +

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
