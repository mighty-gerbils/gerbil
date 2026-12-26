;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Filesystem RPCs and uploads over real Host streams
(import :std/build-config)
(cond-expand
 (config-have-sqlite
  (import :std/test
          :std/error
          :std/interface
          :std/actor
          :std/io
          :std/crypto/random
          :std/encoding/zlib
          :std/sync/threads
          :std/time/time
          :std/net/address
          :std/ensemble/keystore/interface
          :std/ensemble/keystore/memory
          (prefix-in :std/ensemble/ucan/interface ucan/)
          (prefix-in :std/ensemble/ucan/ext ucan/)
          (only-in :std/ensemble/ucan/context open-capability-context)
          :std/ensemble/host/api
          :std/ensemble/svc/proto/data
          :std/ensemble/server
          :std/ensemble/server/util
          ./fs)
  (export fs-test)

  (def (write-bytes (path : :string) (bytes : :u8vector))
    => :void
    (call-with-file-writer path (lambda ((writer : Writer)) (writer.write bytes)))
    (void))

  (def (read-bytes (path : :string))
    => :u8vector
    (call-with-file-reader path read-all-from-reader))

  (def (upload-bytes (client : Host) (server : :string) (ticket : DataTransfer) (bytes : :u8vector))
    => :void
    (using (reader (Reader (open-buffered-reader bytes)) : Reader)
      (unwind-protect! (send-data! client server ticket reader) (reader.close))))

  (def (call-with-fs-hosts (directory : :string)
                               (proc      : :procedure)
                               config: (fs-config : FSConfig := (FSConfig roots: [(FSRootConfig directory: ".")])))
    => :void
    (using (store (make-memory-keystore #u8(1 2 3)) : Keystore)
      (unwind-protect
        (using ((ca (open-capability-context ":memory:" store) : ucan/CapabilityContext)
                (cb (open-capability-context ":memory:" store) : ucan/CapabilityContext))
          (unwind-protect
            (let ((a (store.generate-key!)) (b (store.generate-key!))
                  (expire (+ (current-time-seconds) 7200))
                  (config (normalize-host-config (HostConfig memory-budget: (expt 2 28))
                                                  max-connections: 8 max-streams: 16)))
              (ucan/CapabilityContext-add-root! ca a)
              (ucan/CapabilityContext-add-root! cb b)
              (for-each
               (lambda (protocol)
                 (ucan/CapabilityContext-add-input-anchor!
                  cb (ucan/CapabilityContext-grant! ca ucan/DELEGATE a b protocol expire)))
               ["/network" "/ensemble/actor" proto:/sys/fs proto:/actor/control])
              (for-each
               (lambda (protocol)
                 (ucan/CapabilityContext-add-input-anchor!
                  ca (ucan/CapabilityContext-grant! cb ucan/DELEGATE b a protocol expire)))
               ["/network" "/ensemble/actor"])
              (using (server (new-host b cb config: config resolver-config: #f
                                      listen: [(InetAddress localhost4 0)]) : Host)
                (unwind-protect
                  (using (client (new-host a ca config: config resolver-config: #f) : Host)
                    (unwind-protect
                      (using ((resolver (client.resolver) : Resolver)
                              (control (server.network-control) : NetworkControl)
                              (supervisor (server.supervisor) : Supervisor))
                        (resolver.add-host! b (control.listening))
                        (supervisor.start!
                         (new-fs-params fs-config directory: directory))
                        (thread-join!/error
                         (spawn/name 'fs-client
                           fs-client-thread client server proc a b)))
                      (client.close)))
                  (server.close))))
            (ucan/CapabilityContext-close ca)
            (ucan/CapabilityContext-close cb)))
        (store.close)))
    (void))

  (def (fs-client-thread (client : Host)
                                      (server : Host)
                                      (proc   : :procedure)
                                      (a      : :string)
                                      (b      : :string))
    => :void
    (call-with-host client
      (lambda ()
        (register-actor!)
        (proc client server (new-fs-client (Handle b actor:/sys/fs)) a b)))
    (void))

  (def fs-test
    (test-suite "Filesystem service"
      (test-case "plain and compressed uploads publish before success, then download once"
        (call-with-temporary-directory "fs-test-"
          (lambda (dir)
            (call-with-fs-hosts dir
              (lambda ((client : Host) (server : Host) (fs : FS) a b)
                (for-each
                 (lambda (encoding)
                   (for-each
                    (lambda (bytes)
                      (let (ticket (fs.put-file "share" "payload" (u8vector-length bytes) encoding: encoding))
                        (upload-bytes client b ticket bytes)
                        (check (read-bytes (path-expand "payload" dir)) => bytes)
                        (check-exception (upload-bytes client b ticket bytes) exception?))
                      (using ((download (fs.get-file "share" "payload" encoding: encoding) : FSDownload)
                              (reader (open-data-reader client b download.transfer) : Reader))
                        (unwind-protect!
                          (check (read-all-from-reader reader) => bytes)
                          (reader.close))))
                    [#u8() (random-bytes 200000)]))
                 '(none zlib))
                (check (map (lambda ((entry :- FSEntry)) entry.name) (fs.list "share")) => ["payload"]))))))

      (test-case "failed, oversized and truncated compressed uploads preserve the old destination"
        (call-with-temporary-directory "fs-test-"
          (lambda (dir)
            (let (file (path-expand "payload" dir))
              (write-bytes file #u8(9 8 7))
              (call-with-fs-hosts dir
                (lambda ((client : Host) (server : Host) (fs : FS) a b)
                  (for-each
                   (lambda (encoding)
                     (for-each
                      (lambda (bytes)
                        (check-exception
                         (upload-bytes client b (fs.put-file "share" "payload" 3 encoding: encoding) bytes)
                         exception?)
                        (check (read-bytes file) => #u8(9 8 7)))
                      [#u8(1) #u8(1 2 3 4)]))
                   '(none zlib))
                  (using ((ticket (fs.put-file "share" "payload" 3 encoding: 'zlib) : DataTransfer)
                          (control (client.network-control) : NetworkControl)
                          (stream (control.open-stream! b ticket.protocol ticket.token expire: ticket.token.expire) : Stream)
                          (writer (stream.writer) : Writer)
                          (reader (stream.reader) : Reader))
                    (unwind-protect!
                      (let (bytes (compress #u8(1 2 3)))
                        (writer.write bytes 0 (- (u8vector-length bytes) 2))
                        (writer.close)
                        (check-exception (reader.read (make-u8vector 1) 0 1 1) exception?)
                        (check (read-bytes file) => #u8(9 8 7)))
                      (stream.close)))
                  (check (map (lambda ((entry :- FSEntry)) entry.name) (fs.list "share")) => ["payload"])))))))

      (test-case "roots, path policy, recursive deletion, limits and upload reservations"
        (call-with-temporary-directory "fs-test-"
          (lambda (dir)
            (create-directory (path-expand "readonly" dir))
            (create-directory (path-expand "tree" dir))
            (call-with-fs-hosts dir
              (lambda ((client : Host) (server : Host) (fs : FS) a b)
                (check (length (fs.roots)) => 2)
                (check-exception (fs.mkdir "ro" "x") ActorError?)
                (check-exception (fs.touch "ro" "x") ActorError?)
                (check-exception (fs.put-file "ro" "x" 1) ActorError?)
                (check-exception (fs.delete "share" "" recursive: #t) ActorError?)
                (check-exception (fs.mkdir "share" "../outside") ActorError?)
                (check-exception (fs.get-file "share" "/etc/passwd") ActorError?)
                (create-symbolic-link dir (path-expand "link" dir))
                (check-exception (fs.mkdir "share" "link/escape") ActorError?)
                (check-exception (fs.get-file "share" "link") ActorError?)
                (check-exception (fs.touch "share" "link") ActorError?)
                (check (fs.delete "share" "link" recursive: #t) => #t)
                (check (file-exists? dir) => #t)
                (check-exception (fs.put-file "share" "big" 5) ActorError?)
                (let (ticket (fs.put-file "share" "tree/file" 3))
                  (check-exception (fs.put-file "share" "tree/file" 3) ActorError?)
                  (check-exception (fs.touch "share" "tree/file") ActorError?)
                  (check-exception (fs.delete "share" "tree" recursive: #t) ActorError?)
                  (upload-bytes client b ticket #u8(1 2 3)))
                (fs.touch "share" "tree/file")
                (check (read-bytes (path-expand "tree/file" dir)) => #u8(1 2 3))
                (fs.touch "share" "tree/placeholder")
                (check (read-bytes (path-expand "tree/placeholder" dir)) => #u8())
                (check-exception (fs.touch "share" "tree") ActorError?)
                (fs.mkdir "share" "tree/sub")
                (check-exception (fs.delete "share" "tree") ActorError?)
                (check (fs.delete "share" "tree" recursive: #t) => #t)
                (check (fs.delete "share" "missing") => #f)
                (check (fs.delete "share" "missing/child") => #f)
                (check (fs.stat "share" "missing/child") => #f)
                (check (fs.stat "share" "missing") => #f))
              config: (FSConfig max-upload: 4
                        roots: [(FSRootConfig directory: ".")
                                (FSRootConfig name: "ro" directory: "readonly" read-only: #t)])))))

      (test-case "names that begin with a tilde are literal"
        ;; HOME is a temporary directory until the root is gone too, so that
        ;; nothing that expands a tilde can reach the real one.
        (call-with-temporary-directory "fs-home-"
          (lambda (home)
            (let (old-home (getenv "HOME"))
              (def (names files)
                (list-sort string<? (map (lambda ((entry :- FSEntry)) entry.name) files)))
              (def (attempt thunk)
                (try (thunk) (catch (ActorError? _) 'error)))
              (write-bytes (path-expand "private" home) #u8(1 2 3))
              ;; Everything below that could go wrong does so in this directory.
              (setenv "HOME" home)
              (unwind-protect
                (call-with-temporary-directory "fs-test-"
                  (lambda (root)
                    (call-with-fs-hosts root
                      (lambda ((client : Host) (server : Host) (fs : FS) a b)
                        (for-each
                         (lambda (name)
                           (check [name (attempt (lambda () (names (fs.list "share" name))))] => [name 'error])
                           (check [name (attempt (lambda () (fs.stat "share" name)))] => [name #f]))
                         ["~" "~root" "~~"])
                        (check-exception (fs.get-file "share" "~/private") ActorError?)
                        (check-exception (fs.put-file "share" "~/new" 1) ActorError?)
                        (check-exception (fs.touch "share" "~/new") ActorError?)
                        (check-exception (fs.mkdir "share" "~/new") ActorError?)
                        (check (fs.delete "share" "~/private") => #f)
                        (check (fs.delete "share" "~" recursive: #t) => #f)
                        (check (directory-files home) => ["private"])
                        ;; They are ordinary names in the root, at any depth.
                        (fs.mkdir "share" "tree")
                        (fs.mkdir "share" "tree/~")
                        (upload-bytes client b (fs.put-file "share" "tree/~/file" 2) #u8(7 8))
                        (fs.touch "share" "tree/~no-such-user")
                        (check (read-bytes (string-append root "/tree/~/file")) => #u8(7 8))
                        (check (names (fs.list "share" "tree")) => ["~" "~no-such-user"])
                        (check (names (fs.list "share" "tree/~")) => ["file"])
                        (using ((download (fs.get-file "share" "tree/~/file") : FSDownload)
                                (reader (open-data-reader client b download.transfer) : Reader))
                          (unwind-protect!
                            (check (read-all-from-reader reader) => #u8(7 8))
                            (reader.close)))
                        (create-symbolic-link home (string-append root "/tree/link"))
                        (check-exception (fs.delete "share" "tree") ActorError?)
                        (check (fs.delete "share" "tree" recursive: #t) => #t)
                        (check (directory-files root) => [])
                        (check (directory-files home) => ["private"])))))
                (setenv "HOME" old-home))))))

      (test-case "expiry and service stop discard unclaimed uploads and release reservations"
        (call-with-temporary-directory "fs-test-"
          (lambda (dir)
            (call-with-fs-hosts dir
              (lambda ((client : Host) (server : Host) (fs : FS) a b)
                (fs.put-file "share" "pending" 1)
                (check-exception (fs.put-file "share" "second" 1) ActorError?)
                (thread-sleep! 2)
                (using (status (fs.status) : FSStatus) (check status.pending => 0))
                (check (directory-files dir) => [])
                (fs.put-file "share" "pending" 1)
                (using (supervisor (server.supervisor) : Supervisor)
                  (supervisor.stop! actor:/sys/fs)
                  (check (directory-files dir) => [])
                  (supervisor.restart! actor:/sys/fs))
                (upload-bytes client b (fs.put-file "share" "pending" 1) #u8(1)))
              config: (FSConfig roots: [(FSRootConfig directory: ".")] ttl: 1 max-transfers: 1)))))

      (test-case "stopping an active upload aborts IO and keeps the previous file"
        (call-with-temporary-directory "fs-test-"
          (lambda (dir)
            (write-bytes (path-expand "payload" dir) #u8(9))
            (call-with-fs-hosts dir
              (lambda ((client : Host) (server : Host) (fs : FS) a b)
                (using ((ticket (fs.put-file "share" "payload" 10) : DataTransfer)
                        (control (client.network-control) : NetworkControl)
                        (stream (control.open-stream! b ticket.protocol ticket.token expire: ticket.token.expire) : Stream)
                        (writer (stream.writer) : Writer)
                        (reader (stream.reader) : Reader)
                        (supervisor (server.supervisor) : Supervisor))
                  (unwind-protect!
                    (begin
                      (writer.write #u8(1 2))
                      (let (deadline (+ (##current-time-point) 5))
                        (let loop ()
                          (using (status (fs.status) : FSStatus)
                            (unless (fx= status.active 1)
                              (when (> (##current-time-point) deadline) (error "upload did not start"))
                              (thread-sleep! .001)
                              (loop)))))
                      (supervisor.stop! actor:/sys/fs)
                      (check-exception (reader.read (make-u8vector 1) 0 1 1) exception?)
                      (check (read-bytes (path-expand "payload" dir)) => #u8(9))
                      (check (directory-files dir) => ["payload"]))
                    (stream.close))))))))

      (test-case "listing limits are explicit and failed publication releases staging"
        (call-with-temporary-directory "fs-test-"
          (lambda (dir)
            (call-with-fs-hosts dir
              (lambda ((client : Host) (server : Host) (fs : FS) a b)
                (let (ticket (fs.put-file "share" "payload" 1))
                  ;; Simulate a local service changing the destination before commit.
                  (create-directory (path-expand "payload" dir))
                  (check-exception (upload-bytes client b ticket #u8(1)) exception?)
                  (check (directory-files dir) => ["payload"]))
                (fs.mkdir "share" "another")
                (check-exception (fs.list "share") ActorError?)
                (check (fs.delete "share" "another") => #t)
                (check (length (fs.list "share")) => 1))
              config: (FSConfig roots: [(FSRootConfig directory: ".")] max-entries: 1)))))

      (test-case "Server supplies the default shared root across service restart"
        (call-with-temporary-directory "fs-server-"
          (lambda (dir)
            (let ((home (path-expand "home" dir)) (passphrase #u8(1 2 3)))
              (using (config (create-server! "fs.test" passphrase directory: home) : ServerConfig)
                (set! config.host-config.memory-budget (expt 2 27))
                (write-server-config! home config))
              (using (server (new-server home passphrase logger-on-error: void
                              system: [(cons actor:/sys/fs new-fs-params)]) : Server)
                (unwind-protect
                  (call-with-server server
                    (lambda ()
                      (using ((host (server.host) : Host)
                              (supervisor (host.supervisor) : Supervisor)
                              (child (supervisor.lookup actor:/sys/fs) : ChildStatus)
                              (fs (new-fs-client child.actor) : FS))
                        (fs.mkdir "share" "artifacts")
                        (check (file-exists? (path-expand "artifacts" (server-share-path))) => #t)
                        (server.restart! actor:/sys/fs)
                        (using ((child (supervisor.lookup actor:/sys/fs) : ChildStatus)
                                (fs (new-fs-client child.actor) : FS)
                                (entry (fs.stat "share" "artifacts") : FSEntry))
                          (check entry.kind => 'directory)))))
                  (server.close))))))))))
 (else (export)))
