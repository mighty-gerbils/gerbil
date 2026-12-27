# Protobuf definition forms

These forms declare messages, field types and enums in Gerbil. Field numbers
identify fields on the wire and must remain distinct within a message.

These forms are useful when Gerbil owns the definition. For an existing schema
shared with other languages, the [Protobuf prelude](lang.md) lets you keep the
original declarations as the source.

```scheme
(import :std/encoding/protobuf/macros)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`enum-type`](#enum-type) | Compile-time description of an enumeration and its wire representation. |
| [`message-type`](#message-type) | Describes a message type for use in field declarations and generated codecs. |
| [`message-type-info`](#message-type-info) | Holds the information the expander needs to generate access to message fields. |
| [`package`](#package) | Tracks names declared together in a Protocol Buffers package. |
| [`scalar-type`](#scalar-type) | Associates a scalar field type with its wire tag and codec. |
| [`type`](#type) | Common compile-time representation for types recognized in a schema. |
| [Scalar types](#scalar-types) | Specify the encoding of scalar fields. |
| [`defenum`](#defenum) | Generate a named enumeration and its wire conversions. |
| [`defmessage`](#defmessage) | Generate a message type and the methods for its wire representation. |
| [`defmessage-type`, `defmessage-impl`](#defmessage-type-defmessage-impl) | Declare a message, then define it, for messages that refer to each other. |
| [`defpackage`](#defpackage) | Bind a schema package so its declarations can be referred to by name. |
| [`defscalar-type`](#defscalar-type) | Register a scalar name and its binary I/O operations at expansion time. |
| [`protobuf-in`](#protobuf-in) | Use `(import (protobuf-in path))` to import the Protocol Buffers definitions from a module. |
| [`package-scopes`](#package-scopes) | The scopes of a package name, innermost first. |
| [`check-duplicate-keys!`](#check-duplicate-keys) | Reject repeated keys in a declaration during expansion. |
| [`syntax-local-type`](#syntax-local-type) | Look up the type description bound to an identifier in the current expansion context. |

See also [Protocol Buffers](../protobuf.md).

## Reference

### Types and templates

#### enum-type

```scheme def
(defclass (enum-type type) (default zero-aliases))
```

Compile-time description of an enumeration and its wire representation.
An absent `implicit:` field reads as `default`, the first key for `0` or
the number `0` if there is no such key. The writer also omits any other
key for zero listed in `zero-aliases`.

#### message-type

```scheme def
(defclass (message-type type) ())
```

Describes a message type for use in field declarations and generated codecs.

#### message-type-info

```scheme def
(defclass (message-type-info message-type class-type-info) ())
```

Holds the information the expander needs to generate access to message fields.

#### package

```scheme def
(defclass package (id types))
```

Tracks names declared together in a Protocol Buffers package.

#### scalar-type

```scheme def
(defclass (scalar-type type) ())
```

Associates a scalar field type with its wire tag and codec.

#### type

```scheme def
(defclass type (name tag io-methods unchecked-io-methods))
```

Common compile-time representation for types recognized in a schema.

#### Scalar types

`bool`, `bytes`, `double`, `fixed32`, `fixed64`, `float`, `int32`, `int64`,
`sfixed32`, `sfixed64`, `sint32`, `sint64`, `string`, `uint32`, `uint64`.

### Macros

#### defenum

```scheme def
(defenum id (key val) ...)
(defenum id allow-alias: #t (key val) ...)
```

Generate a named enumeration and its wire conversions. Two keys may have the
same value only with `allow-alias: #t`; such a value reads back as the first
key declared for it.

A reader returns the key of a declared value, or the number of a value the
enum does not declare, as proto3's open enums require. A writer accepts a
key or any number in the int32 range, so that such a value is written back
unchanged; anything else is an error.

#### defmessage

```scheme def
(defmessage id field ...)
```

Generate a message type and the methods for its wire representation.
A field can have the type of the message itself:

```scheme
(defmessage Tree
  repeated: (kids 1 Tree)
  optional: (value 2 int32))
```

#### defmessage-type, defmessage-impl

```scheme def
(defmessage-type id field ...)
(defmessage-impl id field ...)
```

`defmessage` is the two of them: `defmessage-type` binds `id` to the
description of the message, and `defmessage-impl` defines its struct and its
reader and writer. Declare messages that refer to each other first, then
define them:

```scheme
(defmessage-type Ping optional: (pong 1 Pong))
(defmessage-type Pong optional: (ping 1 Ping))
(defmessage-impl Ping optional: (pong 1 Pong))
(defmessage-impl Pong optional: (ping 1 Ping))
```

Each field is a specifier keyword followed by `(id key type)`, where `key`
is the field number:

| Specifier | Field |
| --- | --- |
| `required:` | Always written. |
| `optional:` | Written unless it is `#f`; reads as `#f` when absent. |
| `implicit:` | proto3's implicit presence: not written when it is `#f` or the default of its type, and reads as that default when absent. On a message type, the same as `optional:`. |
| `repeated:` | A list, one record per element. |
| `packed:` | A list of numbers, booleans or enums, in one length-delimited record; omitted when empty. |
| `packable:` | `packed:` when the type can be packed, `repeated:` otherwise: proto3's default, and proto2's `[packed = true]`. |
| `map:` | `(id key key-type value-type)`: a hash table, written in key order. |
| `oneof:` | `(id (sub-id key type) ...)`: a pair of the keyword of the field that is set and its value. |

Readers of repeated numbers, booleans and enums accept both the packed and
the unpacked encoding.

The defaults of `implicit:` fields are `0` for integers, `0.` for `float`
and `double`, `#f` for `bool`, `""` for `string`, an empty u8vector for
`bytes`, and for an enum the key of the value `0`. The constructor
initializes such a field to its default.

#### defpackage

```scheme def
(defpackage id type-id ...)
```

Bind a schema package so its declarations can be referred to by name.

#### defscalar-type

```scheme def
(defscalar-type id tag method)
```

Register a scalar name and its binary I/O operations at expansion time.

#### protobuf-in

```scheme def
(protobuf-in path)
(protobuf-in path pkg)
```

Use `(import (protobuf-in path))` to import the Protocol Buffers definitions from a module.
It imports the types of each protobuf module that `path` exports, prefixed with
its package, `package.Type`. With the package `pkg` of the importing module,
it imports them also by the names they have from there: `Type` from the same
package or a package nested in it, and the rest of the name from an enclosing
package of theirs. A module that is not a protobuf module is imported whole.

### Procedures

#### package-scopes

```scheme def
(def (package-scopes pkg))
```

For expansion: the scopes in which a name used in package `pkg`, a string,
is looked up, innermost first. `(package-scopes "a.b")` is `("a.b" "a" "")`,
and `(package-scopes #f)` is `("")`.

#### check-duplicate-keys!

```scheme def
(def (check-duplicate-keys! keys where))
```

Reject repeated keys in a declaration during expansion.

#### syntax-local-type

```scheme def
(def (syntax-local-type id))
```

Look up the type description bound to an identifier in the current expansion
context.
