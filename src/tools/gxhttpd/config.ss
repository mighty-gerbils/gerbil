;;; -*- Gerbil -*-
;;; © vyzo
(import :std/error
        :std/format
        :std/hash/misc
        :std/io
        :std/net/http/server/mux/dynamic
        :std/serde/deserialize
        :std/serde/interface)
(export (struct-out Config)
        do-config
        get-httpd-config
        set-httpd-config!)

(def default-httpd-backlog 128)
(def default-httpd-response-buffer 65536)

;; Keep persisted settings data-only. Each worker creates its own sink on start.
(defclass Config
  ((mux             : DynamicConfig := (DynamicConfig enable-servlets: #t))
   (listen          : List          := ["inet4:127.0.0.1:8080"])
   (log-dir         : :string       := (path-expand "httpd/log" (gerbil-path)))
   (reuse-port      : :boolean      := #f)
   (backlog         :~ (? (or not nonnegative-fixnum?)) := default-httpd-backlog)
   (response-buffer :~ (? (or not (and fixnum? fxpositive?))) := default-httpd-response-buffer)))

(defobject-untaint Config)

(def (httpd-config-path opt)
  (or (hash-get opt 'config) (path-expand "httpd/config" (gerbil-path))))

(def (get-httpd-config opt)
  => Config
  (let (path (httpd-config-path opt))
    (if (or (hash-get opt 'set) (not (file-exists? path)))
      (Config)
      (using (cfg (call-with-buffered-reader [path: path] read-object) : Config)
        ;; The object reader leaves fields absent from an older config at #f.
        (unless cfg.backlog (set! cfg.backlog default-httpd-backlog))
        (unless cfg.response-buffer (set! cfg.response-buffer default-httpd-response-buffer))
        cfg))))

;; Servlets are on in the default configuration; --disable-servlets turns
;; them off.
(def (set-httpd-config! opt (cfg : Config))
  => Config
  (let-hash opt
    (when (and .?enable-servlets .?disable-servlets)
      (raise-bad-argument gxhttpd "either --enable-servlets or --disable-servlets"
                          "--enable-servlets --disable-servlets"))
    (when .?root (set! cfg.mux.root .root))
    (when .?listen (set! cfg.listen .listen))
    (when .?backlog (set! cfg.backlog .backlog))
    (when .?response-buffer (set! cfg.response-buffer .response-buffer))
    (when .?handlers (set! cfg.mux.handlers .handlers))
    (when .?enable-servlets (set! cfg.mux.enable-servlets #t))
    (when .?disable-servlets (set! cfg.mux.enable-servlets #f))
    (when .?log-dir (set! cfg.log-dir .log-dir))
    (when .?reuse-port (set! cfg.reuse-port #t)))
  cfg)

(def (do-config opt)
  (let ((cfg (set-httpd-config! opt (get-httpd-config opt)))
        (path (path-expand (httpd-config-path opt))))
    (def (write-config writer)
      (using (writer : BufferedWriter)
        (pretty-object writer cfg)
        (writer.write-newline)))
    (if (hash-get opt 'print)
      (call-with-buffered-writer (current-output-port) write-config)
      (begin
        (create-directory* (path-directory path))
        (call-with-buffered-writer path write-config)))))
