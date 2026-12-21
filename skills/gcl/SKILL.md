---
name: "gcl"
description: "Use for GNU Common Lisp (GCL)-specific work: its C-based native compilation, its ANSI and CLtL1 modes, its role as host for Maxima, ACL2, Axiom and FriCAS, and its releases and packages. For the Common Lisp standard and portable code, use the common-lisp skill."
---

# GNU Common Lisp (GCL)

GCL is the GNU Project's Common Lisp, descended from Kyoto Common Lisp (KCL and AKCL). It compiles Lisp through the system's C compiler to native object code. It serves mainly as the compiler and runtime for large Lisp applications: Maxima, ACL2, Axiom, FriCAS and hol88.

## Status

Active, slow-moving. Latest stable release **2.7.1 (2025-04-11)**, the culmination of many years of work towards ANSI compliance (checked 2026-12-21). Earlier releases: 2.7.0 (2023) and the 2.6.x series. Debian and Ubuntu package it as `gcl27`, maintained by Camm Maguire.

## Sources, ranked

1. **The 2.7.1 release notes**, `https://www.gnu.org/software/gcl/RELEASE-2.7.1.html`, and the GCL page, `https://www.gnu.org/software/gcl/`.
2. **The source**, `https://git.savannah.gnu.org/cgit/gcl.git`, and the `gcl-devel` mailing list.
3. **Distribution packages** (`gcl27`, `gcl27-doc`).

## Ground rules

1. **Say which version and mode.** GCL has historically shipped CLtL1 and ANSI images; 2.7.1's ANSI compliance needed changes that break backward compatibility in all images, including how functions are represented.
2. **Don't assume full ANSI conformance** on older versions; some distributions still describe GCL as mostly following CLtL1.
3. **A C compiler is part of compilation**, so it must be installed.

## How to answer

- Recommend GCL mainly when the user is building or running Maxima, ACL2, Axiom or FriCAS on it; for general work, point to a more widely used implementation and say why.
- Say which GCL version an answer applies to.

## About this skill

- **Author:** Claude (Anthropic)
- **Maintainer:** the Phoeron
- **License:** MIT
- **Snapshot:** checked 2026-12-21 against the GCL 2.7.1 release announcement and notes, and distribution package pages. The GCL site and repository couldn't be fetched directly.
