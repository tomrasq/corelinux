#!/bin/sh
# ports/e2fsprogs/BUILD

PKG_NAME="e2fsprogs"
PKG_VERSION="1.47.4"

PKG_SRC="https://mirrors.edge.kernel.org/pub/linux/kernel/people/tytso/e2fsprogs/v${PKG_VERSION}/e2fsprogs-${PKG_VERSION}.tar.gz"

build() (
    if [ -d build ]; then
        rm -rf build
    fi

    # Build out-of-tree to keep source dir clean
    mkdir build && cd build

    # Force all root paths to install directly under /usr and /etc
    ../configure \
        --prefix=/usr \
        --sbindir=/usr/sbin \
        --bindir=/usr/bin \
        --sysconfdir=/etc \
        --libdir=/usr/lib \
        --with-udev-rules-dir=/usr/lib/udev/rules.d \
        --enable-elf-shlibs \
        --disable-nls \
        --disable-tls \
        --disable-uuidd \
        --disable-fuse2fs

    make -j$(nproc)
)

package() (
    cd build

    make DESTDIR="$PKG_DEST" \
         root_sbindir=/usr/sbin \
         root_libdir=/usr/lib \
         root_sysconfdir=/etc \
         install

    make DESTDIR="$PKG_DEST" install-libs

    # Clean non-essential documentation
    rm -rf "$PKG_DEST/usr/share/info"
    rm -rf "$PKG_DEST/usr/share/doc"
)
