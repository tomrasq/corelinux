#!/bin/sh

# Exit immediately if any command fails
set -e

# Define directories relative to your ports project structure
PORT_DIR=$(pwd)
CORE_ROOT=$(realpath "$PORT_DIR/../../")
DIST_DIR="$CORE_ROOT/dist"

URL="https://github.com/kmod-project/kmod/archive/refs/tags/v34.tar.gz"
PACKAGE="kmod-34.tar.gz"
SRC_DIR="kmod-34"

echo "=== Downloading and Extracting ${PACKAGE} ==="
if [ ! -f "$PACKAGE" ]; then
    wget -O "$PACKAGE" "$URL"
fi

if [ -d "$SRC_DIR" ]; then
    rm -rf "$SRC_DIR"
fi
tar -xf "$PACKAGE"

cd "$SRC_DIR"

if [ ! -f "configure" ]; then
    echo "=== Running autogen.sh ==="
    ./autogen.sh
fi

echo "=== Configuring kmod ==="
# Explicitly enable zstd compression matching your kernel files
./configure \
    --prefix=/usr \
    --bindir=/bin \
    --sbindir=/sbin \
    --sysconfdir=/etc \
    --with-zstd \
    --with-xz=no \
    --with-zlib=no \
    --with-openssl=no \
    --disable-manpages \
    --disable-experimental

echo "=== Compiling ==="
make -j$(nproc)

echo "=== Installing to Staging Destination ==="
make DESTDIR="$DIST_DIR" install

cd "$PORT_DIR"

echo "=== Creating Multi-call Symlinks ==="
# Force absolute internal paths for the target filesystem
ln -sf /bin/kmod dist/bin/modprobe
ln -sf /bin/kmod dist/bin/insmod
ln -sf /bin/kmod dist/bin/rmmod
ln -sf /bin/kmod dist/bin/lsmod
ln -sf /bin/kmod dist/bin/depmod

# Do the same for the sbin fallbacks
mkdir -p dist/sbin
ln -sf /bin/kmod dist/sbin/modprobe
ln -sf /bin/kmod dist/sbin/insmod
ln -sf /bin/kmod dist/sbin/depmod

echo "=== Trimming Down Slim Footprint ==="
rm -rf "$DIST_DIR/usr/share"
rm -rf "$DIST_DIR/usr/lib/pkgconfig"
rm -f "$DIST_DIR/usr/lib/libkmod.la"

if [ -f "$DIST_DIR/bin/kmod" ]; then
    strip --strip-unneeded "$DIST_DIR/bin/kmod"
    strip --strip-unneeded "$DIST_DIR/usr/lib/libkmod.so."* 2>/dev/null || true
    echo "Success! Final kmod binary size:"
    ls -lh "$DIST_DIR/bin/kmod"
fi

echo "=== Build Complete ==="
