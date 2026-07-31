#!/bin/sh
# ports/pulseaudio/BUILD

PKG_NAME="pulseaudio"
PKG_VERSION="17.0"

build() (
    sed -i "s/^[[:space:]]*subdir('po')/# &/" meson.build

    LDFLAGS="-L/usr/lib -Wl,-rpath-link,/usr/lib" meson setup build \
            --prefix=/usr \
            -Dlibdir=lib \
            -Dudevrulesdir=/usr/lib/udev/rules.d \
            -Dman=false \
            -Ddatabase=simple \
            -Dalsa=enabled \
            -Dudev=enabled \
            -Ddbus=disabled \
            -Dsystemd=disabled \
            -Dconsolekit=disabled \
            -Delogind=disabled \
            -Davahi=disabled \
            -Dbluez5=disabled \
            -Dbluez5-gstreamer=disabled \
            -Djack=enabled \
            -Dfftw=disabled \
            -Dgstreamer=disabled \
            -Dgtk=disabled \
            -Dgsettings=disabled \
            -Dglib=disabled \
            -Dlirc=disabled \
            -Dopenssl=disabled \
            -Doss-output=disabled \
            -Dtcpwrap=disabled \
            -Dasyncns=disabled \
            -Dwebrtc-aec=disabled \
            -Dx11=disabled \
            -Ddoxygen=false \
            -Dbashcompletiondir=no \
            -Dzshcompletiondir=no \
            -Dtests=false
)

package() (
    DESTDIR="$PKG_DEST" ninja -C build install
)
