# C functions with checked arguments

## Overview

Bind functions, variables and values of C whose arguments are checked before the call. A string, bytes, or a pointer of the
right type can be an argument, and one of another type is an error that names it. The module also has memory of C for
their callers. [`:c/import`](../../lang/c/import.md) makes these forms from a header.

This checks what an argument is, not what C does with it. The caller still has to know, from the documentation of the C library:

- whether `NULL` is allowed. `#f` is always accepted for a pointer, and a function that doesn't expect it can crash
- how large a buffer has to be. A u8vector, a cell or a pointer goes to C without its size
- whether bytes need a zero at the end. A string gets one, and a u8vector doesn't
- how long an address is valid, and who frees it. What C has freed can't be recognized, and a pointer into the memory of another one
  doesn't keep that alive

```scheme
(import :std/ffi :std/ffi/pointer)
```

Save this as `length.ss` and compile it with `gxc -exe -o length length.ss`. `./length` prints `6`, `needle` and
`18446744073709551615`.

```scheme
(import :std/ffi :std/ffi/pointer)
(export main)
(C-include "<string.h>" "<stdint.h>")

(def-C-fun strlen (string) size_t)
(def-C-fun (find-text (text : string) (part : string)) => (pointer char*) "strstr")
(def-C-value UINT64_MAX integer)

(def (main . args)
  (displayln (strlen "héllo"))
  (let (text (string->pointer "a needle"))
    (displayln (pointer->string (find-text text "need")))
    (free-pointer text))
  (displayln UINT64_MAX))
```

If Gambit accepts all the arguments directly, `def-C-fun` binds a
`c-lambda` without a forwarding procedure. A Gerbil wrapper is needed for
additional conversions, such as accepting a byte vector for a C pointer.
Use [`:std/ffi`](../ffi.md) directly for inline C expressions or when you
want Gambit’s own argument conventions.

## Exports

| Binding | Purpose |
| --- | --- |
| [`def-C-fun`](#def-c-fun) | Bind a function with checked arguments. |
| [`def-C-variable`](#def-c-variable) | Read a variable each time it is used. |
| [`def-C-value`](#def-c-value), [`def-C-values`](#def-c-values) | Bind constants, of any size and type. |
| [`allocate`](#allocate), [`free-pointer`](#free-pointer) | Memory of C. |
| [`bytes->pointer`](#bytes-pointer), [`string->pointer`](#string-pointer) | Copy into such memory. |
| [`pointer->bytes`](#pointer-bytes), [`pointer->string`](#pointer-string) | Copy out of memory. |
| [`pointer?`](#pointer), [`pointer-tags`](#pointer-tags), [`pointer-address`](#pointer-address), [`pointer-cast`](#pointer-cast) | Inspect a pointer. |
| [`make-cell`](#make-cell), [`cell?`](#cell), [`cell-ref`](#cell-ref), [`cell-set!`](#cell-set) | Room for one value that C writes. |

## Types

| Type | Argument | Result or value |
| --- | --- | --- |
| a type of `c-lambda`, as `int`, `size_t`, `bool`, or one of `def-C-type` | what `c-lambda` takes | what it returns |
| `float`, `double` | a real number | a flonum |
| `char` | an integer | an integer |
| `string` | a string, a u8vector, a `char*` or `#f` | a string or `#f` |
| `(pointer tag ...)` | a pointer with one of the tags, or `#f` | a pointer with the tags, or `#f` for `NULL` |
| `(bytes tag ...)` | also a u8vector or a cell | |
| `(memory tag ...)` | the same, for a pointer to a number or to a pointer | |
| `(string tag ...)` | also a string or a u8vector | |
| `integer` | | an exact integer of any size and sign, for `def-C-value` and `def-C-values` |

A tag is the name of a pointer type, as `sqlite3*`. A pointer is a foreign object with tags, as from `def-C-type/pointer`. As in C,
`void*` goes with every other tag.

A string goes to C as a temporary copy in UTF-8, and one with a `#\nul` in it is an error. Its address, like that of a u8vector, is
only valid during the call. If C keeps it or returns a pointer into it, use `string->pointer` or `bytes->pointer`. Nothing checks
that a u8vector is large enough. In a string from C, a byte that isn't UTF-8 becomes U+FFFD.

## Reference

### Macros

#### def-C-fun

```scheme def
(def-C-fun name (type ...) result "code")
(def-C-fun (name (argument : type) ...) => result "code")
```

The code is optional. It's the name of the function in C, if that isn't `name`, or C code that ends with `___return`, as for
`def-C-lambda`. In such code, `GERBIL_POINTER(___arg1)` is the address for an argument that is a string or a pointer.

#### def-C-variable

```scheme def
(def-C-variable name type "expression")
```

Each use of `name` evaluates the expression, which is `name` if it's left out.

#### def-C-value

```scheme def
(def-C-value name type "expression")
```

Evaluate the expression, or `name`, once, when the module is loaded. It can be an `enum` constant, and an integer has its own size and
sign. `def-C-const` of `:std/ffi` is for macros with a small integer: it's 0 for an `enum` constant and for a name that isn't defined,
which is an error of the C compiler here.

#### def-C-values

```scheme def
(def-C-values type name ... (name "expression") ...)
```

The same for many values of one type. They share one function in C.

### Procedures

#### allocate

```scheme def
(def (allocate (size : :fixnum) (tag : :symbol := 'void*))
  => :foreign)
```

Allocate `size` bytes that are 0. They are freed when nothing has the pointer any more, or by `free-pointer`.

#### free-pointer

```scheme def
(def (free-pointer (p : :foreign))
  => :void)
```

Free what `allocate`, `bytes->pointer` or `string->pointer` made. Using `p` after that is an error. For other pointers, call what the
library has for that.

#### bytes->pointer

```scheme def
(def (bytes->pointer (bytes : :u8vector) (tag : :symbol := 'void*))
  => :foreign)
```

Copy the bytes into new memory.

#### string->pointer

```scheme def
(def (string->pointer (str : :string))
  => :foreign)
```

Copy the string into new memory, in UTF-8 with a zero byte at the end. The tag is `char*`.

#### pointer->bytes

```scheme def
(def (pointer->bytes p (size : :fixnum) (offset : :fixnum := 0))
  => :u8vector)
```

Copy `size` bytes from `p` plus `offset`.

#### pointer->string

```scheme def
(def (pointer->string p)
  => (Maybe :string))
```

Copy the text up to a zero byte, from a pointer of any type. For `#f` it's `#f`.

#### pointer?

```scheme def
(def (pointer? obj)
  => :boolean)
```

Whether it is a foreign object. `#f`, for `NULL`, isn't.

#### pointer-tags

```scheme def
(def (pointer-tags (p : :foreign))
  => (Maybe :list))
```

The tags of the pointer.

#### pointer-address

```scheme def
(def (pointer-address p)
  => :integer)
```

The address, which is 0 for `#f`.

#### pointer-cast

```scheme def
(def (pointer-cast p (tag : :symbol))
  => (Maybe :foreign))
```

The same address with another tag. It is a new object, so keep `p` if its memory is freed with it.

#### make-cell

```scheme def
(def (make-cell (type : :symbol) (value #f))
  => Cell)
```

Room for one value, for an argument through which C returns one. The type is that of a number, as `int`, `size_t`, `double` or `uint8`,
or a pointer, as `sqlite3*`.

```scheme
(def db (make-cell 'sqlite3*))
(sqlite3_open ":memory:" db)
(sqlite3_close (cell-ref db))
```

#### cell?

```scheme def
(def (cell? obj)
  => :boolean)
```

Whether it was made by `make-cell`.

#### cell-ref

```scheme def
(def (cell-ref (c : Cell)))
```

The value that is there now.

#### cell-set!

```scheme def
(def (cell-set! (c : Cell) value)
  => :void)
```

Store a value. It has to be in the range of the type.
