#!/bin/sh
# ports/git/BUILD

PKG_NAME="git"
PKG_VERSION="2.50.0"

MAKE_FLAGS="
    prefix=/usr
    NO_PERL=1
    NO_PYTHON=1
    NO_TCLTK=1
    NO_GETTEXT=1
    NO_EXPAT=1
    NO_OPENSSL=1
    NO_INSTALL_HARDLINKS=1
"

build() (
    make $MAKE_FLAGS strip all
)

package() (
    make $MAKE_FLAGS DESTDIR="$PKG_DEST" install

    # Clean up empty template directories left behind without Perl/Python
    rm -rf "$PKG_DEST/usr/share/git-core/templates/hooks"
    rm -rf "$PKG_DEST/usr/share/locale"
)
