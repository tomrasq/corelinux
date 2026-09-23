#!/bin/sh
# ports/ffmpeg/BUILD

PKG_NAME="ffmpeg"
PKG_VERSION="4.4.8"
# PKG_URL="https://ffmpeg.org/releases/ffmpeg-9.0.1.tar.xz"
PKG_URL="https://ffmpeg.org/releases/ffmpeg-4.4.8.tar.xz"

build() (
    # make clean

    export PKG_CONFIG_PATH="/usr/lib/pkgconfig:/usr/share/pkgconfig:$PKG_CONFIG_PATH"
    export CFLAGS="-Wno-error=implicit-function-declaration -Wno-error=incompatible-pointer-types"

    ./configure \
            --prefix=/usr \
            --enable-gpl \
            --enable-nonfree \
            --enable-shared \
            --enable-pthreads \
            --enable-libx264 \
            --enable-libjack \
            --enable-indev=v4l2 \
            --enable-indev=jack \
            --disable-debug \
            --disable-doc

    make -j4
)

package() (
    make DESTDIR="$PKG_DEST" install
)
