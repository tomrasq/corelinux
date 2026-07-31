#!/bin/sh
# ports/gcc/BUILD

PKG_NAME="gcc"
PKG_VERSION="16.1.0"

build () {
    (
        unset CFLAGS CXXFLAGS LDFLAGS CPPFLAGS
        unset C_INCLUDE_PATH CPLUS_INCLUDE_PATH INCLUDE_PATH
        unset LIBRARY_PATH LD_LIBRARY_PATH

        rm -rf build
        # Create and enter out-of-tree build directory
        mkdir -p build
        cd build

        if [ -e Makefile ]; then
            make clean
        fi

        #        --with-sysroot="$CORELINUX_DIST" \
        #        --with-build-sysroot="$CORELINUX_DIST" \

        ../configure \
                --prefix=/usr \
                --libdir=/usr/lib \
                --libexecdir=/usr/libexec \
                --enable-languages=c,c++ \
                --disable-multilib \
                --disable-bootstrap \
                --disable-nls \
                --disable-werror \
                --with-system-zlib

        # To build both C and C++ support:
        make -j3 all-gcc all-target-libgcc all-target-libstdc++-v3
    )
}


package () {
    (
        cd build
        make DESTDIR="$PKG_DEST" install-gcc install-target-libgcc install-target-libstdc++-v3

        # Create the bfd-plugins directory and link the LTO plugin so collect2/ld stops complaining
        mkdir -p "$PKG_DEST/usr/lib/bfd-plugins"
        ln -sfv ../../libexec/gcc/x86_64-pc-linux-gnu/$PKG_VERSION/liblto_plugin.so \
                "$PKG_DEST/usr/lib/bfd-plugins/"

        # Create standard cc/c++ symlinks in /usr/bin so Makefiles finding 'cc' work cleanly
        ln -sfv gcc "$PKG_DEST/usr/bin/cc"
        ln -sfv g++ "$PKG_DEST/usr/bin/c++"

        # Strip internal GCC executables (cc1, cc1plus, collect2, lto1, etc.)
        strip --strip-all "$PKG_DEST"/usr/libexec/gcc/x86_64-pc-linux-gnu/$PKG_VERSION/* 2>/dev/null || true

        # Strip user-facing binaries (gcc, g++, cpp, x86_64-pc-linux-gnu-gcc, etc.)
        strip --strip-all "$PKG_DEST"/usr/bin/* 2>/dev/null || true

        # Strip static archives (.a) — ONLY strip debug symbols here!
        # Do NOT use --strip-all on .a files, or you will ruin the symbol index (ranlib)
        find "$PKG_DEST"/usr/lib -name "*.a" -exec strip --strip-debug {} + 2>/dev/null || true

        # Strip dynamic libraries (.so)
        find "$PKG_DEST"/usr/lib -name "*.so*" -exec strip --strip-unneeded {} + 2>/dev/null || true
    )
}
