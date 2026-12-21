---
name: "ccl"
description: "Use for Clozure CL (CCL)-specific work: kernels and images, command-line options, save-application, threads, the foreign function interface and interface databases, sockets, run-program, and the Objective-C bridge and Cocoa IDE on macOS. For the Common Lisp standard and portable code, use the common-lisp skill."
---

# Clozure CL (CCL)

Clozure CL is a free, fast-compiling native-code implementation with native threads, a precise garbage collector, an interface database for calling C without hand-written declarations, and an Objective-C bridge with a Cocoa IDE on macOS.

## Status

Active. Latest release 1.14 (tagged 2026-10-27; checked 2026-12-21). Its headline is a port to 64-bit ARM, so it runs natively on Apple silicon (`darm64cl`) and 64-bit ARM Linux (`arm64cl`). Other builds: Linux x86 (`lx86cl64`), macOS Intel (`dx86cl64`), FreeBSD, Solaris, Windows, and 32-bit ARM on Raspberry Pi OS (`armcl`). The Cocoa IDE ships as a universal, signed `Clozure CL.app`. **1.14 changed the heap image and fasl versions on every port:** recompile all fasls, and rebuild from source with the 1.14 bootstrap binaries.

## Sources, ranked

1. **The manual**, `https://ccl.clozure.com/docs/ccl.html` (one long page): Installing and Running, Using Clozure CL (including Saving Applications), Programming with Threads, Programming with Sockets, Running Other Programs as Subprocesses, The Foreign Function Interface, The Objective-C Bridge, Platform-specific notes.
2. **Releases**, `https://github.com/Clozure/ccl/releases`: binaries and per-release notes.
3. **The running image** and the source, `https://github.com/Clozure/ccl`.

## Ground rules

1. **Say which kernel and version** (`(lisp-implementation-version)`, which in 1.14 also names the backend).
2. **Package-qualify CCL symbols** (`ccl:`) and offer the portable library as the alternative.
3. **Check save-application's keywords in the manual** before giving them; this skill hasn't verified all of them.

## Running and saving

- Each port has its own kernel executable (names above) and matching heap image. Command-line options and `ccl:*unprocessed-command-line-arguments*` are under "Command Line Options"; `ccl:*command-line-argument-list*` holds the full argument list.
- `ccl:quit` exits (`&optional (exit 0)`).
- `ccl:save-application` saves an image; its `:prepend-kernel` argument makes a standalone executable. The entry-function keyword is believed to be `:toplevel-function`, but this skill couldn't confirm it in the manual, so check before using it.

## Facilities (names from the manual)

- **Threads:** `ccl:process-run-function`, `ccl:make-lock`, `ccl:with-lock-grabbed`, `ccl:make-semaphore`.
- **Subprocesses and environment:** `ccl:run-program` (`program args &key (wait t) ...`), `ccl:getenv`.
- **Sockets:** `ccl:make-socket`.
- **Foreign functions:** `ccl:external-call`; the `#_` reader macro calls a foreign function and `#$` reads a foreign constant, both using the **interface database**, so most C APIs need no hand-written declarations. Shared libraries open with `open-shared-library` (see "The Foreign Function Interface").
- **macOS:** the Objective-C bridge and Cocoa programming ("The Objective-C Bridge", "Cocoa Programming in Clozure CL").

## How to answer

- Name the kernel for the user's platform, and say whether something is macOS- or ARM-specific.
- Write portable code unless asked for CCL-specific code.
- Link the manual section you relied on.

## About this skill

- **Author:** Claude (Anthropic)
- **Maintainer:** the Phoeron
- **License:** MIT
- **Snapshot:** checked 2026-12-21 against the 1.14 release notes and tag, and the CCL manual. Running CCL to check its symbols was blocked in this environment, so names come from the manual only.
