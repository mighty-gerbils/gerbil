# The Gerbil Type System

Gerbil is gradually typed. An unannotated procedure can call a typed
one and vice versa. A useful place to introduce a type is at a boundary
where one part of a program relies on a property of another. For example,
a parser may promise that the byte count it returns is a nonnegative
fixnum.

Three questions distinguish the roles of the expander, compiler and runtime.

* What can the **expander** tell about a binding while expanding its uses?
  This determines, among other things, what a dotted name means.
* What can the **compiler** prove about a value at this point in the
  program? This decides which operations it can simplify and which
  declarations it can verify.
* What can the **runtime** check on the value it actually received?
  An instance carries a class descriptor. An arbitrary procedure need
  not carry any information about its result type.

For a source module, use `prelude: :gerbil/base`. At the REPL or in a
script, start with `(import :gerbil/base)`. The interpreter checks
nominal results and typed component reads and writes at runtime.
See [interpretation and compilation](./type-semantics.md#interpretation-and-compilation)
for the additional guarantees of `gxc`.

For a short statement of the rules, start with
[What a type promises](./type-semantics.md). In this chapter we'll
follow several programs through expansion,
verification and optimization, including cases where the same source
type calls for quite different code.

## Bindings and contracts

```scheme
(defstruct Reading ((station : :symbol) (value : :fixnum)))

(def (describe (r : Reading))
  => :string
  (symbol->string r.station))

(def latest (Reading 'north 12) : Reading)
(set! latest (Reading 'south 9))

(let (r latest : Reading)
  [(describe r) r.value])            ; ("south" 9)
```

Read `(r : Reading)` as a contract on the incoming value. A checked
binding constrains initialization and subsequent `set!`. A type on a
slot also constrains its generated mutator. The compiler can reject a
provably bad use. When the evidence is insufficient, a check at the
boundary does the work.

| Form | Meaning |
| --- | --- |
| `(x : T)` | Checked argument |
| `(x :? T)` | Shorthand for `(x : (Maybe T))` |
| `(x :~ pred)` | Require the predicate to accept the argument |
| `(x :~ pred : T)` | Check the type and the predicate |
| `(x :~ pred :- T)` | Check the predicate and trust the type assertion |
| `(x :- T)` | Trust the declared type without a check |
| `(x :^ T)` | Conditional information for a generic operation |
| `(: expr T)` | Checked cast, possibly adapting to an interface |
| `(:- expr T)` | Unchecked assertion about the expression |

In `def` and `let` the initializer comes before the sigil. In a
procedure's formal list a default follows `:=`.

```scheme
(def (sample-at (v : :vector)
                (index :~ (in-range? 0 (vector-length v)) :- :fixnum := 0))
  (vector-ref v index))

(sample-at '#(a b) 1)                ; b

(let* ((lo 1 : :fixnum)
       (hi 8 :~ (cut fx< lo <>) : :fixnum))
  (- hi lo))                         ; 7
```

A predicate expression can depend on earlier arguments. The range here
excludes the upper bound. An empty vector therefore fails the contract
even if the caller omits `index`. An optional argument's default is code
in the implementation. It isn't part of the argument type.

Procedural contracts follow the ordinary binding scopes. In a parallel
`let` each initializer and its check see the surrounding scope. Use
`let*` if a later check needs an earlier binding. `letrec` introduces
the recursive names before their values are available. `letrec*`
initializes them in order.

### Where to put the check

Suppose an external decoder supplies readings. We want to accept a
pair of the form `(north . 12)`, admit only nonnegative counts, and
give the rest of the program a `Reading`.

```scheme
(def (decode pair)
  => Reading
  (with ([name . count] pair)
    (let ((key name : :symbol)
          (n count :~ nonnegative-fixnum? :- :fixnum))
      (Reading key n))))

(describe (decode '(north . 12)))    ; "north"
```

The pattern establishes a pair. It says nothing about either component.
The two contracts are independent, so a parallel `let` suffices. They
are also more precise than the class alone. Negative counts fit the
`value` slot but violate the decoder's policy. A failure at this
boundary refers to the bad input rather than a later calculation.

For a value already in hand, `using` is convenient.

```scheme
(def (describe-input x)
  (using (x : Reading)
    [x.station x.value]))

(describe-input latest)              ; (south 9)
```

Read it as `(let (x x : Reading) ...)`. The initializer uses the
outer binding. The body uses the newly checked one. The outer binding
is untouched. This distinction is especially visible with an
interface, where the inner value can be a wrapper. Successive clauses
of `using` are nested, so a later clause can refer to an earlier one.

### What the result declaration promises

```scheme
(def (station-name (r : Reading))
  => :symbol
  r.station)

(def (byte-at (bytes : :u8vector) (i : :fixnum))
  => (:~ u8?)
  (u8vector-ref bytes i))
```

Omit the return declaration to let the compiler infer one. `=> :t`
deliberately publishes a general result. `=> :void` tells callers to
ignore the result. It doesn't convert the last expression to `#!void`
or prove that it produced that particular object. A caller that wants
to use the value can explicitly check it.

For an ordinary nominal result such as `:symbol`, `gxi` checks the value
on return when the type is uncertain. The compiler requires evidence
for every normal exit. If it can't verify the declaration, put a checked cast where
the value enters the typed code. Some results, including structural
contracts, generate an actual check. A procedural postcondition such as
`u8?` checks the returned value unless it can be discharged. The
unchecked *argument* entry doesn't excuse a failed postcondition.

`=> (:- T)` asserts the result. It's useful for a low-level operation
whose invariant you know independently. It gives the caller the same
type information as a verified result. An incorrect assertion can
therefore invalidate code in a different module.

## Dotted access

```scheme
(defstruct Report ((last : Reading)))

(def (last-value (report : Report))
  report.last.value)

(let (report (Report latest))
  (set! report.last.value 10)
  (last-value report))               ; 10

(def (stations (readings : (List Reading)))
  (map (lambda (r) r.station) readings))

(stations [latest (Reading 'west 3)]) ; (south west)
```

The expander follows slot types along the chain. For `map` it can use
the list's element type and the procedure's signature to give an inline
lambda a parameter type. It can also use visible constructor and call
results in a `let`. This is intentionally shallow. If a producer is
opaque at expansion time, annotate the binding that needs the dot.

A complete identifier binding takes precedence over splitting a name
at dots. In operator position `(obj.Interface::method arg ...)` names
an interface operation explicitly. `{obj.method arg ...}` is a dynamic
method call. See [the object system](./object-system.md#interfaces).

### How much context reaches an inline lambda?

Suppose a client can choose how to render a sample, with a default
that prints the station. The client can write a short lambda even
when it supplies the renderer by keyword.

```scheme
(def (line (r : Reading)
           prefix: (prefix : :string := "")
           show: (show : (Fn (Reading) :string) := describe))
  (string-append prefix (show r)))

(line latest)                         ; "south"
(line latest show: (lambda (r) (number->string r.value))
             prefix: "samples=")      ; "samples=10"
```

To expand `r.value`, Gerbil aligns the actual operands with the
declared arm, including omitted optionals and supplied keywords.
`show:` expects a procedure whose first input is a `Reading`. That
is enough to choose the accessor inside this literal lambda. The same
technique works when the domain depends on the type of another
operand, as it does in `stations` above.

The hint doesn't add an argument contract to the lambda. It doesn't
forbid `set!` on `r` or authorize an unchecked field read. The compiler
must still justify any eliminated checks. If you extract the lambda
into a separately defined procedure, the use site can't determine
how an earlier definition was expanded. Give that procedure a local
contract.

```scheme
(def (show-count (r : Reading))
  => :string
  (number->string r.value))

(line latest show: show-count)        ; "10"
```

The simple formals of the inline lambda matter here. A lambda with
its own destructuring, defaults or annotations needs its own binding
rules. An explicit type remains the most direct way to tell its
reader what a reusable procedure expects.

## Types of values

### Nominal types, unions, and absence

Classes, structs and concrete interfaces are nominal. `:fixnum` is a
subtype of `:integer`, itself a subtype of `:real`. `:t` includes every
value. A union describes alternatives.

```scheme
(deftype Input (U :string :u8vector))

(def (input-size (x : Input))
  (if (string? x) (string-length x) (u8vector-length x)))

(def (find-station (r :? Reading))
  (if r r.station #f))
```

`(Maybe T)` expands to `(U :false T)`. It uses the actual Scheme false
value, so it cannot distinguish a missing value from a present `#f`.
For that distinction use an explicit sum representation such as
`:std/struct/option` or a separate presence result.

Nested unions flatten. Redundant alternatives disappear. A branch that
always raises contributes no normal result. `(U T T)` reduces to `T`,
which matters for interfaces. A plain interface contract can adapt a
receiver. A genuine union tests membership, so `(Maybe Reader)` needs
`#f` or an existing `Reader` instance. Adapt a raw receiver explicitly
with `(Reader receiver)` before passing it to such a contract.

### Multiple values

```scheme
(def (parts (r : Reading))
  => (Values :symbol :fixnum)
  (values r.station r.value))

(let-values (((name n) (parts latest)))
  [name n])                          ; (south 10)

(let (both (parts latest))
  (let-values (((name n) both))
    (cons name n)))                  ; (south . 10)
```

Gambit reifies multiple values. You can bind the result to one variable
and unpack it later. `(values x)` is just `x`. `(Values T)` follows the
same rule. `:t` also covers the multiple-value case.

### Structural types and their cost

| Type | Meaning |
| --- | --- |
| `(Pair A B)` | A pair whose car has type `A` and cdr has type `B` |
| `(List T)` | A finite proper list of `T`, including `[]` |
| `(AList K V)` | `(List (Pair K V))`, so the value is the cdr of each entry |
| `(PList K V)` | A proper list of alternating keys and values |
| `(Vector T)` | A boxed vector of `T` |
| `(Box T)` | A mutable box containing a `T` |
| `(Promise T)` | A promise whose forced result has type `T` |

Bare `List` means `(List :t)`. A pair alone proves neither properness
nor finiteness. Use `(Pair T (List T))` if an empty list would be
invalid. A `:u8vector` has a specialized representation and is distinct
from `(Vector :fixnum)`.

Checking `(List :string)` at a boundary can walk the entire list.
Checking `(Vector :symbol)` can examine every element. Doing that in
front of every lookup would make a dreadful lookup procedure.

```scheme
(def {T} (first-item (xs :^ (List T)))
  => (:^ T)
  (car xs))
```

This is a soft contract. If a caller has proved the input type, the
result carries the corresponding element type. Otherwise the ordinary
`car` still runs, with its usual preconditions. On a nonempty improper
pair it can succeed. On `[]` it fails. There is no entry scan. A soft
input alone cannot justify an unconditional result declaration.

Use `:^` to describe an existing algorithm that can do its job without
validating the whole input. It isn't a standalone cast. An ordinary
`:` on a parameterized representation may still check its outer tag
when the element parameter is erased. For instance a generic `(Vector T)`
can require a vector. It can't scan for an arbitrary unknown `T`.

## Procedures as values

```scheme
(def {R} (with-reading (r : Reading)
                       (f : (Fn (Reading) R)))
  => R
  (f r))

(with-reading latest (lambda (r) r.station)) ; south

(deftype Formatter
  (Fn (:symbol (optional: :string)
       width: :fixnum pad: (optional: :char))
      :string))
```

`Formatter` accepts a required symbol, an optional positional string,
a required `width:` keyword argument, and an optional `pad:` keyword
argument. The result is a string. A dotted tail describes an ordinary
rest argument, as in `(Fn (:string . :fixnum) :string)`. A procedure
can expose several arms with `def*`.

To substitute one procedure for another, the implementation must accept
the calls the client may make. It can accept a wider input type and
return a narrower result. Arity, omission, and keyword names matter too.

At runtime, `procedure?` can't establish a complete `Fn` signature.
The compiler can reject a known mismatch. An opaque procedure still
gets the applicable checks when invoked through a typed binding. In
particular, assigning it doesn't invoke it to discover what it returns.
Two distinct callable alternatives can't be distinguished by a runtime
`procedure?` test. Don't use a union of different `Fn` signatures to
implement overloading.

### The store and the call are different checks

Here is a small plug-in point. Try it in a fresh session.

```scheme
(def f (lambda () "ok") : (Fn () :string))
(def (install! p) (set! f p))
(def (read-it) (f))

(read-it)                            ; "ok"
(install! (lambda () 42))             ; no call to the new procedure yet
(try (read-it)
     (catch (e) (contract-violation-error? e))) ; #t
```

A known incompatible replacement can be diagnosed at compilation.
Here the body of `install!` receives an opaque `p`. At the store it
has only one useful runtime question to ask, `(procedure? p)`.
The procedure may consult a device or advance a cursor. Running it
to test its return type would change the program.

Compile just the three definitions and look for the bodies of
`install!` and `read-it`. With the module prefix, error reporting
and temporary copies elided, they look like this.

```scheme
(define install!
  (lambda (p)
    (set! f (if (procedure? p) p (fail-procedure p)))))

(define read-it
  (lambda ()
    (let ((value (let () (declare (not safe)) (f))))
      (if (string? value) value (fail-string value)))))
```

The names `fail-procedure` and `fail-string` stand for the generated
contract violations. The unchecked **application** and checked
**result** coexist for a reason. Every checked assignment to `f`
establishes that it's callable. That fact doesn't establish what
the next call will return. A client with a separate untyped reference
to the procedure can still call it and get `42`.

Compare a local binding whose complete set of assignments is visible.

```scheme
(def (message-size short?)
  (let (text (lambda () "welcome") : (Fn () :string))
    (when short? (set! text (lambda () "hi")))
    (string-length (text))))
```

Both possible procedures return a string. The compiler can use this
fact even though the binding is mutable. Replace either procedure with
an unknown argument and that proof is gone. Exported mutable bindings
can have writers in other modules, so the declaration alone can't
supply this proof.

### Type parameters and argument packs

```scheme
(def {T} (echo (x : T)) => T x)

(def {R T ...} (invoke (f : (Fn (T ...) R)) (args : T) ...)
  => (:- R)
  (apply f args))

(invoke string-ref "Gerbil" 2)       ; #\r
```

The braces after `def` introduce type parameters. The final `T ...`
binds a sequence of types. Its occurrences in the function domain and
argument list describe the same positions. In this call they stand
for a string and a fixnum. An ordinary rest type would describe every
extra argument with one type. There can be zero positions.

The `apply` example explicitly asserts the correspondence between the
forwarded arguments and the result, as the compiler doesn't verify
every variadic forwarding body. Don't add that assertion to a procedure
that changes the arguments before calling `f`.

Quantification belongs to the procedure declaring it. A procedure that
takes `(Fn (T) R)` at a particular instantiation can accept a matching
monomorphic function. Requiring the argument itself to have type
`(Fn {T} (T) T)` asks for a procedure that works for every `T`. That's
a substantially stronger promise.

## Templates and instances

A generic procedure shares its body. A template gives you a way to
create **named concrete types**.

```scheme
(deftemplate {T} Entry
  (struct () ((value : T))))

(definstance Name (Entry :symbol))
(definstance Count (Entry :fixnum))
(definstance Total (Entry :fixnum))

(def {T} (entry-value (e : (Entry T)))
  => T
  e.value)

(def count (Count 7))
(entry-value count)                  ; 7
(Total? count)                       ; #f
(Entry::instance? count)             ; #t
```

`definstance` explicitly monomorphizes the template. `Total` and
`Count` have distinct identities even though both choose `:fixnum`.
The abstract class `Entry::template` is their common base. Methods
installed there are inherited normally. A generic read can use the
common layout. A generic write that lacks proof of the concrete slot
contract must use the concrete instance's checking path.

The empty list after `struct` is the parent list. A template can pass
its parameters to a parent. The same notation supports `class` and
`interface` bodies.

```scheme
(deftemplate {T} Labeled
  (struct ((Entry T)) (label)))

(definstance LabeledCount (Labeled :fixnum))
(def tagged (LabeledCount 8 'hits))
(entry-value tagged)                 ; 8
(Count? tagged)                      ; #f
```

`LabeledCount` specializes the inherited slot through the abstract
chain. It doesn't inherit from an independently named `Count`.

### Selecting an instance

```scheme
(def {T :> Result : (Entry T) := Name}
  (fresh-entry (value : T))
  => Result
  (Result value))

(def name (fresh-entry 'north))
(def total (:> Total (fresh-entry 12)))
[(Name? name) (Total? total)]         ; (#t #t)
```

The procedure declares the family it can construct and an explicit
default. `:>` selects the actual instance at the call site. Only a
procedure that declares such a selector supports this syntax. It
doesn't cast the result of an arbitrary call.

### Nested applications

```scheme
(deftemplate {T} Bundle
  (struct () ((entry : (Entry T)))))

(definstance Inbox (Bundle :symbol))
(definstance Archive (Bundle :symbol))

(def mail (:> Inbox::entry (fresh-entry 'mail)))
(def inbox (Inbox mail))
(entry-value inbox.entry)            ; mail
```

`Inbox::entry` names the specific type chosen for that nested slot.
An `Archive::entry` has the same element type, but cannot be installed
in an `Inbox`. Both still work with `entry-value`. The projection lets
a client construct the first value without already having an inbox.

### Interface templates

```scheme
(deftemplate {K V} Lookup
  (interface ()
    (fetch {D} (key : K) (default : D)) => (U V D)))

(definstance Counters (Table :string :fixnum))
(def hits (:> Counters (make-hash-table-string)))
(hash-put! hits "/index" 7)
(hash-ref hits "/index" #f)          ; 7
(hash-ref hits "/missing" #f)        ; #f
```

`K` and `V` belong to the interface. `D` belongs to one method call.
This is how a default can have a different type from the stored value.
The runtime's `Table` uses this idea. `HashTable` is its general
`:t`, `:t` instance. A generic table operation accepts a table instance.
Pass a concrete wrapper explicitly if all you have is raw storage.

An explicit adaptation of a populated raw table can't prove that its
contents satisfy the new contract, or that another alias won't violate
it. Prefer constructing a table at its intended type from the start.

## Writing type macros

```scheme
(deftype (Associations K V) (List (Pair K V)))

(defsyntax-for-type (Optional stx)
  (syntax-case stx ()
    ((_ type) #'(U :false type))))

(def (lookup-name (name : (Optional :symbol)))
  (or name 'anonymous))
```

`deftype` here defines an alias. `defsyntax-for-type` runs a transformer
in type position. It can return another type expression. Resolution
continues until it reaches a type object. This is also how the prelude
implements `Maybe`. Keep the lexical context on identifiers introduced
by the transformer, just as in an ordinary hygienic macro.

A structural constructor can describe existing operations. For example,
the following uses a box as its representation.

```scheme
(deftype (SampleBox T) runtime: :box predicate: (box-of? T)
  accessor: (unbox SampleBox => T)
  mutator: (set-box! SampleBox T))
```

The receiver name marks its position in each operation. The other
positions describe the value read or written. An underscore can stand
for an unrelated operand such as a vector index. These declarations
don't replace `unbox` or `set-box!`. Their correctness depends on the
operations actually having the stated behavior. Use the builtin `Box`
for ordinary boxes.

## From a contract to machine operations

Let's follow a single operation through the system. The following
examples use Gerbil's C target. Generated identifiers, source locations
and the exact nesting of temporaries change from build to build.

### Expansion exposes the check

At the prompt, ask the expander for the core form of a typed lambda.

```scheme
(import :gerbil/expander)
(pretty-print
 (syntax->datum
  (core-expand '(lambda ((s : :string)) (string-length s)) #t)))
```

Here are the interesting lines. Empty binding groups are omitted,
`string-info` stands for the printed type object, and the error path
is abbreviated.

```scheme
(%#lambda (s)
  (%#begin-annotation (@return #f)
    (%#let-values
     (((s)
       (%#begin-annotation (@type string-info)
         (%#let-values (((val) (%#ref s)))
           (%#if (%#call (%#ref string?) (%#ref val))
                 (%#ref val)
                 ...)))))
     (%#call (%#ref string-length) (%#ref s)))))
```

The outer `s` is the supplied value. The inner `s` is the value after
the contract succeeds. The spelling is the same. The lexical bindings
are distinct. On failure the actual expansion records the violation
and calls the error procedure on an aborting path. The continuation
of the check therefore has the string fact.

The argument's declaration lives on its binding. `@type` here
describes the checked expression. `@return #f` means that the result
is open to inference. Printing the tree as a datum hides binding
properties and hygiene. A datum dump alone isn't a complete copy of
the expanded program.

### Separate the public entry from the implementation

Save this as `checks.ss` in a fresh directory.

```scheme
prelude: :gerbil/base
(export #t)

(def (width (s : :string)) => :fixnum (string-length s))
(def (width-known) (width "hit"))
(def (width-unknown s) (width s))
```

```sh
mkdir -p checked optimized
gxc -O0 -S -d checked checks.ss
gxc -O1 -S -d optimized checks.ss
```

Open `optimized/checks~0.scm`. The phase-zero file contains the
runtime procedures. Here is the essential Scheme with administrative
bindings removed. `fail` abbreviates the contract error.

```scheme
(define checks#__width
  (lambda (s) (##string-length s)))

(define checks#width
  (lambda (s)
    (checks#__width (if (string? s) s (fail s)))))

(define checks#width-known
  (lambda () (checks#__width "hit")))

(define checks#width-unknown
  (lambda (s)
    (checks#__width (if (string? s) s (fail s)))))
```

There are three useful observations here.

1. The public entry survives. A client can take `width` as a procedure
   value and call it from untyped code.
2. At a direct call the entry contract can move to the caller.
   `width-known` supplies a literal string, so there's nothing left
   to check. `width-unknown` retains the check and enters the very
   same worker on success.
3. In the worker `string-length` has become `##string-length`.
   Its argument is already known to be a string on every valid entry.
   Checking again inside the primitive would add no information.

The internal name is useful when reading output. Calling it yourself
would bypass the precondition on which the primitive relies. `-O0`
keeps verification enabled, so it's useful for distinguishing a bad
declaration from a bad optimization. It doesn't promise a literal
translation of the source.

## What the compiler can prove

```scheme
(def (read-or (v : :vector) (i : :fixnum) fallback)
  (if ((in-range? 0 (vector-length v)) i)
    (vector-ref v i)
    fallback))
```

On the true branch the receiver is a vector, the index is a fixnum,
and both bounds hold. With `gxc -O` this example lowers to `##vector-ref`.
The false branch doesn't acquire those facts. The same reasoning
applies after a failing branch raises. Arithmetic on known fixnums can
still overflow. An unchecked addition needs a proof of the result's
range or an explicit assertion. Generic mixed arithmetic remains useful.

Append `read-or` to `checks.ss` and recompile. Look in
`checks#__read-or`, past the public entry's vector and fixnum tests.

```scheme
(if (and (##fx>= i '0)
         (##fx< i (##vector-length v)))
    (##vector-ref v i)
    fallback)
```

The two comparisons are still there because they select the result
of the program. What's gone is the *second* range check that a normal
`vector-ref` would perform. This is the difference between simplifying
the implementation and changing the algorithm.

### Which facts survive a call?

Try a variant with a procedure between the test and the load.

```scheme
(def (visit-first (v : :vector) change)
  (when (positive? (vector-length v))
    (begin-annotation (@effect shrink) (change v))
    (vector-ref v 0)))
```

The annotation makes an otherwise opaque effect explicit. Here's the
part of the optimized Scheme after the call.

```scheme
(if (##fx< '0 (##vector-length v))
    (##vector-ref v '0)
    (vector-ref v '0))
```

The old positive length no longer suffices. The compiler has retained
a fast path and a checked fallback. The latter preserves the ordinary
failure if the vector became empty. A store to an element alone would
preserve the length. It might change everything we knew about the
*element*.

For element types, ask what another writer can do between the check
and the read. Under the default [stable storage](./type-semantics.md#stable-storage)
convention, a procedure taking `(v : (Vector :string))` can rely on a
hidden writer replacing one string with another. If a thunk can store
`#f` through a captured alias and you need to detect that at the read,
write `(v : volatile: (Vector :string))`. The entry contract stays in
force, and the compiler retains the string check on the element read.
See [when to use volatile parameters](./type-semantics.md#when-to-use-volatile-parameters)
for both versions of this example.

### Reading a proof in a loop

```scheme
(def (count-zeroes (bytes : :u8vector))
  (let (end (u8vector-length bytes))
    (let loop ((i 0) (n 0))
      (if (< i end)
        (loop (+ i 1)
              (if (zero? (u8vector-ref bytes i)) (+ n 1) n))
        n))))
```

There are two induction variables here. Don't assume that the
compiler proves the same facts about both. `i` starts at zero,
increases by one and is strictly below `end` on the path to the
read. Incrementing it there yields at most `end`. A proof about `n`
would also have to account for the branch that leaves it alone.

Here is the loop body emitted by `gxc -O1 -S`, with generated names
shortened.

```scheme
(if (##fx< i end)
    (let ((next (##fx+ i '1))
          (count (if (zero? (##u8vector-ref bytes i)) (+ n '1) n)))
      (declare (not safe))
      (loop next count))
    n)
```

The comparison becomes `##fx<` and the increment of `i` becomes
`##fx+`. The increment of `n` remains generic. The interesting part
is the read inside the second argument. On the true branch of the
outer `if`, the compiler knows that `0 <= i < end`. The two loop
arguments can run in either order. Computing `next` cannot change
`i` or the length of `bytes`, so the proof still holds at the read.
Writing a `let` to name the byte gives the same unchecked load.

With `(< i (u8vector-length bytes))`, the compiler also emits
`##fx<`, `##fx+` and `##u8vector-ref`. The length observed by the
comparison is a fixnum. On the true branch, that observation suffices
to prove that `i + 1` fits, even if the buffer later shrinks. Reading
the byte requires a stronger guarantee. The index must still be in
bounds at the point of the read.

Now consider replacing the second argument with this expression.

```scheme
(begin
  (begin-annotation (@effect shrink) (change bytes))
  (if (zero? (u8vector-ref bytes i)) (+ n 1) n))
```

Here `change` is a procedure supplied by the caller. The comparison
still says that `i` is less than the saved value of `end`. The effect
invalidates the connection between `end` and the current length of
`bytes`. The read needs a bounds check again.

### Avoiding repeated list checks

A parser often returns a result and the unconsumed input together.
Validating every suffix of a list of length `n` would visit
`n + (n - 1) + … + 1` pairs.

```scheme
(def (take-line (lines : (List :string)))
  (values (car lines) (cdr lines)))

(def (visit-lines (lines : (List :string)) visit)
  (let loop ((rest lines))
    (when (pair? rest)
      (let ((values line after) (take-line rest))
        (visit line)
        (loop after)))))
```

The public entry can check the list once. At `-O1`, the compiler can
prove that `after` is another list of strings from the second result
of `take-line`. Since every recursive call preserves that property,
the call inside the loop needs no scan. Even bare `List` carries a
useful guarantee here. Its tails are finite proper lists.

If a hard contract still traverses a loop argument on a recursive
path, `gxc` can issue `-Wtraversal`. For example, replacing `(loop after)`
with `(loop (advance after))` loses the proof if `advance` has an
unknown result. Check the recursive calls and any writes to the
list before weakening a contract. The warning is enabled by default
in optimized builds. Use `-Wno-traversal` to silence it or `-Werror`
to treat all enabled warnings as errors.

### Specializers and separate compilation

The compiler can also select a specialized implementation of a generic
procedure when the binding and sufficient argument evidence are visible.
`defspecializer` declares an alternative with `for:` naming the generic
operation. Its behavior must agree with the generic operation on that
domain. If no unique best candidate wins, the compiler can keep the
generic call. An ambiguity issues `-Wspecializer` by default.

For a concrete example compile this module as `bulk.ss`.

```scheme
prelude: :gerbil/base
(export #t)

(definstance Counts (Table :string :fixnum))

(def (merge-counts! (xs : (AList :string :fixnum)) (into : Counts))
  (list->hash-table! xs into))

(def (merge-unknown! xs (into : Counts))
  (list->hash-table! xs into))
```

Both calls ask the same library to insert a series of entries.
The generic `list->hash-table!` accepts a soft `(AList K V)` and a
`(Table K V)`. The runtime library also declares a specializer with
a stronger input requirement. Look for these names in `bulk~0.scm`.

| Caller | Implementation selected | Reason |
| --- | --- | --- |
| `merge-counts!` | `fill-typed-alist!` | Each key and value already satisfies the destination contracts |
| `merge-unknown!` | `__list->hash-table!` | The destination is known but the entries still have to be checked as they're inserted |

There's a cost worth spotting. The **public** entry of `merge-counts!`
itself has a hard list contract. An untyped caller may pay for a scan
there. The specialized insertion loop doesn't need to check each entry
again. Putting a hard list contract on every intermediate forwarding
procedure would be a poor optimization if the callers couldn't prove
it. Start with the operation you want to make cheap and look at the
whole call path.

This selection happens in the compiler. It's separate from
[specializing a method for the receiver's class](./object-system.md#runtime-specialization),
which happens at runtime. Supplying another specializer can improve
a call where that declaration is visible. A separately compiled client
that knows only the generic entry must still get the same behavior.

Use `gxc -O0` to verify declarations without the optimizing rewrites.
`gxc -O1`, also spelled `-O`, is the default. Use `gxc -S -s file.ss`
to inspect the generated Scheme. A module's `.ssi` carries the public
interface used during expansion. Both levels also emit a `.ssxi`
with effects and optimization summaries. The compiler requires the
pair for [separate compilation](./type-semantics.md#separate-compilation).
An omitted optimization summary can cost a fast path.

### When the compiler runs out of budget

The compiler reports the first time each limit affects a compilation.
The two limits measure different kinds of work.

| Warning | Option | Default | What happens at the limit |
| --- | --- | ---: | --- |
| `-Wfixpoint` | `-fixpoint-budget N` | 32 | If binding types are still changing after `N` rounds, subsequent rounds can only widen them until they stabilize. |
| `-Winference` | `-inference-budget N` | 16384 | Each proof search can compare up to `N` candidate facts against rule premises. A truncated search keeps established facts and leaves unsettled queries unknown. |

Both options take positive integers. A warning means the compiler
may have missed an optimization. For example, a check stays in place
if its proof needs more work than the search allows. To investigate,
raise the indicated limit and compare the Scheme emitted by `gxc -S`.
Larger budgets can cost compilation time.

Both warnings are enabled by default. Use `-Wno-fixpoint` or
`-Wno-inference` to disable one. The bootstrap build uses `-Werror`
so a new cutoff gets caught during regeneration.

### Following a binding into another module

Look at `optimized/checks.ssi` from the earlier example. Among its
declarations you'll find the following binding.

```scheme
(%#define-runtime width checks#width
  type: (%#ref checks~0~types#width-0)
  macro: @width)
```

The expander sees a runtime name, a reference to a prepared type
object and a transformer for direct calls. The type object can be
constructed by compiled code at the appropriate phase. The importer
doesn't need to expand the entire declaration again.
The number at the end of its name counts the type objects in the module.

In `optimized/checks.ssxi` the compiler sees a different description
of the very same binding. Here is the relevant record with line breaks
added.

```scheme
(declare-type checks#width
  (@lambda 1 #f
    signature: (return: fixnum::t effect: #f arguments: (string::t)
                unchecked: checks#__width origin: checks))
  1)
```

The compiler uses its own representation of types, keyed by identity.
It knows the accepted argument, the result, the alternative entry and
where the declaration came from. This information lets a client reach
the unchecked entry when it has met the preconditions. The absence
of an effect summary isn't a proof of purity.

When investigating a missed optimization, work in this order.

1. Check what the client imported. A syntax error about a dotted name
   happens before compiler inference can help.
2. Check the expanded expression. Is the operation still visible or
   has the program turned it into an indirect call?
3. Check the generated Scheme for the caller *and* the selected worker.
   A test can move between them. Count checks along the execution path.
4. Look for the first operation that invalidates a needed fact. A
   checked store, a splice, a possible shrink and a call through an
   escaping procedure have different consequences.

These files are compiler artifacts. The snippets help you read them,
and their internal syntax can change. Express a public contract in
Gerbil source.

## Limitations and sharp edges

* **Erasure.** A generic procedure doesn't receive a runtime descriptor
  for every type parameter. A checked cast cannot in general establish
  a structural result containing an unknown parameter. Supply a concrete
  boundary or express a conditional result when that's what you mean.
* **Mutation.** A visible write can invalidate a previously established
  fact. A checked binding still has its declared invariant. It needn't
  retain a narrower fact inferred from its previous value. An unknown
  `set-cdr!` can invalidate properness without scanning the tail at the
  splice. A later use that needs a proper list may have to establish
  that fact again.
* **Hidden mutation.** Use [volatile parameters](./type-semantics.md#when-to-use-volatile-parameters)
  when hidden writers can invalidate facts a reader relies on.
  The qualifier applies to that parameter. It doesn't supply
  synchronization or change how other procedures use the object.
* **Bounds.** A call known to shrink a container can invalidate a
  length proof. Code that hides shrinkage across an opaque boundary
  must expose that effect. Concurrent access still needs a protocol.
* **Assertions and raw operations.** `:-`, raw method implementations,
  unchecked accessors, and low-level primitives are escape hatches.
  The compiler is entitled to use the promises you made.
* **Inference.** The compiler doesn't solve arbitrary predicates, prove
  every loop invariant, or reconstruct every higher-order signature.
  Keep a runtime check when the proof is missing. For a dotted name,
  give the expander a type where the name is bound.
