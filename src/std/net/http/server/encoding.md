# Content coding negotiation

The server chooses the content coding of a response from the request's
`Accept-Encoding` fields, following
[RFC 9110 §12.5.3](https://www.rfc-editor.org/rfc/rfc9110.html#section-12.5.3).
The [file handlers](handlers/file.md) use this module to choose a precompressed
copy, and the [response handler](../server.md#responsehandler) uses it to
choose gzip or deflate when it compresses a body as it is sent, so the three
agree on what a request accepts.

```scheme
(import :std/net/http/server/encoding)
```

## Overview

The rules are:

- All the `Accept-Encoding` fields of the request are combined, in order, as
  one comma-separated list ([§5.2](https://www.rfc-editor.org/rfc/rfc9110.html#section-5.2)).
  Empty list members are skipped. Coding names are case-insensitive, and
  `x-gzip` is `gzip`.
- A member without a weight has quality 1. A weight is `q=` and a qvalue:
  `0` or `1`, then optionally `.` and up to three digits, at most 1
  ([§12.4.2](https://www.rfc-editor.org/rfc/rfc9110.html#section-12.4.2)).
  A weight that is not a qvalue, such as `q=2` or `q=0.0001`, refuses the
  coding: a malformed field never selects a coding. A coding listed more than
  once keeps its lowest quality.
- The quality of a coding is that of its own member, else that of `*`. A
  coding with quality 0 is refused, even when `*` accepts the others.
- The coding with the highest positive quality is chosen. A tie goes to the
  coding the server prefers, in the order it gives them.
- `identity`, the content as it is, comes after all the codings. It is chosen
  instead of them when its own quality, or that of `*`, is higher than theirs,
  or when none of them is acceptable. When `identity` is refused too, as by
  `*;q=0`, the content is still sent as it is: the server does not answer
  `406 Not Acceptable`.
- A request without an `Accept-Encoding` field gets the content as it is.

| `Accept-Encoding` | Codings available | Chosen |
| --- | --- | --- |
| `gzip;q=0` | `gzip` | identity |
| `br;q=0.1, gzip;q=1` | `br`, `gzip` | `gzip` |
| `deflate`, then `gzip` in another field | `gzip`, `deflate` | `gzip` |
| `br;q=0, *` | `br`, `zstd`, `gzip` | `zstd` |
| `gzip;q=0.5, identity` | `gzip` | identity |
| `gzip, deflate, identity` | `gzip`, `deflate` | `gzip` |

## Exports

| Binding | Description |
| --- | --- |
| [`negotiate-content-coding`](#negotiate-content-coding) | Choose the coding of a response. |
| [`request-accept-encoding`](#request-accept-encoding) | The codings a request accepts, with their qualities. |

See also [HTTP server](../server.md).

## Reference

### Procedures

#### negotiate-content-coding

```scheme def
(def (negotiate-content-coding (accepted  : (Maybe (AList :string :fixnum)))
                               (available : (List :string)))
  => (Maybe :string))
```

Return the coding to send among `available`, lowercase coding names in the
server's order of preference, or `#f` to send the content as it is.
`accepted` is the result of [`request-accept-encoding`](#request-accept-encoding).

```scheme
> (negotiate-content-coding
   (request-accept-encoding [["Accept-Encoding" . "br;q=0.1, gzip"]])
   ["br" "gzip"])
"gzip"
> (negotiate-content-coding #f ["br" "gzip"])
#f
```

A handler that encodes a body itself sets `Content-Encoding` to the coding
chosen, and `Vary: Accept-Encoding` whenever the coding could have differed;
the response handler then sends the body as it is.

#### request-accept-encoding

```scheme def
(def (request-accept-encoding (headers : (AList :string :string)))
  => (Maybe (AList :string :fixnum)))
```

Return the codings that the request headers accept, in order, each with its
quality in thousandths, from 0 to 1000; `#f` when there is no
`Accept-Encoding` field. `headers` are those of
[`Request-headers`](interface.md#request), whose names are canonical.

```scheme
> (request-accept-encoding
   [["Accept-Encoding" . "br;q=0.5, gzip"] ["Accept-Encoding" . "deflate;q=0"]])
(("br" . 500) ("gzip" . 1000) ("deflate" . 0))
> (request-accept-encoding [["Host" . "localhost"]])
#f
```
