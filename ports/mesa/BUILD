#!/bin/sh
# ports/x11/mesa/

PKG_NAME="mesa"
#PKG_VERSION="26.0.8"
#PKG_URL="https://archive.mesa3d.org/mesa-26.0.8.tar.xz"
PKG_VERSION="24.0.8"

build () {
    if [ -d build ]; then
        rm -rf build
    fi

    # n/a                   -Dopencl=disabled \
    # n/a                   -Dgallium-opencl=disabled \
    # wrong, should system  -Dprecomp-compiler=disabled \
    # 
    #        -Dllvm=disabled \

    export PKG_CONFIG_PATH="/usr/lib64/pkgconfig:${PKG_CONFIG_PATH}"
    LLVM_PORT_DIR="/home/tomrasq/dev/corelinux/ports/llvm"
    LLVM_SRC_PATH="$LLVM_PORT_DIR/__src"

    # LLVM_INC="-I$LLVM_SRC_PATH/llvm/include -I/home/tomrasq/dev/corelinux/ports/X11/llvm/__src/build/include"

    meson setup build \
            --prefix=/usr \
            --buildtype=release \
            -Dcpp_args="-I$LLVM_SRC_PATH/include -I$LLVM_SRC_PATH/include/llvm-c -I$LLVM_SRC_PATH/build/include" \
            -Dplatforms=x11 \
            -Dgallium-drivers=iris,nouveau,softpipe \
            -Dvulkan-drivers=[] \
            -Dllvm=enabled \
            -Dcpp_rtti=false \
            -Dmesa-clc=enabled \
            -Dgallium-rusticl=false \
            -Dgallium-va=disabled \
            -Dglx=dri \
            -Dgles1=disabled \
            -Dgles2=enabled \
            -Dopengl=true \
            -Dgbm=enabled \
            -Degl=enabled \
            -Dtools=[]

    ninja -C build
}

package() {
    DESTDIR="$PKG_DEST" ninja -C build install
}
