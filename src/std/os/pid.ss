;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; OS pid

(export getpid getppid)

(cond-expand
  (,(compilation-target? C)
   (import (only-in :std/C/import def-C-header))
   (def-C-header "unistd.h" only: (getpid getppid)))
  (,(compilation-target? js)
   (def (getpid)
     (##inline-host-expression "@host2scm@(globalThis.process?.pid ?? 0)"))
   (def (getppid)
     (##inline-host-expression "@host2scm@(globalThis.process?.ppid ?? 0)")))
  (else
   (syntax-error "unsupported compilation target")))
