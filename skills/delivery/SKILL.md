---
name: "delivery"
description: "Use for delivering Common Lisp applications: building standalone executables and images on each implementation, ASDF's program-op, the Deploy library, bundling dependencies with Qlot, foreign libraries, tree shaking, and what to test before shipping."
---

# Delivery

Delivering a Common Lisp program usually means saving a Lisp image with the application loaded, often as a standalone executable, plus any foreign libraries and data it needs. Each implementation does this its own way; ASDF and a few libraries give portable entry points.

## Status

Checked 2026-12-21. The Deploy library moved from GitHub to Codeberg in August 2025 (`https://shinmera.com/projects/deploy`); its GitHub repository no longer receives updates. Deploy is in the Quicklisp dist `2026-11-29`.

## Sources, ranked

1. **The implementation's manual** (through its skill in this plugin): the native way to save images and build executables.
2. **The ASDF manual**: `program-op`, `image-op` and `uiop:dump-image` (see the asdf-uiop skill).
3. **Deploy's documentation**, at its Codeberg home.

## Per implementation

Load that implementation's skill for details:

| Implementation | How |
|---|---|
| SBCL | `sb-ext:save-lisp-and-die` with `:executable t` and `:toplevel`; only one thread may be running |
| LispWorks | `deliver` from a build script, `lispworks-… -build deliver.lisp`, levels 0 to 5 (HobbyistDV edition and up); `save-image` for development images |
| CCL | `ccl:save-application` with `:prepend-kernel` |
| ECL | `c:build-program`, or `asdf:make-build` with `:type :program` (ECL's own ASDF); compiles through C |
| Allegro CL | `excl:generate-application`, `excl:generate-executable`, or `excl:dumplisp` |
| Miser | `miser-exe:save-executable` with `:toplevel` and a stripping `:level` from 0 to 4 |
| CLISP | a saved memory image (check `ext:saveinitmem` in its implementation notes) |

## Portable routes

- **ASDF `program-op`:** give the system `:build-operation "program-op"`, `:build-pathname` and `:entry-point`, then `(asdf:make "foo")`, on implementations that support it (see the asdf-uiop skill). `uiop:dump-image` is the lower-level call.
- **Deploy** (`deploy`): an ASDF extension for fully standalone applications. It provides the operations `deploy-op`, `deploy-image-op` and `deploy-console-op`, collects foreign libraries declared with `deploy:define-library` into the output, and runs build and boot hooks. Check its documentation at the Codeberg home for the current set-up.
- **Qlot `bundle`:** copies every dependency into `.bundle-libs/`, so the application loads without Qlot or Quicklisp (see the qlot skill).

## Ground rules

1. **Build on, or for, the target platform.** Executables include the implementation's runtime; they don't cross platforms.
2. **Handle foreign libraries:** a saved image remembers foreign libraries by path. Reload them at startup, or ship them with the application (Deploy does this).
3. **Reset state at startup:** close streams and threads before saving, and reinitialise anything platform-dependent (paths, environment, random state) when the program starts.
4. **Check the licence of everything shipped,** including the implementation's runtime licence (commercial implementations may have their own terms) and every library.
5. **Test the delivered program on a clean machine,** not only in the development image.
6. **Build or save only when the user asks,** and say what will be written and where before doing it.

## How to answer

- Ask which implementation and platform the user targets, and give that implementation's exact build script.
- Offer `program-op` or Deploy when the user wants one build that works across implementations.

## About this skill

- **Author:** the Phoeron
- **License:** MIT
- **Snapshot:** checked 2026-12-21 against the implementation skills in this plugin, ASDF's manual, the Deploy repository (commit `5ccede9`, before its move) and the Quicklisp dist `2026-11-29`.
