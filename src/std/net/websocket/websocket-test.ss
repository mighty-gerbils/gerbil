(import :std/test
        :std/error
        :std/net/http/server
        :std/net/address
        :std/log
        :std/sync/barrier
        ./api
        ./socket)
(export websocket-test test-setup! test-cleanup!)

(def server #f)
(def server-address "127.0.0.1:29998")
(def listen-address (string-append "inet4:" server-address))

(def (test-setup!)
  (set! server
    (new-http-server
     (ServerConfig
      mux: (new-static-mux
            path: "/binary" (websocket-request-handler ws-echo car)
            path: "/text" (websocket-request-handler ws-echo))
      log: (stderr-log-sink)
      listen: [listen-address])))
  (using (server : Server)
    (server.start!)))

(def (test-cleanup!)
  (when server
    (using (server : Server)
      (server.stop!))
    (set! server #f)))

(def websocket-test
  (test-suite "websocket"
    (test-case "echo binary"
      (using (ws (websocket-connect (string-append "ws://" server-address "/binary")) : WebSocket)
        (let* ((payload '#u8(1 2 3))
               (expected (u8vector-copy payload)))
          (ws.send (BinaryMessage payload))
          (using (reply (ws.recv) : Message)
            (check (message-data reply) => expected)
            (check reply.type => +message-binary+))
          (ws.send (CloseMessage "goodbye"))
          (ws.close))))

    (test-case "echo text"
      (using (ws (websocket-connect (string-append "ws://" server-address "/text")) : WebSocket)
        (let* ((payload "hello")
               (expected (string->utf8 payload)))
          (ws.send (TextMessage payload))
          (using (reply (ws.recv) : Message)
            (check (message-data reply) => expected)
            (check reply.type => +message-text+))
          (ws.send (CloseMessage "goodbye"))
          (ws.close))))

    (test-case "select protocol"
      (using (ws (websocket-connect (string-append "ws://" server-address "/text")
                                    protocol: "proto-a,proto-b") : WebSocket)
        (check (ws.protocol) => "proto-a")
        (ws.send (CloseMessage "goodbye"))
        (ws.close)))

    (test-case "SMP concurrent websocket close vs recv/send"
      (let* ((vm-cores (##current-vm-processor-count))
             (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                            (let ((v (and s (string->number s))))
                              (if (and (fixnum? v) (fx> v 0)) v 0))))
             (cores (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
             (nworkers (fx* 2 cores)))
        (let loop ((round 0))
          (when (fx< round 4)
            (using (ws (websocket-connect (string-append "ws://" server-address "/text")) : WebSocket)
              (let* ((bar (make-barrier (fx+ nworkers 1)))
                     (workers
                      (let mk ((i 0) (acc []))
                        (if (fx< i nworkers)
                          (mk (fx+ i 1)
                              (cons
                               (spawn/name `(smp-ws-w ,round ,i)
                                 (lambda ()
                                   (barrier-post! bar)
                                   (barrier-wait! bar)
                                   (with-catch
                                    (lambda (_) 'ok)
                                    (lambda ()
                                      (cond
                                       ((fx= (fxmodulo i 3) 0)
                                        (ws.recv))
                                       ((fx= (fxmodulo i 3) 1)
                                        (ws.send (TextMessage "ping")))
                                       (else
                                        (ws.close)))
                                      'ok))))
                               acc))
                          acc))))
                (barrier-post! bar)
                (barrier-wait! bar)
                (for-each (lambda (th) (check (thread-join! th 5.0) => 'ok)) workers)
                ;; Idempotent close + post-close send/recv cleanly raise io-closed-error?
                (ws.close)
                (check-exception (ws.send (TextMessage "after-close")) io-closed-error?)
                (check-exception (ws.recv) io-closed-error?)))
            (loop (fx+ round 1))))))))

(def (ws-echo ws)
  (using (ws : WebSocket)
    (let lp ()
      (using (next (ws.recv) : Message)
        (if (eq? next.type +message-close+)
          (ws.close)
          (begin
            (ws.send next)
            (lp)))))))