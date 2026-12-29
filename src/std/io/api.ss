;;; -*- Gerbil -*-
;;; © vyzo
;;; stdio api
(import ./interface
        ./bio/api
        ./msg/api
        ./dummy
        ./counter
        ./delimited
        ./detachable
        ./util)
(export
  (import: ./interface
           ./bio/api
           ./msg/api
           ./dummy
           ./counter
           ./delimited
           ./detachable
           ./util))

;; :std has no sockets and raw files on Windows yet
(cond-expand
  (windows)
  (else
   (import ./socket/api
           ./file
           ./tempfile)
   (export
     (import: ./socket/api
              ./file
              ./tempfile))))
