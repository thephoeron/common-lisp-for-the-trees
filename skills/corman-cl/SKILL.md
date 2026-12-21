---
name: "corman-cl"
description: "Use for Corman Lisp (Corman Common Lisp): the open-sourced Windows native-code Common Lisp and IDE, its history, building it, and its 32-bit and Visual Studio limitations. For the Common Lisp standard, use the common-lisp skill."
---

# Corman Lisp

Corman Lisp is a Common Lisp development environment for Windows on Intel processors: a native-code compiler, an IDE, and Windows integration. Roger Corman released it as open source in 2013 (MIT licence), and its canonical home is `https://github.com/sharplispers/cormanlisp`.

## Status

**Dormant.** Latest commit 2019-03-21; tags `v3.02` and `v3.1.2-rtm` (checked 2026-12-21). It works on Windows XP SP3 and newer, and is reported to work on Linux through Wine.

**Known limitations** (from Roger Corman's notes in the README): the kernel was built with Visual Studio 2005, and newer Visual Studio versions caused FFI problems for saved applications and the IDE. It's a 32-bit Lisp, and running it on 64-bit Windows had FFI problems too; a full 64-bit port would need much of the system rewritten. Check the README for what later contributors fixed.

## Sources, ranked

1. **The repository**, `https://github.com/sharplispers/cormanlisp`: README (history and build notes), `documentation/`, `examples/`.

## Ground rules

1. **Say it's dormant, 32-bit and Windows-only** whenever recommending it.
2. **For new Windows work, recommend a maintained implementation** (SBCL, CCL, LispWorks or Allegro CL), and say why.

## How to answer

- Answer from the repository's documentation, with its dates.
- For existing Corman code, prefer porting to portable Common Lisp; isolate its Windows-specific parts.

## About this skill

- **Author:** Claude (Anthropic)
- **Maintainer:** the Phoeron
- **License:** MIT
- **Snapshot:** checked 2026-12-21 against the repository (commit `6ff6863`), its README and licence.
