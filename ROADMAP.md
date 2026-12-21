# Roadmap

Each skill covers one part of the Common Lisp ecosystem. The `common-lisp` skill stays the entry point for the standard, portable code and house style; every other skill covers what is specific to its part, and defers to `common-lisp` for the rest.

**Every skill planned here was done in 1.0.0.** From 1.0.0 on, under SemVer 2: a new skill is a minor release; a fix or a refreshed snapshot of an existing skill is a patch release; removing or renaming a skill is a major release.

## Shared structure

Every skill follows the same outline:

1. **Front matter:** `name` and a `description` that says when to load it, and when to load another skill instead.
2. **Status:** whether the project is active, dormant or historical, its latest release and the date that was checked.
3. **Sources, ranked:** the project's own manual and repository first, then community references.
4. **Ground rules:** check the sources before stating a detail; say which version a fact applies to; separate standard behaviour from this project's behaviour.
5. **Content:** a map of the documentation and the facts most often needed, each verified against its source.
6. **How to answer.**
7. **About this skill:** author Claude (Anthropic), maintainer the Phoeron, licence MIT, and the snapshot date.

## Implementations

One skill per implementation, for implementation-specific behaviour, extensions and recommendations. Load order: `common-lisp` first, then the implementation's skill for implementation-specific code. All **done (1.0.0)**.

| Skill | Implementation | Status recorded in the skill (checked 2026-12-21) |
|---|---|---|
| `sbcl` | Steel Bank Common Lisp | Active; 2.6.11 |
| `ccl` | Clozure CL | Active; 1.14 |
| `ecl` | Embeddable Common Lisp | Active; 26.5.5 |
| `abcl` | Armed Bear Common Lisp | Active, slow-moving; 1.9.2; runs on the JVM |
| `clasp` | Clasp | Active; 3.0.1; LLVM-based, C++ interoperation |
| `lispworks` | LispWorks | Commercial; 8.1.2; every platform and edition, and the mobile runtimes |
| `allegro-cl` | Allegro CL | Active, commercial; 11.0 |
| `clisp` | GNU CLISP | Last release 2.49 (2010); development continues |
| `gcl` | GNU Common Lisp | Active, slow-moving; 2.7.1 (2025) |
| `cmucl` | CMU Common Lisp | Active; 21f, with snapshots since |
| `scieneer-cl` | Scieneer Common Lisp | Unknown; the vendor site couldn't be read |
| `mkcl` | ManKai Common Lisp | Dormant; 1.1.11 (2019) |
| `sicl` | SICL | In development; a set of modules, not a complete implementation |
| `mezzano` | Mezzano | Active; an operating system written in Common Lisp |
| `corman-cl` | Corman Common Lisp | Dormant; Windows, 32-bit |
| `genera` | Symbolics Genera | Commercial; Portable Genera 2.0.8 |
| `miser` | Miser | New in December 2026; 0.3.0; its feature set is still changing |

## Package managers

All **done**: `quicklisp` and `ultralisp` in 0.2.0, `ocicl` and `qlot` in 1.0.0.

| Skill | Covers |
|---|---|
| `quicklisp` | The Quicklisp client and dist: installing, loading, dists, indexes and staleness |
| `ultralisp` | The Ultralisp dist: installing, what it adds, and checking it live |
| `ocicl` | The ocicl package manager |
| `qlot` | Project-local dependencies with Qlot |

## Ecosystem

All **done (1.0.0)**.

| Skill | Covers |
|---|---|
| `asdf-uiop` | System definitions, building and loading with ASDF, and UIOP's portable utilities |
| `portability-layers` | CFFI, bordeaux-threads, closer-mop, usocket and the trivial-* libraries, and how to check each one's implementation support |
| `testing` | Test frameworks, including cl-falsify, FiveAM and Parachute, and running tests through ASDF and CI |
| `editors` | SLIME, SLY, Lem, Alive and the implementation IDEs |
| `delivery` | Building executables and images, and deploying them, across implementations |

## Packaging

| Item | Covers |
|---|---|
| Marketplace listing | **Done.** Listed in the `thephoeron` marketplace ([thephoeron/claude-plugins](https://github.com/thephoeron/claude-plugins)), pinned to each release; the README has the install lines. Each release: tag it here, then update the entry's `ref` and `sha` there |

## Keeping skills current

Each skill's snapshot date says when its facts were checked. Refresh a skill when its project makes a release, and at least once a year; skills marked as changing fast (`miser`, `sicl`) need it more often.
