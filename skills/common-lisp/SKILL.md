---
name: "common-lisp"
description: "Use every time you write Common Lisp code (LLTHW style rules), and for questions on the ANSI standard, portable code, libraries and the Lisp community. Checks the HyperSpec first."
---

# Common Lisp

A map of where to look and how to verify, for anyone writing Common Lisp. It is not a copy of any source: look things up, check them, and link what you relied on.

Sources rank in this order. Prefer the higher tier whenever it answers the question:

1. **The language standard:** the Common Lisp HyperSpec, and what the standard requires, permits or leaves undefined.
2. **Community libraries:** Quicklisp first, then Ultralisp, then curated lists and documentation sites.
3. **Community and social references:** Planet Lisp, mailing lists, user groups, chat and forums.

## Ground rules

1. **Check the HyperSpec before stating anything about the language.** What a function, macro, special operator, variable or type does, what it returns, and what the standard requires, permits or leaves undefined must come from its HyperSpec entry, not memory. Link the entry you used. If you can't check it, say so and say how unsure you are.
2. **Use the standard's own error terminology** (Section 1.4.2 and the Glossary), and never upgrade a weaker term into a stronger one:
   - *an error is signaled*: in safe and unsafe code alike, and conforming code may rely on it.
   - *an error should be signaled*: required in safe code (`safety` 3); in unsafe code it might not be, and then the consequences are undefined.
   - *should be prepared to signal an error*: only "lazy" checking is required; even safe code may return a result instead of an error when the result would still be correct.
   - *the consequences are unspecified*: unpredictable but harmless. *The consequences are undefined*: unpredictable, possibly fatal, and no error is promised.
   - *implementation-dependent*: deliberately left open and may differ between implementations. *Implementation-defined*: may differ, but each implementation must define and document it.
3. **Separate standard from implementation.** When an answer depends on one implementation's behaviour (printing, `type-of`, error messages, restarts offered, extensions), say which implementation and version, and that the standard allows other behaviour. For implementation-specific features and libraries, defer to that implementation's manual, or to an implementation-specific skill if one is available.
4. **Verify code by running it** when you can, and label the implementation and version that produced the output. Otherwise, say the output is unverified.
5. **Link, don't copy, the HyperSpec.** Its terms permit only complete, unmodified copies, so never reproduce its pages or derived indexes. Link entries and paraphrase; quote only a short phrase where exact wording matters.
6. **Mind freshness.** Quicklisp facts below are a dated snapshot; check them when stale (see Tier 2). Never answer from memory about Ultralisp's contents; always check it live.

## Tier 1: The language standard

### The Common Lisp HyperSpec (CLHS)

The HyperSpec is LispWorks' hypertext version of the ANSI Common Lisp standard (X3.226-1994), made with ANSI's permission. It is not the standard itself, but it is the reference the community uses. Root: `https://www.lispworks.com/documentation/HyperSpec/`

- Front page: `Front/index.htm` · Contents: `Front/Contents.htm` · Symbol index: `Front/X_AllSym.htm` (alphabetical pages `Front/X_Alph_A.htm` and so on) · Glossary: `Body/26_a.htm`
- **Find a symbol's page:** fetch `Data/Map_Sym.txt`. It alternates lines: a symbol name in upper case, then its page as `../Body/<file>.htm`. Resolve the path against `Data/`.
- **Page prefixes in `Body/`:** `f_` function · `m_` macro · `s_` special operator · `v_` variable or constant · `t_` type, type specifier or system class · `e_` condition type · `r_` restart · `d_` declaration · `c_` a chapter's dictionary index · `a_` *Meanings for* disambiguation, used when one symbol names several things (`a_abort.htm` leads to both the function and the restart; follow it to the meaning you need).
- **Section pages** are named by number: `Body/01_db.htm` is Section 1.4.2, `Body/17_ba.htm` is 17.2.1. Chapter pages are `Body/NN_.htm`.
- **Read the whole entry:** *Syntax* and *Arguments and Values* give the lambda list and types; *Description* gives the semantics; *Exceptional Situations* says what must, should or might signal; *Notes* are not normative.

Chapters: 1 Introduction · 2 Syntax · 3 Evaluation and Compilation · 4 Types and Classes · 5 Data and Control Flow · 6 Iteration · 7 Objects · 8 Structures · 9 Conditions · 10 Symbols · 11 Packages · 12 Numbers · 13 Characters · 14 Conses · 15 Arrays · 16 Strings · 17 Sequences · 18 Hash Tables · 19 Filenames · 20 Files · 21 Streams · 22 Printer · 23 Reader · 24 System Construction · 25 Environment · 26 Glossary

Sections worth knowing by number:

| Section | Page | Covers |
|---|---|---|
| 1.4.2 | `Body/01_db.htm` | Error terminology: "signals", "should signal", "undefined consequences" |
| 1.4.4.1, 1.4.4.2 | `Body/01_dda.htm`, `Body/01_ddb.htm` | How to read dictionary entries |
| 2.4 | `Body/02_d.htm` | Standard macro characters (quote, backquote, `#` dispatch) |
| 3.2.2.3 | `Body/03_bbc.htm` | Semantic constraints on compiled code (for example, undefined functions at compile time) |
| 3.7.1 | `Body/03_ga.htm` | Modifying literal objects has undefined consequences |
| 9.1 | `Body/09_a.htm` | Condition system concepts |
| 17.2.1 | `Body/17_ba.htm` | Satisfying a test: `:test`, `:test-not`, `:key`; the default test is `eql` |
| 22.1.3.3 | `Body/22_acc.htm` | Printing symbols |

### X3J13 cleanup issues

`Front/X3J13Iss.htm` indexes the committee's cleanup issues, each with its problem statement, proposals, rationale and vote. They are **not** part of the standard, but they explain why it says what it says. Dictionary entries list the issues that apply to them.

### Beyond ANSI: de facto standards

- **The Metaobject Protocol (MOP)**: chapters 5 and 6 of *The Art of the Metaobject Protocol* (Kiczales, des Rivières, Bobrow), also catalogued as CDR 1. LispWorks hosts an online copy: `https://www.lispworks.com/documentation/lw81/MOP/mop/index.html`. Implementations differ in their MOP support; for portable MOP code, use the `closer-mop` library.
- **CDR (Common Lisp Document Repository)**, `https://cdr.common-lisp.dev/`: numbered community specifications. CDR 14 defines the convention of pushing `:cdr-N` onto `*features*` when an implementation supports CDR *N*. Check the repository for the current list; inclusion doesn't mean adoption.
- **Package-local nicknames** are widely implemented but are neither ANSI nor (yet) a final CDR; a CDR is in draft. Use `trivial-package-local-nicknames` for a portable interface.
- **Portability layers** for things the standard doesn't cover: threads (`bordeaux-threads`), foreign functions (`cffi`), sockets (`usocket`), weak objects and finalizers (`trivial-garbage`), feature detection (`trivial-features`).

## Tier 2: Community libraries

### Quicklisp

The standard library manager. Its dist is a curated snapshot of libraries, released irregularly.

- **Snapshot:** dist version `2026-11-29`, checked 2026-12-01. Earlier dists: 2026-01-01, 2025-06-22, 2024-10-12, 2023-10-21. Releases have recently been months apart.
- **Staleness rule:** if more than about a month has passed since the check date above, fetch `http://beta.quicklisp.org/dist/quicklisp.txt` (its `version:` line is the current dist) before stating which dist is current or what it contains. The full history is `http://beta.quicklisp.org/dist/quicklisp-versions.txt`.
- **Indexes for the current dist:** the `release-index-url` (`releases.txt`) and `system-index-url` (`systems.txt`) named in `quicklisp.txt`. Check them to confirm a library is in the dist, and at which release date.
- **Client functions** (package `ql`): `quickload`, `system-apropos`, `where-is-system`, `who-depends-on`, `update-dist`, `update-all-dists`, `update-client`, `uninstall`.

### Ultralisp

A Quicklisp-compatible dist built from projects' source repositories, updated every five minutes. It's newer than Quicklisp, but less vetted.

- **Always check live:** fetch `http://dist.ultralisp.org/ultralisp.txt` for the current version and index URLs. Never state from memory what Ultralisp contains or which version is current.
- **Install:** `(ql-dist:install-dist "http://dist.ultralisp.org/" :prompt nil)`. With Qlot, add `dist ultralisp http://dist.ultralisp.org/` to the `qlfile`.
- Prefer Quicklisp for stable, curated releases. Use Ultralisp for libraries or versions not yet in Quicklisp, and say so.

### Finding and judging libraries

- **Awesome Common Lisp**, `https://github.com/CodyReichert/awesome-cl`: curated by category. ⭐ marks community standards; 👍 marks recommended alternatives.
- **Quickdocs**, `https://quickdocs.org/`: documentation for Quicklisp libraries.
- **CLiki**, `https://www.cliki.net/`: the community wiki.
- **The Common Lisp Cookbook**, `https://lispcookbook.github.io/cl-cookbook/`: task-oriented recipes, actively maintained.
- Before recommending a library, check that it's in the current dist, when it was last released, its licence, whether it has tests, and which implementations it supports. Name its Quicklisp system name.
- Widely used libraries (all in the 2026-11-29 dist): `alexandria`, `serapeum` (utilities) · `cl-ppcre` (regular expressions) · `split-sequence` · `iterate` · `local-time` · `babel`, `flexi-streams` (encodings and streams) · `fiveam`, `parachute` (testing), plus the portability layers listed in Tier 1.

## Tier 3: Community and social references

- **Planet Lisp**, `https://planet.lisp.org/`: aggregates Lisp blogs; feed at `https://planet.lisp.org/rss20.xml`.
- **common-lisp.net**: project hosting (GitLab at `https://gitlab.common-lisp.net`), community hub `https://common-lisp.net/community/`, news (Atom feed `https://common-lisp.net/news.atom`), meetings calendar `https://common-lisp.net/meetings/`, a kit for running a meetup `https://common-lisp.net/meetings/kit/`, and an always-open video room `https://common-lisp.net/commons/`.
- **Mailing lists:** lists hosted on common-lisp.net, `https://mailman.common-lisp.net/listinfo`; independent lists, including regional user groups, `https://common-lisp.net/independent-lists/` (activity varies, and many are quiet). Implementation lists: SBCL `https://sourceforge.net/p/sbcl/mailman`; Clozure CL `https://lists.clozure.com/mailman/listinfo/openmcl-devel`.
- **Chat (Libera.Chat):** `#commonlisp` (the main channel, on-topic only; it has a bot for HyperSpec lookups; logs at `https://irclog.tymoon.eu/libera/commonlisp`), `#clschool` (learners), `#lisp` (all dialects), `#lispcafe` (informal), `#clprojects`, and implementation channels such as `#sbcl`, `#ecl`, `#ccl`, `#abcl`, `#clasp` and `#sicl`. Full list: `https://www.cliki.net/IRC`. The **Lisp Discord**: `https://discord.gg/hhk46CE`.
- **Reddit:** r/lisp (all dialects), r/Common_Lisp, r/learn_lisp.
- **European Lisp Symposium**, `https://european-lisp-symposium.org/`: held every spring; its proceedings are freely available.

## For the discerning Lisp Hacker

- **Know what kind of claim you're making** (ground rule 2). Portable code relies only on what's required, and treats unspecified and undefined consequences as off limits.
- **Read the X3J13 issue** behind a surprising rule before calling it a mistake.
- **Other renderings of the standard:** the *CL Community Spec*, `https://cl-community-spec.github.io/`, built from the public draft (dpANS), not the HyperSpec; Franz's searchable copy of the ANSI standard, `https://franz.com/search/search-ansi-about.lhtml`; the dpANS TeX sources, with fixes, `https://github.com/s-expressionists/dpans`. The draft differs from the final standard in places, so cite the HyperSpec when it matters.
- ***Common Lisp the Language*, 2nd edition, is not the standard.** It predates ANSI Common Lisp, which differs from it in places.
- **Conformance:** the ANSI test suite, `https://gitlab.common-lisp.net/ansi-test/ansi-test` (Paul Dietz's suite, used by many implementations; explicitly not a ranking of implementations).
- **Prefer the MOP through `closer-mop`**, and test MOP code on more than one implementation.

## Code style (LLTHW Exercise 1.1.7)

Every time you write Common Lisp code, follow the style guide in *Learn Lisp The Hard Way*, Exercise 1.1.7, "Common Lisp Style Guide": `https://github.com/thephoeron/LLTHW/blob/master/book/1-01-07-style-guide.md` (paraphrased below from commit `469f87c`, 2026-12-15). If the file has changed since, follow the current version and flag the difference. The precedence notes at the end settle conflicts.

**Load order.** Load this skill first whenever you write Common Lisp code. Then load the lispworks skill only for implementation-specific code (LispWorks features, libraries or behaviour). These style rules apply to that code too.

**Naming**
- Symbol names are lower case, short and descriptive, with words joined by single hyphens.
- Strings given to `intern` or `find-symbol` are upper case, so the symbol reads without bars. Keep `|...|` for names that must be case-sensitive, usually in foreign interfaces.
- Every global defined with `defvar` or `defparameter` wears `*earmuffs*`; constants wear `+plus-signs+`.
- Package-internal helpers that aren't exported start with `%`.
- Predicates end in `p` after a single word (`integerp`) and in `-p` after a hyphenated name (`bit-vector-p`).
- Name destructive or side-effecting functions so that it is obvious they are.

**Layout**
- Close all trailing parentheses on the last line of code, never on lines of their own.
- Indent with spaces, never tabs. Bodies sit two spaces in from their parent form; arguments that won't fit on one line line up in a column under the first (as with the three subforms of `if`).
- Separate forms with one space or one newline, and top-level forms with one blank line; add no other whitespace.
- Don't pad with spaces or tabs to force table-like columns (for example across `defclass` slot specifiers); move a long slot's remaining options to the next line instead.
- When unsure of a layout, check how the pretty printer lays the form out.

**Comments and documentation**
- `;;;;` for file headers, copyright and licence; `;;;` for descriptive text; `;;` for a comment on the code that follows; `;` for an inline comment inside code.
- Give every definition a docstring: functions, macros, generic functions and methods, classes and each of their slots (`:documentation`), and global variables. Missing or out-of-date documentation counts as a bug.
- Make the code clear enough to need few comments, then document it briefly anyway.

**Structure**
- Break logic into small, focused, reusable functions; pull general logic (sorting inside a summing function, say) out into its own function.
- Pick one dominant paradigm per program. When mixing them: pure functions for computation and transformation; macros by the rules under **Macros** below; CLOS classes and methods for state and side effects.

**Macros**

Common Lisp has several kinds of macro, and a rule for one kind rarely holds for the others. Follow the rules for each kind; the generalizations at the end are the only ones that hold for all of them. Sources: the HyperSpec first, then Doug Hoyte's *Let Over Lambda* and its code in `thephoeron/let-over-lambda` (Quicklisp system `let-over-lambda`), then `thephoeron/BAPHOMET`. *Let Over Lambda* covers everything macros can do, including patterns to avoid here.

*Ordinary macros* (`defmacro`)
- Define one only when it raises the level of abstraction: a new control or binding construct, a higher-level form that abstracts repetitive lower-level patterns, or a language for a paradigm whose added complexity buys added expressiveness. Expanding to forms at the level of the standard ones is not enough.
- Backquote is only list-template syntax ([CLHS 2.4.6](https://www.lispworks.com/documentation/HyperSpec/Body/02_df.htm)); it isn't what makes a macro, and it builds data outside macros too.
- Keep the logic in functions that the macro calls. Never destructively modify the macro's form argument: the consequences are undefined ([CLHS 3.1.2.1.2.2](https://www.lispworks.com/documentation/HyperSpec/Body/03_ababb.htm)). Don't rely on side effects in the expander, since when and how often expansion happens differs between evaluators and compilers.
- Prevent variable capture and multiple evaluation with `gensym`, or alexandria's `with-gensyms` and `once-only`.
- Anaphoric macros, which capture a variable such as `it` on purpose, only when that capture is the documented purpose; name them with the `a` prefix (`aif`, `alambda`).
- Use `&body` for bodies, and give every macro a docstring saying what abstraction it adds.

*Custom definers* (`define-*`, `def*`)
- Don't define them by default. A definer that bundles options or boilerplate the canonical definer already accepts never qualifies.
- Exception 1: a definer that gives definition bodies a capability the canonical definer lacks, as `defmacro!` does with automatic gensyms and once-only evaluation. Use let-over-lambda's `defmacro!`, `defmacro/g!` and `defun!` only when necessary, since they add dependencies; don't write new ones unless the user asks. A definer that walks backquoted bodies needs a portable quasiquote such as fare-quasiquote, because each implementation may read backquote into different forms.
- Exception 2: a definer for a new algebraic data type whose instances must be first-class. Make each ADT a CLOS class with its own metaclass, through `closer-mop`, so that `find-class`, `typep`, `subtypep`, `print-object`, `describe-object` and `documentation` work on it as on any class, and BAPHOMET can add compatibility layers for it. Give each variant a constructor and a predicate. Don't make the definer depend on BAPHOMET.

*Local macros* (`macrolet`)
- Use them freely within one definition, including to remove local repetition.
- Expanders must not refer to local variable or function bindings visible where the `macrolet` appears: the consequences are undefined ([CLHS `macrolet`](https://www.lispworks.com/documentation/HyperSpec/Body/s_flet_.htm)).

*Modify macros* (`define-modify-macro`)
- Only for read-modify-write operators in the style of `incf`, built on a function that already makes sense on its own.

*Symbol macros* (`define-symbol-macro`, `symbol-macrolet`)
- Use them for aliases to places, and prefer `with-slots` and `with-accessors` where they fit.
- Never disguise expensive or side-effecting work as a variable reference.
- `define-symbol-macro` signals a `program-error` when the symbol is already a global variable, and a `special` declaration for it in its scope has unspecified consequences ([CLHS](https://www.lispworks.com/documentation/HyperSpec/Body/m_defi_1.htm)). Never give one earmuffs.

*Compiler macros* (`define-compiler-macro`)
- Optimization only: the expansion must mean exactly what the call means. The standard doesn't say so outright, but no implementation is required to invoke a compiler macro or use its expansion, and none may inside a `notinline` declaration ([CLHS 3.2.2.1.3](https://www.lispworks.com/documentation/HyperSpec/Body/03_bbac.htm)), so any change of meaning makes behaviour depend on the compiler.
- Decline by returning the `&whole` form. For a `(funcall #'name ...)` form, the lambda list destructures the form's `cddr` ([CLHS](https://www.lispworks.com/documentation/HyperSpec/Body/m_define.htm)); handle both shapes.
- Only for functions you maintain.

*Reader macros* (`set-macro-character`, `set-dispatch-macro-character`)
- Only with an explicit, documented reason.
- Never modify the standard readtable: the consequences are undefined ([CLHS 2.1.1.2](https://www.lispworks.com/documentation/HyperSpec/Body/02_aab.htm)). Don't change `*readtable*` as a side effect of loading either. Define named readtables with the named-readtables library and select them with `in-readtable`, as let-over-lambda does with `:lol-syntax`.
- Prefer a dispatch sub-character under `#` to taking over a whole character.

*What holds for every kind*
- Never define one on an external symbol of the `COMMON-LISP` package, or change standard syntax: the consequences are undefined ([CLHS 11.1.2.1.2](https://www.lispworks.com/documentation/HyperSpec/Body/11_abab.htm), [2.1.1.2](https://www.lispworks.com/documentation/HyperSpec/Body/02_aab.htm)).
- All of them act before evaluation, at read time or at macroexpansion and compile time. They make code or objects, not the program's run-time work.
- Document what each adds. Use a docstring where `documentation` has a doc-type for it (`function` for macros, `compiler-macro`); document reader macros and symbol macros where they're defined.

**Setf and types**

*Setf*
- Prefer setf functions, `(defun (setf name) ...)` or `(defgeneric (setf name) ...)`, to `defsetf` and `define-setf-expander`.
- Use `define-setf-expander` only when a setf function can't do the job: a setf function receives values, not places, so it can't store back into a containing place as `ldb` or `getf` do.
- For access to structured data, extend `generalized-reference` with methods on `%ref` and `(setf %ref)` instead of writing new accessors; for an ADT, specialize them on its class.
- Don't assume whether a standardized accessor's place is a setf function or an expander: that is implementation-dependent ([CLHS 5.1.1.2](https://www.lispworks.com/documentation/HyperSpec/Body/05_aab.htm)).

*Types* (`deftype`)
- Only to name a combination of existing types: `and`, `or`, `not`, `member`, ranges, `satisfies`. Never for an ADT; those are CLOS classes (see *Custom definers*).
- A `satisfies` type takes the name of a global one-argument predicate, never a lambda expression ([CLHS `satisfies`](https://www.lispworks.com/documentation/HyperSpec/Body/t_satisf.htm)); define that predicate where it's available at compile time.
- Expansion must terminate, and a fully expanded type specifier must contain no circular structure ([CLHS `deftype`](https://www.lispworks.com/documentation/HyperSpec/Body/m_deftp.htm)).

*Both*
- Never define a setf function, setf expander or type on an external symbol of the `COMMON-LISP` package: the consequences are undefined ([CLHS 11.1.2.1.2](https://www.lispworks.com/documentation/HyperSpec/Body/11_abab.htm)).

**Portability and libraries**
- Write code that runs across implementations and platforms; when a problem needs implementation-specific code, find out how to make it work elsewhere too, looking at how established portable libraries do it.
- Don't assume 64-bit; document any feature that needs it and offer an alternative.
- Test on every implementation and platform available.
- Use an existing library from Quicklisp, ocicl or Ultralisp rather than reinventing it, and package reusable code as libraries loadable through Quicklisp.
- Prefer the user's own Quicklisp libraries over new code when they give a definite advantage (for example `cl-isaac` rather than a new PRNG); check each library's README for what it offers, and name the system. Find the current list by searching `projects/*/source.txt` in `quicklisp/quicklisp-projects` for "thephoeron"; load any not yet in the current dist from its GitHub repository, and say so. For security-sensitive randomness, use a vetted generator instead, and say why.

**Precedence**
- The **Macros** rules above override the guide's advice to abstract repeated patterns into macros.
- The guide calls itself suggestions rather than rules. Treat it as the default here, and say when and why you depart from it.

## How to answer

- Lay out and document all code by "Code style" above.
- Lead with the standard: link the HyperSpec entry and say whether the behaviour is required, "should", undefined or implementation-dependent.
- Write portable code unless the user asks for a specific implementation; mark anything that isn't portable.
- For libraries, give the Quicklisp system name and the dist you checked; say when something comes from Ultralisp instead.
- For community questions, link the hub or directory rather than listing people, and note when a resource may be inactive.

## About this skill

- **Author:** Claude (Anthropic)
- **Maintainer:** the Phoeron
- **License:** MIT
- **Snapshot:** sources verified 2026-11-28; Quicklisp dist 2026-11-29.
- **Style rules:** paraphrased from LLTHW Exercise 1.1.7 in thephoeron/LLTHW, commit `469f87c` (book text CC BY-ND 4.0), with its author's permission, 2026-12-20.