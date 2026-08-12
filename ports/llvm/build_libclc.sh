#!/bin/sh

BASE_DIR="$(pwd)"
PKG_DEST="${BASE_DIR}/__staging"
BUILD_BIN="${BASE_DIR}/__src/build/bin"

cd __src/

# Wipe dirty build directory cleanly
rm -rf build-libclc
mkdir -p build-libclc && cd build-libclc

if [ -d "${PKG_DEST}/usr/lib64/cmake/llvm" ]; then
    LLVM_CMAKE_DIR="${PKG_DEST}/usr/lib64/cmake/llvm"
else
    LLVM_CMAKE_DIR="${PKG_DEST}/usr/lib/cmake/llvm"
fi

cmake -G "Unix Makefiles" -S ../libclc -B . \
  -DCMAKE_INSTALL_PREFIX=/usr \
  -DCMAKE_BUILD_TYPE=Release \
  -DLLVM_DIR="${LLVM_CMAKE_DIR}" \
  -DCMAKE_PREFIX_PATH="${PKG_DEST}/usr" \
  -DLIBCLC_CUSTOM_LLVM_TOOLS_BINARY_DIR="${BUILD_BIN}"

make -j$(nproc)
make DESTDIR="${PKG_DEST}" install
