---
name: "editors"
description: "Use for Common Lisp development environments: SLIME and SLY in Emacs, Lem, Alive for VS Code, the LispWorks IDE and other implementation IDEs, setting them up with an implementation and Quicklisp, Qlot or ocicl, and which backends support which implementations."
---

# Editors and environments

Common Lisp development is interactive: the editor talks to a running Lisp, compiling, evaluating, inspecting and debugging in place. Most editor integrations use a server inside the Lisp (Swank for SLIME, Slynk for SLY), with a backend per implementation.

## Status

Checked 2026-12-21:

| Environment | Latest activity | Notes |
|---|---|---|
| **SLIME** (Emacs), `https://github.com/slime/slime` | commit 2026-12-19 | Install with `M-x package-install RET slime RET` (NonGNU ELPA or MELPA). Swank backends: ABCL, Allegro CL, CCL, Clasp, CLISP, CMUCL, Corman, ECL, LispWorks, Mezzano, MKCL, SBCL, Scieneer, and others. In Quicklisp as `slime` (with `swank`). |
| **SLY** (Emacs), `https://github.com/joaotavora/sly` | commit 2026-10-28 | A SLIME fork with a comint-based REPL, stickers (live value annotations) and more. Slynk backends: ABCL, Allegro CL, CCL, Clasp, CLISP, CMUCL, Corman, ECL, LispWorks, MKCL, SBCL, Scieneer. On MELPA; in Quicklisp as `sly`. |
| **Lem**, `https://github.com/lem-project/lem` | commit 2026-12-20 | An editor written in Common Lisp and extensible while it runs; ncurses, SDL2 and webview front ends; nightly builds and Nix packages. |
| **Alive** (VS Code), `https://github.com/nobody-famous/alive` | commit 2026-06-12 | Described by its README as a work in progress; its LSP server currently supports **only SBCL**, and needs ASDF 3.3.3 or later plus bordeaux-threads, usocket, cl-json and flexi-streams. |
| **LispWorks IDE** | see the lispworks skill | Built in, with its own editor, debugger and tools; manuals `ide-*` and `editor-*`. |
| **CCL's Cocoa IDE** | see the ccl skill | macOS only. |

## Sources, ranked

1. **Each editor's manual and README**: installation, configuration and key bindings.
2. **Each server's backend directory** (`swank/` in SLIME, `slynk/backend/` in SLY): which implementations it supports.
3. **The implementation's skill and manual**, for implementation IDEs.

## Ground rules

1. **Match the backend to the implementation:** check that Swank or Slynk has a backend for the user's implementation (the lists above come from the source trees), and that their editor integration supports it (Alive: SBCL only).
2. **Load the project's dependencies the project's way:** with Qlot, start the editor's Lisp through `qlot exec` (see the qlot skill); with ocicl, make sure the startup file has the lines from `ocicl setup`.
3. **Check the editor's own manual** for key bindings and configuration; don't give them from memory.

## Recipes

- **Emacs with Quicklisp:** install SLIME or SLY from the Emacs package archive, set `inferior-lisp-program` to the Lisp to run (for example `"sbcl"`), and start with `M-x slime` or `M-x sly`. Quicklisp's `quicklisp-slime-helper` is another route for SLIME.
- **Project-local REPL with Qlot:** follow Qlot's README section "Working with SLIME" for the user's editor.
- **LispWorks:** use the LispWorks IDE, or SLIME or SLY through their LispWorks backends.

## How to answer

- Ask which editor and implementation the user runs, then give set-up steps for that pair.
- Say when a combination isn't supported, and offer the closest one that is.

## About this skill

- **Author:** Claude (Anthropic)
- **Maintainer:** the Phoeron
- **License:** MIT
- **Snapshot:** checked 2026-12-21 against the SLIME (`7574ddd`), SLY (`7035062`), Lem (`b598852`) and Alive (`9b864f3`) repositories, their READMEs and backend directories, and the Quicklisp dist `2026-11-29`.
