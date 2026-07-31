#!/bin/sh
# ports/tar/BUILD

PKG_NAME="tar"
PKG_VERSION="1.35"

build() (
    if [ -d build ]; then
        rm -rf build
    fi

    mkdir -p build
    cd build

    # Force tar to use our newly staged xz/zstd support if detected
    FORCE_UNSAFE_CONFIGURE=1 ../configure \
        --host=x86_64-corelinux-linux-gnu \
        --prefix=/usr \
        --sysconfdir=/etc \
        --localstatedir=/var \
        --disable-nls

    make -j$(nproc)
)

package() (
    cd build
    make DESTDIR="$PKG_DEST" install
)
