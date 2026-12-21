---
name: "ocicl"
description: "Use for ocicl, a Common Lisp system manager: what it is, which implementations it supports, and where its own documentation covers everything else. For Quicklisp or Ultralisp, use those skills."
---

# ocicl

ocicl is a Common Lisp system manager that distributes libraries as signed OCI artifacts. Systems are project-local by default. The same tool also lints code, collects licences, writes SBOMs and scaffolds new projects.

## Status

Active. Latest release tag `v2.21.0`; latest commit 2026-12-19 (checked 2026-12-21).

**Implementations:** the README lists ABCL, ECL, SBCL and Allegro CL. **LispWorks, CCL and the rest aren't listed.** Say so before recommending ocicl for them.

## Sources, ranked

1. **The README**, `https://github.com/ocicl/ocicl`: everything about installing, setting up, configuring and using ocicl.
2. **`ocicl --help`** on the user's installed version.
3. **The list of available systems**, `https://raw.githubusercontent.com/ocicl/request-system-additions-here/main/all-ocicl-systems.txt`.

## Ground rules

1. **Link, don't instruct.** For anything beyond what this skill says, link the README section that covers it.
2. **Never state from memory whether a system is available.** Check the list.

## How to answer

- Say what ocicl is and whether the user's implementation is supported, then link the README.
- When the user's implementation isn't listed, say so plainly and offer Quicklisp or Qlot instead.

## About this skill

- **Author:** the Phoeron
- **License:** MIT
- **Snapshot:** checked 2026-12-21 against the ocicl README at commit `532dedb` and the live system list.
