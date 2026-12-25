# String Templates

Substitute keyword arguments into a template read at run time. For example,
`${name}` takes its text from the `name:` argument. Return the result as a
string or write it directly to a port or buffered writer.

A template stored in a configuration file can change without recompiling the
application. The program supplies the named values when it renders the text.

```scheme
(import :std/text/template)
```

## Migration notes

Replace `(apply-template template args ...)` from `:std/misc/template`
with `(write-template #f template args ...)` to return a string.
For output, the destination now comes first. Use
`(write-template port template args ...)` or pass `#t` for the
current output port.

## Exports

| Binding | Purpose |
| --- | --- |
| [`write-template`](#write-template) | Substitute named values and emit the result. |

## Reference

### Procedures

#### write-template

```scheme def
(def (write-template writer
                     (template : :string) . args)
  => :t)
```

- `writer` — #f | #t | output port | BufferedWriter
- `key` — keyword naming a template variable

Writes *template* to *writer*, replacing each `${name}` with the value given
for the keyword `name:`. If a keyword is given more than once, the last value
wins. Values must be strings.

A backslash escapes the next character: `\$` writes a literal `$`, so `\${x}`
writes `${x}`. A `$` that is not followed by `{` is written as is.

*writer* follows the convention of `:std/io` buffered writers: `#f` returns
the result as a string, `#t` writes to `(current-output-port)`, and a port or
`BufferedWriter` is written to directly.

An undefined variable, an unterminated `${`, or a trailing `\` raise an error.

::: tip Examples:
```scheme
> (write-template #f "The quick ${color} fox jumped over the lazy ${adversary}"
                  color: "brown" adversary: "dog")
"The quick brown fox jumped over the lazy dog"
> (write-template #t "${a}+${a}\n" a: "1")
1+1
> (write-template #f "\\${x} costs $5" x: "y")
"${x} costs $5"
> (write-template #f "${y}")
*** ERROR IN "text/template.ss"@59.35-59.50 [BUG]: BUG: undefined template variable
--- irritants: 'apply-template "${y}" "y"
```
:::
