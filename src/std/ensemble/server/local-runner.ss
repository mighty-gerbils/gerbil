;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Local deployment process. The parent sends unlock bytes through stdin and
;;; receives readiness only after the supervised applications have started.
(import :std/encoding/base64
        :std/error
        :std/io
        :std/misc/ports
        :std/net/address
        :std/os/exec
        :std/sync/threads
        :std/ensemble/agent/proto
        :std/ensemble/keystore/crypto
        (only-in :std/ensemble/svc/sys/cap/interface Cap CapVerification Cap-verify Cap-principals Cap-add-output-anchor!)
        (only-in :std/ensemble/ucan/interface Token DELEGATE)
        (only-in :std/ensemble/ucan/util unmarshal-token)
        (only-in :std/ensemble/svc/sys/cap actor:/sys/cap new-cap-params)
        :std/ensemble/svc/sys/control
        :std/ensemble/svc/sys/exec
        :std/ensemble/svc/sys/fs
        :std/ensemble/svc/sys/inspect
        :std/ensemble/svc/sys/loader
        :std/ensemble/svc/sys/repl
        :std/ensemble/svc/sys/resolver
        (only-in ./config service-config-path read-server-config ServerConfig)
        ./interface
        ./runner
        ./server
        (only-in ./util call-with-server-keystore))
(export main)

(def (control-thread (server : Server) (listener : ServerSocket) credential)
  (call-with-server server
    (lambda ()
      (using (control (new-control-client (server.service actor:/sys/control)) : Control)
        (let loop ()
          (using (peer (listener.accept) : StreamSocket)
            (unwind-protect!
              (match (try (read-agent-message peer) (catch (_) #f))
                (["enroll" did encoded]
                 (write-agent-message peer
                   (try (enroll-server! server did encoded) ["ok"]
                        (catch (e) ["error" (exception->string e)]))))
                (["contact"]
                 (using (config (read-server-config (server.directory)) : ServerConfig)
                   (write-agent-message peer
                     [(server.name) config.identity (map address->string (server.announce))
                      (server.aliases) (pair? config.registries)])))
                (["credential?"]
                 (using (writer (peer.writer) : Writer)
                   (writer.write (if credential #u8(1) #u8(0)))))
                (["stop"] (control.shutdown!))
                (["restart"]
                 (using (writer (peer.writer) : Writer) (writer.write #u8(1)))
                 (control.restart!))
                (_ (void)))
              (peer.close)))
          (loop))))))

;; Enrollment is restricted to the private deployment socket. Check every
;; delegation against this Server's existing trust roots before installing any.
(def (enroll-server! (server : Server) (did : :string) (encoded : List))
  (using (cap (server.capabilities) : Cap)
    (unless (member did (cap.principals))
      (raise-bad-argument enroll-server! "local server DID" did))
    (let (tokens (map (lambda (text) (unmarshal-token (base64-decode text))) encoded))
      (for-each
       (lambda ((token : Token))
         (using (result (cap.verify token) : CapVerification)
           (unless (and result.valid? (fx= token.type DELEGATE) (equal? token.audience did))
             (raise-contract-violation enroll-server! "expected a trusted delegation for this server"))))
       tokens)
      (for-each (lambda (token) (cap.add-output-anchor! token)) tokens))))

(def (restart-peer home)
  (let (path (path-expand "deploy/restart" home))
    (check-agent-directory! path)
    (unix-connect (UnixAddress path))))

;; A restart is accepted only while a credential supplier is listening.
(def (check-restart home credential)
  (if (and credential (not (file-exists? (path-expand "deploy/restart" home) #f)))
    (let (secret (read-file-u8vector credential))
      (unwind-protect! (call-with-server-keystore home secret void) (wipe-keystore-bytes! secret)))
    (using (peer (restart-peer home) : StreamSocket)
      (unwind-protect! (write-agent-message peer ["prepare"]) (peer.close)))))

(def (restart-secret (peer : StreamSocket) credential)
  (write-agent-message peer ["start"])
  (match (read-agent-message peer)
    (["host-credential"] (read-file-u8vector credential))
    (["unlock" (? fixnum? length)]
     (let (bytes (make-u8vector length))
       (try
        (using (reader (peer.reader) : Reader)
          (unless (= length (reader.read bytes 0 length length))
            (raise-io-error restart-secret "truncated unlock bytes"))
          bytes)
        (catch (e) (wipe-keystore-bytes! bytes) (raise e)))))
    (else (raise-io-error restart-secret "expected unlock frame"))))

(def (main home (mode #f) (credential #f))
  (let* ((ready (current-output-port))
         (path (path-expand "deploy/control" home))
         (executable (path-expand "~~bin/gxrun"))
         (arguments ["std/ensemble/server/local-runner" home "restart" (if credential [credential] []) ...])
         (environment (map (lambda (entry) (string-append (car entry) "=" (cdr entry)))
                           (get-environment-variables))))
    (check-agent-directory! path)
    (using (peer (and (equal? mode "restart")
                      (or (not credential) (file-exists? (path-expand "deploy/restart" home) #f))
                      (restart-peer home)) :? StreamSocket)
      (let (ready? #f)
        (exit
         (try
          ;; The Server outlives the command that starts it, and that command's terminal.
          ;; A restart keeps the session. A foreground boot stays in its launcher's.
          (unless (or mode credential) (setsid))
          (call-with-output-file [path: (path-expand "deploy/runner.log" home) append: #t]
            (lambda (log)
              (parameterize ((current-output-port log) (current-error-port log))
                (using (runner
                        (let (secret (cond (peer (restart-secret peer credential))
                                            (credential (read-file-u8vector credential))
                                            (else (read-all-as-u8vector (current-input-port)))))
                          (unwind-protect!
                            (new-server-runner home secret
                              check-restart: (lambda (_) (check-restart home credential))
                              launch: (ServerLaunch executable: executable arguments: arguments
                                                    environment: environment)
                              system: [(cons actor:/sys/cap new-cap-params)
                                       (cons actor:/sys/fs new-fs-params)
                                       (cons actor:/sys/loader new-loader-params)
                                       (cons actor:/sys/inspect new-inspect-params)
                                       (cons actor:/sys/resolver new-resolver-params)
                                       (cons actor:/sys/exec new-exec-params)
                                       (cons actor:/sys/repl new-repl-params)])
                            (wipe-keystore-bytes! secret)))
                        : ServerRunner)
                  (unwind-protect!
                    (begin
                      (when (file-exists? path #f) (delete-file path))
                      (using (listener (unix-listen (UnixAddress path)) : ServerSocket)
                        (unwind-protect!
                          (begin
                            (spawn/name 'deploy-control (cut control-thread (runner.server) listener credential))
                            (if peer
                              (begin (write-agent-message peer ["ready"]) (peer.close))
                              (unless (and credential (equal? mode "restart"))
                                (display "ready\n" ready) (force-output ready)))
                            ;; The launcher already redirected stderr to runner.log. Send
                            ;; native diagnostics there too, including after exec, before
                            ;; the next write to the readiness pipe can raise SIGPIPE.
                            ;; A foreground boot keeps its service manager's stdout.
                            (unless credential (dup2 2 1))
                            (set! ready? #t)
                            (runner.run))
                          (listener.close))))
                    (runner.close))))))
          (catch (e)
            (when (and (not mode) (not ready?))
              (display "failed\n" ready)
              (display (if (Error? e) (Error-message e) (exception->string e)) ready)
              (force-output ready))
            (when (and peer (not ready?))
              ;; Rollback needs a fresh runtime even if module initialization failed halfway.
              (write-agent-message peer ["failed" (exception->string e)])
              (when (equal? (read-agent-message peer) '("retry"))
                (peer.close)
                (execve executable (cons executable arguments) environment)))
            (raise e))
          (finally (when peer (peer.close)))))))))
