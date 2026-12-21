---
name: "scieneer-cl"
description: "Use for questions about Scieneer Common Lisp: what it is, its history as a commercial SMP-capable implementation derived from CMUCL, and how to find out its current status. For the Common Lisp standard and portable code, use the common-lisp skill."
---

# Scieneer Common Lisp

Scieneer Common Lisp is a commercial implementation from Scieneer Pty Ltd, first released around 2002. It derives from CMUCL and uses its Python compiler, and it was notable early on for symmetric multiprocessing (SMP) on Unix platforms, aimed at scalable multi-threaded enterprise and high-performance computing.

## Status

**Unknown.** On 2026-12-21 the vendor's site, `https://www.scieneer.com/`, returned no readable content, and no recent release information could be found. Treat it as possibly dormant: don't state a current version, platform list or availability without checking first.

## Sources, ranked

1. **The vendor**, `https://www.scieneer.com/`: check whether it's reachable and what it currently offers.
2. **CMUCL's documentation** (see the cmucl skill), for shared ancestry, with care: Scieneer diverged from CMUCL long ago.

## Ground rules

1. **Never present Scieneer as current or available** without confirming it first.
2. **For new work, recommend an actively maintained implementation** (SBCL, CCL, ECL, LispWorks or Allegro CL), and say why.

## How to answer

- Say plainly what's known (its origin and history) and what couldn't be verified (its status).
- For questions about existing Scieneer code, prefer portable rewrites; isolate anything Scieneer-specific.

## About this skill

- **Author:** Claude (Anthropic)
- **Maintainer:** the Phoeron
- **License:** MIT
- **Snapshot:** checked 2026-12-21; the vendor's site returned no content, so this skill rests on secondary sources (a 2002 release announcement and the CLiki note on the Python compiler).
