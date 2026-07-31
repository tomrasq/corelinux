#!/bin/sh

# fucking manual install

DIST="/home/tomrasq/dev/corelinux/dist"

cp -a __staging__/etc/* "$DIST/etc/"
cp -a __staging__/lib64/* "$DIST/lib64/"
cp -a __staging__/sbin/* "$DIST/sbin/"
cp -a __staging__/usr/* "$DIST/usr/"
cp -a __staging__/var/* "$DIST/var/"
