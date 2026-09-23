#!/bin/sh
# ports/vim/BUILD

PKG_NAME="vim"
PKG_VERSION="9.2.1021"

build() (
    make distclean

    LIBS="-lncursesw -ltinfow" ./configure \
            --prefix=/usr/local \
            --with-tlib=ncursesw \
            --with-features=normal \
            --enable-gui=no \
            --enable-clipboard \
            --enable-xterm-clipboard \
            --disable-nls \
            --disable-gpm \
            --disable-sysmouse \
            --disable-netbeans \
            --disable-luainterp \
            --disable-python3interp \
            --disable-rubyinterp \
            --disable-perlinterp
    make
)

package() (
    make DESTDIR="$PKG_DEST" install
)
