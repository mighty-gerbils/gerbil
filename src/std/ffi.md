# The C foreign function interface

## Overview

Bind C functions and expressions in modules compiled for the C target.
See the [FFI guide](../guide/ffi.md) for building and linking a module,
and for the lifetime rules of storage passed to C.

There are three levels, and they work together in one module:

| Use | For |
| --- | --- |
| [`(import (c "header.h"))`](../lang/c/import.md) | A C library with a header. Its functions, constants, variables and structs are there without writing bindings. |
| [`:std/ffi/pointer`](ffi/pointer.md) | Bindings by hand that check their arguments, for strings, buffers, pointers and structs from any caller. |
| `:std/ffi`, this module | C code of your own, and calls that have to be fast or that work on Gerbil's storage. The caller has checked the arguments. |

`:std/ffi` re-exports the low-level bindings from `:std/ffi/base`.
Import [`:std/ffi/pointer`](ffi/pointer.md) alongside it for checked
function declarations, pointer operations and output parameters.
Both modules use [Gambit’s C interface](../gambit-doc/c-interface.md).

For a small binding, start with the C declaration and the Gerbil types on
either side of the call. If the result is a pointer, decide who owns the
allocation before exposing it to callers.

```scheme
(import :std/ffi)
```

### An expression with typed arguments

Save the import and these forms in `distance.ss`. Compile with
`gxc -exe -o distance distance.ss`. Running `./distance` prints `25.`.

```scheme
(export main)
(C-ffi-macrology)
(def-C (squared-distance (x : :flonum) (y : :flonum))
  => :flonum
  "___arg1 * ___arg1 + ___arg2 * ___arg2")
(def (main . args)
  (displayln (squared-distance 3. 4.)))
```

Use `def-C` when the boundary is expressed in Gerbil types. Use
`def-C-lambda` when the natural declaration is a C prototype. Raw pointers
into Gerbil storage must stay within the call for which they were obtained.
For functions that take strings, bytes and pointers from any caller,
[`def-C-fun`](ffi/pointer.md) checks them first.

## Exports

| Binding | Purpose |
| --- | --- |
| [`AllocationError`](#allocationerror), [`AllocationError?`](#allocationerror), [`foreign-allocation-error?`](#allocationerror) | Identify an allocation error. |
| [`C-declare`](#c-declare) | Add C declarations. |
| [`C-ffi-macrology`](#c-ffi-macrology) | Install the C support macros. |
| [`C-include`](#c-include) | Include C headers. |
| [`C-include-file`](#c-include-file) | Embed a local file. |
| [`C-initialize`](#c-initialize) | Add initialization code. |
| [`check-pointer`](#check-pointer) | Check an allocation result. |
| [`def-C`](#def-c) | Bind a C expression. |
| [`def-C-const`](#def-c-const) | Read a preprocessor constant. |
| [`def-C-const*`](#def-c-const-1) | Bind several constants. |
| [`def-C-lambda`](#def-c-lambda) | Use Gambit foreign types. |
| [`def-C-struct`](#def-c-struct) | Allocate storage for a C struct. |
| [`def-C-syscall`](#def-c-syscall) | Wrap a system call. |
| [`def-C-type`](#def-c-type) | Name a C type. |
| [`def-C-type/pointer`](#def-c-typepointer) | Declare a pointer type. |
| [`def-C-union`](#def-c-union) | Share bytes among struct views. |
| [`raise-allocation-error`](#raise-allocation-error) | Report allocation failure. |
| [`string->c-string`](#string-c-string) | Encode a terminated string. |

## Reference

### Types and templates

#### AllocationError

```scheme def
(deferror-class AllocationError () foreign-allocation-error?)
```

Use `foreign-allocation-error?` to recognize a reported allocation failure.

### Macros

#### C-declare

```scheme def
(C-declare code ...)
```

Pass literal C text at file scope. A single block makes declaration order explicit.

#### C-ffi-macrology

```scheme def
(C-ffi-macrology)
```

Use before hand-written C that needs byte-vector access, errno handling,
`ffi_free` or `GERBIL_POINTER`. Checked [pointer bindings](ffi/pointer.md)
request this same preamble automatically. It is emitted only once per
compilation unit.

#### C-include

```scheme def
(C-include "<errno.h>" "<unistd.h>")
```

Supply literal strings including the delimiters that belong on the C include line.

#### C-include-file

```scheme def
(C-include-file "support.h")
```

Resolve a local filename relative to the source at expansion time. Angle-bracket names use `C-include`.

#### C-initialize

```scheme def
(C-initialize code ...)
```

Run C statements at module initialization.

#### check-pointer

```scheme def
(check-pointer where expr)
```

Evaluate `expr` once. Return a truthy result as a foreign pointer and raise an allocation error on `#f`.

#### def-C

```scheme def
(def-C (name (arg : type) ...) => result "expression")
```

The expression refers to converted arguments as `___arg1`, `___arg2` and so on. The declared result governs conversion back to Gerbil. Ensure the C value fits the promised representation.

#### def-C-const

```scheme def
(def-C-const name)
```

Define a fixnum from a macro of the same name. An undefined macro produces zero, and so does an `enum` constant, which isn't a macro.
For those, and for values that aren't fixnums, use [`def-C-value`](ffi/pointer.md#def-c-value).

#### def-C-const*

```scheme def
(def-C-const* name ...)
```

Expand to one `def-C-const` per name.

#### def-C-lambda

```scheme def
(def-C-lambda name (arg-type ...) result-type "implementation")
(def-C-lambda (name (arg : arg-type) ...) => result-type "implementation")
```

The implementation string names a C function or contains code using `___return`. The optional name defaults to the binding name. See [foreign type conversion](../guide/ffi.md#reading-a-binding).

#### def-C-struct

```scheme def
(def-C-struct name)
```

With `(def-C-struct point)` the compiler derives `point::size` from `sizeof(struct point)`. The constructor allocates zero-filled bytes or accepts an existing buffer. Supply adequate storage.

The bytes are a u8vector, which the garbage collector can move, so C can only use the address during the call. For a struct whose
address C keeps, or to read and set members from Gerbil, use [`def-C-struct/pointer`](ffi/pointer.md#def-c-structpointer).

#### def-C-syscall

```scheme def
(def-C-syscall (name (arg : type) ...) "expression")
```

For a C call returning an integer, return the successful result or the negated value of `errno` on a negative return. Include `<errno.h>` and the C support macros.

#### def-C-type

```scheme def
(def-C-type name c-type)
```

Supply a Gambit foreign type, or omit it to use the identifier as the C type name.

#### def-C-type/pointer

```scheme def
(def-C-type/pointer name "c-type" release: "release_function")
```

Define the C type, a tagged `name*` pointer type and a `name?` predicate. The C type string and release procedure are optional. Provide a release hook only when the returned pointer carries ownership.

#### def-C-union

```scheme def
(def-C-union name member ...)
```

Allocate storage as large as the largest listed struct. Generated `name::member` procedures wrap the same bytes. Writes through one view affect every other view.

#### raise-allocation-error

```scheme def
(raise-allocation-error where irritants ...)
```

Raise `AllocationError` with the operation and diagnostic arguments.

### Procedures

#### string->c-string

```scheme def
(def (string->c-string (str : :string))
  => :u8vector)
```

Produce UTF-8 bytes followed by a zero byte. An embedded NUL will terminate a C string early.
