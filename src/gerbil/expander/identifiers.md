# Identifiers and bindings

Two identifiers can print alike and refer to different bindings. Two
different spellings can refer to the same binding through an alias.
Select the comparison according to the question the macro is asking.

Consider a macro with an `else` clause and several named parameters.
Recognizing `else` asks what a reference means. Detecting a duplicate
parameter asks which names would bind the same identifier.

## Equality

| Operation | Question |
| --- | --- |
| `(identifier? x)` | Is this syntax an identifier? |
| `(identifier-list? xs)` | Does this form contain a list of identifiers? |
| `(free-identifier=? a b)` | Do the references resolve to the same binding? If both are unbound, do the symbols agree? |
| `(bound-identifier=? a b)` | Would these names conflict as binders, taking context and marks into account? |
| `(stx-eq? a b)` | Are the exposed values identical, regardless of binding? |

Use `free-identifier=?` for a keyword literal in a macro and
`bound-identifier=?` to reject duplicate formal parameters.
`(check-duplicate-identifiers ids where)` reports a syntax error at the
given form, defaulting to `ids`. `underscore?` and `ellipsis?` test the
pattern markers recognized by the expander.

## Creating identifiers

`(stx-identifier template part ...)` concatenates name components and
uses the template's context and source. `(genident)` produces a fresh
identifier. Its optional arguments provide a name hint and a source.
`(gentemps names)` generates one fresh identifier per input.

```scheme
(import :gerbil/expander)
(def n (quote-syntax Packet))
(syntax->datum (stx-identifier n n "-length")) ; Packet-length
(bound-identifier=? (genident 'x) (genident 'x)) ; #f
```

A definition with a name from `genident` or `syntax-local-temp` gets the
same runtime name in every compilation, and so does one whose name
`stx-identifier` made from such a name. Pass the identifier or its symbol to
`stx-identifier`, not a string of it. The name would differ between
compilations if it were put together from a string or with `make-symbol`,
and a module that imports the source by path would not find it.
Generated names look like `$%x821`. Don't write such a name yourself: with the
exact spelling of a name that was generated earlier in the same process, it is
the same symbol, and its definition gets a generated runtime name as well. A
module that imports the source by path, compiled in another process, may then
look up the wrong runtime name.
Other names with `$%` in them are safe.

`syntax-local-temp` constructs a temporary from a symbol.
`syntax-local-introduce` applies the current introduction mark, if
present. `syntax-local-unwrap` removes the current expansion wrapping
and `syntax-local-rewrap` reapplies it. Most transformers can let
`syntax-case` handle these operations.

## Resolving a reference

`(resolve-identifier id phase context)` defaults to the current phase
and context. It follows imports and aliases to the final binding and
returns `#f` for an unbound name. `core-resolve-identifier` exposes the
intermediate binding. A sealed terminal reference can already contain
its binding. Do not cache resolution by symbol alone.

```scheme
(import :gerbil/expander)
(binding-id (resolve-identifier (quote-syntax +))) ; +
```

`core-identifier-key` returns the name key used by the expander,
including a mark when necessary. `(core-identifier=? id expected)`
compares the resolved binding ID, or the symbol if unbound, with one
symbol or a list of candidate symbols.

| Binding | Use |
| --- | --- |
| `binding?`, `binding-id` | Identify a binding and retrieve its internal ID |
| `runtime-binding?` | Inspect runtime variables and procedures |
| `top-binding?`, `module-binding?`, `extern-binding?` | Distinguish top-level, module and external storage |
| `syntax-binding?`, `syntax-binding-e` | Retrieve the syntax value |
| `alias-binding?`, `alias-binding-e` | Follow an alias to its target identifier |
| `import-binding?`, `import-binding-e` | Follow an import to its source binding |

`syntax-local-e` retrieves the syntax value associated with an identifier.
`syntax-local-value` also unwraps the expander to return its payload.
Both accept an optional failure procedure called with the input syntax,
for example `(syntax-local-value id false)` when probing a declaration.

`binding-properties`, `runtime-binding-type`, `runtime-binding-macro` and
`runtime-binding-mutable?` expose facts used by expansion and compilation.
The corresponding installation operations `binding-properties-set!`,
`runtime-binding-type-set!` and `runtime-binding-macro-set!` are for the
code defining the binding. Modifying another module's metadata locally
can leave separately compiled clients with different assumptions.
