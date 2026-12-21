---
name: "portability-layers"
description: "Use when writing Common Lisp code that needs threads, foreign functions, sockets, the MOP, weak objects, Gray streams, encodings, package-local nicknames or OS access across implementations: which portability library to use (bordeaux-threads, CFFI, usocket, closer-mop, trivial-* and others), and how to check it supports the user's implementation."
---

# Portability layers

The ANSI standard leaves threads, foreign calls, sockets, the metaobject protocol, weak objects, extensible streams and most OS access to implementations. Portability libraries wrap each implementation's own interface behind one API, so code runs unchanged across implementations. Prefer them to implementation-specific calls unless the user wants implementation-specific code.

## Status

The libraries below were all in the Quicklisp dist `2026-11-29` (checked 2026-12-21); the date is each one's latest release there. Check the dist again before relying on a date (see the quicklisp skill).

## Sources, ranked

1. **Each library's own repository and documentation**: supported implementations, API, and changes.
2. **The Quicklisp dist indexes**: system names and release dates (see the quicklisp skill).
3. **The implementation's manual**, for the native facility a library wraps.

## Which library for what

| Need | Library (Quicklisp system) | Latest release in the dist |
|---|---|---|
| Threads, locks, condition variables, semaphores, atomics | `bordeaux-threads`; its newer API is the `bt2` package (nickname `bordeaux-threads-2`) | 2024-10-12 |
| Foreign functions and memory | `cffi`; `cl-autowrap` generates bindings from C headers; `static-vectors` gives arrays shareable with C | 2026-11-29; 2024-10-12; 2024-10-12 |
| TCP and UDP sockets | `usocket`; `iolib` for a fuller I/O layer (older release) | 2026-11-29; 2021-06-30 |
| The metaobject protocol | `closer-mop` | 2026-11-29 |
| Weak pointers and hash tables, finalizers, `gc` | `trivial-garbage` | 2026-11-29 |
| Gray streams (user-defined streams) | `trivial-gray-streams` | 2026-11-29 |
| Package-local nicknames | `trivial-package-local-nicknames` | 2026-11-29 |
| Normalised `*features*` (OS, CPU, endianness) | `trivial-features` | 2026-11-29 |
| Character encodings and octets | `babel` | 2026-01-01 |
| OS and file-system calls (POSIX) | `osicat` | 2026-01-01 |
| Backtraces | `trivial-backtrace` | 2026-11-29 |
| Running code on the main thread (GUI toolkits) | `trivial-main-thread` | 2026-11-29 |
| IEEE float traps, infinities and NaNs | `float-features` | 2026-11-29 |
| Files, pathnames, processes, environment | UIOP, which ships with ASDF (see the asdf-uiop skill) | with ASDF |

## Ground rules

1. **Check implementation support** before recommending a library: read its README or source for the implementations it supports, especially for LispWorks, Allegro CL, ABCL, Clasp and newer implementations such as Miser, where support varies.
2. **Prefer UIOP** for files, processes and the environment; it needs no extra dependency.
3. **Use `bt2` for new code with bordeaux-threads.** The library's manual, `https://sionescu.github.io/bordeaux-threads/`, documents both APIs.
4. **Use `closer-mop` for MOP code** (see the common-lisp skill), and test on more than one implementation.
5. **Name the Quicklisp system** and check its current release date; some (`iolib`) haven't had a release in years.

## How to answer

- Give the Quicklisp system name, the package to use, and a short example.
- Say which implementations the library supports, from its own documentation.
- When the user's implementation has a better native facility and portability doesn't matter to them, say so (see that implementation's skill).

## About this skill

- **Author:** Claude (Anthropic)
- **Maintainer:** the Phoeron
- **License:** MIT
- **Snapshot:** checked 2026-12-21 against the Quicklisp dist `2026-11-29` indexes and the bordeaux-threads repository (commit `a44d59e`).
