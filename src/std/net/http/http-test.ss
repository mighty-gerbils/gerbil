;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; http unit test
(import :std/test
        (only-in :std/error contract-violation-error? io-error? io-closed-error?)
        :std/io
        :std/log
        (only-in ./common/ioutil read-headers! write-headers!)
        ./server
        (prefix-in ./client client.))
(export http-test test-setup! test-cleanup!)

(def log-dir
  (make-temporary-file-name "log."))

(def assets-dir (path-expand "assets" log-dir))
(def test-file-path (path-expand "resource.txt" log-dir))
(def private-dir (path-expand "assets-private" log-dir))

;; the same directory as path, relative to the current directory
(def (relative-path path)
  (let (up (filter (lambda (name) (not (string-empty? name)))
                   (string-split (current-directory) #\/)))
    (string-append "." (apply string-append (map (lambda (_) "/..") up)) path)))

(def server
  (delay
    (new-http-server
     (ServerConfig
      mux: (new-static-mux
            file: "/assets" (path-expand "file.txt" assets-dir)
            dir: "/assets" assets-dir
            dir: "/relative" (relative-path assets-dir)
            dir: "/home" "~/site"
            path: "/simple" (new-closure-handler simple-handler)
            path: "/chunked" (new-closure-handler chunked-handler)
            path: "/echo" (new-closure-handler echo-handler)
            path: "/headers" (new-closure-handler headers-handler)
            path: "/cached-file" (new-caching-file-handler test-file-path)
            path: "/plain-file" (new-file-handler test-file-path)
            path: "/credentials" (new-closure-handler credentials-handler)
            path: "/redirect-here" (new-closure-handler (redirect-handler "/credentials"))
            path: "/redirect-away" (new-closure-handler (redirect-handler (string-append other-origin "/credentials")))
            path: "/redirect-headers" (new-closure-handler (redirect-handler (string-append other-origin "/headers")))
            path: "/redirect-back" (new-closure-handler (redirect-handler (string-append other-origin "/redirect-home")))
            path: "/redirect-home" (new-closure-handler (redirect-handler (string-append server-url "/credentials")))
            path: "/method" (new-closure-handler method-handler)
            path: "/see-other" (new-closure-handler (status-handler See-Other "/method"))
            path: "/permanent" (new-closure-handler (status-handler Permanent-Redirect "/method"))
            path: "/form" (new-closure-handler form-handler)
            path: "/form-by-way" (new-closure-handler form-by-way-handler)
            path: "/way" (new-closure-handler (status-handler Found "/form-by-way"))
            path: "/around" (new-closure-handler (status-handler Permanent-Redirect "/around"))
            file: "/index" "index.html"
            dir: "/assets" "assets")
      log: (new-log-rotate-sink
            (LogRotateOpt
             name: "/net/httpd"
             level: INFO
             file: "request.log"
             dir: log-dir))
      listen: [server-listen-address]))))

(def (test-setup!)
  (create-directory log-dir)
  (create-directory assets-dir)
  (call-with-output-file (path-expand "file.txt" assets-dir)
    (cut display "file" <>))
  (call-with-output-file (path-expand "index.html" assets-dir)
    (cut display "directory" <>))
  (for-each create-directory
            [(path-expand "sub" assets-dir)
             private-dir
             (path-expand "site" private-dir)])
  (for-each (lambda (file) (call-with-output-file file (cut display "page" <>)))
            [(path-expand "sub/index.html" assets-dir)
             (path-expand "site/page.txt" private-dir)])
  (call-with-output-file (path-expand "private.txt" private-dir)
    (cut display "private" <>))
  (create-symbolic-link private-dir (path-expand "link" assets-dir))
  (using (server (force server) : Server)
    (server.start!)))

(def (test-cleanup!)
  (using (server (force server) : Server)
    (server.stop!))
  (delete-file-or-directory log-dir #t))

(def server-address
  "127.0.0.1:20001")
(def server-listen-address
  (string-append "inet4:" server-address))
(def server-url
  (string-append "http://" server-address))

;; the same server under another name
(def other-origin
  "http://localhost:20001")

(def greeting
  "hello there!")

(def (headers-handler (req :- Request) (res :- ResponseHandler))
  (res.write! OK '(("Content-Type" . "text/plain"))
              (string->utf8
               (apply string-append
                 (map (lambda (h) (string-append (string-downcase (car h)) ": " (cdr h) "\n"))
                      req.headers)))))

(def (simple-handler (req :- Request) (res :- ResponseHandler))
  (res.write! OK '(("Content-Type" . "text/plain"))
              (string->utf8 greeting)))

;; the names of the headers given by the test that arrived
(def (credentials-handler (req :- Request) (res :- ResponseHandler))
  (def names (map (lambda (h) (string-downcase (car h))) req.headers))
  (res.write! OK '(("Content-Type" . "text/plain"))
              (string->utf8
               (string-join (filter (cut member <> names) '("authorization" "cookie" "proxy-authorization" "x-other"))
                            #\space))))

(def ((redirect-handler location) (req :- Request) (res :- ResponseHandler))
  (res.write! Temporary-Redirect [["Location" . location]] '#u8()))

;; the method, the body, and whether something says what the body is
(def (method-handler (req :- Request) (res :- ResponseHandler))
  (let (body (utf8->string (read-all-from-reader req.body)))
    (res.write! OK '(("Content-Type" . "text/plain"))
                (string->utf8
                 (string-append req.method " " body
                                (if (assoc "Content-Type" req.headers string-ci=?) " typed" ""))))))

(def ((status-handler status location) (req :- Request) (res :- ResponseHandler))
  (res.write! status [["Location" . location]] '#u8()))

;; sends whoever posts to it back to itself
(def (form-handler (req :- Request) (res :- ResponseHandler))
  (if (equal? req.method "POST")
    (res.write! See-Other [["Location" . "/form"]] '#u8())
    (res.write! OK [] (string->utf8 "sent"))))

;; the same through another address
(def (form-by-way-handler (req :- Request) (res :- ResponseHandler))
  (if (equal? req.method "POST")
    (res.write! See-Other [["Location" . "/way"]] '#u8())
    (res.write! OK [] (string->utf8 "sent"))))

(def (chunked-handler (req :- Request) (res :- ResponseHandler))
  (using (writer (res.begin! OK'(("Content-Type" . "text/plain")))
                 : BufferedWriter)
    (writer.write-string-utf8 "hello ")
    (writer.write-string-utf8 "there!")
    (writer.close)))

(def (echo-handler (req :- Request) (res :- ResponseHandler))
  (using (writer (res.begin! OK '(("Content-Type" . "application/octet-stream")))
                 : Writer)
    (io-copy! req.body writer)
    (writer.close)))

(def http-test
  (test-suite "http server and client"
    (test-case "header output validates all fields before writing and preserves duplicates"
      (let* ((port (open-output-u8vector))
             (writer (open-buffered-writer port))
             (headers '(("Set-Cookie" . "a=1") ("Set-Cookie" . "b=2"))))
        (try
         (check-exception
          (write-headers! writer '(("X-First" . "ok") ("X-Second" . 42)))
          contract-violation-error?)
         (BufferedWriter-flush writer)
         (check (get-output-u8vector port) => #u8())
         (write-headers! writer headers)
         (BufferedWriter-write-string-utf8 writer "\r\n")
         (BufferedWriter-flush writer)
         (let (reader (open-buffered-reader (get-output-u8vector port)))
           (try
            (check (read-headers! reader (box 1024)) => headers)
            (finally (BufferedReader-close reader))))
         (finally (BufferedWriter-close writer)))))

    (test-case "file and directory rules preserve first-match order"
      (def (check-route path expected)
        (let (req (client.http-get (string-append server-url path)))
          (try
           (check (client.Request-status req) => 200)
           (check (client.Request-content req) => (string->utf8 expected))
           (finally (client.Request-close req)))))
      (check-route "/assets" "file")
      (check-route "/assets/" "directory"))

    (test-case "a directory rule serves only what is below its directory"
      (def (get path)
        (let (req (client.http-get (string-append server-url path)))
          (try
           (let (status (client.Request-status req))
             (if (= status 200)
               (utf8->string (client.Request-content req))
               status))
           (catch (e) 'failed)
           (finally (client.Request-close req)))))
      (def (get* paths)
        (map (lambda (path) [path (get path)]) paths))
      (def home (getenv "HOME"))
      ;; removed below: the recursive delete of the cleanup would expand its name
      (def tilde-file (string-append assets-dir "/~page.txt"))
      (call-with-output-file tilde-file (cut display "page" <>))
      (setenv "HOME" private-dir)
      (try
       (let (paths
             ["/assets/~/private.txt"
              "/assets/~root/"
              "/assets/~~/bin/gxi"
              "/assets/%7e/private.txt"
              "/assets/../assets-private/private.txt"
              "/assets/sub/../../assets-private/private.txt"
              "/assets/sub/.."
              "/assets/%2e%2e/assets-private/private.txt"
              "/assets/..\\assets-private\\private.txt"
              (string-append "/assets/" private-dir "/private.txt")
              "/assets/missing.txt"
              "/assets/missing/file.txt"
              "/assets/file.txt/"
              "/relative/~/private.txt"
              "/home/../private.txt"])
         (check (get* paths) => (map (lambda (path) [path 404]) paths)))
       (let (expected
             '(("/assets/file.txt" "file")
               ("/assets//file.txt" "file")
               ("/assets/./file.txt" "file")
               ("/assets/sub" "page")
               ("/assets/sub/" "page")
               ("/assets/~page.txt" "page")
               ;; a link that the administrator made
               ("/assets/link/private.txt" "private")
               ("/assets/link" 403)
               ("/relative/file.txt" "file")
               ("/home/page.txt" "page")))
         (check (get* (map car expected)) => expected))
       (finally
        (setenv "HOME" home)
        (delete-file tilde-file))))

    (test-case "basic handlers"
      (let (req (client.http-get (string-append server-url "/")))
        (check (client.Request-status req) => 404)
        (client.Request-close req))

      (let (req (client.http-get (string-append server-url "/simple")))
        (check (client.Request-status req) => 200)
        (check (client.Request-content req) => (string->utf8 greeting))
        (client.Request-close req))

      (let (req (client.http-get (string-append server-url "/chunked")))
        (check (client.Request-status req) => 200)
        (check (client.Request-content req) => (string->utf8 greeting))
        (client.Request-close req)))

    (test-case "file handlers honor deletion and replacement by a directory"
      (def (check-file-responses status)
        (for-each
         (lambda (route)
           (let (req (client.http-get (string-append server-url route)))
             (unwind-protect!
               (begin
                 (check (client.Request-status req) => status)
                 (when (= status 200)
                   (check (client.Request-content req) => (string->utf8 greeting))))
               (client.Request-close req))))
         '("/cached-file" "/plain-file")))
      (write-file-string test-file-path greeting)
      (check-file-responses 200)
      (delete-file test-file-path)
      (check-file-responses 404)
      (create-directory test-file-path)
      (check-file-responses 403))

    (test-case "a caller's header replaces the client's own"
      (def (sent headers)
        (let (req (client.http-get (string-append server-url "/headers") headers: headers))
          (string-split (utf8->string (client.Request-content req)) #\newline)))
      (def (about name lines)
        (filter (lambda (line) (string-prefix? (string-append name ": ") line)) lines))
      (let (lines (sent '(("User-Agent" . "test/1") ("accept" . "text/plain") ("X-Two" . "1") ("X-Two" . "2"))))
        (check (about "user-agent" lines) => ["user-agent: test/1"])
        (check (about "accept" lines) => ["accept: text/plain"])
        (check (about "connection" lines) => ["connection: close"])
        (check (about "x-two" lines) => ["x-two: 1" "x-two: 2"]))
      (check (about "accept" (sent [])) => ["accept: */*"])
      (check (about "host" (sent '(("host" . "www.example.net")))) => ["host: www.example.net"])
      (check (length (about "host" (sent []))) => 1)
      ;; it isn't the name of where a redirect leads
      (let (req (client.http-get (string-append server-url "/redirect-headers") headers: '(("Host" . "www.example.net"))))
        (check (about "host" (string-split (utf8->string (client.Request-content req)) #\newline))
               => [(string-append "host: " (substring other-origin 7 (string-length other-origin)))])))

    (test-case "Expect 100-continue returns the fixed-length final response"
      (let (req (client.http-post (string-append server-url "/simple")
                                  headers: '(("Expect" . "100-continue"))
                                  body: (string->utf8 greeting)))
        (try
         (check (client.Request-status req) => 200)
         (check (aget "Content-Length" (client.Request-headers req))
                => (number->string (u8vector-length (string->utf8 greeting))))
         (check (aget "Content-Type" (client.Request-headers req)) => "text/plain")
         (check (client.Request-content req) => (string->utf8 greeting))
         (finally (client.Request-close req)))))

    (test-case "Expect 100-continue returns the chunked final echo"
      (let (req (client.http-post (string-append server-url "/echo")
                                  headers: '(("Expect" . "100-continue"))
                                  body: (string->utf8 greeting)))
        (try
         (check (client.Request-status req) => 200)
         (check (aget "Transfer-Encoding" (client.Request-headers req)) => "chunked")
         (check (aget "Content-Type" (client.Request-headers req)) => "application/octet-stream")
         (check (client.Request-content req) => (string->utf8 greeting))
         (finally (client.Request-close req)))))

    (test-case "a redirect takes credentials only to the same origin"
      (def (arrived path (origin server-url))
        (let (req (client.http-get (string-append origin path)
                                   headers: '(("Authorization" . "token secret")
                                              ("cookie" . "id=secret")
                                              ("Proxy-Authorization" . "Basic secret")
                                              ("X-Other" . "1"))))
          (check (client.Request-status req) => 200)
          (utf8->string (client.Request-content req))))
      (check (arrived "/redirect-here") => "authorization cookie proxy-authorization x-other")
      ;; The first request resolves the DNS address. The absolute redirect
      ;; names the same host with a fresh address and an empty resolver cache.
      (check (arrived "/redirect-away" other-origin)
             => "authorization cookie proxy-authorization x-other")
      (check (arrived "/redirect-away" "http://LOCALHOST:20001")
             => "authorization cookie proxy-authorization x-other")
      (check (arrived "/redirect-away") => "x-other")
      ;; what was left out stays out
      (check (arrived "/redirect-back") => "x-other"))

    (test-case "a redirect keeps the method and body, except after 303"
      (def (answer request path . args)
        (let (req (apply request (string-append server-url path) args))
          (check (client.Request-status req) => 200)
          (utf8->string (client.Request-content req))))
      (def (post path)
        (answer client.http-post path
                headers: '(("content-type" . "text/plain"))
                body: (string->utf8 "body")))
      (check (post "/method") => "POST body typed")
      (check (post "/permanent") => "POST body typed")
      (check (post "/see-other") => "GET ")
      ;; the body goes with every 303
      (check (answer client.http-get "/see-other"
                     headers: '(("Content-Type" . "text/plain"))
                     body: (string->utf8 "body"))
             => "GET ")
      ;; back to the same address, but not around in a circle
      (check (post "/form") => "sent")
      (check (post "/form-by-way") => "sent")
      (check-exception (post "/around") io-error?))

    (test-case "a redirect closes the connection that it came on"
      (def socks [])
      (def (state sock)
        (try
         (StreamSocket-recv sock (make-u8vector 1))
         'open
         (catch (io-closed-error? e) 'closed)))
      ;; the one before must be closed when the next one is opened, not later
      (def (connect address)
        (unless (null? socks)
          (check (state (car socks)) => 'closed))
        (let (sock (tcp-connect address))
          (set! socks (cons sock socks))
          sock))
      (let (req (parameterize ((client.http-connect connect))
                  (client.http-get (string-append server-url "/redirect-here")
                                   headers: '(("X-Other" . "here")))))
        (check (length socks) => 2)
        ;; the last one is the caller's
        (check (client.Request-status req) => 200)
        (check (utf8->string (client.Request-content req)) => "x-other")
        (check (state (car socks)) => 'closed)))

    (test-case "echo handler"
      ;; small text body
      (let (req (client.http-post (string-append server-url "/echo")
                                  body: (string->utf8 greeting)))
        (check (client.Request-status req) => 200)
        (check (client.Request-content req) => (string->utf8 greeting))
        (client.Request-close req))

      ;; large data blob (bigger than server buffer)
      (let* ((data (random-u8vector (expt 2 20)))
             (req (client.http-post (string-append server-url "/echo")
                                    body: data)))
        (check (client.Request-status req) => 200)
        (check (client.Request-content req) => data)
        (client.Request-close req)))))
