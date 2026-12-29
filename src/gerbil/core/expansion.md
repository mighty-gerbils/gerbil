# Reading prelude expansions

Several exported bindings support the implementation of other macros.
They appear in traces, generated syntax and compile-time metadata.
Start with the corresponding surface form when writing a program.
The names below let you follow the intermediate steps.

For instance, an expansion trace for a typed definition can pass through
`def/c` before the expander sees the underlying definition. Follow that step
to see where a source annotation enters the expanded program.

## Typed bindings {#typed}

The `/c` variants process contracts. Some are the very bindings exported
under the shorter surface names. They share the surface grammar.

| Forms | Work done during expansion |
| --- | --- |
| `def/c`, `def*/c`, `lambda/c`, `case-lambda/c` | Parse formals and result declarations, arrange public and unchecked entries, retain signatures for calls |
| `let/c`, `let*/c`, `letrec/c`, `letrec*/c` | Associate declarations with local names in the scope appropriate to each binding form |
| `alet/c`, `alet*/c`, `and-let*/c`, `cond/c` | Carry information from successful tests into bindings and receivers |
| `do/c`, `do-while/c` | Turn iteration state into typed recursive bindings |
| `do-loop-step`, `do-loop-result` | Choose a step or retain the old binding, and arrange the finish expressions |
| `defclass/c`, `defstruct/c`, `declare-class/c` | Generate the layout operations and publish slot and constructor information |
| `defmethod/c`, `with-receiver` | Supply a method's receiver binding and its class information |
| `with-procedure-signature` | Associate the callable shape with the procedure being expanded |
| `with-procedure-contract`, `with-procedure-unchecked-contract` | Bind the formals with the checks required by the entry, or record the guarantees of a checked caller |

`(do-with-lock lock body ...)` calls `with-lock` with a thunk. The
variants `(do-with-lock lock : T body ...)` and
`(do-with-lock lock :- T body ...)` check or assert the result of the call.

## Applications and references {#applications}

Consider `(panel.source.reading)`. `%%app` sees a call, whereas
`%%ref` sees a name in value position. When a complete dotted name
already has a binding, that binding wins. Otherwise `%%app-dotted`
can treat the final component as a method and `%%ref-dotted` resolves
the path leading to it. In `(set! panel.meter.value n)`, `%%set-dotted!`
selects a setter for the last component. The distinction matters for
an interface slot whose value may itself be callable.

## Checking results {#results}

| Form | Meaning |
| --- | --- |
| `check-nil!` | Pass through a true value, otherwise invoke `nil-dereference!` with the offending source |
| `check-structural-type` | Test the runtime representation and the available component predicates |
| `check-union` | Establish membership in one of the alternatives |
| `checked-erased-type` | Record an obligation where the full type has no runtime predicate. Reject an unsupported check when proof is unavailable |
| `return-contract` | Apply an explicit result check, assertion or compile-time obligation to the producer once |
| `dispatch-result` | Carry a method's established postcondition across a dispatch |
| `check-procedure-result`, `wrap-procedure-result` | Guard the result of an opaque procedure when it is eventually called, preserving supported fixed arities |

`(contract-violation! context contract value)` raises a violation with
the source context, quoted contract and actual value. It also exposes
the failing contract to the compiler. `runtime-contract-violation!`
emits the runtime failure without that additional verification annotation.
`(abort! expr)` records that execution cannot continue normally through
`expr`. It is used around noncontinuable raises. A false promise here can
invalidate reasoning about which paths return.

## Interface dispatch {#dispatch}

1. `definterface-method` creates checked and unchecked procedure
   entries and their direct-call expansions. `defdispatch-rule` keeps
   the procedure available for a first-class reference.
2. `with-formal-bindings` and `with-dispatch-arguments` arrange the
   formal names and actual arguments for the selected entry. A lifted
   check must not evaluate the original argument twice.
3. `with-interface-method-signature` records the call signature.
   `with-interface-checked-method-signature` also identifies the
   unchecked target. `with-interface-unchecked-method-signature`
   describes the implementation reached after the input checks. An
   extension method's body appears only in its unchecked entry, which
   enforces the result contract. The checked entry checks the inputs
   and calls it.
4. `interface-dispatch-method` unpacks the wrapper and invokes the
   resolved operation with the underlying object as receiver. A direct
   unchecked call can expand this dispatch in place.

## Template arguments {#inputs}

In a procedure taking `(Table K V)` and a value of type `V`, recognizing
a table alone cannot establish that the value belongs to that table's
value domain. `template-input-check` obtains the applicable checker
for an unresolved argument. `template-argument` applies it to the
candidate, or wraps a procedure whose result must satisfy the contract.
`with-template-inputs` applies the checks in order and rebinds each
argument to the result, since an interface cast can change the value.
`assume-template-inputs` records the established relationship with
the particular receiver. This allows proven calls to skip the work.

## Plain syntax helpers {#helpers}

| Forms | Expansion |
| --- | --- |
| `~let` | Normalize the binding list and choose the multiple-value binding form |
| `~alet`, `~alet*` | Build parallel or sequential guards using the supplied binding form |
| `~cond`, `~cond-receive` | Expand clauses and pass a successful value to a receiver once |
| `~case`, `~case-test` | Select a dispatch strategy and compare a candidate with `eq?`, `eqv?` or `equal?` according to the datum |
| `~case-dispatch`, `~case-dispatch*`, `~case-dispatch-bsearch` | Map a matched clause index to its body, splitting large sets of alternatives |
| `qq-quote`, `qq-list`, `qq-list*`, `qq-append` | Quote literal segments, build proper or dotted segments and join splices in a quasiquote |
| `~hash-table` | Allocate once with a size hint and insert entries in source order using the supplied constructor |
| `~template` | Interleave literal text and holes, omitting empty literal pieces |

## Expansion-time objects {#metadata}

These bindings are available to transformers. They describe declarations,
distinct from the objects created when the resulting program runs.

| Binding | Use |
| --- | --- |
| `macro-object`, `match-macro` | Supply a transformer or a separate interpretation in a pattern |
| `setq-macro`, `setf-macro` | Recognize assignment to a name or to an application |
| `meta-object`, `runtime-type-info`, `class-type-info` | Associate declaration methods, runtime identity and class layout information with syntax |
| `type-macro`, `type-reference` | Transform a type expression or refer to a type binding by identifier |
| `type-constructor-info`, `default-type-constructor-info`, `type-application-info` | Describe a constructor, its defaults and its applied arguments |
| `type-operation` | Describe the argument positions of an accessor or mutator |
| `type-parameter-info`, `variadic-parameter-info`, `quantified-type-info` | Represent a parameter, a repeated parameter and a signature binding them |
| `union-type-info`, `values-type-info` | Distinguish alternatives from simultaneous results |
| `procedure-type-info`, `lambda-type-info`, `procedure-arm-info` | Describe a callable binding, procedure and individual call shape |
| `procedure-formal-info`, `predicate-formal-info` | Describe a formal and any associated predicate obligations |
| `source-fn-type-info`, `fn-type-info`, `scoped-signature` | Keep the source, resolved contract and lexical context of a callable type |
| `mop-procedure-type-info`, `accessor-type-info`, `mutator-type-info` | Relate a generated operation to the class and slot it implements |
| `predicate-type-info`, `instance-predicate-type-info` | Describe the type established on success of a predicate |
| `interface-info`, `interface-method-type-info`, `interface-satisfiability-predicate-type-info` | Describe a protocol, its methods and a test for implementations |
| `template-info`, `template-interface-info`, `instantiated-interface-info` | Represent a template, its abstract interface and a concrete instance |
| `construction-result` | Carry information about the result of constructing an instance |

`(defmethod-for-meta Name (method arg ...) body ...)` attaches an
expansion-time operation to the named declaration's own method table.
`(@call-meta-object Name (method arg ...))` resolves the declaration
with `syntax-local-value` and invokes that operation. These calls
operate on the declaration, independently of runtime method dispatch.
