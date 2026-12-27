# Markup languages

Choose a document parser to render formatted prose, or work with XML
and HTML nodes when the input is already a tree of elements and attributes.

For example, an indexer can collect headings from Markdown and Djot with one
tree walk. An HTML rewriter can instead work directly with the element names
and attributes in the parsed HTML tree.

## Documents

[Markdown](markup/md.md), [Djot](markup/djot.md) and [Texinfo](markup/txi.md)
share a [document model and renderer](markup/base.md). Each parser
builds its own subclasses of the common node types. A traversal over
paragraphs or headings can therefore work across languages.

```scheme
(import :std/text/markup/md :std/text/markup/base/render)
(markup->html (string->md "Hello *world*."))   ; => "<p>Hello <em>world</em>.</p>\n"
```

`string->md` defaults to the `gerbil-docs` dialect. Supply
`dialect: commonmark` or `dialect: gfm` to select other Markdown
conventions. The [Gambit Reference](../../gambit.md) uses the Texinfo
parser to turn sections of the host manual into reference pages.
[Syntax highlighting](markup/highlight.md) gives the HTML of a code block, with
its tokens in classes, for a page that doesn't run JavaScript.

## Elements and attributes

- [XML](markup/xml.md) defines immutable nodes, namespaces and a reader and writer.
- [HTML](markup/html.md) shares the XML node types and adds HTML parsing and serialization rules.
- [Template Attribute Language](markup/tal.md) expands templates using typed HTML nodes.
- [SXML](markup/sxml.md) describes the deprecated list representation for existing applications.
