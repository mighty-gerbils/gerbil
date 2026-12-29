;;; -*- Gerbil -*-
;;; © vyzo
;;; http server implementation
(import :std/error
        :std/interface
        :std/log
        :std/iter
        :std/io
        :std/io/bio/buffer
        :std/net/ssl
        (only-in :std/net/ssl/error ssl-connection-lost?)
        :std/net/address
        :std/time/timeout
        :std/os/error
        (only-in :std/os/socket IPPROTO_IPV6)
        (only-in :std/os/sockopt SockOpt SockOpt-level)
        :std/string/stringer
        ../common/ioutil
        ./interface
        ./status
        ./request
        ./handlers/empty)
(export new-http-server)

;; the server system log
(deflogger syslog
  name: "/net/httpd"
  level: INFO)

;; No more than this is read and dropped of what a handler leaves of a request's
;; body, as much as Go's server reads. The connection is kept after a body with a
;; length. After one in chunks it is closed, but not before the client has sent
;; it: that would reset the connection, and the answer could be lost.
(defconst max-unread-body 262144)
;; and no longer than this is waited for it
(def unread-body-timeout (IOTimeout 1))

;; the server implementation
(definstance ListenerTable (Table ServerSocket :thread))
(definstance HandlerTable (Table StreamSocket :thread))

(defstruct http-server
  ((mx        :- :mutex)
   (cv        :- :condvar)
   (tgroup    :- :thread-group)
   (running   :- :boolean)
   (cfg       :- ServerConfig)
   (listeners :- ListenerTable)
   (handlers  :- HandlerTable))
  final: #t)

(def (new-http-server (cfg : ServerConfig))
  => Server
  (Server
   (http-server
    (make-mutex 'httpd)
    (make-condition-variable 'httpd)
    (make-thread-group 'httpd)
    #f cfg
    (:> ListenerTable (make-hash-table-eq))
    (:> HandlerTable (make-hash-table-eq)))))

(def (server-start! (self : http-server))
  => :void
  (do-with-lock self.mx
    (unless self.running
      (do-server-start! self))))

(def (server-stop! (self : http-server))
  => :void
  (do-with-lock self.mx
    (when self.running
      (do-server-stop! self))))

(def (server-restart! (self : http-server) (cfg : ServerConfig))
  => :void
  (do-with-lock self.mx
    (when self.running
      (do-server-stop! self))
    (set! self.cfg cfg)
    (do-server-start! self)))

(def (do-server-start! (self : http-server))
  => :void
  ;; ssl-ctx: TLS, its handshake done in the connection's own thread; a context, or a
  ;; procedure that gives one
  (def (start-listener! (sock : ServerSocket) (ssl-ctx #f))
    (with-error (ignore-errors (sock.close))
      (let* ((address (sock.address))
             (thread (spawn-actor (cut server-listener self sock address ssl-ctx)
                                  [] 'httpd/listener self.tgroup)))
        (self.listeners.set! sock thread))))

  (def (add-tcp-listener! addr)
    (syslog.info "adding tcp listener" address: addr)
    (start-listener!
     (tcp-listen addr
                 backlog: self.cfg.backlog
                 sockopts: (listener-sockopts self addr))))

  (def (add-ssl-listener! addr ssl-ctx)
    (syslog.info "adding ssl listener" address: addr)
    ;; a plain listener: a client that connects and says nothing (a browser's
    ;; preconnect) must not hold up the others while it does
    (start-listener!
     (tcp-listen addr
                 backlog: self.cfg.backlog
                 sockopts: (listener-sockopts self addr))
     ssl-ctx))

  (try
   (for (addr self.cfg.listen)
     (try
      (match addr
        ((? InetAddress? inaddr)
         (add-tcp-listener! inaddr))
        ((? string? str)
         (add-tcp-listener! (string->address str)))
        ([ssl: (? InetAddress? inaddr) (? SSL_CTX? ssl-ctx)]
         (add-ssl-listener! inaddr ssl-ctx))
        ;; the context for each handshake, asked as it begins: certificates can change
        ([ssl: (? InetAddress? inaddr) (? procedure? ssl-ctx)]
         (add-ssl-listener! inaddr ssl-ctx))
        ([ssl: (? string? str) (? string? cert-path) (? string? key-path)]
         (add-ssl-listener! (string->address str)
                            (make-server-ssl-context cert-path key-path)))
        (else
         (raise-bad-argument server-start! "server address" addr)))
      (catch (e)
        (syslog.error "error starting listener"
                      address: addr
                      exception: (exception->string e)))))
   (when (and (pair? self.cfg.listen)
              (fxzero? (self.listeners.length)))
     (raise-io-error server-start! "all configured listeners failed"
                     addresses: self.cfg.listen))
   (self.cfg.log.start!)
   (when self.cfg.access-log
     (self.cfg.access-log.start!))
   (set! self.running #t)
   (catch (e)
     (syslog.error "unhandled exception in start"
                     exception: (exception->string e))
     (ignore-errors (do-server-stop! self))
     (raise e))))

;; the options for a listener at addr: one of IPv6 is an error for a socket of another kind
(def (listener-sockopts (self : http-server) (addr : InetAddress))
  => (:- (AList SockOpt :t))
  (if (eq? addr.domain 'inet6)
    self.cfg.sockopts
    (filter (lambda (option) (not (fx= (SockOpt-level (car option)) IPPROTO_IPV6)))
            self.cfg.sockopts)))

(def (do-server-stop! (self : http-server))
  => :void
  (for (sock (in-hash-keys self.listeners) :- ServerSocket)
    (ignore-errors (sock.close)))
  (for (sock (in-hash-keys self.handlers) :- StreamSocket)
    (ignore-errors (sock.close)))
  (let (deadline (seconds->time (+ (##current-time-point) 3)))
    (def (wait-for-change!)
      (let (changed? (mutex-unlock! self.mx self.cv deadline))
        (mutex-lock! self.mx)
        (unless changed?
          (raise-timeout server-stop! "server shutdown deadline exceeded"))))
    (try
     (while (fx> (self.listeners.length) 0)
       (wait-for-change!))
     (while (fx> (self.handlers.length) 0)
       (wait-for-change!))
     (catch (e)
       (for (thread (in-hash-values self.listeners))
         (syslog.warn "terminating thread" thread: thread)
         (thread-terminate! thread))
       (for (thread (in-hash-values self.handlers))
         (syslog.warn "terminating thread" thread: thread)
         (thread-terminate! thread))
       (self.listeners.clear!)
       (self.handlers.clear!))))
  ;; each sink gets its stop! and the server is stopped, whatever fails
  (ignore-errors (self.cfg.log.stop!))
  (when self.cfg.access-log
    (ignore-errors (self.cfg.access-log.stop!)))
  (set! self.running #f))

(def (server-active-connections (self : http-server))
  => :fixnum
  (do-with-lock self.mx :- :fixnum
    (self.handlers.length)))

(def (server-config (self : http-server))
  => ServerConfig
  (do-with-lock self.mx :- ServerConfig
    (##structure-copy self.cfg)))

(def (client-ip (client : Address))
  => :string
  (if (InetAddress? client)
    (to-string (InetAddress-net client))
    ""))

(def (log-access! (sink     : LogSink)
                  (method   : :string)
                  (target   : :string)
                  (proto    : :string)
                  (host     : :string)
                  (request  : Request)
                  (response : ResponseHandler)
                  (start    : :flonum))
  => :void
  (deflogger-macros sink "/net/httpd/access")
  (let (seconds (/ (round (* 1000. (- (time->seconds (current-time)) start))) 1000.))
    (sink.info method
               target: target
               proto: proto
               host: host
               client: (client-ip (Request-client request))
               status: (response.status)
               time: seconds)))

(def (server-listener (self : http-server)
                      (sock : ServerSocket)
                      (address : Address)
                      (ssl-ctx #f))
  => :void
  (def (accept)
    (let (cli (sock.accept))
      (syslog.debug "incoming connection"
                    client: (cli.peer-address))
      (let (accepted
            (do-with-lock self.mx
              (if (fx< (self.handlers.length) self.cfg.max-connections)
                (let (thread (spawn/name 'httpd/handler (cut server-connection self cli ssl-ctx)))
                  (self.handlers.set! cli thread)
                  #t)
                #f)))
        (unless accepted
          (syslog.warn "rejected connection; active request limit reached")
          (ignore-errors (cli.close)))))
    (accept))

  (def (unregister!)
    (do-with-lock self.mx
      (self.listeners.delete! sock)
      (condition-variable-broadcast! self.cv)))

  (syslog.info "listener starting" address: address)
  (let loop ()
    (try
     (accept)
     (catch (OSError? e)
       (cond
        ((fx= (OSError-errno e) EBADF)
         (syslog.info "listener closed" address: address)
         (unregister!))
        (else
         (syslog.warn "error accepting connection"
                      error: (OSError-message e)
                      errno: (OSError-errno e))
         (loop))))
     (catch (Closed? e)
       (syslog.info "listener closed" address: address)
       (unregister!))
     (catch (e)
       (syslog.error "unhandled exception in listener"
                     exception: (exception->string e))
       (unregister!)))))

;; Called only after new-request validates framing. Unsupported or multiple
;; Expect fields retain their existing ignored behavior; no body input is read.
(def (request-expects-continue? (proto   : :string)
                               (headers :- (AList :string :string)))
  => :boolean
  (and (string=? proto "HTTP/1.1")
       (let loop ((rest headers :- (AList :string :string))
                  (seen? #f     :- :boolean))
         => :boolean
         (cond
          ((null? rest) seen?)
          ((equal? (caar rest) "Expect")
           (and (not seen?)
                (string-ci=? (cdar rest) "100-continue")
                (loop (cdr rest) #t)))
          (else (loop (cdr rest) seen?))))
       (if (aget "Transfer-Encoding" headers)
         #t
         (cond
          ((aget "Content-Length" headers)
           => (lambda ((length : :string))
                ;; Framing validation already checked all digits and duplicate agreement.
                (let (end (string-length length))
                  (let loop ((i 0 :- :fixnum))
                    => :boolean
                    (and (fx< i end)
                         (or (not (char=? (string-ref length i) #\0))
                             (loop (fx1+ i))))))))
          (else #f)))))

;; a connection: with ssl-ctx, the TLS handshake first, here and not in the listener
(def (server-connection (self : http-server) (cli : StreamSocket) ssl-ctx)
  => :void
  (if ssl-ctx
    (let (tls (try
               ;; Until the upgrade takes ownership, a failed lookup must close cli.
               (let (context (if (procedure? ssl-ctx)
                              (with-error (ignore-errors (cli.close)) (ssl-ctx))
                              ssl-ctx))
                 (ssl-server-upgrade cli context))
               (catch (e)
                 ;; The socket is closed. Logging must not keep its slot taken.
                 (ignore-errors
                  (syslog.debug "TLS handshake failed"
                                client: (ignore-errors (cli.peer-address))
                                exception: (call-with-output-string ""
                                             (cut display-exception e <>))))
                 #f)))
      (do-with-lock self.mx
        (self.handlers.delete! cli)
        (if tls
          (self.handlers.set! tls (current-thread))
          (condition-variable-broadcast! self.cv)))
      (when tls
        (server-handler self tls)))
    (server-handler self cli)))

(def (server-handler (self : http-server) (sock : StreamSocket))
  => :void
  (deflogger-macros self.cfg.log "/net/httpd/request")

  (def (finalize-response! response)
    (try
     (Closer-close response)
     #t
     (catch (OSError? e)
       (let (errno (OSError-errno e))
         (if (or (fx= errno EPIPE)
                 (fx= errno ECONNRESET))
           #f
           (raise e))))))

  (let ((reader (open-buffered-reader (sock.reader) self.cfg.request-buffer))
        (writer (open-buffered-writer (sock.writer) self.cfg.response-buffer)))

    ;; The connection boundary must not translate a mux/application exception
    ;; merely because it has the same type as a parser error.
    (def head (head-buffer-cache.get))
    (def reading-request-head? #f)
    (def reading-request-line? #f)
    (def reuse? #f)
    (def chunks? #f)

    ;; what the handler left of a request's body is before the next request
    ;; => whether it has all come
    (def (read-unread-body! body)
      => :boolean
      (or (zero? (delimited-remaining body))
          (sock.set-input-timeout! (timeout->deadline unread-body-timeout)))
      (try
       (buffer-detach! body)
       #t
       (catch (_)
         (Closer-close body)
         #f)))

    (def (read-unread-chunks! (body : BufferedReader))
      => :void
      (try
       (sock.set-input-timeout! (timeout->deadline unread-body-timeout))
       (let (buffer (make-u8vector 8192))
         (let loop ((left max-unread-body :- :fixnum))
           => :void
           (when (fxpositive? left)
             (let (n (body.read buffer 0 (fxmin left (u8vector-length buffer))))
               (unless (fxzero? n)
                 (loop (fx- left n)))))))
       (catch (_) (void))))

    (def (handle-next-request!)
      => :void
      (sock.set-input-timeout! (timeout->deadline self.cfg.request-timeout))
      (set! reading-request-head? #t)
      (set! reading-request-line? #t)
      (set! reuse? #f)
      (set! chunks? #f)
      ;; the clock is read only for an access log
      (let* ((access-log self.cfg.access-log)
             (start (if access-log (time->seconds (current-time)) 0.))
             ((values method target proto)
              (read-request-line! reader (box self.cfg.max-request-line) head
                                  self.cfg.target-octets?))
             (_ (set! reading-request-line? #f))
             (headers
              (read-headers! reader (box self.cfg.max-headers) head)
              :- (AList :string :string))
             (log (Logger self.cfg.log))
             (request
              (new-request method target proto headers sock reader log
                           self.cfg.chunked-over-length?))
             (_ (set! reading-request-head? #f))
             (response
              (rec response
                (new-response-handler
                 (RequestContext sock reader writer)
                 (Request-url request) (Request-headers request)
                 (lambda (url headers)
                   (set! (Request-url request) url)
                   (set! (Request-headers request)
                     (foldr cons
                            (Request-headers request)
                            headers))
                   (let (handler (self.cfg.mux.request-handler request))
                     (handler.handle-request! request response)))
                 (and (member proto '("HTTP/1.1" "HTTP/1.0"))
                      (request-persistent? proto (:- headers (AList :string :string)))
                      ;; Chunked input includes a trailer section after the body.
                      (not (aget "Transfer-Encoding" headers)))
                 (string=? method "HEAD"))))
             (handler
              (case proto
                (("HTTP/1.1" "HTTP/1.0")
                 (self.cfg.mux.request-handler request))
                (else
                 HTTP-Version-Not-Supported-handler))))
        (using ((handler  : RequestHandler)
                (request  : Request)
                (response : ResponseHandler))
          (try
           (self.cfg.log.info method
                              target: target
                              proto: proto)
           (sock.set-output-timeout! (timeout->deadline self.cfg.response-timeout))
           (when (request-expects-continue? proto (:- headers (AList :string :string)))
             (write-status-line! writer "HTTP/1.1" 100 "Continue")
             (write-newline! writer)
             (writer.flush))
           (handler.handle-request! request response)
           (set! reuse?
             (and (response-persistent? response)
                  (or (not (is-Delimited? request.body))
                      (<= (delimited-remaining request.body) max-unread-body))))
           (set! chunks?
             (and (not (is-Delimited? request.body))
                  (aget "Transfer-Encoding" headers)
                  #t))
           (catch (e)
             (self.cfg.log.error "unhandled exception in handler"
                           exception: (call-with-output-string ""
                                        (cut display-exception e <>)))
             ;; a response already begun is cut, not followed by a second one
             (unless (response-abort! response)
               (response.write! Internal-Server-Error '(("Connection" . "close")) #u8())))
           (finally
            (unless (or chunks? (and reuse? (is-Delimited? request.body)))
              (request.body.close))
            (unless (finalize-response! response)
              (set! reuse? #f))
            (when access-log
              (log-access! access-log method target proto
                           (or (aget "Host" headers) "")
                           request response start))
            ;; the answer is sent by now, and doesn't wait for a slow client
            (when (and reuse? (is-Delimited? request.body))
              (set! reuse? (read-unread-body! request.body)))
            (when chunks?
              (read-unread-chunks! request.body)
              (request.body.close)))))))

    (try
     (let loop ()
       (handle-next-request!)
       (when reuse?
         (sock.set-input-timeout!
          (timeout->deadline (or self.cfg.idle-timeout self.cfg.request-timeout)))
         ;; EOF, a reset and idle timeout between requests end the connection quietly.
         (unless (try (eof-object? (reader.peek-u8))
                      (catch (Timeout? _) #t)
                      (catch (OSError? e)
                        (if (memv (OSError-errno e) [ECONNRESET EPIPE]) #t (raise e)))
                      (catch (ssl-connection-lost? e) #t))
           (loop))))
     (catch (e)
       (try
        (if (and reading-request-head?
                 (HTTPInputError? e))
          (begin
            (sock.set-output-timeout! (timeout->deadline self.cfg.response-timeout))
            (let ((values code text)
                  (cond
                   ((not (HeadTooLong? e)) (values 400 "Bad Request"))
                   (reading-request-line? (values 414 "Request-URI Too Long"))
                   (else (values 431 "Request Header Fields Too Large"))))
              (write-status-line! writer "HTTP/1.1" code text))
            (write-header! writer "Connection" "close")
            (write-header! writer "Content-Length" "0")
            (write-newline! writer)
            (writer.flush))
          (raise e))
        (catch (e)
          (syslog.error "unhandled exception in handler"
                        exception: (call-with-output-string ""
                                     (cut display-exception e <>))))))
     (finally
      (head-buffer-cache.put! head)
      (ignore-errors (reader.close))
      (ignore-errors (writer.close))
      (ignore-errors (sock.close))
      (do-with-lock self.mx
        (self.handlers.delete! sock)
        (condition-variable-broadcast! self.cv))))))

(implement Server http-server
  (start!   __server-start!)
  (stop!    __server-stop!)
  (restart! __server-restart!)
  (config   __server-config)
  (active-connections __server-active-connections))
