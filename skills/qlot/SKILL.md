---
name: "qlot"
description: "Use for Qlot: project-local dependencies on top of Quicklisp dists, the qlfile and qlfile.lock, sources (ql, ultralisp, dist, git, github, local), commands, dist priorities, bundling, and using a project-local REPL. For Quicklisp or Ultralisp themselves, use those skills."
---

# Qlot

Qlot installs a project's dependencies into the project itself (`.qlot/`), from Quicklisp dists, Ultralisp, other dists, git or local directories, and pins their versions in a lock file. It solves Quicklisp's limit that one dist version applies to every library: with Qlot, each project fixes its own versions, and every developer and server gets the same ones.

## Status

Active. Latest tag and `qlot.asd` version `1.8.7`; latest commit 2026-12-20 (checked 2026-12-21). By Eitaro Fukamachi; MIT licence.

**Requirements** (README): Roswell or SBCL, OpenSSL on Unix, and git for git sources. **Running a project under another implementation:** `qlot exec` runs any command with ASDF's source registry set up for the project, but the README only documents Roswell and SBCL. For LispWorks or others, say that's untested and check the README or test it before relying on it.

## Sources, ranked

1. **The README**, `https://github.com/fukamachi/qlot`: installation, commands, `qlfile` syntax, priorities, editor set-up.
2. **`qlot --help`** on the user's installed version.
3. **The source**, in the same repo, for exact behaviour.

## Ground rules

1. **Commit `qlfile` and `qlfile.lock`; never commit `.qlot/`.**
2. **The last matching dist in the `qlfile` wins.** When several dists provide a library, the one declared lower takes priority; pin a library to one dist with `ql-dist`.
3. **Check the installed version's help** before giving options that may be newer than the user's Qlot.
4. **Prefer the documented installer or Quicklisp/Roswell install** over unreviewed scripts, and say what the installer runs.

## Installing

- Automatic installer (recommended by the README): `curl -L https://qlot.tech/installer | sh`. It needs `curl` or `wget` and `tar`; uninstall with `~/.qlot/qlot/scripts/qlot-uninstaller.sh`.
- Also documented: via Roswell, via Quicklisp, manual install, from source, and Docker (README, "Installation").
- If you keep projects under `~/common-lisp/`, ASDF may find libraries inside `.qlot/` by mistake. The README suggests not using that directory, or adding `(push ".qlot" asdf::*default-source-registry-exclusions*)` before `(asdf:initialize-source-registry)` in the init file. Roswell doesn't need this.

## Project files and commands

- `qlot init` creates `qlfile`, `qlfile.lock` and `.qlot/` at the project root.
- `qlot install`: install Quicklisp and the `qlfile` libraries into `.qlot/`, using `qlfile.lock` first if it exists.
- `qlot update [PROJECT...]`: update from `qlfile` and rewrite `qlfile.lock`.
- `qlot add SOURCE...`: add or replace a `qlfile` line and install. For example `qlot add mito`, `qlot add mito --latest`, `qlot add mito --upstream`, `qlot add fukamachi/datafly --branch stable`, `qlot add ultralisp egao1980-cl-idna`.
- `qlot remove PROJECT...`: remove lines and reinstall.
- `qlot exec COMMAND...`: run a command with the project's ASDF source registry, such as `qlot exec sbcl` or `qlot exec ros emacs`. Set `CL_SOURCE_REGISTRY` first to also use systems from other directories.
- `qlot bundle [--output DIR] [--exclude SYSTEM]`: copy every dependency into `.bundle-libs/` (by default), loadable with its `setup.lisp`, so the application runs without Qlot or Quicklisp.
- `--no-cache` on `install` or `update` skips the shared cache in `~/.cache/qlot/`, which links dependencies between projects.
- From a REPL (experimental): `qlot:init`, `qlot:install`, `qlot:add`, `qlot:update`, with `qlot:*project-root*`.

## `qlfile` syntax

One line per source: `<source> <project name> [args...]`. Sources:
- `ql <project> [<version>|:latest|:upstream]`: from the Quicklisp dist, optionally at a dated dist version (`ql clack 2014-01-13`), the latest dist, or upstream git.
- `ultralisp <project> [<version>]`: the same, from Ultralisp.
- `dist <distinfo URL> [<dist version>]`: add a whole dist, such as `dist http://dist.ultralisp.org/`.
- `ql-dist <dist name> <project> [<version>]`: take a project from a dist declared elsewhere in the file, whatever the priorities.
- `git <project> <url> [:ref SHA | :branch NAME | :tag NAME]`; private repos work through git's own SSH keys.
- `github <user/repo> [:ref | :branch | :tag]`: uses GitHub's API and tarballs, no git needed. Set `GITHUB_TOKEN` to avoid rate limits.
- `http <project> <url> [<md5>]`: a tarball.
- `local <project> <directory>`: add a directory to ASDF's source registry.
- `asdf <version>` (experimental): use a newer ASDF.

## Recipes

- **Pin one library newer than the dist:** `qlot add NAME --upstream`, or a `git` or `github` line with `:tag`.
- **Use Ultralisp for one library only:** `qlot add ultralisp NAME`, rather than adding the whole dist.
- **Reproduce a build elsewhere:** commit `qlfile` and `qlfile.lock`, then run `qlot install` on the other machine.
- **Deploy without Qlot:** `qlot bundle`, then load `.bundle-libs/setup.lisp`.
- **A project-local REPL in SLIME or Sly:** follow the README's "Working with SLIME" section for the user's editor (Lem, Emacs with SLIME or Sly, Vim/Neovim).

## How to answer

- Give the exact `qlfile` line or `qlot` command.
- Say which dist or source a library will come from, given the file's order.
- If the user runs an implementation other than SBCL or Roswell, say that the README doesn't cover it.

## About this skill

- **Author:** Claude (Anthropic)
- **Maintainer:** the Phoeron
- **License:** MIT
- **Snapshot:** checked 2026-12-21 against the Qlot README at commit `e6d1136`.
