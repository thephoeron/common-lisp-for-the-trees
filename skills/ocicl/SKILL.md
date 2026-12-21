---
name: "ocicl"
description: "Use for ocicl: project-local and global systems, ocicl.csv, installing from the registry or from git, listing and diffing versions, its linter, SBOM and template commands, and where its README covers installation, setup and configuration. For Quicklisp or Ultralisp, use those skills."
---

# ocicl

ocicl is a Common Lisp system manager that distributes libraries as OCI artifacts (the format container registries use) from `ghcr.io/ocicl`, signed with sigstore and fetched over TLS. A small `ocicl-runtime` library, loaded into your Lisp, finds and loads the systems the `ocicl` command-line tool manages. Systems are project-local by default. The same tool also lints code, collects licences, writes SBOMs and scaffolds new projects.

## Status

Active. Latest release tag `v2.21.0`; latest commit 2026-12-19 (checked 2026-12-21). The README calls it under active development.

**Implementations:** the README lists the runtime as known to work with ABCL, ECL, SBCL and Allegro CL, and the command-line tool must currently be built with SBCL on Linux, Windows or macOS. **LispWorks, CCL and the rest aren't listed.** Say so before recommending ocicl for them, and don't claim it works there without testing.

## Sources, ranked

1. **The README**, `https://github.com/ocicl/ocicl`: installation, every command and option, scope rules and environment variables.
2. **`ocicl --help` and `ocicl COMMAND --help`** on the user's installed version, which may differ from the README.
3. **The system list**, `https://raw.githubusercontent.com/ocicl/request-system-additions-here/main/all-ocicl-systems.txt`, and each system's repo under `https://github.com/ocicl`.
4. **Requests**, `https://github.com/ocicl/request-system-additions-here`: asking for a system to be added.

## Ground rules

1. **Never state from memory whether a system is in ocicl or which versions exist.** Check the system list, or run `ocicl list SYSTEM`.
2. **Check the command against the installed version.** Commands and options change between releases; prefer `ocicl COMMAND --help` when the user has ocicl.
3. **Say which scope is in play:** project-local (the default), global, or local-only.
4. **Don't give setup or configuration steps inline.** Point to the README section that covers the user's question (below), so the user follows ocicl's own current instructions.

## Setup and configuration

All in the README, `https://github.com/ocicl/ocicl`:
- **Installing ocicl:** "Installation" (Linux packages, Homebrew, MacPorts, from source).
- **Setting up the runtime in a Lisp:** "Setup" and "Lisp Usage".
- **Scope settings:** "ocicl Scope", with "Global (--global)", "Local-Only Mode" and "Custom Systems Directory".
- **Registries:** "Using an Alternate Registry" and "Registry Authentication".
- **Network:** "Proxy Configuration", "TLS Verification" and "Advanced TLS Troubleshooting".
- **Linter settings:** "Code Linting".
- **Problems:** "Tips and Troubleshooting".

## Project files

- `ocicl.csv` maps each system to its OCI artifact (by digest) and its `.asd` file. **Commit it**; never commit the `ocicl/` directory, which ocicl rebuilds from `ocicl.csv`.
- `ocicl/` holds the downloaded systems.
- **Scope:** systems go in the current directory, unless a parent directory has an `ocicl.csv`, in which case they go in that parent's `ocicl/`. At load time the runtime looks locally first, then globally. Local-only mode ignores parent directories and the global collection, for CI and reproducible builds (README, "Local-Only Mode").
- `(ocicl-runtime:system-list)` lists every downloaded system, local and global.

## Commands

From the README's help text; check `ocicl --help` for the installed version:
- `install [SYSTEM[:VERSION]|git+URL]...`: with no arguments, install everything in `ocicl.csv`. With no version and the system already present, it does nothing unless `--force` is given; with a version (including `latest`), it always downloads.
- `latest [SYSTEM]...`: update to the latest versions.
- `list SYSTEM...`: list available versions. A version label without a release tag is the build date and commit hash, such as `20230511-b3af9c0`.
- `remove [SYSTEM]...`: refuses when something depends on the system, unless `--force`.
- `diff SYSTEM [VERSION [VERSION2]]` and `changes [SYSTEM[:VERSION]]...`: compare versions and show change summaries (LLM-generated, per the README).
- `tree`, `clean` (remove directories not in `ocicl.csv`), `libyear` (dependency freshness), `collect-licenses`, `create-sbom [cyclonedx|spdx] [OUTPUT]`, `lint PATH...`, `new APP-NAME [TEMPLATE]`, `templates`, `update` (update ocicl itself), `version`.
- Global options: see `ocicl --help`; the ones that change where or how ocicl fetches are covered under "Setup and configuration" above.

**Installing from git:** `ocicl install git+URL[@REF][#PARAMS]`, where `@REF` is a branch, tag or commit and `#subdirectory=PATH` installs one directory of a monorepo. The system is recorded in `ocicl.csv` pinned to the resolved commit. Use it for unpublished projects.

## Recipes

- **Is a system in ocicl?** Search the system list, or run `ocicl list SYSTEM`.
- **Pin a project's dependencies:** run `ocicl install` for each, then commit `ocicl.csv`. Others run `ocicl install` with no arguments to get the same versions.
- **A system isn't in ocicl:** request it at `https://github.com/ocicl/request-system-additions-here`, or install it with `ocicl install git+URL`.
- **ocicl, Quicklisp or Qlot?** ocicl gives signed, per-system versions, project-local by default, but its runtime is listed for fewer implementations. Quicklisp gives tested dist snapshots on any implementation. Qlot gives project-local pinning on top of Quicklisp dists. Ask which implementation the user runs before choosing.

## How to answer

- Give exact commands for using ocicl. For installing, setting up or configuring it, link the README section instead.
- Say which scope applies, and that `ocicl.csv` is what to commit.
- When the user's implementation isn't on ocicl's list, say so plainly and offer Quicklisp or Qlot instead.

## About this skill

- **Author:** the Phoeron
- **License:** MIT
- **Snapshot:** checked 2026-12-21 against the ocicl README at commit `532dedb` and the live system list.
