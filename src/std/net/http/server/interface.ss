;;; -*- Gerbil -*-
;;; © vyzo
;;; http server related interfaces
(import :std/io
        :std/log
        :std/net/url
        :std/net/address
        (only-in :std/os/sockopt SockOpt)
        :std/time/timeout)
(export #t)

;; Request represents an incoming HTTP request
(defstruct Request
  ((url     :- URL)
   (proto   :- :string)
   (method  :- :string)
   (headers :- (AList :string :string))
   (body    :- BufferedReader)
   (client  :- Address)
   (log     :- Logger)
   ;; the request line's target, as it came
   (target  :- :string)
   ;; the address the client connected to
   (local   :- Address))
  final: #t)

;; RequestContext encapsulates connection network state
(defstruct RequestContext
  ((sock   :- StreamSocket)
   (reader :- BufferedReader)
   (writer :- BufferedWriter))
  final: #t)

;; Status represents the response status of a request
(defstruct Status
  ((code :- :fixnum)
   (text :- :string))
  final: #t)

;; ResponseHandler encapsulates the server interface for writing responses.
;; handlers must call exactly one of the response methods.
(interface ResponseHandler
  ;; write a response in one go
  (write! (status  : Status)
          (headers : (AList :string :string))
          (body    : :u8vector))
  => :void

  ;; begin writing a streaming response with chunked encoding
  (begin! (status  : Status)
          (headers : (AList :string :string)))
  => BufferedWriter

  ;; redirect a response internally in the server
  (redirect! (url     : URL)
             (headers : (AList :string :string)))
  => :void

  ;; upgrade a connection
  (upgrade! (headers : (AList :string :string)))
  => RequestContext

  ;; proxy a connection
  (proxy!)
  => RequestContext

  ;; begin a response framed as another server framed it, for a proxy:
  ;; the status and headers are written as given, with no compression and
  ;; no field added but Connection and the framing. The body is `length`
  ;; bytes, sent with a Content-Length; with #f it is sent in chunks, or
  ;; until the connection closes when the connection is not kept. A HEAD
  ;; response or a status without a body keeps the Content-Length and
  ;; sends no body. The connection stays open for the next request when
  ;; the body is complete. Close the writer when the body is done.
  (relay! (status  : Status)
          (headers : (AList :string :string))
          (length  : (Maybe :fixnum)))
  => BufferedWriter

  ;; replace the connection's input and output deadlines, counted from now:
  ;; a long upload, a long download or an event stream outlasts the
  ;; server's request and response timeouts.
  (timeouts! (input  : IOTimeout)
             (output : IOTimeout))
  => :void

  ;; the status code of the response begun, for a log; 0 before one is
  ;; begun and after proxy!
  (status)
  => :fixnum
  )

;; RequestHandler encapsulates logic for handling a request
(interface RequestHandler
  ;; handle a request.
  ;; the handler must call exactly one of the response handler methods
  ;; to finish the request before returning.
  (handle-request! (req  : Request)
                   (resp : ResponseHandler))
  => :void
  )

;; ServerMux multiplexes requests handler and selects the apropriate
;; handler for a request
(interface ServerMux
  ;; resolve a handler for a request; the Mux should always resolve
  ;; and return a 404 handler for unreachable paths
  (request-handler (req : Request))
  => RequestHandler
  )

;; ServerConfig is the server configuration
(defclass ServerConfig
  (;; the server mux
   (mux : ServerMux)
   ;; the server request log
   (log : LogSink)
   ;; TCP addresses or [ssl: address context] / [ssl: string cert-path key-path].
   ;; The context may be a procedure of no arguments: called for each handshake, it
   ;; gives the context to use, so a server can change its certificate as it runs.
   ;; The server checks each SSL specification when starting its listener.
   (listen : (List (U InetAddress :string :pair)))
   ;; Each socket option determines the type of its own value. Those of IPv6 (IPPROTO_IPV6)
   ;; are set on the IPv6 listeners only.
   (sockopts : (AList SockOpt :t) := default-listen-sockopts)
   ;; backlog for listening sockets
   (backlog  : :fixnum := default-listen-backlog)
   ;; max concurrent connections to prevent DOS attacks
   (max-connections : :fixnum := 1024)
   ;; maximum length of request line
   (max-request-line : :fixnum := 1024)
   ;; max header size for requests
   (max-headers  : :fixnum := 32768)
   ;; request input buffer size
   (request-buffer : :fixnum := 32768)
   ;; response output buffer
   (response-buffer : :fixnum := 32768)
   ;; request input timeout
   (request-timeout  : IOTimeout := (IOTimeout 30))
   ;; request output timeout
   (response-timeout : IOTimeout := (IOTimeout 120))
   ;; how long a kept connection waits for its next request; #f: the request
   ;; timeout. A front such as a CDN keeps its connections for minutes, and a
   ;; request it sends as the server gives up on the connection is lost.
   (idle-timeout : (Maybe IOTimeout) := #f)
   ;; an access log: a record as each request ends, with its method, target,
   ;; host, client, status and time taken (seconds)
   (access-log : (Maybe LogSink) := #f)
   ;; octets above 127 in a request's target (obs-text), taken as Go's server takes
   ;; them; #f: refused with 400, as RFC 9112's grammar has it
   (target-octets? : :boolean := #f)
   ;; a request with both Content-Length and chunked Transfer-Encoding: #f refuses
   ;; it with 400; #t goes by the chunks alone, without the Content-Length, and
   ;; closes the connection after (RFC 9112 6.3; Go's server does this)
   (chunked-over-length? : :boolean := #f))
  final: #t)

;; Server is the http server control interface
(interface Server
  ;; start the server
  (start!)
  => :void

  ;; stop a running server
  (stop!)
  => :void

  ;; number of active requests
  (active-connections)
  => :fixnum

  ;; returns a copy of the current configuration
  (config)
  => ServerConfig

  ;; dynamically changes the server configuration
  ;; and restarts the server
  (restart! (cfg : ServerConfig))
  => :void
  )
