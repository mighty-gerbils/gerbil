;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Mutual TLS socket Reader and native error-queue regressions
(import :std/crypto/pkey
        :std/error
        :std/ffi
        :std/io
        :std/net/address
        :std/net/ssl
        (only-in :std/net/ssl/error ssl-local-error? with-ssl-result)
        :std/net/ssl/error-test-support
        (only-in :std/net/ssl/libssl
                 make-self-signed-tls-context
                 make-ssl-diagnostic-buffer
                 SSL_new
                 SSL_connect
                 SSL_read
                 SSL_write
                 SSL_ERROR_WANT_READ
                 SSL_ERROR_WANT_WRITE)
        (only-in :std/net/ssl/socket ssl-socket)
        :std/test
        :std/time/timeout
        (only-in "../../io/socket/stream-test.ss" check-stream-reader-minimum))
(export ssl-reader-test
        ssl-moved-buffer-test
        ssl-error-test)

;; The native factory requires and verifies a certificate on both TLS peers.
(def (call-with-reader-tls-context (hostname : :string)
                                   (proc     : :procedure))
  => :void
  (using (key (generate-ed25519-key) :- PrivKey)
    (unwind-protect
      (let (ctx (check-pointer call-with-reader-tls-context
                               (make-self-signed-tls-context key.key hostname)))
        (unwind-protect
          (proc ctx)
          (foreign-release! ctx)))
      (foreign-release! key.key))))

(def (check-ssl-reader-minimum (chunks : List)
                               (need   : :fixnum)
                               (eof?   : :boolean))
  => :void
  (call-with-reader-tls-context "reader-server.test"
    (lambda (server-ctx)
      (call-with-reader-tls-context "reader-client.test"
        (lambda (client-ctx)
          (using (listener (ssl-listen (string->address "inet4:127.0.0.1:0") server-ctx)
                           :- ServerSocket)
            (check-stream-reader-minimum
             listener
             (lambda ()
               (ssl-connect (listener.address)
                            timeout: (timeout->deadline 5)
                            context: client-ctx
                            host: "reader-server.test"))
             chunks need eof?)))))))

;; The peer reads while the waiting write goes on, each time with another copy of its buffer.
;; A copy has another address, as after a collection.
;; Write N has 1000 bytes of N modulo 251; each has to arrive once and in order.
(def (check-moved-write (client : StreamSocket)
                        (write! : :procedure)
                        (data   : :u8vector)
                        (sent   : :fixnum))
  => :void
  (let* ((size (fx* 1000 (fx1+ sent)))
         (received (make-u8vector size 255))
         (expected (make-u8vector size 255)))
    (let loop ((i 0))
      (when (fx<= i sent)
        (subu8vector-fill! expected (fx* 1000 i) (fx* 1000 (fx1+ i)) (fxmodulo i 251))
        (loop (fx1+ i))))
    (client.set-input-timeout! (timeout->deadline 10))
    (let (worker (spawn-thread
                  (lambda () (Reader-read (client.reader) received 0 size size))
                  'ssl-moved-reader))
      (let retry ((tries 1000))
        (let (result (write! (u8vector-copy data)))
          (if (and (eq? result SSL_ERROR_WANT_WRITE) (fx> tries 0))
            (begin
              (thread-sleep! .01)
              (retry (fx1- tries)))
            (check result => 1000))))
      (check (thread-join! worker 10) => size)
      (check (equal? received expected) => #t))))

(def ssl-moved-buffer-test
  (test-suite "TLS writes that wait"
    (test-case "a write goes on with a buffer that has moved"
      (call-with-reader-tls-context "reader-server.test"
        (lambda (server-ctx)
          (call-with-reader-tls-context "reader-client.test"
            (lambda (client-ctx)
              (using (listener (ssl-listen (string->address "inet4:127.0.0.1:0") server-ctx)
                               :- ServerSocket)
                (let ((client #f) (server #f) (worker #f))
                  (unwind-protect
                    (begin
                      (listener.set-input-timeout! (timeout->deadline 5))
                      (set! worker
                        (spawn-thread (lambda () (set! server (listener.accept))) 'ssl-moved-peer))
                      (set! client
                        (ssl-connect (listener.address)
                                     timeout: (timeout->deadline 5)
                                     context: client-ctx
                                     host: "reader-server.test"))
                      (thread-join! worker 10)
                      (let ((srv (interface-instance-object server) : ssl-socket)
                            (data (make-u8vector 1000 0)))
                        (def (write! buffer)
                          (SSL_write srv.ssl buffer 0 1000 srv.diagnostic))
                        ;; The client reads nothing, so this fills the buffers of the system.
                        (let loop ((sent 0))
                          (u8vector-fill! data (fxmodulo sent 251))
                          (let (result (write! data))
                            (if (eqv? result 1000)
                              (loop (fx1+ sent))
                              (begin
                                (check result => SSL_ERROR_WANT_WRITE)
                                (check-moved-write client write! data sent)))))))
                    (when client (Closer-close client))
                    (listener.close)
                    (when worker
                      (unwind-protect
                        (thread-join! worker 10)
                        (when server (Closer-close server))))))))))))))

(def ssl-reader-test
  (test-suite "mutual TLS socket Reader minimum input"
    (test-case "tls short EOF"
      (check-ssl-reader-minimum [#u8(1 2 3 4 5 6 7)] 13 #t))
    (test-case "tls zero minimum at EOF"
      (check-ssl-reader-minimum [] 0 #t))
    (test-case "tls exact minimum with open peer"
      (check-ssl-reader-minimum [#u8(1 2 3 4 5 6 7)] 7 #f))
    (test-case "tls accumulated partial reads before EOF"
      (check-ssl-reader-minimum [#u8(1 2 3) #u8(4 5) #u8(6 7)] 13 #t))
    (test-case "tls accumulated exact minimum with open peer"
      (check-ssl-reader-minimum [#u8(1 2 3) #u8(4 5) #u8(6 7)] 7 #f))))

(def ssl-error-test
  (test-suite "TLS native error queue isolation"
    (test-case "native result allocation failure is local"
      (check (ssl-local-error? #f) => #t)
      (check-exception (with-ssl-result (values #f)) AllocationError?))
    (test-case "TLS failure retains its diagnostic after the call and a collection"
      (call-with-reader-tls-context "error-client.test"
        (lambda (ctx)
          (let (ssl (check-pointer ssl-error-test (SSL_new ctx)))
            (unwind-protect!
              (begin
                (check (ssl-test-disable-protocols! ssl) => #t)
                (let* ((detail (make-ssl-diagnostic-buffer))
                       (result (SSL_connect ssl detail))
                       (expected (ssl-test-last-error))
                       (again (SSL_connect ssl detail)))
                  (check (pair? again) => #t)
                  (check (eq? again result) => #f)
                  (ssl-test-clear-errors!)
                  (##gc)
                  (match result
                    ([r code last]
                     (check (fx< r 0) => #t)
                     (check code => TEST_SSL_ERROR_SSL)
                     (check (positive? last) => #t)
                     (check last => expected))
                    (else (error "expected a complete SSL diagnostic" result)))))
              (foreign-release! ssl)
              (ssl-test-clear-errors!))))))
    (test-case "stale errors do not poison healthy I/O or hide a real peer EOF"
      (unwind-protect
        (call-with-reader-tls-context "reader-server.test"
          (lambda (server-ctx)
            (call-with-reader-tls-context "reader-client.test"
              (lambda (client-ctx)
                (using (listener (ssl-listen (string->address "inet4:127.0.0.1:0") server-ctx)
                                 :- ServerSocket)
                  (let ((client #f) (server #f) (worker #f))
                    (unwind-protect
                      (begin
                        (listener.set-input-timeout! (timeout->deadline 5))
                        (set! worker
                          (spawn-thread
                           (lambda () (set! server (listener.accept)))
                           'ssl-error-peer))
                        (set! client
                          (ssl-connect (listener.address)
                                       timeout: (timeout->deadline 5)
                                       context: client-ctx
                                       host: "reader-server.test"))
                        ;; No other thread can touch TLS between queue seeding
                        ;; and the adjacent nonblocking native operation below.
                        (thread-join! worker 10)
                        (let ((cli (interface-instance-object client) : ssl-socket)
                              (srv (interface-instance-object server) : ssl-socket)
                              (output (make-u8vector 1 255))
                              (input #u8(42)))
                          (ssl-test-clear-errors!)
                          (check (SSL_read cli.ssl output 0 1 cli.diagnostic) => SSL_ERROR_WANT_READ)
                          (let (result
                                (begin
                                  (ssl-test-push-error! TEST_SSL_NEGOTIATION)
                                  (SSL_read cli.ssl output 0 1 cli.diagnostic)))
                            (check result => SSL_ERROR_WANT_READ))
                          (check (ssl-test-last-error) => 0)
                          (check output => #u8(255))
                          (let (result
                                (begin
                                  (ssl-test-push-error! TEST_SSL_NEGOTIATION)
                                  (SSL_write srv.ssl input 0 1 srv.diagnostic)))
                            (check result => 1))
                          (check (ssl-test-last-error) => 0)
                          (StreamSocket-set-input-timeout! client (timeout->deadline 5))
                          (check (StreamSocket-recv client output) => 1)
                          (check output => input)
                          ;; Closer closes TCP without sending TLS close_notify.
                          ;; A fresh native failure must still retain its code.
                          (Closer-close server)
                          (ssl-test-push-error! TEST_SSL_NEGOTIATION)
                          (let (failure
                                (with-catch values
                                  (lambda () (StreamSocket-recv client output))))
                            (check failure ? SSLError?)
                            (match (Error-irritants failure)
                              ([_ detail [r code last]]
                               (check (fx<= r 0) => #t)
                               (check code => TEST_SSL_ERROR_SSL)
                               (check (fx> last 0) => #t)
                               (check last => (ssl-test-last-error))
                               (check (string-suffix? "unexpected eof while reading" detail) => #t))))))
                      (when client (Closer-close client))
                      (listener.close)
                      (when worker
                        (unwind-protect
                          (thread-join! worker 10)
                          (when server (Closer-close server)))))))))))
        (ssl-test-clear-errors!)))))
