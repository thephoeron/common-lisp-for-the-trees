---
name: "sbcl"
description: "Use for SBCL-specific work: command-line options, saving cores and executables, the compiler and its notes, the debugger, package locks, sb-ext, sb-thread, sb-alien, sb-bsd-sockets, profiling and contrib modules. For the Common Lisp standard and portable code, use the common-lisp skill."
---

# SBCL (Steel Bank Common Lisp)

SBCL is a free, high-performance native-code compiler for Common Lisp, descended from CMUCL. It's the most widely used open-source implementation, and the default target of most community libraries.

## Status

Active. Latest release 2.6.11 (2026-11-29; checked 2026-12-21). Releases come about monthly, at the end of each month.

**Binaries:** the latest release has official binaries for Linux x86-64 and x86, and Windows x86-64 and ARM64. Other platforms, such as macOS ARM64 and Linux ARM64, have older official binaries, so build from source or use a package manager for the latest there. Check `https://www.sbcl.org/platform-table.html` before saying what's available.

## Sources, ranked

1. **The manual**, `https://www.sbcl.org/manual/` (one long page). Chapters: 3 Starting and Stopping (3.3 command-line options, 3.6.1 saving a core image), 4 Compiler, 5 Debugging, 6 Efficiency, 7 Beyond the ANSI Standard, 9 Foreign Function Interface, 12 Package Locks, 13 Threading, 14 Timers, 15 Networking, 16 Profiling, 17 Contributed Modules.
2. **News and release notes**, `https://www.sbcl.org/news.html`: what changed in each release.
3. **The running image:** `(describe 'symbol)`, `(documentation 'symbol 'function)`, `(lisp-implementation-version)`. Exact behaviour for the user's version.
4. **The source**, mirrored at `https://github.com/sbcl/sbcl`, and the `sbcl-help` mailing list.

## Ground rules

1. **Say which version** a behaviour applies to; with monthly releases, details change. Ask for `(lisp-implementation-version)` when it matters.
2. **Check `sb-` symbols** in the manual or the image before using them. Internal packages (`sb-impl`, `sb-kernel`, `sb-c`, `sb-vm`) aren't supported interfaces; warn before relying on them.
3. **Keep code portable by default:** reach for `sb-ext` and friends only for implementation-specific work, and offer the portable library (bordeaux-threads, CFFI, usocket and so on) as the alternative.

## Starting and saving

- **Toplevel options:** `--script FILE` (run a file and exit, no init files), `--non-interactive` (exit on error instead of entering the debugger), `--eval FORM`, `--load FILE`, `--no-sysinit`, `--no-userinit`.
- **Runtime options** come first: `--dynamic-space-size MB` (heap size), `--control-stack-size MB`, `--core FILE`.
- **Init files:** see the manual's sections on the command line and initialization files. For what a package manager adds to them, link that tool's own setup instructions (see its skill).
- **Saving an image:** `sb-ext:save-lisp-and-die` writes a core, or with `:executable t` a standalone executable, using `:toplevel` for the entry function. It must run in a Lisp with only one thread. See the delivery skill.
- **Exiting:** `sb-ext:exit`. Command-line arguments: `sb-ext:*posix-argv*`.

## Extensions (checked in SBCL 2.6.11)

- **sb-ext:** `run-program`, `gc`, `finalize`, `defglobal`, `atomic-incf`, `compare-and-swap`, `add-package-local-nickname`, `without-package-locks`, `disable-debugger`, `*invoke-debugger-hook*`, `*evaluator-mode*`, `*runtime-pathname*`.
- **Threads (sb-thread):** `make-thread`, `join-thread`, `make-mutex`, `with-mutex`, `*current-thread*`. Threads are native; `:sb-thread` in `*features*` shows the build has them.
- **Foreign calls (sb-alien):** `load-shared-object`, `define-alien-routine`, `alien-funcall`. CFFI is the portable layer over it.
- **Sockets:** `(require :sb-bsd-sockets)`, for example `sb-bsd-sockets:socket-connect`.
- **Profiling:** `(require :sb-sprof)`, then `sb-sprof:with-profiling` for the statistical profiler; chapter 16 also covers the deterministic profiler.
- **Contrib modules** load with `require`: `sb-bsd-sockets`, `sb-sprof`, `sb-posix`, `sb-introspect`, `sb-concurrency` and others (chapter 17).

## Compiler and debugging

- The compiler prints **notes** about optimisation and **style warnings**; read them before declaring code finished. `(declaim (optimize (speed 3)))` makes it explain what it couldn't optimise.
- **Package locks** (chapter 12) protect `COMMON-LISP` and SBCL's own packages; redefining a locked symbol signals an error. Use `without-package-locks` only with a reason.
- The **debugger** (chapter 5) lists restarts by number. In scripts, `--non-interactive` or `disable-debugger` makes errors exit instead of waiting at the debugger prompt.

## How to answer

- Write portable code unless the user asks for SBCL-specific code, and package-qualify every `sb-` symbol.
- Give exact command lines for scripts and builds.
- Link the manual chapter you relied on, and say which SBCL version you checked.

## About this skill

- **Author:** the Phoeron
- **License:** MIT
- **Snapshot:** checked 2026-12-21 against sbcl.org (news, manual, platform table) and the symbols in a running SBCL 2.6.11.
