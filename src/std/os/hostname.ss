;;; -*- Gerbil -*-
;;; © vyzo
;;; Host identification
(export hostname
        hostid)

(def +hostname+ #f)
(def +hostid+   #f)

(def (hostname)
  => :string
  (if +hostname+
    (: +hostname+ :string)
    (let (name (read-hostname))
      (set! +hostname+ name)
      name)))

(def (hostid)
  => :string
  (if +hostid+
    (: +hostid+ :string)
    (let* ((name (hostname))
           (id   (gethostid))
           (hid  (string-append name "+" (number->string id))))
      (set! +hostid+ hid)
      hid)))

(cond-expand
  (,(compilation-target? C)
   (import (only-in :std/error raise-io-error)
           (only-in :std/C/import def-C-header))

   (def-C-header "unistd.h" only: (gethostname gethostid))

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
          (else (loop (+ i 1))))))))
  (,(compilation-target? js)
   (def (read-hostname)
     => :string
     (: (or (##inline-host-expression
             "@host2scm@(globalThis.process?.getBuiltinModule?.('os')?.hostname() ?? false)")
            (error "JavaScript has no host name here"))
        :string))
   (def (gethostid)
     (error "JavaScript has no host id")))
  (else
   (syntax-error "unsupported compilation target")))
