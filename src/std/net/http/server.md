# HTTP server

## Overview

A `Server` owns listeners and connections. A [`ServerMux`](server/mux.md) chooses a
[`RequestHandler`](server/handlers.md) for each request. Handlers complete the response
through a `ResponseHandler`. See the [HTTP tutorial](../../../tutorial/httpd/README.md)
for a working service.

Start with one route and a closure that writes a response. As the service
grows, add routes to the mux and keep request-specific work in the handlers.
The listener setup can stay the same.

```scheme
(import :std/net/http/server)
```

### Routing

```scheme
(def (health (req : Request) (res : ResponseHandler))
  (res.write! OK '(("Content-Type" . "text/plain")) (string->utf8 "ready")))
(def mux (new-static-mux path: "/health" (new-closure-handler health)))
(ServerMux? mux)   ; => #t
```

Rules are tried in declaration order. Put a specific `path:` rule ahead
of a broad `rest:` rule when the exact path needs its own handler.

### Completing a request

Use exactly one response operation per request. A streaming handler
owns the returned writer until it closes it. A protocol upgrade or
proxy handler takes responsibility for the connection. See the
[local example](../http.md) for startup and shutdown.

## Exports

| Binding | Purpose |
| --- | --- |
| [`Request`](#request) | Inspect the incoming message. |
| [`RequestContext`](#requestcontext) | Take over a connection. |
| [`RequestHandler`](#requesthandler) | Handle one request. |
| [`ResponseHandler`](#responsehandler) | Choose one response operation. |
| [`Server`](#server) | Control the server. |
| [`ServerConfig`](#serverconfig) | Choose listeners, logging and dispatch. |
| [`ServerMux`](#servermux) | Select a handler. |
| [`StaticRule`](#staticrule) | Pair a predicate with a handler. |
| [`Status`](#status) | Represent an HTTP status. |
| [`defstatus-code`](#defstatus-code) | Declare a status constant. |
| [`empty-request-handler`](#empty-request-handler) | Return an empty body. |
| [`match-request-path`](#match-request-path) | Match a path exactly. |
| [`match-request-rest`](#match-request-rest) | Match a subtree. |
| [`new-ban-handler`](#new-ban-handler) | Refuse banned clients; ban those refused too often. |
| [`new-caching-file-handler`](#new-caching-file-handler) | Cache file contents. |
| [`new-closure-handler`](#new-closure-handler) | Wrap a procedure. |
| [`new-directory-handler`](#new-directory-handler) | Serve files under a route. |
| [`new-directory-listing-handler`](#new-directory-listing-handler) | Reserved binding. |
| [`new-file-handler`](#new-file-handler) | Serve one file. |
| [`new-http-server`](#new-http-server) | Construct a stopped server. |
| [`new-proxy-handler`](#new-proxy-handler) | Pass requests to another server. |
| [`new-rate-limit-handler`](#new-rate-limit-handler) | Limit each client's requests. |
| [`new-static-mux`](#new-static-mux) | Combine rules. |
| [`proxy-request-headers`](#proxy-request-headers) | The fields a proxied request sends up. |
| [`proxy-response-headers`](#proxy-response-headers) | The fields a proxied answer passes back. |
| [`status-code->status`](#status-code-status) | Look up a numeric status. |

The ban table's and the rate limit memory's own procedures (`open-ban-memory`,
`ban-client!`, `open-rate-limit-memory`, …) are exported too; see the
[ban](server/handlers/ban.md) and [rate limit](server/handlers/rate-limit.md)
handlers.

## Reference

### Types and templates

#### Request

```scheme def
(defstruct Request
  ((url     :- URL)
   (proto   :- :string)
   (method  :- :string)
   (headers :- (AList :string :string))
   (body    :- BufferedReader)
   (client  :- Address)
   (log     :- Logger)
   (target  :- :string)
   (local   :- Address))
  final: #t)
```

The server supplies `url`, `proto`, `method`, `headers`, `body`, `client`, `log`, `target` and `local`.
The body is a buffered reader. Consume it during handling.

For a fixed-length body, the server can reuse the connection if it can discard
the unread remainder within one second and at most 256 KiB remain. Otherwise it
closes the connection. For a chunked body, the server drains up to the same
limit and always closes the connection.

`target` is the request line's target exactly as the client sent it, before `url` is parsed from it: not decoded, not normalised, its query and any `..` or `//` kept. It is in the form the client used: usually `/a/b?q=1` (origin-form), or `http://example.com/a/b?q=1` (absolute-form, from a client that takes the server for a proxy). Each octet is one character: printable ASCII, or any octet above 127 too when [`ServerConfig`](#serverconfig)'s `target-octets?` lets those through. A handler that must see the request as it came, such as a [firewall](server/handlers/waf.md), reads `target`; others read `url`.

The `local` field holds the server address the client connected to. With a wildcard listener (`0.0.0.0` or `::`), this is the specific destination address and port. A handler can route by that address independently of the HTTP `Host` header. A handler takes over the connection explicitly through `upgrade!` or `proxy!` on the response handler.

##### Migrating to target and local

If you construct a `Request` directly, pass the original request target and the local address as the final two arguments. If you already pass `target`, append just `local`. Handlers that only read requests need no changes.

```scheme
;; A test request to the local HTTP server
(Request (URL "http://localhost/a?q=1") "HTTP/1.1" "GET" [] body
         (InetAddress localhost4 0) (Logger (stderr-log-sink))
         "/a?q=1" (InetAddress localhost4 80))
```

An adapter should pass the target it received and the server address of the accepted connection. If the original target is unavailable, use the URL's path and query in origin-form.

When copying a request with a different body, preserve `(Request-target req)` and `(Request-local req)` as the [firewall handler](server/handlers/waf.md) does.

#### RequestContext

```scheme def
(defstruct RequestContext
  ((sock   :- StreamSocket)
   (reader :- BufferedReader)
   (writer :- BufferedWriter))
  final: #t)
```

Holds the stream socket and the live buffered reader and writer, including bytes already read from the network.

#### RequestHandler

```scheme def
(interface RequestHandler
  (handle-request! (req : Request) (resp : ResponseHandler)) => :void)
```

Finish the response before returning. A handler that raises before any
response is begun is answered `500 Internal Server Error`. One that raises
after it began a response (`begin!`, `relay!`) has the response cut: its
framing is not finished (no last chunk, a `Content-Length` not reached) and
the connection is closed, so the client sees an incomplete response
([RFC 9112, 8](https://www.rfc-editor.org/rfc/rfc9112.html#section-8)) and
never a second one after it. Either way the exception is logged.

#### ResponseHandler

```scheme def
(interface ResponseHandler
  (write! (status : Status) (headers : (AList :string :string)) (body : :u8vector)) => :void
  (begin! (status : Status) (headers : (AList :string :string))) => BufferedWriter
  (redirect! (url : URL) (headers : (AList :string :string))) => :void
  (upgrade! (headers : (AList :string :string))) => RequestContext
  (proxy!) => RequestContext
  (relay! (status : Status) (headers : (AList :string :string)) (length : (Maybe :fixnum))) => BufferedWriter
  (timeouts! (input : IOTimeout) (output : IOTimeout)) => :void
  (status) => :fixnum)
```

`write!` sends a complete byte vector. `begin!` starts a chunked body. Both
compress the body with gzip or deflate (`write!` only above 4 KB) when
[content coding negotiation](server/encoding.md) with the request's
`Accept-Encoding` fields chooses one: the coding of the highest quality, gzip
on a tie, never one refused with `q=0`, and none without `Accept-Encoding`.
Both paths include `Vary: Accept-Encoding` whenever they negotiate compression,
even when the client gets the uncompressed body. They preserve any other
`Vary` fields supplied by the handler. A handler that sets `Content-Encoding`
supplies its own encoded body and is responsible for its own `Vary` fields.

`redirect!` redirects internally. `upgrade!` and `proxy!` transfer connection state. `relay!` passes on another server's response as it was framed, and `timeouts!` extends the connection's deadlines; see [below](#relay-and-timeouts).

`status` is not a response: it returns the code of the response begun, the
status given to `write!` or `begin!`, or 101 after `upgrade!`. It is 0 before
any response is begun, after `proxy!` (whose handler writes the response
itself), and when the handler returned without one. A log, or a handler that
wraps another, reads it after the inner handler returns:

```scheme
(def (noting-errors (inner : RequestHandler))
  (new-closure-handler
   (lambda ((req : Request) (res : ResponseHandler))
     (inner.handle-request! req res)
     (when (fx>= (res.status) 500)
       (display (string-append "error answer for " (URL-path (Request-url req)) "\n")
                (current-error-port))))))
```

#### relay! and timeouts! {#relay-and-timeouts}

`relay!` starts a response framed as another server framed it, for a proxy,
and returns the writer for its body. The status and `headers` are written as
given, without compression and without any field of the server's own but
`Connection` and the framing; `Connection`, `Keep-Alive`, `Content-Length`
and `Transfer-Encoding` among `headers` are dropped. The body is:

- `length` bytes, sent with that `Content-Length`. Writing more raises an
  `IOError`; closing the writer short of it closes the connection, since the
  client still waits for the rest.
- With `length` `#f`, sent in chunks on a kept connection, or until the
  connection closes on one that is not kept (an HTTP/1.0 client).
- None for a `HEAD` request or a `1xx`, `204` or `304` status: the
  `Content-Length` given is kept, as the answer to a `GET` would have it,
  and what is written is dropped.

Close the writer when the body is done. The connection is kept for the next
request when the body was whole and both sides allow it.
[`new-proxy-handler`](#new-proxy-handler) is built on it.

`timeouts!` replaces the connection's input and output deadlines, counted
from now, for the rest of this request: `(res.timeouts! (IOTimeout 3600)
(IOTimeout 3600))` gives a large upload or a long download an hour, and
`!NoTimeout` lifts a deadline entirely, for an event stream. The server's
`request-timeout` and `response-timeout` are deadlines for the whole
request, so these outlast them; the next request on the connection gets the
configured ones again. Like `status`, it is no response: call it before or
after one.

#### Server

```scheme def
(interface Server
  (start!) => :void
  (stop!) => :void
  (active-connections) => :fixnum
  (config) => ServerConfig
  (restart! (cfg : ServerConfig)) => :void)
```

`config` returns a shallow copy. `restart!` applies a new configuration. Use `stop!` during cleanup.

#### ServerConfig

```scheme def
(defclass ServerConfig
  (;; the server mux
   (mux : ServerMux)
   (log : LogSink)
   (listen : (List (U InetAddress :string :pair)))
   (sockopts : (AList SockOpt :t) := default-listen-sockopts)
   (backlog  : :fixnum := default-listen-backlog)
   (max-connections : :fixnum := 1024)
   (max-request-line : :fixnum := 1024)
   (max-headers  : :fixnum := 32768)
   (request-buffer : :fixnum := 32768)
   (response-buffer : :fixnum := 32768)
   (request-timeout  : IOTimeout := (IOTimeout 30))
   (response-timeout : IOTimeout := (IOTimeout 120))
   (idle-timeout : (Maybe IOTimeout) := #f)
   (access-log : (Maybe LogSink) := #f)
   (target-octets? : :boolean := #f)
   (chunked-over-length? : :boolean := #f))
  final: #t)
```

Supply `mux:`, `log:` (a `LogSink`) and `listen:` (a list).
A listener can be an address, a string, `[ssl: address context]` or
`[ssl: string cert-path key-path]`. The server validates TLS listener
specifications at startup. A TLS listener accepts plain connections, and each
connection's thread does its handshake: a client that connects and says
nothing (a browser's preconnect) holds up no other, and a failed handshake
closes only its own connection. The context may also be a procedure of no
arguments that returns one. It is called for each handshake, so a server can
change its certificate without stopping: `[ssl: address (lambda () context)]`.
`sockopts:` is an association list. The server applies `IPPROTO_IPV6` options only
to IPv6 listeners. Add `[IPPROTO_IPV6.IPV6_V6ONLY . 1]` to listen on `0.0.0.0`
and `::` on the same port. `backlog:` controls the listen backlog.

The defaults are 1024 concurrent connections, 1024 for the request
line, 32768 for headers and 32768 for each buffer. The request and
response timeouts default to 30 and 120 seconds respectively.

The four last fields are off by default:

| Field | Default | Meaning |
| --- | --- | --- |
| `idle-timeout` | `#f` | How long a kept connection waits for its next request. `#f` waits `request-timeout`, as before. A front such as a CDN or a load balancer keeps its connections for minutes and may send a request just as the server gives up on one, which is then lost: set it above the front's own idle time. A client that closes or resets the connection between requests ends it quietly. |
| `access-log` | `#f` | A `LogSink` for one record per request as it ends; the server starts and stops it with itself. See below. |
| `target-octets?` | `#f` | Take octets above 127 in the request target as they come, each as the character of the same code, as Go's server does; some clients send UTF-8 paths without percent-encoding them. With `#f` such a target is answered 400. |
| `chunked-over-length?` | `#f` | Read a request with both `Transfer-Encoding: chunked` and `Content-Length` by its chunks, drop its `Content-Length` and close the connection after it (RFC 9112, 6.3), as Go's server does. With `#f` it is answered 400, the safer answer to a possible request-smuggling attempt; turn it on only to agree with a server in front that accepts them. |

An access record is logged at the `info` level under `/net/httpd/access`,
with the method as its message and these fields: `target:` and `proto:` as
in the request line, `host:` the `Host` field (`""` when there is none),
`client:` the peer's address without its port, `status:` the
[`status`](#responsehandler) answered (0 when none was), and `time:` the
seconds from the start of the request to the end of its response, to the
millisecond. Without an access log the server does not read the clock.

#### ServerMux

```scheme def
(interface ServerMux
  (request-handler (req : Request)) => RequestHandler)
```

Always return a handler. A route miss should return a handler such as `Not-Found-handler`.

#### StaticRule

```scheme def
(defstruct StaticRule
  ((match?  : (Fn (Request) :t))
   (handler : RequestHandler)))
```

```scheme def
(StaticRule match? handler)
```

The predicate receives a `Request`. A true result selects the associated handler.

#### Status

```scheme def
(defstruct Status
  ((code :- :fixnum)
   (text :- :string))
  final: #t)
```

```scheme def
(Status code text)
```

Each status has an integer `code` and a string `text`. Constants such as `OK` and `Not-Found` are ready to use.

### Macros

#### defstatus-code

```scheme def
(defstatus-code (code "text"))
```

The macro derives the constant name from the status text and registers the numeric code.

### Procedures

#### empty-request-handler

```scheme def
(def (empty-request-handler (status : Status))
  => RequestHandler)
```

Send the supplied status without a body. The predefined names include `Not-Found-handler`.

#### match-request-path

```scheme def
(def (match-request-path (path : :string))
  => (Fn (Request) :boolean))
```

Compare only the URL path, excluding its query.

#### match-request-rest

```scheme def
(def (match-request-rest (path : :string))
  => (Fn (Request) :boolean))
```

Match the path itself or the path followed by a slash and a suffix. For example, `/api` matches `/api/users` and excludes `/apix`.

#### new-caching-file-handler

```scheme def
(def (new-caching-file-handler (path : :string))
  => RequestHandler)
```

Cache the original file in memory up to 32 KiB. Each request checks the
device, inode, size and modification time. Replacing a file with an older
release invalidates the cache too.

Like `new-file-handler`, this handler can serve a [precompressed
copy](server/handlers/file.md#precompressed-copies). It remembers which
copies exist for up to one second and reads their contents on demand.

#### new-ban-handler

```scheme def
(def (new-ban-handler (next : RequestHandler)
                      bans: bans
                      strikes: (strikes #f)
                      limit: (limit 20)
                      window: (window 60)
                      time: (time 600)
                      key: (key request-client-ip)
                      strike?: (strike? (lambda (code) (or (fx= code 403) (fx= code 429)))))
  => RequestHandler)
```

Answer the clients banned in the shared table `bans` with 403 and
`Retry-After`, and pass the others to `next`; with `strikes`, ban for
`time` seconds a client refused `limit` times in `window` seconds. See
[ban handlers](server/handlers/ban.md).

#### new-closure-handler

```scheme def
(def (new-closure-handler (proc : :procedure))
  => RequestHandler)
```

Pass a procedure of two arguments, a request and response handler.

#### new-directory-handler

```scheme def
(def (new-directory-handler (rpath : :string) (path : :string))
  => RequestHandler)
```

Map the request prefix `rpath` to the filesystem directory `path`. A relative
`path` and an initial `~` are expanded as usual.

The rest of the request path names a file below that directory. Its components
are used literally: `~` isn't expanded, percent escapes aren't decoded, and
repeated slashes count as one. A path with a `..` component, or one that doesn't
name an existing file, gets a 404 response. Symbolic links are followed, also
when they lead out of the directory.

#### new-directory-listing-handler

```scheme def
(def (new-directory-listing-handler (path : :string))
  => RequestHandler)
```

This procedure is currently unimplemented.

#### new-file-handler

```scheme def
(def (new-file-handler (path : :string))
  => RequestHandler)
```

Determine the response media type from the file path. Send a precompressed
copy beside the file, such as `app.js.br`, when the request accepts its coding;
see [precompressed copies](server/handlers/file.md#precompressed-copies).

#### new-http-server

```scheme def
(def (new-http-server (cfg : ServerConfig))
  => Server)
```

Call `start!` explicitly to open listeners.

#### new-proxy-handler

```scheme def
(def (new-proxy-handler upstream
                        connect-timeout: (connect-timeout (IOTimeout 10))
                        response-timeout: (response-timeout (IOTimeout 300))
                        max-body: (max-body #f)
                        headers: (headers #f)
                        keep-alive: (keep-alive 32)
                        idle-timeout: (idle-timeout 30))
  => RequestHandler)
```

A reverse proxy: each request is passed to the HTTP/1.1 server at
`upstream` and its answer passed back as it comes, upgrades included. See
[reverse proxy handlers](server/handlers/proxy.md) for what goes up, what
comes back, kept connections and errors.

#### new-rate-limit-handler

```scheme def
(def (new-rate-limit-handler (next : RequestHandler)
                             events: (events 300)
                             window: (window 10)
                             key: (key request-client-ip)
                             shared: (shared #f))
  => RequestHandler)
```

Let each client make at most `events` requests in any `window` seconds
through to `next`, and answer the others 429 with `Retry-After`; with
`shared`, count together with other processes. See
[rate limit handlers](server/handlers/rate-limit.md).

#### new-static-mux

```scheme def
(def (new-static-mux . rules)
  => ServerMux)
```

Pass `StaticRule` values or triples of the form `path: path handler`, `rest: path handler`, `file: path filename` or `dir: prefix directory`. The first match wins. A miss returns the 404 handler.

#### proxy-request-headers

```scheme def
(def (proxy-request-headers (req : Request))
  => (AList :string :string))
```

The fields a proxied request sends up: its own without those of one hop,
with `X-Forwarded-For`, `X-Forwarded-Proto` and `X-Forwarded-Host` from the
connection. See [what goes up](server/handlers/proxy.md#what-goes-up).

#### proxy-response-headers

```scheme def
(def (proxy-response-headers (headers : (AList :string :string)))
  => (AList :string :string))
```

An answer's fields without those of one hop, ready for
[`relay!`](#relay-and-timeouts).

#### status-code->status

```scheme def
(def (status-code->status (status : :fixnum))
  => Status)
```

Return the corresponding registered status or raise an error for an unknown code.
