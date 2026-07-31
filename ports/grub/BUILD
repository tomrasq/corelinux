#!/bin/sh
# ports/grub/BUILD

PKG_NAME="grub"
PKG_VERSION="2.14"

build() (
    make clean

    ./configure \
            --prefix=/usr \
            --sysconfdir=/etc \
            --disable-nls \
            --disable-werror \
            --disable-grub-mkfont \
            --disable-grub-mount \
            --disable-emu \
            --disable-efiemu \
            --with-platform=efi \
            --target=x86_64

    make
)

package() (
    make DESTDIR="$PKG_DEST" install
)
