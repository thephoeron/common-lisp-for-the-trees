---
name: "mkcl"
description: "Use for questions about ManKai Common Lisp (MKCL): its ECL ancestry, platforms, last release, and its maintenance status. For the Common Lisp standard and portable code, use the common-lisp skill; for its active relative, the ecl skill."
---

# ManKai Common Lisp (MKCL)

MKCL is a full ANSI Common Lisp implementation, free software under the LGPL with a few exceptions. It grew from ECL's source code and continues the Kyoto Common Lisp lineage. It runs on Linux and Windows on x86 and AMD64, is multi-threaded only, and ships a ported SLIME in its contrib directory.

## Status

**Dormant.** Latest release **1.1.11 (2019-05-02)**, a bug-fix consolidation that also updated contrib packages, including ASDF 3.3.3 (checked 2026-12-21). A 1.2.0 release (a C99-complete FFI and memory image dump and load) is listed as planned, but no release or news has appeared since May 2019.

## Sources, ranked

1. **The site**, `https://mkcl.common-lisp.dev/`: releases, Windows installers and known problems.
2. **The repository**, `https://gitlab.common-lisp.net/mkcl/mkcl`, and the `mkcl-devel` and `mkcl-announce` mailing lists.

## Ground rules

1. **Say that MKCL hasn't had a release since 2019** whenever recommending it.
2. **Its bundled ASDF (3.3.3) is old;** newer libraries may need a newer ASDF (see the asdf-uiop skill).
3. **For new work, recommend ECL** (the actively maintained relative) or another maintained implementation.

## How to answer

- Give known facts with their dates, and point to ECL for anything MKCL can't do.
- Prefer portable code.

## About this skill

- **Author:** Claude (Anthropic)
- **Maintainer:** the Phoeron
- **License:** MIT
- **Snapshot:** checked 2026-12-21 against mkcl.common-lisp.dev and the repository's tags.
