# The Compiler

The compiler takes an expanded Gerbil module, verifies its declarations
and generates Scheme for Gambit. A module also publishes information for
other compilations. This is how a call to an imported procedure can be
checked and optimized without expanding the provider's source again.

Use [gxc](../../tools/gxc.md) to compile from the shell. Use
[the driver API](driver.md) to write a build tool. The example below
stops before invoking Gambit, so you can examine exactly what Gerbil
has decided.

## Following a call

Save this module as `step.ss` in a scratch directory.

```scheme
package: demo
(export incr)
(def (incr (x : :fixnum)) (+ x 1))
```

```sh
gxc -S -O0 -d o0 step.ss
gxc -S -O1 -d o1 step.ss
diff -u 'o0/demo/step~0.scm' 'o1/demo/step~0.scm'
```

The difference in this example is intentional. `-S` emits Scheme and
the interface files. `-s` keeps the Scheme when also invoking Gambit.
Use the C target for this comparison.

The public entry checks `fixnum?` and calls the implementation with the
checked argument. Here is the relevant part of the generated Scheme,
with local names shortened and redundant bindings omitted.

```scheme
;; -O0
(define demo/step#__incr
  (lambda (x) (+ x 1)))

;; -O1
(define demo/step#__incr
  (lambda (x)
    (let ((sum (##fx+? x 1)))
      (if sum sum (+ x 1)))))
```

The checked argument establishes that both operands are fixnums. It
does **not** establish that the result fits. `##fx+?` returns `#f` on
overflow. Zero is true in Scheme, so the fast path also handles `-1`
correctly. If you have evidence that the sum fits, the compiler can use
`##fx+` directly. An unchecked assertion about the sum transfers that
obligation to the programmer.

A caller with proof that its argument is a fixnum can reach the
implementation directly. The public entry still exists for an unknown
caller. Generated names such as `__incr` in this listing describe the
compilation, not an API to depend on.

## The files in a module build

| File in the example | Consumer and purpose |
| --- | --- |
| `demo/step.ssi` | The expander reads the module interface, including phase information and bindings for macro expansion. |
| `demo/step.ssxi` | The compiler reads declarations and summaries for separate compilation. |
| `demo/step~0.scm` | Gambit compiles the runtime definitions. |
| `demo/step~1.scm` | Code needed at expansion time. A module can have further phases. |
| `demo/step.scm` | Module loading and initialization. |
| `static/demo__step.scm` | Scheme used when linking the module into a program. |

The exact set of files depends on the module and options. Both optimization
levels produce `.ssxi`. An installed module's interface and optimizer
information belong to the same build. Rebuild the provider when one is
missing or stale. Copying an old sidecar can give clients a description
of a different program.

The initialization of a phase section is long, but it runs once: it makes the
quoted identifiers, type descriptions and expanders that the module exports
to later phases. Each call in it would be a return point in one C function, and
the C compiler needs memory in proportion. When `gxc` compiles a phase section
to native code, it therefore writes such expressions as constant vectors, which
`gx#phase-quotes` and `gx#phase-value` in the expander evaluate in place.
Procedures, conditionals and anything else that it doesn't recognize remain
Scheme. `gxc -S` and the JavaScript target always show ordinary Scheme.
`phase-value-code` in [compile.ss](compile.ss) describes the encoding. Compiled
modules depend on it, so a changed encoding needs new procedure names.

## Verification and optimization

The [expander](../expander/README.md) has already determined which binding
each reference denotes. A local `+` is free to do something entirely
different. A rewrite for numeric addition depends on the operation
identified by the binding.

1. The driver establishes a target, fixnum bounds and output policy. It
   expands the source and follows the module's imports at their phases.
2. The compiler collects declarations, calls, writes and method
   implementations. It loads the facts exported by providers, including
   the declarations of builtins.
3. It infers predicate summaries and refines types. A call may supply new
   evidence about a procedure whose definition appeared earlier. Refinement
   repeats while relevant facts change, subject to a budget.
4. It checks component operations, argument and result contracts, and the
   evidence available on each control-flow path. A checked input may need
   a runtime test. A nominal output declaration requires proof at each
   normal exit. See [return types](../../guide/type-semantics.md).
5. With optimization enabled it also specializes methods, lifts eligible
   procedures and rewrites calls. It can select an unchecked entry, remove
   a proved check, or use a more specific primitive. The code generator
   emits the resulting program for each phase.

`-O0` still verifies the source. It is useful for distinguishing a rejected
declaration from a problem introduced by an optimization. Compare the
[interpreter's result checks](../interpreter.md#results-and-tail-calls)
before relying on a program that has only been run under `gxi`.

## Diagnosing a missed optimization

Start at the **consumer** in the generated Scheme. A guard in a public
wrapper says little about a call that bypasses it. Look for the actual
call or primitive, then trace the facts needed there.

- Is the type visible through the imported signature? A procedure
  returning `:void` provides no useful result evidence.
- Did a write invalidate a fact about the contents or length? A stable
  binding and a stable object are different promises.
- Is the evidence available on every incoming path? A check on one
  branch need not survive a join.
- Does a contract traverse a whole structure? Use `-Wtraversal` to
  investigate repeated scans. Use `-Werror` to stop on enabled warnings.

The [type system guide](../../guide/type-system.md#what-the-compiler-can-prove)
works through bounds, list traversals, specializers, inference budgets
and separate compilation. Increase `-fixpoint-budget` or `-inference-budget`
for an experiment, then inspect the output again. More iterations cannot
supply an invariant absent from the source.

## Working on a pass

The compiler is a collection of traversals over the expanded language.
A compile method dispatches on the head of a core form. A visitor can
collect information without rebuilding the tree. A transform returns
new syntax, usually reusing the inherited traversal for all unchanged
forms. This distinction matters for nested lambdas, annotations and
module boundaries.

| Question | Where to start in the compiler |
| --- | --- |
| How does a form reach a method? | [Method definitions](method.ss) and [shared traversal state](base.ss) |
| What is checked even with optimization disabled? | [Source verification](optimize.ss) and [component operations](contract.ss) |
| How does a fact reach its use? | [Inference rules](inference.ss), [proofs](optimize-proof.ss) and [control flow](optimize-flow.ss) |
| What changes a call or loop? | [Calls](optimize-call.ss), [arithmetic](optimize-arithmetic.ss) and [loops](optimize-loop.ss) |
| How does a fact cross a module boundary? | [Optimizer metadata](ssxi.ss) and [builtin declarations](../builtin.ssxi.ss) |
| Where does Scheme come from? | [Code generation](compile.ss) and [the driver](driver.md) |
| What is different for JavaScript? | [Its library and programs](js.ss) |

When adding an operation with familiar semantics, look first at the
declarations for its siblings. A rule attached to a binding also works
when an importer renames it. Matching a symbol by spelling would conflate
unrelated bindings.
