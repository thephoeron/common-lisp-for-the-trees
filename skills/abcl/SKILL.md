---
name: "abcl"
description: "Use for ABCL (Armed Bear Common Lisp)-specific work: running Common Lisp on the JVM, supported Java versions, calling Java from Lisp and Lisp from Java, and embedding ABCL in Java applications. For the Common Lisp standard and portable code, use the common-lisp skill."
---

# ABCL (Armed Bear Common Lisp)

ABCL is a Common Lisp implementation that runs on the Java Virtual Machine. It compiles Lisp to JVM bytecode, calls Java libraries from Lisp, and can be embedded in Java applications.

## Status

Active, slow-moving. Latest version 1.9.2 (per abcl.org, checked 2026-12-21; no date given there). Supported Java: Oracle Java SE 8 and 11, and OpenJDK 17. Building needs OpenJDK 8, 11 or 17 and Apache Ant 1.7.1 or later.

## Sources, ranked

1. **The user manual** for the version in use, `https://abcl.org/releases/1.9.2/abcl-1.9.2.pdf`: Java interop, embedding, extensions.
2. **The site**, `https://abcl.org/`, and its building and running guide, `https://abcl.org/doc/abcl-install-with-java.html`.
3. **The source**: GitHub `https://github.com/armedbear/abcl/`, GitLab `https://gitlab.common-lisp.net/abcl/abcl/`, or Subversion `http://abcl.org/svn/`.

## Ground rules

1. **Say which ABCL and Java versions** a behaviour applies to; JVM versions outside the supported list are untested.
2. **Check Java-interop lambda lists in the manual** for the version in use before giving them; this skill records names only.
3. **Expect a slower start and different performance** from native implementations, and say so when it matters.

## Using it

- **Running:** `java -jar abcl.jar`, or the included `abcl` script when it's on the path.
- **Java interop** (package `JAVA`, checked in the 1.9.2 manual): `jnew` (call a constructor), `jcall` (call an instance method), `jstatic` (call a static method), `jclass` (a class reference), `jmethod` (a method reference), `jconstructor` (a constructor reference for `jnew`), and `jfield` with `(setf jfield)` (read and write fields).
- **JSS** is an extension for terser Java calls through a reader macro (manual section 5.3); this snapshot couldn't read its syntax, so check the manual before using it.
- **Calling Lisp from Java** is also covered in the manual.
- **Embedding:** ABCL can be embedded as a scripting engine in Java applications (manual).
- **Libraries:** ASDF and Quicklisp work on ABCL; ocicl lists ABCL as supported.

## How to answer

- Give JVM and ABCL version requirements with any instructions.
- Prefer portable Common Lisp, and isolate Java interop behind a small interface.
- Link the manual section you relied on.

## About this skill

- **Author:** Claude (Anthropic)
- **Maintainer:** the Phoeron
- **License:** MIT
- **Snapshot:** checked 2026-12-21 against abcl.org and the ABCL 1.9.2 user manual.
