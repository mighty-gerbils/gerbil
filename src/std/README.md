# The standard library

The names in an `import` form identify modules. Some, such as `:std/io`
and `:std/db`, collect related interfaces and implementations in one
place. Others, such as `:std/struct/queue`, belong to a package whose
name is only a prefix. Each package page lists the modules to import.

```scheme
(import :std/iter :std/struct/queue)
(def pending (Queue))
(for (n (in-range 3)) (enqueue! pending n))
(for/collect (n pending) (* n n))    ; => (0 1 4)
(queue-empty? pending)                ; => #t
```

This loop consumes the queue. Use `(in-queue pending)` to leave the
elements in place. The [reference notation](../reference.md#reading-a-signature)
explains the contracts in the module pages.

## Collections and iteration

| Task | Start here |
| --- | --- |
| Traverse sequences, filter elements or write an iterator | [Iteration](iter.md) |
| Work with lists, association lists and property lists | [List processing](list.md) |
| Choose a queue, priority queue, ordered map, LRU cache or option type | [Data structures](struct.md) |
| Index by key or transform tables | [Hash tables](hash.md) |
| Process vectors, growable arrays and byte buffers | [Vectors](vector.md) |
| Reuse allocated objects | [Object caches](cache.md) |
| Compose functions or computations | [Function combinators](func.md), [monads](monad.md), [multiple values](values.md) |
| Randomize order | [Shuffling](shuffle.md) |

## Numbers, text and data formats

| Task | Start here |
| --- | --- |
| Compute with decimals, primes and flonums | [Numbers](number.md) |
| Read clocks, convert dates and set deadlines | [Time](time.md) |
| Work with strings, symbols, filenames or UUIDs | [Strings and paths](string.md) |
| Format values for display | [Formatting](format.md), [pretty printing](format/pretty.md) |
| Match text, expand templates or parse a grammar | [Text processing](text.md) |
| Work with Markdown, Djot, HTML or XML | [Markup languages](text/markup.md) |
| Exchange JSON or CSV, encode bytes or compress data | [Data formats and encodings](encoding.md) |
| Save configuration or transfer a Gerbil object graph | [Serialization](serde.md) |

## I/O, services and concurrency

| Task | Start here |
| --- | --- |
| Read and write streams, files and sockets | [Standard I/O](io.md), [framed messages](io/msg.md) |
| Build network clients and servers | [Networking](net.md) |
| Use SQLite, PostgreSQL or a connection pool | [Databases](db.md) |
| Work with digests, signatures and keys | [Cryptography](crypto.md) |
| Coordinate threads and distribute work | [Synchronization](sync.md) |
| Exchange messages within a process | [Actors](actor.md) |
| Deploy actors across processes and machines | [Ensembles](ensemble.md), [cookbook](ensemble/cookbook.md) |
| Record events and configure destinations | [Logging](log.md) |
| Run a program or interact with the operating system | [Shell commands](shell.md), [operating system interfaces](os.md), [port and process utilities](misc.md) |

## Building and extending programs

| Task | Start here |
| --- | --- |
| Parse options and dispatch commands | [Command-line programs](cli.md) |
| Build libraries and executables | [Build scripts](build-script.md), [build tool](make.md), [build configuration](build-config.md) |
| Check invariants and handle failures | [Assertions](assert.md), [errors](error.md) |
| Test and inspect a running program | [Testing](test.md), [interactive development](interactive.md), [debugging](debug.md) |
| Define methods and use interfaces | [Interfaces](interface.md), [instance syntax](instance.md) |
| Extend syntax, locate source or load bindings dynamically | [Syntax parameters](stxparam.md), [infix syntax](six.md), [source locations](source.md), [dynamic bindings](dynamic.md) |
| Call another language | [C](ffi.md), [C from a header](../lang/c/import.md), [C pointers and structs](ffi/pointer.md), [JavaScript](js.md) |
| Retire a library | [Deprecation notices](deprecation.md) |

For a tour through a working program, start with the
[Guide](../guide/intro.md). See the [runtime reference](../gerbil/runtime/README.md)
for operations already available in the prelude.
