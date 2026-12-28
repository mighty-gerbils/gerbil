;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; ResponseHandler relay! and timeouts!: a response framed as another server
;;; framed it, and deadlines a handler replaces.
(import
  :std/error
  :std/io
  :std/log
  :std/net/address
  :std/net/http/server
  :std/test
  :std/net/url
  :std/time/timeout)
(export
  relay-test)

(def relay-address (InetAddress localhost4 20012))
(def relay-listen-address "inet4:127.0.0.1:20012")

(def (write-text! (writer : BufferedWriter) (text : :string))
  (writer.write-string-utf8 text)
  (writer.flush))

;; Each path is one behavior: the request's path picks it.
(def (relay-handler (request : Request) (response : ResponseHandler))
  (let (path (URL-path (Request-url request)))
    (cond
     ((equal? path "/length")
      ;; the upstream's encoding is kept, and nothing is compressed again
      (using (out (response.relay! OK '(("Content-Type" . "text/plain")
                                        ("Content-Encoding" . "x-test")
                                        ("Content-Length" . "999")
                                        ("Connection" . "close"))
                                   5)
                  : BufferedWriter)
        (write-text! out "hello")
        (out.close)))
     ((equal? path "/chunks")
      (using (out (response.relay! OK '(("Content-Type" . "text/plain")) #f) : BufferedWriter)
        (write-text! out "ab")
        (write-text! out "cd")
        (out.close)))
     ((equal? path "/short")
      (using (out (response.relay! OK '() 10) : BufferedWriter)
        (write-text! out "abc")
        (out.close)))
     ((equal? path "/too-long")
      (using (out (response.relay! OK '() 2) : BufferedWriter)
        (write-text! out "abc")))
     ((equal? path "/none")
      (response.write! No-Content '() (string->utf8 "no body goes with this")))
     ((equal? path "/upload")
      ;; the body comes after the server's request deadline
      (response.timeouts! !NoTimeout !NoTimeout)
      (response.write! OK '() (read-all-from-reader (Request-body request))))
     (else
      (response.write! Not-Found '() #u8())))))

(def (read-all-from-reader (reader : BufferedReader))
  (let (buffer (make-u8vector 64))
    (let loop ((chunks []))
      (let (n (reader.read buffer 0 64 0))
        (if (fxzero? n)
          (apply u8vector-append (reverse chunks))
          (loop (cons (subu8vector buffer 0 n) chunks)))))))

(def (with-relay-server exercise (idle-timeout #f))
  (let* ((log (stderr-log-sink))
         (server
          (new-http-server
           (ServerConfig
            mux: (new-static-mux rest: "" (new-closure-handler relay-handler))
            log: log
            listen: [relay-listen-address]
            request-timeout: (IOTimeout 1)
            response-timeout: (IOTimeout 1)
            idle-timeout: idle-timeout))))
    (try
     (LogSink-set-level! log ERROR)
     (Server-start! server)
     (let (client (tcp-connect relay-address (IOTimeout 2)))
       (try
        (Socket-set-input-timeout! client (timeout->deadline (IOTimeout 5)))
        (Socket-set-output-timeout! client (timeout->deadline (IOTimeout 5)))
        (exercise (open-buffered-reader (StreamSocket-reader client))
                  (open-buffered-writer (StreamSocket-writer client)))
        (finally (Socket-close client))))
     (finally (Server-stop! server)))))

(def (send! (writer : BufferedWriter) (wire : :string))
  (writer.write-string-utf8 wire)
  (writer.flush))

;; the head through CRLFCRLF
(def (read-head (reader : BufferedReader))
  (let loop ((bytes []))
    (let (byte (reader.read-u8))
      (when (eof-object? byte) (error "response ended before its head did"))
      (let (bytes (cons byte bytes))
        (if (and (fx>= (length bytes) 4) (equal? (list (car bytes) (cadr bytes) (caddr bytes) (cadddr bytes)) '(10 13 10 13)))
          (utf8->string (list->u8vector (reverse bytes)))
          (loop bytes))))))

(def (read-n (reader : BufferedReader) n)
  (let (bytes (make-u8vector n))
    (reader.read bytes 0 n n)
    (utf8->string bytes)))

(def (has-line? head line)
  (and (member (string-append line "\r") (string-split head #\newline)) #t))

(def relay-test
  (test-suite "relay! and timeouts!"
    (test-case "a body of known length keeps its length and encoding, and the connection"
      (with-relay-server
       (lambda ((reader : BufferedReader) (writer : BufferedWriter))
         (send! writer "GET /length HTTP/1.1\r\nHost: localhost\r\nAccept-Encoding: gzip\r\n\r\n")
         (let (head (read-head reader))
           (check (has-line? head "Content-Length: 5") => #t)
           (check (has-line? head "Content-Encoding: x-test") => #t)
           (check (has-line? head "Connection: keep-alive") => #t)
           (check (has-line? head "Content-Length: 999") => #f)
           (check (string-contains head "Transfer-Encoding") => #f))
         (check (read-n reader 5) => "hello")
         ;; the same connection serves the next request
         (send! writer "GET /length HTTP/1.1\r\nHost: localhost\r\n\r\n")
         (check (has-line? (read-head reader) "Content-Length: 5") => #t)
         (check (read-n reader 5) => "hello"))))
    (test-case "HEAD keeps the length and sends no body"
      (with-relay-server
       (lambda ((reader : BufferedReader) (writer : BufferedWriter))
         (send! writer "HEAD /length HTTP/1.1\r\nHost: localhost\r\n\r\n")
         (check (has-line? (read-head reader) "Content-Length: 5") => #t)
         (send! writer "GET /length HTTP/1.1\r\nHost: localhost\r\nConnection: close\r\n\r\n")
         (check (string-prefix? "HTTP/1.1 200" (read-head reader)) => #t)
         (check (read-n reader 5) => "hello")
         (check (reader.read-u8) ? eof-object?))))
    (test-case "a body given with 204 isn't sent, and the connection goes on"
      (with-relay-server
       (lambda ((reader : BufferedReader) (writer : BufferedWriter))
         (send! writer "GET /none HTTP/1.1\r\nHost: localhost\r\n\r\n")
         (let (head (read-head reader))
           (check (string-prefix? "HTTP/1.1 204" head) => #t)
           (check (string-contains head "Content-Length") => #f))
         (send! writer "GET /length HTTP/1.1\r\nHost: localhost\r\n\r\n")
         (check (string-prefix? "HTTP/1.1 200" (read-head reader)) => #t))))
    (test-case "a body without a length goes in chunks"
      (with-relay-server
       (lambda ((reader : BufferedReader) (writer : BufferedWriter))
         (send! writer "GET /chunks HTTP/1.1\r\nHost: localhost\r\n\r\n")
         (let (head (read-head reader))
           (check (has-line? head "Transfer-Encoding: chunked") => #t)
           (check (string-contains head "Content-Encoding") => #f))
         (check (read-n reader (string-length "2\r\nab\r\n2\r\ncd\r\n0\r\n\r\n"))
                => "2\r\nab\r\n2\r\ncd\r\n0\r\n\r\n"))))
    (test-case "a body without a length ends with the connection when it isn't kept"
      (with-relay-server
       (lambda ((reader : BufferedReader) (writer : BufferedWriter))
         (send! writer "GET /chunks HTTP/1.1\r\nHost: localhost\r\nConnection: close\r\n\r\n")
         (let (head (read-head reader))
           (check (has-line? head "Connection: close") => #t)
           (check (string-contains head "Transfer-Encoding") => #f))
         (check (read-n reader 4) => "abcd")
         (check (reader.read-u8) ? eof-object?))))
    (test-case "a body closed short of its length closes the connection"
      (with-relay-server
       (lambda ((reader : BufferedReader) (writer : BufferedWriter))
         (send! writer "GET /short HTTP/1.1\r\nHost: localhost\r\n\r\n")
         (check (has-line? (read-head reader) "Content-Length: 10") => #t)
         (check (read-n reader 3) => "abc")
         (check (reader.read-u8) ? eof-object?))))
    (test-case "more than the length is refused and the connection closed"
      (with-relay-server
       (lambda ((reader : BufferedReader) (writer : BufferedWriter))
         (send! writer "GET /too-long HTTP/1.1\r\nHost: localhost\r\n\r\n")
         (check (has-line? (read-head reader) "Content-Length: 2") => #t)
         (let loop ((n 0))
           (if (eof-object? (reader.read-u8)) (check (fx<= n 2) => #t) (loop (fx1+ n)))))))
    (test-case "a kept connection waits idle-timeout for its next request"
      (with-relay-server
       (lambda ((reader : BufferedReader) (writer : BufferedWriter))
         (send! writer "GET /length HTTP/1.1\r\nHost: localhost\r\n\r\n")
         (read-head reader)
         (check (read-n reader 5) => "hello")
         ;; past the request timeout (1 s), within the idle timeout (3 s)
         (thread-sleep! 1.5)
         (send! writer "GET /length HTTP/1.1\r\nHost: localhost\r\n\r\n")
         (check (string-prefix? "HTTP/1.1 200" (read-head reader)) => #t)
         (check (read-n reader 5) => "hello"))
       (IOTimeout 3)))
    (test-case "timeouts! lets a body come after the request deadline"
      (with-relay-server
       (lambda ((reader : BufferedReader) (writer : BufferedWriter))
         (send! writer "POST /upload HTTP/1.1\r\nHost: localhost\r\nContent-Length: 4\r\n\r\n")
         (thread-sleep! 1.5)
         (send! writer "data")
         (let (head (read-head reader))
           (check (string-prefix? "HTTP/1.1 200" head) => #t)
           (check (has-line? head "Content-Length: 4") => #t))
         (check (read-n reader 4) => "data"))))))
