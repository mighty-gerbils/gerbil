# Syntax highlighting

Turn the text of a code block into HTML with its tokens in classes, at build
time, so that a static page shows highlighted code without JavaScript. The
Gerbil documentation site highlights its examples with it.

```scheme
(import :std/text/markup/highlight)
```

## Exports

| Binding | Description |
| --- | --- |
| [`highlight-code`](#highlight-code) | The HTML of a code block in a language, with its tokens in classes. |

## Reference

### Procedures

#### highlight-code

```scheme def
(def (highlight-code (language : (Maybe :string))
                     (text     : :string))
  => (Maybe :string))
```

The HTML of `text` as a code block in `language`: a
`<pre><code class="language-…">` element, with a span for each token that has a
class, or `#f` when the language is not one it knows. A block without a language
(`#f`) is Scheme when it starts like Scheme, with `(`, `[`, `;` or `> `. A final
newline of `text` is dropped.

| Language | Names |
| --- | --- |
| Scheme | `scheme`, `gerbil`, `lisp`, `elisp`, `scm`, `ss`, `racket`, `clojure` |
| Shell | `shell`, `sh`, `bash`, `console`, `zsh` |
| JavaScript and TypeScript | `js`, `javascript`, `mjs`, `ts`, `typescript` |
| C | `c`, `h`, `cpp`, `c++` |
| JSON | `json` |
| Haskell | `haskell`, `hs` |

Scheme gets its comments, strings and characters, numbers, constants such as
`#t`, keywords (`name:`), types and module paths (`:std/format`), the special
forms and the defining forms at the head of a list, the name that a `def...`
form defines, and `=>`. A block with a line that starts with `> ` is a REPL
transcript: the input after the prompts is Scheme, with the lines that continue
it with two spaces, and the other lines are results. Shell gets its `$ `
prompts, comments and strings; in a block with prompts, the lines that are not
commands, or the continuation of one after a `\`, are output. The other
languages get their comments, strings, keywords, constants and numbers, with the
keys of JSON and JavaScript objects and the preprocessor directives of C.

Each class is `hl-` and the kind of the token:

| Class | Token |
| --- | --- |
| `hl-comment` | a comment |
| `hl-string` | a string or a character |
| `hl-number` | a number |
| `hl-const` | a constant, such as `#t` or `null` |
| `hl-kw` | a keyword, or a key of a JSON object |
| `hl-type` | a type or a module path |
| `hl-special` | a special form, a language keyword or a directive |
| `hl-def` | the name that a definition defines |
| `hl-paren` | a parenthesis, bracket or brace |
| `hl-quote` | a quote, quasiquote or unquote |
| `hl-prompt` | a prompt |
| `hl-out` | output, in a transcript or a shell session |

The colours are the page's: the Gerbil site's are in `doc/highlight.css`.

::: tip Examples:
```scheme
> (highlight-code "scheme" "(def x 1)")
"<pre><code class=\"language-scheme\"><span class=\"hl-paren\">(</span><span class=\"hl-special\">def</span> <span class=\"hl-def\">x</span> <span class=\"hl-number\">1</span><span class=\"hl-paren\">)</span>\n</code></pre>\n"
> (highlight-code "mermaid" "graph TD")
#f
```
:::
