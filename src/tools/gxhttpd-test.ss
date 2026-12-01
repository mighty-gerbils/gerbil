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
        :std/sync/barrier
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
        (request-close req)))
    (test-case "SMP concurrent dynamic-mux cache and servlet burst"
      (let* ((vm-cores (##current-vm-processor-count))
             (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                            (let ((v (and s (string->number s))))
                              (if (and (fixnum? v) (fx> v 0)) v 0))))
             (cores (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
             (nworkers (fx* 2 cores))
             (expected-index (read-file-string (path-expand "content/index.html" test-directory)))
             (bar (make-barrier (fx+ nworkers 1)))
             (workers
              (let mk ((i 0) (acc []))
                (if (fx< i nworkers)
                  (mk (fx+ i 1)
                      (cons
                       (spawn/name `(gxhttpd-smp-cli ,i)
                         (lambda ()
                           (barrier-post! bar)
                           (barrier-wait! bar)
                           (let lp ((k 0))
                             (when (fx< k 6)
                               (case (fxmodulo (fx+ i k) 4)
                                 ((0)
                                  (let (req (http-get "http://127.0.0.1:8080/"))
                                    (unless (and (= (request-status req) 200)
                                                 (equal? (request-text req) expected-index))
                                      (error "unexpected / response" (request-status req)))))
                                 ((1)
                                  (let (req (http-get "http://127.0.0.1:8080/handler"))
                                    (unless (= (request-status req) 200)
                                      (error "unexpected /handler response" (request-status req)))
                                    (request-close req)))
                                 ((2)
                                  (let (req (http-get "http://127.0.0.1:8080/servlets/hello.ss"))
                                    (unless (= (request-status req) 200)
                                      (error "unexpected servlet response" (request-status req)))
                                    (request-close req)))
                                 (else
                                  (let (req (http-get (string-append "http://127.0.0.1:8080/missing-" (number->string i) "-" (number->string k))))
                                    (unless (= (request-status req) 404)
                                      (error "unexpected 404 response" (request-status req)))
                                    (request-close req))))
                               (lp (fx+ k 1))))
                           'ok))
                       acc))
                  acc))))
        (barrier-post! bar)
        (barrier-wait! bar)
        (for-each (lambda (th) (check (thread-join! th 15.0) => 'ok)) workers)))))
