;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; reverse proxy handlers: each request handed on to another HTTP/1.1
;;; server, its answer passed back as it comes, WebSockets included.
(import :std/error
        :std/interface
        :std/io
        :std/net/address
        (only-in :std/net/ssl/error ssl-connection-lost?)
        :std/net/url
        :std/os/error
        :std/string/misc
        :std/string/stringer
        :std/time/timeout
        ../../common/ioutil
        ../../common/chunked
        ../interface
        ../request
        ../status)
(export new-proxy-handler
        proxy-request-headers
        proxy-response-headers)

;; The upstream is an endpoint address or its text ("inet4:127.0.0.1:3000").
;; connect-timeout bounds the connection to it, response-timeout the wait for
;; its answer's head (a long report); the bodies then take as long as they take.
;; max-body bounds a request's body (#f: no bound): a longer one is refused
;; with 413. headers: a procedure from the request and the headers that go up
;; to those that do, for a site's own changes. keep-alive: how many idle
;; connections to the server behind are kept for the next requests (0: a
;; connection per request); one idle longer than idle-timeout seconds is not
;; used again (it is closed when it is next looked at: a limit on reuse, not
;; a timer).
(defstruct upstream-conn
  ((sock  :- StreamSocket)
   (in    :- BufferedReader)
   (out   :- BufferedWriter)
   (since :- :flonum)
   ;; for the answers' bodies, kept with the connection
   (buffer :- :u8vector)
   ;; for the answers' heads
   (head :- head-buffer))
  final: #t)

(defstruct proxy-handler
  ((upstream         :- :t)
   (connect-timeout  :- IOTimeout)
   (response-timeout :- IOTimeout)
   (max-body         :- (Maybe :fixnum))
   (headers          :- (Maybe :procedure))
   (keep-alive       :- :fixnum)
   (idle-timeout     :- :flonum)
   (idle             :- (List upstream-conn))
   (mutex            :- :t)))

(def (new-proxy-handler upstream
                        connect-timeout: (connect-timeout (IOTimeout 10))
                        response-timeout: (response-timeout (IOTimeout 300))
                        max-body: (max-body #f)
                        headers: (headers #f)
                        keep-alive: (keep-alive 32)
                        idle-timeout: (idle-timeout 30))
  => RequestHandler
  (RequestHandler
   (make-proxy-handler upstream connect-timeout response-timeout max-body headers
                       keep-alive (exact->inexact idle-timeout) [] (make-mutex 'proxy))))

;;; Connections to the server behind

(def (upstream-connect (self : proxy-handler))
  => upstream-conn
  (let (sock (tcp-connect (upstream-endpoint self.upstream) self.connect-timeout))
    (upstream-conn sock (open-buffered-reader (StreamSocket-reader sock))
                   (open-buffered-writer (StreamSocket-writer sock)) 0.
                   (make-u8vector buffer-size) (new-head-buffer))))

(def (upstream-close! (conn : upstream-conn))
  => :void
  (ignore-errors (StreamSocket-close conn.sock)))

;; an idle connection kept from an earlier request, or #f
(def (upstream-take! (self : proxy-handler))
  => (Maybe upstream-conn)
  (let (now (##current-time-point))
    (mutex-lock! self.mutex)
    (let loop ()
      (match self.idle
        ([] (mutex-unlock! self.mutex) #f)
        ([conn . rest]
         (set! self.idle rest)
         (if (> (- now (upstream-conn-since conn)) self.idle-timeout)
           (begin (upstream-close! conn) (loop))
           (begin (mutex-unlock! self.mutex) conn)))))))

;; kept for the next request, unless enough are kept already
(def (upstream-keep! (self : proxy-handler) (conn : upstream-conn))
  => :void
  (set! conn.since (##current-time-point))
  (mutex-lock! self.mutex)
  (if (fx< (length self.idle) self.keep-alive)
    (begin (set! self.idle (cons conn self.idle)) (mutex-unlock! self.mutex))
    (begin (mutex-unlock! self.mutex) (upstream-close! conn))))

(defconst buffer-size 65536)

;;; Headers

;; one hop's fields, never passed on (RFC 9110, 7.6.1), with the fields the
;; proxy frames itself
(def hop-fields
  '("connection" "keep-alive" "proxy-connection" "proxy-authenticate"
    "proxy-authorization" "te" "trailer" "transfer-encoding" "upgrade"
    "content-length" "expect"))

;; is the name one of these lowercase names, whatever its case
(def (name-in? (name :- :string) (names :- (List :string)))
  => :boolean
  (let loop ((names names))
    (cond ((null? names) #f)
          ((string-ci=? name (car names)) #t)
          (else (loop (cdr names))))))

(def (field-tokens (headers : (AList :string :string)) (name : :string))
  => (:- (List :string))
  (let loop ((rest headers) (out []))
    (cond
     ((null? rest) (reverse out))
     ((string-ci=? (caar rest) name)
      (loop (cdr rest)
            (foldl (lambda (token out)
                     (let (token (string-downcase (string-trim token)))
                       (if (fxzero? (string-length token)) out (cons token out))))
                   out
                   (string-split (cdar rest) #\,))))
     (else (loop (cdr rest) out)))))

;; the end-to-end fields: without one hop's, those its Connection names, and
;; these others
(def (end-to-end (headers : (AList :string :string)) (others :- (List :string) := []))
  => (:- (AList :string :string))
  (let (named (if (assoc-ci "Connection" headers) (field-tokens headers "Connection") []))
    (filter (lambda (field)
              (let (name (car field))
                (not (or (name-in? name hop-fields)
                         (and (pair? named) (name-in? name named))
                         (and (pair? others) (name-in? name others))))))
            headers)))

(def (assoc-ci (name :- :string) (headers :- (AList :string :string)))
  (let loop ((rest headers))
    (cond ((null? rest) #f)
          ((string-ci=? (caar rest) name) (car rest))
          (else (loop (cdr rest))))))

(def (upgrade-request? (headers : (AList :string :string)))
  => :boolean
  (and (assoc-ci "Connection" headers)
       (member "upgrade" (field-tokens headers "Connection"))
       (assoc "Upgrade" headers)
       #t))

;; the client's address, without its port
(def (client-ip (client : Address))
  (if (InetAddress? client)
    (to-string (InetAddress-net client))
    ""))

;; What goes up: the end-to-end fields, the original Host, and who asked.
;; X-Forwarded-For is the connection's own address, whatever the client said:
;; a server behind believes it.
(def (proxy-request-headers (req : Request))
  => (:- (AList :string :string))
  (let* ((headers (Request-headers req))
         (kept (end-to-end headers '("x-forwarded-for" "x-forwarded-proto" "x-forwarded-host")))
         (host (assoc "Host" headers)))
    (append kept
            [(cons "X-Forwarded-For" (client-ip (Request-client req)))
             (cons "X-Forwarded-Proto" (URL-proto (Request-url req)))]
            (if host [(cons "X-Forwarded-Host" (cdr host))] []))))

;; What comes back: the end-to-end fields; the server writes the framing.
(def (proxy-response-headers (headers : (AList :string :string)))
  => (:- (AList :string :string))
  (end-to-end headers))

;;; Bodies

;; up to the buffer's size, at least one byte, or 0 at the end; what has come
;; is passed on at once (an event stream's line must not wait for a full buffer)
(def (read-some! (in : BufferedReader) (buffer : :u8vector))
  => :fixnum
  (if (eof-object? (in.peek-u8))
    0
    (in.read buffer 0 (fxmax 1 (fxmin (u8vector-length buffer) (in.available))) 1)))

(def (copy-all! (in : BufferedReader) (out : BufferedWriter))
  => :void
  (let (buffer (make-u8vector buffer-size))
    (let loop ()
      (let (n (read-some! in buffer))
        (when (fx> n 0)
          (out.write buffer 0 n)
          (out.flush)
          (loop))))))

;; The answer's body passed to the client; #f when the client left before its
;; end (a closed tab with an event stream): nothing to report. A failure of
;; the server behind is raised, so that the client's connection is cut, not
;; ended as if the body were whole.
(def (relay-body! (in : BufferedReader) (out : BufferedWriter) (buffer :- :u8vector))
  => :boolean
  (begin
    (let loop ()
      (let (n (read-some! in buffer))
        (or (fxzero? n)
            (and (client-write! out buffer n) (loop)))))))

(def (client-write! (out : BufferedWriter) (buffer : :u8vector) (n : :fixnum))
  => :boolean
  (unless-client-gone (out.write buffer 0 n) (out.flush) #t))

;; what is sent to the client: the last value, or #f when the client has left
(defrule (unless-client-gone body ...)
  (with-catch
   (lambda (e) (if (client-gone? e) #f (raise e)))
   (lambda () body ...)))

(def (client-gone? e)
  => :boolean
  (or (and (OSError? e) (memv (OSError-errno e) [EPIPE ECONNRESET]) #t)
      (ssl-connection-lost? e)))

;; a Content-Length as given, for an answer without a body (HEAD, 304): it
;; frames nothing, so one that is invalid is only not passed on
(def (given-length (headers : (AList :string :string)))
  => (Maybe :fixnum)
  (let (n (with-catch (lambda (_) #f) (lambda () (request-content-length headers))))
    (and (fixnum? n) n)))

;; An answer whose Content-Length is invalid, or whose Content-Length fields
;; disagree: its framing is unknown, so it is not relayed (RFC 9112, 6.3, 5).
(deferror-class (ProxyInvalidLength IOError) ())

(deferror-class (ProxyBodyTooLarge IOError) ())

;; The request's body, chunked when it came chunked, counted against max-body.
(def (send-body! (in : BufferedReader) (out : BufferedWriter) chunked? (max-body : (Maybe :fixnum)))
  => :void
  (let ((buffer (make-u8vector buffer-size))
        (sink (if chunked? (open-buffered-writer (open-chunked-writer out #f)) out)))
    (using (sink sink : BufferedWriter)
      (let loop ((total 0))
        (let (n (read-some! in buffer))
          (when (fx> n 0)
            (when (and max-body (> (+ total n) max-body))
              (raise (ProxyBodyTooLarge "request body larger than allowed" irritants: [max-body])))
            (sink.write buffer 0 n)
            (sink.flush)
            (loop (+ total n)))))
      (when chunked? (sink.close))
      (out.flush))))

;;; The answer

(def (answer! (res : ResponseHandler) (status : Status) (text : :string))
  (res.write! status '(("Content-Type" . "text/plain; charset=utf-8")) (string->utf8 text)))

(def (upstream-endpoint upstream)
  (if (string? upstream)
    (resolve->endpoint (string->address upstream))
    upstream))

;; the methods a proxy may send twice (RFC 9110, 9.2.2)
(def idempotent-methods '("GET" "HEAD" "OPTIONS" "TRACE" "PUT" "DELETE"))

;; A kept connection the server behind closed before a byte of its answer.
(deferror-class (UpstreamClosed IOError) ())

;; a kept connection found closed by the server behind: what was sent was not
;; read there
(def (stale-connection? e)
  => :boolean
  (or (UpstreamClosed? e)
      (and (OSError? e) (memv (OSError-errno e) [EPIPE ECONNRESET]) #t)))

;; the fields that go up, after the site's hook
(def (upstream-fields (self : proxy-handler) (req : Request))
  => (AList :string :string)
  (let (fields (proxy-request-headers req))
    (if self.headers
      ;; the hook's promise: an alist of strings
      (:- (self.headers req fields) (AList :string :string))
      fields)))

(def (handle-proxy! (self : proxy-handler) (req : Request) (res : ResponseHandler))
  (let* ((headers (Request-headers req))
         (length (let (cl (assoc "Content-Length" headers)) (and cl (string->number (cdr cl)))))
         (chunked? (and (assoc "Transfer-Encoding" headers) #t))
         (upgrading? (upgrade-request? headers))
         (bodied? (or upgrading? chunked? (and length (> length 0) #t)))
         (acted (box #f)))
    (cond
     ((and self.max-body length (> length self.max-body))
      (answer! res Request-Entity-Too-Large "Request body too large\n"))
     (else
      ;; a failure of the hook is the site's, not the server behind's: it is
      ;; raised, and the request is not sent
      (let (fields (upstream-fields self req))
        ;; an upload, a download or a stream lasts as long as it lasts
        (res.timeouts! !NoTimeout !NoTimeout)
        (try
         ;; Only a request that may be sent twice takes a kept connection:
         ;; one the server behind closed meanwhile fails before its answer,
         ;; and the request goes again on a new one. A body, or a method that
         ;; is not idempotent, goes once, on a new connection.
         (let (kept (and (not bodied?)
                         (member (Request-method req) idempotent-methods)
                         (fx> self.keep-alive 0)
                         (upstream-take! self)))
           (when (or (not kept)
                     (eq? (exchange! self req res fields kept #t acted length chunked? upgrading?) 'again))
             (exchange! self req res fields (upstream-connect self) #f acted length chunked? upgrading?)))
         (catch (ProxyBodyTooLarge? e)
           (if (unbox acted) (raise e) (answer! res Request-Entity-Too-Large "Request body too large\n")))
         (catch (Timeout? e)
           (if (unbox acted) (raise e) (answer! res Gateway-Timeout "The server behind did not answer in time\n")))
         (catch (e)
           (if (unbox acted) (raise e) (answer! res Bad-Gateway "The server behind could not be reached\n")))))))))

;; One request on one connection to the server behind, its answer passed
;; on. The connection is kept for the next request when the answer was
;; whole and framed (a length or chunks), the request's body was all sent,
;; and both sides may keep it; else closed. 'again when a kept connection
;; turned out closed (stale-connection?) before any answer: the request
;; may go again on a new one. Any other failure is raised.
(def (exchange! (self : proxy-handler) (req : Request) (res : ResponseHandler)
                (fields : (AList :string :string))
                (conn : upstream-conn) (kept? : :boolean) (acted : :t)
                length chunked? upgrading?)
  (let ((sock conn.sock)
        (up-in conn.in)
        (up-out conn.out)
        (body #f)
        (body-error (box #f))
        (body-done (box #f))
        (headed? #f)
        (keep? #f)
        (headers (Request-headers req)))
    (try
     (with-catch
      (lambda (e)
        (if (and kept? (not headed?) (not (unbox acted)) (stale-connection? e))
          'again
          (raise e)))
      (lambda ()
        ;; the request's head
        (write-string! up-out (string-append (Request-method req) " " (request-target req) " HTTP/1.1"))
        (write-newline! up-out)
        (write-headers! up-out fields)
        (cond
         (upgrading?
          (write-header! up-out "Connection" "Upgrade")
          (write-header! up-out "Upgrade" (cdr (assoc "Upgrade" headers))))
         (else
          (write-header! up-out "Connection" (if (fx> self.keep-alive 0) "keep-alive" "close"))
          (cond
           (chunked? (write-header! up-out "Transfer-Encoding" "chunked"))
           ((and length (> length 0)) (write-header! up-out "Content-Length" (number->string length))))))
        (write-newline! up-out)
        (up-out.flush)
        ;; its body, while the answer is awaited: a server may refuse before the end of an upload
        (when (and (not upgrading?) (or chunked? (and length (> length 0))))
          (set! body
            (spawn/name 'proxy-body
                        (lambda ()
                          ;; a body that fails ends the request: the server behind
                          ;; would wait for the rest
                          (with-catch
                           (lambda (e) (set-box! body-error e) (ignore-errors (sock.close)))
                           (lambda ()
                             (send-body! (Request-body req) up-out chunked? self.max-body)
                             (set-box! body-done #t)))))))
        ;; the answer's head, past any 1xx but 101
        (sock.set-input-timeout! (timeout->deadline self.response-timeout))
        (with-catch
         (lambda (e) (raise (or (unbox body-error) e)))
         (lambda ()
           ;; a kept connection the server behind closed ends before its first byte
           (when (and kept? (eof-object? (up-in.peek-u8)))
             (raise (UpstreamClosed "the server behind closed the connection")))
           (let read-head ()
             (let* (((values code line) (read-status-line! up-in (box 1024) conn.head))
                    (up-headers (read-headers! up-in (box 65536) conn.head)))
               (set! headed? #t)
               (if (and (fx< code 200) (not (fx= code 101)))
                 (read-head)
                 (let (status (Status code (status-text line)))
                   (sock.set-input-timeout! !NoTimeout)
                   (cond
                    ((and (fx= code 101) upgrading?)
                     (set-box! acted #t)
                     (let (ctx (res.upgrade! (filter (lambda (field) (not (string-ci=? (car field) "Connection")))
                                                     up-headers)))
                       (relay-both-ways! ctx up-in up-out sock)))
                    (else
                     (let (framing (response-framing (Request-method req) code up-headers))
                       (set-box! acted #t)
                       (let (out (unless-client-gone
                                  (res.relay! status (proxy-response-headers up-headers)
                                              (cond
                                               ((eqv? framing 0) (given-length up-headers))
                                               ((fixnum? framing) framing)
                                               (else #f)))))
                         ;; a failure of the server behind is raised before out is
                         ;; closed: the server cuts the response, its framing unfinished
                         (when out
                           (using (out :- BufferedWriter)
                             (if (or (eqv? framing 0)
                                     (relay-body! (if (eq? framing 'chunked)
                                                    (open-buffered-reader (open-chunked-reader up-in))
                                                    (if (fixnum? framing) (up-in.delimit framing) up-in))
                                                  out conn.buffer))
                               (begin
                                 (unless-client-gone (out.close))
                                 ;; the answer was whole: the connection may serve the next request
                                 (when (and (not (eq? framing 'close))
                                            (fx> self.keep-alive 0)
                                            (string-prefix? "HTTP/1.1 " line)
                                            (not (member "close" (field-tokens up-headers "Connection"))))
                                   ;; after chunks, the trailer section
                                   (when (eq? framing 'chunked)
                                     (read-headers! up-in (box 65536) conn.head))
                                   (set! keep? #t)))
                               ;; the client left: a counted body closed short ends its connection
                               (ignore-errors (out.close)))))))))))))))))
     (finally
      ;; The upload ends with the exchange, however it ends. An answer that
      ;; came before its end (a 413), or a failure, leaves the worker reading
      ;; from the client with no deadline: it is stopped, and the connection
      ;; behind is not kept (the rest of the body never went up). The client's
      ;; is not kept either when its body was not all read (the server's rule).
      (when body
        (unless (unbox body-done)
          (set! keep? #f)
          (ignore-errors (thread-terminate! body)))
        (ignore-errors (thread-join! body))
        (when (unbox body-error) (set! keep? #f)))
      (if keep?
        (upstream-keep! self conn)
        (upstream-close! conn))))))

;; the request's target as it came: the path and the query
(def (request-target (req : Request))
  => :string
  (let (url (Request-url req))
    (if (URL-query url)
      (string-append (URL-path url) "?" (URL-query url))
      (URL-path url))))

;; "HTTP/1.1 200 OK" → "OK"
(def (status-text (line : :string))
  => :string
  (let* ((first (string-index line #\space))
         (second (and first (string-index line #\space (fx1+ first)))))
    (if second (substring line (fx1+ second) (string-length line)) "")))

;; How the answer is framed: a number of bytes, 'chunked, or 'close (RFC
;; 9112, 6.3). No body first, then Transfer-Encoding, then Content-Length,
;; read as the server reads a request's: decimal digits only, every field
;; agreeing. An invalid one raises ProxyInvalidLength, before anything goes
;; to the client: the handler answers 502 and closes the connection behind.
;; Without a length, the body runs to the connection's end.
(def (response-framing (method : :string) (code : :fixnum) (headers : (AList :string :string)))
  (cond
   ((or (string=? method "HEAD") (fx< code 200) (fx= code 204) (fx= code 304)) 0)
   ((pair? (field-tokens headers "Transfer-Encoding"))
    (if (equal? (car (reverse (field-tokens headers "Transfer-Encoding"))) "chunked") 'chunked 'close))
   (else
    (let (n (with-catch
             (lambda (_)
               (raise (ProxyInvalidLength "invalid Content-Length from the server behind")))
             (lambda () (request-content-length headers))))
      (cond
       ((not n) 'close)
       ((fixnum? n) n)
       (else (raise (ProxyInvalidLength "Content-Length from the server behind too large"
                                        irritants: [n]))))))))

;; a switched connection: both ways at once, until either side ends
(def (relay-both-ways! (ctx : RequestContext) (up-in : BufferedReader) (up-out : BufferedWriter) (sock : StreamSocket))
  (let (outward (spawn/name 'proxy-upgrade
                            (lambda ()
                              (ignore-errors (copy-all! ctx.reader up-out))
                              (ignore-errors (sock.close)))))
    (ignore-errors (copy-all! up-in ctx.writer))
    (ignore-errors (ctx.sock.close))
    (ignore-errors (thread-join! outward))))

(implement RequestHandler proxy-handler
  (handle-request!
   (lambda (self req res)
     (handle-proxy! self req res))))
