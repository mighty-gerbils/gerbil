;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; file handlers: precompressed copies of a file
(import
  :std/encoding/zlib
  :std/error
  :std/io
  :std/io/tempfile
  :std/log
  :std/net/address
  :std/net/http/server
  :std/string/misc
  :std/test
  :std/time/timeout)
(export
  file-test)

(def port 20031)

;; a server of the directory dir at /, for the time of exercise
(def (with-file-server dir exercise)
  (with-mux-server (new-static-mux dir: "" dir) exercise))

;; a server of mux, for the time of exercise
(def (with-mux-server mux exercise)
  (let* ((log (stderr-log-sink))
         (server
          (new-http-server
           (ServerConfig
            mux: mux
            log: log
            listen: [(string-append "inet4:127.0.0.1:" (number->string port))]))))
    (LogSink-set-level! log ERROR)
    (try
     (Server-start! server)
     (exercise)
     (finally (Server-stop! server)))))

;; GET path with the given fields over its own connection, closed by the
;; server after the response: the fields of the head, and the body as it came
(def (get path . fields)
  (let (client (tcp-connect (InetAddress localhost4 port) (IOTimeout 2)))
    (try
     (Socket-set-input-timeout! client (timeout->deadline (IOTimeout 5)))
     (let ((reader (open-buffered-reader (StreamSocket-reader client)))
           (writer (open-buffered-writer (StreamSocket-writer client))))
       (writer.write-string-utf8
        (string-append "GET " path " HTTP/1.1\r\nHost: localhost\r\nConnection: close\r\n"
                       (string-join (map (cut string-append <> "\r\n") fields) "")
                       "\r\n"))
       (writer.flush)
       (let* ((head (read-head reader))
              (body (read-rest reader)))
         [head
          (if (member "Transfer-Encoding: chunked" head) (dechunk body) body)]))
     (finally (Socket-close client)))))

;; the lines of the head, without their CRLF
(def (read-head (reader : BufferedReader))
  (let loop ((line []) (lines []))
    (let (byte (reader.read-u8))
      (cond
       ((eof-object? byte) (error "response ended before its head did"))
       ((eqv? byte 13) (loop line lines))
       ((eqv? byte 10)
        (if (null? line)
          (reverse lines)
          (loop [] (cons (utf8->string (list->u8vector (reverse line))) lines))))
       (else (loop (cons byte line) lines))))))

(def (read-rest (reader : BufferedReader))
  (let loop ((bytes []))
    (let (byte (reader.read-u8))
      (if (eof-object? byte)
        (list->u8vector (reverse bytes))
        (loop (cons byte bytes))))))

;; the data of a chunked body
(def (dechunk (body : :u8vector))
  (let loop ((i 0) (chunks []))
    (let* ((eol (let find ((j i)) (if (eqv? (u8vector-ref body j) 13) j (find (fx1+ j)))))
           (size (string->number (utf8->string (subu8vector body i eol)) 16)))
      (if (fxzero? size)
        (apply u8vector-append (reverse chunks))
        (loop (fx+ eol 2 size 2)
              (cons (subu8vector body (fx+ eol 2) (fx+ eol 2 size)) chunks))))))

(def (field head name)
  (let (prefix (string-append name ": "))
    (cond
     ((find (cut string-prefix? prefix <>) head)
      => (cut string-trim-prefix prefix <>))
     (else #f))))

(def (count-fields head name)
  (let (prefix (string-append name ": "))
    (length (filter (cut string-prefix? prefix <>) head))))

(def (write-bytes! path (bytes : :u8vector))
  (call-with-output-file path (cut write-subu8vector bytes 0 (u8vector-length bytes) <>)))

(def big (make-u8vector 100000 65))

;; written whole with write!, which compresses above 4 KB
(def medium (make-u8vector 10000 66))

;; a directory of files and their copies, served at / for the time of exercise
(def (with-site exercise)
  (call-with-temporary-directory "gerbil-file-test-"
    (lambda (dir)
      (def (in-dir name) (path-expand name dir))
      (write-bytes! (in-dir "app.js") (string->utf8 "app"))
      (write-bytes! (in-dir "app.js.br") (string->utf8 "BR"))
      (write-bytes! (in-dir "app.js.zst") (string->utf8 "ZST"))
      (write-bytes! (in-dir "app.js.gz") (string->utf8 "GZ"))
      (write-bytes! (in-dir "plain.css") (string->utf8 "plain"))
      (write-bytes! (in-dir "stale.js") (string->utf8 "new"))
      (write-bytes! (in-dir "stale.js.br") (string->utf8 "OLD"))
      (write-bytes! (in-dir "stale.js.gz") (string->utf8 "GZ"))
      (write-bytes! (in-dir "big.js") big)
      (write-bytes! (in-dir "big.js.gz") big)
      (write-bytes! (in-dir "medium.txt") medium)
      (write-bytes! (in-dir "big.txt") big)
      ;; the brotli copy of stale.js was made before stale.js changed
      (let (time (seconds->time 946684800.))
        (file-last-access-and-modification-times-set! (in-dir "stale.js.br") time time))
      (with-file-server dir exercise))))

(def file-test
  (test-suite "file handlers"
    (test-case "the copy of the coding preferred among those accepted"
      (with-site
       (lambda ()
        (let ((values head body) (apply values (get "/app.js" "Accept-Encoding: gzip, deflate, br, zstd")))
          (check (car head) => "HTTP/1.1 200 OK")
          (check (field head "Content-Encoding") => "br")
          (check (count-fields head "Content-Encoding") => 1)
          (check (field head "Content-Type") => (field (car (get "/app.js")) "Content-Type"))
          (check (field head "Vary") => "Accept-Encoding")
          (check (utf8->string body) => "BR")))))

    (test-case "zstd, then gzip, when brotli is not accepted"
      (with-site
       (lambda ()
        (check (utf8->string (cadr (get "/app.js" "Accept-Encoding: gzip, zstd"))) => "ZST")
        (check (utf8->string (cadr (get "/app.js" "Accept-Encoding: gzip"))) => "GZ"))))

    (test-case "q=0 refuses a coding, and * accepts the others"
      (with-site
       (lambda ()
        (check (utf8->string (cadr (get "/app.js" "Accept-Encoding: br;q=0, gzip;q=0.5"))) => "GZ")
        (check (utf8->string (cadr (get "/app.js" "Accept-Encoding: br;q=0, *"))) => "ZST")
        (check (utf8->string (cadr (get "/app.js" "Accept-Encoding: *;q=0"))) => "app"))))

    (test-case "the file itself without Accept-Encoding, still varying with it"
      (with-site
       (lambda ()
        (let ((values head body) (apply values (get "/app.js")))
          (check (field head "Content-Encoding") => "identity")
          (check (field head "Vary") => "Accept-Encoding")
          (check (utf8->string body) => "app")))))

    (test-case "a file without copies does not vary"
      (with-site
       (lambda ()
        (let ((values head body) (apply values (get "/plain.css" "Accept-Encoding: br")))
          (check (field head "Vary") => #f)
          (check (utf8->string body) => "plain")))))

    (test-case "a copy older than the file is ignored"
      (with-site
       (lambda ()
        (check (utf8->string (cadr (get "/stale.js" "Accept-Encoding: br, gzip"))) => "GZ"))))

    (test-case "a large file is streamed, and a copy is not compressed again"
      (with-site
       (lambda ()
        (let ((values head body) (apply values (get "/big.js" "Accept-Encoding: gzip")))
          (check (field head "Content-Encoding") => "gzip")
          (check (count-fields head "Content-Encoding") => 1)
          (check (field head "Transfer-Encoding") => "chunked")
          (check body => big)))))

    (test-case "the caching handler reads a file again when another replaces it"
      (call-with-temporary-directory "gerbil-file-test-"
        (lambda (dir)
          (def (in-dir name) (path-expand name dir))
          (def page (in-dir "page.html"))
          (def (page-text) (utf8->string (cadr (get "/page.html"))))
          (def (write-page! path text seconds)
            (write-bytes! path (string->utf8 text))
            (let (time (seconds->time seconds))
              (file-last-access-and-modification-times-set! path time time)))
          (def (replace-page! text seconds)
            (write-page! (in-dir "new") text seconds)
            (rename-file (in-dir "new") page #t))
          (write-page! page "release 2" 1700000010.)
          (with-mux-server (new-static-mux path: "/page.html" (new-caching-file-handler page))
            (lambda ()
              (check (page-text) => "release 2")
              (check (page-text) => "release 2")
              ;; A rollback, then a different inode at the same time and size.
              (replace-page! "release 1" 1700000000.25)
              (check (page-text) => "release 1")
              (replace-page! "release 3" 1700000000.25)
              (check (page-text) => "release 3")
              ;; Rewrite in place, changing only the size.
              (write-page! page "release 3.1" 1700000000.25)
              (check (page-text) => "release 3.1")
              ;; Same size and second, where the filesystem supports it.
              (let (before (time->seconds (file-last-modification-time page)))
                (write-page! page "release 3.2" 1700000000.75)
                (unless (= before (time->seconds (file-last-modification-time page)))
                  (check (page-text) => "release 3.2"))))))))

    (test-case "the caching handler finds new copies within a second, and sees others go at once"
      (call-with-temporary-directory "gerbil-file-test-"
        (lambda (dir)
          (def (in-dir name) (path-expand name dir))
          (def page (in-dir "page.js"))
          (def (fetch)
            (let ((values head body) (apply values (get "/page.js" "Accept-Encoding: br, gzip")))
              [(field head "Content-Encoding") (field head "Vary") (utf8->string body)]))
          (write-bytes! page (string->utf8 "page"))
          (with-mux-server (new-static-mux path: "/page.js" (new-caching-file-handler page))
            (lambda ()
              (check (fetch) => ["identity" #f "page"])
              (write-bytes! (in-dir "page.js.br") (string->utf8 "BR"))
              (thread-sleep! 1.1)
              (check (fetch) => ["br" "Accept-Encoding" "BR"])
              ;; a copy found is looked at on each request
              (delete-file (in-dir "page.js.br"))
              (check (fetch) => ["identity" #f "page"])
              ;; a change to the file looks for all the copies again, at once
              (write-bytes! page (string->utf8 "page 2"))
              (write-bytes! (in-dir "page.js.gz") (string->utf8 "GZ"))
              (check (fetch) => ["gzip" "Accept-Encoding" "GZ"]))))))

    (test-case "a refused coding is not sent, from a copy or compressed"
      (with-site
       (lambda ()
        (let ((values head body) (apply values (get "/big.js" "Accept-Encoding: gzip;q=0")))
          (check (field head "Content-Encoding") => "identity")
          (check (field head "Vary") => "Accept-Encoding")
          (check (count-fields head "Vary") => 1)
          (check body => big))
        (for-each
          (lambda (path)
            (let ((values head body) (apply values (get path "Accept-Encoding: gzip;q=0")))
              (check (field head "Content-Encoding") => "identity")
              (check (field head "Vary") => "Accept-Encoding")
              (check body => (if (equal? path "/big.txt") big medium))))
          ["/medium.txt" "/big.txt"]))))

    (test-case "the highest quality wins, not the server's order"
      (with-site
       (lambda ()
        (check (utf8->string (cadr (get "/app.js" "Accept-Encoding: br;q=0.1, gzip;q=1"))) => "GZ")
        (check (utf8->string (cadr (get "/app.js" "Accept-Encoding: gzip;q=0.5, zstd;q=0.501"))) => "ZST")
        (check (utf8->string (cadr (get "/app.js" "Accept-Encoding: gzip;q=0.5, identity"))) => "app"))))

    (test-case "repeated Accept-Encoding fields are combined"
      (with-site
       (lambda ()
        (check (utf8->string (cadr (get "/app.js" "Accept-Encoding: gzip,,br"))) => "BR")
        (check (utf8->string (cadr (get "/app.js" "Accept-Encoding: deflate" "Accept-Encoding: gzip"))) => "GZ")
        (check (utf8->string (cadr (get "/app.js" "Accept-Encoding: *" "Accept-Encoding: br;q=0"))) => "ZST"))))

    (test-case "compression as the body is sent follows the same rules"
      (with-site
       (lambda ()
        ;; medium.txt goes through write!, big.txt through begin!
        (for-each
          (lambda (path)
            (let (content (if (equal? path "/big.txt") big medium))
              (def (coding-of . fields)
                (let* (((values head body) (apply values (apply get path fields)))
                       (coding (field head "Content-Encoding")))
                  (check (count-fields head "Content-Encoding") => 1)
                  (check (count-fields head "Vary") => 1)
                  (check (field head "Vary") => "Accept-Encoding")
                  (check (if (equal? coding "identity") body (uncompress body))
                         => content)
                  coding))
              (check (coding-of "Accept-Encoding: gzip, deflate") => "gzip")
              (check (coding-of "Accept-Encoding: gzip;q=0.5, deflate") => "deflate")
              (check (coding-of "Accept-Encoding: deflate" "Accept-Encoding: gzip") => "gzip")
              (check (coding-of "Accept-Encoding: gzip;q=0, *") => "deflate")
              (check (coding-of "Accept-Encoding: *;q=0") => "identity")
              (check (coding-of "Accept-Encoding: gzip;q=2") => "identity")
              (check (coding-of "Accept-Encoding: br") => "identity")
              (check (coding-of) => "identity")))
          ["/medium.txt" "/big.txt"]))))))
