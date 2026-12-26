# Processing an HTTP request

The request implementation reads an incoming message, exposes the body and
completes the response. A handler operating on a persistent connection must
finish the current response before another request can use the stream.

A request can have a small header and a large body. A handler can decide how
to consume the body after inspecting the method, target and headers, without
collecting the entire upload first.

```scheme
(import :std/net/http/server/request)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`MalformedContentLength`](#malformedcontentlength) | Reports an invalid decimal length or conflicting `Content-Length` fields in one request. |
| [`MalformedHost`](#malformedhost) | Reports a missing required host or invalid `Host` fields detected during request validation. |
| [`MalformedRequestFraming`](#malformedrequestframing) | Report ambiguous or unsupported HTTP request framing. |
| [`new-request`](#new-request) | Validate the host and body framing, then construct the request that the server passes to the handler. |
| [`new-response-handler`](#new-response-handler) | Associate the response with its request context, target and redirect procedure. |
| [`request-content-length`](#request-content-length) | Return the parsed `Content-Length` or `#f` when absent. |
| [`request-persistent?`](#request-persistent) | Connection options may be repeated or comma-separated. Close takes precedence. |
| [`response-persistent?`](#response-persistent) | Check whether the response permits another request on this connection. |
| [`validate-request-host!`](#validate-request-host) | Headers come from read-headers!, which canonicalizes names and retains occurrences. |

See also [HTTP server](../server.md).

## Reference

### Types and templates

#### MalformedContentLength

```scheme def
(deferror-class (MalformedContentLength HTTPInputError) ())
```

Reports an invalid decimal length or conflicting `Content-Length` fields in one
request.

#### MalformedHost

```scheme def
(deferror-class (MalformedHost HTTPInputError) ())
```

Reports a missing required host or invalid `Host` fields detected during request
validation.

#### MalformedRequestFraming

```scheme def
(deferror-class (MalformedRequestFraming HTTPInputError) ())
```

Reports an unsupported or ambiguous way of delimiting the request body, such as
combining `Transfer-Encoding` and `Content-Length`.

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `response-handler` | [`Closer`](../../../io/interface/base.md#closer), [`ResponseHandler`](interface.md#responsehandler), `ResponsePersistence` |

### Procedures

#### new-request

```scheme def
(def (new-request (method  : :string)
                  (target  : :string)
                  (proto   : :string)
                  (headers : (AList :string :string))
                  (sock    : StreamSocket)
                  (reader  : BufferedReader)
                  (log     : Logger)
                  (chunked-over-length? : :boolean := #f))
  => Request)
```

Validate the host and body framing, then construct the request that the server
passes to the handler. A request with both `Transfer-Encoding: chunked` and
`Content-Length` raises `MalformedRequestFraming`, unless
`chunked-over-length?`: then its `Content-Length` is dropped from the fields
and the body is read by its chunks. The server passes its configuration's
`chunked-over-length?`.

#### new-response-handler

```scheme def
(def (new-response-handler (ctx      : RequestContext)
                           (url      : URL)
                           (headers  : (AList :string :string))
                           (redirect : (Fn (URL (AList :string :string)) :void))
                           (persistent? : :boolean := #f)
                           (head? : :boolean := #f))
  => ResponseHandler)
```

Associate the response with its request context, target and redirect procedure.
`headers` are the request's: `write!` and `begin!` choose whether to compress
the body by [content coding negotiation](encoding.md) with their
`Accept-Encoding` fields.

#### request-content-length

```scheme def
(def (request-content-length (headers : (AList :string :string)))
  => (Maybe :integer))
```

Return the parsed `Content-Length` or `#f` when absent. Malformed lengths and
conflicting repetitions raise an error.

#### request-persistent?

```scheme def
(def (request-persistent? (proto   : :string)
                          (headers : (AList :string :string)))
  => :boolean)
```

Determine whether the request permits connection reuse from its protocol version
and `Connection` fields.

#### response-persistent?

```scheme def
(response-persistent? response)
  => :boolean
```

Check whether the response permits another request on this connection.

#### validate-request-host!

```scheme def
(def (validate-request-host! (proto   : :string)
                             (headers : (AList :string :string)))
  => :void)
```

Headers come from read-headers!, which canonicalizes names and retains
occurrences. Validate before URL construction, body setup or mux dispatch.
