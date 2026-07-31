#!/bin/sh
# ports/util-linux/BUILD

PKG_NAME="util-linux"
PKG_VERSION="2.42"

build() (
    if [ ! -f "./configure" ]; then
        if [ -f "./autogen.sh" ]; then
            echo "Configure not found. Running autogen.sh..."
            ./autogen.sh
        else
            echo "Error: No configure script or autogen.sh found!"
            exit 1
        fi
    fi

    ./configure --prefix=/usr \
                --sysconfdir=/etc \
                --localstatedir=/var \
                --disable-nls \
                --enable-agetty \
                --disable-bash-completion \
                --without-udev \
                --without-systemd \
                --without-elogind \
                --without-cap-ng \
                LDFLAGS="-static"

    make
)

package() (
    make DESTDIR="$PKG_DEST" install
)
