# HTTP server contracts

A Server accepts connections. A mux selects a RequestHandler and passes it
the incoming request and a ResponseHandler. These contracts separate routing
from response generation.

The same handler can serve several routes. It receives the selected request
and a way to send the response, so it can also run under a different mux
without knowing how the route matched.

```scheme
(import :std/net/http/server/interface)
```

## Exports

| Binding | Description |
| --- | --- |
| [`Request`](#request) | Inspect the incoming message. |
| [`RequestContext`](#requestcontext) | Take over a connection. |
| [`RequestHandler`](#requesthandler) | Handle one request. |
| [`ResponseHandler`](#responsehandler) | Choose one response operation. |
| [`Server`](#server) | Control the server. |
| [`ServerConfig`](#serverconfig) | Choose listeners, logging and dispatch. |
| [`ServerMux`](#servermux) | Select a handler. |
| [`Status`](#status) | Represent an HTTP status. |

See also [HTTP server](../server.md).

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

`Request` describes an incoming HTTP request. The `client` and `local` fields identify the peer and server addresses respectively.

See [`Request`](../server.md#request) in the HTTP server reference.

#### RequestContext

```scheme def
(defstruct RequestContext
  ((sock   :- StreamSocket)
   (reader :- BufferedReader)
   (writer :- BufferedWriter))
  final: #t)
```

RequestContext encapsulates connection network state.

See [`RequestContext`](../server.md#requestcontext) in the HTTP server reference.

#### RequestHandler

```scheme def
(interface RequestHandler
  (handle-request! (req  : Request)
                   (resp : ResponseHandler))
  => :void)
```

RequestHandler encapsulates logic for handling a request.

See [`RequestHandler`](../server.md#requesthandler) in the HTTP server reference.

#### ResponseHandler

```scheme def
(interface ResponseHandler
  (write! (status  : Status)
          (headers : (AList :string :string))
          (body    : :u8vector))
  => :void

  (begin! (status  : Status)
          (headers : (AList :string :string)))
  => BufferedWriter

  (redirect! (url     : URL)
             (headers : (AList :string :string)))
  => :void

  (upgrade! (headers : (AList :string :string)))
  => RequestContext

  (proxy!)
  => RequestContext

  (relay! (status  : Status)
          (headers : (AList :string :string))
          (length  : (Maybe :fixnum)))
  => BufferedWriter

  (timeouts! (input  : IOTimeout)
             (output : IOTimeout))
  => :void

  (status)
  => :fixnum)
```

ResponseHandler encapsulates the server interface for writing responses.
handlers must call exactly one of the response methods. `status` is not one:
it is the code of the response begun, 0 before one and after `proxy!`.
`relay!` begins a response framed as another server framed it, and
`timeouts!` replaces the connection's deadlines; see
[`ResponseHandler`](../server.md#relay-and-timeouts) in the HTTP server reference.

See [`ResponseHandler`](../server.md#responsehandler) in the HTTP server reference.

#### Server

```scheme def
(interface Server
  (start!)
  => :void

  (stop!)
  => :void

  (active-connections)
  => :fixnum

  (config)
  => ServerConfig

  (restart! (cfg : ServerConfig))
  => :void)
```

Server is the http server control interface.

See [`Server`](../server.md#server) in the HTTP server reference.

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

ServerConfig is the server configuration. `idle-timeout` (`#f`: the request
timeout), `access-log`, `target-octets?` and `chunked-over-length?` are off by
default.

See [`ServerConfig`](../server.md#serverconfig) in the HTTP server reference.

#### ServerMux

```scheme def
(interface ServerMux
  (request-handler (req : Request))
  => RequestHandler)
```

ServerMux multiplexes requests handler and selects the apropriate handler
for a request.

See [`ServerMux`](../server.md#servermux) in the HTTP server reference.

#### Status

```scheme def
(defstruct Status
  ((code :- :fixnum)
   (text :- :string))
  final: #t)
```

Status represents the response status of a request.

See [`Status`](../server.md#status) in the HTTP server reference.
