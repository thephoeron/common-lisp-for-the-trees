---
name: "clasp"
description: "Use for Clasp-specific work: Common Lisp compiled through LLVM, interoperating with C++ libraries through clbind, building Clasp, and its platforms and resource needs. For the Common Lisp standard and portable code, use the common-lisp skill."
---

# Clasp

Clasp is a Common Lisp implementation that compiles to native code through LLVM and interoperates with C++ libraries and programs, aimed at using existing C++ scientific libraries from Lisp. It's supported in part by grants from DTRA, NIH/NIGMS and NSF.

## Status

Active. Latest release 3.0.1 (2026-06-24), after 3.0.0 (2026-06-18); 3.1.0 is pending (checked 2026-12-21). Release notes list the LLVM versions each release builds with (3.0.x: LLVM 15 to 20, and 22). Platforms: Linux, macOS and FreeBSD.

## Sources, ranked

1. **The Clasp manual**, `https://clasp-developers.github.io/manual.html`, and the **clbind documentation**, `https://clasp-developers.github.io/clbind-doc.html`.
2. **Release notes**, `RELEASE_NOTES.md` in `https://github.com/clasp-developers/clasp`: supported LLVM versions and changes.
3. **The wiki**, `https://github.com/clasp-developers/clasp/wiki`: building and troubleshooting.

## Ground rules

1. **Check the release notes for LLVM versions** before giving build instructions.
2. **Warn about build cost:** a parallel build (`:parallel-build t` in `config.sexp`) needs more than 8 GB of RAM and takes about 1 to 2 hours; without it, a build can take about a day. Swap space is recommended. A Docker image from the GitHub container registry, or a package manager, may avoid building.
3. **Check clbind details in its documentation**; this skill doesn't record its API.

## Using it

- **C++ interop:** clbind exposes C++ classes and functions to Lisp (see its documentation).
- **Libraries:** ASDF and Quicklisp-style libraries work, subject to implementation support in portability layers.

## How to answer

- Say which Clasp and LLVM versions apply.
- Offer the Docker image or a package before a source build, and give the resource warning with any build steps.
- Link the manual or clbind page you relied on.

## About this skill

- **Author:** Claude (Anthropic)
- **Maintainer:** the Phoeron
- **License:** MIT
- **Snapshot:** checked 2026-12-21 against the Clasp repository README and `RELEASE_NOTES.md`.
