# Optimizing Gerbil programs

A useful optimization question is very specific. Does this loop check
the index on every iteration? Does this lookup validate a whole list?
Does a method call allocate an interface wrapper? Once you have a
[profile](profiler.md), the generated Scheme can answer questions like
these before you change the program.

Start with ordinary operations and state the contracts the program
actually requires. In typed Gerbil those contracts do three jobs. They
document the interface, catch invalid calls and give the compiler facts
it can use in the implementation and its callers.

## Establish a baseline

Build and test the program in its normal configuration. Keep a fixed
input and check the result on every run. When comparing two versions,
measure the same operation in each. For a service, separate startup from
steady-state throughput. For a compiler, record time spent generating
code separately from time spent in the native toolchain.

```sh
gerbil build
gerbil test ./...
time .gerbil/bin/scan-bench 8000
```

This uses the [byte scanner](build.md). The expected total is
`524288000`. Use enough rounds to make startup a small fraction of
elapsed time. Run each build several times on the same processor, allow
time for it to cool between runs and report the median and range.
Collect profiles separately. The sampler changes the cost of the program.

## Inspect a loop

`gxc` enables Gerbil optimization by default. `-O` and `-O1` select it
explicitly. `-O0` gives a useful comparison because it retains type
verification while skipping the optimization passes. `-S` stops before
Gambit compiles the generated Scheme.

From the directory containing `scan.ss` and `gerbil.pkg`, run the
following commands. Keep the two outputs separate from the installed
library.

```sh
mkdir -p inspect/o0 inspect/o1
gxc -O0 -S -d inspect/o0 scan.ss
gxc -O1 -S -d inspect/o1 scan.ss
diff -u inspect/o0/example/scan~0.scm inspect/o1/example/scan~0.scm
```

The `~0.scm` file contains the runtime definitions. The shorter
`scan.scm` loads the module. The relevant source is small enough to
read alongside the generated code.

```scheme
(def (count-byte (buf : :u8vector) (byte :~ u8?))
  (let (n (u8vector-length buf))
    (let loop ((i 0) (count 0))
      (if (< i n)
        (loop (+ i 1)
              (if (= (u8vector-ref buf i) byte) (+ count 1) count))
        count))))
```

At `-O1` the public entry checks the buffer and the byte. The compiler
also emits an implementation that assumes those checks have succeeded.
Here is the body of that implementation with generated names shortened
and temporary bindings simplified.

```scheme
(let ((n (##u8vector-length buf)))
  (let loop ((i 0) (count 0))
    (if (##fx< i n)
      (loop (##fx+ i 1)
            (if (= (##u8vector-ref buf i) byte) (+ count 1) count))
      count)))
```

Read the operations in the loop in the order that establishes their
preconditions.

1. The entry contract establishes `u8vector?`. Its length is a
   nonnegative fixnum.
2. The index starts at zero. The branch containing the read establishes
   `i < n`. Together these facts justify the unchecked `##u8vector-ref`.
3. On the same branch, `i + 1` is at most `n` and therefore fits in a
   fixnum. The compiler can use `##fx+` without an overflow test.

The addition to `count` remains generic in this example. Proving
`count <= i` would require relating two changing loop variables.
A proof for the index alone does not establish that fact. The two
additions look identical in source and have different costs in the
generated Scheme.

This listing describes one compiler version. Generated names, temporary
bindings and the order in which operands are evaluated can change.
Keep the ordinary `u8vector-ref` and `+` in the source.

## Decide what to annotate

### Arithmetic and overflow

```scheme
(def (increment (n : :fixnum))
  (+ n 1))

(def (scale (x : :flonum) (factor : :flonum))
  (* x factor))
```

At the largest fixnum, `increment` must produce a larger exact integer.
The current compiler tries `##fx+?` and falls back to generic addition
on overflow. In `scale` both operands are flonums and the compiler emits
`##fl*`. An exact literal such as `2` and an inexact literal such as
`2.0` describe different computations. Choose the numerical semantics
first.

Use `:` for a checked type and `:~` for a predicate, such as the byte
range in the scanner. An assertion with `:-` asks the compiler to trust
you. An unchecked assertion about an arithmetic result can change what
happens at the boundary. Include the boundary in the tests before
considering such an assertion.

### Slots and interfaces

```scheme
(defstruct Point ((x : :flonum) (y : :flonum)))

(def (squared-norm (p : Point))
  (+ (* p.x p.x) (* p.y p.y)))
```

The receiver type makes dotted access possible. The slot declarations
then supply the operand types. For this structure, the optimized body
reads fixed offsets with `##unchecked-structure-ref` and uses `##fl*`
and `##fl+`. The public procedure still checks its argument. Writing
unchecked accessors by hand would duplicate a decision the compiler
can make from the layout.

For several implementations of the same operation, use a typed
[interface](../gerbil/core/interfaces.md). Adapt the receiver once
before a loop and use the view inside it. Inspect the generated body
for repeated casts. A known interface view carries the operations the
caller needs. A dynamic method call such as `{draw shape}` retains the
freedom to select an implementation by the receiver's class.

### Calls across modules

A provider's `.ssxi` carries compiler information across module
boundaries. In the scanner, the client creates a byte vector with
`make-u8vector`. Look in the client's generated Scheme for
`__count-byte`. On this build the client calls that implementation
directly. The vector check is gone, while a call to `u8?` on the byte
argument remains at the call site. Finding an unchecked entry tells
you which procedure is called. Inspect the surrounding expressions to
see what the caller still checks.

Prefer a direct call when the arguments are known. The compiler can
select a matching optional, keyword or case-lambda entry. Use `apply`
when the program already has an argument list. Constructing a fresh
list just to call a known procedure adds allocation and can obscure its
arity. For higher-order code, a precise [Fn signature](../gerbil/core/contracts.md#fn)
relates the procedure's arguments and result to the enclosing operation.

## Avoid repeated traversals

A type test can cost more than the operation it protects. Consider a
procedure that looks at the first element of a proper list.

```scheme
(def (peek (xs : List)) (car xs))

(def (walk (xs : List) advance visit)
  (let loop ((rest xs))
    (when (pair? rest)
      (visit (peek rest))
      (loop (advance rest)))))
```

The entry contract checks `xs` once. After a call to an unknown
`advance` the compiler can no longer conclude that `rest` is a proper
list. `pair?` proves only that the next `car` exists. The call to
`peek` can therefore validate the entire remaining spine on each
iteration. With `cdr` as the actual argument this can cost a total of
`n + (n - 1) + ... + 1` pair visits.

Compiling this example produces a `-Wtraversal` warning. There are two
different design questions.

- If `walk` always follows the list spine, write `(loop (cdr rest))`.
  The compiler can propagate the list fact to the tail.
- If `peek` only requires a pair, declare its argument as `(xs : :pair)`.
  The branch already provides that proof. This also admits
  improper pairs, so use it only if that is the intended domain.

For a generic operation that performs its own traversal, a
[soft contract](../gerbil/core/contracts.md#soft) such as
`(xs :^ (List T))` can relate element types without imposing a scan
at entry. The body must work with the evidence it actually has.
Replacing a required validation with a soft hint changes the API.

A visible write such as `set-cdr!` can invalidate a list proof even
when both arguments were proper lists before the call. A splice can
create a cycle. For mutation through an alias hidden from the compiler,
review the rules for [stable storage and volatility](../guide/type-semantics.md#stable-storage).

## Choosing a link strategy

The meaning of `-O` depends on which command you run.

| Command | Effect |
| --- | --- |
| `gxc -O` or `gxc -O1` | Run Gerbil's type-directed optimizer. This is already the default for ordinary builds. |
| `gerbil build -O` or `gerbil build --optimized` | Also request full-program optimization when building executables. |
| `gxc -exe -full-program-optimization` | Request the same executable optimization directly from the compiler. |

Ordinary linking reuses separately compiled modules. In full-program
mode the driver includes the Scheme for the runtime, dependencies and
entry module in one Gambit compilation. Gambit can discard unused
definitions and turn some global calls into internal calls. Recompiling
that unit can be expensive. It can help a program that makes many small
calls between modules and do little for a program that spends most of
its time in one loop.

To measure the difference, build in two clean copies of the same project.
Use the same compiler, dependencies and linkage flags. Record build time,
binary size and elapsed time separately. For the scanner, compare a long
scan with a variant that uses a one-byte buffer and many more rounds.
Check the new total against the new buffer length. The small-buffer
variant measures the cost of calling the scanner much more often.

To make an executable small rather than fast, see
[Make it small](../guide/cross-platform-binaries.md#make-it-small).

## When a check remains

First locate the check in the generated code. A check in a public
wrapper can be irrelevant to the hot call path. A check inside a loop
deserves closer attention. Trace the argument back to its producer,
look for missing result information, and check whether a write
invalidates a previous proof.

Use `-Werror` to catch new warnings in a controlled build. The
[compiler diagnostics](../gerbil/compiler/README.md#diagnosing-a-missed-optimization)
also distinguish ambiguous specializers and exhausted inference budgets.
A warning is a reason to inspect a particular piece of code.
An absence of warnings gives no guarantee that every check disappeared.

Re-run the tests, then repeat the original measurement without the
profiler. Keep an optimization when it improves the intended workload
and preserves the behavior the program promises.
