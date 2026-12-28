;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/test
        ./hostname)
(export hostname-test)

(def hostname-test
  (test-suite "Host identification"
    (test-case "cached name and decimal host ID"
      (let* ((name (hostname))
             (prefix (string-append name "+"))
             (id (hostid)))
        (check (eq? name (hostname)) => #t)
        (check (eq? id (hostid)) => #t)
        (check (string-contains name (string #\nul)) => #f)
        (check (string-prefix? prefix id) => #t)
        (check (exact-integer?
                (string->number (substring id (string-length prefix) (string-length id))))
               => #t)))))
