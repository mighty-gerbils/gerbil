#!/usr/bin/env gxi
;; -*- Gerbil -*-
(import :std/build-config
        :std/build-script)

(include "build-spec.ss")

(defbuild-script tool-modules
  libdir: (path-expand "lib" (getenv "GERBIL_BUILD_PREFIX" (gerbil-home)))
  bindir: (path-expand "bin" (getenv "GERBIL_BUILD_PREFIX" (gerbil-home)))
  debug: #f)
