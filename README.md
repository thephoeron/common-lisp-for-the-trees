# Common Lisp for the Trees

A Claude plugin of targeted skills for the Common Lisp ecosystem, so that Claude sees each tree as clearly as the forest.

Each skill covers one part of everyday Lisp development and says where to look and how to verify, rather than copying its sources:

- `common-lisp`: the ANSI standard through the HyperSpec, portable code, community libraries, and the house code style from *Learn Lisp The Hard Way*.
- `lispworks`: LispWorks Enterprise 8.1 on Windows, for implementation-specific work.

Skills for the other implementations, package managers, build tools, portability layers, testing, editors and delivery are planned in [ROADMAP.md](ROADMAP.md).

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
