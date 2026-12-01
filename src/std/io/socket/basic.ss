;;; -*- Gerbil -*-
;;; © vyzo
;;; basic socket functionality
(import :std/error
        :std/os/device
        :std/os/socket
        :std/os/sockaddr
        :std/os/sockopt
        :std/net/address/types
        :std/time/timeout
        :std/sync/atomic
        :std/sync/rwlock
        ./types
        ./sockaddr)
(export #t)

;; PRECONDITION: caller holds read lock on sock.lock.
;; Snapshot the device io-condvar and timeout deadline while still holding the
;; read lock, then relinquish the read lock across ##wait-for-io! so another
;; thread can close or update timeouts on the socket without racing on dev.raw.
(defsyntax-case do-basic-socket-wait-io! ()
  ((_ sock mode)
   (with-identifiers ((sock.dev   #'sock #'sock ".dev")
                      (sock.timeo #'sock #'sock ".timeo-" #'mode)
                      (sock.lock  #'sock #'sock ".lock")
                      (get-ioc    #'sock "__device-" #'mode "put-condvar")
                      (where      #'sock "__basic-socket-wait-" #'mode "put!"))
     #'(let ((ioc (get-ioc where sock.dev))
             (abs-timeo (device-timeout sock.timeo)))
         (do-with-rwlock sock.lock
           (##wait-for-io! ioc abs-timeo)
           rwlock-read-unlock!
           rwlock-read-lock!)))))

;; PRECONDITION: caller holds read lock
(def (__basic-socket-wait-input! (sock :- basic-socket))
  (do-basic-socket-wait-io! sock in))

;; PRECONDITION: caller holds read lock
(def (__basic-socket-wait-output! (sock :- basic-socket))
  (do-basic-socket-wait-io! sock out))

;; Once populated, acquire-load avoids taking a write lock on every query.
(def (basic-socket-local-address (sock : basic-socket))
  => Address
  (let ((cached (struct-atomic-ref basic-socket sock local acquire)))
    (if cached
      (:- cached Address)
      (do-with-write-lock sock.lock
        (cond
         (sock.local)
         (else
          (let (addr (sockaddr->address (socket-device-getsockname sock.dev)))
            (struct-atomic-set! basic-socket sock local addr release)
            addr)))
        :- Address))))

(def (basic-socket-peer-address (sock : basic-socket))
  (let ((cached (struct-atomic-ref basic-socket sock remote acquire)))
    (if cached
      cached
      (do-with-write-lock sock.lock
        (cond
         (sock.remote)
         (else
          (let (addr (sockaddr->address (socket-device-getpeername sock.dev)))
            (struct-atomic-set! basic-socket sock remote addr release)
            addr)))))))

(def (basic-socket-getsockopt (sock : basic-socket) (opt : SockOpt))
  (do-with-read-lock sock.lock
    (socket-device-getsockopt sock.dev opt)))

(def (basic-socket-setsockopt (sock : basic-socket) (opt : SockOpt) val)
  (do-with-write-lock sock.lock
    (socket-device-setsockopt sock.dev opt val)))

(def (basic-socket-set-input-timeout! (sock : basic-socket) (timeo : IOTimeout))
  (do-with-write-lock sock.lock
    (do-check-device-input basic-socket-set-input-timeout! sock.dev
      (set! sock.timeo-in timeo))))

(def (basic-socket-set-output-timeout! (sock : basic-socket) (timeo : IOTimeout))
  (do-with-write-lock sock.lock
    (do-check-device-output basic-socket-set-output-timeout! sock.dev
      (set! sock.timeo-out timeo))))

(def (basic-socket-close (sock : basic-socket))
  (do-with-write-lock sock.lock
    (device-close sock.dev)))
