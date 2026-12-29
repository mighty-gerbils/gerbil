;;; -*- Gerbil -*-
;;; © vyzo
;;; HTTP client requests
(export (struct-out Request)
        Request-close
        Request-content
        http-request
        http-connect)
(import :std/build-config
        :std/error
        :std/io
        :std/net/ssl
        :std/net/uri
        :std/net/url
        :std/net/address
        ../common/ioutil
        ../common/chunked)
(cond-expand
  (config-have-zlib
   (import :std/encoding/zlib)))

(defclass Request
  ((url         :- URL)
   (method      :- :string)
   (history     :- (List URL))
   (status      :- :fixnum)
   (status-line :- :string)
   (headers     :- (AList :string :string))
   (sock        :- StreamSocket)
   (reader      :- BufferedReader)
   (writer      :- BufferedWriter))
  final: #t
  transparent: #f
  print: (url method status))

;; http connect proxy
;; Maybe lambda (InetAddress) => StreamSocket
(def http-connect
  (make-parameter #f))

(def (http-request (url : URL)
                   method:           (method        : :string)
                   headers:          (user-headers  : (AList :string :string))
                   body:             (body          : :u8vector := '#u8())
                   follow-redirects: (follow?       : :boolean)
                   redirect-history: (history       : (List URL))
                   max-redirects:    (max-redirects : :fixnum)
                   ssl-context:      (ssl-ctx       :~ SSL_CTX? :- :foreign))
  => Request
  (request-untried url method user-headers body follow? history max-redirects ssl-ctx
                   (map (cut cons method <>) history)))

;; tried has the method and URL of every request before this one. The same URL
;; with another method is no loop: a form may send its reader back to itself.
(def (request-untried (url           :- URL)
                      (method        :- :string)
                      (user-headers  :- (AList :string :string))
                      (body          :- :u8vector)
                      (follow?       :- :boolean)
                      (history       :- (List URL))
                      (max-redirects :- :fixnum)
                      (ssl-ctx       :- :foreign)
                      (tried         :- (AList :string URL)))
  => Request
  (def this (cons method url))
  ;; first check for redirect loops
  (when (and follow? (member this tried))
    (raise-io-error http-request "redirect loop" url: url history: history))
  ;; prepare the request
  (using ((sock (__request-connect url ssl-ctx) : StreamSocket)
          (writer (open-buffered-writer (sock.writer)) : BufferedWriter)
          (reader (open-buffered-reader (sock.reader)) : BufferedReader))
    (def (close-connection!)
      (ignore-errors (BufferedReader-close reader))
      (ignore-errors (BufferedWriter-close writer))
      (ignore-errors (sock.close)))
    (try
     ;; write request
     (write-request-line! writer url method)
     (__request-write-headers! writer url user-headers body)
     (write-newline! writer)
     (__request-write-body! writer body)
     (writer.flush)
     ;; Consume interim 100 heads before selecting final response framing.
     ;; A 101 response belongs to the WebSocket upgrade caller, not this loop.
     (let* (((values status status-line headers)
             (let read-head ()
               => (Values :number :string (AList :string :string))
               (let* (((values status status-line)
                       (read-status-line! reader (box max-status-line-length)))
                      (headers (read-headers! reader (box max-headers-length))))
                 (if (eqv? status 100)
                   (read-head)
                   (values status status-line headers)))))
            (content-length
             (aget "Content-Length" headers))
            (reader
             (if content-length
               (reader.delimit (: (string->number content-length) :integer))
               reader))
            (transfer-encoding
             (aget "Transfer-Encoding" headers))
            (reader
             (if (and (not content-length)
                      transfer-encoding
                      (string-contains transfer-encoding "chunked"))
               (open-chunked-reader reader)
               reader))
            (content-encoding
             (aget "Content-Encoding" headers))
            (reader
             (if content-encoding
               (cond-expand
                 (config-have-zlib
                  (if (or (string-contains content-encoding "gzip")
                          (string-contains content-encoding "deflate"))
                    (open-inflate-reader reader)
                    reader))
                 (else reader))
               reader))
            ;; rewrap buffer
            (reader (open-buffered-reader reader)))
       (if (and follow? (memv status '(301 302 303 307 308)))
         (let* (location (aget "Location" headers))
           (unless location
             (raise-io-error http-request "redirect without location"))
           (unless (fxpositive? max-redirects)
             (raise-io-error http-request "too many redirects"))
           (def target (URL-relative location url))
           ;; 303: the answer to this request is elsewhere, to be fetched
           (def fetch? (eqv? status 303))
           (def headers-there
             (if (__same-origin? url target)
               user-headers
               (__without-credentials user-headers)))
           ;; this connection has no more use, and the caller gets the last one only
           (close-connection!)
           (request-untried target
             (if (and fetch? (not (string=? method "HEAD"))) "GET" method)
             (if fetch? (__without-content headers-there) headers-there)
             (if fetch? '#u8() body)
             #t
             (cons url history)
             (fx1- max-redirects)
             ssl-ctx
             (cons this tried)))
         (Request
          url: url
          method: method
          history: history
          status: status
          status-line: status-line
          headers: headers
          sock: sock
          reader: reader
          writer: writer)))
     (catch (e)
       (close-connection!)
       (raise e)))))

(def (Request-close (req : Request))
  => :void
  (ignore-errors (req.reader.close))
  (ignore-errors (req.writer.close))
  (ignore-errors (req.sock.close)))

(def (Request-content (req : Request))
  => :u8vector
  (: (try
      (read-all-from-reader req.reader)
      (finally (Request-close req)))
     :u8vector))

(def (__request-connect (url :- URL) (ssl-ctx :- :foreign))
  => StreamSocket
  (unless (member url.proto '("http" "https" "ws" "wss"))
    (raise-bad-argument http-request "unknown protocol" url))
  (cond
   ((http-connect)
    => (lambda ((proxy : :procedure))
         (using (sock (proxy (resolve->endpoint url.address))
                      : StreamSocket)
           (if (equal? url.proto "https")
             (ssl-client-upgrade sock
                                 context: ssl-ctx
                                 host: (resolve->host url.address))
             sock))))
   ((member url.proto '("https" "wss"))
    (ssl-connect url.address context: ssl-ctx))
   (else
    (tcp-connect (resolve->endpoint url.address)))))

;; URL parsing supplies the default port. Compare host names without
;; consulting DNS or the mutable resolver cache on the original address.
(def (__same-origin? (a :- URL) (b :- URL))
  => :boolean
  (def (port (addr : Address))
    => :fixnum
    (if (DNSAddress? addr) (DNSAddress-port addr) (InetAddress-port addr)))
  (and (string=? a.proto b.proto)
       (or (eq? a.address b.address)
           (and (fx= (port a.address) (port b.address))
                (string-ci=? (resolve->host a.address) (resolve->host b.address))))))

;; what a caller gave for one origin must not reach another through a redirect; its Host names the first
(def (__without-credentials (headers :- (AList :string :string)))
  => (AList :string :string)
  (filter (lambda (header)
            (not (member (car header) '("Authorization" "Cookie" "Host" "Proxy-Authorization")
                         string-ci=?)))
          headers))

;; what describes a body has no meaning in a request that has none
(def (__without-content (headers :- (AList :string :string)))
  => (AList :string :string)
  (filter (lambda (header)
            (not (or (string-prefix? "content-" (string-downcase (car header)))
                     (string-ci=? (car header) "Transfer-Encoding"))))
          headers))

(def __std-headers
  `(("User-Agent" . "Mozilla/5.0 (compatible; gerbil/1.0)")
    ("Connection" . "close")
    ("Accept" . "*/*")
    ,(cond-expand
        (config-have-zlib
         '("Accept-Encoding" . "gzip, deflate, identity"))
        (else
         '("Accept-Encoding" . "identity"))))
  : (AList :string :string))

(def (__request-write-headers! (writer :- BufferedWriter)
                               (url    :- URL)
                               (user   :- (AList :string :string))
                               (body   :- :u8vector))
  => :void
  (unless (assoc "Host" user string-ci=?)
    (write-header! writer "Host" url.host))
  ;; Defaults are checked at module initialization and user fields at http-request.
  (for-each
   (lambda ((header :- (Pair :string :string)))
     (unless (assoc (car header) user string-ci=?)
       (__write-header! writer (car header) (cdr header))))
   __std-headers)
  (when (fx> (u8vector-length body) 0)
    (write-header! writer "Content-Length" (number->string (u8vector-length body))))
  (__write-headers! writer user))

(def (__request-write-body! (writer :- BufferedWriter)
                            (body   :- :u8vector))
  => :void
  (when (fx> (u8vector-length body))
    (writer.write body)))
