---
name: "lispworks"
description: "Use for LispWorks-specific work in LispWorks Enterprise 8.1 on Windows: implementation behaviour, features and libraries (KnowledgeWorks, CAPI, MP, FLI, COM, Common SQL, COMM, Delivery). For the Common Lisp standard, portable code and community libraries, use the common-lisp skill."
---

# LispWorks Enterprise 8.1 (Windows)

The user writes Common Lisp in **LispWorks Enterprise 8.1 on Windows**. Default to LispWorks-specific facilities (CAPI, MP, FLI, COMM, Common SQL, KnowledgeWorks, Delivery, COM) over portable libraries or other implementations unless the user asks for portability. Use KnowledgeWorks most; the user wants all other Enterprise features covered too.

## Ground rules

1. **Check the docs before stating an API detail.** This skill is a map, not the manual. Before giving a lambda list, keyword argument, default value or package for anything not listed verbatim below, WebFetch the relevant page and cite it. If you can't check, say how unsure you are.
2. **Use the Windows editions** of the platform-specific manuals (`-w` suffixes below), not the Mac (`-m`) or Unix (`-u`) ones.
3. **Flag anything from another version** (7.x or 8.0) as possibly different in 8.1.
4. All HTML links start with `https://www.lispworks.com/documentation/lw81/`. PDFs are at `https://www.lispworks.com/documentation/pdf/lw81/<name>-8-1.pdf`.

## Manual map (Windows set, 8.1)

| Manual | HTML | PDF name |
|---|---|---|
| Release Notes and Installation Guide | `rnig/rnig.htm` | `readme` |
| LispWorks User Guide and Reference Manual | `lw/lw.htm` | `lw` |
| Foreign Language Interface (FLI) | `fli/fli.htm` | `fli` |
| COM/Automation (Windows only) | `com/com.htm` | `com` |
| IDE User Guide | `ide-w/ide.htm` | `ide-w` |
| Editor User Guide | `editor-w/editor.htm` | `editor-w` |
| CAPI User Guide and Reference Manual | `capi-w/capi.htm` | `capi-w` |
| Delivery User Guide | `deliv/deliv.htm` | `deliv` |
| KnowledgeWorks and Prolog User Guide | `kw-w/kw.htm` | `kw-w` |
| Developing Component Software with CORBA | `corba/corba.htm` | `corba` |
| CLIM 2.0 User's Guide | `clim/clim.htm` | `clim` |

### LispWorks User Guide and Reference Manual (`lw/`)

User Guide chapters (file names):
1 Starting LispWorks `lw-starting-lw-ug.htm` · 2 Listener `lw-listener-ug.htm` · 3 Debugger `lw-debugger-ug.htm` · 4 REPL Inspector `lw-inspector-ug.htm` · 5 Trace `lw-tracer-ug.htm` · 6 Advice `lw-advice-ug.htm` · 7 Dspecs `lw-dspecs-ug.htm` · 8 Action Lists `lw-action-ug.htm` · 9 Compiler `lw-compiler-ug.htm` · 10 Code Coverage `lw-code-coverage-ug.htm` · 11 Memory Management `lw-garbage-collection-ug.htm` · 12 Profiler `lw-profiler-ug.htm` · 13 Customization `lw-simple-customization-ug.htm` · 14 LispWorks as a dynamic library `lw-dynamic-library-ug.htm` · 15 Java interface `lw-java-ug.htm` · 16 Android `lw-android-ug.htm` · 17 iOS `lw-ios-ug.htm` · 18 MOP `lw-mop-ug.htm` · 19 Multiprocessing `lw-multiprocessing-ug.htm` · 20 Common Defsystem and ASDF `lw-common-defsystem-ug.htm` · 21 Parser Generator `lw-parser-generator-ug.htm` · 22 DDE `lw-dde-ug.htm` · 23 Common SQL `lw-sql-ug.htm` · 24 User Defined Streams `lw-streams-ug.htm` · 25 TCP/UDP sockets and SSL `lw-comm-ug.htm` · 26 Internationalization `lw-i18n-ug.htm` · 27 Operating Environment `lw-os-ug.htm` · 28 Miscellaneous Utilities `lw-misc-ug.htm` · 29 64-bit LispWorks `lw-64-bit-ug.htm` · 30 Self-contained examples `lw-examples-ug.htm`

Reference chapters (by package):
CLOS `lw-clos.htm` · COMM `lw-comm.htm` · COMMON-LISP `lw-common-lisp.htm` · DBG `lw-dbg.htm` · DSPEC `lw-dspec.htm` · EXTERNAL-FORMAT `lw-external-format.htm` · HCL `lw-hcl.htm` · LISPWORKS `lw-lispworks.htm` · LW-JI `lw-lw-ji.htm` · Java classes/methods `lw-java-classes-and-methods.htm` · MP `lw-mp.htm` · PARSERGEN `lw-parsergen.htm` · SERIAL-PORT `lw-serial-port.htm` · SQL `lw-sql.htm` · STREAM `lw-streams.htm` · SYSTEM `lw-sys.htm` · Misc WIN32 symbols `lw-win32-misc.htm` · Windows registry API `lw-win32-registry.htm` · DDE client `lw-win32-dde-client.htm` · DDE server `lw-win32-dde-server.htm` · Dynamic library C functions `lw-c-functions.htm` · Index `lw-index.htm`

## KnowledgeWorks (main focus): `kw-w/`

All documented symbols are external in the **KW** package. Contents: `kw-contents.htm`. Reference entries: `kw-ref.htm` (entries `kw-ref-1.htm` to `kw-ref-63.htm`).

Key pages:
- Forward chaining (syntax, agenda, contexts, conflict resolution, debugging): `kw-rules-1.htm`
- Backward chaining (syntax, interpreter, Edinburgh Prolog translator, debugging): `kw-rules-2.htm`
- Common Lisp interface: `kw-rules-3.htm`
- CLOS objects, named and unnamed: `kw-working-memory-1.htm`. Relational database objects: `kw-working-memory-2.htm`. KW structures: `kw-working-memory-3.htm`
- Programming environment (browsers, tools): `kw-environment.htm`
- Meta rule protocol and user-defined conflict resolution: `kw-advanced-topics-1.htm`
- Optimization (structures, efficient preconditions, profiling, cut, tail recursion): `kw-advanced-topics-2.htm`
- Meta-classes: `kw-advanced-topics-3.htm`. Logical dependencies and truth maintenance: `kw-advanced-topics-4.htm`
- Inferencing states (multiple threads, interleaving): `kw-advanced-topics-5.htm`
- Common Prolog: `kw-prolog.htm`. Converting other systems: `kw-appd.htm`. Implementation notes: `kw-appc.htm`

### Syntax checked against the 8.1 docs

Forward rule:
```lisp
(defrule name :forward [doc-string]
  [:context ctx]        ; default DEFAULT-CONTEXT
  [:priority n]         ; default 10
  condition* --> action*)
```
- Conditions: `(class ?obj slot term ...)`, `(test lisp-expr)`, `(not cond+)`, `(logical cond+)`. `?x` is a variable; a lone `?` is anonymous. A rule with conditions needs at least one object condition. Tests shouldn't rely on `slot-value` or readers: destructure slots into variables instead.
- Actions: `(assert (class ?v slot term ...))` makes a new object if `?v` is unbound, otherwise updates it. `(erase ?v)`, `(context (ctx ...))` pushes contexts onto the agenda, `(return)` pops the current context, `((lisp-fn ...) term*)` calls Lisp, and a backward-chaining goal can also be an action.

Contexts:
```lisp
(defcontext name [:strategy crs]   ; default (priority recency order)
                 [:auto-return t]   ; default t
                 [:meta actions] [:documentation str])
```
- Tactics: `priority recency order specificity lex mea`; a `-` prefix reverses each one (`-priority` and so on). Custom tactics use `deftactic`.
- Redefining a context **clears its rules**. `undefcontext` removes it.

Running: `(infer [:contexts (ctx ...)])`. The first context runs; the rest go on the agenda. Defaults to `(default-context)`. Returns the final cycle number. Also: `reset`, `clear-rules`, `clear-all`, `*cycle*`, `current-cycle`, `start-cycle`, `fire-rule`, `conflict-set`, `instantiation`, `inst-rulename`, `inst-bindings`, `inst-token`, `with-rule-actions`.

Backward rule:
```lisp
(defrule name :backward
  ((name term*) <-- expr*)
  ((name term*) <-- expr*))
```
From Lisp: `(any template goal)` gives the first solution; `(findall template goal)` gives all of them (there is also `findallset`). `(cut)` and `(fail)` are available. Every clause for one name must have the same arity; put all clauses in one `defrule`. The Prolog database is separate from the object base, and forward preconditions can't see it. Edinburgh `.pl` files load. Debugging uses the four-port model.

Objects:
- `def-kb-class` and `def-named-kb-class` take `defclass` syntax and add the `standard-kb-object` or `named-kb-object` mixin. When you use plain `defclass`, include the mixin yourself.
- Create objects with `make-instance` (optionally `:kb-name`). Look them up with `get-kb-object` and `kb-name`. `def-kb-struct` makes faster structures (see Optimization).
- Rule, context, class and structure names must all differ (`eq`). Clashes signal an error by default; `*signal-kb-name-clash*` controls this. An unbound slot reads as `:unbound` in matching.
- Inferencing states: `make-inferencing-state`, `*inferencing-state*`, `find-inferencing-state`, `destroy-inferencing-state`, `list-all-inferencing-states`. Use a separate state for each thread.
- Debugging: `all-debug`, `no-debug`, `*print-verbose*`, and the KW tools in the IDE (`kw-environment.htm`). Start the KW environment with `start-kw`.

## Other Enterprise areas (symbol names checked against the 8.1 docs)

Every symbol named in this section appears in the 8.1 reference indexes. Lambda lists and keyword details were **not** copied here, so look them up before using one. Anything still unverified is marked *(unverified)*.

### Multiprocessing: MP (`lw/lw-multiprocessing-ug.htm`, `lw/lw-mp.htm`)
- Native threads with SMP (the manual says some platforms were non-SMP before 8.0). Lisp threads really run in parallel, so protect shared mutable state.
- Threads: `mp:process-run-function`, `process-join`, `process-kill`, `process-alive-p`, `process-wait`, `process-wait-with-timeout`, `yield`.
- Locks: `mp:make-lock`, `with-lock`, `with-sharing-lock`, `with-exclusive-lock`.
- Mailboxes: `make-mailbox`, `mailbox-send`, `mailbox-read`, `mailbox-peek`.
- Condition variables: `make-condition-variable`, `condition-variable-wait`, `condition-variable-signal`, `condition-variable-broadcast`.
- Semaphores: `make-semaphore`, `semaphore-acquire`, `semaphore-release`. Barriers: `make-barrier`, `barrier-wait`.
- Read before writing threaded code: 19.3 Atomicity and thread-safety `lw-multiprocessing-ug-3.htm` · 19.5 Modifying a hash table with multiprocessing `lw-multiprocessing-ug-5.htm` · 19.12 Native threads and foreign code `lw-multiprocessing-ug-12.htm` · 19.14 Some mistakes to avoid `lw-multiprocessing-ug-14.htm`.

### CAPI (`capi-w/capi.htm`; reference `capi-w/capi-capi-ref.htm`)
- **Thread rule** (4.1 "The correct thread for CAPI operations", `capi-general-considerations-ug-1.htm`): operations on a displayed CAPI element must run in the process that runs its interface. Callbacks already run there. From any other thread, use `capi:execute-with-interface`, `execute-with-interface-if-alive`, `apply-in-pane-process` or `apply-in-pane-process-if-alive` (there are also `apply-in-pane-process-wait-single` and `-wait-multiple`).
- Core: `capi:define-interface`, `define-layout`, `display`, `contain`, `display-message`, `prompt-for-string`, `process-pending-messages`, `top-level-interface`, `interface-display`.
- Windows-specific notes: chapter 19, Host Window System-specific issues (`capi-host-window-system-ug.htm`).

### FLI (`fli/fli.htm`; reference `fli/fli-functions.htm`, types `fli/fli-type-ref.htm`)
- Definitions: `fli:define-foreign-function`, `define-foreign-callable`, `define-foreign-funcallable`, `define-foreign-variable`, `define-c-struct`, `define-c-union`, `define-c-typedef`, `define-foreign-type`, `define-opaque-pointer`.
- Loading DLLs: `fli:register-module`.
- Memory: `allocate-foreign-object`, `free-foreign-object`, `with-dynamic-foreign-objects`, `malloc`, `free`, `alloca`, `with-local-foreign-block`.
- Access: `foreign-slot-value`, `with-foreign-slots`, `dereference`, `foreign-aref`, `make-pointer`, `null-pointer-p`, `size-of`, `align-of`.
- Strings: `with-foreign-string`, `convert-from-foreign-string`, `convert-to-foreign-string`.
- **Calling convention** (4.2, `fli-define-2.htm`): `:calling-convention` takes `:stdcall` or `:cdecl`. On 32-bit Windows the default is `:stdcall` (right for Win32 API calls), so non-Win32 C libraries usually need `:cdecl`. **On 64-bit Windows both values mean the default, so the option does nothing there.**
- C type sizes such as `long` on Win64: check chapter 2 FLI Types / chapter 8 Type Reference *(unverified here)*. Chapter 9 is the Foreign Parser, which converts C headers.

### COM/Automation (Windows only, `com/com.htm`)
- Load the modules first: `(require "com")` before any COM API (1.2, `com-com-using-2.htm`), and `(require "automation")` before any Automation API (3.1.1, `com-automation-using-1.htm`).
- **Package: `COM`** for both COM and Automation. The entry headers for `co-initialize` (`com-com-ref-9.htm`) and `create-object` (`com-automation-ref-8.htm`) both show package `com`. Write `com:create-object`, `com:invoke-dispatch-method` and so on. Example signatures: `com:co-initialize &optional co-init`; `com:create-object &key clsid progid clsctx => interface-ptr`.
- COM names map to Lisp symbols with hyphens at word boundaries (`IUnknown` becomes `i-unknown`), and property methods get `get-`/`put-` prefixes (1.3, `com-com-using-3.htm`). Loading a converted IDL file or type library prints the mapping.
- COM (`com-com-ref.htm`): `co-initialize`, `co-uninitialize`, `create-instance`, `query-interface`, `with-query-interface`, `add-ref`, `release`, `with-temp-interface`, `call-com-interface`, `call-com-object`, `with-com-object`, `define-com-implementation`, `define-com-method`, `midl`, `register-server`, `unregister-server`, `automation-server-main`. (There is **no** `define-com-interface`.)
- Automation client (`com-automation-ref.htm`): `create-object`, `get-active-object`, `invoke-dispatch-method`, `invoke-dispatch-get-property`, `invoke-dispatch-put-property`, the `call-dispatch-*` equivalents, `with-dispatch-interface`, `with-coclass`, `do-collection-items`, `interface-connect`, `interface-disconnect`, `get-error-info`.
- Automation server: `define-automation-component`, `define-automation-collection`, `define-dispinterface-method`, `standard-i-dispatch`, `register-active-object`, `revoke-active-object`, `create-instance-with-events`.

### Common SQL (`lw/lw-sql-ug.htm`, reference `lw/lw-sql.htm`)
- Backends with their own sections in 8.1: **ODBC** (23.12), **MySQL** (23.9), **Oracle** (23.10, plus the LOB interface in 23.11), **SQLite** (23.13). PostgreSQL has no section of its own; use it through ODBC *(unverified)*.
- Setup and connections: `sql:initialize-database-type`, `connect`, `disconnect`, `*connect-if-exists*`.
- Functional interface: `select`, `query`, `do-query`, `execute-command`, `insert-records`, `update-records`, `delete-records`, `with-transaction`.
- Object-oriented interface: `def-view-class`, `create-view-from-class`, `update-instance-from-records`, `delete-instance-records`.
- `[...]` symbolic syntax: `enable-sql-reader-syntax`, `locally-enable-sql-reader-syntax` (23.5, `lw-sql-ug-5.htm`). KnowledgeWorks relational database objects use this layer.

### Sockets and SSL: COMM (`lw/lw-comm-ug.htm`, reference `lw/lw-comm.htm`)
- TCP: `comm:open-tcp-stream`, `start-up-server`, `start-up-server-and-mp`, `socket-stream`, `with-noticed-socket-stream`. Asynchronous I/O: `async-io-state` (25.8).
- SSL (25.9, `lw-comm-ug-9.htm`): OpenSSL on Windows. The 64-bit build loads `libssl-1_1-x64.dll` and `libcrypto-1_1-x64.dll` by default (the 32-bit build uses `libssl-1_1.dll`/`libcrypto-1_1.dll`). The default matches the slproweb.com Win32 OpenSSL builds. If the DLLs aren't found, call `comm:set-ssl-library-path` or pass a library path to `ensure-ssl`. Windows has no native (non-OpenSSL) SSL implementation; Apple's is macOS/iOS only.
- Helpers: `attach-ssl`, `create-ssl-socket-stream`, `create-ssl-client-context`, `create-ssl-server-context`, `make-ssl-ctx`, `set-ssl-ctx-options`, `destroy-ssl-ctx`.
- Signatures: `comm:ensure-ssl &key library-path already-done implementation`; `comm:set-ssl-library-path library-path`, where the path is a string or list of strings loaded in order (`:openssl` implementation only).
- **OpenSSL 3.x: not documented for 8.1.** The 8.1 docs name only the 1.1 DLLs. Sections 25.9 and 25.11, the `ensure-ssl` and `set-ssl-library-path` entries, and the 8.1 Release Notes (platform support, other changes) say nothing about OpenSSL 3. Mechanically you can point `set-ssl-library-path` at `libssl-3-x64.dll`/`libcrypto-3-x64.dll`, but whether that works is untested here. Before relying on it, test it or ask LispWorks support. Don't call OpenSSL 3 supported.
- If you write your own FLI definitions for OpenSSL functions on Windows, use `:calling-convention :cdecl` (25.11, `lw-comm-ug-11.htm`). This matters on 32-bit; on 64-bit the option does nothing.

### Delivery (`deliv/deliv.htm`)
- From the manual's example (2.2, `deliv-quick-ex-2.htm`): a `deliver.lisp` script does `(in-package "CL-USER")`, `(load-all-patches)`, loads the app, then calls `(deliver 'main-fn "path" level :interface :capi)`. `deliver` is called unqualified from CL-USER. Run it on Windows with:
  `lispworks-8-1-0-x64-windows.exe -build deliver.lisp`
- Levels: an integer **0 to 5**. Level 5 shrinks the most. Start at 0, and pass only `:interface :capi` and/or `:multiprocessing t` until delivery works (chapter 5, `deliv-keywords.htm`).
- Windows (chapter 7, `deliv-windows.htm`):
  - To get a GUI app without a console window, deliver with `:console :input`. Without a console, `*terminal-io*` output isn't visible, so log to a file (`dbg:log-bug-form` for errors).
  - `:manifest-file` replaces the embedded manifest (or pass `:no-common-controls-6`). A custom manifest must keep the `Microsoft.VC80.CRT` dependency. Reference manifests are in `lib/8-1-0-0/config/`.
  - `:editor-style` picks Emacs or Windows keys for `capi:editor-pane`.
  - Runtime needs `msvcr80.dll` (included with Vista and later).
  - DLL and ActiveX (`.ocx`) delivery: give the file argument a `.dll`/`.ocx` name.
  - Windows services: see `(example-edit-file "delivery/ntservice/README.txt")`.
- Keep options (what tree-shaking removes): see the alphabetical keyword list in 5.2. Earlier drafts guessed at names like `:keep-symbols`; they were **not** confirmed. Also read 3 Writing Code Suitable for Delivery and 11 Troubleshooting.
- Examples ship under `lib/8-1-0-0/examples/`. Open one with `example-edit-file` or compile it with `example-compile-file`.

### Other areas: entry points
- **LispWorks as a DLL** (`lw-dynamic-library-ug.htm`, C functions `lw-c-functions.htm`).
- **Java interface** (LW-JI: `lw-java-ug.htm`, `lw-lw-ji.htm`).
- **Parser generator**: `parsergen:defparser` (`lw-parser-generator-ug.htm`).
- **Defsystem/ASDF**: `defsystem`, `compile-system`, `load-system` in the LISPWORKS package (`lw-common-defsystem-ug.htm`).
- **Advice**: `defadvice` (`lw-advice-ug.htm`).
- **Utilities** in the LISPWORKS package: `when-let`, `with-unique-names`, `*handle-warn-on-redefinition*`, `load-all-patches`.
- **CORBA** (`corba/`), **DDE** (`lw-dde-ug.htm`, client and server reference chapters), **Windows registry** (`lw-win32-registry.htm`), **serial port** (`lw-serial-port.htm`), **user-defined streams** (`lw-streams-ug.htm`), **dspecs**, **code coverage**, **profiler**, **CLIM 2.0** (`clim/`).
- **IDE and Editor**: use the Windows editions (`ide-w/`, `editor-w/`). Delivered editor panes take their key style from `:editor-style`.

## How to answer

- Write LispWorks-idiomatic code and use package-qualified symbols (`mp:`, `capi:`, `fli:`, `comm:`, `sql:`, `kw:`, `com:`) unless the code is in a package that uses them.
- Link the specific manual page you relied on.
- When something is version- or platform-sensitive (delivery, FLI types, SSL, ODBC), say so and point to the 8.1 Release Notes (`rnig/rnig.htm`).