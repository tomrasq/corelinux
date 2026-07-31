#!/bin/sh
PKG_NAME="wpa_supplicant"
PKG_VER="2.11"

build () {
    (
    cd wpa_supplicant || exit 1
    # Start with the default baseline config
    cp defconfig .config

    make clean

    # --- Drivers & Crypto ---
    # Driver nl80211 (Standard modern Linux Wi-Fi driver interface)
    echo "CONFIG_DRIVER_NL80211=y" >> .config
    echo "CONFIG_LIBNL32=y" >> .config
    
    # Use OpenSSL for TLS/crypto (uses libcrypto.so.3 already in dist/)
    echo "CONFIG_TLS=openssl" >> .config

    # --- Feature Fine-Tuning / Minimalism ---
    # Disable D-Bus if you don't run a D-Bus daemon on corelinux
    sed -i 's/^CONFIG_CTRL_IFACE_DBUS=y/CONFIG_CTRL_IFACE_DBUS=n/' .config
    sed -i 's/^CONFIG_CTRL_IFACE_DBUS_NEW=y/CONFIG_CTRL_IFACE_DBUS_NEW=n/' .config
    sed -i 's/^CONFIG_CTRL_IFACE_DBUS_INTRO=y/CONFIG_CTRL_IFACE_DBUS_INTRO=n/' .config

    # Disable Smartcard (PC/SC) support to remove libpcsclite dependency
    sed -i 's/^CONFIG_PCSC=y/CONFIG_PCSC=n/' .config
    sed -i 's/^CONFIG_EAP_FAST=y/CONFIG_EAP_FAST=n/' .config
    sed -i 's/^CONFIG_EAP_PAC=y/CONFIG_EAP_PAC=n/' .config

    sed -i '/DBUS/s/^/#/' .config

    # Enable standard unix domain socket control interface (for wpa_cli)
    echo "CONFIG_CTRL_IFACE=y" >> .config
    echo "EXTRA_CFLAGS += -I$CORELINUX_DIST/usr/include/libnl3 -Wno-error=incompatible-pointer-types" >> .config

    echo "CFLAGS=-I$CORELINUX_DIST/usr/include" >> .config
    echo "LDFLAGS=-L$CORELINUX_DIST/usr/lib" >> .config

    export PKG_CONFIG_PATH=""
    export PKG_CONFIG_LIBDIR="$CORELINUX_DIST/usr/lib/pkgconfig"

    # Compile binaries
    make BINDIR=/usr/bin LIBDIR=/usr/lib
    )
}

package () {
    (
    cd wpa_supplicant || exit 1

    # Install binaries (wpa_supplicant, wpa_cli, wpa_passphrase)
    make DESTDIR="$PKG_DEST" BINDIR=/usr/bin LIBDIR=/usr/lib install
    )
}
