---
name: "testing"
description: "Use for testing Common Lisp code: choosing a test framework (cl-falsify, FiveAM, Parachute, Rove, Try, lisp-unit2 and others), wiring tests into ASDF so test-system runs them, property-based and seeded testing, and running tests in CI."
---

# Testing

Common Lisp has many test frameworks; ASDF's `test-op` is the common way to run any of them, so `(asdf:test-system "foo")` works whatever framework a project uses.

## Status

Checked 2026-12-21 against the Quicklisp dist `2026-11-29`; the date is each framework's latest release there.

| Framework (Quicklisp system) | In the dist | Notes |
|---|---|---|
| `cl-falsify` | **Not yet**: accepted (in quicklisp-projects' `projects/`, and issue #2635 labelled `canbuild`, as of 2026-12-21), awaiting the next dist; load it from `https://github.com/thephoeron/cl-falsify` (for example as a Quicklisp local project, or through Qlot or Ultralisp) until then | Tests as claims checked by repeated, seeded trials, with verdicts (falsified, flaky, inconclusive, corroborated), experiments with exact statistics, delta debugging and fault localisation; converts Parachute test files |
| `fiveam` | 2024-10-12 | Long-established; suites and `run!` |
| `parachute` | 2026-11-29 | Extensible, with reports |
| `rove` | 2026-11-29 | Successor to `prove` (`prove`'s last release was 2020) |
| `try` | 2025-06-22 | |
| `lisp-unit2` | 2023-02-14 | |
| `1am` | 2014-11-06 | Minimal |
| `check-it`, `cl-quickcheck` | 2015-07-09, 2020-06-10 | Property-based testing (old releases) |

## Sources, ranked

1. **Each framework's own repository and documentation**: API, how it reports failure, and ASDF integration.
2. **The ASDF manual**: `test-op` and `test-system` (see the asdf-uiop skill).
3. **The Quicklisp dist indexes and quicklisp-projects**: whether and when a framework is released (see the quicklisp skill).

## Ground rules

1. **Wire tests into ASDF** so `asdf:test-system` runs them (pattern below), whichever framework is used.
2. **Make test results fail the build:** `test-op` should signal an error or condition when tests fail, so CI sees the failure; check how the chosen framework does that.
3. **Check each framework's documentation** for its API; this skill records names only where it checked them.
4. **Prefer seeded, reproducible randomness** in tests, so a failure can be replayed.
5. **Tests must not depend on platform details** such as line endings: read CR LF and LF the same way.

## Wiring tests into ASDF

The usual ASDF pattern, shown with FiveAM (check how the chosen framework reports failure, per ground rule 2):

```lisp
(defsystem "foo"
  ;; ...
  :in-order-to ((test-op (test-op "foo/tests"))))

(defsystem "foo/tests"
  :depends-on ("foo" "fiveam")
  :components ((:file "tests"))
  :perform (test-op (o c) (symbol-call :fiveam '#:run! :foo)))
```

With cl-falsify, whose `test-system` signals `thresholds-exceeded` so that `asdf:test-system` fails (from its README):

```lisp
(asdf:defsystem "my-lib/tests"
  :depends-on ("my-lib" "cl-falsify")
  :components ((:file "tests"))
  :perform (asdf:test-op (op c)
             (uiop:symbol-call '#:cl-falsify '#:test-system "MY-LIB-TESTS::ALL"
                               :report-file "test-report.sexp")))
```

## Running in CI

- Run `(asdf:test-system "foo")` non-interactively, so a failure exits with a non-zero status instead of waiting in the debugger: for SBCL, `sbcl --non-interactive --eval '(asdf:test-system "foo")'`.
- Pin dependencies (Qlot, ocicl or a dated Quicklisp dist) so CI results are reproducible.
- Test on every implementation the project supports.

## How to answer

- Recommend a framework for the user's needs, and give the complete `.asd` wiring.
- Say whether the framework is in the current Quicklisp dist, and when it was last released.

## About this skill

- **Author:** Claude (Anthropic)
- **Maintainer:** the Phoeron
- **License:** MIT
- **Snapshot:** checked 2026-12-21 against the Quicklisp dist `2026-11-29` indexes, the quicklisp-projects issue tracker, and the cl-falsify README (commit `760210f`).
