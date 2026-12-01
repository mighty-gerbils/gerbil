;;; -*- Gerbil -*-
;;; © vyzo
;;; SSL Client
(export #t)
(import :std/error
        :std/ffi
        :std/os/device
        :std/io/interface
        :std/io/socket/types
        :std/io/socket/basic
        :std/io/socket/api
        :std/net/address
        :std/time/timeout
        :std/sync/atomic
        :std/sync/rwlock
        ./interface
        ./libssl
        ./socket
        ./error)

(def (ssl-connect (addr : Address)
                  timeout: (timeo   : IOTimeout := default-connect-timeout)
                  context: (context :~ SSL_CTX? :- :foreign := (default-client-ssl-context))
                  host:    (host    : :string := (resolve->host addr)))
  => StreamSocket
  (let* ((deadline (timeout->deadline timeo))
         (sock (tcp-connect (resolve->endpoint addr) deadline))
         (ok? #f))
    (using (sock sock : StreamSocket)
      (:- (unwind-protect
            (let ((res (ssl-client-upgrade sock timeout: deadline context: context host: host)))
              (set! ok? #t)
              res)
            (unless ok?
              (ignore-errors (sock.close))))
          StreamSocket))))

(def (ssl-client-upgrade (ssock : StreamSocket)
                         timeout: (timeo : IOTimeout := default-connect-timeout)
                         context: (ctx   :~ SSL_CTX? :- :foreign := (default-client-ssl-context))
                         host:    (host  : :string))
  => StreamSocket
  (let* ((deadline (timeout->deadline timeo))
         (ssl (check-pointer ssl-client-upgrade (SSL_new ctx)))
         (sslsock #f)
         (ok? #f))
    (:- (unwind-protect
          (begin
            (set! sslsock (__ssl-socket-from-stream-socket
                           (&interface-instance-object ssock)
                           ssl))
            (using (sslsock sslsock : ssl-socket)
              (set! sslsock.timeo-in deadline)
              (set! sslsock.timeo-out deadline)
              (with-ssl-result (SSL_set_fd ssl sslsock.dev.fd))
              (with-ssl-result (SSL_set_host ssl host))
              (ssl-client-handshake sslsock)
              (set! sslsock.timeo-in #f)
              (set! sslsock.timeo-out #f)
              (let ((res (StreamSocket sslsock)))
                (set! ok? #t)
                res)))
          (unless ok?
            (let ((claimed (if sslsock
                             (struct-atomic-swap! ssl-socket sslsock ssl #f acquire-release)
                             ssl)))
              (when claimed
                (ignore-errors (foreign-release! claimed))))
            (ignore-errors (ssock.close))))
        StreamSocket)))

(def (ssl-client-handshake (sock : ssl-socket))
  (do-with-read-lock sock.lock
    (let loop ()
      (do-check-device-direction ssl-client-handshake sock.dev DIRECTION-INOUT
        (do-check-ssl-open ssl-client-handshake sock.ssl
          (let (result (SSL_connect sock.ssl))
            (cond
             ((and (fixnum? result) (fx> result 0)) (void))
             ((eq? result SSL_ERROR_WANT_READ)
              (if (__basic-socket-wait-input! sock)
                (loop)
                (raise-timeout ssl-connect "receive timeout")))
             ((eq? result SSL_ERROR_WANT_WRITE)
              (if (__basic-socket-wait-output! sock)
                (loop)
                (raise-timeout ssl-connect "send timeout")))
             (else
              (if (ssl-local-error? result)
                (raise-ssl-error ssl-connect result)
                (raise-ssl-handshake-error ssl-connect result))))))))))

(def (default-client-ssl-context)
  (force __default-client-ssl-context))

(def (insecure-client-ssl-context)
  (force __insecure-client-ssl-context))

(def __default-client-ssl-context
  (make-atomic-promise
   (lambda ()
     (check-pointer default-client-ssl-context (make-client-ssl-context)))))

(def __insecure-client-ssl-context
  (make-atomic-promise
   (lambda ()
     (check-pointer insecure-client-ssl-context (make-insecure-client-ssl-context)))))
