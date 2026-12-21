---
name: "mezzano"
description: "Use for Mezzano: an operating system written in Common Lisp, with its own Common Lisp implementation; running its demo images, building from source with MBuild, and what it supports. For the Common Lisp standard, use the common-lisp skill."
---

# Mezzano

Mezzano is an operating system written in Common Lisp (repository owner `froggey`), with its own Common Lisp implementation, GUI, file systems, networking and drivers. Quicklisp and McCLIM have been ported to it.

## Status

Active. Latest commit 2026-12-11 (checked 2026-12-21). Demo releases (tags `demo3` to `demo5`) are published on GitHub. The README's changes since Demo 4 include a USB stack, EXT2/3/4 support, multicore (SMP) support, hardware-accelerated 3D through QEMU's Virgl, async APIs, networking improvements, weak objects, recoverable stack overflows and memory faults, building on Windows, and better CLOS and MOP conformance.

## Sources, ranked

1. **The repository**, `https://github.com/froggey/Mezzano`: README and releases.
2. **MBuild**, `https://github.com/froggey/MBuild`: building from source.
3. **IRC:** `#mezzano` on Libera Chat.

## Ground rules

1. **Set expectations:** the README says x86-64 images are published, AArch64 works on some hardware, and getting Mezzano running on any given machine or emulator is usually a project that means digging into the code.
2. **Recommend VirtualBox for the demo images,** which they're designed for: about 2 GB of RAM, a virtio-net NIC and an Intel HDA audio controller. QEMU is also supported.
3. **Don't assume a library works on Mezzano** because it's portable; check, since its implementation and OS interfaces differ from Unix.

## How to answer

- Point to the demo releases for trying it, and MBuild for building.
- Say what's supported, from the README, with its date.

## About this skill

- **Author:** Claude (Anthropic)
- **Maintainer:** the Phoeron
- **License:** MIT
- **Snapshot:** checked 2026-12-21 against the Mezzano README (commit `ce6cc25`) and its tags.
