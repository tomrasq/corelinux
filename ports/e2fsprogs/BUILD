#!/bin/sh
# ports/e2fsprogs/BUILD

PKG_NAME="e2fsprogs"
PKG_VERSION="1.47.4"

PKG_SRC="https://mirrors.edge.kernel.org/pub/linux/kernel/people/tytso/e2fsprogs/v${PKG_VERSION}/e2fsprogs-${PKG_VERSION}.tar.gz"

build() (
    #wget -c "$src"
    #tar -xf "${PKG_NAME}-${PKG_VERSION}.tar.gz"
    #cd "${PKG_NAME}-${PKG_VERSION}"
    if [ -d build ]; then
        rm -rf build
    fi

    # Build out-of-tree to keep source dir clean
    mkdir build && cd build

    # Configure flags trimmed for a minimal system
    ../configure \
        --prefix=/usr \
        --sbindir=/usr/sbin \
        --bindir=/usr/bin \
        --sysconfdir=/etc \
        --enable-elf-shlibs \
        --disable-nls \
        --disable-tls \
        --disable-uuidd \
        --disable-fuse2fs

    make -j$(nproc)
)

package() (
    cd build

    make DESTDIR="$PKG_DEST" install
    make DESTDIR="$PKG_DEST" install-libs

    # Strip static docs, info pages, and manpages
    rm -rf "$PKG_DEST/usr/share/info"
    rm -rf "$PKG_DEST/usr/share/doc"
    rm -rf "$PKG_DEST/usr/share/man"
)
