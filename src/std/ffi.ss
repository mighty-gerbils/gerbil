;;; -*- Gerbil -*-
;;; C foreign function interface
(require ,(compilation-target? C))
(import ./ffi/base)
(export (except-out (import: ./ffi/base) %def-C-lambda)
        C-struct)

;; Keep the original submodule available to clients importing it directly.
(module C-struct
  (import :std/ffi/struct)
  (export (import: :std/ffi/struct)))
