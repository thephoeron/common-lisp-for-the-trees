---
name: "asdf-uiop"
description: "Use for ASDF and UIOP: writing .asd system definitions, primary and secondary systems, package-inferred systems, the source registry, loading, testing and building with operations such as test-op and program-op, and UIOP's portable utilities for files, pathnames, processes and the environment."
---

# ASDF and UIOP

ASDF (Another System Definition Facility) is the de facto standard build system for Common Lisp: `.asd` files define systems, their components and dependencies, and ASDF compiles and loads them. UIOP is the portability library that ships with ASDF: files, pathnames, running programs, the environment and image dumping, the same on every implementation. Quicklisp, Qlot and ocicl all sit on top of ASDF.

## Status

Active. Latest release tag `3.3.7.4` (June 2025); the 3.3.7 release was January 2024 (checked 2026-12-21). Every maintained implementation bundles some version of ASDF 3, usually `(require "asdf")`; the bundled version may lag behind the latest.

## Sources, ranked

1. **The ASDF manual**, `https://asdf.common-lisp.dev/asdf.html` (also split HTML and PDF), and the **UIOP manual**, `https://asdf.common-lisp.dev/uiop.html`.
2. **Best practices**, `doc/best_practices.md` in the repository: system naming, testing, packaging.
3. **The source**, `https://gitlab.common-lisp.net/asdf/asdf` (`release` is the latest stable branch, `master` is development): exact exports and docstrings. UIOP's API is also browsable at `https://quickref.common-lisp.net/uiop.html`.
4. **Bugs and discussion:** `https://gitlab.common-lisp.net/asdf/asdf/issues` and the asdf-devel mailing list.

## Ground rules

1. **Check the user's ASDF version** with `(asdf:asdf-version)` before using anything newer than ASDF 3.3. Implementations bundle different versions.
2. **Write ASDF 3 code.** The manual's best practices say not to bother with ASDF 2 compatibility.
3. **Use UIOP rather than implementation-specific calls** for files, processes and the environment, unless the user wants implementation-specific code.
4. **Check names against the source** for anything not listed here; ASDF's exports are in `doc/exported-functions` and each package's `:export` list.

## System definitions

- **Primary system** `foo` lives in `foo.asd`, found through the source registry. Use lower-case ASCII letters, digits, `-` and `.` in primary system names.
- **Secondary systems** go in the same file and are named `foo/suffix`, such as `foo/tests`; ASDF 3 finds them by name.
- A minimal system:

  ```lisp
  (defsystem "foo"
    :description "What foo is for."
    :author "Name <email>"
    :license "MIT"
    :depends-on ("alexandria")
    :components ((:file "package")
                 (:file "foo" :depends-on ("package")))
    :in-order-to ((test-op (test-op "foo/tests"))))

  (defsystem "foo/tests"
    :depends-on ("foo" "fiveam")
    :components ((:file "tests"))
    :perform (test-op (o c) (symbol-call :fiveam '#:run! :foo)))
  ```

  `:in-order-to` lets `(asdf:test-system "foo")` chain into `foo/tests`; `symbol-call` names a function in a package that doesn't exist until the test system loads. Quicklisp requires `:description`, `:author` and `:license` (see the quicklisp skill).
- **Package-inferred systems:** `:class :package-inferred-system` makes each file its own system, with dependencies taken from its `defpackage` or `uiop:define-package` form. See the manual's "The package-inferred-system extension"; `register-system-packages` maps package names to systems that don't follow the convention.

## Finding systems

- **Default locations:** `~/common-lisp/` (ASDF 3.1.2 and later) and the XDG data directories. For other locations, link the manual's "Configuring ASDF to find your systems" (section 4.1) and "Controlling where ASDF searches for systems" (chapter 8) rather than giving the configuration inline.
- After adding a system while Lisp is running, call `(asdf:clear-configuration)` or `(asdf:clear-source-registry)` so ASDF looks again.
- Prefer the source registry to pushing onto `asdf:*central-registry*`.

## Operations

- `(asdf:load-system "foo")`, `(asdf:test-system "foo")`, `(asdf:make "foo")`; `load-systems` loads several.
- **Bundles and programs:** `compile-bundle-op`, `monolithic-compile-bundle-op`, `image-op` and `program-op`. A system with `:build-operation "program-op"`, `:build-pathname` and `:entry-point` builds an executable with `(asdf:make "foo")`, on implementations that support it. See the delivery skill.

## UIOP

Checked against UIOP's source; look up lambda lists before use:
- **Processes:** `run-program` (synchronous), `launch-program` (asynchronous).
- **Environment:** `getenv`, `command-line-arguments`, `quit`, `temporary-directory`.
- **Files and pathnames:** `read-file-string`, `read-file-lines`, `with-output-file`, `with-temporary-file`, `subpathname`, `ensure-directory-pathname`, `parse-native-namestring`, `directory-files`, `subdirectories`, `delete-directory-tree`.
- **Packages and symbols:** `define-package` (a `defpackage` that also handles `:mix`, `:reexport` and redefinition), `symbol-call`.
- **Images:** `dump-image`.

## How to answer

- Give a complete `defsystem` form, with `:description`, `:author` and `:license`.
- Use string system names (`"foo"`), and `asdf:` or `uiop:` prefixes in code outside a package that uses them.
- Say when something needs a newer ASDF than the implementation bundles, and how to install a newer one (a source tree under `~/common-lisp/asdf/`, per the manual).

## About this skill

- **Author:** the Phoeron
- **License:** MIT
- **Snapshot:** checked 2026-12-21 against ASDF tag `3.3.7.4` (commit `acfaef0`), its manual and `doc/best_practices.md`.
