#!/bin/sh
# ports/util-linux/BUILD

PKG_NAME="util-linux"
PKG_VERSION="2.42"

build() (
    if [ ! -f "./configure" ]; then
        ./autogen.sh
    fi

    ./configure --prefix=/usr \
                --bindir=/usr/bin \
                --sbindir=/usr/sbin \
                --libdir=/usr/lib \
                --sysconfdir=/etc \
                --localstatedir=/var \
                --disable-nls \
                --enable-agetty \
                --disable-bash-completion \
                --disable-pylibmount \
                --disable-makeinstall-chown \
                --without-udev \
                --without-systemd \
                --without-elogind \
                --without-cap-ng \
                LDFLAGS="-static"

    make
)

package() (
    make DESTDIR="$PKG_DEST" install

    # Normalize any leaked /bin or /sbin into /usr/bin
    mkdir -p "$PKG_DEST/usr/bin"

    if [ -d "$PKG_DEST/bin" ]; then
        cp -a "$PKG_DEST/bin/." "$PKG_DEST/usr/bin/"
        rm -rf "$PKG_DEST/bin"
    fi

    if [ -d "$PKG_DEST/sbin" ]; then
        cp -a "$PKG_DEST/sbin/." "$PKG_DEST/usr/sbin/"
        rm -rf "$PKG_DEST/sbin"
    fi
)
