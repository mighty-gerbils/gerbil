;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; firewall handlers: each request and its answer run through a web application firewall
;;; (:std/net/waf) as Coraza's HTTP middleware runs them, in front of the handler they guard.
(import :std/error
        :std/interface
        :std/io
        :std/net/address
        :std/net/waf
        :std/net/waf/url
        (only-in :std/net/waf/transaction tx-single-set! transaction-engine)
        :std/string/stringer
        ../interface
        ../status)
(export new-waf-handler)

;; next: the handler guarded; waf: a firewall from load-waf. Request bodies are read, up to
;; SecRequestBodyLimit, when SecRequestBodyAccess is On; answers whose type
;; SecResponseBodyMimeType names are held back, up to SecResponseBodyLimit, for the rules.
;; A body that reaches its limit is refused (Reject: 413 for a request, 500 for an answer) or
;; read by the rules in part (ProcessPartial), as SecRequestBodyLimitAction and
;; SecResponseBodyLimitAction say, with Coraza's defaults.
(defstruct waf-handler
  ((next            :- RequestHandler)
   (waf             :- :t)
   (body-limit      :- :fixnum)
   (body-action     :- :symbol)         ; reject or partial
   (response-limit  :- :fixnum)
   (response-action :- :symbol)
   (count           :- :fixnum)
   (mutex           :- :t))
  final: #t)

(def (setting-number w (name :- :string) (default :- :fixnum))
  => :fixnum
  (let (s (waf-setting w name))
    (if (not s)
      default
      (let (n (string->number s))
        (if (and (fixnum? n) (fx> n 0))
          n
          (raise-bad-argument new-waf-handler (string-append "a positive " name) s))))))

;; a body limit's action: reject or partial
(def (limit-action w (name :- :string) (default :- :symbol))
  => :symbol
  (let (s (waf-setting w name))
    (cond ((not s) default)
          ((string-ci=? s "Reject") 'reject)
          ((string-ci=? s "ProcessPartial") 'partial)
          (else (raise-bad-argument new-waf-handler "Reject or ProcessPartial" s)))))

(def (new-waf-handler (next : RequestHandler) waf)
  => RequestHandler
  (let ((body-limit (setting-number waf "SecRequestBodyLimit" 134217728))
        (response-limit (setting-number waf "SecResponseBodyLimit" 524288)))
    (RequestHandler
     (waf-handler next waf
                  body-limit (limit-action waf "SecRequestBodyLimitAction" 'reject)
                  response-limit (limit-action waf "SecResponseBodyLimitAction" 'partial)
                  0 (make-mutex 'waf)))))

;;; Octets
(def (u8vector->octets (u8 :- :u8vector) (start :- :fixnum) (end :- :fixnum))
  => :string
  (let (s (make-string (fx- end start)))
    (let loop ((i start :- :fixnum))
      (when (fx< i end)
        (string-set! s (fx- i start) (integer->char (u8vector-ref u8 i)))
        (loop (fx+ i 1))))
    s))

;; a transaction's id: unique enough for a log. In hexadecimal: the JavaScript runtime's
;; number->string takes only the radixes 2, 8, 10 and 16.
(def (next-id! (self :- waf-handler))
  => :string
  (mutex-lock! self.mutex)
  (let (n self.count)
    (set! self.count (fx+ n 1))
    (mutex-unlock! self.mutex)
    (string-append (number->string (inexact->exact (floor (##current-time-point))) 16)
                   (number->string n 16))))

;; the body, read to its end or to limit bytes, as Coraza reads it
(def (read-body (reader : BufferedReader) (limit : :fixnum))
  => :u8vector
  (def (joined chunks size)
    (let ((out (make-u8vector size)))
      (let fill ((chunks (reverse chunks)) (at 0))
        (if (null? chunks)
          out
          (let (c (car chunks))
            (subu8vector-move! (car c) 0 (cdr c) out at)
            (fill (cdr chunks) (fx+ at (cdr c))))))))
  (let loop ((chunks []) (size 0))
    (if (fx>= size limit)
      (joined chunks size)
      (let* ((want (fxmin 65536 (fx- limit size)))
             (buffer (make-u8vector want))
             (n (reader.read buffer 0 want 0)))
        (if (fx= n 0)
          (joined chunks size)
          (loop (cons (cons buffer n) chunks) (fx+ size n)))))))

;; The body as the handler guarded reads it: the bytes the firewall read, then the rest
(defstruct prefixed-reader
  ((prefix :- :u8vector)
   (at     :- :fixnum)
   (rest   :- BufferedReader))
  final: #t)

(def (prefixed-reader-read (self : prefixed-reader) (buffer : :u8vector)
                           (start : :fixnum) (end : :fixnum) (need : :fixnum))
  => :fixnum
  (let* ((left (fx- (u8vector-length self.prefix) self.at))
         (n (fxmin left (fx- end start))))
    (subu8vector-move! self.prefix self.at (fx+ self.at n) buffer start)
    (set! self.at (fx+ self.at n))
    (if (fx= n (fx- end start))
      n
      (fx+ n (BufferedReader-read self.rest buffer (fx+ start n) end (fxmax 0 (fx- need n)))))))

(implement
  (Closer (prefixed-reader (close (lambda (self) (BufferedReader-close self.rest)))))
  (Reader (prefixed-reader (read __prefixed-reader-read))))

(def (client-text (client : Address))
  (if (InetAddress? client)
    (let (net (InetAddress-net client))
      (if (IP6Address? net)
        (values (string-append "[" (to-string net) "]") (InetAddress-port client))
        (values (to-string net) (InetAddress-port client))))
    (values "" 0)))

;; the interruption Coraza makes for a body that reaches its limit, when the action is Reject
(def (body-limit-refusal (status :- :fixnum))
  => interruption
  (interruption 0 "deny" status ""))

;; a rule's status: the server's own when it knows it, any other of 100 to 999 as it is (Go's
;; server writes any), else default
(def (status-of (code :- :fixnum) (default : Status))
  => Status
  (cond ((not (fx<= 100 code 999)) default)
        ((with-catch (lambda (_) #f) (lambda () (status-code->status code))))
        (else (Status code ""))))

;; the answer an interruption makes: drop closes the connection without one, redirect sends
;; its status and Location, and the others their status (deny's 403 when it gave none)
(def (refuse! (res : ResponseHandler) (i : interruption))
  (let (action (interruption-action i))
    (cond
     ((equal? action "drop")
      ;; the connection is taken from the server, which then closes it
      (ResponseHandler-proxy! res)
      (void))
     ((equal? action "redirect")
      (ResponseHandler-write! res (status-of (interruption-status i) Found)
                              [(cons "Location" (interruption-data i))] #u8()))
     (else
      (ResponseHandler-write! res (status-of (interruption-status i) Forbidden) [] #u8())))))

(implement RequestHandler waf-handler
  (handle-request!
   (lambda (self req res)
     (let (parsed (parse-request-uri (Request-target req)))
       (if (not parsed)
         ;; Go's server refuses what url.ParseRequestURI does, before Coraza sees it
         (ResponseHandler-write! res Bad-Request [["Content-Type" . "text/plain"]]
                                 (string->utf8 "400 Bad Request"))
         (let (tx (waf-transaction self.waf (next-id! self)))
           (let-values (((client port) (client-text (Request-client req))))
             (process-connection! tx client port "" 0))
           (process-uri! tx (go-url-string parsed) (Request-method req) (Request-proto req))
           (let* ((headers (Request-headers req))
                  (host (assoc "Host" headers)))
             (for-each (lambda (h)
                         (unless (member (car h) '("Host" "Transfer-Encoding"))
                           (add-request-header! tx (car h) (cdr h))))
                       headers)
             (when host
               (add-request-header! tx "Host" (cdr host))
               (set-server-name! tx (cdr host)))
             (for-each (lambda (h)
                         (when (equal? (car h) "Transfer-Encoding")
                           (add-request-header! tx (car h) (cdr h))))
                       headers))
           (cond
            ((process-request-headers! tx) => (lambda (i) (refuse! res i) (finish! tx)))
            (else
             (let* ((body (and (transaction-request-body-access? tx)
                               (not (eq? (transaction-engine tx) 'off))
                               (read-body (Request-body req) self.body-limit)))
                    (full? (and body (fx>= (u8vector-length body) self.body-limit)))
                    (_ (when full? (tx-single-set! tx "INBOUND_DATA_ERROR" "1")))
                    (i (if (and full? (eq? self.body-action 'reject))
                         (body-limit-refusal 413)
                         (process-request-body!
                          tx (if body (u8vector->octets body 0 (u8vector-length body)) "")))))
               (if i
                 (begin (refuse! res i) (finish! tx))
                 (let ((req (if body
                              (Request (Request-url req) (Request-proto req) (Request-method req)
                                       (Request-headers req)
                                       (open-buffered-reader
                                        (Reader (prefixed-reader body 0 (Request-body req))))
                                       (Request-client req) (Request-log req)
                                       (Request-target req) (Request-local req))
                              req))
                       (guarded (waf-response res tx self.response-limit self.response-action
                                              #f)))
                   (try
                    (RequestHandler-handle-request! self.next req (ResponseHandler guarded))
                    (finally (finish! tx))))))))))))))

;; phases 4 (if the answer gave it no body) and 5
(def (finish! tx)
  (process-response-body! tx "")
  (process-logging! tx))

;;; The answer
;; The handler guarded answers through this: phase 3 sees its status and headers, phase 4
;; its body when the rules may read it.
(defstruct waf-response
  ((inner   :- ResponseHandler)
   (tx      :- :t)
   (limit   :- :fixnum)
   (action  :- :symbol)                 ; reject or partial, at the limit
   (refused :- :boolean))
  final: #t)

;; at the limit: OUTBOUND_DATA_ERROR, and with Reject the refusal (500), as Coraza has it
(def (response-limit-reached (self : waf-response))
  => (Maybe interruption)
  (tx-single-set! self.tx "OUTBOUND_DATA_ERROR" "1")
  (and (eq? self.action 'reject) (body-limit-refusal 500)))

(def (response-headers! (self : waf-response) (status : Status) headers)
  => (Maybe interruption)
  (for-each (lambda (h) (add-response-header! self.tx (car h) (cdr h))) headers)
  (process-response-headers! self.tx (Status-code status) "HTTP/1.1"))

(def (inspect-body? (self : waf-response))
  (and (transaction-response-body-access? self.tx)
       (response-body-processable? self.tx)
       #t))

;; A body held back for phase 4 until it ends or reaches the limit, then written through
(defstruct held-writer
  ((response :- waf-response)
   (status   :- Status)
   (headers  :- (AList :string :string))
   (length   :- :t)                    ; relay!'s length (or #f), or 'begin for begin!
   (chunks   :- :list)
   (size     :- :fixnum)
   (out      :- :t))                  ; the real writer, once begun
  final: #t)

;; each character of an octet string as its byte
(def (octets->u8vector (s :- :string))
  => :u8vector
  (let* ((n (string-length s)) (out (make-u8vector n)))
    (let loop ((i 0 :- :fixnum))
      (when (fx< i n)
        (u8vector-set! out i (char->integer (string-ref s i)))
        (loop (fx+ i 1))))
    out))

(def (held-release! (self : held-writer) (full? : :boolean))
  ;; phase 4 on what is held, then the answer as it was, or the refusal
  (let* ((r self.response)
         (data (apply string-append (reverse self.chunks)))
         (i (or (and full? (response-limit-reached r))
                (process-response-body! (waf-response-tx r) data))))
    (if i
      (begin
        (refuse! (waf-response-inner r) i)
        (set! self.out 'refused))
      (let (out (if (eq? self.length 'begin)
                  (ResponseHandler-begin! (waf-response-inner r) self.status self.headers)
                  (ResponseHandler-relay! (waf-response-inner r) self.status self.headers
                                          self.length)))
        (let (bytes (octets->u8vector data))
          (BufferedWriter-write out bytes 0 (u8vector-length bytes)))
        (set! self.out out)))
    (set! self.chunks [])))

(def (held-writer-write (self : held-writer) (buffer : :u8vector) (start : :fixnum) (end : :fixnum))
  => :fixnum
  (let (n (fx- end start))
    (cond
     ((eq? self.out 'refused) n)
     (self.out (BufferedWriter-write self.out buffer start end))
     (else
      (set! self.chunks (cons (u8vector->octets buffer start end) self.chunks))
      (set! self.size (fx+ self.size n))
      (when (fx>= self.size (waf-response-limit self.response))
        (held-release! self #t))
      n))))

(def (held-writer-close (self : held-writer))
  => :void
  (unless self.out (held-release! self #f))
  (when (and self.out (not (eq? self.out 'refused)))
    (BufferedWriter-close self.out)))

(implement
  (Closer
   (held-writer
    (close __held-writer-close)))
  (Writer
   (held-writer
    (write __held-writer-write))))

;; a writer that drops what it is given, after a refusal
(defstruct dropped-writer () final: #t)
(implement
  (Closer (dropped-writer (close (lambda (self) (void)))))
  (Writer (dropped-writer (write (lambda (self buffer start end) (fx- end start))))))

(implement ResponseHandler waf-response
  (write!
   (lambda (self status headers body)
     (cond
      ((response-headers! self status headers)
       => (lambda (i) (refuse! self.inner i)))
      ((and (inspect-body? self)
            (or (and (fx>= (u8vector-length body) self.limit) (response-limit-reached self))
                (process-response-body! self.tx (u8vector->octets body 0
                                                                  (fxmin (u8vector-length body)
                                                                         self.limit)))))
       => (lambda (i) (refuse! self.inner i)))
      (else (ResponseHandler-write! self.inner status headers body)))))
  (begin!
   (lambda (self status headers)
     (cond
      ((response-headers! self status headers)
       => (lambda (i)
            (refuse! self.inner i)
            (open-buffered-writer (Writer (dropped-writer)))))
      ((inspect-body? self)
       (open-buffered-writer (Writer (held-writer self status headers 'begin [] 0 #f))))
      (else (ResponseHandler-begin! self.inner status headers)))))
  (relay!
   (lambda (self status headers length)
     (cond
      ((response-headers! self status headers)
       => (lambda (i)
            (refuse! self.inner i)
            (open-buffered-writer (Writer (dropped-writer)))))
      ((inspect-body? self)
       (open-buffered-writer (Writer (held-writer self status headers length [] 0 #f))))
      (else (ResponseHandler-relay! self.inner status headers length)))))
  (redirect!
   (lambda (self url headers) (ResponseHandler-redirect! self.inner url headers)))
  (upgrade!
   (lambda (self headers)
     (cond
      ((response-headers! self Switching-Protocols headers)
       => (lambda (i)
            ;; the refusal is the answer (a drop's too, as the connection can't be taken
            ;; here); the handler upgrading is stopped
            (refuse! self.inner (if (equal? (interruption-action i) "drop")
                                  (interruption (interruption-rule-id i) "deny" 403 "")
                                  i))
            (raise-io-error 'waf-handler "the firewall refused the upgrade"
                            (interruption-rule-id i))))
      (else (ResponseHandler-upgrade! self.inner headers)))))
  (proxy!
   (lambda (self) (ResponseHandler-proxy! self.inner)))
  (timeouts!
   (lambda (self input output) (ResponseHandler-timeouts! self.inner input output)))
  (status
   (lambda (self) (ResponseHandler-status self.inner))))
