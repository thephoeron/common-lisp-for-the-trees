---
name: "sicl"
description: "Use for SICL: a new Common Lisp implementation built as portable, implementation-independent modules, and the s-expressionists libraries it spawned (Eclector, Concrete-Syntax-Tree, Trucler, Clostrum, ctype, Khazern and others) that other implementations and tools reuse. For the Common Lisp standard, use the common-lisp skill."
---

# SICL

SICL is a new implementation of Common Lisp, led by Robert Strandh. It's deliberately split into many implementation-independent modules written in (nearly) portable Common Lisp, so that other implementations and tools can adopt a module instead of maintaining their own. Many of those modules now live as separate libraries under the s-expressionists organisation.

## Status

Active research and development; **not a complete implementation you can run programs on**. Latest commit 2026-08-30 (checked 2026-12-21). Building it currently needs a recent 64-bit SBCL and a long list of companion libraries (see the README's Quick Start).

## Sources, ranked

1. **The repository**, `https://github.com/robert-strandh/SICL`: README, Quick Start and design documents.
2. **The companion libraries**, mostly under `https://github.com/s-expressionists`: Eclector (a portable, extensible reader), Concrete-Syntax-Tree, Trucler (lexical environments), Clostrum (first-class global environments), ctype (type specifiers), Khazern (`loop`), Incless and Invistra (printer and `format`), Parcl, Ecclesia, and others named in the README.
3. **Papers** by Strandh and colleagues, many presented at the European Lisp Symposium.

## Ground rules

1. **Never present SICL as a usable implementation** for running applications.
2. **Recommend the module, not SICL,** when a user needs one piece: for a portable conforming reader, Eclector; for `loop`, Khazern; and so on. Check each library's repository and its Quicklisp status (see the quicklisp skill).
3. **Expect fast change:** check the repository before describing build steps.

## How to answer

- Say what SICL is for and how far along it is.
- Point to the specific companion library for a concrete need, with its repository and Quicklisp system name.

## About this skill

- **Author:** Claude (Anthropic)
- **Maintainer:** the Phoeron
- **License:** MIT
- **Snapshot:** checked 2026-12-21 against the SICL repository README (commit `fce5770`).
