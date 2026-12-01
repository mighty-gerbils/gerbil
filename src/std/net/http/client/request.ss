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
   (history     :- :list)
   (status      :- :fixnum)
   (status-line :- :string)
   (headers     :- :list)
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

(def (http-request (url :  URL)
                   method:           (method   : :string)
                   headers:          (user-headers : :list)      ; AList [string . string]; user supplied headers
                   body:             (body     : :u8vector := '#u8()) ; request body
                   follow-redirects: (follow?  :  :boolean)  ; follow redirects?
                   redirect-history: (history  :  :list)     ; List URL; redirect history
                   max-redirects:    (max-redirects : :fixnum)
                   ssl-context:      (ssl-ctx :~ SSL_CTX? :- :foreign)) ; SSL context for https
  => Request
  ;; first check for redirect loops
  (when (and follow? (member url history))
    (raise-io-error http-request "redirect loop" url: url history: history))
  ;; prepare the request
  (using (sock (__request-connect url ssl-ctx) : StreamSocket)
    (let ((writer #f)
          (reader #f)
          (active-reader #f)
          (handed-off? #f))
      (def (close-hop!)
        (when active-reader
          (let ((r active-reader))
            (set! active-reader #f)
            (set! reader #f)
            (ignore-errors (Closer-close r))))
        (when reader
          (let ((r reader))
            (set! reader #f)
            (ignore-errors (BufferedReader-close r))))
        (when writer
          (let ((w writer))
            (set! writer #f)
            (ignore-errors (BufferedWriter-close w))))
        (ignore-errors (sock.close)))
      (:- (unwind-protect
            (begin
              (set! writer (open-buffered-writer (sock.writer)))
              (set! reader (open-buffered-reader (sock.reader)))
              (set! active-reader reader)
              (using ((writer writer :- BufferedWriter)
                      (reader reader :- BufferedReader))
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
                          => :values
                          (let* (((values status status-line)
                                  (read-status-line! reader (box max-status-line-length)))
                                 (headers (read-headers! reader (box max-headers-length))))
                            (if (eqv? status 100)
                              (read-head)
                              (values status status-line headers)))))
                       (content-length
                        (aget "Content-Length" headers))
                       (r
                        (if content-length
                          (reader.delimit (: (string->number content-length) :integer))
                          reader))
                       (transfer-encoding
                        (aget "Transfer-Encoding" headers))
                       (r
                        (if (and (not content-length)
                                 transfer-encoding
                                 (string-contains transfer-encoding "chunked"))
                          (let ((cr (open-chunked-reader r)))
                            (set! active-reader cr)
                            cr)
                          r))
                       (content-encoding
                        (aget "Content-Encoding" headers))
                       (r
                        (if content-encoding
                          (cond-expand
                            (config-have-zlib
                             (if (or (string-contains content-encoding "gzip")
                                     (string-contains content-encoding "deflate"))
                               (let ((zr (open-inflate-reader r)))
                                 (set! active-reader zr)
                                 zr)
                               r))
                            (else r))
                          r))
                       ;; rewrap buffer
                       (wrapped-reader (open-buffered-reader r)))
                  (set! active-reader wrapped-reader)
                  (set! reader wrapped-reader)
                  (if (and follow? (memv status '(301 302 303 307)))
                    (let* (location (aget "Location" headers))
                      (unless location
                        (raise-io-error http-request "redirect without location"))
                      (unless (fxpositive? max-redirects)
                        (raise-io-error http-request "too many redirects"))
                      ;; Release this hop's buffers and socket before recursing.
                      (close-hop!)
                      (set! handed-off? #t)
                      (http-request (URL-relative location url)
                                    method: method
                                    headers: user-headers
                                    body: body
                                    follow-redirects: #t
                                    redirect-history: (cons url history)
                                    max-redirects: (fx1- max-redirects)
                                    ssl-context: ssl-ctx))
                    (let ((req (Request
                                url: url
                                method: method
                                history: history
                                status: status
                                status-line: status-line
                                headers: headers
                                sock: sock
                                reader: wrapped-reader
                                writer: writer)))
                      (set! handed-off? #t)
                      req)))))
            (unless handed-off?
              (close-hop!)))
          Request))))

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

(def __std-headers
  `(("User-Agent" . "Mozilla/5.0 (compatible; gerbil/1.0)")
    ("Connection" . "close")
    ("Accept" . "*/*")
    ,(cond-expand
        (config-have-zlib
         '("Accept-Encoding" . "gzip, deflate, identity"))
        (else
         '("Accept-Encoding" . "identity")))))

(def (__request-write-headers! (writer :- BufferedWriter)
                               (url    :- URL)
                               (user   :- :list)
                               (body   :- :u8vector))
  => :void
  (write-header! writer "Host" url.host)
  (write-headers! writer __std-headers)
  (when (fx> (u8vector-length body) 0)
    (write-header! writer "Content-Length" (number->string (u8vector-length body))))
  (write-headers! writer user))

(def (__request-write-body! (writer :- BufferedWriter)
                            (body   :- :u8vector))
  => :void
  (when (fx> (u8vector-length body) 0)
    (writer.write body)))
