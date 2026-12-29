# Importing C headers

## Overview

```scheme
(import :std/C/import)
(import (c "zlib.h" link: "-lz"))

(crc32 0 (string->utf8 "hello") 5)      ; 907060870
Z_BEST_COMPRESSION                      ; 9
```

`(c "header.h")` is an import like any other, in the REPL, in `gxi` and in compiled code. The first import of a header
makes a module with the forms of [`:std/ffi/pointer`](../ffi/pointer.md), which takes from a few seconds to a minute or two for OpenSSL. After that it's in a cache.

`c` has to be imported in a form of its own before it's used. It only works for the C target.

As it's a module, the other import forms go around it. Names from C often clash with those of Gerbil, so a prefix is a good idea:

```scheme
(import (prefix-in (only-in (c "stdlib.h") getenv strtol) c-))
```

## The form

```
(c "header.h" ... [link: options] [flags: options] [include: headers] [only: names] [pkg-config: packages])
```

With several headers, all of them are included, in this order. A name for a file next to the source is that file, and
any other a header of the system. `options` is a string with words, which can have
quotes as in a shell, or a list of strings that are taken as they are. A directory in `-I` or `-L` is relative to the source too, or
else to the current directory.

| | |
|---|---|
| `link:` | for the linker, such as `"-lz"`. `gxc -exe` uses them too |
| `flags:` | for the compiler, such as `"-I/opt/include -DUSE_X"` |
| `pkg-config:` | packages to ask `pkg-config` for both |
| `include:` | more headers whose names to have, or `#t` for everything that is included |
| `only:` | a list of the names to have. The rest isn't compiled, so a large header takes seconds and not minutes |

You get the names that the headers declare themselves, and not those of what they include. So `zlib.h` doesn't bring `read` and
`write` along. Private parts of a header, such as `bits/mathcalls.h`, belong to it. If a header only includes others, you
get the names of these. For others there's `include:`:

```scheme
(import (c "curl/curl.h" include: "curl/easy.h" link: "-lcurl"))         ; for curl_easy_init
(import (c "openssl/ssl.h" include: "openssl/prov_ssl.h" link: "-lssl -lcrypto"))
```

A header in `include:` that isn't included yet comes first. Some headers need that, as in C: `BLKGETSIZE64` of `linux/fs.h` uses
`size_t`, but the header doesn't include the one that has it. The error for the constant says what is missing, and
`(c "linux/fs.h" include: "stddef.h")` works.

Names that are reserved in C, as `__x` and `_X`, are left out, and so are empty macros and types, except for the [structs](#structs).

## What becomes what

| C | Gerbil |
|---|---|
| a function | a procedure |
| `enum` constants, and a `#define` that is a constant | a value, which the C compiler computed |
| a variable | a name that reads it each time |
| a struct or union with its members | `make-X`, `X::size`, and `X-member` and `X-member-set!` for each member, see [below](#structs) |
| `#define new old` | another name for `old` |

| type | argument | result |
|---|---|---|
| integers, `char` | an integer in the range of the type | an integer |
| `enum` | an integer | an integer |
| `float`, `double` | a real number | a flonum |
| `_Bool` | a boolean | a boolean |
| `const char *` | a string, a u8vector, a pointer or `#f` | a string or `#f` |
| `void *`, and other pointers to `char` | a u8vector, a pointer or `#f` | a pointer or `#f` |
| a pointer to a number or to a pointer | a cell, a u8vector, a pointer or `#f` | a pointer or `#f` |
| a pointer to a struct | a pointer to that, or `#f` | a pointer or `#f` |
| a pointer to a function | a pointer or `#f` | a pointer or `#f` |

What isn't possible has a name too, and using it is a syntax error with the reason: functions with `...` or a `va_list`,
structs by value, `long double`, vectors, integers with a `mode` attribute, macros with parameters, and what the libraries in `link:` don't have.

A string from C is read as UTF-8, and a byte that isn't becomes U+FFFD.

## Structs

A struct or a union whose members are in the header has procedures to make one, and to read and set its members:

```scheme
(import :std/C/import)
(import (c "time.h"))

(let (t (make-tm))
  (tm-tm_year-set! t 126)
  (tm-tm_mday-set! t 1)
  (mktime t)                    ; fills in the rest
  (tm-tm_wday t))               ; => 4, a Thursday
```

The name is that of the first `typedef` for it, as `z_stream`, or else the one after `struct`. The values are those of
[the table](#what-becomes-what), and also:

| member | |
|---|---|
| a struct, a union or an array | a pointer to it, within the outer one. It has no setter: set its own members, or use `pointer-copy!` |
| one of a struct that has no name itself | its path, as `X-size.width`, or only its own name if the member has none either |
| a pointer | the setter takes a pointer or `#f`, and the struct keeps that alive |
| `const char *` | the setter also takes a string. It's copied, and the struct keeps the copy |
| a bit-field | an integer, which is cut to its bits |
| `const` | no setter |

`make-X` is memory with zeros, which is freed when nothing has a pointer to it or into it any more. Some libraries need their own function
to make or free one. Members with a type that isn't possible, and those with a reserved name, are left out, and so are structs that the
header doesn't define itself. `include:` is for these too, and `only:` takes the name of a struct.

An array of structs is one after the other: `(pointer+ p (* i X::size))` is the one at `i`.

## Pointers and memory

```scheme
(import :std/ffi/pointer)
```

A pointer is a foreign object with the names of its type as tags. A pointer of another type is an error, except that `void*` goes with
everything, as in C. The tags are the same in all modules, and include the name without typedefs, so an `SSL_CTX*` from one header
can go to a function of another.

**Check the C library’s ownership rules.** A function may return memory you must release with a library
procedure, or a borrowed pointer into an argument. Gerbil cannot infer the distinction from a header.

Gerbil passes a string as a temporary UTF-8 buffer. Its address, like the address of a u8vector argument,
is valid only during the call. If C retains the address or returns a pointer into the buffer, use
`string->pointer` or `bytes->pointer` and keep the original allocation alive. You must also ensure that
a u8vector is large enough for the operation.

For example, `strstr` returns a pointer into the first argument. Copy the matched suffix before freeing
the original allocation.

```scheme
(import :std/C/import :std/ffi/pointer)
(import (only-in (c "string.h") strstr))

(let (text (string->pointer "a needle"))
  (unwind-protect
    (pointer->string (strstr text "need"))  ; => "needle"
    (free-pointer text)))
```

| | |
|---|---|
| `(make-cell type [value])` | room for one value that C writes, with `cell-ref` and `cell-set!`. The type is `int`, `unsigned-long`, `size_t`, `double`, `uint8`, and so on, or the name of a pointer, as `sqlite3*` |
| `(allocate size [tag])` | memory with zeros, which is freed when nothing has the pointer any more, or with `(free-pointer p)` |
| `(bytes->pointer bytes [tag])`, `(string->pointer str)` | a copy in such memory |
| `(pointer->bytes p size [offset])`, `(pointer->string p)` | a copy of what is there; the second one up to a 0, in UTF-8 |
| `(pointer-copy! p bytes [offset])` | copy into memory that is there |
| `(pointer-cast p tag)` | `p` as another type, which keeps `p` alive |
| `(pointer+ p offset [tag])` | the address that many bytes after `p`, which keeps `p` alive too |
| `(pointer? obj)`, `(pointer-tags p)`, `(pointer-address p)` | |

```scheme
(import (c "sqlite3.h" link: "-lsqlite3"))
(def db (make-cell 'sqlite3*))
(sqlite3_open ":memory:" db)
(sqlite3_exec (cell-ref db) "create table t (n)" #f #f #f)
(sqlite3_close (cell-ref db))
```

## The cache

The modules are in `$GERBIL_PATH/lib/c-import/`, in a directory for the hash of the text of the header with everything it includes, the
options, the files of the libraries, the versions of the C compiler and Gerbil, and the system. So a change of a header makes a new one. The source is
there too, with a list of the files that were read. They can be deleted, but what was compiled with one has to be
compiled again then.

An entry is used when all its files are there, with their sizes: those to run it, to compile a module that imports it, and
to link an executable, which are in `$GERBIL_PATH/lib/static/`. Their list is in `<name>.files`. If one is missing, the next import of
the header makes the entry again. An executable of a module that was compiled earlier is only linked, which isn't an
import: if `gxc` can't find the static module then, import the header with the same options, or compile that module again.

Several processes can import one header at the same time. If one is stopped in the moment in which it writes to the cache, a directory
`.installing-<hash>` stays there. The next import of that header, if its entry isn't complete, stops after ten seconds with the name
of the directory. It can also be from an import that still runs, on a slow disk or after the computer was asleep. So check that there's
none before you remove it.

Reading a header takes the C preprocessor, and the parser of [`:std/C/parser`](parser.md). The compiler is the
one that Gambit was built with, as for all C in Gerbil. The generated code includes the header and calls its functions by name, so the compiler checks the calls.

## Libraries and programs

A library can import a header as a program does:

```scheme
(import :std/C/import)
(import (c "zlib.h" link: "-lz" only: (crc32 adler32)))
(export crc32)
```

`gxc` and `:std/make` copy the module of the header into the output of the library, under `c-import/` and `static/`. So whoever uses the
library needs neither the cache of who built it nor the header, in the interpreter as well as in a compiled module. Two libraries with the same
header, options and system have the same module, and so the same bindings.

A program made with `gxc -exe` has the module in it. Linking one compiles the C code again unless that was done before, so it takes the C
compiler and the headers of the system that the library uses, such as `zlib.h`. The headers from the library's own directory are copied with the module.
Those from a directory in `flags:` aren't: they have to be at the same place.

## Bindings in the module itself

`def-C-header` defines the same bindings in the module where it is, without another one:

```scheme
(import (only-in :std/C/import def-C-header))
(export getpid getppid)

(def-C-header "unistd.h" only: (getpid getppid))
```

The arguments are those of `c`. `only:` has to be there, and an error says so if one of its names can't be used. The header is read
each time the module is compiled, and not when it's loaded. The options for the compiler and the linker have to be in
the build too, as `"-ld-options" "-lz"`: here `flags:` and `link:` are only for reading the header.

`:std/make` compiles the module again when the header is edited, or one that it includes. That's also so for a module that imports
a header with `c`.

## Not there

- Procedures of Gerbil as callbacks.
- A header with thousands of functions is bound as a whole, so it's slow the first time, also with `only-in`: a few minutes for
  `glib.h`. With `only:` it's fast: `(c "glib.h" pkg-config: "glib-2.0" only: (g_strrstr g_free))`.
- Headers that conflict with those of the C library that Gambit includes, as `linux/signal.h` does.
