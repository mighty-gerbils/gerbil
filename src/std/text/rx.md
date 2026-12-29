# Regular expressions with linear matching by default

`:std/text/rx` matches a fixed pattern in time linear in the length of the
subject by default. Its syntax extends a subset of RE2. General backreferences
require [explicitly enabling bounded backtracking](#backreferences).
Compile once and reuse the result, especially when filtering many inputs.

```scheme
(import :std/text/rx)
```

## Overview

```scheme
(import :std/text/rx)

(def email (compile-rx "(\\w+)@(\\w+(?:\\.\\w+)*)"))

> (rx-match? email "write to drew@example.com today")
#t
> (rx-match email "write to drew@example.com today")
#(9 25 9 13 14 25)
> (rx-search email "write to drew@example.com today")
("drew@example.com" "drew" "example.com")
> (rx-search email "no address here")
#f
```

A pattern is compiled once with [`compile-rx`](#compile-rx) and can then be matched any number of
times, by any number of threads. [`rx-match?`](#rx-match-p) only says whether there is a match, and
is the fastest. [`rx-match`](#rx-match) also gives where the match and each group are, and
[`rx-search`](#rx-search) gives their text. A subject is a string, matched as its UTF-8, or a
u8vector of bytes; [`rx-match-octets?`](#rx-match-octets-p) and
[`rx-match-octets`](#rx-match-octets) take an octet string, whose characters are bytes.

[`rx-match-all`](#rx-match-all) and [`rx-search-all`](#rx-search-all) give every match,
[`rx-replace-all`](#rx-replace-all) puts something else in their place, and [`rx-split`](#rx-split)
returns what is between them:

```scheme
> (map car (rx-search-all (compile-rx "\\w+") "one, two"))
("one" "two")
> (rx-replace-all (compile-rx "\\d+") "3 of 12" "n")
"n of n"
> (rx-split (compile-rx ",\\s*") "a, b,c")
("a" "b" "c")
```

### rx or pregexp?

Use `rx` for repeated searches and for matching input whose length can vary
widely. The default automaton tracks alternatives together. When a later character
rules out one alternative, the engine never has to revisit earlier input.
For large patterns, compiling and building the first few states can still
cost more than matching a short string.

The external [`:clan/pregexp` package](https://git.cons.io/mighty-gerbils/gerbil-pregexp) supports any backreference.
It works in character offsets, which makes the results convenient for
`substring`; here `rx-match-all` gives them when asked. It backtracks, so the
cost of a match can depend strongly on the input.

| | `:std/text/rx` | `:clan/pregexp` |
|---|---|---|
| Compile a pattern | `compile-rx` | `pregexp` |
| Test for a match | `rx-match?` | truth value of `pregexp-match` |
| Extract matched text | `rx-search` | `pregexp-match` |
| Positions | `rx-match`, byte offsets; `rx-match-all` with `characters:`, character offsets | `pregexp-match-positions`, character offsets |
| Replace | `rx-replace`, `rx-replace-all`: the new text is literal, or a procedure's result | `pregexp-replace`, `pregexp-replace*`: `\1` and `&` stand for groups |
| Split | `rx-split` | `pregexp-split` |
| Quote | `rx-quote` | `pregexp-quote` |
| Subjects | strings, byte vectors, octet strings | strings |
| Lookaround | supported, no groups inside | supported |
| Backreferences | to a group that can only match a few texts; with `backreferences:`, to any | supported |

## Syntax

### Characters

| Pattern | Matches |
|---|---|
| any character but the ones below | itself |
| `\` followed by punctuation | that character: `\.` `\*` `\\` `\/` `\-` … |
| `\n` `\r` `\t` `\f` `\v` `\a` `\e` | newline, return, tab, form feed, vertical tab (11), bell, escape |
| `\xhh` | the character with that code: two hexadecimal digits, `\x41` is `A` |
| `\x{h…}` | the character with that code, any number of digits: `\x{e9}` is `é` |
| `\0`, `\0oo`, `\ooo` | the character with that octal code: `\012` and `\12` are a newline |
| `\Q…\E` | the characters in between, all literal: `\Q.*\E` matches `.*` |

A letter or digit after `\` that isn't listed here (or under classes and assertions) is refused, so
that a pattern meant for another engine fails to compile rather than matching something else. A
lone `\1` to `\9` is a [backreference](#backreferences); two or three octal digits are a
character code.

### Classes

| Pattern | Matches one |
|---|---|
| `.` | character but a newline; with `(?s)` any character |
| `[abc]` | of the characters listed |
| `[a-z]` | character in the range, inclusive |
| `[^abc]` | character not listed, newline included |
| `\d` `\D` | digit `[0-9]`, or not |
| `\w` `\W` | word character `[0-9A-Za-z_]`, or not |
| `\s` `\S` | space `[\t\n\f\r ]`, or not (as RE2, `\v` is not a space) |
| `[[:name:]]` | character of a POSIX class, inside brackets |
| `[[:^name:]]` | character not of it |

Inside brackets:

- `]` first is literal: `[]a]` matches `]` or `a`.
- `-` first or last is literal: `[-a]`, `[a-]`.
- Escapes keep their meaning, and `\d`, `\w`, `\s` and their negations add their class:
  `[\w.-]` matches a word character, a dot or a dash.
- `\b` is a backspace (8).
- A range must be in order: `[b-a]` is refused.

The POSIX classes, all ASCII:

| Name | Characters |
|---|---|
| `alnum` | `0-9A-Za-z` |
| `alpha` | `A-Za-z` |
| `ascii` | codes 0 to 127 |
| `blank` | tab and space |
| `cntrl` | codes 0 to 31 and 127 |
| `digit` | `0-9` |
| `graph` | `!` to `~` |
| `lower` | `a-z` |
| `print` | space to `~` |
| `punct` | ``!-/ :-@ [-` {-~`` |
| `space` | tab, newline, vertical tab, form feed, return, space |
| `upper` | `A-Z` |
| `word` | `0-9A-Za-z_` |
| `xdigit` | `0-9A-Fa-f` |

### Repeats

| Pattern | Matches `x` |
|---|---|
| `x*` | zero or more times |
| `x+` | one or more times |
| `x?` | zero or one time |
| `x{n}` | exactly _n_ times |
| `x{n,}` | _n_ or more times |
| `x{n,m}` | from _n_ to _m_ times |

Each is greedy: the match takes as many repetitions as it can. Followed by `?` (`x*?`, `x{2,5}?`)
it is lazy and takes as few as it can. This only changes which match [`rx-match`](#rx-match)
reports, never whether there is one. Followed by `+` (`x*+`), Perl's possessive form, it is read as
greedy: without backtracking there is nothing for it to forbid.

A count may be up to 10,000. A `{` that doesn't start a count is literal: `a{,2}` matches the five
characters `a{,2}`, as in RE2.

### Alternatives and groups

| Pattern | Means |
|---|---|
| `x\|y` | `x` or `y`; `x` is preferred when both match at the same place |
| `(x)` | a capturing group |
| `(?<name>x)`, `(?P<name>x)` | a capturing group with a name (numbered like the others; the names aren't kept) |
| `(?:x)` | a group that doesn't capture |
| `(?flags:x)` | a group that doesn't capture, with its own flags |

### Flags

| Flag | Means |
|---|---|
| `i` | letters match either case (ASCII: see [Case](#case)) |
| `s` | `.` matches a newline |
| `m` | `^` and `$` match at each line's start and end |
| `U` | accepted and ignored (RE2's "ungreedy"; use `*?`) |

`(?flags)` sets them from there to the end of the enclosing group, `(?flags:x)` for `x` alone, and
`(?-flags)` or `(?on-off)` clears them: `(?i)abc`, `a(?i:b)c`, `(?i)a(?-i)b`. The options of
[`compile-rx`](#compile-rx) set them for the whole pattern.

### Assertions

These match no character, only a place:

| Pattern | Matches where |
|---|---|
| `^` | the text starts; with `(?m)` also after each newline |
| `$` | the text ends; with `(?m)` also before each newline |
| `\A` | the text starts |
| `\z` | the text ends |
| `\Z` | the text ends (as `\z`: see [Compatibility](#compatibility)) |
| `\b` | a word character `\w` is on one side and not on the other |
| `\B` | not at a `\b` |

As in RE2 and Go, `$` without `(?m)` is the end of the text only, not "the end or before a final
newline" as in Perl: `^abc$` doesn't match `"abc\n"`.

### Lookaround

These match no character either, only a place:

| Pattern | Matches where |
|---|---|
| `(?=x)` | `x` matches from here on |
| `(?!x)` | `x` doesn't match from here on |
| `(?<=x)` | `x` matches something that ends here |
| `(?<!x)` | `x` matches nothing that ends here |

```scheme
> (rx-search (compile-rx "\\w+(?=@)") "write to drew@example.com")
("drew")
> (rx-match? (compile-rx "^(?=.*[0-9])(?=.*[a-z])\\w{8,}$") "passw0rd")
#t
> (rx-search (compile-rx "(?<!\\$)\\b[0-9]+") "$34 12")
("12")
```

`x` may be any pattern, of any length in a lookbehind too, with other lookaround in it, but without
groups that capture: write `(?:...)`. The cache key has room for 40 lookaround
bits on a native 64-bit build and fewer on targets with narrower fixnums.
A one-character assertion compiled directly uses no bit. A lookbehind sees
nothing before the `start` of a search, nor a lookahead beyond its `end`.

They keep the engine's promise: the time is linear in the subject's length. What they cost beside
that depends on their form:

- `(?=x)` and `(?!x)` with one character or class for `x`, as in `a(?!b)` or `\d+(?![\d.])`, cost
  no more than `\b`.
- For any other, the subject is first decoded to its end, and walked through once for each
  lookaround, to find where it holds; then comes the search itself. So a search takes several times as long as
  one without, takes memory in proportion to the subject, and doesn't stop early at a match. Prefer a
  group where one will do: `(\w+)@` rather than `\w+(?=@)`.

A pattern without lookaround pays nothing for it.

### Backreferences

`\1` to `\9` match what the group with that number matched, if the group can only match a few short
texts: 64 at most, of 256 characters at most. What follows the group is then compiled once for each, as if
`(['"])(.*?)\1` were written `(?:'(.*?)'|"(.*?)")`, with the groups still numbered as in the
pattern. The backreference has to come after its group, in the same group or deeper.

Captures can overlap in use. For example, `([ab])([cd])\1\2` matches `acac`.
Both captures must be remembered at once, so the compiler considers four combinations.
In `([ab])\1([cd])\2` it can finish the first pair before considering the second.
The compiler limits the work of copying branches and inserting literal characters
to 100,000 nodes, independently of the instruction limit.

```scheme
> (rx-search (compile-rx "(['\"])(.*?)\\1") "say \"it's\" now")
("\"it's\"" "\"" "it's")
> (rx-search (compile-rx "<(b|i|em)>.*?</\\1>") "<b><i>x</b></i>")
("<b><i>x</b>" "b")
```

For a group such as `(\w+)` the compiler cannot enumerate all possible texts.
Enable bounded backtracking to match a repeated word.

```scheme
> (rx-search (compile-rx "\\b(\\w+) \\1\\b" backreferences: #t) "it is is so")
("is is" "is")
```

When a reference cannot be expanded, the matcher follows one path at a time
and returns to the last choice on failure. This can take exponential time.
`backreferences: #t` allows 10,000,000 steps per search. A positive fixnum
sets a custom limit. Each instruction and each character comparison within a
backreference consumes one step. All alternatives and starting positions
share the budget. Exceeding it raises [`RxLimitExceeded`](#rxlimitexceeded)
because the result is still unknown.

Only refer to groups that have already closed. A group that did not participate
in the match cannot satisfy a reference. For example, `(?:(a)|b)\1` fails on
`b`. Patterns that can be compiled entirely to the automaton keep linear
matching even with this option enabled.

Keep backtracking disabled for untrusted patterns. For untrusted subjects,
choose a step limit appropriate to the workload.

### Refused

`rx` refuses, with an error, what it cannot do without backtracking or doesn't know:

- backreferences to a group that can match many texts, unless [asked for](#backreferences), and any by name: `\k<name>`;
- capturing groups and backreferences inside lookaround;
- atomic groups, conditionals, recursion, callouts: `(?>…)`, `(?(…)…)`, `(?R)`;
- Unicode properties: `\p{L}`, `\pN` (for now);
- any other escape of a letter or digit it doesn't know.

## Bytes, UTF-8 and case

### Text patterns

By default `.` and each character class consume one Unicode scalar. A string
subject is encoded as UTF-8. A u8vector supplies the encoded bytes directly.
The octet procedures take a string whose character codes represent bytes.
In all three cases, offsets refer to **bytes**. Use the same offsets to
select the next search range. For character indexes into a Scheme string,
ask [`rx-match-all`](#rx-match-all) with `characters: #t`.

The selected range is decoded independently. Each malformed byte counts as
one replacement character (U+FFFD) for matching. Captures retain the original
bytes. If a range cuts a multibyte character, request byte vectors to keep
those fragments.

### Characters beyond ASCII in classes

```scheme
(rx-match? (compile-rx "^[α-ω]+$") "λπ") ; #t
(rx-match? (compile-rx "^[^é]$") "é")   ; #f
(rx-match (compile-rx "(.)(.)") "é日")  ; #(0 5 0 2 2 5)
```

The shorthand classes `\d`, `\s` and `\w` retain their ASCII definitions.
For instance `λ` matches `[α-ω]` and `\W`, and fails to match `\w`.

### Patterns of bytes

With `bytes:`, none of the above applies: the pattern is bytes, and so is what it matches. `.`
is one byte (not a newline, unless `(?s)`), `[^a]` is any byte but `a`, `\xff` is the byte 255,
not the character ÿ. This is what Coraza does with a pattern whose `\x` escapes aren't valid UTF-8.

### Case

`(?i)` and `caseless:` fold the ASCII letters only (with `bytes:`, Latin-1's as well): `(?i)é` doesn't match `É`, and `(?i)k` doesn't
match the Kelvin sign as it does in Go.

## How it works

The compiler uses Thompson's construction to turn the pattern into a program
of character tests, branches, assertions, capture boundaries and a final
match instruction. A counted repeat expands to copies of its operand.

[`rx-match?`](#rx-match-p) builds deterministic states on demand. A state
collects the program positions still possible at a given point and the
context needed for assertions. Its transition table has 256 entries. A byte
pattern indexes the table directly. Text patterns use the lower half for
ASCII and the upper half to cache transitions tagged with the full code point.
A collision replaces the cached entry. Unanchored searches also consider
the beginning of the pattern at each new input position.

[`rx-match`](#rx-match) and [`rx-search`](#rx-search) first run the predicate.
On success a second pass follows the active alternatives in preference
order. When several paths reach the same instruction at one position, the
first wins. A match rules out lower-priority paths, but a greedy repetition
can still extend it. The engine caches these decisions and which capture
slots to update. The byte offsets themselves belong to each call, so the
same pattern can be reused with different subjects and search ranges.

[`rx-match-here`](#rx-match-here) has only the second pass, with one start: a match right at the given
position or none. It reads no further than the character that rules out every alternative, which is what a
lexer needs, that asks for the next token at each position in turn.

Lookaround is worked out beforehand. A lookbehind `(?<=x)` holds wherever a
search for `x` that goes on after each match finds one ending; a lookahead
does so for a reader coming from the end of the subject, so it runs the reversed
pattern backwards. Each leaves a bit at each character. The two passes above
then treat a lookaround as an assertion that looks at its bit.

## Limits and guarantees

- **Time.** For a fixed pattern both passes take linear time in the input
  length. Building a missing transition examines the active instructions.
  Capturing groups also cost space and time to copy capture positions.
  Passing a string incurs a UTF-8 conversion, even if the match ends early.
  A pattern with [`backreferences:`](#backreferences) that needs them has no such guarantee, but a limit
  of steps.
  Finding every match is one search after the other, each linear in what it reads. Where a search
  reads far ahead for a longer match that never comes, as `a[^z]*z|a` does in a text without a `z`, all of
  them together can take quadratic time, as in other engines. Limit the subject's length for untrusted input.
- **Memory.** Predicate and capture states share a table. Adding a state
  beyond 10,000 entries clears the table. States still in use can outlive that reset.
  A pattern can compile to at most 100,000 instructions. Counts are limited
  to 10,000. A search with lookaround also takes three words for each character
  of the subject while it runs.
- **Threads.** Threads can share a compiled pattern. Each pattern has a lock
  for constructing missing transitions. Cached transitions can be read directly.
- **Errors.** The matcher checks the input range. Asking for string captures
  from bytes that cannot be decoded as UTF-8 raises a `ContractViolation`.

## Performance

Compile repeated patterns at module initialization. For a workload such as
testing each line of a log, measure the predicate separately from extracting
groups. The predicate reuses transitions across lines. Extracting groups
requires keeping the start and end of each group for every active alternative.

## Compatibility

Some syntax and matching differences matter when moving patterns between engines.

| | `rx` | RE2 / Go | Perl / PCRE |
|---|---|---|---|
| `$` without `m` | end of text | end of text | end, or before a final newline |
| `\Z` | end of text | refused | end, or before a final newline |
| `\s` | `[\t\n\f\r ]` | `[\t\n\f\r ]` | also `\v` |
| `\v` | vertical tab | vertical tab | vertical space class (PCRE) |
| `(?U)` | ignored | swaps greedy and lazy | (PCRE) swaps greedy and lazy |
| `x*+` (possessive) | greedy | refused | possessive |
| `x**` (nested repeat) | accepted | refused | refused |
| `\Q…\E` | yes | yes | yes |
| `\pL`, `\p{Greek}` | refused | yes | yes |
| Lookaround | yes, without groups inside | refused | yes; lookbehind of limited length |
| Backreferences | to a group of few texts; to any with `backreferences:` | refused | yes |
| `(?:\|a)*` (a repeat of what may be empty) | goes on with the next alternative: all of `aaa` | the same (RE2), stops (Go) | stops: the empty text |
| Case folding | ASCII | Unicode | Unicode with `/u` |
| `.` and `[^…]` beyond ASCII | one character | a character | a character (UTF mode) |
| Byte patterns | `bytes:` | `binaryregexp` (a fork) | without UTF mode |
| Leftmost match, preferred groups | as Perl | as Perl | — |
| POSIX leftmost-longest | no | optional (`Longest`) | no |

## Exports

| Binding | Description |
| --- | --- |
| [`RxLimitExceeded`](#rxlimitexceeded) | A search with backreferences took too many steps. |
| [`rx`](#rx) | A compiled pattern; `rx?`, `rx-source`, `rx-groups`. |
| [`compile-rx`](#compile-rx) | Compile a pattern. |
| [`rx-match`](#rx-match) | Where the leftmost match and its groups are. |
| [`rx-match-characters-here`](#rx-match-characters-here) | `rx-match-here` on the characters of a string. |
| [`rx-match-here`](#rx-match-here) | The match that begins right at `start`. |
| [`rx-match-octets`](#rx-match-octets) | `rx-match` on an octet string. |
| [`rx-match-octets?`](#rx-match-octets-p) | `rx-match?` on an octet string. |
| [`rx-match-octets-here`](#rx-match-octets-here) | `rx-match-here` on an octet string. |
| [`rx-match?`](#rx-match-p) | Whether the pattern matches. |
| [`rx-match-all`](#rx-match-all) | Where every match and its groups are. |
| [`rx-quote`](#rx-quote) | A pattern that matches a text literally. |
| [`rx-replace`](#rx-replace) | Put something in place of the leftmost match. |
| [`rx-replace-all`](#rx-replace-all) | Put something in place of every match. |
| [`rx-search`](#rx-search) | The text of the leftmost match and its groups. |
| [`rx-search-all`](#rx-search-all) | The text of every match and its groups. |
| [`rx-split`](#rx-split) | What is between the matches. |
| [`rx-state-count`](#rx-state-count) | How many states the pattern has made. |

## Reference

### Types and templates

#### rx

```scheme def
(defstruct rx (source binary? code start groups states initial captures here mutex marks mark looks limit) final: #t)
```

A compiled pattern, made by [`compile-rx`](#compile-rx). It holds its automaton and the
deterministic states made so far, so it grows as it is used, up to its
[limit](#limits-and-guarantees); any number of threads may match with it at once. Only these of
its bindings are exported:

```scheme
(rx? x)                  ; => #t when x is a compiled pattern
(rx-source (re : rx))    ; => the pattern it was compiled from, a string
(rx-groups (re : rx))    ; => how many capturing groups it has, a fixnum
```

`rx-groups` counts each `(…)` and each named group, not `(?:…)`:

```scheme
> (rx-groups (compile-rx "(a)(?:b)(?<c>d)"))
2
```

#### RxLimitExceeded

```scheme def
(deferror-class RxLimitExceeded () rx-limit-exceeded?)
```

Raised by a search with a pattern compiled with [`backreferences:`](#backreferences) that took more
steps than it may. The irritants are the pattern and the limit. `RxLimitExceeded?` and
`rx-limit-exceeded?` tell it.

### Procedures

The matching procedures take `start` and `end`, offsets into the subject (bytes, or the characters
of an octet string), by default the whole of it. `start` is the beginning of the text for `^`, `\A`
and `\b`, and `end` its end for `$` and `\z`, as if the subject were cut there. A `start` or `end`
outside the subject, `start` after `end`, or a subject that is neither a string nor a u8vector
raises a `ContractViolation`.

#### compile-rx

```scheme def
(def (compile-rx (pattern : :string)
                 caseless: (caseless? #f)
                 dotall: (dotall? #f)
                 multiline: (multiline? #f)
                 bytes: (bytes? #f)
                 backreferences: (backreferences #f))
  => rx)
```

Compile `pattern` into an [`rx`](#rx). The options are the flags a pattern can also set for
itself (see [Flags](#flags)):

- `caseless:` letters match either case: `(?i)`.
- `dotall:` `.` matches a newline too: `(?s)`.
- `multiline:` `^` and `$` match at the start and end of each line, not only of the text: `(?m)`.
- `bytes:` the pattern's characters are bytes, with no UTF-8 at all, as Go's `binaryregexp`: a
  character up to `\xff` in the pattern is that one byte, `.` and every class match exactly one
  byte, a class may hold any byte (`[\x80-\xff]`), and `caseless:` or `(?i)` folds Latin-1's letters
  (`\xe9` and `\xc9`) as well as ASCII's. A character beyond `\xff` is refused. This is the mode
  for matching binary data, or text in a single-byte encoding.
- `backreferences:` allows `\1` to `\9` for groups that can match any text, by backtracking: `#t`, or how
  many steps a search may take (see [Backreferences](#backreferences)).

A pattern that isn't valid, or asks for what `rx` doesn't do (see [Refused](#refused)), raises a `ContractViolation` whose irritants are what was expected, the
pattern and the position in it where reading stopped:

```scheme
> (compile-rx "a(b")
*** ERROR IN "std/text/rx.ss"@150.25-150.35 [ContractViolation]: contract violation
--- irritants: compile-rx expectation: "\")\"" "a(b" 3
> (compile-rx "(?>a)b")
*** ERROR IN "std/text/rx.ss"@150.25-150.35 [ContractViolation]: contract violation
--- irritants: compile-rx expectation: "a group RE2 knows" "(?>a)b" 3
```

Compilation creates the program. The first searches build and cache the
[deterministic states](#how-it-works) they visit. Keep the compiled pattern
to reuse both the program and those states.

#### rx-match

```scheme def
(def (rx-match (re : rx) subject (start : :fixnum := 0) (end : (Maybe :fixnum) := #f))
  => (Maybe :vector))
```

Return the leftmost match in `subject` between `start` and `end`, and the groups in it: a vector of
`2 × (groups + 1)` byte offsets, the start and end of the whole match first, then the start and end
of each group in the order of their opening parentheses. A group that took no part in the match is
`#f` in both places. `#f` if there is no match. For a string, the offsets are into its UTF-8.

Among the matches that start leftmost, the one chosen is the one Perl, PCRE and Go choose: an
alternative on the left is preferred to one on its right, a greedy repeat takes as much as it can and
a lazy one as little. It first checks with [`rx-match?`](#rx-match-p), and works out the groups
only when there is a match.

```scheme
> (rx-match (compile-rx "(\\w+)@(\\w+)(x)?") "mail drew@example now")
#(5 17 5 9 10 17 #f #f)
> (rx-match (compile-rx "z") "abc")
#f
```

#### rx-match-characters-here

```scheme def
(def (rx-match-characters-here (re : rx) (subject : :string) (start : :fixnum := 0) (end : (Maybe :fixnum) := #f))
  => (Maybe :vector))
```

As [`rx-match-here`](#rx-match-here), for the characters of a string: the positions are indexes into it.
Nothing is converted to UTF-8, so it's the one to use for many matches in one long string. A pattern
with `bytes: #t` is refused, as there are no bytes.

```scheme
> (rx-match-characters-here (compile-rx "é+") "caféé!" 3)
#(3 5)
```

#### rx-match-here

```scheme def
(def (rx-match-here (re : rx) subject (start : :fixnum := 0) (end : (Maybe :fixnum) := #f))
  => (Maybe :vector))
```

As [`rx-match`](#rx-match), for a match that begins at `start`, or `#f` if there is none right there. It
stops as soon as no match is possible, where `rx-match` goes on to look for one further on; so also with `^`
in front of the pattern. As for `rx-match`, nothing before `start` is seen: `^`, `\b` and lookbehind work as
at the start of a text.

A pattern with lookaround or [`backreferences:`](#backreferences) still goes through the subject up to `end`
first. A string is converted to UTF-8 each time; see
[`rx-match-characters-here`](#rx-match-characters-here).

```scheme
> (rx-match-here (compile-rx "[a-z]+") "12 ab" 3)
#(3 5)
> (rx-match-here (compile-rx "[a-z]+") "12 ab")
#f
```

#### rx-match-octets

```scheme def
(def (rx-match-octets (re : rx) (subject : :string) (start : :fixnum := 0) (end : (Maybe :fixnum) := #f))
  => (Maybe :vector))
```

As [`rx-match`](#rx-match), for an octet string (see
[`rx-match-octets?`](#rx-match-octets-p)): the positions are indexes into it.

```scheme
> (rx-match-octets (compile-rx "(b+)") "abbc")
#(1 3 1 3)
```

#### rx-match-octets-here

```scheme def
(def (rx-match-octets-here (re : rx) (subject : :string) (start : :fixnum := 0) (end : (Maybe :fixnum) := #f))
  => (Maybe :vector))
```

As [`rx-match-here`](#rx-match-here), for an octet string (see
[`rx-match-octets?`](#rx-match-octets-p)): the positions are indexes into it.

```scheme
> (rx-match-octets-here (compile-rx "b+") "abbc" 1)
#(1 3)
```

#### rx-match-octets? {#rx-match-octets-p}

```scheme def
(def (rx-match-octets? (re : rx) (subject : :string) (start : :fixnum := 0) (end : (Maybe :fixnum) := #f))
  => :boolean)
```

As [`rx-match?`](#rx-match-p), for an *octet string*: a string whose characters are bytes, codes 0
to 255, as a program holds raw bytes it hasn't decoded (a server's request values, say). Each
character is matched as the byte it stands for, so a UTF-8 pattern matches the UTF-8 in it:

```scheme
> (def octets (lambda (s) (list->string (map integer->char (u8vector->list (string->utf8 s))))))
> (rx-match-octets? (compile-rx "^caf.$") (octets "café"))
#t
> (rx-match-octets? (compile-rx "^..$" bytes: #t) (octets "é"))
#t
```

It is as fast as `rx-match?` on a u8vector: the same loop, reading the string, with no conversion.

#### rx-match? {#rx-match-p}

```scheme def
(def (rx-match? (re : rx) subject (start : :fixnum := 0) (end : (Maybe :fixnum) := #f))
  => :boolean)
```

Return `#t` if the pattern matches anywhere in `subject` between `start` and `end`. `subject` is a
u8vector of bytes, or a string, which is matched as its UTF-8 (see
[Bytes, UTF-8 and case](#bytes-utf-8-and-case)).

The predicate stops as soon as a match is certain. For ASCII and binary
input each cached transition takes a single table lookup. The matcher
does no work to recover captures.

```scheme
> (rx-match? (compile-rx "\\bselect\\b" caseless: #t) "id=1 SELECT name")
#t
> (rx-match? (compile-rx "\\bselect\\b" caseless: #t) "selected=1")
#f
> (rx-match? (compile-rx "^b") "abc" 1)
#t
```

#### rx-match-all

```scheme def
(def (rx-match-all (re : rx) subject (start : :fixnum := 0) (end : (Maybe :fixnum) := #f)
                   characters: (characters? #f))
  => (:- (List :vector)))
```

Return a list of what [`rx-match`](#rx-match) gives, for every match from left to right; `[]` if there
is none. Matches don't overlap: each search goes on where the last match ended.

- A later search still sees the text before it. `^` and `\A` hold at `start` only, and `\b` and a
  lookbehind look at the character before, even if it belongs to the last match.
- A pattern that matches nothing matches at every character's edge, never within a character, but
  not directly behind another match. This is what Go does.

With `characters: #t` the offsets are indexes into the string itself, as `substring` takes them, not
into its UTF-8. This is for a string and a pattern of text; anything else raises a `ContractViolation`.
`start` and `end` remain byte offsets, and must not be within a character then: that raises a
`ContractViolation` too.

```scheme
> (rx-match-all (compile-rx "a(b)?") "ab a")
(#(0 2 1 2) #(3 4 #f #f))
> (rx-match-all (compile-rx "^a") "aaa")
(#(0 1))
> (rx-match-all (compile-rx "a*") "baac")
(#(0 0) #(1 3) #(4 4))
> (rx-match-all (compile-rx "b") "éb")
(#(2 3))
> (rx-match-all (compile-rx "b") "éb" characters: #t)
(#(1 2))
```

#### rx-quote

```scheme def
(def (rx-quote (str : :string))
  => :string)
```

Return a pattern that matches `str` and nothing else, to put a text into a larger pattern, inside
brackets as well.

```scheme
> (rx-quote "a.b*")
"a\\.b\\*"
```

#### rx-replace

```scheme def
(def (rx-replace (re : rx) subject new))
```

As [`rx-replace-all`](#rx-replace-all), for the leftmost match only.

#### rx-replace-all

```scheme def
(def (rx-replace-all (re : rx) subject new))
```

Return `subject` with `new` in place of every match. `new` is what the subject is, a string or a
u8vector, and is put there as it is: no character in it means anything special. Or it is a procedure
that returns such a value. It gets the text of the match and of each group, `#f` for a group that took no part,
as [`rx-search`](#rx-search) returns them. Another type raises a `ContractViolation`.

```scheme
> (rx-replace-all (compile-rx "(\\w+)@(\\w+)") "me@home, you@work"
                  (lambda (all name place) (string-append place ":" name)))
"home:me, work:you"
> (rx-replace-all (compile-rx "\\s+") "a  b   c" " ")
"a b c"
```

#### rx-search

```scheme def
(def (rx-search (re : rx) subject (start : :fixnum := 0) (end : (Maybe :fixnum) := #f)
                bytes: (raw? (or (rx-binary? re) (u8vector? subject))))
  => (:- (Maybe (List :t))))
```

Return the matched text followed by the text of each group. An unmatched
group contributes `#f`. If the whole pattern fails, the result is `#f`.

On [`compile-rx`](#compile-rx), `bytes:` determines what one character
test consumes. On `rx-search`, `bytes:` selects the **result representation**.
The default is byte vectors for a byte pattern or a u8vector subject,
and strings otherwise. Override it to request the other representation.
Requesting strings raises a `ContractViolation` if any captured range
is invalid UTF-8, including a partial character.

```scheme
(rx-search (compile-rx "a(b*?)") "abbb")        ; ("a" "")
(rx-search (compile-rx "a(b*)") "abbb")         ; ("abbb" "bbb")
(rx-search (compile-rx ".") "é" bytes: #t)      ; (#u8(195 169))
(rx-search (compile-rx ".") #u8(195 169) bytes: #f) ; ("é")

(def byte-pair (compile-rx ".." bytes: #t))
(rx-search byte-pair "é")                       ; (#u8(195 169))
(rx-search byte-pair "é" bytes: #f)             ; ("é")
```

A group in a repeat holds its last repetition.

#### rx-search-all

```scheme def
(def (rx-search-all (re : rx) subject (start : :fixnum := 0) (end : (Maybe :fixnum) := #f)
                    bytes: (raw? (or (rx-binary? re) (u8vector? subject))))
  => (:- (List :t)))
```

Return a list of what [`rx-search`](#rx-search) gives, for each match
[`rx-match-all`](#rx-match-all) finds.

```scheme
> (rx-search-all (compile-rx "(\\w)=(\\d)?") "a=1 b=")
(("a=1" "a" "1") ("b=" "b" #f))
```

#### rx-split

```scheme def
(def (rx-split (re : rx) subject)
  => (:- (List :t)))
```

Return what is between the matches: strings, or u8vectors when the subject is one. _n_ matches make
_n_ + 1 parts, empty ones included, so the parts and the separators together are always the subject.
A match of nothing separates nothing.

```scheme
> (rx-split (compile-rx ",") "a,,b,")
("a" "" "b" "")
```

#### rx-state-count

```scheme def
(def (rx-state-count (re : rx))
  => :fixnum)
```

Return how many deterministic states the pattern has made so far: a measure of the memory it uses,
for tests and tuning. See [Limits and guarantees](#limits-and-guarantees).
