---
name: "ocicl"
description: "Use for ocicl: installing and setting it up, project-local and global systems, ocicl.csv, installing from the registry or from git, listing and diffing versions, private registries, and its linter, SBOM and template commands. For Quicklisp or Ultralisp, use those skills."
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
3. **Say which scope is in play:** project-local (the default), global (`--global`), or local-only (`OCICL_LOCAL_ONLY`).
4. **Keep TLS verification on.** Mention `--insecure` (`-k`) or `OCICL_INSECURE=1` only for testing, and fix the CA instead with `OCICL_CA_FILE` or `OCICL_CA_DIR`.

## Setup

- Install with a Linux package, Homebrew, MacPorts, or from source (README, "Installation").
- Run `ocicl setup`. It's mandatory: it installs `ocicl-runtime` and prints the lines to add to the Lisp startup file (`~/.sbclrc`, `~/.eclrc`, `~/.abclrc` or `~/.roswell/init.lisp`). Those lines load the runtime and add the current directory to ASDF's source registry. `ocicl setup GLOBALDIR` sets the global directory, and `--registry` with `setup` saves an alternate registry.
- After setup, loading a missing system through ASDF, as in `(asdf:load-system :str)`, makes the runtime call `ocicl` to download it. Set `ocicl-runtime:*download*` to nil to stop that.

## Project files

- `ocicl.csv` maps each system to its OCI artifact (by digest) and its `.asd` file. **Commit it**; never commit the `ocicl/` directory, which ocicl rebuilds from `ocicl.csv`.
- `ocicl/` holds the downloaded systems.
- **Scope:** systems go in the current directory, unless a parent directory has an `ocicl.csv`, in which case they go in that parent's `ocicl/`. At load time the runtime looks locally first, then globally. `OCICL_LOCAL_ONLY=1` ignores parent directories and the global collection, for CI and reproducible builds.
- `(ocicl-runtime:system-list)` lists every downloaded system, local and global.

## Commands

From the README's help text; check `ocicl --help` for the installed version:
- `install [SYSTEM[:VERSION]|git+URL]...`: with no arguments, install everything in `ocicl.csv`. With no version and the system already present, it does nothing unless `--force` is given; with a version (including `latest`), it always downloads.
- `latest [SYSTEM]...`: update to the latest versions.
- `list SYSTEM...`: list available versions. A version label without a release tag is the build date and commit hash, such as `20230511-b3af9c0`.
- `remove [SYSTEM]...`: refuses when something depends on the system, unless `--force`.
- `diff SYSTEM [VERSION [VERSION2]]` and `changes [SYSTEM[:VERSION]]...`: compare versions and show change summaries (LLM-generated, per the README).
- `tree`, `clean` (remove directories not in `ocicl.csv`), `libyear` (dependency freshness), `collect-licenses`, `create-sbom [cyclonedx|spdx] [OUTPUT]`, `lint PATH...`, `new APP-NAME [TEMPLATE]`, `templates`, `update` (update ocicl itself), `version`.
- Global options: `-g`/`--global`, `-r`/`--registry`, `-f`/`--force`, `-v`/`--verbose`, `-k`/`--insecure`, `-c`/`--color`.

**Installing from git:** `ocicl install git+URL[@REF][#PARAMS]`, where `@REF` is a branch, tag or commit and `#subdirectory=PATH` installs one directory of a monorepo. The system is recorded in `ocicl.csv` pinned to the resolved commit. Use it for unpublished or private projects.

**Registries:** the default is `ghcr.io/ocicl`. Several registries can be listed in `ocicl-registry.cfg` in ocicl's data directory. Private registry credentials go in `${XDG_DATA_HOME}/ocicl/ocicl-credentials.cfg`, one `server login password` line each.

**Proxies:** ocicl honours `HTTPS_PROXY`, `https_proxy`, `HTTP_PROXY`, `http_proxy` and `NO_PROXY`.

## Recipes

- **Is a system in ocicl?** Search the system list, or run `ocicl list SYSTEM`.
- **Pin a project's dependencies:** run `ocicl install` for each, then commit `ocicl.csv`. Others run `ocicl install` with no arguments to get the same versions.
- **A system isn't in ocicl:** request it at `https://github.com/ocicl/request-system-additions-here`, or install it with `ocicl install git+URL`.
- **ocicl, Quicklisp or Qlot?** ocicl gives signed, per-system versions, project-local by default, but its runtime is listed for fewer implementations. Quicklisp gives tested dist snapshots on any implementation. Qlot gives project-local pinning on top of Quicklisp dists. Ask which implementation the user runs before choosing.

## How to answer

- Give exact shell commands, and the startup-file lines from `ocicl setup` when setup is the issue.
- Say which scope applies, and that `ocicl.csv` is what to commit.
- When the user's implementation isn't on ocicl's list, say so plainly and offer Quicklisp or Qlot instead.

## About this skill

- **Author:** Claude (Anthropic)
- **Maintainer:** the Phoeron
- **License:** MIT
- **Snapshot:** checked 2026-12-21 against the ocicl README at commit `532dedb` and the live system list.
