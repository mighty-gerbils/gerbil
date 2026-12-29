;;; -*- Gerbil -*-
;;; The loadable tools and their static objects must cover the same modules.
(def all-tool-modules
  `("workspace"
    "env"
    "gxrun"
    "gxensemble/options"
    "gxensemble/common"
    "gxensemble/identity"
    "gxensemble/alias"
    ;; the address book and the capabilities are SQLite databases
    ,@(if config-enable-sqlite
        '("gxensemble/agent"
          "gxensemble/cap"
          "gxensemble/addr"
          "gxensemble/console"
          "gxensemble/remote"
          "gxensemble/server")
        '())
    "gxensemble/dispatch"
    "gxensemble"
    "gxtest"
    "gxpkg/lock"
    "gxpkg/store"
    "gxpkg/cache"
    "gxpkg/report"
    "gxpkg/dlx"
    "gxpkg"
    "gxdoc"
    "gxtags"
    "gxprof"

    "gxhttpd/opt"
    "gxhttpd/config"
    "gxhttpd/server"
    "gxhttpd"))

(def tool-modules
  (cond-expand
    ;; the others need the sockets, processes and raw files of :std
    (windows '("workspace" "env" "gxrun" "gxdoc" "gxprof"))
    (else all-tool-modules)))
