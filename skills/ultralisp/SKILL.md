---
name: "ultralisp"
description: "Use for Ultralisp: checking what it currently contains, how it picks up project changes, when to use it instead of the Quicklisp dist, and where its site covers adding its dist to Quicklisp or Qlot. For Quicklisp itself, use the quicklisp skill."
---

# Ultralisp

Ultralisp is a Quicklisp-compatible dist built from projects' source repositories. It tracks new commits and publishes them quickly, so it's newer than the Quicklisp dist but less curated.

## Status

Active. The site says it updates every 5 minutes; it listed 2,446 projects and site version 1.33.1 on 2026-12-21, when the dist version was `20261216160000`.

## Sources, ranked

1. **The live dist file**, `http://dist.ultralisp.org/ultralisp.txt`, and the indexes it names: the source of truth for what Ultralisp contains now.
2. **The site**, `https://ultralisp.org/`: project search, project pages, and adding projects.
3. **The documentation**, `https://ultralisp.github.io/ultralisp/`, especially Architecture (`/architecture/`).
4. **The source**, `https://github.com/ultralisp/ultralisp`, and its issues.

## Ground rules

1. **Never state from memory what Ultralisp contains, or which version is current.** Fetch `ultralisp.txt` and the indexes it names, every time.
2. **Prefer the Quicklisp dist for stable, curated releases.** Use Ultralisp for libraries or versions not yet in Quicklisp, and say so.
3. **Don't give setup inline.** Point to the site's instructions (below), so the user follows Ultralisp's own current form.

## Using it

- **Adding the dist to Quicklisp or Qlot:** the "How to use it?" section of `https://ultralisp.org/`. Once added, Ultralisp sits alongside the `quicklisp` dist, and when both provide a system, Quicklisp's dist preference decides which loads (see the quicklisp skill).
- **One library only, with Qlot:** prefer `qlot add ultralisp NAME` to adding the whole dist (see the qlot skill).

## The dist file

`http://dist.ultralisp.org/ultralisp.txt` has the same shape as Quicklisp's: `version:`, `release-index-url:`, `system-index-url:`, `canonical-distinfo-url:`, `distinfo-subscription-url:` and `distinfo-template-url:`. The version looks like a 14-digit timestamp (`20261216160000`); that reading is inferred from its form, not documented.

## How changes get in

From the Architecture page:
- A scheduled process checks registered projects for new commits. How often depends on how frequently each project commits, and a project's owner can add a webhook to trigger a check sooner.
- A worker fetches the new commits, loads every `.asd` file, and checks that each ASDF system loads. Only then is the new source archived and bound to a new dist version.

So a project that doesn't load cleanly isn't updated in the dist, even if its repository has new commits.

## Recipes

- **Is a library in Ultralisp now?** Fetch `ultralisp.txt`, then search the `releases.txt` and `systems.txt` it names. Or search on `https://ultralisp.org/`.
- **Ultralisp or Quicklisp for a library?** Check the Quicklisp dist first (quicklisp skill). If it's missing there, or its release there is too old, use Ultralisp and say why.
- **Add a project:** sign in at `https://ultralisp.org/` and add it from the site's "Add projects from GitHub or other forges" page (`https://ultralisp.org/github`). That page couldn't be read when this skill was written, so check it for the current steps before describing them.

## How to answer

- For adding the dist, link the "How to use it?" section of `https://ultralisp.org/` rather than giving the form.
- Say which Ultralisp dist version you checked, and that it will likely have changed by the time the user reads the answer.
- When recommending a library from Ultralisp, say that it isn't in the Quicklisp dist (or which older release is there) and that Ultralisp is less curated.

## About this skill

- **Author:** the Phoeron
- **License:** MIT
- **Snapshot:** checked 2026-12-21 against the live dist file, ultralisp.org and the Ultralisp documentation.
