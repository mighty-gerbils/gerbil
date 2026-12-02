;;; -*- Gerbil -*-
;;; Compiled stdlib fast-path entry point (used by build.ss when :std/make
;;; and :std/build-config are already built and fresh against source).

(import :std/build-config :std/make)
(include "build-spec.ss")

(def (build . args) (apply make (apply build-spec args) args))
