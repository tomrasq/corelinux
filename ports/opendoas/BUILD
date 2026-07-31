#!/bin/sh
# ports/opendoas/BUILD

PKG_NAME="opendoas"
PKG_VERSION="6.8.2"

build() (
    make clean
    ./configure \
        --prefix=/usr \
        --sysconfdir=/etc \
        --with-timestamp \
        --without-pam \
        --with-shadow

    # Define Bison's internal header guards inside the C block to kill the auto-generated prototype
    sed -i 's/^%{/%{\n#define YYERROR_IS_DECLARED 1\n#define YYERROR_DECL static void yyerror(const char *, ...)/' parse.y

    make CFLAGS="-O2 -Wall -DYYERROR_DECL="
)

package() (
    #make DESTDIR="$PKG_DEST" install
    #make install DESTDIR="$PKG_DEST" CHOWN=true
    make install DESTDIR="$PKG_DEST" INSTALL_OWNER=""
)
