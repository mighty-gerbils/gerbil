# C in Gerbil

Use `#lang :c` to write a Gerbil module in C. The code is translated to Gerbil, so it runs in the REPL and compiles with `gxc` like any
other module, and a wrong pointer is an error and not a crash. It isn't for using a C library: that needs the FFI.

```c
#lang :c
#include <string.h>
#include <ctype.h>

int vowels(const char *s) {
  int n = 0;
  for (; *s; s++) n += strchr("aeiou", tolower(*s)) != NULL;
  return n;
}
void upper(char *s) { for (; *s; s++) *s = toupper(*s); }
```

```scheme
(import "./text.c" (only-in :c string->pointer pointer->string))
(vowels "Gerbil Scheme")          ; => 4
(def p (string->pointer "abc"))
(upper p)
(pointer->string p)               ; => "ABC"
```

The first line is `#lang :c`. The rest goes through the preprocessor of the C compiler, `$CC` or `cc`, so that has to be there when
the module is read. `__GERBIL__` is defined. The syntax is that of C23 with much of what GCC adds, read by [`:std/C/parser`](../std/C/parser.md).

## Modules

Functions and variables without `static` are exported, except for `inline` functions of a header. The rest of the names can't clash
with those of Gerbil.

`#pragma gerbil (import ...)` imports modules, in C or Gerbil. What they export has to be declared in C too, as in any C file:

```c
#pragma gerbil (import "./other.c" :my/module)
int from_other(int n);
```

The preprocessor decides which of them count: one in an `#if` that is false, or in a comment, does nothing. A header can have them too,
to say which module its functions come from. The path of a file is relative to the module that includes the header, not to the header.

A function that is only declared, and isn't there, is a syntax error where it's used.

`main` becomes a `main` for Gerbil, which takes strings. So `gxc -exe -o program program.c` makes a program. In a REPL,
import the file and call `(main)`.

## Values

| C | Gerbil |
|---|---|
| integers, `enum`, `bool` | an exact integer in the range of the type. Arguments wrap; for `bool`, `#f` and 0 are false |
| `float`, `double` | a flonum. A `float` is rounded |
| `long double` | a flonum with 64 bits, though `sizeof` is 16 |
| `NULL` | `#f` |
| pointer | a struct with a memory and an offset. For an argument, also a string, which is copied, or a `u8vector`, which isn't |
| pointer to a function | a procedure |
| struct, union | a pointer to a copy |
| exported variable | a pointer to it |

`:c` exports `pointer?`, `string->pointer`, `pointer->string`, `bytes->pointer`, which shares the `u8vector`, and
`(pointer->bytes p n)`. They aren't those of the FFI, see [below](#not-the-pointers-of-the-ffi).

Signed integers wrap around, as with `-fwrapv`. The sizes are those of Linux and macOS on 64 bits, and little-endian.

## Layout

Structs, unions and bit-fields have the layout that GCC gives them on x86-64, also on other machines. On ARM a few packed structs and
bit-fields are different in C. These change the layout, in the file and in what it includes:

- `__attribute__((packed))` for a struct, a union, an enum or a member
- `__attribute__((aligned(n)))` for a struct, a union, a member, a variable or a `typedef`, and `_Alignas` for a member or a variable
- `#pragma pack`, with `push` and `pop`

The names can also be `__packed__` and `__aligned__`, and an attribute can be `[[gnu::packed]]`. A member of a packed struct is read
and written as any other, and so is a pointer to it. The address of a variable, as an integer, has its alignment, which can be up to 65536.

As in GCC, `packed` does nothing for a variable or a `typedef`: `typedef struct { ... } name __attribute__((packed));` isn't
packed, and `typedef struct { ... } __attribute__((packed)) name;` is.

## Memory

Each `malloc`, array, and variable with an address is in a `u8vector` of its own, except that the variables of one function call share one.
An access outside of it, through `NULL`, or after `free` raises an error for which `c-memory-error?` of `:c/memory` is true.
The garbage collector frees what is only reached from variables. When a pointer is stored in memory, its
target gets a number, and stays until `free`, or until the function whose variable it is ends. The variables of a function are freed when
it returns, or when an exception leaves it, so a pointer to one that got out is an error too.

So the number that a pointer converts to isn't an address of the machine, but it can be converted back.

### Not the pointers of the FFI

A pointer here is managed: Gerbil owns the memory, knows its size, and checks each access. The FFI, with
[`:std/C/import`](../std/C/import.md), has native ones: a foreign object with an address in the memory of the process. Its type is checked, but not
the size of what's there, or whether C has freed it. Some procedures have the same names in both, but the rules aren't the same:

| | `#lang :c`, from `:c` | FFI |
|---|---|---|
| a pointer | a memory of Gerbil and an offset | an address, with the name of its type |
| an access out of bounds, or after `free` | an error | not checked, except after `free-pointer` for the same object |
| `bytes->pointer` | shares the `u8vector` | copies it into memory of C |
| `string->pointer` | a copy, for the garbage collector | a copy in memory of C, freed by `free-pointer` or with the pointer |
| who frees | `free` in C, or the garbage collector | what the library says for its own; `free-pointer` for those made in Gerbil |

One can't be an argument where the other is expected. Copy with `pointer->bytes` of one and `bytes->pointer` of the other.

## The C library

These are there, from `<stdio.h>`, `<stdlib.h>`, `<string.h>`, `<ctype.h>`, `<math.h>`, `<time.h>`, `<errno.h>` and `<assert.h>`:
the list is `library-functions` in [c/common.ss](c/common.ss). `stdin`, `stdout` and `stderr` are the current ports of Gerbil.
There are no `fopen`, `scanf` or `longjmp`.

## Not supported

Each of these is a syntax error with its place:

- `goto` into a block from outside of it. Out of loops, backwards, and to any label in a block around it works
- `case` in a statement within the `switch`, as in Duff's device
- `asm`, complex numbers, `goto *`, functions in functions, `return` out of `({ ... })`
- arrays with more than one variable length, and the address of a `va_list`
- `packed`, `aligned` and `_Alignas` where they aren't in the list above, also in a header: for a parameter, in a cast, after a `*`, for one
  of several names after a comma, or before a `struct` that has no variable. And `aligned` for an `enum`

And these aren't noticed:

- `vector_size`, `constructor`, `destructor`, `cleanup`, `mode`, `ms_struct` and `scalar_storage_order` are errors in the file itself,
  but are ignored in a header. All other attributes are ignored. `volatile` and `_Atomic` mean nothing
- The alignment of a `typedef` isn't known through a pointer: `_Alignof(*p)` and `__typeof__(*p)` have that of the type without it
- The type after the `:` of an `enum`
- An array with a variable length whose address was stored in memory is never freed

The JavaScript target of Gerbil wasn't tried.

## Tests

`gxtest c-test.ss` runs the programs in `c/test`, interpreted and compiled. The expected text is from GCC: `c/test/expect.sh` writes it.
`c/test/fuzz.py` and `c/test/fuzz-layout.py` print a random program for a seed, to compare with GCC by hand.
