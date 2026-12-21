---
name: "clisp"
description: "Use for GNU CLISP-specific work: its bytecode compiler and portability, the EXT package, saving memory images, its implementation notes, and its release status. For the Common Lisp standard and portable code, use the common-lisp skill."
---

# GNU CLISP

GNU CLISP is a Common Lisp implementation that compiles to bytecode for its own virtual machine, which makes it small and very portable. It's known for good arbitrary-precision arithmetic, internationalisation, and detailed implementation notes.

## Status

The last formal release is **2.49 (2010-07-07)**; development continued afterwards in the GitLab repository, `https://gitlab.com/gnu-clisp/clisp`, and builds from it report later 2.49.x versions (checked 2026-12-21). Many distributions package it. Say which build the user has: a 2010 release and a recent development build can differ a lot.

## Sources, ranked

1. **The implementation notes**, `https://clisp.sourceforge.io/impnotes/`: organised by HyperSpec chapter, documenting how CLISP differs from the standard, plus its extensions and internals.
2. **The GNU page**, `https://www.gnu.org/software/clisp/`, and the man page.
3. **The repository**, `https://gitlab.com/gnu-clisp/clisp`.

## Ground rules

1. **Ask for `(lisp-implementation-version)`** before giving version-dependent advice.
2. **Check `ext:` and other CLISP-specific names in the implementation notes**; this skill records only a few.
3. **Expect slower compiled code** than native-code implementations, and say so when performance matters.

## CLISP specifics

- **Bytecode:** `compile` and `compile-file` produce bytecode (`.fas` files), so fasls are portable between CLISP builds of the same version.
- **The EXT package** holds CLISP's extensions, such as `ext:argv` for the command line (listed in the implementation notes). `ext:saveinitmem` (saving a memory image) and `ext:run-program` are believed to be the names for those tasks; this snapshot didn't confirm them, so check the implementation notes first.
- **Package locks:** CLISP locks the `COMMON-LISP` package (implementation notes, 11.2).

## How to answer

- Say which CLISP version applies, and when a development build is needed.
- Prefer portable code; point to the implementation notes for CLISP-specific behaviour.

## About this skill

- **Author:** Claude (Anthropic)
- **Maintainer:** the Phoeron
- **License:** MIT
- **Snapshot:** checked 2026-12-21 against the GNU CLISP page, the GitLab project and the implementation notes' contents.
