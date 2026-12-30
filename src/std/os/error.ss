;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; OS errors
(import :std/error)
(export #t)

(deferror-class OSError (errno) os-error?)

(defrule (raise-os-error where errno irritants ...)
  (abort!
   (let* ((errno errno)
          (errno (if (fx< errno 0) (fx- errno) errno))
          (err (OSError (strerror errno)
                        where: (exception-context where)
                        irritants: [primitive: 'where irritants ...])))
     (set! (OSError-errno err) errno)
     (raise err))))

(defsyntax-case check-os-error ()
  ((_ (prim arg ...) errno: get-errno)
   (with-syntax (((val ...) (gentemps #'(arg ...))))
     #'(let ((val arg) ...)
         (let (r (prim val ...))
           (if (not (fxnegative? r)) r
               (raise-os-error prim (get-errno r) args: [val ...]))))))
  ((_ expr)
   #'(check-os-error expr errno: ##fx-)))

(defsyntax-case do-try-syscall ()
  ((_ (prim arg ...)
      errno: get-errno
      result: result
      error: error?
      eqv: eqv
      raise: raise-error
      ERRNO ...)
   (with-identifier (r '$r)
     (with-syntax (((val ...) (gentemps #'(arg ...))))
       #'(let ((val arg) ...)
           (let loop ()
             (let (r (prim val ...))
               (if (not (error? r)) r
                   (let (errno (get-errno r))
                     (cond
                      ((eqv errno EINTR)
                       (loop))
                      ((or (eqv errno ERRNO) ...)
                       (result r))
                      (else
                       (raise-error prim errno args: [val ...])))))))))))
  ((_ expr errno: get-errno result: result error: error? eqv: eqv ERRNO ...)
   #'(do-try-syscall expr errno: get-errno result: result error: error? eqv: eqv
       raise: raise-os-error ERRNO ...))
  )

;; A source-specific raiser shares argument evaluation, EINTR and pending rules.
(defrules do-syscall ()
  ((_ expr raise: raise-error ERRNO ...)
   (: (do-try-syscall expr
        errno: fx-
        result: (lambda (r) r)
        error: fxnegative?
        eqv: fx=
        raise: raise-error
        ERRNO ...)
      :fixnum))
  ((_ expr ERRNO ...)
   (do-syscall expr raise: raise-os-error ERRNO ...)))

(defrule (do-syscall64 expr ERRNO ...)
  (: (do-try-syscall expr
       errno: -
       result: (lambda (r) r)
       error: negative?
       eqv: =
       ERRNO ...)
     :integer))

(defrule (with-error cleanup body rest ...)
  (try body rest ...
       (catch (e) cleanup (raise e))))

(defrules errno-case (else)
  ((_ r ((errcase ...) expr ...) ... (else rest ...))
   (let (errno (fx- r))
     (cond
      ((or (fx= errno errcase) ...)
       expr ...)
      ...
      (else rest ...)))))

(cond-expand
  (,(compilation-target? C)
   (import :std/ffi)
   (C-ffi-macrology)
   (C-include "<errno.h>"
              "<string.h>")

   (def-C (__errno)
     => :fixnum
     "errno")

   (def-C-lambda (strerror (errno : int))
     => char-string
     "strerror")

   ;; not in MinGW
   (C-declare "#ifndef ENOTBLK"
              "#define ENOTBLK 15"
              "#endif")

   (def-C-const*
     E2BIG
     EACCES
     EAGAIN
     EBADF
     EBUSY
     ECHILD
     ECONNABORTED
     ECONNREFUSED
     ECONNRESET
     EHOSTUNREACH
     ENETUNREACH
     ENETDOWN
     ETIMEDOUT
     EDOM
     EEXIST
     EFAULT
     EFBIG
     EINPROGRESS
     EINTR
     EINVAL
     EIO
     EISDIR
     EMFILE
     EMLINK
     ENFILE
     ENODEV
     ENOENT
     ENOEXEC
     ENOMEM
     ENOSPC
     ENOTBLK
     ENOTCONN
     ENOTDIR
     ENOTTY
     ENXIO
     EPERM
     EPIPE
     ERANGE
     EROFS
     ESPIPE
     ESRCH
     ETXTBSY
     EWOULDBLOCK
     EXDEV))
  (,(compilation-target? js)
   ;; the numbers that gambit's javascript runtime uses
   (defrule (def-consts (const value) ...)
     (begin (def const value) ...))
   (def-consts
     (E2BIG 7)
     (EACCES 13)
     (EAGAIN 35)
     (EBADF 9)
     (EBUSY 16)
     (ECHILD 10)
     (ECONNABORTED 53)
     (ECONNREFUSED 61)
     (ECONNRESET 54)
     (EHOSTUNREACH 65)
     (ENETUNREACH 51)
     (ENETDOWN 50)
     (ETIMEDOUT 60)
     (EDOM 33)
     (EEXIST 17)
     (EFAULT 14)
     (EFBIG 27)
     (EINPROGRESS 36)
     (EINTR 4)
     (EINVAL 22)
     (EIO 5)
     (EISDIR 21)
     (EMFILE 24)
     (EMLINK 31)
     (ENFILE 23)
     (ENODEV 19)
     (ENOENT 2)
     (ENOEXEC 8)
     (ENOMEM 12)
     (ENOSPC 28)
     (ENOTBLK 15)
     (ENOTCONN 57)
     (ENOTDIR 20)
     (ENOTTY 25)
     (ENXIO 6)
     (EPERM 1)
     (EPIPE 32)
     (ERANGE 34)
     (EROFS 30)
     (ESPIPE 29)
     (ESRCH 3)
     (ETXTBSY 26)
     (EWOULDBLOCK 35)
     (EXDEV 18))

   ;; gambit doesn't have those of sockets
   (def (strerror (errno : :fixnum))
     => :string
     (cond
      ((assv errno __socket-errors)
       => (lambda (p) (:- (cdr p) :string)))
      (else (:- (##os-err-code->string (fx- errno)) :string))))

   (def __socket-errors
     '((32 . "EPIPE (Broken pipe)")
       (42 . "ENOPROTOOPT (Protocol not available)")
       (47 . "EAFNOSUPPORT (Address family not supported)")
       (48 . "EADDRINUSE (Address already in use)")
       (49 . "EADDRNOTAVAIL (Can't assign requested address)")
       (50 . "ENETDOWN (Network is down)")
       (51 . "ENETUNREACH (Network is unreachable)")
       (53 . "ECONNABORTED (Software caused connection abort)")
       (54 . "ECONNRESET (Connection reset by peer)")
       (57 . "ENOTCONN (Socket is not connected)")
       (60 . "ETIMEDOUT (Operation timed out)")
       (61 . "ECONNREFUSED (Connection refused)")
       (65 . "EHOSTUNREACH (No route to host)")
       (78 . "ENOSYS (There are no sockets here)")))

   ;; like def-C-syscall: the code uses fs, which is like the fs of nodejs, and an
   ;; exception becomes a negative errno
   (defsyntax-case def-js-syscall ()
     ((_ (name (arg sigil type) ...) code)
      (stx-string? #'code)
      (with-syntax ((code-string
                     (string-append
                      "((fs) => { try { return @host2scm@((" (stx-e #'code) ") ?? 0); }"
                      " catch (exn) { return @host2scm@(@os_encode_error@(exn)); } })(@os_fs@)")))
        #'(def (name (arg sigil type) ...)
            => :fixnum
            (:- (##inline-host-expression code-string arg ...)
                :fixnum)))))

   ;; for what JavaScript doesn't have: procedures that raise an error that says so
   (defrule (def-js-missing message name ...)
     (begin (def (name . args) (error message)) ...))))
