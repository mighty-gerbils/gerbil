;;; -*- Gerbil -*-
;;; © vyzo
;;; Files, handler modules and interpreted servlets for the embedded HTTP server.
(import :gerbil/expander
        :std/dynamic
        :std/error
        :std/iter
        :std/net/http/server
        :std/serde/deserialize
        :std/serde/interface)
(export (struct-out DynamicConfig)
        new-dynamic-mux)

(defclass DynamicConfig
  ((root            : :string := (current-directory))
   (handlers        : List    := [])
   (enable-servlets : :boolean := #f)
   (cache-ttl       : :real   := 120.)
   (cache-max-size  : :fixnum := 16384)
   (app             : :t      := #f)))

(defobject-untaint DynamicConfig)

;; Initializes configured modules once. Servlet factories receive this mux's
;; configuration even when called on a different HTTP server thread.
(def (new-dynamic-mux (cfg : DynamicConfig))
  => ServerMux
  (when cfg.enable-servlets (gerbil-load-expander!))
  (ServerMux (make-dynamic-mux cfg)))

(defstruct dynamic-mux ((cfg :- DynamicConfig)
                        (root :- :string)
                        (handlers :- HashTable)
                        (servlets :- HashTable)
                        (mx :- :mutex)
                        (cache :- HashTable)
                        (cache-ttl :- :real)
                        (cache-max-size :- :fixnum))
  constructor: :init! final: #t)

(defstruct cache-entry ((handler :- RequestHandler)
                        (expire :- :flonum)
                        (preserve? :- :procedure))
  final: #t)

(defmethod {:init! dynamic-mux}
  (lambda (self (cfg : DynamicConfig))
    (set! self.cfg cfg)
    (set! self.root (path-expand cfg.root))
    (set! self.cache (make-hash-table-string))
    (set! self.cache-ttl (inexact cfg.cache-ttl))
    (set! self.cache-max-size cfg.cache-max-size)
    (set! self.handlers (make-hash-table-string))
    (when cfg.enable-servlets
      (set! self.servlets (make-hash-table-string))
      (set! self.mx (make-mutex 'mux-loader)))
    (for ([path . handler-module] cfg.handlers)
      (hash-put! self.handlers path
        (if (core-library-module-path? handler-module)
          (load-compiled-handler handler-module cfg)
          (load-source-handler handler-module cfg #f))))))

;; Compiled mounts use the module's conventional runtime entry points.
;; Resolve the required factory first so a load error can never be mistaken
;; for an absent optional initializer.
(def (load-compiled-handler (id : :symbol) (cfg : DynamicConfig))
  => RequestHandler
  (let* ((name (symbol->string id))
         (path (substring name 1 (string-length name)))
         (factory (dynamic-ref path 'request-handler))
         (init! (try (dynamic-ref path 'handler-init!)
                     (catch (unbound-global-exception? _) #f))))
    (when init! ((: init! :procedure) cfg))
    (: ((: factory :procedure)) RequestHandler)))

(def (load-source-handler path (cfg : DynamicConfig) reload?)
  => RequestHandler
  (gerbil-load-expander!)
  (let* ((ctx (import-module path reload? #t))
         (init! (find-runtime-symbol ctx 'handler-init!))
         (factory (find-runtime-symbol ctx 'request-handler)))
    (unless factory
      (raise-bad-argument load-source-handler "module exporting request-handler" path))
    (when init! ((: (eval init!) :procedure) cfg))
    (: ((: (eval factory) :procedure)) RequestHandler)))

(defmethod {request-handler dynamic-mux}
  (lambda (self req)
    ;; flush the cache if it gets too big
    (when (fx> (hash-length self.cache) self.cache-max-size)
      (set! self.cache (make-hash-table-string)))
    (: (cond
        ((hash-get self.cache req.url.path)
         => (lambda (cache-entry)
              (let (now (##current-time-point))
                (cond
                 ((fl< now (&cache-entry-expire cache-entry))
                  (&cache-entry-handler cache-entry))
                 (((&cache-entry-preserve? cache-entry))
                  (set! (&cache-entry-expire cache-entry)
                    (fl+ now self.cache-ttl))
                  (&cache-entry-handler cache-entry))
                 (else
                  {self.__get-handler req.url.path})))))
        (else
         {self.__get-handler req.url.path}))
       RequestHandler))
  interface: ServerMux)

(defmethod {__get-handler dynamic-mux}
  (lambda (self (path :- :string))
    (defrule (not-found-cache-entry expire)
      (cache-entry Not-Found-handler expire (lambda () #f)))

    (defrule (file-cache-entry file-path expire created handler)
      (let (preserve?
            (lambda ()
              (and (file-exists? file-path)
                   (fl< (time->seconds
                         (file-info-last-modification-time
                          (file-info file-path #t)))
                        created))))
        (cache-entry handler expire preserve?)))

    (let* ((now (##current-time-point))
           (expire (+ now self.cache-ttl))
           (entry
            (let (server-path (server-request-path path))
              (cond
               ((not server-path)
                (not-found-cache-entry expire))
               ((find-handler self.handlers server-path)
                => (lambda (handler)
                     (cache-entry handler expire (lambda () #t))))
               (else
                (let (file-path (string-append self.root server-path))
                  (if (file-exists? file-path)
                    (if (and self.servlets (equal? ".ss" (path-extension file-path)))
                      (file-cache-entry file-path expire now
                                        (find-servlet-handler self.servlets self.mx file-path self.cfg))
                      (file-cache-entry file-path expire now
                                        (file-handler file-path path)))
                    (not-found-cache-entry expire))))))))
      (hash-put! self.cache path entry)
      (&cache-entry-handler entry))))

(defstruct servlet ((handler   :- RequestHandler)
                    (path      :- :string)
                    (timestamp :- :flonum))
  final: #t)

(def (find-servlet-handler servlet-tab mx file-path cfg)
  (def (load-servlet! file-path reload?)
    (let* ((load-time (time->seconds (current-time)))
           (handler (load-source-handler file-path cfg reload?))
           (srv (servlet handler file-path load-time)))
      (hash-put! servlet-tab file-path srv)
      srv))

  (do-with-lock mx
    (cond
     ((hash-get servlet-tab file-path)
      => (lambda (srv)
           (using (srv :- servlet)
             (let (modtime
                   (time->seconds
                    (file-info-last-modification-time
                     (file-info file-path #t))))
               (if (> modtime srv.timestamp)
                 (servlet-handler (load-servlet! file-path #t))
                 srv.handler)))))
     (else
      (servlet-handler (load-servlet! file-path #f))))))

;; A directory is served as its index.html when the request path ends in a
;; slash. Without the slash, relative links in the page would resolve against
;; the parent directory, so the request is redirected to the path with one.
(def (file-handler (path         : :string)
                   (request-path : :string))
  => RequestHandler
  (let (info (file-info path #t))
    (cond
     ((not (eq? (file-info-type info) 'directory))
      (new-caching-file-handler path))
     ((not (string-suffix? "/" request-path))
      (directory-redirect-handler request-path))
     (else
      (let (index-html-path (path-expand "index.html" path))
        (if (file-exists? index-html-path)
          (new-caching-file-handler index-html-path)
          Forbidden-handler))))))

;; Redirects to the directory with a trailing slash. The Location is the last
;; component of the request path and a slash, relative to the request, so it
;; stays right behind a proxy that serves the site under another prefix.
(def (directory-redirect-handler (request-path : :string))
  => RequestHandler
  (let* ((slash (string-rindex request-path #\/))
         (name (substring request-path (if slash (fx1+ slash) 0)
                          (string-length request-path)))
         ;; A colon in the first segment would introduce a URI scheme.
         (location (string-append (if (string-index name #\:) "./" "") name "/"))
         (headers [(cons "Location" location)]))
    ;; The mux caches by path. Each request supplies its own query.
    (new-closure-handler
     (lambda ((req : Request) (res : ResponseHandler))
       (let (query req.url.query)
         (res.write! Moved-Permanently
                     (if query
                       [(cons "Location" (string-append location "?" query))]
                       headers)
                     #u8()))))))

(def (find-handler tab server-path)
  (let loop ((path server-path))
    (or (hash-get tab path)
        (and (fx> (string-length path) 1)
             (let (slash (string-rindex path #\/))
               (loop (if (fxzero? slash) "/" (substring path 0 slash))))))))

(def (server-request-path path)
  (let (components (string-split path #\/))
    (let loop ((rest components) (r []))
      (match rest
        ([hd . rest]
         (case hd
           (("" ".") (loop rest r))
           (("..")
            (if (null? r)
              #f                        ; invalid, out of root bounds
              (loop rest (cdr r))))
           (else
            (loop rest (cons hd r)))))
        (else
         (if (null? r)
           "/"
           (string-join (cons "" (reverse r)) "/")))))))

(def (find-runtime-symbol ctx id)
  (cond
   ((find-export-binding ctx id)
    => (lambda (bind)
         (unless (runtime-binding? bind)
           (error "export is not a runtime binding" symbol: id))
         (binding-id bind)))
   (else #f)))

(def (find-export-binding ctx id)
  (cond
   ((find (match <>
            ((? module-export? xport)
            (and (eqv? (module-export-phi xport) 0)
                 (eq? (module-export-name xport) id)))
            (else #f))
          (module-context-export ctx))
    => core-resolve-module-export)
   (else #f)))
