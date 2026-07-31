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
    make headers_install INSTALL_HDR_PATH="$PKG_DEST/usr"

    # Clean out internal build artifacts/cmd files left behind by the kernel makefile
    find "$PKG_DEST/usr/include" \( -name '.install' -o -name '..install.cmd' \) -delete
}
