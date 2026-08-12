#!/bin/sh
# ports/llvm/BUILD

PKG_NAME="llvm"
PKG_VERSION="22.1.8"
PKG_URL="https://github.com/llvm/llvm-project/releases/download/llvmorg-22.1.8/llvm-project-22.1.8.src.tar.xz"

build() (
#   mkdir build && cd build
#
#   cmake -G "Unix Makefiles" -S llvm -B build \
#           -DCMAKE_INSTALL_PREFIX=/usr \
#           -DLLVM_LIBDIR_SUFFIX=64 \
#           -DCMAKE_BUILD_TYPE=Release \
#           -DLLVM_TARGETS_TO_BUILD="X86" \
#           -DLLVM_ENABLE_BINDINGS=OFF \
#           -DLLVM_ENABLE_EXCEPTIONS=OFF \
#           -DLLVM_ENABLE_RTTI=OFF \
#           -DLLVM_ENABLE_TERMINFO=OFF \
#           -DLLVM_ENABLE_LIBXML2=OFF \
#           -DLLVM_ENABLE_ZLIB=OFF \
#           -DLLVM_ENABLE_ZSTD=OFF \
#           -DLLVM_ENABLE_LIBPFM=OFF \
#           -DLLVM_BUILD_BENCHMARKS=OFF \
#           -DLLVM_BUILD_EXAMPLES=OFF \
#           -DLLVM_BUILD_TESTS=OFF \
#           -DLLVM_BUILD_DOCS=OFF \
#           -DLLVM_LINK_LLVM_DYLIB=ON \
#           -DLLVM_ENABLE_PROJECTS="clang"
#
#   make -C build -j$(nproc)
    true
)

package() (
    # make -C build DESTDIR="$PKG_DEST" install
)

