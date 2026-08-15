# Building Corelinux

-Last update: Aug 12 2026*

This is a non-extensive guide on bootstrapping your build of Corelinux.

It comes with many ports already configured via BUILD recipes, simple script files inside each package directory.

That will make your life much easier because many tricks were already applied beforehand.

Sometimes one or another will require minor fixes or adjustments for your use case (e.g. prefix installation, etc.).

Here we adopted safe defaults according to the initial structure of directories built by Corelinux scripts.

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

---

## Bootstrapping the Root Tree

Export your build environment variables and initialize the base directory structure before compiling any ports:

```
export SYSROOT="$(pwd)/dist"
. bin/env
bin/bootstrap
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

The build() and package() functions defined inside each port\'s BUILD recipe execute within __src.

To compile and stage a package into $SYSROOT:

```
corelinux $ build <package_name>
```

Example: `build coreutils`

---

## Package Order -- Milestones

### Phase 1: Minimal Base

> Goal: Build a minimal runtime environment capable of spawning a clean, isolated root shell inside dist/.

#### Planning Your Target Kernel Version

Before compiling `linux-headers`, decide on the specific kernel version you intend to run on your target hardware.

- **Version Alignment**: It is strongly recommended to match the version of your ports/linux-headers package with the kernel source tarball you will download from Kernel.org in Phase 3. For instance, if you plan to boot kernel `6.12.x`, update `ports/linux-headers/BUILD` to fetch `6.12.x` before kicking off the build process.

- **Note on Kernel ABI**: The Linux UAPI (User API) maintains strict backward compatibility. A newer kernel (e.g., 6.12) will run reliably with older headers (e.g., 6.10), but matching them upfront ensures your toolchain and sysroot remain clean, predictable, and consistent.

- **Targeting LTS Releases**: As a general rule, aim for a Long-Term Support (LTS) kernel version. LTS releases receive extended maintenance, bug fixes, and security patches, providing superior stability, fewer regressions, and broad hardware compatibility for host system bootstrapping.


#### 1. Base Runtime, Auth, Shell & Core Tools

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
corelinux $ cl-chroot
```

If you land at a root shell prompt, your base runtime is functional:

```
bash-5.3#
```

Congratulations, your basic rootfs is now complete. Let's make it bootable on the next phase.

---

### Phase 2: Boot Tools And Hardware Support

> Goal: Add hardware initialization tools, compile a Linux kernel, build an initramfs, and stage GRUB to transform dist/ into a fully bootable USB installation.

#### 1. Init System & Process Control

- procps
- sysvinit
- e2fsprogs

> NOTE on `sysvinit`: I've chosen it because it's probably the most simple init system available. If you need something more robust or modern, you can pick one of openrc, runit or even a more ~bloated~ complete solution like... systemd.

TODO check for additional steps on sysvinit: templates installation on /etc and so on.


#### 2. Hardware, Devices & Module Management

- kmod              -> provides lsmod, modprobe, insmod
- eudev / udev      -> device node creation and dynamic hotplugging
- kbd               -> console keymaps, terminal fonts, and keyboard layout support
- pciutils          -> provides lspci for hardware discovery
- usbutils          -> provides lsusb for runtime USB bus inspection

#### 3. Bootloader Infrastructure

- grub (configured with EFI and legacy BIOS target support)

---

### Phase 3: Kernel, Initramfs & USB Storage Target

With the essential hardware and boot utilities staged inside `dist/`, prepare the live kernel image and bootable USB medium.

#### Step 1: Compile the Linux Kernel & Install Modules

Download the kernel package at [Kernel.org](https://kernel.org).

Make sure to match the kernel version with that from the `linux-headers` package.

In case you need a different kernel version, be sure to download and re-compile it.

1. Configure the Linux kernel source for your target architecture (make menuconfig). Ensure built-in or module support for:

   - EFI Framebuffer & VESA console
   - USB Mass Storage & USB HID / input drivers
   - ext4 filesystem support
   - Devtmpfs auto-mount (CONFIG_DEVTMPFS_MOUNT)


**Tip: Streamlining Kernel Configuration**

To avoid manually hunting down every module your machine needs, run:

```
make localmodconfig
```

This command inspects your host's currently loaded modules (lsmod) and automatically selects them inside your `.config` file, cutting down build times and configuration guesswork.

> Note on Storage Controllers: If you plan to boot Corelinux from an NVMe drive or specific host hardware, ensure the NVMe block driver (CONFIG_BLK_DEV_NVME) and your disk controller drivers are explicitly set to built-in (=y) rather than modules (=m), or included in your initramfs. Otherwise, the kernel won't be able to mount the root filesystem at boot!


2. Install the kernel image and compiled modules directly into `dist/`:

```
make -j$(nproc)
make modules_install INSTALL_MOD_PATH="$SYSROOT"
cp arch/x86/boot/bzImage "$SYSROOT/boot/vmlinuz-corelinux"
```

#### Step 2: Generate the Initramfs Image

Generate the compressed initial RAM filesystem using Corelinux\'s mkinitfs tool:

```
mkinitfs --sysroot "$SYSROOT" --output "$SYSROOT/boot/initramfs-corelinux.img"
```

#### Step 3: Partition & Format the Target USB Drive

Identify your target USB device (e.g., /dev/sdX). Verify the device path carefully to avoid overwriting host data.

```
parted -s /dev/sdX mklabel gpt
parted -s /dev/sdX mkpart ESP fat32 1MiB 101MiB
parted -s /dev/sdX set 1 boot on
parted -s /dev/sdX mkpart primary ext4 101MiB 100%

mkfs.vfat -F32 /dev/sdX1
mkfs.ext4 -F /dev/sdX2
```

#### Step 4: Transfer dist/ to USB Target

Mount the USB root partition and copy the staged system:

```
mkdir -p /mnt/target
mount /dev/sdX2 /mnt/target
mkdir -p /mnt/target/boot
mount /dev/sdX1 /mnt/target/boot

cp -a "$SYSROOT/." /mnt/target/
```

#### Step 5: Install GRUB & Configure Boot Rules

Install the bootloader binaries to the USB drive and create /boot/grub/grub.cfg:

```
grub-install --target=x86_64-efi \
             --efi-directory=/mnt/target/boot \
             --boot-directory=/mnt/target/boot \
             --removable /dev/sdX

cat << \EOF > /mnt/target/boot/grub/grub.cfg
set default=0
set timeout=3

menuentry "Corelinux (Bare-Metal)" {
    linux /vmlinuz-corelinux root=/dev/sdX2 rw quiet
    initrd /initramfs-corelinux.img
}
EOF

umount -R /mnt/target
```

At this stage, you can unmount the USB stick and boot directly into Corelinux on bare-metal hardware or via QEMU!

---

### Phase 4: Native Toolchain & Self-Hosting ("The Full System")

Goal: Achieve total independence from the host build environment by compiling a native toolchain directly within Corelinux.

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

- zstd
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


## Congratulations

If you made it this far, you're a true warrior.

Now that you've a full Linux working, you can go forward and install X11. Or Wayland.
