---
name: "miser"
description: "Use for Miser: the economical bytecode implementation of ANSI Common Lisp, with small, stripped and static executables; running it, saving worlds and executables, its MISER- extension packages, building it, and its status. For the Common Lisp standard, use the common-lisp skill."
---

# Miser

Miser is an economical implementation of the full ANSI Common Lisp standard, from the coalton-lang organisation. Apart from a small bytecode virtual machine in ISO C11, it's written in Common Lisp and self-hosting. Its compiler, standard library and runtime need only the system's C library and take about 3 MB of disk and memory, so it suits small executables, low memory use, portability and non-executable memory. MIT licence; the README says it's built with AI assistance and comes with no warranty.

## Status

**New and changing fast.** Announced December 2026; latest release tag `v0.3.0`, latest commit 2026-12-20 (checked 2026-12-21). Features arrived quickly: early December coverage said it had no FFI or sockets, but by 0.3.0 the README lists both. **Always check the README and release notes for the installed version** before saying what Miser can do.

## Sources, ranked

1. **The README** and **`docs/manual.md`**, `https://github.com/coalton-lang/miser`: running, saving, extensions, building, performance. `docs/ansi.md` covers conformance.
2. **Releases**, `https://github.com/coalton-lang/miser/releases`: per-platform zips and notes.
3. **The announcement**, `https://www.stylewarning.com/posts/miser/`.

## Ground rules

1. **Check the version** (`miser --version`) and match it to the README for that release.
2. **Check each `MISER-` package in the manual** before giving function names beyond those listed here.
3. **Don't download, install or run Miser for the user.** Link its releases and README; it's new, so let the user decide.
4. **Library support is still being worked out** in the community (Miser ports of CFFI and bordeaux-threads are in progress elsewhere), so test a library before promising it loads.

## Running

- `miser [OPTION...] [FILE [ARGUMENT...]]`: no arguments starts the REPL; FILE (source, a tape, or a world) runs and exits. Scripts can start with `#!/usr/bin/env miser`.
- Options: `-e`/`--eval FORM`, `-l`/`--load FILE`, `-i`/`--interactive` (REPL after the rest), `-h`/`--help`, `--version`, `--`.
- Without the REPL, an unhandled error prints a backtrace and exits with status 1. A REPL session first loads the file named by `MISER_PRELOAD`.
- **Downloads:** release zips for `x64` and `arm64`. On Linux, `-glibc` needs glibc 2.17 or later and `-musl` is static; on Windows, `-static` or `-ucrt`.

## Saving

- `(miser-exe:save-the-world "app")` saves `app.mir`, started with `miser app.mir`; `:exit t` exits after saving.
- `(miser-exe:save-executable "hello" :toplevel 'main :level 3)` makes a standalone executable, stripped at a level from 0 to 4. Build on the target platform. The static musl build makes a stripped "hello, world" of about 1.2 MB.

## Extensions (from the README)

`MISER-EXE` (worlds, executables, save hooks), `MISER-EXT` (package locks and package-local nicknames, weak objects, finalizers, custom hash table tests, IEEE float control, debugger hooks, `require` providers), `MISER-DEBUG`, `MISER-THREAD`, `MISER-MOP`, `MISER-GRAY`, `MISER-SOCKET`, `MISER-DEFLATE`, `MISER-PROF`, `MISER-FFI`, `MISER-SYS` (command line, environment, files, running programs, exit). ASDF is included.

## Building

Bootstrap with SBCL or Clozure CL and a C11 compiler: `make release` gives `build/miser`. Windows uses `build.bat` with clang-cl or MSVC. A smaller **Miser MicroCL** subset builds with `make subset SUBSET=microcl`. 32-bit builds are experimental.

## How to answer

- Give the exact command line or `miser-exe` call, and say which Miser version it's for.
- Recommend Miser for small or static executables and low memory use; for peak speed or mature library support, compare it with SBCL or CCL honestly.

## About this skill

- **Author:** the Phoeron
- **License:** MIT
- **Snapshot:** checked 2026-12-21 against the Miser README at commit `5a50b61` (release `v0.3.0`).
