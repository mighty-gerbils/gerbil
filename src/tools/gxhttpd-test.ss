(import :std/test
        :std/error
        :std/source
        :std/misc/process
        :std/misc/ports
        (only-in :std/io tcp-connect Socket-close)
        (only-in :std/net/address InetAddress localhost4)
        (only-in :std/os/error OSError-errno ECONNREFUSED)
        :std/os/signal
        (only-in :std/os/socket SocketConnectError?)
        (only-in :std/time/timeout timeout->deadline timeout->abs-timeout)
        :std/net/request)
(export gxhttpd-server-test test-setup! test-cleanup!)

(def httpd-process #f)
(def current-gerbil-path #f)

(def test-directory
  (let (this-directory (this-source-directory))
    (path-expand "gxhttpd-test" this-directory)))

(def (test-setup!)
  (set! current-gerbil-path (getenv "GERBIL_PATH" #f))
  (setenv "GERBIL_PATH")
  (invoke "gerbil" ["build"] directory: test-directory)
  (invoke "gerbil" ["httpd" "config"
                    "--root" "content"
                    "--listen" (object->string '("inet4:127.0.0.1:8080"))
                    "--handlers" (object->string '(("/handler" . :test/site/handler)))
                    "--enable-servlets"]
          directory: test-directory)
  (set! httpd-process
    (open-process [path: "gerbil" arguments: ["httpd" "server"]
                         directory: test-directory]))
  (with-catch
    (lambda (exn)
      (ignore-errors (test-cleanup!))
      (raise exn))
    wait-httpd-ready!))

(def (wait-httpd-ready!)
  (let* ((address (InetAddress localhost4 8080))
         (deadline (timeout->deadline 60)))
    (let loop ()
      (with-catch
        (lambda (exn)
          (if (and (SocketConnectError? exn)
                   (= (OSError-errno exn) ECONNREFUSED)
                   (< (##current-time-point) (timeout->abs-timeout deadline)))
            (begin
              (thread-sleep! 0.1)
              (loop))
            (raise exn)))
        (lambda ()
          (Socket-close (tcp-connect address deadline)))))))

(def (test-cleanup!)
  (when httpd-process
    (ignore-errors (kill (process-pid httpd-process) SIGTERM))
    (process-status httpd-process)
    (thread-sleep! 1))
  (let (test-directory-dot-gerbil (path-expand ".gerbil" test-directory))
    (when (file-exists? test-directory-dot-gerbil)
      (delete-file-or-directory test-directory-dot-gerbil #t)))
  (when current-gerbil-path
    (setenv "GERBIL_PATH" current-gerbil-path)))

(def gxhttpd-server-test
  (test-suite "httpd"
    (test-case "/"
      (let (req (http-get "http://127.0.0.1:8080/"))
        (check (request-status req) => 200)
        (check (request-text req) => (read-file-string (path-expand "content/index.html" test-directory)))))
    (test-case "/index.html"
      (let (req (http-get "http://127.0.0.1:8080/index.html"))
        (check (request-status req) => 200)
        (check (request-text req) => (read-file-string (path-expand "content/index.html" test-directory)))))
    (test-case "/handler"
      (let (req (http-get "http://127.0.0.1:8080/handler"))
        (check (request-status req) => 200)
        (check (request-text req) => "hello! I am a dynamic handler and my state is initialized\n")))
    (test-case "/servlets/hello.ss"
      (let (req (http-get "http://127.0.0.1:8080/servlets/hello.ss"))
        (check (request-status req) => 200)
        (check (request-text req) => "hello! I am a servlet and my state is initialized\n")))
    (test-case "/does-not-exist"
      (let (req (http-get "http://127.0.0.1:8080/does-not-exist"))
        (check (request-status req) => 404)
        (request-close req)))))
