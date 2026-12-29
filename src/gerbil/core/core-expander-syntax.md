# Core expander syntax

The root context `:<root>` supplies the forms from which the Gerbil
prelude is built. A program usually uses their surface spellings. In a
fully expanded tree the expander uses heads such as `%#lambda` and
`%#call`. The [macro index](macros.md) covers the layer built on top.

When reading an expansion, start with the outer form. A `%#let-values`
introduces bindings, while a `%#call` applies a procedure. Several different
surface forms can lead to the same core expression.

## Sequences and declarations

### begin

`(begin form ...)` splices forms into a definition context. In an
expression it sequences evaluation, returning the results of the last
expression. In contrast, procedure operand evaluation order is unspecified.

### begin-syntax

`(begin-syntax form ...)` shifts the body one phase up. Definitions
there are available to subsequent transformers. To provide these helpers
to another module, use a corresponding phase on the export.

### begin-foreign

`(begin-foreign form ...)` embeds forms for the underlying backend.
Ordinary Gerbil expansion does not establish contracts for references
made inside it. Keep target-specific declarations and calls in the
corresponding `cond-expand` branch. See the [FFI guide](../../guide/ffi.md).

### begin-annotation

`(begin-annotation annotation expr)` associates an annotation with an
expression. For example, the contract prelude records type information
for a verifier to consume. A backend can ignore an annotation it doesn't
handle. Use a documented source declaration for checks that must run.

### declare

```scheme
(declare declaration ...)
```

A declaration gives the compiler instructions about the surrounding
code. Use a top-level declaration for a module or place a declaration
at the start of a procedure body for a local policy. Gerbil consumes
`pragma` clauses and passes the other declarations to Gambit. Both kinds
of clause can appear in the same `declare` form.

#### Warning pragmas

```scheme
(declare (pragma -Werror -Wno-traversal))
```

This module treats enabled warnings as errors and suppresses warnings
about repeated contract traversals. A pragma accepts one or more options.
Use the same group names as on the [gxc command line](../../tools/gxc.md#warning-pragmas).

| Option | Effect |
| --- | --- |
| `-Wgroup` | Enable a group, for example `-Wconstructor`. |
| `-Wno-group` | Silence that group. Other warnings keep their severity. |
| `-Werror` | Treat enabled warnings as compilation errors. |
| `-Wno-error` | Report enabled warnings without failing compilation. |

The initial settings come from the command line. A module pragma
overrides those settings throughout the module. A declaration inside a
body applies within that body. The last setting for each option wins
within a scope. An unknown option is an error. Set `-Wfixpoint` and
`-Winference` at module scope because inference can span definitions.

Prefer the narrowest scope that explains the exception. For example,
when an imported helper initializes a slot, see
[constructor analysis](objects.md#constructor-analysis) for how to
silence `-Wconstructor` on just that method. Pragmas change diagnostics.
They neither remove runtime checks nor waive a proven type error.

### include

`(include "file")` reads forms relative to the source and expands them
in the current context. An included file shares its surrounding scope.
A separately imported module has its own.

## Module forms

### module

`(module Name body ...)` defines a nested module. Use `(import Name)`
to make its exports local. A file module gets its identity from its
path and package declarations. See [module organization](../../guide/module-system.md)
for files, nested modules and package metadata.

### import and export

`(import spec ...)` introduces bindings. A string names a source path
relative to the importing file. An identifier can name a nested module,
an absolute library such as `:std/iter` or a relative library such as
`./helper`. `(export spec ...)` chooses the public bindings of a module.

| Specification | Context | Meaning |
| --- | --- | --- |
| `(begin: spec ...)` | Both | Group specifications |
| `(phi: n spec ...)` | Both | Shift each specification by `n` phases |
| `(runtime: path)` | Import | Record a runtime dependency without bringing in names |
| `(spec: path phi name source-phi source-name)` | Import | Specify the local and source names and phases explicitly |
| `id` | Export | Publish a binding under its own name |
| `#t` | Export | Publish all definitions at this phase |
| `(rename: id name)` | Export | Publish under a different name |
| `(import: path ...)` | Export | Re-export imported bindings from the named modules |
| `(spec: phi id name)` | Export | Publish under an explicit phase and name |

[Import and export macros](modules.md) add filters, prefixes, groups
and operations on type declarations.

### provide and cond-expand

`(provide feature ...)` binds feature identifiers. `(cond-expand
(feature body ...) ... (else body ...))` expands the first matching
body. Only that body is expanded. It can supply definitions or an
expression. A feature can name a provided feature or a module, combine
tests with `and`, `or` and `not`, test bindings with `(defined id ...)`
or use a comma-prefixed expression evaluated at expansion time. Use an
explicit fallback for an unsupported [target](transformers.md).

A fresh expander root binds one runtime feature according to
`current-compilation-target`. The C and JavaScript targets bind
`gerbil-gambit`. A `native` root for the Gernel bootstrap binds
`gerbil-gernel`. Changing the parameter later leaves existing roots
alone, so the REPL keeps the feature it started with. Use
`(gerbil-system)` to identify the runtime executing your code.
The `gxc` driver currently accepts only `C` and `js`.

## Bindings

### define-values and define-runtime

`(define-values (id ...) expr)` defines names for the results of one
producer. It is the primitive behind `defvalues` and ordinary value
definitions. `(define-runtime id external-id properties ...)` records
a runtime binding and its metadata. It occurs in generated module
interfaces where the implementation already exists.

### define-syntax and define-alias

`(define-syntax id expr)` evaluates the transformer expression one phase
up and installs it at the current phase. `(define-alias id target)`
makes `id` resolve to the target binding. The prelude also calls this
form `defalias`. An alias can preserve syntactic behavior that copying
the value of a variable would lose.

### extern

`(extern id ... (local external) ...)` declares preexisting runtime
names. `namespace:` can supply a namespace or `#f` for unqualified
symbols. An extern declaration does not load an implementation or
supply an inferred procedure signature. Assigning to an extern binding
is an expansion error.

### let-syntax and letrec-syntax

`(let-syntax ((id transformer) ...) body ...)` introduces local syntax.
`letrec-syntax` also makes the local syntax bindings available for
recursive references between transformers. The transformers execute at
the next phase.

## Expressions

### lambda% and case-lambda

`(lambda% formals body ...)` constructs a procedure with simple required
and rest formals. `(case-lambda (formals body ...) ...)` dispatches on
arity. The prelude adds optional arguments, keywords and contracts in
its [procedure forms](definitions.md).

### let-values, letrec-values and letrec*-values

`(let-values (((id ...) producer) ...) body ...)` binds multiple results
per producer. The producers use the outer scope. `letrec-values` places
all names in scope for the producers. `letrec*-values` additionally
initializes each group before evaluating the next one.

### if

`(if test consequent alternative)` evaluates one branch. `#f` selects
the alternative. The two-operand form yields an unspecified result
when the test fails. Both branches inherit tail position.

### quote and quote-syntax

`(quote datum)` produces literal data. `(quote-syntax form)` preserves
the lexical context of identifiers for later expansion. Compare this
with the pattern substitution performed by [syntax](transformers.md).

## Expander hooks

An ordinary application goes through `%%app` and an identifier reference
through `%%ref`. `%%begin-module` receives the module body. Their default
targets are `%#call`, `%#ref` and `%#begin-module`. The prelude uses
these hooks to handle [typed access](expansion.md).

The root also reserves `_`, `...`, `else`, `=>`, `unquote`,
`unquote-splicing`, `unsyntax` and `unsyntax-splicing`. Their
interpretation belongs to the form containing them.
