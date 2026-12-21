# Roadmap

Each skill covers one part of the Common Lisp ecosystem. The `common-lisp` skill stays the entry point for the standard, portable code and house style; every other skill covers what is specific to its part, and defers to `common-lisp` for the rest.

Each new skill is a minor release under SemVer 2; a fix to an existing skill is a patch release.

## Shared structure

Every skill follows the same outline, as `common-lisp` and `lispworks` already do:

1. **Front matter:** `name` and a `description` that says when to load it, and when to load another skill instead.
2. **Status:** whether the project is active, dormant or historical, its latest release and the date that was checked.
3. **Sources, ranked:** the project's own manual and repository first, then community references.
4. **Ground rules:** check the sources before stating a detail; say which version a fact applies to; separate standard behaviour from this project's behaviour.
5. **Content:** a map of the documentation and the facts most often needed, each verified against its source.
6. **How to answer.**
7. **About this skill:** author Claude (Anthropic), maintainer the Phoeron, licence MIT, and the snapshot date.

## Implementations

One skill per implementation, for implementation-specific behaviour, extensions and recommendations. Load order: `common-lisp` first, then the implementation's skill for implementation-specific code.

| Skill | Implementation | Notes |
|---|---|---|
| `sbcl` | Steel Bank Common Lisp | |
| `ccl` | Clozure CL | |
| `ecl` | Embeddable Common Lisp | |
| `abcl` | Armed Bear Common Lisp | Runs on the JVM |
| `clasp` | Clasp | LLVM-based, C++ interoperation |
| `lispworks` | LispWorks | **Exists.** Enterprise 8.1 on Windows |
| `allegro-cl` | Allegro CL | |
| `clisp` | GNU CLISP | |
| `gcl` | GNU Common Lisp | |
| `cmucl` | CMU Common Lisp | |
| `scieneer-cl` | Scieneer Common Lisp | |
| `mkcl` | ManKai Common Lisp | |
| `sicl` | SICL | A set of modules, not a complete implementation |
| `mezzano` | Mezzano | An operating system written in Common Lisp |
| `corman-cl` | Corman Common Lisp | |
| `genera` | Symbolics Genera | |
| `miser` | Miser | New in December 2026; its feature set is still changing |

Each skill's **Status** section records whether the project is active, dormant or historical, checked against its own site or repository when the skill is written.

## Package managers

| Skill | Covers |
|---|---|
| `quicklisp` | The Quicklisp client and dist: installing, loading, dists, indexes and staleness |
| `ultralisp` | The Ultralisp dist: installing, what it adds, and checking it live |
| `ocicl` | The ocicl package manager |
| `qlot` | Project-local dependencies with Qlot |

When `quicklisp` and `ultralisp` land, their sections in `common-lisp` (Tier 2) move into them, and `common-lisp` keeps a pointer to each. That is a change to existing design, so it goes in its own pull request for review.

## Ecosystem

| Skill | Covers |
|---|---|
| `asdf-uiop` | System definitions, building and loading with ASDF, and UIOP's portable utilities |
| `portability-layers` | CFFI, bordeaux-threads, closer-mop, usocket and the trivial-* libraries, and how each maps onto the implementations |
| `testing` | Test frameworks, including cl-falsify, FiveAM and Parachute, and running tests through ASDF |
| `editors` | SLIME, SLY and the LispWorks IDE |
| `delivery` | Building executables and images, and deploying them, across implementations |

## Packaging

| Item | Covers |
|---|---|
| Marketplace listing | **Done.** Listed in the `thephoeron` marketplace ([thephoeron/claude-plugins](https://github.com/thephoeron/claude-plugins)), pinned to each release; the README has the install lines. Each release: tag it here, then update the entry's `ref` and `sha` there |
| `.claude-plugin/icon.png` | A square PNG, 512 to 2048 px on each side and under 2 MB, set as `icon` in `plugin.json`, for a listing in Anthropic's plugin directory |

## Order of work

1. The icon (the marketplace listing is done).
2. Package managers, starting with `quicklisp` and `ultralisp`, since they move existing content out of `common-lisp`.
3. `asdf-uiop`.
4. Implementations, starting with the most used: `sbcl`, `ccl`, `ecl`, `abcl`, `clasp`, `allegro-cl`; then the rest.
5. `portability-layers`, `testing`, `editors` and `delivery`.
6. A full review of every skill once the roadmap is done.
