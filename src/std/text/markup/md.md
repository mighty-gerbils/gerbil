# Markdown

## Overview

Parse Markdown into a document, inspect or transform its nodes, then
render it as HTML. The parser shares the [markup tree and rendering
protocol](base.md) with Djot and Texinfo.

The Gerbil documentation site uses the `gerbil-docs` dialect. It builds
navigation from the headings and renders the page from the same document, so
links and headings agree on their identifiers. Its reference pages document
bindings in [signature blocks](md/defs.md).

```scheme
(import :std/text/markup/md)
```

### Parsing and rendering

```scheme
(def doc (string->md "Hello *world*." dialect: commonmark))
(md-document? doc)  ; => #t
(md->html doc)      ; => "<p>Hello <em>world</em>.</p>\n"
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`md-dialect`](#md-dialect) | Select Markdown extensions and heading ID rules. |
| [`md-document` and Markdown nodes](#md-document) | Construct and inspect document trees. |
| [`commonmark`, `gerbil-docs`, `gfm`, `markdown-extra`, `obsidian`, `pandoc`, `vuepress`](base.md#markdown-and-its-dialects) | Choose a preset. |
| [`md->html`](#md-html) | Render a document to a string. |
| [`md->html-fragment`](#md-html-fragment) | Return the HTML fragment as a list. |
| [`md-front-matter-ref`](#md-front-matter-ref) | Look up a key in the front matter of a document. |
| [`new-md-dialect`](#new-md-dialect) | Derive a dialect from a preset. |
| [`read-md`](#read-md) | Read and parse UTF-8 input. |
| [`string->md`](#string-md) | Parse Markdown text. |

## Reference

### Types and templates

#### md-dialect

```scheme def
(defstruct md-dialect
  ((tables?             : :boolean)   ; | a | b |, of GitHub
   (task-lists?         : :boolean)   ; - [x] done
   (strikethrough?      : :boolean)   ; ~~gone~~
   (autolinks?          : :boolean)   ; https://cons.io and www.cons.io, without < >
   (footnotes?          : :boolean)   ; [^note] and [^note]: text
   (containers?         : :boolean)   ; ::: tip Title ... :::, of VuePress and Pandoc
   (front-matter?       : :boolean)   ; YAML between --- lines at the start
   (raw-html?           : :boolean)   ; HTML blocks and tags, as they are
   (heading-attributes? : :boolean)   ; # Title {#id .class}
   (definition-lists?   : :boolean)   ; Term, then : definition
   (math?               : :boolean)   ; $x$ and $$x$$
   (superscript?        : :boolean)   ; x^2^
   (subscript?          : :boolean)   ; H~2~O
   (mark?               : :boolean)   ; ==marked==
   (wiki-links?         : :boolean)   ; [[Page]] and [[Page|text]]
   (smart-punctuation?  : :boolean)   ; "quotes", -- and ---, ...
   (sections?           : :boolean)   ; a section for each heading and what follows it
   (heading-ids         :? :symbol))
  final: #t)
```

A dialect specifies how the parser interprets extensions such as tables,
task lists and footnotes. The default, `gerbil-docs`, extends `vuepress`
with heading attributes and sections. Use `commonmark` for the base
language or `gfm` for GitHub Flavored Markdown.

#### md-document

```scheme def
(defstruct (md-document markup-document)
  ((front-matter :? :string))
  final: #t)
```

The root of a Markdown tree. Use the shared [markup
predicates and accessors](base.md#the-hierarchy) to walk the tree and
the Markdown constructors to add nodes. The [node definitions](md/ast.md)
list the concrete classes and re-export the common node API.

### Procedures

#### md->html

```scheme def
(def (md->html (document : md-document))
  => :string)
```

`md->html` renders the document as HTML.

#### md->html-fragment

```scheme def
(def (md->html-fragment (document : md-document))
  => List)
```

`md->html-fragment` returns the fragment produced
by the [markup renderer](base.md#the-renderer) before serialization.

#### md-front-matter-ref

```scheme def
(def (md-front-matter-ref (document : md-document)
                          (key      : :string))
  => (Maybe :string))
```

The value of `key` in the front matter of `document`, from the first line that
starts with `key` and a colon: the rest of the line, without the spaces around
it, and without the quotes around it if it is quoted; or `#f` when there is no
such line. It reads one line, not YAML: a value on more lines is not read.

::: tip Examples:
```scheme
> (md-front-matter-ref (string->md "---\ntitle: \"A page\"\n---\n# Intro\n") "title")
"A page"
```
:::

#### new-md-dialect

```scheme def
(def (new-md-dialect base: (base #f)
                     tables?: (tables? (void))
                     task-lists?: (task-lists? (void))
                     strikethrough?: (strikethrough? (void))
                     autolinks?: (autolinks? (void))
                     footnotes?: (footnotes? (void))
                     containers?: (containers? (void))
                     front-matter?: (front-matter? (void))
                     raw-html?: (raw-html? (void))
                     heading-attributes?: (heading-attributes? (void))
                     definition-lists?: (definition-lists? (void))
                     math?: (math? (void))
                     superscript?: (superscript? (void))
                     subscript?: (subscript? (void))
                     mark?: (mark? (void))
                     wiki-links?: (wiki-links? (void))
                     smart-punctuation?: (smart-punctuation? (void))
                     sections?: (sections? (void))
                     heading-ids: (heading-ids (void))))
```

`(new-md-dialect base: preset …)` inherits unspecified options from
`preset`, which defaults to `commonmark`. For example,
`(new-md-dialect base: gfm footnotes?: #f)` disables footnotes while
keeping the other GFM options. See the [dialect definitions](md/dialect.md)
for the complete set of keywords.

#### read-md

```scheme def
(def (read-md (input : :t)
              dialect: (dialect : md-dialect := gerbil-docs))
  => md-document)
```

`read-md` accepts an input
supported by [`with-buffered-reader`](../../io.md#call-with-buffered-reader).
It reads all the input and decodes it as UTF-8 before parsing.

#### string->md

```scheme def
(def (string->md (input : :string)
                 dialect: (dialect : md-dialect := gerbil-docs))
  => md-document)
```

`string->md` parses a string.
Both entry points default to `gerbil-docs`.
