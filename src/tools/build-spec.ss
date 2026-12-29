;;; -*- Gerbil -*-
;;; The loadable tools and their static objects must cover the same modules.
(def tool-modules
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
    "gxpkg"
    "gxdoc"
    "gxtags"
    "gxprof"

    "gxhttpd/opt"
    "gxhttpd/config"
    "gxhttpd/server"
    "gxhttpd"))
