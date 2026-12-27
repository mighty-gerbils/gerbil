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
| [`defpackage`](#defpackage) | Bind a schema package so its declarations can be referred to by name. |
| [`defscalar-type`](#defscalar-type) | Register a scalar name and its binary I/O operations at expansion time. |
| [`protobuf-in`](#protobuf-in) | Use `(import (protobuf-in path))` to import the Protocol Buffers definitions from a module. |
| [`check-duplicate-keys!`](#check-duplicate-keys) | Reject repeated keys in a declaration during expansion. |
| [`syntax-local-type`](#syntax-local-type) | Look up the type description bound to an identifier in the current expansion context. |

See also [Protocol Buffers](../protobuf.md).

## Reference

### Types and templates

#### enum-type

```scheme def
(defclass (enum-type type) (default))
```

Compile-time description of an enumeration and its wire representation.
`default` is the key of the value `0`, or `0` if there is none: the value of
an `implicit:` field of the enum when it is absent.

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
```

Generate a named enumeration and its wire conversions.

A reader returns the key of a declared value, or the number of a value the
enum does not declare, as proto3's open enums require. A writer accepts a
key or any number in the int32 range, so that such a value is written back
unchanged; anything else is an error.

#### defmessage

```scheme def
(defmessage id field ...)
```

Generate a message type and the methods for its wire representation.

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
```

Use `(import (protobuf-in path))` to import the Protocol Buffers definitions from a module.

### Procedures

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
