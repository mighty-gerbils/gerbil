;;; -*- Gerbil -*-
;;; © vyzo
;;; Standard IO interfaces
(import ./interface/base
        ./interface/bio
        ./interface/msg)
(export (import: ./interface/base
                  ./interface/bio
                  ./interface/msg))
;; :std has no sockets on Windows yet
(cond-expand
  (windows)
  (else
   (import ./interface/socket)
   (export (import: ./interface/socket))))
