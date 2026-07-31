#!/bin/sh
# ports/openssh/BUILD

PKG_NAME="openssh"
PKG_VERSION="9.9p2"

build() (
    # export CPPFLAGS="-DOPENSSL_NO_EC2M"
    export CPPFLAGS="-DEC_METHOD_get_field_type\(x\)=NID_X9_62_prime_field -DEC_GROUP_method_of\(x\)=NULL"

    make clean

    ./configure \
        --prefix=/usr \
        --sysconfdir=/etc/ssh \
        --libexecdir=/usr/lib/ssh \
        --with-libs="-lssl -lcrypto" \
        --without-pam \
        --without-selinux \
        --without-kerberos5

    # Compile strictly client tools
    make ssh scp sftp ssh-add ssh-agent ssh-keygen ssh-keyscan
)

package() (
    # Create the exact directory structure in __staging__
    mkdir -p "$PKG_DEST/usr/bin"
    mkdir -p "$PKG_DEST/etc/ssh"
    mkdir -p "$PKG_DEST/usr/share/man/man1"
    mkdir -p "$PKG_DEST/usr/share/man/man5"

    # Populate executables
    cp -a ssh scp sftp ssh-add ssh-agent ssh-keygen ssh-keyscan \
        "$PKG_DEST/usr/bin/"
    chmod 0755 "$PKG_DEST/usr/bin/"*

    # Populate client configuration
    cp -a ssh_config "$PKG_DEST/etc/ssh/ssh_config"
    chmod 0644 "$PKG_DEST/etc/ssh/ssh_config"

    # Populate man pages
    cp -a ssh.1 scp.1 sftp.1 ssh-add.1 ssh-agent.1 ssh-keygen.1 ssh-keyscan.1 \
        "$PKG_DEST/usr/share/man/man1/"
    cp -a ssh_config.5 \
        "$PKG_DEST/usr/share/man/man5/"
    chmod 0644 "$PKG_DEST/usr/share/man/man1/"*
    chmod 0644 "$PKG_DEST/usr/share/man/man5/"*
)
