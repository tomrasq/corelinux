# Building Corelinux

*Last update: Aug 12 2026*

This is a non-extensive guide on bootstrapping your build of Corelinux.

It comes with many ports already configured via BUILD recipes, simple script files inside each package directory.

That will make your life much easier because many tricks were already applied beforehand.

Sometimes one or another will require minor fixes or adjustments for your use case (e.g. prefix installation, etc.).

Here we adopted safe defaults according to the initial structure of directories built by Corelinux scripts.

## Setting up the environment

Before starting the process, make sure you have all the requirements for compiling packages on your current OS.

- GCC / G++
- make
- bison
- flex
- autoconf
- automake
- libtool
- m4
- pkgconf / pkg-config
- tar
- xz
- gzip
- bzip2
- patch

## Bootstrapping the Root Tree

Source your environment and initialize the base directory structure before compiling any ports:

```bash
. bin/env
bin/bootstrap
```

## Building packages

Before building, you need to fetch and unpack the tarball. Both can be done with

```
$ fetch <package_name>
$ unpack <package_name>
```

This will download and save the file as `source.tar.gz` and create a directory named `__src`.

The `build ()` and `package ()` functions inside every BUILD recipe run inside `__src`.


Compiling each package can be done with the `build` script. Just call it with the package name you want to compile:

```
corelinux $ build <package_name>
```

e.g. to compile coreutils, just use `build coreutils`.

## Package Order

To build a fully functional base system (excluding GUI/X11 stack), follow this dependency order:

### 1. Toolchain & Core System Headers

- linux-headers
- glibc
- libxcrypt
- zlib
- zstd
- xz
- bzip2
- lz4

### 2. Low-Level System Utilities & Security

- gmp
- mpfr
- mpc
- isl
- attr
- acl
- libcap
- shadow
- opendoas

### 3. Core Shell & Text Processing

- ncurses
- readline
- bash
- m4
- bison
- flex
- sed
- gawk / awk
- grep
- diffutils
- findutils
- coreutils

### 4. Build System & Automations

- make
- binutils
- gcc
- libstdc++
- pkgconf
- autoconf
- automake
- libtool

### 5. Hardware, Devices & Boot

- kmod
- eudev
- util-linux
- e2fsprogs
- procps
- sysvinit
- kbd
- grub

### 6. System Libraries & Runtime Dependencies

- libffi
- expat
- pcre2
- libmnl
- libnl
- libev
- libconfig
- libyaml
- uthash

### 7. Networking & Security Tools

- iproute2
- libressl
- curl
- dhcpcd
- wpa_supplicant
- openssh

### 8. System Tools & Scripting Languages

- perl
- python
- ruby
- git
- tar
- cpio
- gzip
- unzip
- zip
- tree
- less
- lm-sensors

### 9. Base Audio Stack & Hardware APIs

- alsa-lib
- fftw
- libsndfile
- jack2
- pulseaudio
