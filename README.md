# Common Lisp for the Trees

A Claude plugin of targeted skills for the Common Lisp ecosystem, so that Claude sees each tree as clearly as the forest.

Each skill covers one part of everyday Lisp development and says where to look and how to verify, rather than copying its sources:

**The language**

- `common-lisp`: the ANSI standard through the HyperSpec, portable code, community libraries, and the house code style from *Learn Lisp The Hard Way*. Load it first; the other skills defer to it.

**Implementations**, for implementation-specific code:

- Active: `sbcl`, `ccl`, `ecl`, `abcl`, `clasp`, `lispworks` (every platform and edition, including the Android and iOS runtimes), `allegro-cl`, `cmucl`, `mezzano`, `genera`, `miser`.
- In development as modules: `sicl`.
- Dormant or slow-moving: `clisp`, `gcl`, `mkcl`, `corman-cl`, `scieneer-cl`.

**Package managers**

- `quicklisp`: the client and dists, local projects, and checking what a dist contains and what's pending.
- `ultralisp`: the Ultralisp dist and when to use it instead of Quicklisp.
- `ocicl`: the ocicl package manager.
- `qlot`: project-local dependencies with Qlot.

**Ecosystem**

- `asdf-uiop`: system definitions, building and loading with ASDF, and UIOP.
- `portability-layers`: CFFI, bordeaux-threads, closer-mop, usocket, the trivial-* libraries and others.
- `testing`: test frameworks, including cl-falsify, FiveAM and Parachute, and running tests through ASDF and CI.
- `editors`: SLIME, SLY, Lem, Alive and the implementation IDEs.
- `delivery`: executables and images on each implementation, `program-op` and Deploy.

Each skill records when its facts were last checked. [ROADMAP.md](ROADMAP.md) describes the shared outline and how skills are kept up to date.

## Install

The plugin is listed in the `thephoeron` marketplace ([thephoeron/claude-plugins](https://github.com/thephoeron/claude-plugins)), pinned to its latest release. Add the marketplace once, then install:

```text
/plugin marketplace add thephoeron/claude-plugins
/plugin install common-lisp-for-the-trees@thephoeron
```

On Claude Code 2.1.275 or later, one command does both:

```text
/plugin install common-lisp-for-the-trees --marketplace thephoeron/claude-plugins
```

## Layout

```text
.claude-plugin/plugin.json   plugin manifest
skills/<name>/SKILL.md       one folder per skill
```

## Versioning

The plugin follows [Semantic Versioning 2.0.0](https://semver.org/). The current version is in `VERSION` and `.claude-plugin/plugin.json`.

## About this plugin

- **Author:** Claude (Anthropic)
- **Maintainer:** "the Phoeron" Colin J.E. Lupton

## License

MIT. See [LICENSE](LICENSE).
