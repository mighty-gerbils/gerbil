;;; -*- Gerbil -*-
;;; © vyzo
;;; SSL socket implementation
(export #t)
(import :std/error
        :std/interface
        :std/iter
        :std/sync/atomic
        :std/sync/rwlock
        :std/os/device
        :std/io/interface
        :std/io/socket/types
        :std/io/socket/basic
        :std/net/address
        ./libssl
        ./error
        ./interface)

(defstruct (ssl-socket stream-socket)
  ((ssl       :- :foreign)  ; SSL*
   (peer-cert :- :foreign)  ; Maybe X509*
   (ssl-mx    :- :mutex))   ; serializes OpenSSL SSL* I/O under SMP
  final: #t)

(defstruct ssl-socket-reader
  ((sock :- ssl-socket))
  final: #t )

(defstruct ssl-socket-writer
  ((sock :- ssl-socket))
  final: #t )

(defstruct (ssl-server-socket basic-server-socket)
  ((ctx :- :foreign))  ; SSL_CTX*
  final: #t)

(def (__copy-struct! in out)
  (let (fields (##structure-length in))
    (for (i (in-range 1 fields))
      (##unchecked-structure-set!
       out
       (##unchecked-structure-ref in i #f #f)
       i #f #f))))

(def (__ssl-socket-from-stream-socket (sock :  stream-socket)
                                      (ssl  :- :foreign))
  => ssl-socket
  (using (sslsock (new-instance ssl-socket::t) :- ssl-socket)
    (__copy-struct! sock sslsock)
    (set! sslsock.ssl ssl)
    (set! sslsock.ssl-mx (make-mutex 'ssl-socket))
    sslsock))

(def (__ssl-socket-from-server-socket (sock :-  basic-server-socket)
                                      (ctx  :- :foreign))
  => ssl-server-socket
  (using (sslsock (new-instance ssl-server-socket::t) :- ssl-server-socket)
    (__copy-struct! sock sslsock)
    (set! sslsock.ctx ctx)
    sslsock))

(defrule (do-check-ssl-open where ssl expr rest ...)
  (if ssl
    (begin expr rest ...)
    (raise-io-closed where "ssl socket closed")))

;; Both close paths must catch inside the write lock, before its exception
;; handler unlocks. A dynamic-wind finalizer alone runs too late, or not at all
;; in a plain failing thread. Native ownership is independent of device liveness.
;; Clear `ssl` atomically BEFORE foreign-release! inside unwind-protect
;; so neither an exception nor an async abort can expose a freed SSL* pointer.
(defrule (with-ssl-socket-close self body ...)
  (using (socket self :- ssl-socket)
    (let (failure [])
      (do-with-write-lock socket.lock
        (unwind-protect
          (try (begin body ...) (catch (e) (set! failure [e])))
          (let (ssl (struct-atomic-swap! ssl-socket socket ssl #f sequentially-consistent))
            (when ssl
              (ignore-errors (foreign-release! ssl))))))
      (unless (null? failure) (raise (car failure))))))

(def (ssl-socket-shutdown (self : ssl-socket))
  (with-ssl-socket-close self
    (unwind-protect
      (let (ssl (struct-atomic-ref ssl-socket self ssl acquire))
        (when (and ssl (not (fx= (__device-dir self.dev) 0)))
          (try
           (let loop ()
             (let (result (SSL_shutdown ssl))
               (cond
                ((and (fixnum? result) (fx> result 0)) (void))
                ((eqv? result SSL_ERROR_WANT_READ)
                 (when (device-wait-input! self.dev self.timeo-in)
                   (loop)))
                ((eqv? result SSL_ERROR_WANT_WRITE)
                 (when (device-wait-output! self.dev self.timeo-out)
                   (loop))))))
           (catch (e) (void)))))
      (device-close self.dev DIRECTION-INOUT))))

(def (ssl-socket-close (self :- ssl-socket))
  (with-ssl-socket-close self
    (device-close self.dev DIRECTION-INOUT)))

;; OpenSSL SSL* objects are not safe for concurrent SSL_read/SSL_write across OS
;; threads under SMP. Serialize only the nonblocking OpenSSL call under ssl-mx
;; (always ordered inside self.lock) and release ssl-mx before waiting for I/O.
(def (ssl-socket-recv (self         : ssl-socket)
                      (output       : :u8vector)
                      (output-start : :fixnum)
                      (output-end   : :fixnum)
                      (flags-ignore : :fixnum))
  => :fixnum
  (do-with-read-lock self.lock
    (let loop ()
      (let (result
            (do-with-lock self.ssl-mx
              (do-check-device-input ssl-socket-recv self.dev
                (let (ssl (struct-atomic-ref ssl-socket self ssl acquire))
                  (do-check-ssl-open ssl-socket-recv ssl
                    (SSL_read ssl output output-start output-end))))))
        (cond
         ((and (fixnum? result) (fx>= result 0)) result)
         ((eq? result SSL_ERROR_WANT_READ)
          (if (__basic-socket-wait-input! self)
            (loop)
            (raise-timeout ssl-socket-recv "receive timeout")))
         ((eq? result SSL_ERROR_WANT_WRITE)
          (if (__basic-socket-wait-output! self)
            (loop)
            (raise-timeout ssl-socket-recv "send timeout")))
         (else
          (raise-ssl-error ssl-socket-recv result)))))))

(def (ssl-socket-send (self         : ssl-socket)
                      (input        : :u8vector)
                      (input-start  : :fixnum)
                      (input-end    : :fixnum)
                      (flags-ignore : :fixnum))
  => :fixnum
  (do-with-read-lock self.lock
    (let loop ()
      (let (result
            (do-with-lock self.ssl-mx
              (do-check-device-output ssl-socket-send self.dev
                (let (ssl (struct-atomic-ref ssl-socket self ssl acquire))
                  (do-check-ssl-open ssl-socket-send ssl
                    (SSL_write ssl input input-start input-end))))))
        (cond
         ((and (fixnum? result) (fx> result 0)) result)
         ((eq? result SSL_ERROR_WANT_READ)
          (if (__basic-socket-wait-input! self)
            (loop)
            (raise-timeout ssl-socket-send "receive timeout")))
         ((eq? result SSL_ERROR_WANT_WRITE)
          (if (__basic-socket-wait-output! self)
            (loop)
            (raise-timeout ssl-socket-send "send timeout")))
         (else
          (raise-ssl-error ssl-socket-send result)))))))

(implement
  (Closer
   (ssl-socket
    (close __ssl-socket-close)))
  (ClientSocket
   (ssl-socket
    (recv __ssl-socket-recv)
    (send __ssl-socket-send)))
  (StreamSocket
   (ssl-socket
    (shutdown
     (lambda (self dir)
       ;; there is no unidirectional shutdown in ssl sockets
       (__ssl-socket-shutdown self)))
    (reader
     (lambda (self)
       (Reader (make-ssl-socket-reader self))))
    (writer
     (lambda (self)
       (Writer (make-ssl-socket-writer self))))))
  (TLS
   (ssl-socket
    (peer-certificate
     (lambda (self)
       (do-with-write-lock self.lock
         (or self.peer-cert
             (do-check-device-input ssl-peer-certificate self.dev
               (let (ssl (struct-atomic-ref ssl-socket self ssl acquire))
                 (do-check-ssl-open ssl-peer-certificate ssl
                   (let (cert (SSL_get_peer_certificate ssl))
                     (set! self.peer-cert cert)
                     cert))))))))))
  (Closer
   (ssl-socket-reader
    (close
     (lambda (self)
       (__ssl-socket-shutdown self.sock))))
   (ssl-socket-writer
    (close
     (lambda (self)
       (__ssl-socket-shutdown self.sock)))))
  (Reader
   (ssl-socket-reader
    (read
     (lambda (self output output-start output-end input-need)
       (let (sock self.sock)
         (let loop ((output-start output-start :- :fixnum)
                    (input-need input-need :- :fixnum)
                    (result 0 :- :fixnum))
           => :fixnum
           (if (fx< output-start output-end)
             (let (read (ssl-socket-recv sock output output-start output-end 0))
               (cond
                ((fx= read 0)
                 (if (fxpositive? input-need)
                   (raise-premature-end-of-input ssl-socket-read input-need)
                   result))
                ((fx>= read input-need)
                 (fx+ result read))
                (else
                 (loop (fx+ output-start read) (fx- input-need read) (fx+ result read)))))
             result)))))))
  (Writer
   (ssl-socket-writer
    (write
     (lambda (self input input-start input-end)
       (let (sock self.sock)
         (let loop ((input-start input-start :- :fixnum)
                    (result 0 :- :fixnum))
           => :fixnum
           (if (fx< input-start input-end)
             (let (wrote (ssl-socket-send sock input input-start input-end 0))
               (loop (fx+ input-start wrote) (fx+ result wrote)))
             result))))))))
