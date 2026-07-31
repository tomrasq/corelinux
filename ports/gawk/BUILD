#!/bin/sh
# ports/gawk/BUILD

PKG_NAME="gawk"
PKG_VERSION="5.4.1"

build() (
    if [ -d build ]; then
        make -C build clean 2>/dev/null || true
        rm -rf build
    fi

    mkdir -p build
    cd build

    ../configure \
        --host=x86_64-corelinux-linux-gnu \
        --prefix=/usr \
        --sysconfdir=/etc \
        --disable-nls

    make -j$(nproc)
)

package() (
    cd build
    make DESTDIR="$PKG_DEST" install

    # Create standard 'awk' symlink
    ln -sf gawk "$PKG_DEST/usr/bin/awk"
)

