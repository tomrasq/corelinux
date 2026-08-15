#!/bin/sh
# ports/sysvinit/BUILD

PKG_NAME="sysvinit"
PKG_VERSION="3.18"
PKG_URL="https://codeberg.org/thejessesmith/sysvinit/releases/download/3.18/sysvinit-3.18.tar.xz"

build() (
    export CFLAGS="$CFLAGS -O2 -Wall -D_GNU_SOURCE"

    make clean
    make
)

package() (
    # Install binaries and manpages without messing with SBIN targets
    make ROOT="$PKG_DEST" \
         MANDIR=/usr/share/man \
         install

    # Move top-level /bin/pidof into /usr/bin and update symlink target
    mkdir -p "$PKG_DEST/usr/bin"
    if [ -f "$PKG_DEST/bin/pidof" ] || [ -L "$PKG_DEST/bin/pidof" ]; then
        rm -f "$PKG_DEST/bin/pidof"
        ln -sf /usr/sbin/killall5 "$PKG_DEST/usr/bin/pidof"
        rm -rf "$PKG_DEST/bin"
    fi

    # Normalize top-level /sbin -> /usr/sbin
    mkdir -p "$PKG_DEST/usr/sbin"
    if [ -d "$PKG_DEST/sbin" ]; then
        cp -a "$PKG_DEST/sbin/." "$PKG_DEST/usr/sbin/"
        rm -rf "$PKG_DEST/sbin"
    fi

    # Create default /etc and init.d directory structure
    mkdir -p "$PKG_DEST/etc/init.d"

    TEMPL_DIR="$CORELINUX_DIR/templates"

    if [ -f "$TEMPL_DIR/etc/inittab" ]; then
        cp -a "$TEMPL_DIR/etc/inittab" "$PKG_DEST/etc/inittab"
    fi

    # Copy init scripts and set executable permissions
    for rc_script in rc.sysinit rc.shutdown init.d/00-tmpfs init.d/10-udev; do
        if [ -f "$TEMPL_DIR/etc/$rc_script" ]; then
            cp -a "$TEMPL_DIR/etc/$rc_script" "$PKG_DEST/etc/$rc_script"
            chmod +x "$PKG_DEST/etc/$rc_script"
        fi
    done
)
