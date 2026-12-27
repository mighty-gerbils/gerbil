# Protocol Buffers

Use a Protocol Buffers schema as a Gerbil module. The
`:std/encoding/protobuf/lang` prelude reads the schema and makes its
declarations available to importing modules.

A schema gives both ends of a connection a shared vocabulary. Keep the field
numbers stable as the messages evolve. A receiver identifies a field by its
number even if the spelling of its name changes.

## Protobuf modules

::: tip usage
```
#lang :std/encoding/protobuf/lang
```
:::

This is the language prelude for protobuf modules.
The expansion defines structures and methods for messages and enums defined
in the module.

More specifically:
- For each message:
  - Defines a struct that has the corresponding fields
  - Defines a keyword constructor that allows you to initialize the struct using
    keywords to define the fields.
  - Defines serializers and deserializers to read/write the message as extension
    methods for the BufferedReader and BufferedWriter interface -- see the
    [Standard IO](../io.md) package documentation.
- For each enum:
  - The values accepted for the enum are the symbolic constants defined in the
    enum declaration
  - Defines serializers and deserializers to read/write the enum as extension
    methods for the BufferedReader and BufferedWriter interface -- see the
    [Standard IO](../io.md) package documentation.
- Nested messages and enums are lifted and prefixed with the name of the
  enclosing message, separated with a dot.

For an example, consider the following protobuf:
```
message Request {
  enum Type {
    FOO = 0;
    BAR = 1;
  }

  message Foo {
    optional string val = 1;
  }

  message Bar {
    optional int32 val = 2;
  }

  required Type type = 1;
  optional Foo foo = 2;
  optional Bar bar = 3;
}
```

This will expand to roughly the following code:
```
(def (bio-read-Request.Type buf)
  ...)

(def (bio-write-Request.type val buf)
  ...)

(defstruct Request.Foo (val)
  final: #t transparent: #t constructor: :init!)

(defmethod {:init! Request.Foo}
  (lambda (self val: (val #f))
    ...))

(def (BufferedReader-read-Request.Foo buf)
   ...)
(def (BufferedReader-read-Request.Foo! obj buf)
  ...)
(def (BufferedWriter-write-Request.Foo buf obj)
  ...)

(defstruct Request.Bar ...)
...

(defstruct Request (type foo bar)
  final: #t transparent: #t constructor: :init!)

(defmethod {:init! Request}
  (lambda (self type: type foo: (foo #f) bar: (bar #f))
    ...))
...
```

## Imports and packages

- `import "other.proto";` imports the types of `other.proto`. The path is
  looked up next to the importing file, then in each directory above it, as
  protoc looks it up in an include root: `agent/session.proto` can import
  `logger/options.proto` from the directory above `agent`.
- `import ":lib/path";` imports a library module, such as a schema compiled
  into a package of yours.
- `import "google/protobuf/timestamp.proto";` imports a
  [well-known type](#well-known-types) from the library.
- A type of another module is visible by its full name, `package.Type`.
  From the same package, or from one nested in it, it is visible as `Type`;
  from an enclosing package, by the rest of its name: in package `livekit`,
  `livekit.agent.Session` is also `agent.Session`.
- A module defines and exports its messages and enums by their names in the
  module, with nested ones as `Outer.Inner`. Its package is not one of its
  bindings, so Gerbil code can import several modules of one package.

## Well-known types

The library has the well-known types of protobuf v36.1 as protobuf modules:
`any`, `descriptor`, `duration`, `empty`, `field_mask`, `struct`, `timestamp`
and `wrappers`. A schema imports them by their usual paths, such as
`google/protobuf/timestamp.proto`, and Gerbil code as library modules:

```scheme
(import :std/encoding/protobuf/google/protobuf/timestamp)
(Timestamp seconds: 1700000000 nanos: 0)
```

They are plain messages: there is no conversion to or from Gerbil's time
values, and no JSON mapping.

## Implementation Notes

- In a `proto3` schema, a field without a label has implicit presence: the
  constructor and a reader of a message without it give the default of its
  type (`0`, `0.`, `#f`, `""`, an empty u8vector, or the enum key of `0`),
  and a writer leaves it out when it holds that default. An `optional`
  field, a message field and all `proto2` fields read as `#f` when absent;
  writers leave out only `#f`.
- Repeated numbers, booleans and enums are packed in `proto3`, unless
  `[packed = false]`, and in `proto2` with `[packed = true]`. Readers accept
  both encodings.
- Enums are open: a value the schema does not declare reads as its number,
  and writes back as that number.

- Fields are serialized in the order of their field numbers, as protoc
  serializes them, whatever the order of their declaration.
- Map entries are serialized in key order, as with protoc's
  `--deterministic_output`, so the same message always gives the same bytes.
- Unknown fields are ignored in deserialization.
- Options are read, with custom options such as `[(logger.name) = "x"]` and
  values that are identifiers, floats or message literals (`{ a: 1 }`), and
  ignored by the expander, but for `packed` on a field and `allow_alias` on
  an enum. In an enum with `allow_alias`, a value reads back as the first
  name declared for it.
- `service` and `extend` declarations are parsed but ignored by the expander.
- Messages can refer to themselves and to each other, in any order.
- A type name with a leading dot, `.package.Type`, is fully qualified.
- `group` declarations are not accepted by the parser; I don't understand how groups work,
  as they are not really documented other than being deprecated.

## I/O Procedures

The `:std/encoding/protobuf/io` library provides I/O procedures using the protobuf wire format.

Most of these procedures are low level procedures used by the protobuf
expansion, so we don't document them here.

We do document however the useful user procedures.

::: tip To use bindings from this module
```scheme
(import :std/encoding/protobuf/io)
```
:::

### marshal
```scheme def
(marshal obj write-e)
  obj     := any; the object to marshal
  write-e := lambda (buf obj); serializer procedure
=> u8vector
```

Marshals an object to its binary representation, using `write-e` as
the serializer procedure.

### unmarshal
```scheme def
(unmarshal bytes read-e)
  bytes  := u8vector; the binary object representation
  read-e := lambda (buf); deserializer procedure
```

Unmarshals an object from its binary representation, using `read-e` as
the deserializer procedure.
