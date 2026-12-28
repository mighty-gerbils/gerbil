;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; tests for the short name. Those of the import itself are in :std/C/import-test
(import :std/test
        :c/import)
(import (only-in (c "string.h" only: (strlen)) strlen))
(export import-test)

(def import-test
  (test-suite ":c/import"
    (test-case "a name of a header"
      (check (strlen "héllo") => 6))))
