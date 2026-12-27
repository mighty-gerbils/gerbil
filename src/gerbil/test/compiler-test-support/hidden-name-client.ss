;;; -*- Gerbil -*-
;;; Strings import the sources again. The first import makes this compilation
;;; differ from those of the providers.
(import :std/iter
        "hidden-name-provider"
        "hidden-name-shared-a"
        "hidden-name-shared-b")
(export main)

(def (main)
  (write [(get-first) (get-second) (get-state) (get-inner) (get-a) (get-b)]))
