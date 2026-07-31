#!/bin/sh
# ports/gettext/BUILD

PKG_NAME="gettext"
PKG_VERSION=""

build() (
    unset CFLAGS CXXFLAGS LDFLAGS CPPFLAGS
    unset C_INCLUDE_PATH CPLUS_INCLUDE_PATH INCLUDE_PATH
    unset LIBRARY_PATH LD_LIBRARY_PATH

    make clean

    ./configure \
        --host=x86_64-corelinux-linux-gnu \
        --prefix=/usr \
        --sysconfdir=/etc \
        --localstatedir=/var \
        --disable-static

    make -j$(nproc)
)

package() (
    make DESTDIR="$PKG_DEST" install
)
