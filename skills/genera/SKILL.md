---
name: "genera"
description: "Use for Symbolics Genera: the Lisp machine operating system and environment, Open Genera, and Portable Genera on Linux and macOS; its history, licensing, platforms and documentation. For the Common Lisp standard, use the common-lisp skill."
---

# Symbolics Genera

Genera is Symbolics' operating system and integrated development environment for Lisp machines, written in Lisp, first released in 1982. Open Genera ran it on DEC Alpha workstations under Tru64 UNIX through a virtual Lisp machine (VLM). **Portable Genera** (2021 onwards) ports the VLM to x86-64 and Arm64 Linux and to macOS on x86-64 and Apple silicon. Its environment includes CLIM, Zmacs and the Document Examiner.

## Status

Maintained, commercial. Latest release **Portable Genera 2.0.8 (2026-07-10)**, per secondary sources (checked 2026-12-21). It's proprietary and source-available. Symbolics Technologies announced a free licence for non-commercial use of Genera and the VLM, starting as an invitation-only beta; check its current terms on Symbolics' site before describing them.

## Sources, ranked

1. **Symbolics**, `https://symbolics-dks.com/` (and the licensing pages it links): availability, licences and releases.
2. **Historical documentation**: Genera release notes and manuals scanned at bitsavers.org (for example the Genera 8.x release notes).
3. **Secondary sources** (Wikipedia, press coverage): for dates, checked against Symbolics where possible.

## Ground rules

1. **Separate eras:** Lisp machine hardware, Open Genera (Alpha), and Portable Genera (Linux and macOS) differ in installation and support.
2. **Genera predates ANSI Common Lisp.** Genera 8.3 shipped the draft proposed ANSI standard (dpANS), and its Lisp includes non-standard dialects; don't assume portable code runs unchanged.
3. **Don't state licence terms or prices from memory**; check Symbolics.

## How to answer

- Say which Genera era and platform an answer applies to.
- For installation and licensing, send the user to Symbolics; for Lisp machine history and APIs, to the scanned documentation.

## About this skill

- **Author:** Claude (Anthropic)
- **Maintainer:** the Phoeron
- **License:** MIT
- **Snapshot:** checked 2026-12-21 against secondary sources (Wikipedia's Genera article, news of the non-commercial licence) and the scanned Genera 8.x release notes. Symbolics' own site wasn't read for this snapshot.
