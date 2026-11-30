;;; -*- Gerbil -*-
;;; © vyzo
;;; OS Devices
(import :gerbil/runtime/util
        :std/error
        :std/ffi
        :std/time/timeout
        ./error)
(export #t)

;; _gambit#.scm
(extern namespace: #f
  macro-direction-in macro-direction-out macro-direction-inout
  macro-port-name
  macro-raw-device-port?
  macro-raw-device-port-rdevice-condvar
  macro-raw-device-port-wdevice-condvar
  macro-raw-device-port-specific
  macro-raw-device-port-id
  macro-raw-device-port-type)

(cond-expand
 (gerbil-smp
  (extern namespace: #f
    ##condvar-signal-no-reschedule!)))

(def DIRECTION-IN    #b01)
(def DIRECTION-OUT   #b10)
(def DIRECTION-INOUT #b11)

(defstruct OSDevice
  ((raw     :- :raw-device-port)
   ;; Note: a file descriptor is represented as a fixnum for the
   ;;       simple reason that it is physically impossible to overflow
   ;;       as you would run out of memory with that many file descriptors
   (fd      :- :fixnum)
   (dir     :- :fixnum))
  print: (fd))

(def (__open-raw-device (id        :- :symbol)
                        (fd        :- :fixnum)
                        (direction :- :fixnum))
  => :raw-device-port
  (: (##make-psettings
      direction '() '()
      (lambda ()
        (##fail-check-settings 1 __open-raw-device direction id fd))
      (lambda (psettings)
        (let (device
              (##os-device-open-raw-from-fd fd (##psettings->device-flags psettings)))
          (if (##fixnum? device)
            (##raise-os-exception #f device __open-raw-device direction id fd)
            (##make-raw-device-port direction device id [id fd] fd)))))
     :raw-device-port))

;; OSDevice struct slots: 1 = raw, 2 = fd, 3 = dir.
;; Acquire-load dev.dir so concurrent device-close on another VP is immediately visible.
(def (__device-dir (dev :- OSDevice))
  => :fixnum
  (:- (__atomic-struct-ref dev 3 1) :fixnum))

(defsyntax-case do-check-device-open ()
  ((_ where dev expr)
   (identifier? #'dev)
   #'(if (fx= (__device-dir dev) 0)
       (raise-io-closed where "device closed")
       expr))
  ((_ where dev expr rest ...)
   #'(do-check-device-open where dev (begin expr rest ...))))

(defsyntax-case do-check-device-direction ()
  ((_ where dev direction expr)
   (identifier? #'dev)
   #'(let ((__dir (__device-dir dev)))
       (if (fx= (fxand __dir direction)
                direction)
         expr
         (raise-io-closed where "device does not allow io" device: dev direction: __dir))))
  ((_ where dev direction expr rest ...)
   #'(do-check-device-direction where dev direction (begin expr rest ...))))

(defrule (do-check-device-input where dev expr rest ...)
  (do-check-device-direction where dev DIRECTION-IN expr rest ...))
(defrule (do-check-device-output where dev expr rest ...)
  (do-check-device-direction where dev DIRECTION-OUT expr rest ...))

;; TODO safer output range interface
(def (device-read (dev          : OSDevice)
                  (output       : :u8vector)
                  (output-start : :fixnum)
                  (output-end   : :fixnum))
  => :fixnum
  (do-check-device-input device-read dev
    (do-syscall
      (__read dev.fd output output-start (fx- output-end output-start))
      EAGAIN EWOULDBLOCK)))

;; TODO safer input range interface
(def (device-write (dev         : OSDevice)
                   (input       : :u8vector)
                   (input-start : :fixnum)
                   (input-end   : :fixnum))
  => :fixnum
  (do-check-device-output device-write dev
    (do-syscall
     (__write dev.fd input input-start (fx- input-end input-start))
     EAGAIN EWOULDBLOCK)))

(def (%device-signal-io-condvars! raw cleared)
  (let ((rcv (macro-raw-device-port-rdevice-condvar raw))
        (wcv (macro-raw-device-port-wdevice-condvar raw)))
    (when (and rcv (fx> (fxand cleared DIRECTION-IN) 0))
      (cond-expand
       (gerbil-smp (##condvar-signal-no-reschedule! rcv #t))
       (else (condition-variable-broadcast! rcv))))
    (when (and wcv (fx> (fxand cleared DIRECTION-OUT) 0))
      (cond-expand
       (gerbil-smp (##condvar-signal-no-reschedule! wcv #t))
       (else (condition-variable-broadcast! wcv))))))

(def (device-close (dev : OSDevice) (direction : :fixnum := DIRECTION-INOUT))
  => :void
  (let loop ()
    (let* ((old (:- (__atomic-struct-ref dev 3 1) :fixnum))
           (cleared (fxand old direction)))
      (unless (fx= cleared 0)
        (let ((new (fxand old (fxnot direction))))
          (if (fx= (:- (__atomic-struct-cas! dev 3 old new 4) :fixnum) old)
            (if (fx= new 0)
              ;; Full close: atomically claim raw -> #f so at most one thread closes
              ;; the port and no concurrent waiter or closer can pass #f to Gambit.
              (let ((raw (__atomic-struct-set! dev 1 #f 4)))
                (when raw
                  (unwind-protect!
                    (close-port raw)
                    (%device-signal-io-condvars! raw DIRECTION-INOUT))))
              ;; Half-close: mark the closed direction in Gambit without closing the fd,
              ;; then broadcast its device condvar to wake any already-parked waiter.
              (let ((raw (__atomic-struct-ref dev 1 1)))
                (when raw
                  (when (fx> (fxand cleared DIRECTION-IN) 0)
                    (ignore-errors (close-input-port raw)))
                  (when (fx> (fxand cleared DIRECTION-OUT) 0)
                    (ignore-errors (close-output-port raw)))
                  (%device-signal-io-condvars! raw cleared))))
            (loop)))))))

(defrule (with-error-device-close dev body rest ...)
  (with-error (device-close dev)
    body rest ...))

(def (device-closed? (dev : OSDevice))
  => :boolean
  (fx= (__device-dir dev) 0))

;; Snapshot the raw-device-port atomically once so a concurrent device-close
;; setting dev.raw = #f can never cause macro-raw-device-port-*device-condvar
;; to dereference #f.
(def (__device-input-condvar where (dev :- OSDevice))
  (do-check-device-input where dev
    (let ((raw (__atomic-struct-ref dev 1 1)))
      (if raw
        (let ((ioc (macro-raw-device-port-rdevice-condvar raw)))
          (if ioc
            ioc
            (raise-io-closed where "device closed")))
        (raise-io-closed where "device closed")))))

(def (__device-output-condvar where (dev :- OSDevice))
  (do-check-device-output where dev
    (let ((raw (__atomic-struct-ref dev 1 1)))
      (if raw
        (let ((ioc (macro-raw-device-port-wdevice-condvar raw)))
          (if ioc
            ioc
            (raise-io-closed where "device closed")))
        (raise-io-closed where "device closed")))))

(def (device-wait-input! (dev : OSDevice) (timeo : IOTimeout))
  (let ((ioc (__device-input-condvar device-wait-input! dev)))
    (##wait-for-io! ioc (device-timeout timeo))))

(def (device-wait-output! (dev : OSDevice) (timeo : IOTimeout))
  (let ((ioc (__device-output-condvar device-wait-output! dev)))
    (##wait-for-io! ioc (device-timeout timeo))))

(def (device-timeout (timeo : IOTimeout))
  (timeout->abs-timeout timeo #t))

(def (__close-fd (fd :- :fixnum))
  => :fixnum
  (do-syscall (__close fd)))

(C-ffi-macrology)
(C-include "<errno.h>"
           "<unistd.h>")

(def-C-syscall (__read (fd    :- :fixnum)
                       (buf   :- :u8vector)
                       (start :- :fixnum)
                       (count :- :fixnum))
  "read(___arg1, (void*)(___arg2 + ___arg3), ___arg4)")

(def-C-syscall (__write (fd    :- :fixnum)
                        (buf   :- :u8vector)
                        (start :- :fixnum)
                        (count :- :fixnum))
  "write(___arg1, (void*)(___arg2 + ___arg3), ___arg4)")

(def-C-syscall (__close (fd    :- :fixnum))
  "close(___arg1)")
