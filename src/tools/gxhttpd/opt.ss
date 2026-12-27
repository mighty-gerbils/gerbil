;;; -*- Gerbil -*-
;;; © vyzo
(import :std/cli/getopt
        :std/error)
(export server-cmd
        config-cmd)

(def config-path
  (option 'config "-c" "--config" help: "configuration file (default $GERBIL_PATH/httpd/config)"))

(def reuse-port
  (flag 'reuse-port "--reuse-port" help: "allow independent workers to listen on this port"))

(def log-dir
  (option 'log-dir "--log-dir" help: "directory for this worker's rotating request log"))

(def (parse-backlog (text : :string))
  => :fixnum
  (let (n (string->number text))
    (if (nonnegative-fixnum? n)
      n
      (raise-bad-argument gxhttpd "nonnegative integer for --backlog" text))))

(def backlog
  (option 'backlog "--backlog" value: parse-backlog
    help: "listen queue length (default 128)"))

(def (parse-response-buffer (text : :string))
  => :fixnum
  (let (n (string->number text))
    (if (and (fixnum? n) (fxpositive? n))
      n
      (raise-bad-argument gxhttpd "positive byte count for --response-buffer" text))))

(def response-buffer
  (option 'response-buffer "--response-buffer" value: parse-response-buffer
    help: "override the configured response buffer size in bytes (initially 65536)"))

(def server-cmd
  (command 'server config-path reuse-port log-dir backlog response-buffer
    help: "run one HTTP worker"))

(def (string->object str)
  (call-with-input-string str read))

(def config-cmd
  (command 'config
    config-path reuse-port log-dir backlog response-buffer
    (flag 'print "-p" "--print" help: "print the configuration")
    (flag 'set "--set" help: "start from the default configuration")
    (option 'root "--root" help: "content root directory")
    (option 'listen "--listen" value: string->object help: "list of HTTP or TLS listen addresses")
    (option 'handlers "--handlers" value: string->object help: "list of (path . module) entries")
    (flag 'enable-servlets "--enable-servlets" help: "interpret .ss servlets in the content root")
    (flag 'disable-servlets "--disable-servlets" help: "serve .ss files in the content root as files")
    help: "edit or print the worker configuration"))
