# Document passes

A parser can build the block tree before it knows the targets of every
reference. These passes collect definitions, resolve references and organize
headings into sections.

A link in the opening paragraph may name a definition at the end of the file.
Collecting definitions across the document gives the renderer access to both,
regardless of their order in the source.

```scheme
(import :std/text/markup/base/document)
```

## Exports

| Binding | Description |
| --- | --- |
| [`check-document-nesting!`](#check-document-nesting) | Raise `MarkupResourceError` if the combined nesting exceeds the limit. |
| [`collect-definitions!`](#collect-definitions) | Collect reference and footnote definitions and remove them from visible content. |
| [`document-headings`](#document-headings) | List the headings of a document with their levels, IDs and text. |
| [`finalize-headings!`](#finalize-headings) | Assign missing heading IDs and register implicit references. |
| [`rewrite-destinations!`](#rewrite-destinations) | Replace the destination of each link, image and reference definition. |
| [`sectionize!`](#sectionize) | Group top-level headings and their following blocks into nested sections. |

See also [Markup: the base](../base.md).

## Reference

### Procedures

#### check-document-nesting!

```scheme def
(def (check-document-nesting! (nodes : List)
                              (depth : :fixnum))
  => :void)
```

Check the combined nesting of block and inline containers and raise
`MarkupResourceError` when the document exceeds the limit.

#### collect-definitions!

```scheme def
(def (collect-definitions! (document : markup-document))
  => :void)
```

Move reference and footnote definitions out of visible content into the document's
ordered lookup lists, including definitions nested in other blocks.

#### document-headings

```scheme def
(def (document-headings (document : markup-document))
  => List)
```

The headings of `document` in order, each as a list of its level, its ID and its
text. A heading that `sectionize!` put in a section has the ID of the section, and
a heading without an ID has `#f`. A site can make the table of contents of a page
with these, and its title from the first.

::: tip Examples:
```scheme
> (import :std/text/markup/md)
> (document-headings (string->md "# Intro

Text.

## Use {#use}
"))
((1 "intro" "Intro") (2 "use" "Use"))
```
:::

#### finalize-headings!

```scheme def
(def (finalize-headings! (document       : markup-document)
                         (make-reference : :procedure)
                         (heading-id     : :procedure))
  => :void)
```

Assign unique identifiers to headings that lack them and add implicit references
from heading text to those identifiers.

#### rewrite-destinations!

```scheme def
(def (rewrite-destinations! (document : markup-document)
                            (rewrite  : :procedure))
  => :void)
```

Replace the destination of each link and image of `document` that has one, and of
each of its reference definitions, with `(rewrite destination)`, a string. This
includes those in footnotes, but not the implicit references to headings. A site
can turn the links between its Markdown sources into links between its pages.

::: tip Examples:
```scheme
> (import :std/text/markup/md)
> (def doc (string->md "See [b](b.md) and [c].\n\n[c]: c.md\n"))
> (rewrite-destinations! doc (lambda (url) (string-append (substring url 0 (- (string-length url) 3)) ".html")))
> (md->html doc)
"<p>See <a href=\"b.html\">b</a> and <a href=\"c.html\">c</a>.</p>\n"
```
:::

#### sectionize!

```scheme def
(def (sectionize! (document     : markup-document)
                  (make-section : :procedure))
  => :void)
```

Group top-level headings and their following blocks into nested sections. A
heading at the same or a higher level ends the current section.
