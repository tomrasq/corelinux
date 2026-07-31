#!/bin/sh
# ports/glibc/BUILD

PKG_NAME="glibc"
PKG_VERSION="2.43"

build () {
    (
        unset CFLAGS CXXFLAGS CPPFLAGS C_INCLUDE_PATH CPLUS_INCLUDE_PATH
        rm -rf build
        mkdir -p build && cd build

        make clean

        ../configure \
                --prefix=/usr \
                --sysconfdir=/etc \
                --libexecdir=/usr/lib \
                --enable-kernel=5.19.0 \
                --disable-profile \
                --disable-werror \
                --without-gd

                make
    )
}

package () {
    (
        cd build
        make DESTDIR="$PKG_DEST" install
    )
}

post () {
    cat << 'EOF' > "$CORELINUX_DIST/etc/nsswitch.conf"
hosts:      files dns
networks:   files
EOF
}
