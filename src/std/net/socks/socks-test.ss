;;; -*- Gerbil -*-
;;; © vyzo
;;; SOCKS test
(import :std/test
        :std/error
        :std/io
        :std/io/bio/cache
        :std/log
        :std/net/address
        :std/net/http/client
        :std/sync/barrier
        ./api)
(export socks-test test-setup! test-cleanup!)

(def server-address (InetAddress inaddr-any4 20001))
(def socks-server #f)

(def (test-setup!)
  (add-system-sink! (console-log-sink))
  (set! socks-server
    (start-socks-server! server-address allow-bind: #t)))

(def (test-cleanup!)
  (stop-socks-server! socks-server))

(def socks-test
  (test-suite "SOCKS"
    (test-case "SOCKS4 connect"
      (test-connect 'SOCKS4))
    (test-case "SOCKS4 bind"
      (test-bind 'SOCKS4))
    (test-case "SOCKS4a connect"
      (test-connect 'SOCKS4a))
    (test-case "SOCKS5 connect"
      (test-connect 'SOCKS5))
    (test-case "SOCKS5 bind"
      (test-bind 'SOCKS5))

    (test-case "proxy http request"
      (parameterize ((http-connect (socks-connect server-address)))
        (let (req (http-get "https://www.google.com"))
          (check (Request-status req) => 200)
          (Request-close req))))

    (test-case "SMP concurrent invalid/abrupt SOCKS clients and atomic server-socket close"
      (let* ((vm-cores (##current-vm-processor-count))
             (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                            (let ((v (and s (string->number s))))
                              (if (and (fixnum? v) (fx> v 0)) v 0))))
             (cores (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
             (nworkers (fx* 2 cores))
             (srv (start-socks-server! (InetAddress inaddr-any4 0) allow-bind: #t))
             (addr (ServerSocket-address (SocksServer-sock srv))))
        (unwind-protect
          (let* ((bar (make-barrier (fx+ nworkers 1)))
                 (workers
                  (let mk ((i 0) (acc []))
                    (if (fx< i nworkers)
                      (mk (fx+ i 1)
                          (cons
                           (spawn/name `(smp-socks-cli ,i)
                             (lambda ()
                               (barrier-post! bar)
                               (barrier-wait! bar)
                               (ignore-errors
                                (let ((c (tcp-connect addr)))
                                  (unwind-protect
                                    (case (fxmodulo i 3)
                                      ;; Unknown SOCKS version (must close & detach without leaking)
                                      ((0) (StreamSocket-send c #u8(99 0 0)))
                                      ;; Abrupt EOF before version byte
                                      ((1) (void))
                                      ;; Truncated SOCKS5 handshake
                                      (else (StreamSocket-send c #u8(5 1))))
                                    (ignore-errors (StreamSocket-close c)))))
                               'ok))
                           acc))
                      acc))))
            (barrier-post! bar)
            (barrier-wait! bar)
            (for-each (lambda (th) (check (thread-join! th 5.0) => 'ok)) workers)
            ;; Concurrent close on a SOCKS5 bound ServerSocket
            (let* ((socks (socks-proxy addr 'SOCKS5))
                   (bound (SOCKS-bind socks))
                   (cbar (make-barrier (fx+ nworkers 1)))
                   (closers
                    (let mk ((i 0) (acc []))
                      (if (fx< i nworkers)
                        (mk (fx+ i 1)
                            (cons
                             (spawn/name `(smp-socks-close ,i)
                               (lambda ()
                                 (barrier-post! cbar)
                                 (barrier-wait! cbar)
                                 (ignore-errors (ServerSocket-close bound))
                                 'ok))
                             acc))
                        acc))))
              (barrier-post! cbar)
              (barrier-wait! cbar)
              (for-each (lambda (th) (check (thread-join! th 5.0) => 'ok)) closers)))
          (stop-socks-server! srv))
        ;; Verify global buffer-cache has zero aliased buffers after SOCKS storm
        (let ((seen (make-hash-table-eq))
              (bufs []))
          (unwind-protect
            (let lp ((i 0))
              (when (fx< i 32)
                (let ((b (buffer-cache.get default-buffer-size)))
                  (check (hash-key? seen b) => #f)
                  (hash-put! seen b #t)
                  (set! bufs (cons b bufs))
                  (lp (fx+ i 1)))))
            (for-each (lambda (b) (buffer-cache.put! b)) bufs)))))))

(def (test-connect proto)
  (def request
      (string->utf8
       "GET / HTTP/1.1\r\n\r\nUser-Agent: test\r\nConnection: close\r\nAccept: */*\r\n\r\n"))

  (let (socks (socks-proxy server-address proto))
    (check socks ? SOCKS?)
    (check (SOCKS-protocol socks) => proto)
    (let (sock (SOCKS-connect socks (DNSAddress "www.google.com" 80)))
      (check sock ? StreamSocket?)
      (check (StreamSocket-send sock request) => (u8vector-length request))
      (let (buf (make-u8vector 7))
        (check (StreamSocket-recv sock buf) => 7)
        (check (utf8->string buf) => "HTTP/1.")
        (StreamSocket-close sock)))))

(def (test-bind proto)
  (let (socks (socks-proxy server-address proto))
    (check socks ? SOCKS?)
    (check (SOCKS-protocol socks) => proto)
    (let (srv (SOCKS-bind socks))
      (check srv ? ServerSocket?)
      (let (sock1 (tcp-connect (ServerSocket-address srv)))
        (check sock1 ? StreamSocket?)
        (let (sock2 (ServerSocket-accept srv))
          (check sock2 ? StreamSocket)
          (check (StreamSocket-send sock1 (string->utf8 "hello")) => 5)
          (check (StreamSocket-send sock2 (string->utf8 "world")) => 5)
          (let (buf (make-u8vector 5))
            (check (StreamSocket-recv sock1 buf) => 5)
            (check (utf8->string buf) => "world"))
          (let (buf (make-u8vector 5))
            (check (StreamSocket-recv sock2 buf) => 5)
            (check (utf8->string buf) => "hello"))
          (StreamSocket-close sock1)
          (StreamSocket-close sock2))))))
