;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; the reverse proxy behind TLS: a client that leaves in the middle of an answer is nothing to report
(import :std/crypto/pkey
        :std/error
        :std/ffi
        :std/interface
        :std/io
        :std/log
        :std/net/address
        :std/net/http/server
        :std/net/ssl
        (only-in :std/net/url URL-path)
        (only-in :std/net/ssl/error ssl-connection-lost?)
        (only-in :std/net/ssl/libssl make-self-signed-tls-context)
        (only-in :std/log/level ERROR INFO)
        (only-in :std/os/error EPIPE)
        :std/test
        :std/time/timeout)
(export proxy-tls-test)

(def upstream-address "inet4:127.0.0.1:20023")
(def proxy-address "inet4:127.0.0.1:20024")

;; a sink that keeps the errors logged
(defstruct (ErrorSink BasicLogger) ((errors :- :list)))
(implement
  (Logger
   (ErrorSink
    (log (lambda (self record)
           (when (fx<= record.level ERROR)
             (set! self.errors (cons record.data self.errors)))))))
  (LogSink
   (ErrorSink
    (start! void)
    (stop! void))))

;; The server behind: an answer much larger than the sockets' buffers, so that the client leaves before its end
(def (large-answer (req : Request) (res : ResponseHandler))
  (let (part (make-u8vector 65536 97))
    (ignore-errors
     (using (out (res.begin! OK []) : BufferedWriter)
       (let loop ((n 0))
         (when (fx< n 1024)
           (out.write part)
           (out.flush)
           (loop (fx1+ n))))
       (out.close)))))

;; what the proxy did with one request whose client reads the head and leaves: 'quiet, or what it raised
(def (outcome-of-leaving)
  (using (key (generate-ed25519-key) :- PrivKey)
    (let* ((context (lambda ((name : :string))
                      (check-pointer outcome-of-leaving (make-self-signed-tls-context key.key name))))
           (server-context (context "localhost"))
           (client-context (context "client.test"))
           (proxy (new-proxy-handler upstream-address))
           (outcome (make-mutex 'outcome))
           (done (make-condition-variable 'outcome))
           (server
            (lambda (address handler)
              (new-http-server
               (ServerConfig log: (stderr-log-sink)
                             listen: [address]
                             mux: (new-static-mux rest: "" (new-closure-handler handler))))))
           (behind (server upstream-address large-answer))
           (front
            (server [ssl: (string->address proxy-address) server-context]
                    (lambda (req res)
                      (let (result (try (RequestHandler-handle-request! proxy req res) 'quiet
                                        (catch (e) e)))
                        (mutex-lock! outcome)
                        (mutex-specific-set! outcome result)
                        (condition-variable-signal! done)
                        (mutex-unlock! outcome))))))
      (mutex-specific-set! outcome #f)
      (Server-start! behind)
      (Server-start! front)
      (unwind-protect
        (begin
          (using (sock (ssl-connect (string->address proxy-address) timeout: (timeout->deadline 5)
                                    context: client-context host: "localhost")
                       :- StreamSocket)
            (let ((w (open-buffered-writer (sock.writer))) (r (open-buffered-reader (sock.reader))))
              (w.write-string-utf8 "GET / HTTP/1.1\r\nHost: localhost\r\n\r\n")
              (w.flush)
              (check (r.read-line-utf8 '(#\return #\newline)) => "HTTP/1.1 200 OK"))
            (sock.close))
          (mutex-lock! outcome)
          (let wait ()
            (or (mutex-specific outcome)
                (if (mutex-unlock! outcome done 10)
                  (begin (mutex-lock! outcome) (wait))
                  'no-end))))
        (Server-stop! front)
        (Server-stop! behind)
        (for-each foreign-release! [server-context client-context key.key])))))

;; a mutex locked until another thread opens it
(def (gate)
  (let (mutex (make-mutex 'gate))
    (mutex-lock! mutex #f #f)
    mutex))

;; What the proxy's server logs as errors when its client leaves before the head of an answer. Two requests come at once
;; and the client reads neither answer, so its close resets the connection; the server behind holds the second answer
;; until then.
(def (errors-of-leaving-before-the-head tls?)
  (using (key (generate-ed25519-key) :- PrivKey)
    (let* ((context (lambda ((name : :string))
                      (check-pointer errors-of-leaving-before-the-head (make-self-signed-tls-context key.key name))))
           (server-context (context "localhost"))
           (client-context (context "client.test"))
           (sink (ErrorSink "/test/errors" INFO []))
           (asked (gate))
           (left (gate))
           (answered (gate))
           (proxy (new-proxy-handler upstream-address))
           (server
            (lambda (address log handler)
              (new-http-server
               (ServerConfig log: log
                             listen: [address]
                             mux: (new-static-mux rest: "" (new-closure-handler handler))))))
           (behind
            (server upstream-address (stderr-log-sink)
                    (lambda ((req : Request) (res : ResponseHandler))
                      (when (equal? (URL-path req.url) "/second")
                        (mutex-unlock! asked)
                        (mutex-lock! left 10))
                      (res.write! OK [] (string->utf8 "an answer")))))
           (front
            (server (if tls? [ssl: (string->address proxy-address) server-context] proxy-address)
                    (LogSink sink)
                    (lambda ((req : Request) res)
                      (let (second? (equal? (URL-path req.url) "/second"))
                        (unwind-protect
                          (RequestHandler-handle-request! proxy req res)
                          (when second? (mutex-unlock! answered))))))))
      (Server-start! behind)
      (Server-start! front)
      (unwind-protect
        (begin
          (using (sock (if tls?
                         (ssl-connect (string->address proxy-address) timeout: (timeout->deadline 5)
                                      context: client-context host: "localhost")
                         (tcp-connect (string->address proxy-address) (timeout->deadline 5)))
                       :- StreamSocket)
            (let (w (open-buffered-writer (sock.writer)))
              (w.write-string-utf8 "GET /first HTTP/1.1\r\nHost: a\r\n\r\nGET /second HTTP/1.1\r\nHost: a\r\n\r\n")
              (w.flush))
            (check (mutex-lock! asked 10) => #t)
            (sock.close))
          (thread-sleep! 0.1)
          (mutex-unlock! left)
          (check (mutex-lock! answered 10) => #t)
          ;; the server ends the connection, and logs what it has to, after the handler
          (thread-sleep! 0.3))
        (Server-stop! front)
        (Server-stop! behind)
        (for-each foreign-release! [server-context client-context key.key]))
      (ErrorSink-errors sink))))

;; as raise-ssl-error makes them: the result, SSL_get_error's code, and OpenSSL's last error
(def (tls-failure code last)
  (SSLError "SSL error" irritants: ['ssl-socket-send "" [-1 code last]]))

(def proxy-tls-test
  (test-suite "reverse proxy handler behind TLS"
    (test-case "a client that leaves in the middle of an answer is nothing to report"
      (check (outcome-of-leaving) => 'quiet))
    (test-case "a client that leaves before the head of an answer is nothing to report, with TLS or without"
      (check (errors-of-leaving-before-the-head #t) => [])
      (check (errors-of-leaving-before-the-head #f) => []))
    (test-case "a lost connection told from the other failures of TLS"
      (check (ssl-connection-lost? (tls-failure 5 (+ #x80000000 EPIPE))) => #t)
      ;; another error of the system, the protocol's, and errors that aren't TLS's
      (check (ssl-connection-lost? (tls-failure 5 (+ #x80000000 9))) => #f)
      (check (ssl-connection-lost? (tls-failure 5 0)) => #f)
      (check (ssl-connection-lost? (tls-failure 1 EPIPE)) => #f)
      (check (ssl-connection-lost? (IOError "SSL error" irritants: [])) => #f)
      (check (ssl-connection-lost? 'something) => #f))))
