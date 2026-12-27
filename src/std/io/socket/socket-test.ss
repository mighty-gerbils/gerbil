;;; -*- Gerbil -*-
;;; © vyzo
;;; socket api tests
(import :std/error
        :std/test
        :std/net/address
        :std/net/address/parser
        :std/time/timeout
        :std/os/error
        :std/os/device
        :std/os/sockaddr
        :std/os/sockopt
        :std/os/socket
        :std/string/utf8
        ../interface
        ../util
        ../tempfile
        ./sockaddr
        ./socket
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

(def stream-socket-test
  (test-suite "stream sockets"
    (test-case "stream listeners reject malformed socket options"
      (let (addr (InetAddress localhost4 0))
        (for-each
          (lambda (options)
            (check-exception (Socket-close (stream-listen addr sockopts: options))
                             contract-violation-error?))
          [[SOL_SOCKET.SO_REUSEADDR] [[#f . 1]]])))
    (test-case "tcp connect completes handshake before returning"
      (check (and (fixnum? ENOTCONN) (fxpositive? ENOTCONN)) => #t)
      (let* ((srv (tcp-listen (InetAddress localhost4 0)))
             (addr (Socket-address srv))
             (server (spawn/name 'echo-server echo-server srv)))
        (unwind-protect
          (let loop ((i 0))
            (when (fx< i 10)
              (let (cli (tcp-connect addr (IOTimeout 2)))
                (unwind-protect
                  (check (do-echo cli "hello") => "hello")
                  (Socket-close cli)))
              (loop (fx1+ i))))
          (Socket-close srv)
          (check (thread-join! server) => #!void))))
    (test-case "nonblocking connect retries spurious wakeups and re-raises unexpected getpeername errors"
      (let ((addr (InetAddress localhost4 1))
            (deadline (timeout->deadline (IOTimeout 2)))
            (sock (open-client-socket-device AF_INET SOCK_STREAM 0)))
        (unwind-protect
          (begin
            ;; Spurious wakeup (ENOTCONN while SO_ERROR is 0) retries with the
            ;; same deadline and succeeds once getpeername returns normally.
            (let ((waits []) (peers 0))
              (check (eq? (wait-socket-connect
                           sock addr deadline
                           (lambda (_ d) (set! waits (cons d waits)) #t)
                           (lambda (_) 0)
                           (lambda (_)
                             (set! peers (fx1+ peers))
                             (if (fx= peers 1)
                               (raise-os-error getpeername ENOTCONN)
                               'connected)))
                          sock)
                     => #t)
              (check (length waits) => 2)
              (check (andmap (cut eq? <> deadline) waits) => #t))
            ;; Spurious wakeup followed by timeout raises TimeoutError.
            (let ((waits 0))
              (check-exception
               (wait-socket-connect
                sock addr deadline
                (lambda (_s _d)
                  (set! waits (fx1+ waits))
                  (fx= waits 1))
                (lambda (_) 0)
                (lambda (_) (raise-os-error getpeername ENOTCONN)))
               timeout-error?)
              (check waits => 2))
            ;; Any OSError from getpeername other than ENOTCONN must be re-raised,
            ;; never treated as a completed connection.
            (check-exception
             (wait-socket-connect
              sock addr deadline
              (lambda (_s _d) #t)
              (lambda (_) 0)
              (lambda (_) (raise-os-error getpeername EBADF)))
             (lambda (e) (and (os-error? e) (fx= (OSError-errno e) EBADF)))))
          (device-close sock))))
    (test-case "tcp echo"
      (let* ((input "the quick brown fox jumped over the fence")
             (srv (tcp-listen echo-server-address))
             (server (spawn/name 'echo-server echo-server srv))
             (_ (thread-yield!))
             (cli (tcp-connect echo-server-address)))
        (check (do-echo cli input) => input)
        (Socket-close cli)
        (Socket-close srv)
        (check (thread-join! server) => #!void)))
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
        (check (thread-join! server) => #!void)))))
    (test-case "unix full-width path limit and oversize rejection"
      (let* ((limit (sockaddr_un-path-size))
             (sa (sockaddr))
             (_ (set! (sockaddr-family sa) AF_UNIX))
             (sa-un (sockaddr::sockaddr_un sa))
             (oversize (make-u8vector (fx+ limit 1) (char->integer #\a))))
        (check-exception (set! (sockaddr_un-path sa-un) oversize)
                         contract-violation-error?)
        (call-with-temporary-directory "unix-full-"
          (lambda (dir)
            (let* ((prefix (string-append dir "/"))
                   (prefix-bytes (string-utf8-length prefix)))
              (when (fx<= (fx+ prefix-bytes 4) limit)
                (let ((exact-ascii (string-append prefix (make-string (fx- limit prefix-bytes) #\a)))
                      ;; "é" is 2 UTF-8 bytes; verifies byte width rather than character count.
                      (exact-utf8  (string-append prefix (make-string (fx- limit prefix-bytes 2) #\b) "é"))
                      (input "full-width unix path"))
                  (for-each
                    (lambda (path)
                      (check (string-utf8-length path) => limit)
                      (let* ((addr (UnixAddress path))
                             (roundtrip (sockaddr->address (address->sockaddr addr))))
                        (check (UnixAddress-path roundtrip) => path)
                        (let* ((srv (unix-listen addr))
                               (server (spawn/name 'echo-server echo-server srv))
                               (_ (thread-yield!))
                               (cli (unix-connect addr)))
                          (unwind-protect
                            (check (do-echo cli input) => input)
                            (Socket-close cli)
                            (Socket-close srv)
                            (check (thread-join! server) => #!void)
                            (when (file-exists? path)
                              (delete-file path))))))
                    [exact-ascii exact-utf8]))))))))
    (test-case "timeout"
      (let* ((input "the quick brown fox jumped over the fence")
             (srv (tcp-listen echo-server-address))
             (_ (thread-yield!))
             (cli (tcp-connect echo-server-address)))
        (check-exception (do-echo cli input 1.0) timeout-error?)
        (Socket-close cli)
        (Socket-close srv)))))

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
        (check (thread-join! server) => #!void)))
    (test-case "connected udp echo"
      (let* ((input "the quick brown fox jumped over the fence")
             (srv (udp-socket echo-server-address))
             (server (spawn/name 'echo-server-udp echo-server-udp srv))
             (_ (thread-yield!))
             (cli (udp-socket)))
        (check (do-echo-udp/connect cli input echo-server-address) => input)
        (Socket-close cli)
        (Socket-close srv)
        (check (thread-join! server) => #!void)))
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
        (check (thread-join! server) => #!void)))))
