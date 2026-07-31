#!/bin/sh

# Exit immediately if any command fails
set -e

# Define directories relative to your ports project structure
PORT_DIR=$(pwd)
CORE_ROOT=$(realpath "$PORT_DIR/../../")
DIST_DIR="$CORE_ROOT/dist"

URL="https://codeberg.org/thejessesmith/sysvinit/releases/download/3.18/sysvinit-3.18.tar.xz"
PACKAGE="sysvinit-3.18.tar.xz"
SRC_DIR="sysvinit-3.18"

echo "=== Building sysvinit in $PORT_DIR ==="
echo "Target RootFS: $DIST_DIR"

# Download the source from Codeberg if missing
if [ ! -f "$PACKAGE" ]; then
    echo "Downloading $PACKAGE..."
    wget -O "$PACKAGE" "$URL" || curl -o "$PACKAGE" "$URL"
fi

# Clean up any leftover previous builds
if [ -d "$SRC_DIR" ]; then
    echo "Cleaning old source directory..."
    rm -rf "$SRC_DIR"
fi

# Extract the tarball
echo "Extracting $PACKAGE..."
tar -xf "$PACKAGE"

# Enter the source tree
cd "$SRC_DIR/src"

echo "Compiling sysvinit..."
export CFLAGS="-O2 -Wall -D_GNU_SOURCE"
make -j$(nproc)

echo "Staging filtered binaries to Staging area..."
# Overriding the variables directly during the install phase bypasses 
# the need to patch the Makefile, preventing missing files loops.
make ROOT="$DIST_DIR" \
     BIN="" \
     SBIN="init halt shutdown runlevel telinit bootlogd fstab-decode" \
     MAN1="" \
     MAN5="initscript.5 inittab.5" \
     MAN8="init.8 halt.8 poweroff.8 reboot.8 shutdown.8 runlevel.8 telinit.8 bootlogd.8 fstab-decode.8" \
     install

echo "=== sysvinit build and installation complete! ==="
