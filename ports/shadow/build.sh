#!/bin/sh

# Exit immediately if any command fails
set -e

# Define paths relative to your workspace layout
PORT_DIR=$(pwd)
CORE_ROOT=$(realpath "$PORT_DIR/../../")
DIST_DIR="$CORE_ROOT/dist"

URL="https://github.com/shadow-maint/shadow/releases/download/4.19.4/shadow-4.19.4.tar.xz"
PACKAGE="shadow-4.19.4.tar.xz"
SRC_DIR="shadow-4.19.4"

echo "=== Building shadow 4.19.4 ==="
echo "Target RootFS: $DIST_DIR"

# Download the tarball if not already present
if [ ! -f "$PACKAGE" ]; then
    echo "Downloading $PACKAGE..."
    wget "$URL" || curl -LO "$URL"
fi

# Clear old scratch directories
if [ -d "$SRC_DIR" ]; then
    echo "Cleaning old source directory..."
    rm -rf "$SRC_DIR"
fi

# Extract source
echo "Extracting $PACKAGE..."
tar -xf "$PACKAGE"

cd "$SRC_DIR"

echo "Configuring shadow..."
# Configuration Tuning for an independent, systemd-free, non-PAM system:
# --with-libsubid=no drops extra user mapping namespaces unless explicitly needed
# --disable-shared stops unnecessary runtime lib tracking for basic tools
# --with-group-name-max-length=32 fixes compatibility bounds
./configure \
    --prefix=/usr \
    --sysconfdir=/etc \
    --disable-shared \
    --disable-logind \
    --with-libcrypt \
    --without-libpam \
    --without-selinux \
    --without-acl \
    --without-attr \
    --without-nscd \
    --with-libsubid=no \
    --with-group-name-max-length=32

echo "Compiling utilities..."
make -j$(nproc)

echo "Staging shadow binaries into target..."
# DESTDIR directs the final structural layout output safely into your tracker folder
make DESTDIR="$DIST_DIR" install

chown root:root "$DIST_DIR/bin/su"
chmod 4755 "$DIST_DIR/bin/su"

echo "=== Resolving overlapping binaries with util-linux & sysvinit ==="
# Prevent shadow from replacing utility configurations you've already established
# 'login' and 'su' from shadow are explicitly desired here for local user authentication, 
# but if you choose to let util-linux handle login/su, drop them here. 
# We purge binaries that modern setups assign entirely to util-linux:
rm -f "$DIST_DIR/usr/bin/chfn"
rm -f "$DIST_DIR/usr/bin/chsh"
rm -f "$DIST_DIR/usr/sbin/nologin"

# Clean up matching duplicated man pages
rm -f "$DIST_DIR/usr/share/man/man1/chfn.1"*
rm -f "$DIST_DIR/usr/share/man/man1/chsh.1"*
rm -f "$DIST_DIR/usr/share/man/man8/nologin.8"*

echo "=== shadow compilation and installation complete! ==="
