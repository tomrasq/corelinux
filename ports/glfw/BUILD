#!/bin/sh
# ports/glfw/BUILD

PKG_NAME="glfw"
PKG_VERSION="3.4"

build() (
    # Pass --prefix and configure shared libs
    # Adjust GLFW_BUILD_WAYLAND/GLFW_BUILD_X11 according to your stack
    cmake -S . -B build \
        -D CMAKE_INSTALL_PREFIX=/usr \
        -D BUILD_SHARED_LIBS=ON \
        -D GLFW_BUILD_X11=ON \
        -D GLFW_BUILD_WAYLAND=OFF \
        -D CMAKE_BUILD_TYPE=Release

    # Build inside the build directory
    cmake --build build
)

package() (
    DESTDIR="$PKG_DEST" cmake --install build
)
