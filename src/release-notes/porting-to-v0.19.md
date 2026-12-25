# Porting to Gerbil v0.19

We developed v0.19 on a separate branch so that people could keep
shipping applications on v0.18 while we made source-breaking changes.
If you skipped the development cycle, this guide is for you. It covers
the jump from v0.18.x to [Benko](v0.19.md).

Start by getting the existing program working. You can adopt typed
collections, dotted access and the new service model independently.
Take particular care where the program exchanges data with the outside
world. An old configuration file, a missing option and a
repeated JSON key are all good regression tests.

## Start with a known result

1. Run the program and its tests under v0.18. Keep a few real inputs
   and their expected outputs, including one failure. For a command,
   capture stdout, stderr and the exit status separately. For a library,
   keep a small client that imports its public API.
2. Install [Gerbil v0.19](../guide/README.md) in a separate prefix if
   you need both versions. On x86-64 Linux we recommend GCC 15 or
   newer for guaranteed tail calls between split C entry points.
3. Check `gerbil.pkg` and `build.ss`. Port dependencies before their
   clients. Check for local package links and old directories on
   `GERBIL_LOADPATH` if a procedure appears to have yesterday’s signature.

From the project directory, check the tools and the dependency list.

```sh
command -v gerbil gxi gxc
gerbil version
gerbil deps
```

Once the dependencies name versions that support v0.19, rebuild the
project from source. Use your own module directory in place of `myapp`.

```sh
gerbil clean
gerbil deps install
gerbil build
gerbil test myapp/...
gerbil env gxi
```

`gerbil env` brings the project’s executables and libraries into scope.
A clean build of the application alone cannot repair an installed
dependency compiled against v0.18. Rebuild that dependency too.

If you package compiled modules yourself, ship the expansion interface
(`.ssi`) and compiler summary (`.ssxi`) together with the loadable code.
Even `gxc -O0` produces a summary. Remove `-no-ssxi` from custom commands
and retire handwritten `ssi:` targets in `:std/make` builds. A Gerbil
module that exposes the bindings gives the compiler the information
it needs. See [Building a project](../dev/build.md) and
[Packages and dependencies](../guide/package-manager.md).

## Port one module end to end

Here is a typical v0.18 procedure. It formats one score from a JSON object.

```text
(import :std/text/json :std/format)

(def (score-line text)
  (let (row (string->json-object text))
    (format "~a scored ~a" (hash-ref row "name") (hash-ref row "score"))))
```

If the rest of the application expects hash tables, preserve that
representation while porting the reader. Here is the v0.19 version.

```scheme
(import :std/encoding/json :std/format)

(def score-options (JSONReadOptions object-as-hash: #t))

(def (score-line text)
  (let (row (string->json text score-options))
    (format "%a scored %a" (hash-ref row "name") (hash-ref row "score"))))

(score-line "{\"name\":\"Ada\",\"score\":0}")  ; => "Ada scored 0"
```

Three things changed. JSON moved to `:std/encoding`, the reader takes
an options object and the format directives start with `%`. Keeping
`hash-ref` also keeps an important failure mode. If the score is
missing, the lookup raises an error. Replacing it with a lookup that
returns `#f` would quietly print the wrong score.

## Find the new import

Look in `import` forms, `for-syntax` imports, `#lang` lines, re-exports
and build specifications. A string search is a useful first pass.

```sh
git grep -nE '(:std/|:gerbil/gambit|#lang|no-ssxi|ssi:)' -- '*.ss' '*.scm' '*.proto'
```

The tables below give starting points for common v0.18 imports.
A package overview may describe several modules. Import the module
that exports the binding you need.

### Collections and utilities

| v0.18 | v0.19 | Check at the call site |
| --- | --- | --- |
| `:std/misc/list` | [`:std/list/list`](../std/list/list.md) | Many ordinary list operations are already in the prelude. |
| `:std/misc/list-builder` | [`:std/list/list-builder`](../std/list/list-builder.md) | Use a builder to accumulate a list in order. |
| `:std/misc/alist`, `:std/misc/plist` | [`:std/list/alist`](../std/list/alist.md), [`:std/list/plist`](../std/list/plist.md) | Keep the distinction between copying and mutating operations. |
| `:std/misc/walist` | [`:std/list/walist`](../std/list/walist.md) | Choose a persistent or mutable wrapper. Look up with `waget` or `waref` and update with `waput` or `waput!`. |
| `:std/misc/hash` | [`:std/hash/misc`](../std/hash/misc.md) | `hash-ref/default` becomes `hash-ref/else`. The fallback is still a thunk. |
| `:std/hash-table` | [`:gerbil/runtime/hash`](../gerbil/runtime/hash-tables.md) | Ordinary `hash-` procedures are in the prelude. Check concrete type tests. |
| `:std/misc/queue`, `:std/misc/deque` | [`:std/struct/queue`](../std/struct/queue.md), [`:std/struct/deque`](../std/struct/deque.md) | Use `(Queue)` and `(Deque)`. Check iteration for consumption. |
| `:std/misc/pqueue` | [`:std/struct/pqueue`](../std/struct/pqueue.md) | Use `PQueue`. `pqueue-contents` becomes `pqueue->list`, which gives heap order. |
| `:std/misc/rbtree`, `:std/misc/lru` | [`:std/struct/rbtree`](../std/struct/rbtree.md), [`:std/struct/lru`](../std/struct/lru.md) | Constructors include `RBTree` and `LRUCache`. |
| `:std/misc/dag` | [`:std/struct/dag`](../std/struct/dag.md) | Import `walk-dag` here. |
| `:std/misc/vector`, `:std/misc/evector` | [`:std/vector/vector`](../std/vector/vector.md), [`:std/vector/extensible`](../std/vector/extensible.md) | `evector-push!` becomes `ExtensibleVector-push!`. Check the fill pointer separately from capacity. |
| `:std/misc/bytes` | [`:std/vector/u8vector`](../std/vector/u8vector.md) | Check signedness, byte order and width. `n-bits->n-u8` moved to `:std/number/misc`. |
| `:std/misc/number`, `:std/misc/decimal`, `:std/misc/prime` | [`:std/number/misc`](../std/number/misc.md), [`:std/number/decimal`](../std/number/decimal.md), [`:std/number/prime`](../std/number/prime.md) | Choose the numeric module explicitly. |
| `:std/misc/func`, `:std/misc/shuffle` | [`:std/func`](../std/func.md), [`:std/shuffle`](../std/shuffle.md) | These are top-level modules now. |
| `:std/sort` | [Prelude list sorting](../gambit-doc/pairs-and-lists.md#list-sort-list-sort) | For lists, `(sort xs <)` becomes `(list-sort < xs)`. The predicate comes first. Review vector sorts separately. |

### Text and data formats

| v0.18 | v0.19 | Check at the call site |
| --- | --- | --- |
| `:std/misc/string` | [`:std/string/misc`](../std/string/misc.md) | Replace `str` and `str-format` with [formatting](../std/format.md) or string templates. |
| `:std/misc/path`, `:std/misc/symbol` | [`:std/string/path`](../std/string/path.md), [`:std/string/symbol`](../std/string/symbol.md) | Symbolic comparisons no longer need a name cache. |
| `:std/misc/uuid` | [`:std/string/uuid`](../std/string/uuid.md) | Use `UUID`, `UUID?` and `equal?`. |
| `:std/misc/text`, `:std/misc/template` | [`:std/text/include`](../std/text/include.md), [`:std/text/template`](../std/text/template.md) | The writer now comes first in `write-template`. |
| `:std/text/json` | [`:std/encoding/json`](../std/encoding/json.md) | Choose the representation of objects explicitly when old callers expect tables. |
| `:std/text/base58`, `:std/text/base64`, `:std/text/hex` | [`:std/encoding/base58`](../std/encoding/base58.md), [`:std/encoding/base64`](../std/encoding/base64.md), [`:std/encoding/hex`](../std/encoding/hex.md) | Test padding and alphabet choices against existing data. |
| `:std/text/csv`, `:std/text/zlib` | [`:std/encoding/csv`](../std/encoding/csv.md), [`:std/encoding/zlib`](../std/encoding/zlib.md) | Check the input and output types of your entry points. |
| `:std/text/utf8`, `:std/text/utf16`, `:std/text/utf32` | [`:std/encoding/utf8`](../std/encoding/utf8.md), [`:std/encoding/utf16`](../std/encoding/utf16.md), [`:std/encoding/utf32`](../std/encoding/utf32.md) | Use `utf8-decode` if you need a `UTF8Error` with an offset. |
| `:std/protobuf/proto` | [`:std/encoding/protobuf/lang`](../std/encoding/protobuf/lang.md) | Update `#lang` in schemas and rebuild their clients. Keep wire field numbers stable. |
| `:std/parser` | [`:std/text/parser/ebnf`](../std/text/parser/ebnf.md) | Start here for `deflexer` and `defparser`. See the [other parser modules](../std/text/parser.md) for lower-level operations. |
| `:std/markup/html`, `:std/markup/xml` | [`:std/text/markup/html`](../std/text/markup/html.md), [`:std/text/markup/xml`](../std/text/markup/xml.md) | Readers return typed nodes. Rewrite tree walks that assume pairs. |
| `:std/markup/tal` | [`:std/text/markup/tal`](../std/text/markup/tal.md) | Check parsing and escaping against rendered fixtures. The SXML TAL modules are gone. |
| `:std/config` | [`:std/format`](../std/format.md) and [serialization](../std/serde.md) | Decide how to read existing files and supply defaults before changing the writer. |

If you call [Protobuf wire I/O](../std/encoding/protobuf/io.md) directly,
replace `buf.read-field` and `buf.write-field` with `buf.read-field-header`
and `buf.write-field-header`. The corresponding procedures are now
`BufferedReader-read-field-header` and `BufferedWriter-write-field-header`.
The new names distinguish a wire header from Serde’s field operations.
The wire encoding is unchanged.

### Services, tools and concurrency

| v0.18 | v0.19 | Check at the call site |
| --- | --- | --- |
| `:std/getopt` | [`:std/cli/getopt`](../std/cli/getopt.md) | Check omitted options, command paths and exit status. |
| `:std/logger` | [`:std/log`](../std/log.md) | Define sources in libraries and configure sinks in the application. |
| `:std/misc/channel`, `:std/misc/completion` | [`:std/sync/channel`](../std/sync/channel.md), [`:std/sync/completion`](../std/sync/completion.md) | `channel-sync` sends one message. Use `channel-sync*` for a batch. |
| `:std/misc/wg`, `:std/misc/threads` | [`:std/sync/wg`](../std/sync/wg.md), [`:std/sync/threads`](../std/sync/threads.md) | Check worker lifecycle and joins. |
| `:std/misc/atom`, `:std/misc/barrier`, `:std/misc/rwlock` | [`:std/sync/atom`](../std/sync/atom.md), [`:std/sync/barrier`](../std/sync/barrier.md), [`:std/sync/rwlock`](../std/sync/rwlock.md) | Look for `AtomicCounter`, `Barrier?` and `RWLock?`. |
| `:std/misc/timeout` | [`:std/time/timeout`](../std/time/timeout.md) | Replace `make-timeout` according to whether the caller needs a duration or an absolute deadline. |
| `:std/net/socket`, `:std/net/bio` | [`:std/io`](../std/io.md) | Use [stream or datagram sockets](../std/io/socket.md) and buffered readers and writers. |
| `:std/net/httpd` | [`:std/net/http/server`](../std/net/http/server.md) | Port the request handler, response and routing together. |
| `:std/db/dbi`, `:std/db/conpool` | [`:std/db`](../std/db.md) | Wrap the driver with `new-db` or `new-cached-db`. See [connection pools](../std/db/connpool.md). |
| `:std/foreign` | [`:std/ffi`](../std/ffi.md) | Rewrite `begin-ffi` blocks as declarations. Review native types and lifetimes. |
| `:std/actor-v18/…` | [Actors](../std/actor.md) and [Ensembles](../std/ensemble.md) | Migrate the protocol and deployment together. |

Some modules remain where they were. For example, `:std/misc/process`
still provides `run-process`. Use [`:std/os/process`](../std/os/process.md)
when you need a process handle and explicit control over its lifetime.
A blanket replacement of `:std/misc/` will break working code.

## Decide which behavior to preserve

### JSON objects, missing fields and duplicate names

In v0.18 the default object was a hash table. In v0.19 it is a
[wrapped association list](../std/list/walist.md), or walist. A
walist preserves input order and every occurrence of a name. That
difference matters if a producer repeats a name.

```scheme
(import :std/encoding/json :std/list/walist)

(def sample "{\"score\":42,\"score\":37}")
(def row (string->json sample))
(walist->list row)                           ; => (("score" . 42) ("score" . 37))
(waget row "score")                          ; => 42

(def as-table (JSONReadOptions object-as-hash: #t))
(hash-ref (string->json sample as-table) "score")  ; => 37
```

If a repeated name makes the record ambiguous for your application,
set `reject-duplicates: #t` in `JSONReadOptions`. Test this case at
every boundary where different services read the same document.

| v0.18 | v0.19 |
| --- | --- |
| `string->json-object`, `json-object->string` | `string->json`, `json->string` |
| `bytes->json-object`, `json-object->bytes` | `u8vector->json`, `json->u8vector` |
| `port->json-object` | `read-json` to read a value from a port or buffered reader |
| `read-json-key-as-symbol?` | `key-as-symbol:` in `JSONReadOptions` |
| `read-json-array-as-vector?` | `array-as-vector:` in `JSONReadOptions` |
| `read-json-object-as-walist?` | `object-as-hash:` with the **opposite** boolean |
| `write-json-sort-keys?` | `sort-keys:` in `JSONWriteOptions` for hash tables. Walists keep their order. |

`string->json` and `u8vector->json` accept a positional options object
and expect one complete document. The old `port->json-object` also checked
for trailing input. To keep that check on a bounded text file, use
`(string->json (read-all-as-string port))` with
[`:std/misc/ports`](../std/misc/ports.md). For a sequence of values,
keep a single buffered reader and call `read-json` repeatedly. It reads
one value at a time and also accepts options as keywords. See
[JSON](../std/encoding/json.md).

An absent name, JSON `false` and JSON `null` are three distinct cases.
`waget` returns `#f` for an absent name as well as a stored false value.
Use `wakey?` to test presence. JSON `null` decodes to `#!void`.

### Output that other programs consume

Check format strings in log calls and error paths as well as the ones
that print your normal output. Literal [format strings](../std/format.md)
are checked during expansion. A format string read from a file is checked
when used.

| v0.18 | v0.19 | Meaning |
| --- | --- | --- |
| `~a`, `~s` | `%a`, `%s` | Display a value or write its representation. |
| `~%` or `~n` | `\n` in a string literal | Emit a newline. |
| `~~` | `~` | Emit a tilde. |
| `%` in ordinary text | `%%` | Emit a percent sign. |
| `~x`, `~o`, `~b` | `%x`, `%o`, `%b` | Format an integer in another base. |

A runtime template is a different API. The old `apply-template`
returned a string. Pass `#f` as the first argument of `write-template`
to keep that behavior. Use `#t` to print, or supply an output port or
buffered writer.

```scheme
(import :std/format :std/text/template)

(format "%a %d%%" "progress" 75)                 ; => "progress 75%"
(write-template #f "Hello ${who}" who: "Ada")    ; => "Hello Ada"
```

The prelude now supplies `read-file-string`, `read-file-u8vector` and
`write-file-string`. Remove explicit imports of these names from
[`:std/misc/ports`](../std/misc/ports.md). `write-file-string` no
longer appends a newline. Include the final `\n` yourself if your file
format calls for it.

### Regular expressions and markup

For an old `:std/pregexp` call, first check which features and which
result the caller uses.

- For a yes or no answer use `rx-match?`. For matched strings, including
  capture groups, use `rx-search`. Compile reusable patterns once.
- `rx-match` gives a vector of **byte offsets**. For example,
  `(rx-match (compile-rx "x") "λx")` returns `#(2 3)`. The character
  index of `x` is 1. Passing those byte offsets to `substring` is a bug.
- Patterns exported by the [URL](../std/net/url.md) and
  [address parser](../std/net/address/parser.md) modules are compiled
  `rx` objects. Update consumers even if they never compile a pattern.
- `rx` supports lookahead and lookbehind without captures inside the
  assertion. A [backreference](../std/text/rx.md#backreferences) to a
  group with a small, finite set of possible matches can also work in
  the default engine. For general backreferences pass `backreferences: #t`
  or a positive step limit to `compile-rx`. Exhausting the budget raises
  `RxLimitExceeded`, which is distinct from finding no match.
- To keep the old replacement and split procedures or character offsets,
  install `:clan/pregexp`. Compare the [two engines](../std/text/rx.md)
  before translating a pattern.

When you port an SXML consumer, inspect the tree as well as the
rendered output. The HTML parser can insert implied elements, and
XML names carry namespace information. The deprecated
[`:std/text/markup/sxml`](../std/text/markup/sxml.md) package can help
stage a migration. Port a parser and its tree visitors together.

### Tables, queues and channels

Use `hash-table?` to ask whether a value is a Gerbil table instance.
`HashTable?` tests the concrete general-purpose type. In particular,
a string table is a `StringTable`.

```scheme
(import :gerbil/runtime/hash)

(def by-name (make-hash-table-string))
(hash-table? by-name)  ; => #t
(HashTable? by-name)   ; => #f
(StringTable? by-name) ; => #t
```

If a procedure accepts all [tables](../gerbil/runtime/hash-tables.md),
a parameter such as `(h : (Table K V))` in a definition quantified
over `{K V}` expresses that intent. A raw Gambit table needs explicit
adaptation. Wrapping existing storage in a narrower interface does
not validate its contents or prevent writes through an alias.

For a FIFO queue, replace `make-queue` with `make-Queue` or use the
`Queue` constructor. `queue?` becomes `Queue?`. If a library accepts
both ordinary and specialized queues, use the template in its signature.

```scheme
(import :std/struct/queue :std/iter)

(def {T} (pending-items (q : (QueueOf T)))
  (for/collect (item (in-queue q)) item))

(definstance Jobs (QueueOf :string))
(def jobs (Jobs))
(enqueue! jobs "build")
(pending-items jobs)  ; => ("build")
(queue-length jobs)   ; => 1
```

Direct iteration drains a queue. Check diagnostic code that prints
the pending jobs before a worker runs. Use `in-queue` to walk the live
queue or `queue->list` to take a snapshot. For a priority queue,
`in-pqueue` visits items in priority order without removing them.

For channels, `(channel-sync ch x)` still sends one message. Change
`(channel-sync ch x y)` to `(channel-sync* ch x y)` and
`(apply channel-sync ch messages)` to `(apply channel-sync* ch messages)`.
Sending a list as one message is different from sending its elements.

### Command lines and logs

[Getopt](../std/cli/getopt.md#migrating-from-the-previous-getopt) omits
an absent option with no default from the result table. An old
`(hash-ref options 'verbose)` can now raise. Use `hash-get` if absence
means false, `hash-key?` to distinguish absence, or `default: #f` in the
specifier if the key must exist. Forwarding an omitted keyword now lets
the receiving procedure supply its own default.

Test `-` as a positional argument, nested commands and invalid options.
With `exit-on-error: #t`, `call-with-getopt` exits with status 2 on
usage errors. Update shell tests that expect 1.

When migrating logging, define a [named source](../std/log.md) per
component. Configure levels and sinks once at application startup.
Check both that expected records reach the sink and that importing a
library twice through different paths does not duplicate output.

## Update declarations at module boundaries

Remove imports of the old `:std/contract` shim. The ordinary Gerbil
prelude supplies `using`, typed bindings and the
[contract forms](../gerbil/core/contracts.md). The old `:gerbil/gambit`
shim is gone too. Check the [Gambit bindings](../gambit.md) for what
the prelude already exports.

| If the old code says | Decide what the declaration promises |
| --- | --- |
| `(xs : :list)` | Write `(xs : List)` for a proper list of arbitrary elements, or `(xs : (List T))` for elements of type `T`. |
| `(xs :~ (list-of? string?))` | Use `(xs : (List :string))` when the requirement is a list of strings. Keep a predicate if it expresses a stronger condition. |
| `(x :? T)` | This still works. It abbreviates `(x : (Maybe T))` and accepts `#f`. |
| `(f : :procedure)` | Keep it if all you know is that `f` is callable. Use `(f : (Fn (:string) :fixnum))` if your protocol takes a string and returns a fixnum. |
| `=> :values` | Specify the actual results, for example `=> (Values :symbol :fixnum)`. Omit the declaration if the number of results varies and you cannot express it. |
| `=> :void` | Callers should disregard the result. If clients consume it, declare what the procedure actually returns. |

Suppose the port fails on a dotted name. The expander has to choose
the accessor before compiler inference runs. Give it a checked binding
where the value enters your code.

```scheme
(defstruct Job ((name : :string)))

(def (job-label obj)
  (using (obj : Job)
    obj.name))

(job-label (Job "build"))   ; => "build"
```

The same pattern works with `(let (job obj : Job) job.name)`. When
you control the signature, put the contract on the argument directly.

```scheme
(def (job-label (job : Job))
  job.name)
```

For an [interface extension](../gerbil/core/interfaces.md#definterface-extension-method),
import the module that defines the extension at runtime. Rebuild that
module before its clients. Its `.ssi` now records the implementing
procedure, so a prefixed import works and a similarly named local
procedure cannot capture a dotted call.

If you used `:std/sugar` to access methods, start with [dotted access](../guide/type-system.md#dotted-access).
For other helpers, check the [prelude macro index](../gerbil/core/macros.md)
one binding at a time. For a former `:std/generic` operation, decide
whether an [interface](../gerbil/core/interfaces.md) or a
[dynamic method](../guide/object-system.md) matches how clients extend it.

A few tempting shortcuts can change the contract.

- `:-` is an assertion. Only use it when the invariant is established
  elsewhere. If a checked result fails to compile, look for a missing
  return path or an imprecise declaration on the producer first.
- A check on `(List T)` can traverse the list. Put it at the boundary
  that accepts untrusted input. Avoid checking each successive tail
  again inside a loop. A soft `:^` declaration supplies conditional
  information and cannot replace required validation.
- When another procedure or thread can change a typed value through
  an alias, review the [stable storage and volatility rules](../guide/type-semantics.md#when-to-use-volatile-parameters).
  In particular, test reads on both sides of the operation that may
  change the value.

See [The type system](../guide/type-system.md) for worked examples and
[Optimizing Gerbil](../dev/optimizing.md) for inspecting generated code.

### Check custom constructors and compiled callers

At `-O1`, [constructor analysis](../gerbil/core/objects.md#constructor-analysis)
rejects a constructor that leaves a required slot unwritten on every
normal return. A `-Wconstructor` warning means the compiler couldn’t
verify every path. Check delegated initialization before suppressing a
warning.

If you reload procedures at the REPL, rebuild the compiled callers too.
A fast call can jump into an incompatible entry point and crash the
process. For a development build, set `GERBIL_BUILD_NO_FAST_CALL=1`
before a clean build or compile individual callers with `-no-fast-call`.
[Clean and rebuild](../tools/gxc.md#reloading-compiled-callers) again
when you switch back.

## Port resources and services

### Check connections and redirects

With [PostgreSQL](../std/db/postgresql.md), `ssl: #t` requires TLS and
the default client context now checks the server certificate against
system trust roots. If you use a private CA, supply a client context
with `ssl-context:`. TLS remains off by default.

The HTTP client drops authorization headers and cookies when a redirect
changes origin. Check clients that used a redirect to carry credentials
to another host.

### Keep one owner for each stream

Start at the point where a file, socket or port enters the application.
Use [`:std/io`](../std/io.md) to obtain the reader or writer your
procedure needs. Keep a buffered reader across related reads. A parser
can have bytes waiting in that buffer even when the underlying input
has reached EOF.

```scheme
(import :std/io :std/encoding/json)

(def (read-pair input)
  (with-buffered-reader (in input)
    (let* ((a (read-json in))
           (b (read-json in)))
      [a b])))

(read-pair "42 37")                 ; => (42 37)
(read-pair (string->utf8 "42 37"))  ; => (42 37)
```

A string here is **input text**. For a pathname, open a file reader
with `call-with-file-reader`. Use `io-copy!` with a reader and writer
where the old program used `copy-port`. Check who closes each accepted
socket on normal return, timeout and exception. The
[network tutorial](../tutorial/proxy/README.md) shows a bidirectional relay.

### Move a service one boundary at a time

- **HTTP clients.** `:std/net/request` remains a compatibility module.
  Prefer [`:std/net/http/client`](../std/net/http/client.md) in new
  code. `Request-content` consumes the remaining body and closes the
  request. Close explicitly if you stop after reading the status.
- **HTTP servers.** Start with one route. Pass its handler a `Request`
  and a `ResponseHandler`, and complete each request once. If a module
  imports both client and server, prefix one import because both
  export a `Request` type. The [loopback example](../std/net/http.md)
  exercises both ends.
- **Databases.** [SQLite](../std/db/sqlite.md) and
  [PostgreSQL](../std/db/postgresql.md) open drivers. Wrap the driver
  in a `DB` and close the wrapper when finished. `db.query` collects
  the result. Keep the statement open throughout iteration if you
  stream the rows instead. Test a failed transaction as well as a
  successful one.
- **Actors.** Port the [local messages](../std/actor.md) first. Give
  each protocol a name and separate operations that need different
  permissions. Move to a Host and a service handle once the local
  tests pass. Replace assumptions about shared cookies and registry
  names with explicit identities, addresses and
  [capability grants](../std/ensemble/ucan.md). The
  [key-value store](../tutorial/kvstore/README.md) shows both stages.
- **C bindings.** Compile [`:std/ffi`](../guide/ffi.md) modules for
  the C target before loading their clients. For each old `begin-ffi`
  block, list the exported bindings. Use `def-C-lambda` for a C
  prototype or `def-C` for a typed Gerbil procedure with a C body.
  Check signedness, ownership and the lifetime of every pointer
  across the boundary.

## Declare external packages

For a project, record dependencies in `gerbil.pkg`. For example, a
program that uses `pregexp-split` can keep its regular expressions
and move from `:std/pregexp` to `:clan/pregexp`.

```sh
gerbil deps add git.cons.io/mighty-gerbils/gerbil-pregexp
gerbil deps install
```

| Package | What to change |
| --- | --- |
| [gerbil-pregexp](https://git.cons.io/mighty-gerbils/gerbil-pregexp) | Import `:clan/pregexp`. |
| [gerbil-srfi](../guide/srfi.md) | Change imports such as `:std/srfi/1` to `:srfi/1`. Check the package’s library index for the numbers you use. |
| [gerbil-r7rs](../guide/r7rs.md) | Use `#lang :scheme/r7rs` for a Scheme library or `gerbil env gxi --lang :scheme/r7rs` for the REPL. |

Commit the resulting package declaration with the source changes.
Verify the build in a fresh project environment so an undeclared
dependency in your personal installation cannot hide a missing import.

If the port requires v0.19, add `gerbil: (from: "0.19")` to `gerbil.pkg`.
A Git tag such as `@v0.19` selects a revision of your package. The
[release range](../guide/package-manager.md#choosing-a-gerbil-release-range)
describes which Gerbil versions can build that revision.

Keep your modules out of the reserved `:gerbil` namespace. A package
can [add a module under `:std`](../guide/module-system.md#reserved-names-and-standard-library-overlays),
but replacing a shipped module can break already compiled callers.
Use your own namespace for a fork.

## Review the port

A good handoff for a colleague or a coding agent identifies the
version being ported, a working v0.18 command, expected results and
the application’s compatibility requirements. This checklist works
one module at a time.

1. List the module’s imports and exports. Check renamed bindings,
   macros used at expansion time and any public types passed to clients.
2. Make the smallest change that preserves the observable behavior.
   Record deliberate changes such as a new on-disk format separately.
3. Run the module’s tests and at least one client. Exercise a missing
   value, a false value, empty input and a failure path where relevant.
4. Compare serialized bytes, printed output and command exit codes
   with the v0.18 fixtures. A round trip through two new procedures
   cannot show whether either still understands yesterday’s data.
5. Check both interpreted scripts and compiled programs that you ship.
   Report the commands run and any untested platforms or dependencies.

Once the port is green, introduce more precise types where they
clarify an interface or remove a repeated check. Keep those changes
separate so that you can review their effect on the program.
