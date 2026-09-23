---
layout: "pages"
---

# Building Corelinux

*&mdash;Last update: Aug 18 2026*

This is a non-extensive guide on bootstrapping your build of Corelinux.

It comes with many ports already configured via BUILD recipes, simple script files inside each package directory.

That will make your life much easier because many tricks were already applied beforehand.

Sometimes one or another will require minor fixes or adjustments for your use case (e.g. prefix installation, etc.).

Here we adopted safe defaults according to the initial structure of directories built by Corelinux scripts.

### Conventions

Code that should be executed in the terminal follows the format:

```
$ command
```

Where `$` just represents your terminal, as regular user.

Many commands require a priliveged or root user, so they may appear either starting with `#` or `$ doas`. If you use `sudo` instead, just replace `doas` accordingly.

## Setting Up the Build Environment

Before starting the build process, ensure your host environment contains the standard cross-compilation toolchain and utilities:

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
- gperf
- python3
- doas or sudo

> NOTE about doas: if you've sude installed, replace all commands that required privileged access with it.

Also verify you've an active internet connection to download the packages.

---

## Bootstrapping the Root Tree

Export your build environment variables and initialize the base directory structure before compiling any ports:

```
$ export SYSROOT="$(pwd)/dist"

$ . bin/env

$ bin/bootstrap
```

Check the `dist/` folder to ensure that all directories were successfully created:

It should produce something like:

```
$ ls dist/
bin  boot  dev  etc  home  lib  lib64  mnt  proc  root  run  sbin  sys  tmp  usr  var
```

> IMPORTANT: Setting SYSROOT guarantees that all compiled packages stage cleanly into corelinux/dist (your target sysroot) rather than targeting your host system\'s root directory (/).

Always verify `SYSROOT` is set in your active shell before invoking build to prevent accidental host pollution.

---

## Building Packages

To fetch and extract package source code:

```
$ fetch <package_name>
$ unpack <package_name>
```

Notice that, for `fetch` work properly, every package needs a `PKG_URL` set correctly.

> Some packages will not finish the download due to server restrictions and anti-bot systems. If the package is not available via `fetch` command or if it returns an empty file, you'll need to download it manually using any other tool available (e.g. using your web browser)

This downloads the archive, saves it as `source.tar.gz`, and extracts it into the working directory `__src`.

The `build()` and `package()` functions defined inside each port\'s BUILD recipe execute within __src.

To compile and stage a package into `$SYSROOT`:

```
$ build <package_name>
```

Example: `build coreutils`

---

## Package Order -- Milestones

### Phase 1: Minimal Base

In this initial phrase, our goal is to build a minimal runtime environment capable of spawning a clean, isolated root shell inside `dist/`.

#### Planning Your Target Kernel Version

Before compiling `linux-headers`, decide on the specific kernel version you intend to run on your target hardware.

- **Version Alignment**: It is strongly recommended to match the version of your ports/linux-headers package with the kernel source tarball you will download from Kernel.org in Phase 3. For instance, if you plan to boot kernel `6.12.x`, update `ports/linux-headers/BUILD` to fetch `6.12.x` before kicking off the build process.

- **Note on Kernel ABI**: The Linux UAPI (User API) maintains strict backward compatibility. A newer kernel (e.g., 6.12) will run reliably with older headers (e.g., 6.10), but matching them upfront ensures your toolchain and sysroot remain clean, predictable, and consistent.

- **Targeting LTS Releases**: As a general rule, aim for a Long-Term Support (LTS) kernel version. LTS releases receive extended maintenance, bug fixes, and security patches, providing superior stability, fewer regressions, and broad hardware compatibility for host system bootstrapping.


#### 1. Base Runtime, Auth, Shell & Core Tools

The first package is `linux-headers`. Make sure to match the chosen kernel version that will be required in Phase 3 of this guide.

- linux-headers
- glibc
- libxcrypt
- shadow
- zlib
- ncurses
- util-linux
- bash
- coreutils

#### Verifying Phase 1

Verify SYSROOT points to your `dist/` directory and test your initial environment:

```
$ cl-chroot
```

If you land at a root shell prompt, your base runtime is functional:

```
bash-5.3#
```

Congratulations, your basic rootfs is now complete. Let's make it bootable on the next phase.

---

### Phase 2: Boot Tools And Hardware Support

Now it's time to add hardware initialization tools, compile a Linux kernel, build an initramfs, and stage GRUB to transform `dist/` into a fully bootable USB installation.

#### 1. Init System & Process Control

- procps
- sysvinit
- e2fsprogs

> NOTE on `sysvinit`: I've chosen it because it's probably the most simple init system available. If you need something more robust or modern, you can pick one of openrc, runit or even a more ~bloated~ complete solution like... systemd.


#### 2. Hardware, Devices & Module Management

- zstd
- kmod
- gperf
- eudev / udev
- bzip2
- xz
- kbd

**Optional**:

- pciutils
- usbutils

Quick explanation about each one:

**zstd** - compression lib, kmod needs it to uncompress kernel modules

**kmod** - provides the utilities `lsmod`, `modprobe`, `insmod` and others

**gperf** - is required by eudev, needs to be installed in the host system

**eudev** - device node creation and dynamic hotplugging

**bzip2, xz** - compression libs required by kbd

**kbd** - console keymaps, terminal fonts and keyboard layout support

**pciutils** - provides lspci for hardware discovery

**usbutils** - provides lsusb for runtime USB bus inspection

#### 3. Bootloader Infrastructure

- grub          -> configured for UEFI in this guide

---

### Phase 3: Kernel, Initramfs & USB Storage Target

With the essential hardware and boot utilities staged inside `dist/`, prepare the live kernel image and bootable USB medium.


#### Step 1: Compile the Linux Kernel & Install Modules

Download the kernel package at [Kernel.org](https://kernel.org).

Make sure to match the kernel version with that from the `linux-headers` package.

In case you need a different kernel version, be sure to download and re-compile it.

Configure the Linux kernel source for your target architecture (make menuconfig). Ensure built-in or module support for:

- EFI Framebuffer & VESA console
- USB Mass Storage & USB HID / input drivers
- ext4 filesystem support
- Devtmpfs auto-mount (CONFIG_DEVTMPFS_MOUNT)

**Tip: Streamlining Kernel Configuration**

To avoid manually hunting down every module your machine needs, run:

```
$ make localmodconfig
```

This command inspects your host's currently loaded modules (lsmod) and automatically selects them inside your `.config` file, cutting down build times and configuration guesswork.

> Note on Storage Controllers: If you plan to boot Corelinux from an NVMe drive or specific host hardware, ensure the NVMe block driver (CONFIG_BLK_DEV_NVME) and your disk controller drivers are explicitly set to built-in (=y) rather than modules (=m), or included in your initramfs. Otherwise, the kernel won't be able to mount the root filesystem at boot!


Compile and install the kernel image and modules directly into `dist/`:

```
$ make -j$(nproc)

$ make modules_install INSTALL_MOD_PATH="$SYSROOT"

$ cp arch/x86/boot/bzImage "$SYSROOT/boot/vmlinuz-linux-5.19.17"
```

> NOTE update the `5.19.17` number with the version of your choice.


#### Step 2: Generate the Initramfs Image

Generate the compressed initial RAM filesystem using Corelinux\'s `mkinitfs` tool:

```
$ mkinitfs --sysroot "$SYSROOT" --output "$SYSROOT/boot/initramfs-corelinux.img" --install
```

#### Step 3: Partition & Format the Target USB Drive (fdisk)

Identify your USB block device using `fdisk -l` or `lsblk` (e.g., /dev/sdX). Double-check the device node to avoid overwriting host drives.

Run `fdisk` interactively on your drive:

```
$ doas fdisk /dev/sdX
```

Follow these exact key sequences inside `fdisk`:

1. Create a GPT partition table:
   - Type 'g' and press Enter.

2. Create the EFI System Partition (ESP):
   - Type 'n' -> Press Enter (Partition 1).
   - First sector: Press Enter (default 2048).
   - Last sector: Type '+512M' and press Enter.
   - Change partition type: Type 't' -> Type '1' (EFI System).

3. Create the Root Partition:
   - Type 'n' -> Press Enter (Partition 2).
   - First sector: Press Enter (default).
   - Last sector: Press Enter (uses remaining disk space).

4. Save and exit:
   - Type 'w' and press Enter to write changes to disk.

Now format the newly created partitions:

```
$ doas mkfs.fat -F32 /dev/sdX1
$ doas mkfs.ext4 -F /dev/sdX2
```

#### Step 4: Create the Root User and Group

First create the `passwd` and `group` files:
```
$ cat << 'EOF' > "$SYSROOT/etc/passwd"
root:x:0:0:root:/root:/bin/sh
EOF

$ cat << 'EOF' > "$SYSROOT/etc/group"
root:x:0:
EOF

$ chmod 644 "$SYSROOT/etc/passwd" "$SYSROOT/etc/group"
```

Create a hash for the root password with `hash-pw` utility and add the generated hash to the shadow file:

```
$ HASH=$(hash-pw | tail -n 1)

$ echo "root:${HASH}:19800:0:99999:7:::" > "$SYSROOT/etc/shadow"

$ chmod 600 "$SYSROOT/etc/shadow"
```

#### Step 5: Mount USB & Sync dist/ Payload

Mount the formatted target partitions onto a temporary location, then copy your fully staged `dist/` tree
(which already contains `/boot/vmlinuz-linux-5.19.17` and `/boot/initramfs-corelinux.img`):

```
$ doas mkdir -p /mnt/corelinux
$ doas mount /dev/sdX2 /mnt/corelinux

$ doas mkdir -p /mnt/corelinux/boot
$ doas mount /dev/sdX1 /mnt/corelinux/boot

```

Finally, copy all files from dist to your new root mount point:
```
$ doas cp -a "$SYSROOT/*" /mnt/corelinux/
$ doas chown -R root:root /mnt/corelinux
```

#### Step 5: Install GRUB & Configure Bootloader

Install GRUB to the mounted USB drive and set up the boot configuration (replace sdX with your USB device e.g. sda1)

```
$ doas grub-install --target=x86_64-efi \
               --efi-directory="/mnt/corelinux/boot" \
               --boot-directory="/mnt/corelinux/boot" \
               --bootloader-id=corelinux \
               --modules="part_gpt fat ext2 normal configfile search search_fs_uuid linux" \
               --removable \
               --no-nvram \
               --recheck \
               --debug
```

A template is provided so you can easily edit and use it as your main Grub configuration.

It's located ate `templates/boot/grub/grub.cfg.template`.

Copy the configuration to your device. From `corelinux/` directory:

```
$ doas cp templates/boot/grub/grub.cfg.template $SYSROOT/boot/grub/grub.cfg
```

Edit the template menu entries with the information about your UUID root partition, also fixing the kernel `vmlinuz-linux-x.x.x` with the correct version.

Use the command `blkid` to see the correct UUID for your root partition:

```
$ doas blkid /dev/sdX
```

Done. You're ready to reboot into your brand new Corelinux.

Umount the USB partition:

```
$ doas umount -R /mnt/corelinux
```

At this stage, you may be able to unmount the USB stick and boot directly into Corelinux.

---

### Phase 4: Native Toolchain & Self-Hosting

The goal here is to achieve independence from the host build environment by compiling a native toolchain directly within Corelinux.

#### 1. Math Libraries & Core Compiler Infrastructure

- gmp
- mpfr
- mpc
- isl
- binutils
- gcc
- libstdc++
- make

#### 2. Security & Access Control

- attr
- acl
- libcap
- opendoas

#### 3. Build Automations & Compression Utilities

- xz
- bzip2
- lz4
- m4
- bison
- flex
- pkgconf
- autoconf
- automake
- libtool

#### 4. Extended Text & File Processing

- sed
- gawk
- grep
- diffutils
- findutils

#### 5. Network, Runtime Libraries & Extended System Tools

- libffi
- expat
- pcre2
- iproute2
- dhcpcd
- perl
- python
- ruby
- git
- wpa_supplicant
- dhcpcd

## Congratulations

If you made it this far, you're a true warrior.

Now that you've a full Linux working, you can go forward and install X11. Or Wayland.
