# Signature blocks

Find the signatures that a Markdown page documents, as the reference pages of
Gerbil write them, and the lines of a module that define those names. A block
whose fence says `scheme` and `def`, ```` ```scheme def ````, has the signatures
of the section that it is in.

The names that a block documents are the heads of its forms: the name that a
definition form such as `def`, `defstruct` or `defrule` defines, the head of
any other form, and a line that is only a name. A Markdown parser keeps only
the language of a fence, so these read the lines of the page.

The Gerbil documentation site links each signature block to its definitions
with these, and the index of `@doc` (`:std/interactive`) finds the sections
that document a name.

```scheme
(import :std/text/markup/md/defs)
```

## Exports

| Binding | Description |
| --- | --- |
| [`md-def-info?`](#md-def-info) | Whether the info of a fence is that of a signature block. |
| [`md-fence`](#md-fence) | The fence of a line. |
| [`md-heading-topic`](#md-heading-topic) | The first word of a heading. |
| [`md-line-kinds`](#md-line-kinds) | Each line of a page as a heading, a fence or text. |
| [`md-scheme-info?`](#md-scheme-info) | Whether the info of a fence is that of a block of Scheme. |
| [`md-signature-blocks`](#md-signature-blocks) | The signature blocks of a page and their names. |
| [`md-signature-names`](#md-signature-names) | The names that a signature block documents. |
| [`scheme-definition-line`](#scheme-definition-line) | The line of a module that defines a name. |

See also [Markdown](../md.md).

## Reference

### Procedures

#### md-def-info?

```scheme def
(def (md-def-info? (info : :string))
  => :boolean)
```

Whether `info`, the info of a fence, is that of a signature block: one of its
words is `def`.

#### md-fence

```scheme def
(def (md-fence (line : :string))
  => (Maybe List))
```

The fence of `line`, as the list of its character (`` ` `` or `~`), the number
of them, and its info without the spaces around it; `#f` when it is not a fence.

#### md-heading-topic

```scheme def
(def (md-heading-topic (line   : :string)
                       (level  : :fixnum))
  => :string)
```

The topic of `line`, a heading of `level`: its first word, up to a space or a
parenthesis. A section about a binding has its name there.

#### md-line-kinds

```scheme def
(def (md-line-kinds (lines : List))
  => List)
```

The kind of each of `lines`: `(heading . level)`, `(open . info)` for the fence
that opens a block, `close` for the one that closes it, or `text`, which the
lines in a block are too.

#### md-scheme-info?

```scheme def
(def (md-scheme-info? (info : :string))
  => :boolean)
```

Whether `info`, the info of a fence, is that of a block of Scheme: its first
word is `scheme`.

#### md-signature-blocks

```scheme def
(def (md-signature-blocks (page : :string))
  => List)
```

The signature blocks of `page`, the Markdown text of a page, from the last to
the first, each as `(text . names)`: the text of the block, each line ending
with a newline, as a Markdown parser gives the text of a code block, and the
names that it documents (`md-signature-names`), with the topic of the heading
above it.

::: tip Examples:
```scheme
> (md-signature-blocks "## format\n\n```scheme def\n(def (format fmt . args))\nprintf\n```\n")
(("(def (format fmt . args))\nprintf\n" "format" "printf"))
```
:::

#### md-signature-names

```scheme def
(def (md-signature-names (text  : :string)
                         (topic : :string))
  => List)
```

The names that the signature block `text` documents, in their order and each
once: of each line that starts with a form, its head, or the name that a
definition form defines; and the lines that are a bare name. A form whose head
is `topic`, the topic of the heading of the section, is the definer itself, so
its head is the name. A block of examples, whose text starts with `>`, has none.

::: tip Examples:
```scheme
> (md-signature-names "(def {T} (f (x : T)))\n(defstruct point (x y))\nbare-name\n" "f")
("f" "point" "bare-name")
```
:::

#### scheme-definition-line

```scheme def
(def (scheme-definition-line (lines : List)
                             (name  : :string))
  => (Maybe :fixnum))
```

The number, from 1, of the first of `lines`, the lines of the source of a
module, where a definition form defines `name`, or `#f`.

::: tip Examples:
```scheme
> (scheme-definition-line ["(import :std/format)" "" "(def (greet name)" "  name)"] "greet")
3
```
:::
