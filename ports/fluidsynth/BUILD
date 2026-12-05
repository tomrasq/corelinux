#!/bin/sh
# ports/fluidsynth/BUILD

PKG_NAME="fluidsynth"
PKG_VERSION="2.6.3"
PKG_URL="https://github.com/FluidSynth/fluidsynth/archive/refs/tags/v2.6.3.tar.gz"

build() (
    # CMake's GCEM download needs an explicit CA bundle on some hosts
    CAINFO=""
    for ca in /etc/ssl/cert.pem /etc/ssl/certs/ca-certificates.crt; do
        [ -f "$ca" ] && CAINFO="-D CMAKE_TLS_CAINFO=$ca" && break
    done

    # Library only: no audio drivers, CLI, tests or extra deps
    cmake -S . -B build \
        $CAINFO \
        -D CMAKE_INSTALL_PREFIX=/usr \
        -D CMAKE_BUILD_TYPE=Release \
        -D BUILD_SHARED_LIBS=ON \
        -D BUILD_TESTING=OFF \
        -D osal=cpp11 \
        -D enable-alsa=OFF \
        -D enable-aufile=OFF \
        -D enable-dbus=OFF \
        -D enable-ipv6=OFF \
        -D enable-jack=OFF \
        -D enable-ladspa=OFF \
        -D enable-libsndfile=OFF \
        -D enable-midishare=OFF \
        -D enable-network=OFF \
        -D enable-oss=OFF \
        -D enable-pipewire=OFF \
        -D enable-portaudio=OFF \
        -D enable-pulseaudio=OFF \
        -D enable-readline=OFF \
        -D enable-sdl3=OFF \
        -D enable-systemd=OFF \
        -D enable-native-dls=OFF \
        -D enable-signalsmith=OFF \
        -D enable-openmp=OFF \
        -D enable-threads=OFF

    # The shared library is the only artifact we need
    cmake --build build --target libfluidsynth
)

package() (
    # The runtime component carries libfluidsynth.so.3 plus its SONAME link
    DESTDIR="$PKG_DEST" cmake --install build --component fluidsynth_runtime
)
