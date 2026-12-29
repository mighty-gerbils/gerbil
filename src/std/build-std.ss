;;; -*- Gerbil -*-
;;; (C) fare
;;; Inner build file for std, as specially imported and called by ./build.ss for bootstrap reasons

(import "build-config" "make")
(include "build-spec.ss")
(cond-expand
  (windows (include "build-windows.ss"))
  (else))

;; Release the expanded stdlib before starting the compiler workers.
(def (build . args)
  (let* ((spec (apply build-spec args))
         (spec (cond-expand (windows (windows-build-spec spec)) (else spec))))
    (apply make spec dependency-processes: #t args)))
