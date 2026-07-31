#!/bin/sh

# Exit immediately if any command fails
set -e

# Define directories relative to your ports project structure
PORT_DIR=$(pwd)
CORE_ROOT=$(realpath "$PORT_DIR/../../")
DIST_DIR="$CORE_ROOT/dist"

TARBALL="kbd-2.10.0.tar.xz"
SRC_DIR="kbd-2.10.0"

echo "=== Building kbd in $PORT_DIR ==="
echo "Target RootFS: $DIST_DIR"

# 1. Clean up any leftover previous builds
if [ -d "$SRC_DIR" ]; then
    echo "Cleaning old source directory..."
    rm -rf "$SRC_DIR"
fi

# 2. Extract the tarball
echo "Extracting $TARBALL..."
tar -xf "$TARBALL"

# 3. Enter the extracted directory
cd "$SRC_DIR"

# 4. Bootstrap configure script if it doesn't exist
if [ ! -f "./configure" ]; then
    if [ -f "./autogen.sh" ]; then
        echo "Configure not found. Running autogen.sh..."
        ./autogen.sh
    else
        echo "Error: No configure script or autogen.sh found!"
        exit 1
    fi
fi

# 5. Configure the build
echo "Configuring kbd..."
./configure --prefix=/usr \
            --sysconfdir=/etc \
            --localstatedir=/var \
            --datadir=/usr/share/kbd \
            --disable-nls

# 6. Compile
echo "Compiling..."
make

# 7. Install stripped directly to your staging rootfs
echo "Installing to $DIST_DIR..."
make DESTDIR="$DIST_DIR" install-strip

# 8. Clean up build files (Optional, uncomment if you want a clean ports dir)
# cd "$PORT_DIR"
# rm -rf "$SRC_DIR"

echo "=== kbd build and installation complete! ==="
