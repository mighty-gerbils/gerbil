# Status-only responses

An empty handler completes the request with a status and no response body.
The predefined instances cover common HTTP status codes.

A health check may need only a status code. An empty handler also works as the
last route in a mux when unmatched requests should receive a uniform response.

```scheme
(import :std/net/http/server/handlers/empty)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`empty-handler`](#empty-handler) | Responds with a fixed status and byte vector regardless of the incoming request. |
| [Predefined handlers](#predefined-handlers) | Responses with an empty body |
| [`defempty-handler`](#defempty-handler) | Define a reusable handler for one status with an empty response body. |
| [`defempty-handlers`](#defempty-handlers) | Generate the standard handlers for a group of status codes. |
| [`empty-request-handler`](#empty-request-handler) | Return an empty body. |

See also [HTTP request handlers](../handlers.md).

## Reference

### Types and templates

#### empty-handler

```scheme def
(defstruct empty-handler
  ((status : Status)
   (body   : :u8vector)))
```

Responds with a fixed status and byte vector regardless of the incoming request.

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| [`empty-handler`](#empty-handler) | [`RequestHandler`](../interface.md#requesthandler) |

### Constants

#### Predefined handlers

| Binding | Code | Reason phrase |
| --- | ---: | --- |
| `Accepted-handler` | 202 | Accepted |
| `Bad-Gateway-handler` | 502 | Bad Gateway |
| `Bad-Request-handler` | 400 | Bad Request |
| `Conflict-handler` | 409 | Conflict |
| `Continue-handler` | 100 | Continue |
| `Created-handler` | 201 | Created |
| `Expectation-Failed-handler` | 417 | Expectation Failed |
| `Forbidden-handler` | 403 | Forbidden |
| `Found-handler` | 302 | Found |
| `Gateway-Timeout-handler` | 504 | Gateway Timeout |
| `Gone-handler` | 410 | Gone |
| `HTTP-Version-Not-Supported-handler` | 505 | HTTP Version Not Supported |
| `Internal-Server-Error-handler` | 500 | Internal Server Error |
| `Length-Required-handler` | 411 | Length Required |
| `Method-Not-Allowed-handler` | 405 | Method Not Allowed |
| `Moved-Permanently-handler` | 301 | Moved Permanently |
| `Multiple-Choices-handler` | 300 | Multiple Choices |
| `No-Content-handler` | 204 | No Content |
| `Non-Authoritative-Information-handler` | 203 | Non-Authoritative Information |
| `Not-Acceptable-handler` | 406 | Not Acceptable |
| `Not-Found-handler` | 404 | Not Found |
| `Not-Implemented-handler` | 501 | Not Implemented |
| `Not-Modified-handler` | 304 | Not Modified |
| `OK-handler` | 200 | OK |
| `Partial-Content-handler` | 206 | Partial Content |
| `Payment-Required-handler` | 402 | Payment Required |
| `Precondition-Failed-handler` | 412 | Precondition Failed |
| `Proxy-Authentication-Required-handler` | 407 | Proxy Authentication Required |
| `Request-Entity-Too-Large-handler` | 413 | Request Entity Too Large |
| `Request-Timeout-handler` | 408 | Request Timeout |
| `Request-URI-Too-Long-handler` | 414 | Request-URI Too Long |
| `Requested-Range-Not-Satisfiable-handler` | 416 | Requested Range Not Satisfiable |
| `Reset-Content-handler` | 205 | Reset Content |
| `See-Other-handler` | 303 | See Other |
| `Service-Unavailable-handler` | 503 | Service Unavailable |
| `Temporary-Redirect-handler` | 307 | Temporary Redirect |
| `Permanent-Redirect-handler` | 308 | Permanent Redirect |
| `Unauthorized-handler` | 401 | Unauthorized |
| `Unsupported-Media-Type-handler` | 415 | Unsupported Media Type |
| `Use-Proxy-handler` | 305 | Use Proxy |

### Macros

#### defempty-handler

```scheme def
(defempty-handler (code text))
```

Define a reusable handler for one status with an empty response body.

#### defempty-handlers

```scheme def
(defempty-handlers status ...)
```

Generate the standard handlers for a group of status codes.

### Procedures

#### empty-request-handler

```scheme def
(def (empty-request-handler (status : Status))
  => RequestHandler)
```

See [`empty-request-handler`](../../server.md#empty-request-handler) in the HTTP request handlers reference.
