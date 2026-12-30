;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; POSIX pseudoterminals and terminal settings
(import :std/error
        ./error
        ./device
        ./file
        ./fcntl)
(export open-pty
        terminal-size
        terminal-resize!
        call-with-terminal-raw-mode)

(defrule (terminal-dimension? x)
  (and (fixnum? x) (fx<= 0 x 65535)))

;; Both devices belong to the caller. Only the master is nonblocking; the slave
;; remains suitable for duplication onto a child's standard descriptors.
(def (open-pty rows: (rows :~ terminal-dimension? :- :fixnum := 24)
               columns: (columns :~ terminal-dimension? :- :fixnum := 80))
  => (Values FileDevice FileDevice)
  (let ((fds (make-pty_fds)) (master #f) (slave #f) (owned? #f))
    (do-syscall (__open-pty-fds fds rows columns))
    (unwind-protect!
      (begin
        (fcntl-setfl! (__pty-master fds) O_NONBLOCK)
        ;; each holds its raw port as soon as it exists, which owns the fd
        (set! master (__open-raw-device 'pty (__pty-master fds) DIRECTION-INOUT))
        (let* ((m (FileDevice master (__pty-master fds) DIRECTION-INOUT "pty-master"))
               (_ (set! master m))
               (_ (set! slave (__open-raw-device 'pty (__pty-slave fds) DIRECTION-INOUT)))
               (s (FileDevice slave (__pty-slave fds) DIRECTION-INOUT "pty-slave")))
          (set! slave s)
          (set! owned? #t)
          (values m s)))
      (unless owned?
        (__close-device/fd master (__pty-master fds))
        (__close-device/fd slave (__pty-slave fds))))))

(def (terminal-size (fd : :fixnum))
  => (Values :fixnum :fixnum)
  (let (size (make-winsize))
    (do-syscall (__terminal-size-syscall fd size))
    (values (__terminal-rows size) (__terminal-columns size))))

(def (terminal-resize! (fd      : :fixnum)
                       (rows    :~ terminal-dimension? :- :fixnum)
                       (columns :~ terminal-dimension? :- :fixnum))
  => :void
  (do-syscall (__terminal-resize fd rows columns))
  (void))

;; Restore the terminal even if the procedure leaves through a continuation.
(def {R} (call-with-terminal-raw-mode (fd   : :fixnum)
                                      (proc : (Fn () R)))
  => R
  (let (saved (make-terminal_state))
    (do-syscall (__terminal-save fd saved))
    (dynamic-wind
      (lambda () (do-syscall (__terminal-raw fd saved)))
      proc
      (lambda () (do-syscall (__terminal-restore fd saved))))))

(cond-expand
  (,(compilation-target? C)
   (import :std/ffi)
   (C-ffi-macrology)
   (C-include-file "pty-native.h")
   (def-C-struct pty_fds)
   (def-C-struct terminal_state)
   (def-C-struct winsize)

   (def-C (__open-pty-fds (fds :- pty_fds) (rows :- :fixnum) (columns :- :fixnum))
     => :fixnum
     "gerbil_open_pty(___arg1, ___arg2, ___arg3)")
   (def-C (__pty-master (fds :- pty_fds)) => :fixnum "___arg1->master")
   (def-C (__pty-slave (fds :- pty_fds)) => :fixnum "___arg1->slave")
   (def-C (__terminal-size-syscall (fd :- :fixnum) (size :- winsize))
     => :fixnum
     "gerbil_terminal_size(___arg1, ___arg2)")
   (def-C (__terminal-rows (size :- winsize)) => :fixnum "___arg1->ws_row")
   (def-C (__terminal-columns (size :- winsize)) => :fixnum "___arg1->ws_col")
   (def-C (__terminal-resize (fd :- :fixnum) (rows :- :fixnum) (columns :- :fixnum))
     => :fixnum
     "gerbil_terminal_resize(___arg1, ___arg2, ___arg3)")
   (def-C (__terminal-save (fd :- :fixnum) (saved :- terminal_state))
     => :fixnum
     "tcgetattr(___arg1, &___arg2->attributes) < 0 ? -errno : 0")
   (def-C (__terminal-restore (fd :- :fixnum) (saved :- terminal_state))
     => :fixnum
     "tcsetattr(___arg1, TCSANOW, &___arg2->attributes) < 0 ? -errno : 0")
   (def-C (__terminal-raw (fd :- :fixnum) (saved :- terminal_state))
     => :fixnum
     "({ struct termios raw = ___arg2->attributes;
         cfmakeraw(&raw);
         tcsetattr(___arg1, TCSANOW, &raw) < 0 ? -errno : 0; })"))
  (,(compilation-target? js)
   (def-js-missing "JavaScript has no terminals"
     make-pty_fds make-winsize make-terminal_state
     __open-pty-fds __pty-master __pty-slave
     __terminal-size-syscall __terminal-resize
     __terminal-save __terminal-restore __terminal-raw)
   ;; make-winsize fails before these
   (def (__terminal-rows size) => :fixnum 0)
   (def (__terminal-columns size) => :fixnum 0)))
