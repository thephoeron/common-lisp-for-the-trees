---
name: "quicklisp"
description: "Use for Quicklisp: installing the client, loading and finding systems, dists and their indexes, local projects, checking whether a library is in the current dist or pending, finding a project's source, and submitting a project. For Ultralisp, use the ultralisp skill; for the language itself, the common-lisp skill."
---

# Quicklisp

Quicklisp is the standard library manager for Common Lisp: a client, loaded into your Lisp, that installs and loads libraries from **dists**, which are curated, versioned snapshots of tested libraries.

## Status

Active. Latest dist `2026-11-29`; latest client commit 2026-12-18 (checked 2026-12-21). Recent dists have come months apart: 2023-09-06, 2023-10-21, 2024-10-12, 2025-06-22, 2026-01-01, 2026-11-29. The site says library updates are usually monthly, but recent history doesn't bear that out, so go by the dist history, not the stated cadence.

## Sources, ranked

1. **The live dist files** at `http://beta.quicklisp.org/dist/`: the source of truth for what is current and what it contains.
2. **The client source**, `https://github.com/quicklisp/quicklisp-client`: exact function names and behaviour.
3. **The project metadata**, `https://github.com/quicklisp/quicklisp-projects`: one `projects/<name>/source.txt` per tracked project, and the issue tracker for submissions and build failures.
4. **The site**: `https://www.quicklisp.org/beta/` (install and commands) and its FAQ, `https://www.quicklisp.org/beta/faq.html`.
5. **The Quicklisp blog**, `http://blog.quicklisp.org/`: dist release notes and background posts.

## Ground rules

1. **Never state from memory which dist is current or what it contains.** Fetch `http://beta.quicklisp.org/dist/quicklisp.txt` (its `version:` line) and the indexes it names. Say which dist version you checked.
2. **Look things up; don't keep lists.** This skill records where to look and how. Library lists, release dates and dependencies change with every dist.
3. **Name the Quicklisp system name** of any library you recommend, which can differ from its project name.
4. **Quicklisp's client speaks plain HTTP**, not HTTPS, so dist URLs start with `http://`.

## The client

Install (from `https://www.quicklisp.org/beta/`):
1. Download `https://beta.quicklisp.org/quicklisp.lisp`. Optionally verify it against `quicklisp.lisp.asc` with the release key at `https://beta.quicklisp.org/release-key.txt` (key ID `028B5FF7`).
2. Load it, for example `sbcl --load quicklisp.lisp`.
3. Evaluate `(quicklisp-quickstart:install)`. It installs into `~/quicklisp/` by default.
4. Optionally evaluate `(ql:add-to-init-file)` to load Quicklisp at startup. Otherwise load `~/quicklisp/setup.lisp`.

Main functions (package `ql`, checked against the client's `package.lisp`):
- `quickload` (`:verbose t` for full output), `system-apropos`, `where-is-system`, `who-depends-on`, `uninstall`, `help`.
- `update-dist`, `update-all-dists`, `update-client`.
- Local projects: `register-local-projects`, `*local-project-directories*`, `list-local-systems`.

Dists (package `ql-dist`): `all-dists`, `find-dist`, `install-dist`, `uninstall-dist`, `enable`, `disable`, `enabledp`, `preference`, `available-versions`, `version`.
- `install-dist` takes a distinfo URL and `&key prompt replace`. Passing `:replace t` with an older version's distinfo URL is how to go back to an earlier dist.
- `available-versions` lists a dist's published versions.
- When several dists provide the same system, the one with the highest `preference` wins (a number, stored in a `preference.txt` file and settable with `setf`).

**Local projects:** a project placed in `~/quicklisp/local-projects/` (by default; see `*local-project-directories*`) loads with `quickload`, and takes precedence over the dist's copy of the same system. Any system ASDF can find also loads with `quickload`, which fetches its missing dependencies from the dists. If a new local project isn't found, call `(ql:register-local-projects)` to rebuild the index.

## The dist files

`http://beta.quicklisp.org/dist/quicklisp.txt` names the current dist:
- `version:` the dist version, a date such as `2026-11-29`.
- `release-index-url:` `releases.txt`. One line per project: `project url size file-md5 content-sha1 prefix [system-file...]`. The archive URL contains the release date.
- `system-index-url:` `systems.txt`. One line per system: `project system-file system-name [dependency...]`.
- The full history: `http://beta.quicklisp.org/dist/quicklisp-versions.txt`, one `version distinfo-url` line per dist.

## Recipes

- **Is a library in the current dist, and from which release?** Fetch `quicklisp.txt`, then search the `releases.txt` it names for the project (and `systems.txt` for the system name). The archive URL's date is the release.
- **Where does a project's source come from?** Read `projects/<name>/source.txt` in quicklisp-projects. Its first word is the fetch method, then the location: most use `git <url>`; others include `https`, `tagged-git`, `branched-git`, `latest-github-release`, `latest-github-tag`, `kmr-git`, `http`, `darcs` and `svn`.
- **Is a project accepted but not yet released?** Search the quicklisp-projects issues first; it's faster than searching the `projects/` tree. An accepted project's "Please add" issue has the **`canbuild` label** (it loaded successfully) and stays **open until the dist that includes it is published**, so an open issue doesn't mean it was refused. To confirm, fetch `projects/<name>/source.txt` from the master branch, where accepted projects are added; then check that the current `releases.txt` has no line for it yet. It arrives with the next dist; until then, load it from its source as a local project.
- **Which projects belong to an author?** Search `projects/*/source.txt` in quicklisp-projects for their account or host, then compare with the current `releases.txt`.
- **Pin a project's libraries to a dist version:** install that version's distinfo with `(ql-dist:install-dist url :replace t)`, or for project-local pinning use Qlot.

## Submitting a project

From the quicklisp-projects README:
- **Open an issue** on `https://github.com/quicklisp/quicklisp-projects/issues`, not a pull request, with a short description of what the project is for and where to fetch its source.
- The project needs a README, and its system definitions need `:description`, `:author` and `:license`.
- Background: the blog posts "Getting a library into Quicklisp" and "Some problems when adding libraries to Quicklisp" (both January 2015), linked from that README.

## How to answer

- Give the exact form to evaluate, with the system name in a string: `(ql:quickload "cl-ppcre")`.
- Say which dist version you checked, and when a fact may change with the next dist.
- When a library isn't in Quicklisp, say so, and suggest Ultralisp (see the ultralisp skill), ocicl, or loading it as a local project.

## About this skill

- **Author:** Claude (Anthropic)
- **Maintainer:** the Phoeron
- **License:** MIT
- **Snapshot:** checked 2026-12-21 against the live dist files, quicklisp-client commit `e60d733` and quicklisp-projects commit `3740405`.
