;;; -*- Gerbil -*-
;;; © vyzo
;;; http server implementation
(import :std/error
        :std/interface
        :std/io
        :std/io/bio/buffer
        :std/log
        :std/net/url
        :std/net/ssl
        :std/net/address
        :std/encoding/zlib
        :std/string/misc
        :std/string/stringer
        :std/time/timeout
        ../common/ioutil
        ../common/chunked
        ./encoding
        ./interface
        ./status)
(export new-request
        new-response-handler
        request-persistent?
        response-persistent?
        response-abort!
        validate-request-host!
        request-content-length
        (struct-out MalformedHost)
        (struct-out MalformedContentLength)
        (struct-out MalformedRequestFraming))

(deferror-class (MalformedHost HTTPInputError) ())
(defraise/context (raise-malformed-host where message irritants ...)
  (MalformedHost message irritants: [irritants ...]))
(deferror-class (MalformedContentLength HTTPInputError) ())
(defraise/context (raise-malformed-content-length where message irritants ...)
  (MalformedContentLength message irritants: [irritants ...]))
(deferror-class (MalformedRequestFraming HTTPInputError) ())
(defraise/context (raise-malformed-request-framing where message irritants ...)
  (MalformedRequestFraming message irritants: [irritants ...]))

;; Headers come from read-headers!, which canonicalizes names and retains
;; occurrences. Validate before URL construction, body setup or mux dispatch.
(def (validate-request-host! (proto   : :string)
                             (headers : (AList :string :string)))
  => :void
  (let loop ((rest headers :- (AList :string :string))
             (seen? #f     :- :boolean))
    => :void
    (if (pair? rest)
      (if (equal? (caar rest) "Host")
        (if seen?
          (raise-malformed-host validate-request-host! "duplicate Host")
          (loop (cdr rest) #t))
        (loop (cdr rest) seen?))
      (when (and (string=? proto "HTTP/1.1") (not seen?))
        (raise-malformed-host validate-request-host! "missing Host")))))

;; Read canonicalized fields before URL/body construction. Only decimal digits
;; are accepted: comma lists are rejected, not repaired. Separate occurrences
;; must agree numerically; generic arithmetic preserves arbitrarily large values.
;; Returns #f when absent, otherwise an exact nonnegative integer.
(def (request-content-length (headers : (AList :string :string)))
  => (Maybe :integer)
  (def (parse-length (value : :string))
    => :integer
    (let (end (string-length value))
      (when (fxzero? end)
        (raise-malformed-content-length request-content-length "empty Content-Length"))
      (let loop ((index 0 :- :fixnum) (length 0 :- :integer))
        => :integer
        (if (fx= index end)
          length
          (let (digit (fx- (char->integer (string-ref value index)) 48))
            (unless (fx<= 0 digit 9)
              (raise-malformed-content-length request-content-length "nondecimal Content-Length"))
            (loop (fx1+ index) (+ (* length 10) digit)))))))
  (let loop ((rest headers :- (AList :string :string))
             (length #f    :? :integer))
    => (Maybe :integer)
    (if (pair? rest)
      (if (equal? (caar rest) "Content-Length")
        (let (next (parse-length (cdar rest)))
          (when (and length (not (= length next)))
            (raise-malformed-content-length request-content-length "inconsistent Content-Length"))
          (loop (cdr rest) next))
        (loop (cdr rest) length))
      length)))

;; Only a single chunked coding is supported. Conservatively reject all other
;; transfer-coding forms with 400/close, including lists and parameters. HTTP/1.0
;; forbids Transfer-Encoding; leave other versions to the existing 505 dispatch.
;; Headers are canonicalized and content-length has already been validated.
(def (request-chunked? (proto          : :string)
                       (headers        :- (AList :string :string))
                       (content-length :? :integer))
  => :boolean
  (let loop ((rest headers :- (AList :string :string))
             (chunked? #f  :- :boolean))
    => :boolean
    (if (pair? rest)
      (if (equal? (caar rest) "Transfer-Encoding")
        (begin
          (when (or content-length chunked? (string=? proto "HTTP/1.0")
                    (not (string-ci=? (cdar rest) "chunked")))
            (raise-malformed-request-framing request-chunked? "conflicting or unsupported request framing"))
          (loop (cdr rest) #t))
        (loop (cdr rest) chunked?))
      chunked?)))

(def (new-request (method  : :string)
                  (target  : :string)
                  (proto   : :string)
                  (headers : (AList :string :string))
                  (sock    : StreamSocket)
                  (reader  : BufferedReader)
                  (log     : Logger)
                  (chunked-over-length? : :boolean := #f))
  => Request
  (validate-request-host! proto headers)
  (let* ((headers (if (and chunked-over-length?
                           (aget "Transfer-Encoding" headers)
                           (aget "Content-Length" headers))
                    ;; the chunks frame the body; the Content-Length is dropped
                    (filter (lambda (field) (not (equal? (car field) "Content-Length"))) headers)
                    headers))
         (content-length (__request-content-length headers))
         (chunked? (request-chunked? proto headers content-length))
         (url
          ;; absolute-form (a proxy's request); origin-form starts with "/", whatever its
          ;; query holds ("/?u=http://x/")
          (if (and (not (string-prefix? "/" target)) (string-contains target "://"))
            (URL target)
            (URL-from-components
             (if (is-TLS? sock)
               "https"
               "http")
             (or (aget "Host" headers)
                 (to-string (InetAddress-net (sock.address))))
             target
             (sock.address))))
         (body-reader
          (cond
           (content-length
            (reader.delimit content-length))
           (chunked?
            (open-buffered-reader
             (open-chunked-reader reader)))
           (else
            (open-buffered-reader '#u8())))))
    (Request url proto method headers body-reader
             (sock.peer-address)
             log
             target)))

(defstruct response-handler
  ((ctx              :- RequestContext)
   (acted            :- (Maybe :symbol))
   (proto            :- :string)
   (request-headers  :- (AList :string :string))
   (persistent?      :- :boolean)
   (head?            :- :boolean)
   (redirect         :- (Fn (URL (AList :string :string)) :void))
   (chunked          :- (Maybe Writer))
   (compressed       :- (Maybe Writer))
   (status           :- :fixnum))
  final: #t)

(def (new-response-handler (ctx      : RequestContext)
                           (url      : URL)
                           (headers  : (AList :string :string))
                           (redirect : (Fn (URL (AList :string :string)) :void))
                           (persistent? : :boolean := #f)
                           (head? : :boolean := #f))
  => ResponseHandler
  (ResponseHandler
   (response-handler ctx #f "HTTP/1.1" headers
                     persistent? head?
                     redirect #f #f 0)))

;; Connection options may be repeated or comma-separated. Close takes precedence.
(def (request-persistent? (proto   : :string)
                          (headers : (AList :string :string)))
  => :boolean
  (let loop ((rest headers) (keep? (string=? proto "HTTP/1.1") :- :boolean)) => :boolean
    (cond
     ((memf (lambda (field) (equal? (car field) "Connection")) rest)
      => (lambda (fields)
           (let ((value (cdar fields)) (tail (cdr fields)))
             (cond
              ((string-ci=? value "close") #f)
              ((string-ci=? value "keep-alive") (loop tail #t))
              (else
               (let (tokens (map (lambda (token) (string-downcase (string-trim token)))
                                 (string-split value #\,)))
                 (and (not (member "close" tokens))
                      (loop tail (or keep? (and (member "keep-alive" tokens) #t))))))))))
     (else keep?))))

;; Used by the connection loop after the application handler returns.
(interface ResponsePersistence
  (persistent?) => :boolean)

(implement ResponsePersistence response-handler
  (persistent?
   (lambda (self)
     (and self.persistent? (memq self.acted '(write! begin! relay!)) #t))))

(defcall-interface-method ResponsePersistence persistent?
  (response-persistent? response)
  :- :boolean)

;; Used by the connection loop when the handler fails. A response not begun
;; is left for the loop's 500 (#f). One already begun is cut (#t): its
;; framing is not finished (no last chunk, a length not reached) and its
;; connection is closed, so that the client sees it incomplete (RFC 9112,
;; 8) instead of whole, and no second response follows it.
(interface ResponseAbort
  (abort!) => :boolean)

(implement ResponseAbort response-handler
  (abort!
   (lambda (self)
     (and self.acted
          (begin
            (set! self.persistent? #f)
            (set! self.chunked #f)
            (set! self.compressed #f)
            #t)))))

(defcall-interface-method ResponseAbort abort!
  (response-abort! response)
  :- :boolean)

;; Application response headers bypass the request parser's name normalization.
(def (response-close-header? (field : (Pair :string :string)))
  => :boolean
  (let (name (car field))
    (or (string-ci=? name "Content-Length")
        (string-ci=? name "Transfer-Encoding")
        (and (string-ci=? name "Connection")
             (ormap (lambda (token)
                      (string-ci=? (string-trim token) "close"))
                    (string-split (cdr field) #\,))))))

(def (write-connection! (self    : response-handler)
                        (headers : (AList :string :string)))
  (when (and self.persistent?
             (ormap response-close-header? headers))
    (set! self.persistent? #f))
  (write-header! self.ctx.writer "Connection"
                 (if self.persistent? "keep-alive" "close")))

(def (response-handler-check-act! (self : response-handler) (how : :symbol))
  => :void
  (when self.acted
    (raise-io-error response-handler-act! "already acted on output"
                    acted: self.acted requested: how)))

(def (response-handler-act! (self : response-handler) (how : :symbol) (code : :fixnum))
  => :void
  (response-handler-check-act! self how)
  (set! self.acted how)
  (set! self.status code))

(def compress-threshold 4096)

;; The codings the server compresses a body with as it is sent, in its order
;; of preference.
(def compress-codings
  ["gzip" "deflate"])

;; A handler that sets Content-Encoding has encoded the body itself, as a file
;; handler does with a precompressed copy: the server leaves it as it is.
(def (content-encoding? (headers : (AList :string :string)))
  => :boolean
  (and (find (lambda (field) (string-ci=? (car field) "Content-Encoding")) headers) #t))

(def (varies-by-encoding? (field : (Pair :string :string)))
  => :boolean
  (and (string-ci=? (car field) "Vary")
       (ormap (lambda (item)
                (let (token (string-trim item))
                  (or (equal? token "*") (string-ci=? token "Accept-Encoding"))))
              (string-split (cdr field) #\,))))

;; A cache must distinguish requests even when this one gets identity.
;; A separate Vary field preserves any other dimensions the handler supplied.
(def (write-encoding-vary! (self    : response-handler)
                           (headers : (AList :string :string)))
  => :void
  (unless (ormap varies-by-encoding? headers)
    (write-header! self.ctx.writer "Vary" "Accept-Encoding")))

(def (response-compress-method (self : response-handler))
  => (Maybe :string)
  (negotiate-content-coding (request-accept-encoding self.request-headers)
                            compress-codings))

;; ResponseHandler checks caller-supplied headers before the first write.
(implement ResponseHandler response-handler
  (write!
   (lambda (self status headers body)
     (response-handler-act! self 'write! status.code)
     ;; a 204 or 304 has no body: sent, it would be taken for the next answer
     (let* ((body-length (if (memv status.code '(204 304)) 0 (u8vector-length body)))
            (encoded? (content-encoding? headers))
            (negotiate? (and (not encoded?) (fx> body-length compress-threshold)))
            (compress-method (and negotiate? (response-compress-method self))))
       (write-status-line! self.ctx.writer self.proto status.code status.text)
       (write-connection! self headers)
       (when negotiate? (write-encoding-vary! self headers))
       (when (and (fxzero? body-length) (fx>= status.code 200)
                  (not (memv status.code '(204 304))))
         (write-header! self.ctx.writer "Content-Length" "0"))
       (when (fx> body-length 0)
         (if compress-method
           (begin
             (write-header! self.ctx.writer
                            "Transfer-Encoding"
                            "chunked")
             (write-header! self.ctx.writer
                            "Content-Encoding"
                            compress-method))
           (begin
             (write-header! self.ctx.writer
                            "Content-Length"
                            (number->string (u8vector-length body)))
             (unless encoded?
               (write-header! self.ctx.writer
                              "Content-Encoding"
                              "identity")))))
     (__write-headers! self.ctx.writer headers)
     (write-newline! self.ctx.writer)
     (when (and (not self.head?) (fx> body-length 0))
       (if compress-method
         (let* ((chunked
                 (open-chunked-writer self.ctx.writer (not self.persistent?)))
                (compressed
                 (if (equal? compress-method "gzip")
                   (open-deflate-gz-writer chunked)
                   (open-deflate-writer chunked))))
           (unwind-protect
             (Writer-write compressed body)
             (unwind-protect
               (Closer-close compressed)
               (Closer-close chunked))))
         (self.ctx.writer.write body)))
     (if self.persistent? (self.ctx.writer.flush) (self.ctx.writer.close)))))
  (begin!
   (lambda (self status headers)
     (response-handler-act! self 'begin! status.code)
     (let* ((encoded? (content-encoding? headers))
            (compress-method (and (not encoded?) (response-compress-method self))))
       (write-status-line! self.ctx.writer self.proto status.code status.text)
       (write-connection! self headers)
       (unless encoded? (write-encoding-vary! self headers))
       (write-header! self.ctx.writer
                      "Transfer-Encoding"
                      "chunked")
       (cond
        (compress-method
         (write-header! self.ctx.writer
                        "Content-Encoding"
                        compress-method))
        ((not encoded?)
         (write-header! self.ctx.writer
                        "Content-Encoding"
                        "identity")))
       (__write-headers! self.ctx.writer headers)
       (write-newline! self.ctx.writer)
       (self.ctx.writer.flush)
       (let* ((chunked
               (open-chunked-writer self.ctx.writer (not self.persistent?)))
              (compressed
               (cond
                ((equal? compress-method "gzip")
                 (open-deflate-gz-writer chunked flush: #t))
                ((equal? compress-method "deflate")
                 (open-deflate-writer chunked flush: #t))
                (else #f))))
         (set! self.chunked chunked)
         (set! self.compressed compressed)
         (open-buffered-writer
          (or compressed chunked))))))
  (redirect!
   (lambda (self url headers)
     (response-handler-check-act! self 'redirect!)
     (self.redirect url headers)))
  (upgrade!
   (lambda (self headers)
     (set! self.persistent? #f)
     (response-handler-act! self 'upgrade! 101)
     (using (status Switching-Protocols : Status)
       (write-status-line! self.ctx.writer self.proto status.code status.text)
       (write-header! self.ctx.writer "Connection" "upgrade")
       (__write-headers! self.ctx.writer headers)
       (write-newline! self.ctx.writer)
       (self.ctx.writer.flush)
       self.ctx)))
  (proxy!
   (lambda (self)
     (set! self.persistent? #f)
     self.ctx))
  (relay!
   (lambda (self status headers length)
     (response-handler-act! self 'relay! status.code)
     (let* ((no-body? (or self.head?
                          (fx< status.code 200)
                          (and (memv status.code '(204 304)) #t)))
            (chunked? (and (not length) (not no-body?) self.persistent?)))
       ;; a body without a length and without chunks ends with the connection
       (when (and (not length) (not no-body?) (not chunked?))
         (set! self.persistent? #f))
       (write-status-line! self.ctx.writer self.proto status.code status.text)
       (write-header! self.ctx.writer "Connection"
                      (if self.persistent? "keep-alive" "close"))
       (cond
        (length
         (write-header! self.ctx.writer "Content-Length" (number->string length)))
        (chunked?
         (write-header! self.ctx.writer "Transfer-Encoding" "chunked")))
       (__write-headers! self.ctx.writer (relayed-fields headers))
       (write-newline! self.ctx.writer)
       (self.ctx.writer.flush)
       (cond
        (chunked?
         (let (chunked (open-chunked-writer self.ctx.writer #f))
           (set! self.chunked chunked)
           (open-buffered-writer chunked)))
        (else
         (open-buffered-writer
          (Writer (relayed-writer self
                                  (if (or no-body? (not length)) 0 length)
                                  (cond (no-body? 'none) (length 'counted) (else 'open))))))))))
  (timeouts!
   (lambda (self input output)
     (self.ctx.sock.set-input-timeout! (timeout->deadline input))
     (self.ctx.sock.set-output-timeout! (timeout->deadline output))))
  (status
   (lambda (self) self.status)))

;; A relayed response's own framing fields are the server's to write.
(def (relayed-fields (headers : (AList :string :string)))
  => (AList :string :string)
  (filter (lambda (field)
            (not (member (string-downcase (car field))
                         '("connection" "keep-alive" "content-length" "transfer-encoding"))))
          headers))

;; A relayed body written through to the connection: `left` bytes at most
;; when 'counted, any number until the connection closes when 'open, and
;; none when 'none (HEAD, 1xx, 204, 304: what is written is dropped, as
;; write! does). Closed short of its length, the connection is not kept:
;; the client still waits for the rest.
(defstruct relayed-writer
  ((response :- response-handler)
   (left     :- :fixnum)
   (mode     :- :symbol))
  final: #t)

(def (relayed-writer-write (self   : relayed-writer)
                           (buffer : :u8vector)
                           (start  : :fixnum)
                           (end    : :fixnum))
  => :fixnum
  (let ((n (fx- end start))
        (writer (RequestContext-writer (response-handler-ctx self.response))))
    (when (eq? self.mode 'counted)
      (when (fx> n self.left)
        (raise-io-error relayed-writer-write "more than the relayed length"
                        left: self.left))
      (set! self.left (fx- self.left n)))
    (when (and (fx> n 0) (not (eq? self.mode 'none)))
      (BufferedWriter-write writer buffer start end)
      (BufferedWriter-flush writer))
    n))

(def (relayed-writer-close (self : relayed-writer))
  => :void
  (when (fx> self.left 0)
    (set! (response-handler-persistent? self.response) #f)
    (set! self.left 0)))

(implement
  (Closer
   (relayed-writer
    (close __relayed-writer-close)))
  (Writer
   (relayed-writer
    (write __relayed-writer-write))))

(implement Closer response-handler
  (close
   (lambda (self)
     (when self.compressed
       (self.compressed.close))
     (when self.chunked
       (self.chunked.close))
     (unless self.persistent? (self.ctx.writer.close)))))
