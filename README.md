# corelinux

Jul, 27 2026

This is *not* a Linux distribution. Well, it's something close.

Corelinux is rather a **blueprint** for building your own custom Linux system.

Imagine LFS (*Linux From Scratch*) but already a bit scratched.

## why

I was so tired of rolling releases... every week a new shiny thing, made only to drag away my poor mobile's data plan.

But also I can't stand how bloated some distros are.

Best distros I've tried are arch, Artix and Alpine, each one with its qualities.

Arch and Artix, for obvious matters (rolling stones), didn't suit my purpose.

Alpine is just great, in all senses. But with greatness comes... well it uses musl, which is *great*, but many, many (perhaps most) binary packages will not run easily. So, either the package is in the apk, or you'll need to compile it.

Also, busybox works really well and it's fast: however, for compiling certain packages, it'll lack the required parameters, making things escalate to a couple hours noodling around installation scripts.

To make things worse, every distro has taken political sides, against developers, maintainers, and everything else. On this matter, Alpine decided to not include XLibre on its package system. Which is... well they do what they wish, it's *theirs* distro, not mine.

If difficulty is inevitable, I thought: time to build something new.

Or something more modular, independent.

I always postponed this enormous task, but now we have AI.

And so I did it: started from scratch, straight from my Artix host.

The result is not exactly a *ready-to-go* distro, a perfect solution (neither is it's purpose), or whatever it could be.

It's a simple directory structure, with a list of *ports* (I liked this name), where you can add anything you want, and compile.

I created a system of composable scripts, simple BUILD files that I call *recipes*.

The recipe contains all the information to configure, make and install every package.

It can be customizes with *any* option under the sun.

Of course that took a lot of time testing, non-stop trial-and-error sessions, and a lot of frustration, sweat and tears.

But now it's done, and we all have this paved path for a fully customized Linux build.

And this is all we need. Freedom.

## getting started

Corelinux provides a few scripts:

- init_dirs: creates the basic directory tree for a Linux system
- ports/build: called to compile and package your programs
- ports/install: install the package into the rootfs

## building order

One of the most important things when building Linux is the order of packages.

From the most basic ones to those which have more dependency on other.

We strongly advise that you follow this sequence:

TODO


## aknowledgements

Many applications contributed to build my vision about a lean, efficient and minimalist environment.

- suckless
- sqlite
- V lang
- hyprland
- sway
... and many more

# license

I don't care, use it in the way that fits best.

