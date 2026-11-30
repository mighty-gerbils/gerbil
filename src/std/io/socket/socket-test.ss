;;; -*- Gerbil -*-
;;; © vyzo
;;; socket api tests
(import :std/error
        :std/test
        :std/net/address
        :std/net/address/parser
        :std/time/timeout
        :std/os/device
        :std/os/error
        :std/os/pipe
        :std/os/socket
        :std/os/sockopt
        :std/sync/barrier
        ../interface
        ../util
        ../tempfile
        ./api)
(export stream-socket-test
        datagram-socket-test)

(def (echo-server srv)
  (try
   (let lp ()
     (let (cli (ServerSocket-accept srv))
       (spawn/name 'echo-server-handler echo-server-handler cli)
       (lp)))
   (catch (e)
     (unless (io-closed-error? e)
       (raise e)))))

(def (echo-server-handler cli)
  (let ((reader (StreamSocket-reader cli))
        (writer (StreamSocket-writer cli)))
    (io-copy! reader writer)
    (Reader-close reader)
    (Writer-close writer)))

(def (do-echo sock msg (timeo-in #f))
  (let* ((input (string->utf8 msg))
         (_ (when timeo-in
              (StreamSocket-set-input-timeout! sock (IOTimeout timeo-in))))
         (reader (StreamSocket-reader sock))
         (writer (StreamSocket-writer sock))
         (wrote (Writer-write writer input))
         (_ (Writer-close writer))
         (buffer (make-u8vector wrote))
         (read (Reader-read reader buffer 0 wrote wrote))
         (_ (Reader-close reader)))
    (utf8->string buffer)))

(def (echo-server-udp sock)
  (try
   (let ((peer (box #f))
         (buffer (make-u8vector 2048)))
     (let lp ()
       (let (read (DatagramSocket-recvfrom sock peer buffer))
         (DatagramSocket-sendto sock (unbox peer) buffer 0 read)
         (lp))))
   (catch (e)
     (unless (io-closed-error? e)
       (raise e)))))

(def (do-echo-udp sock input peer)
  (Socket-set-input-timeout! sock (IOTimeout 1))
  (let* ((wrote (DatagramSocket-sendto sock peer (string->utf8 input)))
         (buffer (make-u8vector wrote))
         (read (DatagramSocket-recvfrom sock (box #f) buffer)))
    (utf8->string buffer)))

(def (do-echo-udp/connect sock input peer)
  (DatagramSocket-connect sock peer)
  (let* ((wrote (DatagramSocket-send sock (string->utf8 input)))
         (buffer (make-u8vector wrote))
         (read (DatagramSocket-recv sock buffer)))
    (utf8->string buffer)))

(def echo-server-address
  (string->address "inet4:127.0.0.1:20001"))
(def echo-server-multicast-ip-address
  (string->ip4-address "224.100.100.100"))
(def echo-server-multicast-address
  (InetAddress echo-server-multicast-ip-address 20001))
(def echo-server-address-any
  (InetAddress inaddr-any4 20001))
(def echo-client-address-any
  (InetAddress inaddr-any4 0))

(def (smp-core-count)
  (let* ((vm-cores (##current-vm-processor-count))
         (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                        (let ((v (and s (string->number s))))
                          (if (and (fixnum? v) (fx> v 0)) v 0)))))
    (max 4 (if (fx> vm-cores 1) vm-cores build-cores))))

(def (async-abort! th tag)
  (with-catch void
    (lambda ()
      (##thread-intr! th #t (lambda () (raise tag))))))

(def (join-victim-or-abort! th tag)
  (with-catch
   (lambda (e)
     (unless (and (uncaught-exception? e)
                  (eq? (uncaught-exception-reason e) tag))
       (raise e))
     'aborted)
   (lambda ()
     (thread-join! th 5.0))))

(def stream-socket-test
  (test-suite "stream sockets"
    (test-case "tcp echo"
      (let* ((input "the quick brown fox jumped over the fence")
             (srv (tcp-listen echo-server-address))
             (server (spawn/name 'echo-server echo-server srv))
             (_ (thread-yield!))
             (cli (tcp-connect echo-server-address)))
        (check (do-echo cli input) => input)
        (Socket-close cli)
        (Socket-close srv)
        (check-exception (thread-join! server) true)))
    (test-case "unix echo"
      (call-with-temporary-file-name "echo"
        (lambda (path)
          (let* ((input "the quick brown fox jumped over the fence")
                 (addr (UnixAddress path))
                 (srv (unix-listen addr))
                 (server (spawn/name 'echo-server echo-server srv))
                 (_ (thread-yield!))
                 (cli (unix-connect addr)))
        (check (do-echo cli input) => input)
        (Socket-close cli)
        (Socket-close srv)
        (check-exception (thread-join! server) true)))))
    (test-case "timeout"
      (let* ((input "the quick brown fox jumped over the fence")
             (srv (tcp-listen echo-server-address))
             (_ (thread-yield!))
             (cli (tcp-connect echo-server-address)))
        (check-exception (do-echo cli input 1.0) timeout-error?)
        (Socket-close cli)
        (Socket-close srv)))
    (test-case "SMP concurrent wait-io vs close, half-close SHUT_RD, and OSDevice close storm"
      (let* ((cores (smp-core-count))
             (nworkers (fx* 2 cores))
             (abort-tag (gensym 'sock-abort)))
        ;; A. Concurrent recv/wait-io vs close, timeout updates, and async abort
        (let loop ((round 0))
          (when (fx< round 12)
            (let* ((srv (tcp-listen (string->address "inet4:127.0.0.1:0")))
                   (addr (Socket-address srv))
                   (acc (spawn/name 'smp-sock-acc
                          (lambda ()
                            (with-catch (lambda (_) #f)
                              (lambda () (ServerSocket-accept srv))))))
                   (cli (tcp-connect addr))
                   (peer (thread-join! acc 5.0))
                   (bar (make-barrier (fx+ nworkers 1)))
                   (readers
                    (let mk ((i 0) (acc []))
                      (if (fx< i cores)
                        (mk (fx+ i 1)
                            (cons
                             (spawn/name `(smp-sock-reader ,round ,i)
                               (lambda ()
                                 (parameterize ((dump-stack-trace? #f))
                                   (let ((buf (make-u8vector 64)))
                                     (with-catch
                                      (lambda (e)
                                        (unless (or (io-closed-error? e)
                                                    (timeout-error? e)
                                                    (OSError? e)
                                                    (eq? e abort-tag))
                                          (raise e))
                                        'ok)
                                      (lambda ()
                                        (barrier-post! bar)
                                        (barrier-wait! bar)
                                        (StreamSocket-recv cli buf)
                                        'ok))))))
                             acc))
                        acc)))
                   (closers
                    (let mk ((i 0) (acc []))
                      (if (fx< i cores)
                        (mk (fx+ i 1)
                            (cons
                             (spawn/name `(smp-sock-closer ,round ,i)
                               (lambda ()
                                 (barrier-post! bar)
                                 (barrier-wait! bar)
                                 (when (fx= (fxmodulo i 2) 0)
                                   (ignore-errors
                                    (StreamSocket-set-input-timeout! cli (IOTimeout 0.25))))
                                 (when (fx= (fxmodulo round 3) 0)
                                   (thread-yield!))
                                 (ignore-errors (Socket-close cli))
                                 'ok))
                             acc))
                        acc))))
              (unwind-protect
                (begin
                  (barrier-post! bar)
                  (barrier-wait! bar)
                  ;; Inject async abort on half the readers mid-flight
                  (let abort-lp ((xs readers) (n (fxquotient cores 2)))
                    (when (and (pair? xs) (fx> n 0))
                      (async-abort! (car xs) abort-tag)
                      (abort-lp (cdr xs) (fx- n 1))))
                  (for-each (lambda (th) (check (thread-join! th 5.0) => 'ok)) closers)
                  (for-each (lambda (th)
                              (let ((res (join-victim-or-abort! th abort-tag)))
                                (check (or (eq? res 'ok) (eq? res 'aborted)) => #t)))
                            readers))
                (begin
                  (ignore-errors (Socket-close cli))
                  (when peer (ignore-errors (Socket-close peer)))
                  (ignore-errors (Socket-close srv)))))
            (loop (fx+ round 1))))
        ;; B. Half-close SHUT_RD immediately wakes parked !NoTimeout reader while write stays open
        (let* ((srv (tcp-listen (string->address "inet4:127.0.0.1:0")))
               (addr (Socket-address srv))
               (acc (spawn/name 'smp-halfclose-acc (lambda () (ServerSocket-accept srv))))
               (cli (tcp-connect addr))
               (peer (thread-join! acc 5.0))
               (entered (make-barrier 2)))
          (unwind-protect
            (let ((reader
                   (spawn/name 'smp-halfclose-reader
                     (lambda ()
                       (barrier-post! entered)
                       (let ((buf (make-u8vector 16)))
                         (with-catch
                          (lambda (e) (if (io-closed-error? e) 'closed e))
                          (lambda ()
                            (StreamSocket-recv cli buf)
                            'unexpected)))))))
              (barrier-post! entered)
              (barrier-wait! entered)
              (thread-sleep! 0.02)
              (let ((t0 (##current-time-point)))
                (StreamSocket-shutdown cli SHUT_RD)
                (check (thread-join! reader 2.0) => 'closed)
                (check (< (- (##current-time-point) t0) 1.5) => #t))
              ;; Write direction must still succeed after SHUT_RD!
              (let ((payload (string->utf8 "still-writable"))
                    (rbuf (make-u8vector 14)))
                (check (StreamSocket-send cli payload) => 14)
                (StreamSocket-set-input-timeout! peer (IOTimeout 2.0))
                (check (StreamSocket-recv peer rbuf) => 14)
                (check (utf8->string rbuf) => "still-writable")))
            (begin
              (ignore-errors (Socket-close cli))
              (ignore-errors (Socket-close peer))
              (ignore-errors (Socket-close srv)))))
        ;; C. Concurrent bare OSDevice close storm (zero close-port #f crashes)
        (let loop ((round 0))
          (when (fx< round 16)
            (let-values (((idev odev) (pipe)))
              (let* ((bar (make-barrier (fx+ nworkers 1)))
                     (workers
                      (let mk ((i 0) (acc []))
                        (if (fx< i nworkers)
                          (mk (fx+ i 1)
                              (cons
                               (spawn/name `(smp-dev-close ,round ,i)
                                 (lambda ()
                                   (barrier-post! bar)
                                   (barrier-wait! bar)
                                   (device-close idev)
                                   (device-close odev)
                                   'ok))
                               acc))
                          acc))))
                (barrier-post! bar)
                (barrier-wait! bar)
                (for-each (lambda (th) (check (thread-join! th 5.0) => 'ok)) workers)
                (check (device-closed? idev) => #t)
                (check (device-closed? odev) => #t)))
            (loop (fx+ round 1))))))))

(def datagram-socket-test
  (test-suite "datagram sockets"
    (test-case "udp echo"
      (let* ((input "the quick brown fox jumped over the fence")
             (srv (udp-socket echo-server-address))
             (server (spawn/name 'echo-server-udp echo-server-udp srv))
             (_ (thread-yield!))
             (cli (udp-socket)))
        (check (do-echo-udp cli input echo-server-address) => input)
        (Socket-close cli)
        (Socket-close srv)
        (check-exception (thread-join! server) true)))
    (test-case "connected udp echo"
      (let* ((input "the quick brown fox jumped over the fence")
             (srv (udp-socket echo-server-address))
             (server (spawn/name 'echo-server-udp echo-server-udp srv))
             (_ (thread-yield!))
             (cli (udp-socket)))
        (check (do-echo-udp/connect cli input echo-server-address) => input)
        (Socket-close cli)
        (Socket-close srv)
        (check-exception (thread-join! server) true)))
    (test-case "multicast echo"
      (let* ((input "the quick brown fox jumped over the fence")
             (srv (udp-multicast-socket echo-server-multicast-ip-address echo-server-address-any))
             (server (spawn/name 'echo-server-udp echo-server-udp srv))
             (_ (thread-yield!))
             (cli (udp-socket)))
        (Socket-setsockopt cli IPPROTO_IP.IP_MULTICAST_TTL 1)
        (check (do-echo-udp cli input echo-server-multicast-address) => input)
        (Socket-close cli)
        (Socket-close srv)
        (check-exception (thread-join! server) true)))))
