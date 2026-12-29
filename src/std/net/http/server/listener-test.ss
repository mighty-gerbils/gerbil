;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; A server with several listeners: the address a request came to, and one
;;; port on IPv4 and IPv6.
(import
  :std/error
  :std/io
  :std/log
  :std/net/address
  :std/net/http/server
  :std/os/sockopt
  :std/string/misc
  :std/test
  :std/time/timeout)
(export
  listener-test)

(def (show-local (request : Request) (response : ResponseHandler))
  (response.write! OK '() (string->utf8 (address->string (Request-local request)))))

(def (with-server listen exercise)
  (let* ((log (stderr-log-sink))
         (server
          (new-http-server
           (ServerConfig
            mux: (new-static-mux rest: "" (new-closure-handler show-local))
            log: log
            listen: listen
            sockopts: (cons [IPPROTO_IPV6.IPV6_V6ONLY . 1] default-listen-sockopts)))))
    (LogSink-set-level! log ERROR)
    (Server-start! server)
    (unwind-protect
      (exercise)
      (Server-stop! server))))

;; what the server says to a client that connects to the address
(def (answer-at address)
  (let (client (tcp-connect (string->address address) (IOTimeout 2)))
    (unwind-protect
      (using ((reader (open-buffered-reader (StreamSocket-reader client)) :- BufferedReader)
              (writer (open-buffered-writer (StreamSocket-writer client)) :- BufferedWriter))
        (writer.write-string-utf8 "GET / HTTP/1.1\r\nHost: localhost\r\nConnection: close\r\n\r\n")
        (writer.flush)
        (let loop ((bytes []))
          (let (byte (reader.read-u8))
            (if (eof-object? byte)
              (let (answer (utf8->string (list->u8vector (reverse bytes))))
                (substring answer (fx+ (string-contains answer "\r\n\r\n") 4) (string-length answer)))
              (loop (cons byte bytes))))))
      (Socket-close client))))

(def listener-test
  (test-suite ":std/net/http/server listeners"
    (test-case "a request has the address it came to, not the listener's"
      (with-server ["inet4:0.0.0.0:20041" "inet4:127.0.0.1:20042"]
        (lambda ()
          (check (answer-at "inet4:127.0.0.1:20041") => "inet4:127.0.0.1:20041")
          ;; Other systems can require an explicit loopback alias for 127.0.0.2.
          (cond-expand
            (linux
             (check (answer-at "inet4:127.0.0.2:20041") => "inet4:127.0.0.2:20041"))
            (else (void)))
          (check (answer-at "inet4:127.0.0.1:20042") => "inet4:127.0.0.1:20042"))))
    ;; a machine without IPv6 has nothing to listen on
    (when (file-exists? "/proc/net/if_inet6")
      (test-case "0.0.0.0 and :: have the same port with IPV6_V6ONLY"
        (with-server ["inet4:0.0.0.0:20043" "inet6::::20043"]
          (lambda ()
            (check (answer-at "inet4:127.0.0.1:20043") => "inet4:127.0.0.1:20043")
            (check (answer-at "inet6:::1:20043") => "inet6:::1:20043")))))))
