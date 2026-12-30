;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Raw process replacement; argv includes argv[0], envp contains NAME=value
(import :std/error
        ./error)
(export execv
        execve
        execvp
        dup2
        setsid)

;; Argument and environment arrays use Gambit's UTF-8 FFI conversion, including
;; its rejection of embedded NUL. Do not expose their contents in OS errors.
(def (execv (path : :string)
            (argv : (List :string)))
  => :void
  (let (errno (with-exec-heartbeat (__execv-syscall path argv)))
    (raise-os-error execv errno path: path)))

(def (execve (path : :string)
             (argv : (List :string))
             (envp : (List :string)))
  => :void
  (let (errno (with-exec-heartbeat (__execve-syscall path argv envp)))
    (raise-os-error execve errno path: path)))

(def (execvp (file : :string)
             (argv : (List :string)))
  => :void
  (let (errno (with-exec-heartbeat (__execvp-syscall file argv)))
    (raise-os-error execvp errno file: file)))

;; The duplicate has no close-on-exec flag, so a replacement inherits it.
(def (dup2 (fd     : :fixnum)
           (target : :fixnum))
  => :void
  (do-syscall (__dup2-syscall fd target))
  (void))

;; The new session has no terminal, so the end of a terminal or of the process
;; that started this one sends it no signal.
(def (setsid)
  => :fixnum
  (do-syscall (__setsid-syscall)))

(cond-expand
 (linux
  (export execvpe
          fexecve)

  (def (execvpe (file : :string)
                (argv : (List :string))
                (envp : (List :string)))
    => :void
    (let (errno (with-exec-heartbeat (__execvpe-syscall file argv envp)))
      (raise-os-error execvpe errno file: file)))

  (def (fexecve (fd   : :fixnum)
                (argv : (List :string))
                (envp : (List :string)))
    => :void
    (let (errno (with-exec-heartbeat (__fexecve-syscall fd argv envp)))
      (raise-os-error fexecve errno fd: fd)))))

(cond-expand
  (,(compilation-target? C)
   (import :std/ffi)
   (C-ffi-macrology)
   (C-include "<unistd.h>" "<errno.h>")

   ;; POSIX exec preserves interval timers but resets caught signal handlers.
   ;; Suspend Gambit's process heartbeat so it cannot kill the replacement with
   ;; SIGVTALRM (SIGALRM on platforms using a real-time heartbeat). On failure,
   ;; including argument conversion failure, restore the previous interval.
   (defrule (with-exec-heartbeat expr)
     (let (interval (make-f64vector 1))
       (##get-heartbeat-interval! interval 0)
       (unwind-protect!
         (begin
           (##set-heartbeat-interval! -1.0)
           expr)
         (let (saved (f64vector-ref interval 0))
           (##set-heartbeat-interval! (if (zero? saved) -1.0 saved))))))

   (def-C-syscall (__dup2-syscall (fd     :- :fixnum)
                                  (target :- :fixnum))
     "dup2(___arg1, ___arg2)")

   (def-C-syscall (__setsid-syscall)
     "setsid()")

   (def-C-lambda (__execv-syscall (path : nonnull-UTF-8-string)
                                (argv : nonnull-UTF-8-string-list))
     => int
     "execv(___arg1, ___arg2); ___result = errno;")

   (def-C-lambda (__execve-syscall (path : nonnull-UTF-8-string)
                                 (argv : nonnull-UTF-8-string-list)
                                 (envp : nonnull-UTF-8-string-list))
     => int
     "execve(___arg1, ___arg2, ___arg3); ___result = errno;")

   (def-C-lambda (__execvp-syscall (file : nonnull-UTF-8-string)
                                 (argv : nonnull-UTF-8-string-list))
     => int
     "execvp(___arg1, ___arg2); ___result = errno;")

   (cond-expand
    (linux
     (def-C-lambda (__execvpe-syscall (file : nonnull-UTF-8-string)
                                    (argv : nonnull-UTF-8-string-list)
                                    (envp : nonnull-UTF-8-string-list))
       => int
       "execvpe(___arg1, ___arg2, ___arg3); ___result = errno;")

     (def-C-lambda (__fexecve-syscall (fd   : int)
                                    (argv : nonnull-UTF-8-string-list)
                                    (envp : nonnull-UTF-8-string-list))
       => int
       "fexecve(___arg1, ___arg2, ___arg3); ___result = errno;"))))
  (,(compilation-target? js)
   (defrule (with-exec-heartbeat expr) expr)
   (def-js-missing "JavaScript can't replace its process"
     __execv-syscall __execve-syscall __execvp-syscall
     __execvpe-syscall __fexecve-syscall)
   (def-js-missing "JavaScript can't duplicate file descriptors"
     __dup2-syscall)
   (def-js-missing "JavaScript can't start a session"
     __setsid-syscall)))
