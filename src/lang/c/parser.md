# :c/parser

A parser for C23 with what GCC and Clang add to it, written with [`:std/text/parsec`](../../std/text/parsec.md). It
reads what a C preprocessor makes, and returns structs.

```scheme
(import :c/parser)
```

```scheme
> (def unit (parse-c "typedef unsigned long size; size length(const char *str);"))
> (map Declaration-name (TranslationUnit-declarations unit))
(size length)
```

## parse-c

```scheme
(parse-c input typedefs: (typedefs []))
```

Parses a string or an input port to a `TranslationUnit`. `typedefs` is a list of symbols for types that are already known.
Raises a `ParsecError` for a syntax error, with the file and line in its `ParsecError-location`.

## parse-c-expression

```scheme
(parse-c-expression input typedefs: (typedefs []))
```

One expression, for the whole input.

## Input

Use `cc -E file.c`. Its line markers (`# 12 "zlib.h"`) are used for the locations, so `(location-port (Node-start node))` is the
file that a node is from. With `cc -E -dD`, there's a `MacroDefinition` for each `#define` and `#undef`, with its text. One in the
middle of a declaration, as in the enums of some headers, comes after that declaration.

## The structs

They are in [ast.ss](parser/ast.ss), with a comment for each. Every `Node` has a `start` and an `end`, which are a
`location` of `:std/text/parser/base`. Types are a `CType` with a list of `qualifiers`. There are no declarators in the tree: a `Declaration` has a
name and its whole type, and `int a, *b;` is two of them.

## What it doesn't do

- Check anything but the grammar. `1 = a` is parsed.
- Attributes: `__attribute__((...))`, `[[...]]` and `__declspec(...)` are left out, also those that change the layout of a struct,
  such as `packed`.
- The insides of `asm`.
- Blocks of Clang, except as the type of a parameter or a variable, where `^` is the same as `*`.
