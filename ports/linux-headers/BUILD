#!/bin/sh
# ports/linux-headers/BUILD

PKG_NAME="linux"
PKG_VERSION="5.19.17"

build () {
    # Sanitize the kernel source tree before extracting headers
    make mrproper
    make headers
}

package () {
    # Install sanitized C headers straight into staging
    # cannot avoid the rsync call: if you've rsync installed, uncomment
    # this line and comment the following cp -r line
    # make headers_install INSTALL_HDR_PATH="$PKG_DEST/usr" RSYNC="cp -p -r"

    # Create target directory in staging
    mkdir -p "$PKG_DEST/usr/include"

    # Copy the generated headers directly without invoking rsync
    cp -r usr/include/* "$PKG_DEST/usr/include/"

    # Clean out internal build artifacts/cmd files left behind by the kernel makefile
    find "$PKG_DEST/usr/include" \( -name '.install' -o -name '..install.cmd' \) -delete
}
