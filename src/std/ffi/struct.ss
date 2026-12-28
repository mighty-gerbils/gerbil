;;; -*- Gerbil -*-
;;; © vyzo
;;; The base type is needed at runtime and while expanding FFI declarations.

namespace: std/ffi
(require ,(compilation-target? C))
(export (struct-out raw-c-struct) &raw-c-struct-body &raw-c-struct-body-set!)

(defstruct raw-c-struct ((body :- :u8vector))
  acyclic: #t)
