#!/bin/sh
# ports/ruby/BUILD

PKG_NAME="ruby"
PKG_VERSION="4.0.6"
PKG_URL="https://cache.ruby-lang.org/pub/ruby/4.0/ruby-4.0.6.tar.gz"

build() (
    export CFLAGS="-O2 -pipe"
    export LDFLAGS="-L/usr/lib -lssl -lcrypto -lyaml"

    make clean

    ./configure \
        --prefix=/usr \
        --sysconfdir=/etc \
        --enable-shared \
        --disable-install-doc \
        --disable-install-rdoc

    make -j$(nproc)
)

package() (
    make DESTDIR="$PKG_DEST" install
)
