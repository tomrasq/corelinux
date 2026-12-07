# Corelinux

Jul, 27 2026

This is *not* a Linux distribution. Well, it's something close.

Corelinux is rather a **blueprint** for building your own custom Linux system.

Imagine LFS (*Linux From Scratch*) but already a bit scratched.

## How It Works

Corelinux takes a different approach to how we install applications and software.

Nothing new really, but those are organized as *ports*. In a very simplistic way, there's a directory `ports/` which holds all the packages to be installed.

Some are required to build a fully bootable system, others are optional and can be installed at any time. Every port has a file name `BUILD` on it, similar to the `APKBUILD` files in Alpine.

This file contains instructions for building the package, in general:

- the package name, version and download URL
- the `build()` function callback, which contains the compilation commands (configure, make, meson, etc.)
- the `install()` function callback, called right after the package is compiled

Also, Corelinux provides a few building scripts to facilitate the process.

To illustrate this, after the `BUILD` file is correctly set up, we can call the sequence:

```
corelinux $ fetch <package-name>
corelinux $ unpack <package-name>
corelinux $ build <package-name>
corelinux $ doas _install <package-name>
```

That will grab the package from the `PKG_URL` address, unpack the tar file, compile and finally install it on the system's root. 

## Getting Started

Please refer to the [building guide](BUILD.md), which is a step-by-step tutorial to setup Corelinux from scratch.

There's also instructions for building a full bootable root filesystem (e.g. on a USB stick).

## Why

After many years testing different distros, I ended up in the Arch Linux ecosystem.

But I quickly became tired of rolling releases... every week a new shiny thing, made only to drag away my poor mobile's data plan.

Also I can't stand how bloated some distros are. The best ones I've tried are arch, Artix and Alpine, each one with its qualities.

Arch and Artix, for obvious matters (rolling stones), didn't suit my purpose.

Alpine is just great, in all senses. But with greatness comes... well it uses musl, which is *great*, but many, many (perhaps most) binary packages will not run easily. So, either the package is in the apk, or you'll need to compile it.

Also, busybox works really well and it's fast: however, for compiling certain packages, it'll lack the required parameters, making things escalate to a couple hours noodling around installation scripts.

To make things worse, every distro has taken political sides, against developers, maintainers, and everything else. On this matter, Alpine decided to not include XLibre on its package system. Which is... well they do what they wish, it's *theirs* distro, not mine.

If difficulty is inevitable, I thought: time to build something new. Or at least something more independent and modular.

I postponed this task for many years, but now we can use AI to accelerate the most boring tasks, like boilerplate scripts and directories, fix erroneous configure steps or even patch code that doesn't compile anymore.

And so I did it: started from scratch, straight from my Artix host.

The result is not exactly a *ready-to-go* distro, a perfect solution (neither is it's purpose), or whatever it could be.

It's a simple directory structure, with a list of *ports* (I liked this name), where you can add anything you want, and compile.

I created a system of composable scripts, simple BUILD files that I call *recipes*. Every recipe contains all the information to configure, make and install each package.

It can be customizes with *any* option under the sun, according to your needs.

Of course that took a lot of time testing, non-stop trial-and-error sessions, and a lot of frustration, sweat and tears.

But now it's mostly done (it's a continuos work of improvement), and we all have this paved path for a fully customized Linux build.

And this is all we need. Freedom.


## Aknowledgements

Many projects brought me inspiration and contributed to build my vision about a lean, efficient and minimalist environment.

- suckless dwm, st, etc.
- sqlite
- hyprland
- sway
- tools like sed, grep, awk, less...
- tiny core linux
- alpine linux
- openbsd

And many, many more.

# License

Corelinux has no license, you can download and use it in the way that fits best.

However, every package has its own license, so make sure to refer to them when appropriate.

