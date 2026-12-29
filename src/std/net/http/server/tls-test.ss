;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; HTTPS: the TLS handshake is the connection's, so a client that connects and
;;; says nothing (a browser's preconnect) holds up no one, and the listener lives on
(import :std/crypto/pkey
        :std/error
        :std/ffi
        :std/io
        :std/log
        :std/net/address
        :std/net/http/server
        :std/net/ssl
        (only-in :std/net/ssl/libssl make-self-signed-tls-context)
        (only-in :std/os/error OSError? OSError-errno ECONNRESET)
        :std/test
        :std/time/timeout)
(export tls-test)

(def tls-address "inet4:127.0.0.1:20017")

;; listen-context: what the listener is given for the server's context
(def (call-with-tls-server (proc : :procedure) max-connections: (max-connections 1024)
                           listen-context: (listen-context (lambda (context) context)))
  => :void
  (using (key (generate-ed25519-key) :- PrivKey)
    (let ((server-context (check-pointer call-with-tls-server
                                         (make-self-signed-tls-context key.key "localhost")))
          (client-context (check-pointer call-with-tls-server
                                         (make-self-signed-tls-context key.key "client.test"))))
      (let (server
            (new-http-server
             (ServerConfig
              log: (stderr-log-sink)
              max-connections: max-connections
              listen: [[ssl: (string->address tls-address) (listen-context server-context)]]
              mux: (new-static-mux
                    rest: ""
                    (new-closure-handler
                     (lambda ((req : Request) (res : ResponseHandler))
                       (res.write! (if (equal? (address->string (Request-local req)) tls-address)
                                     OK
                                     Internal-Server-Error)
                                   [] (string->utf8 "ok"))))))))
        (Server-start! server)
        (unwind-protect
          (proc client-context)
          (Server-stop! server)
          (foreign-release! server-context)
          (foreign-release! client-context)
          (foreign-release! key.key))))))

;; the status line of a GET over TLS, or #f when no answer comes in time
(def (https-status client-context)
  (try
   (using (sock (ssl-connect (string->address tls-address)
                             timeout: (timeout->deadline 3)
                             context: client-context host: "localhost")
                :- StreamSocket)
     (let ((w (open-buffered-writer (sock.writer)))
           (r (open-buffered-reader (sock.reader))))
       (w.write-string-utf8 "GET / HTTP/1.1\r\nHost: localhost\r\nConnection: close\r\n\r\n")
       (w.flush)
       (r.read-line-utf8 '(#\return #\newline))))
   (catch (e) #f)))

;; whether the other end closed the connection within 3 seconds: a read gets
;; its end (0), or a reset when it closed with our bytes still unread
(def (reads-end? (sock : StreamSocket))
  => :boolean
  (StreamSocket-set-input-timeout! sock (timeout->deadline 3))
  (try
   (let lp ()
     (or (fxzero? (StreamSocket-recv sock (make-u8vector 64)))
         (lp)))
   (catch (e)
     (and (OSError? e) (eqv? (OSError-errno e) ECONNRESET)))))

(def tls-test
  (test-suite "HTTPS connections"
    (test-case "a request over TLS is answered"
      (call-with-tls-server
       (lambda (client)
         (check (https-status client) => "HTTP/1.1 200 OK"))))

    (test-case "a procedure gives each handshake its context"
      (let (asked 0)
        (call-with-tls-server
         (lambda (client)
           (check asked => 0)
           (check (https-status client) => "HTTP/1.1 200 OK")
           (check (https-status client) => "HTTP/1.1 200 OK")
           (check asked => 2))
         listen-context: (lambda (context) (lambda () (set! asked (+ asked 1)) context)))))

    (test-case "a silent connection holds up no one, and the listener outlives its timeout"
      (call-with-tls-server
       (lambda (client)
         ;; connected, and never a ClientHello
         (using (silent (tcp-connect (string->address tls-address)) :- StreamSocket)
           (check (https-status client) => "HTTP/1.1 200 OK")
           (check (https-status client) => "HTTP/1.1 200 OK")
           ;; past the handshake's 5 seconds: the silent one is dropped, the listener stays
           (thread-sleep! 6)
           (check (https-status client) => "HTTP/1.1 200 OK")))))

    (test-case "a failed context lookup closes the socket and frees its slot"
      (call-with-tls-server
       (lambda (client)
         (let (sock (tcp-connect (string->address tls-address)))
           (unwind-protect
             (check (reads-end? sock) => #t)
             (StreamSocket-close sock)))
         (check (https-status client) => "HTTP/1.1 200 OK"))
       max-connections: 1
       listen-context:
       (lambda (context)
         (let (first? #t)
           (lambda ()
             (when first?
               (set! first? #f)
               (error "certificate unavailable"))
             context)))))

    (test-case "a failed handshake closes its connection and frees its slot"
      (call-with-tls-server
       (lambda (client)
         ;; plain HTTP to the TLS listener: the handshake fails
         (let (plain (tcp-connect (string->address tls-address)))
           (StreamSocket-send plain (string->utf8 "GET / HTTP/1.1\r\nHost: localhost\r\n\r\n"))
           (check (reads-end? plain) => #t)
           (StreamSocket-close plain))
         ;; the one slot is free again once its thread has moved on
         (thread-sleep! 0.5)
         (check (https-status client) => "HTTP/1.1 200 OK"))
       max-connections: 1))

    (test-case "a failed upgrade closes the accepted socket, even before its handshake"
      (let* ((address (string->address "inet4:127.0.0.1:20018"))
             (srv (tcp-listen address))
             (cli (tcp-connect address))
             (accepted (ServerSocket-accept srv)))
        (check-exception (ssl-server-upgrade accepted #f) ContractViolation?)
        (check (reads-end? cli) => #t)
        (StreamSocket-close cli)
        (ServerSocket-close srv)))))
