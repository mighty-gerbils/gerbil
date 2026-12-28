;;; -*- Gerbil -*-
;;; © vyzo
;;; Host identification
(import (only-in :std/error raise-io-error)
        (only-in :std/ffi C-include)
        (only-in :std/ffi/pointer def-C-fun))
(export hostname
        hostid)

(C-include "<unistd.h>")

(def-C-fun gethostname ((bytes char*) size_t) int)
(def-C-fun gethostid () long)

(def +hostname+ #f)
(def +hostid+   #f)

(def (hostname)
  => :string
  (if +hostname+
    (: +hostname+ :string)
    (let (name (read-hostname))
      (set! +hostname+ name)
      name)))

(def (read-hostname)
  => :string
  (let (buf (make-u8vector 1024 0))
    (unless (zero? (gethostname buf (u8vector-length buf)))
      (raise-io-error hostname "gethostname failed"))
    ;; Some systems report success even when the name was truncated.
    (let loop ((i 0))
      (cond
       ((= i (u8vector-length buf))
        (raise-io-error hostname "Hostname was truncated"))
       ((zero? (u8vector-ref buf i))
        (utf8->string buf 0 i))
       (else (loop (+ i 1)))))))

(def (hostid)
  => :string
  (if +hostid+
    (: +hostid+ :string)
    (let* ((name (hostname))
           (id   (gethostid))
           (hid  (string-append name "+" (number->string id))))
      (set! +hostid+ hid)
      hid)))
