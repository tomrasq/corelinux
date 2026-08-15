#!/bin/sh
# ports/glibc/BUILD

PKG_NAME="glibc"
PKG_VERSION="2.43"

build () (
    unset CFLAGS CXXFLAGS CPPFLAGS C_INCLUDE_PATH CPLUS_INCLUDE_PATH
    rm -rf build
    mkdir -p build && cd build

    make clean

    ../configure \
            --prefix=/usr \
            --sysconfdir=/etc \
            --libdir=/usr/lib \
            --libexecdir=/usr/lib \
            --sbindir=/usr/sbin \
            --enable-kernel=5.19.0 \
            --disable-profile \
            --disable-nls \
            --disable-docs \
            --disable-werror \
            --without-gd \
            --host=$(gcc -dumpmachine)

    make -j4
)


package () (
    cd build
    make DESTDIR="$PKG_DEST" install

    mkdir -p "$PKG_DEST/usr/lib"
    mkdir -p "$PKG_DEST/usr/sbin"

    if [ -d "$PKG_DEST/lib64" ]; then
        mkdir -p "$PKG_DEST/usr/lib"
        cp -a "$PKG_DEST/lib64/." "$PKG_DEST/usr/lib/"
        rm -rf "$PKG_DEST/lib64"
    fi

    # Remove empty sbin if anything left it behind
    if [ -d "$PKG_DEST/sbin" ]; then
        if [ -n "$(ls -A "$PKG_DEST/sbin" 2>/dev/null)" ]; then
            mkdir -p "$PKG_DEST/usr/bin"
            cp -a "$PKG_DEST/sbin/." "$PKG_DEST/usr/bin/"
        fi
        rm -rf "$PKG_DEST/sbin"
    fi

    # Create nsswitch.conf directly in the staging folder so install.map tracks it
    mkdir -p "$PKG_DEST/etc"
    cat << 'EOF' > "$PKG_DEST/etc/nsswitch.conf"
hosts:     files dns
networks:  files
EOF
)
