---
name: "cmucl"
description: "Use for CMU Common Lisp (CMUCL)-specific work: its native-code compiler, the EXT and ALIEN packages, its Hemlock editor, releases and snapshots, and how it relates to SBCL. For the Common Lisp standard and portable code, use the common-lisp skill."
---

# CMU Common Lisp (CMUCL)

CMUCL is a free, high-performance native-code implementation, maintained by volunteers since its origins at Carnegie Mellon University, and mostly in the public domain. Its Python compiler is the ancestor of SBCL's (SBCL forked from CMUCL). It includes a foreign function interface, CLOS with a metaobject protocol, a source-level debugger and profiler, and Hemlock, an Emacs-like editor written in Common Lisp.

## Status

Active. Latest release **21f** (tagged 2025-10-01; checked 2026-12-21), with monthly-style snapshots since (such as `snapshot-2026-12`). 21f updated ASDF to 3.3.7.4 and `mk:defsystem` to 3.9.2, changed the random-number generator to xoroshiro128** (so random sequences differ from earlier releases), and changed the distribution's file layout. It runs on most major Unix platforms; check the release notes for the current list.

## Sources, ranked

1. **Release notes**, `src/general-info/release-21f.md` in the repository (and earlier `release-*.md` files).
2. **The site**, `https://cmucl.org/`, and the repository and wiki, `https://gitlab.common-lisp.net/cmucl/cmucl`.
3. **The CMUCL User's Manual** (linked from the site), for the compiler, debugger, FFI and extensions.

## Ground rules

1. **Say which release or snapshot** an answer applies to.
2. **Check CMUCL-specific names** (`ext:`, `alien:`, `c-call:`) in the manual before use; this skill doesn't record them.
3. **Don't assume SBCL behaviour carries over.** The two share history but have diverged for over two decades.

## How to answer

- Prefer portable code; for CMUCL-specific needs, link the manual or release notes.
- Say when SBCL would be the better choice and why.

## About this skill

- **Author:** Claude (Anthropic)
- **Maintainer:** the Phoeron
- **License:** MIT
- **Snapshot:** checked 2026-12-21 against cmucl.org, the repository's tags, and the 21f release notes.
