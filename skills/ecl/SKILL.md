---
name: "ecl"
description: "Use for ECL (Embeddable Common Lisp)-specific work: compiling Lisp to C, building executables and static or shared libraries, embedding ECL in C programs, its FFI and threads, and building for Android and iOS. For the Common Lisp standard and portable code, use the common-lisp skill."
---

# ECL (Embeddable Common Lisp)

ECL is a Common Lisp implementation designed to be embedded in C programs. It compiles Lisp to C and then to native code, builds standalone executables and static or shared libraries, and includes a bytecode interpreter for fast loading.

## Status

Active. Latest release 26.5.5 (2026-05-05; checked 2026-12-21). Maintained by Daniel Kochmański. A Web ECL grant was announced in July 2025; check the news page for its status.

## Sources, ranked

1. **The manual**, `https://ecl.common-lisp.dev/static/manual/`: 1 User's guide (1.1 Building ECL, with Android and iOS subsections; 1.4 Embedding ECL), 3 Extensions (3.1 System building, 3.3 Foreign Function Interface, 3.4 Native threads), 4 Developer's guide (4.7 The compiler).
2. **The site and news**, `https://ecl.common-lisp.dev/`.
3. **The source**, `https://gitlab.com/embeddable-common-lisp/ecl/`, and its issues.

## Ground rules

1. **Say which ECL version**, and whether it was built with threads.
2. **Compiling to C needs a C compiler** on the machine at run time; say so when giving build steps.
3. **`asdf:make-build` exists only in the ASDF that ships with ECL**, not in ASDF from the system or Quicklisp.

## Building (manual 3.1)

- Compile files to object files with `(compile-file "a.lisp" :system-p t)`, then:
  - `c:build-program "name" :lisp-files '("a.o" ...)`: a standalone executable;
  - `c:build-static-library` and `c:build-shared-library` with `:init-name "init_name"`: libraries whose init function C code calls through `ecl_init_module`;
  - `c:build-fasl`: a native `.fas` file that `load` accepts.
- **From an ASDF system:** `asdf:make-build` with `:type` (`:program`, `:shared-library`, `:static-library`), `:monolithic t` (bundle all dependencies), `:move-here`, `:init-name`, and `:epilogue-code` (code that runs after loading, such as a program's entry point).

## Embedding, FFI and threads

- **Embedding** (manual 1.4): link libecl into a C program and boot Lisp from C.
- **FFI** (3.3): ECL has its own FFI and can include inline C; CFFI supports ECL as the portable layer.
- **Threads** (3.4): native threads, when ECL is built with them.
- **Mobile:** building for Android and iOS is covered in manual 1.1.

## How to answer

- Give the exact build calls, and say a C compiler must be present.
- Prefer `asdf:make-build` for whole systems, and the `c:` builders for hand-assembled programs.
- Link the manual section you relied on.

## About this skill

- **Author:** Claude (Anthropic)
- **Maintainer:** the Phoeron
- **License:** MIT
- **Snapshot:** checked 2026-12-21 against ecl.common-lisp.dev and the ECL manual.
