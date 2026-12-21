---
name: "allegro-cl"
description: "Use for Allegro CL (Franz Inc.)-specific work: versions, platforms and SMP builds, the free Express Edition, case modes (mlisp and alisp), saving images and generating applications, and Franz's documentation. For the Common Lisp standard and portable code, use the common-lisp skill."
---

# Allegro CL

Allegro CL is Franz Inc.'s commercial Common Lisp, with an IDE, AllegroCache, and integration with Franz's AllegroGraph knowledge-graph database.

## Status

Active, commercial. Current version 11.0 (checked 2026-12-21). Platforms: Linux x86-64 and ARM v8.1 (Graviton), Linux ARM v8 (Red Hat/CentOS), macOS (Apple silicon and x86-64), Windows (32-bit and x86-64), and FreeBSD (x86-64, SMP only). Most platforms come in non-SMP and SMP builds. A free **Allegro CL 11.0 Free Express Edition** is downloadable after a survey; its limits are in its licence agreement (linked from the download page), so check them before relying on it.

## Sources, ranked

1. **Franz's documentation**, under `https://franz.com/support/documentation/`, including the release notes, `https://franz.com/support/documentation/release-notes.html`.
2. **The product page**, `https://franz.com/products/allegro-common-lisp/`, for versions, platforms and editions.
3. **Franz support**, for customers.

## Ground rules

1. **Ask which version, edition and build** (SMP or not) the user has; features and limits differ.
2. **Check lambda lists in Franz's documentation** before giving them; this skill records names only.
3. **Ask which case mode the user runs** (below). Code that assumes upper-case symbol names breaks in modern mode.

## Allegro specifics

- **Case modes** (`doc/case.htm`): **ANSI mode**, image `alisp.dxl`, reads case-insensitively and upper-cases symbol names, with readtable-case `:upcase`. **Modern mode**, image `mlisp.dxl`, preserves case, with readtable-case `:preserve` and lower-case standard package names. The images are otherwise equivalent. `set-case-mode` and `*current-case-mode*` control and report the mode.
- **Saving and delivery** (`doc/delivery.htm`): `excl:dumplisp` saves an image; `excl:generate-application` builds a deliverable application, and `excl:generate-executable` wraps it.
- **Foreign functions:** `def-foreign-call` (see Franz's foreign-function documentation for its package).
- **Threads:** SMP builds run Lisp threads in parallel; see Franz's multiprocessing documentation for the API.

## How to answer

- Say which edition, version and build an answer applies to.
- Prefer portable code, and point to Franz's documentation for Allegro-specific APIs.
- Don't state Express Edition limits from memory.

## About this skill

- **Author:** Claude (Anthropic)
- **Maintainer:** the Phoeron
- **License:** MIT
- **Snapshot:** checked 2026-12-21 against franz.com's product and download pages and the Allegro CL documentation on case modes and delivery.
