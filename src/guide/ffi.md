# Calling C from Gerbil

For a library with a C header, start with [`:c/import`](../std/C/import.md).
It generates bindings you can use at the REPL or in a compiled module.
If you want to control the declarations yourself, write the same bindings
with [`:std/ffi/pointer`](../std/ffi/pointer.md). Both use
[`:std/ffi`](../std/ffi.md), which also lets you supply C code, define
foreign types and attach release procedures.

## From a header to a Gerbil procedure

On Unix, `gethostname` writes into a buffer supplied by the caller.
Try this in `gxi` with a C compiler and the system headers installed.

```scheme
(import :c/import)
(import (c "unistd.h" only: (gethostname gethostid)))
```

The first import supplies the `c` import form. The second asks it to
generate just two bindings. Gerbil compiles and caches the result on
first use. For a separate library, add its linker options to the
import, as in `(c "zlib.h" only: (crc32) link: "-lz")`.
[A library from its header](#a-library-from-its-header) goes on from there.

```scheme
(def (read-hostname)
  => :string
  (let (buf (make-u8vector 1024 0))
    (unless (zero? (gethostname buf (u8vector-length buf)))
      (error "gethostname failed"))
    (let loop ((i 0))
      (cond
       ((= i (u8vector-length buf)) (error "Hostname was truncated"))
       ((zero? (u8vector-ref buf i)) (utf8->string buf 0 i))
       (else (loop (+ i 1)))))))

(read-hostname)
(gethostid)
```

The binding checks the argument representations. The wrapper supplies
the actual byte count, checks the return code and looks for the terminating
zero within the buffer. A successful call can still leave a truncated
name on some systems. C borrows the byte vector for the call. Gerbil owns
the buffer throughout.

## Writing the same bindings by hand

A library can have the bindings of a header in one of its own modules, with
[`def-C-header`](../std/C/import.md#bindings-in-a-module-of-a-library), as
the [host identification module](../std/os/hostname.md) of the standard
library does. You can also declare the two functions directly. In a compiled module,
replace the two imports above with this block and keep `read-hostname`
unchanged.

```scheme
(import :std/ffi
        :std/ffi/pointer)

(C-include "<unistd.h>")

(def-C-fun gethostname ((bytes char*) size_t) int)
(def-C-fun gethostid () long)
```

The header importer generates the same declarations. For `gethostid`,
`def-C-fun` binds a Gambit `c-lambda` directly. For `gethostname`,
it adds a Gerbil wrapper to check the buffer before passing its address
to C. Gambit handles the integer conversions in both cases. The macros
include the C helpers for pointer arguments automatically.

`(bytes char*)` admits a byte vector where C expects a `char *`.
The raw binding also accepts a foreign pointer or `#f` for `NULL`.
The wrapper always supplies its own writable vector. If the library
retains a pointer after returning, use storage with an explicit lifetime
instead. The [pointer reference](../std/ffi/pointer.md) covers allocation,
copying and output parameters.

## Working directly with the FFI

For a custom conversion or a C operation that has no function to bind,
two forms are particularly useful.

* `def-C-lambda` binds a C function using Gambit's foreign types. Use it
  when you have a C prototype and want the usual argument and result
  conversions.
* `def-C` embeds a C expression in a Gerbil procedure. Use it when you
  want the Gerbil argument contracts, direct access to a byte buffer,
  or a few lines of C to mediate between representations.

These generate C. Build the module before importing it into an
interpreted client.

[The C Interface](../gambit-doc/c-interface.md) documents the calling
conventions of the Gambit version shipped with Gerbil. Consult the
[type mappings](../gambit-doc/c-interface.md#the-mapping-of-types-between-c-and-scheme)
when translating a C prototype. If C calls back into Gerbil, also read
[Continuations and threads](../gambit-doc/c-interface.md#continuations-the-c-interface-and-threads).

## A library from its header

Save this as `query.ss`. It needs SQLite and its header.

```scheme
(import :c/import :std/ffi/pointer)
(import (c "sqlite3.h" link: "-lsqlite3"))
(export main)

(def (check-sqlite db code)
  (unless (memv code [SQLITE_OK SQLITE_ROW SQLITE_DONE])
    (error (sqlite3_errmsg db))))

(def (main . args)
  (let (cell (make-cell 'sqlite3*))
    (sqlite3_open ":memory:" cell)
    (let (db (cell-ref cell))
      (unwind-protect
        (let (statement (make-cell 'sqlite3_stmt*))
          (check-sqlite db (sqlite3_prepare_v2 db "select 'hello', 6 * 7" -1 statement #f))
          (let (row (cell-ref statement))
            (check-sqlite db (sqlite3_step row))
            (displayln (pointer->string (sqlite3_column_text row 0)) " " (sqlite3_column_int row 1))
            (sqlite3_finalize row)))
        (sqlite3_close db)))))
```

```sh
gxc -exe -o query query.ss
./query
```

This prints `hello 42`. A string can be an argument where C has a
`const char *`. An enum constant or a macro with a value is a Gerbil
value. A pointer has the name of its C type, so giving the `sqlite3*` to
`sqlite3_step` is an error and not a crash. A cell is room for a value
that C returns through a pointer.

The header doesn't say who owns memory, whether `NULL` is allowed or how
large a buffer has to be. Read the documentation of the library for
that, and call its functions to free what it allocated, as
`sqlite3_close` here.

The first import of a header takes from a few seconds to minutes for a
very large one. After that it comes from a cache. Use `only:` to compile
just the names you need. The [reference](../std/C/import.md) has the
options, the conversions, and what can't be imported.

### Members of a struct

The import also makes procedures for each struct.

```scheme
(import :c/import)
(import (c "time.h"))

(def (weekday year month day)
  (let (t (make-tm))
    (tm-tm_year-set! t (- year 1900))
    (tm-tm_mon-set! t (- month 1))
    (tm-tm_mday-set! t day)
    (mktime t)
    (tm-tm_wday t)))

(displayln (weekday 2026 1 1))
```

This prints `4`, for a Thursday. `make-tm` allocates zeros in memory of C.
Gerbil frees it when there is no pointer to it left. For a struct of
your own C code, write the members yourself with
[`def-C-struct/pointer`](../std/ffi/pointer.md#def-c-structpointer).

## One file, two kinds of binding

Save this as `bridge.ss`.

```scheme
prelude: :gerbil/base
(import :std/ffi)
(export main)

(C-ffi-macrology)
(C-include "<math.h>" "<errno.h>" "<unistd.h>")

(def-C-lambda c-sqrt (double) double "sqrt")

(def-C (squared-distance (x : :flonum) (y : :flonum))
  => :flonum
  "___arg1 * ___arg1 + ___arg2 * ___arg2")

(def (main . args)
  (displayln (c-sqrt (squared-distance 3.0 4.0))))
```

```sh
gxc -exe -o bridge bridge.ss
./bridge
```

The result is `5.`. Follow the arguments across the boundary. The
first call checks two Gerbil flonums, unboxes them into C doubles,
computes the squared distance, and returns a Gerbil flonum. The second
call uses the C prototype `double sqrt(double)`. The string `"sqrt"`
names the existing function.

`C-include` takes the C spelling of a header, delimiters included.
`C-ffi-macrology` supplies helpers used by the examples below, including
access to byte buffers, the convention for reporting `errno`, and a
release function for `malloc` storage. Emit it once in the module.

### Reading a binding

The long spelling of the square root binding is
`(def-C-lambda (c-sqrt (x : double)) => double "sqrt")`. Use the long
form when argument names make the prototype easier to read. You can
omit the string when the Gerbil and C names agree. The types here are
Gambit foreign types, such as `int`, `double`, `char-string`, and
`scheme-object`.

The C expression in `def-C` sees converted arguments as `___arg1`,
`___arg2`, and so on. The source identifiers belong to the Gerbil
procedure. The numbering starts at one. Use the conversions the macro
actually supplies.

| Gerbil argument | What the C expression receives |
| --- | --- |
| `:fixnum` | C `int` |
| `:flonum` | C `double` |
| `:u8vector` | Pointer to the bytes |
| A `def-C-struct` type | Pointer to the corresponding C struct |

The builtin result conversions for `def-C` are `:fixnum`, `:flonum`,
and `:void`. A fixnum can be wider than a C `int`. Check the range
your operation expects before narrowing. Likewise the C result must
fit the promised Gerbil representation. Use `def-C-lambda` with a
suitable integer type when you need the full width of a C argument.

`:` checks an input. `:-` is an assertion, just as in an ordinary
Gerbil procedure. No annotation can make an out-of-bounds C access
valid.

## Passing storage by address

Add the following definitions before `main` in `bridge.ss`. Call
`(demo-point)` from `main` and rebuild.

```scheme
(C-declare "struct point { double x, y; };")
(def-C-struct point)

(def-C (move! (p : point) (x : :flonum) (y : :flonum))
  => :void
  "___arg1->x = ___arg2; ___arg1->y = ___arg3")

(def-C (point-x (p : point))
  => :flonum
  "___arg1->x")

(def (demo-point)
  (let (p (point))
    (move! p 3.0 4.0)
    (displayln (point-x p))))
```

This prints `3.`. `C-declare` emits the C definition at file scope.
`def-C-struct` asks the C compiler for `sizeof(struct point)` and
defines `point::size` and a Gerbil wrapper backed by a zero-filled
byte vector. It doesn't parse the field declarations. Define the
operations you want Gerbil code to use. The C compiler knows the
offsets and padding.

The garbage collector can move the byte vector, so C can use its address
during the call and can't keep it. If C has to keep it, or you want
accessors for the members, use `def-C-struct/pointer`.

`(point buf)` wraps an existing byte vector. Check its size and
suitability for the C layout yourself. `(raw-c-struct-body p)` exposes
the bytes. A native struct layout is a poor wire format. Its padding,
byte order, and field sizes depend on the target.

`def-C-union` makes views of the same bytes. For example, with two
previously defined struct types `ipv4` and `ipv6`, the declaration
`(def-C-union address ipv4 ipv6)` uses the larger of their sizes and
defines `address::ipv4` and `address::ipv6`. You are responsible for
knowing which interpretation is valid.

### Byte vectors and strings

A `:u8vector` argument gives C a pointer without a length. Pass a
length separately or read the length of the original Scheme object.
In `def-C` the uppercase `___ARG1` names that object. The lowercase
`___arg1` names the converted value.

```scheme
(def-C (empty-buffer (buf : :u8vector))
  => :fixnum
  "U8_LEN(___ARG1) == 0 ? 1 : 0")
```

Treat pointers into Gerbil storage as borrowed for the duration of a
short call. Don't retain one in a C object or carry it across a call
that may move the underlying object. If a library keeps a buffer, give
it storage with a lifetime that meets its contract. `string->pointer`,
`bytes->pointer` and `allocate` of [`:std/ffi/pointer`](../std/ffi/pointer.md)
make memory of C, which doesn't move. It's freed when there is no
pointer to it in Gerbil, or by `free-pointer`, so keep the pointer for
as long as C uses the address.

`string->c-string` produces a UTF-8 byte vector with a terminating
zero. An interior zero still terminates a C string. For binary data,
use a byte vector and an explicit length.

## System calls

```scheme
(def-C-syscall (duplicate-fd (fd : :fixnum))
  "dup(___arg1)")
```

`def-C-syscall` is for the common POSIX convention of a nonnegative
`int` on success and a negative result with `errno` on failure.
`duplicate-fd` returns the new descriptor or the **negative** error
number. Descriptor zero is a success. The caller owns a successful
duplicate and must close it.

This binding doesn't retry interrupted calls, wait for readiness, or
raise a Gerbil exception. Those decisions belong in the Gerbil layer.
For ordinary file operations start with `:std/os/file`. The socket
option bindings in `:std/os/sockopt` show how to combine a small C
operation with typed arguments and error handling.

If a C library takes ownership of a descriptor that belongs to an open
Gerbil port, pass it a duplicate. Closing the original in C or replacing
it with `dup2` can leave a thread waiting for an event that never arrives.
Gerbil uses epoll by default on supported Linux builds. For existing
bindings that replace a port's descriptor, start the program with
[`-:epoll=no`](../gambit-doc/runtime-options.md).

## Owning a foreign pointer

Sometimes C allocates an object that has to survive across calls.
Add these definitions to the same file and call `(demo-pointer)`.

```scheme
(C-declare #<<END-C
typedef struct { int value; } sample;

static sample *new_sample(int n) {
  sample *p = malloc(sizeof *p);
  if (p) p->value = n;
  return p;
}
END-C
)

(def-C-type/pointer sample release: "ffi_free")
(def-C-lambda new-sample (int) sample* "new_sample")
(def-C-lambda sample-value (sample*) int "___return(___arg1->value);")

(def (demo-pointer)
  (let (ptr (check-pointer demo-pointer (new-sample 42)))
    (unwind-protect
      (displayln (sample-value ptr))
      (foreign-release! ptr))))
```

This prints `42`. There are three separate contracts here.

1. `def-C-type/pointer` registers the C type and its tagged pointer
   type `sample*`. It also supplies a Gerbil predicate `sample?`.
2. `check-pointer` turns a null allocation result into an
   `AllocationError`. Use it when null actually means allocation
   failure. A lookup that returns null for a missing key has a
   different contract.
3. `release: "ffi_free"` pairs this allocation with `free`.
   `foreign-release!` requests release at a predictable point, even
   if the body raises. No further use of that pointer is valid.

The string in `sample-value` is a C implementation for Gambit's
`c-lambda`. Here `___return` supplies the result. Compare that with
`point-x`, where `def-C` wraps the value of an expression itself.

A library with its own destructor needs its own release routine.
The procedure should accept a `void *`, run the library's destructor,
and return `___FIX(___NO_ERR)` on success. See the release functions
in `:std/net/ssl/libssl`. For a borrowed pointer, omit the release
function and keep the owner alive as long as the pointer is in use.

## Building a binding for an existing library

Keep the raw bindings, or the import of the header, in a small module. Export the operations that
express the library's ownership and failure conventions. A client
shouldn't need to know which calls return null, which allocations need
a matching release, or how the C library spells a flag.

* Import the header, with a prefix if the names clash with those of
  Gerbil: `(import (prefix-in (c "widget.h" link: "-lwidget") c-))`.
  The rest of this list is for bindings by hand.
* Use `C-include-file` for a local header or C fragment you want to
  embed at expansion time. A relative path is resolved from the
  source. For a system header use `C-include`.
* Use a single here string with `C-declare` for a block of C. Keep
  module-local helpers `static`, particularly when building an
  executable from several modules.
* `def-C-const` imports an integer preprocessor constant. The generated
  fallback for an undefined macro is zero. If zero is meaningful,
  check for availability separately. `def-C-const*` handles several
  names. For an `enum` constant, a value that isn't a fixnum, or a name
  that has to be there, use `def-C-value` of `:std/ffi/pointer`.
* Use `def-C-type` for an additional foreign type and `def-C-lambda`
  for signatures using it.
* Pass include directories to `gxc` with `-cc-options` and library
  directories and libraries with `-ld-options`. Record these in the
  project's build script so clients can reproduce the build.

For example, a library installed under a private prefix might need
the following command.

```sh
gxc -cc-options "-I/opt/widget/include" \
    -ld-options "-L/opt/widget/lib -lwidget" widget.ss
```

Compile the binding and test the exported Gerbil API against a real
library. An expansion check alone can't catch a misspelled C field,
a missing symbol, or a mismatch in ownership.
