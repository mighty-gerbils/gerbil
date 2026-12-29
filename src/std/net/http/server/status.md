# HTTP status values

A status pairs a numeric response code with its text. Supply a status value
to a response handler or look one up by code.

Give handlers a shared vocabulary for outcomes. A handler can select the
status for a missing resource and leave the spelling of the HTTP status line
to the response writer.

```scheme
(import :std/net/http/server/status)
```

## Exports

| Binding | Description |
| --- | --- |
| [Status values](#status-values) | HTTP status codes and reason phrases |
| [`defstatus-code`](#defstatus-code) | Declare a status constant. |
| [`status-code->status`](#status-code-status) | Look up a numeric status. |

See also [HTTP server](../server.md).

## Reference

### Constants

#### Status values

| Binding | Code | Reason phrase |
| --- | ---: | --- |
| `Accepted` | 202 | Accepted |
| `Bad-Gateway` | 502 | Bad Gateway |
| `Bad-Request` | 400 | Bad Request |
| `Conflict` | 409 | Conflict |
| `Continue` | 100 | Continue |
| `Created` | 201 | Created |
| `Expectation-Failed` | 417 | Expectation Failed |
| `Forbidden` | 403 | Forbidden |
| `Found` | 302 | Found |
| `Gateway-Timeout` | 504 | Gateway Timeout |
| `Gone` | 410 | Gone |
| `HTTP-Version-Not-Supported` | 505 | HTTP Version Not Supported |
| `Internal-Server-Error` | 500 | Internal Server Error |
| `Length-Required` | 411 | Length Required |
| `Method-Not-Allowed` | 405 | Method Not Allowed |
| `Moved-Permanently` | 301 | Moved Permanently |
| `Multiple-Choices` | 300 | Multiple Choices |
| `No-Content` | 204 | No Content |
| `Non-Authoritative-Information` | 203 | Non-Authoritative Information |
| `Not-Acceptable` | 406 | Not Acceptable |
| `Not-Found` | 404 | Not Found |
| `Not-Implemented` | 501 | Not Implemented |
| `Not-Modified` | 304 | Not Modified |
| `OK` | 200 | OK |
| `Partial-Content` | 206 | Partial Content |
| `Payment-Required` | 402 | Payment Required |
| `Precondition-Failed` | 412 | Precondition Failed |
| `Proxy-Authentication-Required` | 407 | Proxy Authentication Required |
| `Request-Entity-Too-Large` | 413 | Request Entity Too Large |
| `Request-Header-Fields-Too-Large` | 431 | Request Header Fields Too Large |
| `Request-Timeout` | 408 | Request Timeout |
| `Request-URI-Too-Long` | 414 | Request-URI Too Long |
| `Requested-Range-Not-Satisfiable` | 416 | Requested Range Not Satisfiable |
| `Reset-Content` | 205 | Reset Content |
| `See-Other` | 303 | See Other |
| `Service-Unavailable` | 503 | Service Unavailable |
| `Switching-Protocols` | 101 | Switching Protocols |
| `Temporary-Redirect` | 307 | Temporary Redirect |
| `Permanent-Redirect` | 308 | Permanent Redirect |
| `Too-Many-Requests` | 429 | Too Many Requests |
| `Unauthorized` | 401 | Unauthorized |
| `Unsupported-Media-Type` | 415 | Unsupported Media Type |
| `Use-Proxy` | 305 | Use Proxy |

### Macros

#### defstatus-code

```scheme def
(defstatus-code (code text))
```

See [`defstatus-code`](../server.md#defstatus-code) in the HTTP server reference.

### Procedures

#### status-code->status

```scheme def
(def (status-code->status (status : :fixnum))
  => Status)
```

See [`status-code->status`](../server.md#status-code-status) in the HTTP server reference.
