;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Mutual TLS socket Reader and native error-queue regressions
(import :std/crypto/pkey
        :std/error
        :std/ffi
        :std/io
        :std/net/address
        :std/net/ssl
        :std/net/ssl/error-test-support
        (only-in :std/net/ssl/libssl
                 make-self-signed-tls-context
                 SSL_read
                 SSL_write
                 SSL_ERROR_WANT_READ)
        (only-in :std/net/ssl/socket ssl-socket-ssl)
        :std/test
        :std/os/error
        :std/os/socket
        :std/sync/barrier
        :std/time/timeout
        (only-in "../../io/socket/stream-test.ss" check-stream-reader-minimum))
(export ssl-reader-test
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

(def (check-ssl-reader-minimum (chunks : :list)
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
      (check-ssl-reader-minimum [#u8(1 2 3) #u8(4 5) #u8(6 7)] 7 #f))
    (test-case "SMP concurrent TLS recv/send/peer-cert vs close, shutdown, and async abort"
      (let* ((vm-cores (##current-vm-processor-count))
             (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                            (let ((v (and s (string->number s))))
                              (if (and (fixnum? v) (fx> v 0)) v 0))))
             (cores (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
             (nworkers (fx* 2 cores))
             (abort-tag (gensym 'tls-abort)))
        (call-with-reader-tls-context "reader-server.test"
          (lambda (server-ctx)
            (call-with-reader-tls-context "reader-client.test"
              (lambda (client-ctx)
                (using (listener (ssl-listen (string->address "inet4:127.0.0.1:0") server-ctx)
                                 :- ServerSocket)
                  (unwind-protect
                    (let loop ((round 0))
                      (when (fx< round 6)
                        (let ((server #f)
                              (client #f)
                              (acc #f))
                          (unwind-protect
                            (begin
                              (set! acc
                                (spawn/name `(smp-tls-acc ,round)
                                  (lambda () (set! server (listener.accept)))))
                              (set! client
                                (ssl-connect (listener.address)
                                             timeout: (timeout->deadline 5)
                                             context: client-ctx
                                             host: "reader-server.test"))
                              (thread-join! acc 5.0)
                              (StreamSocket-set-input-timeout! client (timeout->deadline 2))
                              (StreamSocket-set-output-timeout! client (timeout->deadline 2))
                              (let* ((bar (make-barrier (fx+ nworkers 1)))
                                     (workers
                                      (let mk ((i 0) (acc []))
                                        (if (fx< i nworkers)
                                          (mk (fx+ i 1)
                                              (cons
                                               (spawn/name `(smp-tls-w ,round ,i)
                                                 (lambda ()
                                                   (parameterize ((dump-stack-trace? #f))
                                                     (with-catch
                                                      (lambda (e)
                                                        (unless (or (io-closed-error? e)
                                                                    (ssl-error? e)
                                                                    (timeout-error? e)
                                                                    (OSError? e)
                                                                    (eq? e abort-tag))
                                                          (raise e))
                                                        'ok)
                                                      (lambda ()
                                                        (barrier-post! bar)
                                                        (barrier-wait! bar)
                                                        (case (fxmodulo i 4)
                                                          ((0)
                                                           (let ((buf (make-u8vector 32)))
                                                             (StreamSocket-recv client buf)))
                                                          ((1)
                                                           (StreamSocket-send client #u8(1 2 3 4)))
                                                          ((2)
                                                           (TLS-peer-certificate client))
                                                          (else
                                                           (if (fx= (fxmodulo round 2) 0)
                                                             (Closer-close client)
                                                             (StreamSocket-shutdown client SHUT_RDWR))))
                                                        'ok)))))
                                               acc))
                                          acc))))
                                (barrier-post! bar)
                                (barrier-wait! bar)
                                (let abort-lp ((xs workers) (n (fxquotient cores 2)))
                                  (when (and (pair? xs) (fx> n 0))
                                    (with-catch void
                                      (lambda ()
                                        (##thread-intr! (car xs) #t (lambda () (raise abort-tag)))))
                                    (abort-lp (cdr xs) (fx- n 1))))
                                (for-each
                                 (lambda (th)
                                   (let ((res (with-catch
                                               (lambda (e)
                                                 (unless (and (uncaught-exception? e)
                                                              (eq? (uncaught-exception-reason e) abort-tag))
                                                   (raise e))
                                                 'aborted)
                                               (lambda ()
                                                 (thread-join! th 5.0)))))
                                     (check (or (eq? res 'ok) (eq? res 'aborted)) => #t)))
                                 workers)
                                (ignore-errors (Closer-close client))
                                ;; Post-close operations must never crash on NULL SSL*:
                                ;; recv/send always raise io-closed-error?; peer-certificate returns
                                ;; cached X509* if queried before close or raises io-closed-error?.
                                (check-exception (StreamSocket-recv client (make-u8vector 8)) io-closed-error?)
                                (check-exception (StreamSocket-send client #u8(1)) io-closed-error?)
                                (check (with-catch
                                        (lambda (e) (io-closed-error? e))
                                        (lambda () (foreign? (TLS-peer-certificate client))))
                                       => #t)
                                ;; Uncached closed peer must cleanly raise io-closed-error?
                                (ignore-errors (Closer-close server))
                                (check-exception (TLS-peer-certificate server) io-closed-error?)))
                            (begin
                              (when client (ignore-errors (Closer-close client)))
                              (when server (ignore-errors (Closer-close server))))))
                        (loop (fx+ round 1))))
                    (ignore-errors (listener.close))))))))))))

(def ssl-error-test
  (test-suite "TLS native error queue isolation"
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
                        ;; Under true-multicore SMP, pin this green thread to a
                        ;; single OS processor so OpenSSL's OS-thread-local ERR
                        ;; queue stays consistent across separate FFI calls.
                        (thread-join! worker 10)
                        (let* ((self (current-thread))
                               (pid (##current-processor-id))
                               (proc (##processor pid))
                               (client-ssl (ssl-socket-ssl (interface-instance-object client)))
                               (server-ssl (ssl-socket-ssl (interface-instance-object server)))
                               (output (make-u8vector 1 255))
                               (input #u8(42)))
                          (##thread-pin! self proc)
                          (##thread-migrate-to! pid)
                          (unwind-protect
                            (begin
                              (ssl-test-clear-errors!)
                              (check (SSL_read client-ssl output 0 1) => SSL_ERROR_WANT_READ)
                              (let (result
                                    (begin
                                      (ssl-test-push-error! TEST_SSL_NEGOTIATION)
                                      (SSL_read client-ssl output 0 1)))
                                (check result => SSL_ERROR_WANT_READ))
                              (check (ssl-test-last-error) => 0)
                              (check output => #u8(255))
                              (let (result
                                    (begin
                                      (ssl-test-push-error! TEST_SSL_NEGOTIATION)
                                      (SSL_write server-ssl input 0 1)))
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
                                   (check (string-suffix? "unexpected eof while reading" detail) => #t)))))
                            (begin
                              (ssl-test-clear-errors!)
                              (##thread-pin! self #f)))))
                      (when client (Closer-close client))
                      (listener.close)
                      (when worker
                        (unwind-protect
                          (thread-join! worker 10)
                          (when server (Closer-close server)))))))))))
        (ssl-test-clear-errors!)))
    (test-case "failed TLS upgrade closes underlying socket and releases SSL cleanly"
      (call-with-reader-tls-context "reader-client.test"
        (lambda (client-ctx)
          (using (plain-srv (tcp-listen (string->address "inet4:127.0.0.1:0")) :- ServerSocket)
            (let ((peer #f))
              (unwind-protect
                (begin
                  (set! peer
                    (spawn-thread
                     (lambda ()
                       (let lp ((i 0))
                         (when (fx< i 4)
                           (using (cli (plain-srv.accept) : StreamSocket)
                             (unwind-protect
                               (cli.send (string->utf8 "NOT-TLS\r\n"))
                               (ignore-errors (cli.close))))
                           (lp (fx+ i 1)))))
                     'ssl-bad-upgrade-peer))
                  (let lp ((i 0))
                    (when (fx< i 4)
                      (let ((sock (tcp-connect (plain-srv.address) (timeout->deadline 5))))
                        (check-exception
                         (ssl-client-upgrade sock
                                             timeout: (timeout->deadline 5)
                                             context: client-ctx
                                             host: "reader-server.test")
                         SSLError?)
                        ;; Underlying TCP socket must already be closed by upgrade unwind.
                        (check-exception
                         (StreamSocket-send sock (string->utf8 "x"))
                         io-closed-error?))
                      (lp (fx+ i 1)))))
                (begin
                  (ignore-errors (plain-srv.close))
                  (when peer
                    (ignore-errors (thread-join! peer 5.0))))))))))
    ))
