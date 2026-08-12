#!/bin/sh

rm -rf __staging/usr/lib64/*.a

rm -f __staging/usr/bin/clang-tblgen
rm -f __staging/usr/bin/llvm-tblgen
rm -f __staging/usr/bin/diagtool
rm -f __staging/usr/bin/llvm-ctxprof-util
rm -f __staging/usr/bin/llvm-dlltool

rm -rf __staging/usr/share/clang
