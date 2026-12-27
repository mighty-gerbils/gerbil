;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import (only-in :std/error Timeout?)
        :std/io
        :std/io/tempfile
        :std/misc/process
        :std/net/http/client
        (only-in :std/os/socket SocketConnectError?)
        :std/os/process
        :std/source
        :std/test)
(export gxhttpd-server-test)

(def fixtures (path-expand "gxhttpd-test" (this-source-directory)))

(def (get-when-ready (worker : Process) url)
  ;; Cold-loading individual .o1 bundles under macOS dyld/AMFI exceeds 10s.
  (let (deadline (+ (##current-time-point) (cond-expand (darwin 30) (else 10))))
    (let retry ()
      (try (http-get url)
           (catch (SocketConnectError? e)
             (when (try (worker.wait timeout: 0) (catch (Timeout? _) #f))
               (error "gxhttpd exited during startup"
                      (utf8->string (read-all-from-reader (worker.stdout)))))
             (when (>= (##current-time-point) deadline) (raise e))
             (thread-sleep! 0.05)
             (retry))))))

(def (check-page (req : Request) status body)
  (let (content (Request-content req))
    (check req.status => status)
    (when body (check (utf8->string content) => body))))

;; Configure a worker of the fixtures with config-args, start it, and call
;; exercise with the worker, the URL of the server and the content root.
(def (with-worker config-args exercise)
  (call-with-temporary-directory "gxhttpd-test-"
    (lambda (dir)
      (def lib (path-expand "lib" dir))
      (def content (path-expand "content" fixtures))
      (def config (path-expand "config" dir))
      (def tool (path-expand "~~bin/gxhttpd"))
      (create-directory lib)
      (invoke (path-expand "~~bin/gxc") ["-d" lib (path-expand "site/handler.ss" fixtures)])
      ;; A compiled mount needs only its runtime bindings, even alongside a servlet.
      (delete-file (path-expand "test/site/handler.ssi" lib))
      (let* ((reservation (open-tcp-server [server-address: "127.0.0.1:0"]))
             (port (socket-info-port-number (tcp-server-socket-info reservation)))
             (endpoint (string-append "127.0.0.1:" (number->string port)))
             (url (string-append "http://" endpoint)))
        (unwind-protect!
          (invoke tool ["config" "-c" config "--root" content
                        "--listen" (object->string [(string-append "inet4:" endpoint)])
                        "--log-dir" (path-expand "logs" dir)
                        "--handlers" "((\"/handler\" . :test/site/handler))"
                        config-args ...])
          (close-port reservation))
        (using (worker (start-process! tool [tool "-G" dir "server" "-c" config]
                                      stderr-to-stdout: #t)
                       : Process)
          (unwind-protect!
            (exercise worker url content)
            (worker.close)))))))

(def gxhttpd-server-test
  (test-suite "standalone gxhttpd"
    (test-case "configured worker serves files, a compiled handler and an interpreted servlet"
      (with-worker ["--enable-servlets"]
        (lambda (worker url content)
          (let (index (read-file-string (path-expand "index.html" content)))
            (check-page (get-when-ready worker (string-append url "/")) 200 index)
            (check-page (http-get (string-append url "/index.html")) 200 index)
            (check-page (http-get (string-append url "/handler"))
                        200 "hello from the initialized handler\n")
            (check-page (http-get (string-append url "/servlets/hello.ss"))
                        200 "hello from the initialized servlet\n")
            (check-page (http-get (string-append url "/does-not-exist")) 404 #f)))))

    (test-case "--disable-servlets serves a servlet's source as a file"
      (with-worker ["--set" "--disable-servlets"]
        (lambda (worker url content)
          (check-page (get-when-ready worker (string-append url "/servlets/hello.ss"))
                      200 (read-file-string (path-expand "servlets/hello.ss" content)))
          (check-page (http-get (string-append url "/handler"))
                      200 "hello from the initialized handler\n"))))))
