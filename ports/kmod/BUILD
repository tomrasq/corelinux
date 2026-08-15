#!/bin/sh
# ports/kmod

PKG_NAME="kmod"
PKG_VERSION="34"
PKG_URL="https://github.com/kmod-project/kmod/archive/refs/tags/v34.tar.gz"

build () (
    if [ ! -f "configure" ]; then
        ./autogen.sh
    fi

    ./configure \
            --prefix=/usr \
            --sysconfdir=/etc \
            --with-zstd \
            --with-xz=no \
            --with-zlib=no \
            --with-openssl=no \
            --disable-manpages \
            --disable-experimental
    make
)

package () (
    make DESTDIR="$PKG_DEST" install

    cd "$PKG_DEST/usr/bin"

    # Points 'modprobe' -> 'kmod' within the same directory
    for tool in modprobe insmod rmmod lsmod depmod; do
        ln -sf kmod "$PKG_DEST/usr/bin/$tool"
    done

    # Create relative symlinks inside /usr/sbin
    # Points '/usr/sbin/modprobe' -> '../bin/kmod'
    for tool in modprobe insmod depmod; do
        ln -sf ../bin/kmod "$PKG_DEST/usr/sbin/$tool"
    done
)

