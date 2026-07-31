#!/bin/sh
# ports/jack2/BUILD

PKG_NAME="jack2"
PKG_VERSION="1.9.22"

build() (
    # waf="$PKG_ROOT/../waf/waf-2.1.9/waf"
        # 1. Patch the bundled waflib to use 'types' instead of the deprecated 'imp' module
    sed -i 's/import os, re, imp, sys/import os, re, sys, types/' waflib/Context.py
    sed -i 's/imp.new_module/types.ModuleType/g' waflib/Context.py

    # 2. Suppress Python 3.13 regex syntax warnings to keep your build logs clean
    export PYTHONWARNINGS="ignore::SyntaxWarning"

    python3 ./waf configure \
            --prefix=/usr \
            --alsa \
            --classic

    python3 ./waf build
)

package() (
    ############################################
    # IMPORTANT!
    # run after installation:

    # doas /sbin/setcap cap_sys_nice,cap_ipc_lock+ep /usr/bin/jackd

    # to allow realtime capabilities to jackd
    python3 ./waf install --destdir="$PKG_DEST"
)
