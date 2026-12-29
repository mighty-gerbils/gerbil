;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/test
        ./report)
(export report-test)

(def commit-a (make-string 40 #\a))
(def commit-b (make-string 40 #\b))
(def commit-c (make-string 40 #\c))

(def report-test
  (test-suite "gxpkg deps why and outdated"
    (test-case "a short name is the end of a full one"
      (def names ["example.org/a/util" "example.org/b/util" "example.org/a/my-lib" "lib"])
      (check (find-packages "my-lib" names) => ["example.org/a/my-lib"])
      (check (find-packages "a/util" names) => ["example.org/a/util"])
      (check (find-packages "example.org/b/util" names) => ["example.org/b/util"])
      (check (find-packages "lib" names) => ["lib"])
      (check (find-packages "til" names) => [])
      (check (find-packages "util" names) => ["example.org/a/util" "example.org/b/util"]))
    (test-case "every path is found, also with cycles"
      (def packages
        [["a" ["b" . "v1"] ["c" . #f]]
         ["b" ["a" . #f] ["c" . "v2"]]
         ["c" ["c" . #f] ["b" . #f]]
         ["d" ["gone" . #f]]])
      (def (depend name)
        (alet (package (assoc name packages)) (cdr package)))
      (def (paths target . direct)
        (map (cut map car <>)
             (dependency-paths target (map (cut cons <> #f) direct) depend)))
      (check (paths "c" "a" "d") => [["a" "b" "c"] ["a" "c"]])
      (check (paths "c" "c" "b") => [["c"] ["b" "a" "c"] ["b" "c"]])
      (check (paths "gone" "a" "d") => [["d" "gone"]])
      (check (paths "none" "a" "d") => [])
      (check (dependency-paths "c" [["b" . "v3"]] depend)
             => [[["b" . "v3"] ["a" . #f] ["c" . #f]] [["b" . "v3"] ["c" . "v2"]]]))
    (test-case "tags of a repository"
      (def refs
        (parse-refs
         [(string-append commit-a "\tHEAD")
          "warning: something\tof ssh"
          (string-append commit-b "\trefs/tags/v1.9")
          ;; an annotated tag, and its commit
          (string-append commit-c "\trefs/tags/v1.10")
          (string-append commit-a "\trefs/tags/v1.10^{}")
          (string-append commit-c "\trefs/tags/v2.0-rc1")
          (string-append commit-c "\trefs/tags/v2")
          ""]))
      (def (version tag)
        (assget tag [["v1" 1] ["v1.9" 1 9] ["v1.9.0" 1 9 0] ["v1.10" 1 10] ["v2" 2] ["v2.0" 2 0]]))
      (def (newer ref commit) (newer-tags refs ref commit version))
      (check (hash-get refs "HEAD") => commit-a)
      (check (hash-get refs "refs/tags/v1.10") => commit-a)
      (check (hash-length refs) => 5)
      (check (newer "v1" commit-b) => ["v2" "v1.10" "v1.9"])
      (check (newer "v1.9.0" commit-b) => ["v2" "v1.10"])
      (check (newer "v2.0" commit-b) => [])
      ;; a branch has the version of its commit
      (check (newer #f commit-a) => ["v2"])
      (check (newer "main" commit-b) => ["v2" "v1.10"])
      (check (newer #f (make-string 40 #\d)) => []))))
