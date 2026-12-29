;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import (only-in :gerbil/runtime/thread spawn-thread)
        :std/io
        :std/io/tempfile
        :std/log
        :std/net/address
        (prefix-in :std/net/http/client client.)
        :std/net/http/server
        :std/net/url
        :std/sync/channel
        :std/sync/completion
        :std/sync/threads
        :std/time/time
        :std/test
        ./dynamic)
(export dynamic-mux-test)

(def servlet-source #<<GERBIL
(import :std/net/http/server :std/net/http/server/mux/dynamic)
(export handler-init! request-handler)
(def (handler-init! (cfg : DynamicConfig)) (cfg.app))
(def (request-handler) (new-closure-handler void))
GERBIL
)

(def (with-servlet proc)
  (call-with-temporary-directory "dynamic-mux-"
    (lambda (dir)
      (let (file (path-expand "servlet.ss" dir))
        (write-file-string file servlet-source)
        (proc dir file)))))

(def (resolve (mux : ServerMux) path)
  (using (body (open-buffered-reader #u8()) : BufferedReader)
    (unwind-protect!
      (mux.request-handler
       (Request (URL (string-append "http://localhost" path)) "HTTP/1.1" "GET" []
                body (InetAddress localhost4 0) (Logger (stderr-log-sink)) path
                (InetAddress localhost4 0)))
      (body.close))))

;; a server of the dynamic mux of dir, for the time of exercise, which gets
;; the server's URL
(def (with-dynamic-server dir exercise)
  (let* ((log (stderr-log-sink))
         (server
          (new-http-server
           (ServerConfig
            mux: (new-dynamic-mux (DynamicConfig root: dir))
            log: log
            listen: ["inet4:127.0.0.1:20032"]))))
    (LogSink-set-level! log ERROR)
    (using (server : Server)
      (server.start!)
      (try
       (exercise "http://127.0.0.1:20032")
       (finally (server.stop!))))))

;; the status, Location and content of a GET of url
(def (get url follow?)
  (let (req (client.http-get url follow-redirects: follow?))
    (try
     [(client.Request-status req)
      (aget "Location" (client.Request-headers req))
      (utf8->string (client.Request-content req))]
     (finally (client.Request-close req)))))

(def dynamic-mux-test
  (test-suite "dynamic HTTP mux"
    (test-case "longest configured mount, including the root"
      (with-servlet
       (lambda (dir file)
         (let* ((mux (new-dynamic-mux
                      (DynamicConfig root: dir app: void
                                     handlers: [(cons "/" file) (cons "/app" file)])))
                (root (resolve mux "/"))
                (app (resolve mux "/app")))
           (check (eq? root app) => #f)
           (check (eq? root Not-Found-handler) => #f)
           (check (eq? (resolve mux "/app/articles/one") app) => #t)
           (check (eq? (resolve mux "/apple") root) => #t)
           (check (eq? (resolve mux "/other/path") root) => #t)
           (check (eq? (resolve (new-dynamic-mux (DynamicConfig root: dir)) "/other")
                       Not-Found-handler)
                  => #t)))))
    (test-case "concurrent first requests initialize and publish one servlet handler"
      (with-servlet
       (lambda (dir file)
         (let* ((entered (make-channel))
                (release (make-completion))
                (init! (lambda ()
                         (channel-put entered #t)
                         (completion-wait! release)))
                (mux (new-dynamic-mux (DynamicConfig root: dir enable-servlets: #t app: init!)))
                (lookup (lambda () (resolve mux "/servlet.ss")))
                (first (spawn-thread lookup)))
           (unwind-protect!
             (begin
               (check (channel-get entered 5) => #t)
               (let (second (spawn-thread lookup))
                 ;; Both lookups are in flight before the first initializer returns.
                 (let wait ((deadline (+ (current-time-seconds) 5)))
                   (unless (or (thread-state-waiting? (thread-state second))
                               (>= (current-time-seconds) deadline))
                     (thread-yield!)
                     (wait deadline)))
                 (check (thread-state-waiting? (thread-state second)) => #t)
                 (completion-post! release #t)
                 (check (eq? (thread-join!/error first 5) (thread-join!/error second 5)) => #t)
                 (check (channel-try-get entered) => #f)))
             (completion-try-post! release #t))))))

    (test-case "a directory without a trailing slash redirects to the path with one"
      (call-with-temporary-directory "dynamic-mux-"
        (lambda (dir)
          (create-directory* (path-expand "v1/docs" dir))
          (create-directory* (path-expand "v1/a:b" dir))
          (write-file-string (path-expand "index.html" dir) "root")
          (write-file-string (path-expand "v1/index.html" dir) "v1")
          (write-file-string (path-expand "v1/docs/index.html" dir) "docs")
          (write-file-string (path-expand "v1/app.js" dir) "app")
          (with-dynamic-server dir
            (lambda (url)
              ;; the Location is relative, so it holds under any prefix
              (check (get (string-append url "/v1") #f) => [301 "v1/" ""])
              (check (get (string-append url "/v1/docs") #f) => [301 "docs/" ""])
              (check (get (string-append url "/v1/docs?lang=en") #f)
                     => [301 "docs/?lang=en" ""])
              (check (get (string-append url "/v1/docs?lang=fr&v=%2F") #f)
                     => [301 "docs/?lang=fr&v=%2F" ""])
              (check (get (string-append url "/v1/a:b") #f) => [301 "./a:b/" ""])
              (check (get (string-append url "/v1") #t) => [200 #f "v1"])
              (check (get (string-append url "/v1/docs") #t) => [200 #f "docs"])
              (check (get (string-append url "/v1/") #f) => [200 #f "v1"])
              (check (get (string-append url "/") #f) => [200 #f "root"])
              (check (get (string-append url "/v1/app.js") #f) => [200 #f "app"])
              (check (get (string-append url "/v1/none") #f) => [404 #f ""]))))))))
