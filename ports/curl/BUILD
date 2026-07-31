#!/bin/sh
# ports/curl/BUILD

PKG_NAME="curl"
PKG_VERSION="8.21.0"

build() (
    make distclean
    ./configure \
            --prefix=/usr \
            --disable-debug \
            --enable-optimize \
            --disable-dict \
            --disable-file \
            --disable-gopher \
            --disable-imap \
            --disable-pop3 \
            --disable-rtsp \
            --disable-smb \
            --disable-smtp \
            --disable-telnet \
            --disable-tftp \
            --disable-manual \
            --without-librtmp \
            --without-libidn2 \
            --without-libpsl \
            --without-nghttp2 \
            --with-openssl

    make -j$(nproc)
)

package() (
    make DESTDIR="$PKG_DEST" install
)
