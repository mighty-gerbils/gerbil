# Protobuf language

Use this module as a prelude to load a Protobuf schema. Its module reader
and expansion forms translate schema declarations into message and enum
definitions.

Use this route when another program also consumes the schema. Both programs
can work from the same declarations, and Gerbil clients can import the
resulting module like any other library.

```scheme
#lang :std/encoding/protobuf/lang
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`begin-protobuf`](#begin-protobuf) | Expand the declarations read from a schema in their package context. |
| [Grammar keywords](#grammar-keywords) | Introduce declarations and field modifiers in protocol definitions. |
| [`read-module-body`](#read-module-body) | Read the body of a source file during module expansion. |

| Module | Re-exported bindings |
| --- | --- |
| [`:std/encoding/protobuf/macros`](macros.md) | [`bool`](macros.md#scalar-types), [`bytes`](macros.md#scalar-types), [`check-duplicate-keys!`](macros.md#check-duplicate-keys), [`defenum`](macros.md#defenum), [`defmessage`](macros.md#defmessage), [`defpackage`](macros.md#defpackage), [`defscalar-type`](macros.md#defscalar-type), [`double`](macros.md#scalar-types), [`enum-type`](macros.md#enum-type) |
| [`:std/encoding/protobuf/macros`](macros.md) | [`fixed32`](macros.md#scalar-types), [`fixed64`](macros.md#scalar-types), [`float`](macros.md#scalar-types), [`int32`](macros.md#scalar-types), [`int64`](macros.md#scalar-types), [`message-type`](macros.md#message-type), [`message-type-info`](macros.md#message-type-info), [`protobuf-in`](macros.md#protobuf-in), [`scalar-type`](macros.md#scalar-type) |
| [`:std/encoding/protobuf/macros`](macros.md) | [`sfixed32`](macros.md#scalar-types), [`sfixed64`](macros.md#scalar-types), [`sint32`](macros.md#scalar-types), [`sint64`](macros.md#scalar-types), [`string`](macros.md#scalar-types), [`syntax-local-type`](macros.md#syntax-local-type), [`type`](macros.md#type), [`uint32`](macros.md#scalar-types), [`uint64`](macros.md#scalar-types) |

See also [Protocol Buffers](../protobuf.md).

## Reference

### Macros

#### begin-protobuf

```scheme def
(begin-protobuf proto-syntax body ...)
```

Expand the declarations read from a schema in their package context.
The module defines its enums, then declares all of its messages, then defines
them, so a message can refer to any message of the module. It binds its
package where [`protobuf-in`](macros.md#protobuf-in) finds it, outside of its
exports.

#### Grammar keywords

These identifiers have meaning inside a schema declaration.

`@import`, `enum`, `extend`, `extensions`, `field`, `map`, `message`,
`oneof`, `option`, `optional`, `package`, `public`, `repeated`, `required`,
`reserved`, `rpc`, `service`, `stream`, `weak`.

### Procedures

#### read-module-body

```scheme def
(def (read-module-body port))
```

Read the body of a source file during module expansion.
