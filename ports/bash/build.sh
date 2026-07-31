#!/bin/sh

# Exit immediately if any command fails
set -e

# Define directories relative to your ports project structure
PORT_DIR=$(pwd)
CORE_ROOT=$(realpath "$PORT_DIR/../../")
DIST_DIR="$CORE_ROOT/dist"

URL="https://mirror.cedia.org.ec/gnu/bash/bash-5.3.tar.gz"
PACKAGE="bash-5.3.tar.gz"
SRC_DIR="bash-5.3"

echo "=== Downloading and Extracting ${PACKAGE} ==="
if [ ! -f "$PACKAGE" ]; then
    wget "$URL"
fi

if [ -d "$SRC_DIR" ]; then
    rm -rf "$SRC_DIR"
fi
tar -xf "$PACKAGE"

cd "$SRC_DIR"

echo "=== Configuring Bash ==="
./configure \
    --prefix=/usr \
    --bindir=/bin \
    --sysconfdir=/etc \
    --localstatedir=/var \
    --disable-nls \
    --disable-rpath \
    --without-bash-malloc

echo "=== Compiling ==="
make -j$(nproc)

echo "=== Installing to Staging Destination ==="
make DESTDIR="$DIST_DIR" install

cd "$PORT_DIR"

echo "=== Trimming Down Slim Footprint ==="
rm -rf "$DIST_DIR/usr/share/info"
rm -rf "$DIST_DIR/usr/share/man"
rm -rf "$DIST_DIR/usr/share/doc"
rm -rf "$DIST_DIR/usr/share/locale"
rm -f "$DIST_DIR/bin/bashbug"

if [ -f "$DIST_DIR/bin/bash" ]; then
    strip --strip-unneeded "$DIST_DIR/bin/bash"
    echo "Success! Final binary size:"
    ls -lh "$DIST_DIR/bin/bash"
fi

echo "=== Build Complete ==="
