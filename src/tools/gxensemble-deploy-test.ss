;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/build-config)
(cond-expand
 (config-have-sqlite
  (import (only-in :std/actor/message Handle-host)
          :std/error
          :std/format
          (only-in :gerbil/runtime/thread spawn-thread)
          :std/io
          :std/io/tempfile
          :std/net/address
          :std/os/device
          :std/os/flock
          (only-in :std/os/process start-process! Process ProcessExit)
          :std/sync/threads
          :std/time/timeout
          :std/ensemble/agent/proto
          :std/misc/process
          :std/string/misc
          :std/test
          :std/text/template
          :std/ensemble/client/util
          :std/ensemble/server/config
          (only-in :std/ensemble/server/release release-file-digest))
  (export deployment-test)

  (def dependency-template #<<GERBIL
(export message)
(def message ${message})

GERBIL
  )

  (def application-source #<<GERBIL
(import :std/actor :std/error :std/sync/completion :std/ensemble/host/supervisor/interface
              :std/os/pid :std/serde/interface :std/serde/deserialize ./dependency)
(export (struct-out SiteConfig) new-site-params)
(defclass SiteConfig ((suffix : :string)) final: #t)
(defobject-untaint SiteConfig)
(def (new-site-params (config : SiteConfig))
  (when (equal? message "broken") (raise-context-error new-site-params "broken dependency"))
  (ActorParams name: "/app/site/v0" run:
    (lambda (ready)
      (write-file-string "pid" (number->string (getpid)))
      (write-file-string "result" (string-append message config.suffix (read-file-string "www/index.html")))
      (completion-post! ready (void))
      (let/cc done (<- protocol: proto:/actor/control ,(@shutdown (done (void))))))))

GERBIL
  )

  ;; The native linker reports each undefined variable on fd 1 whenever it loads
  ;; the application, also in a replacement whose deploying command has exited.
  ;; There are enough of them to overflow the buffer of C stdout.
  (def undefined-references
    (string-append "(def (undefined-references)"
                   (string-join (map (cut format " (##deploy-test-undefined-%s)" <>) (iota 100)) "")
                   ")\n"))

  (def (without-linker-warnings output)
    (string-join (filter (lambda (line) (not (string-prefix? "*** WARNING -- Variable" line)))
                         (string-split output #\newline))
                 "\n"))

  (def declaration-source #<<GERBIL
prelude: :std/ensemble/server/lang
(import :deploy-test/site)
(defserver "site" (listen (InetAddress localhost4 0)) (announce (InetAddress localhost4 0))
  (aliases "declared") (registry)
  (service "/app/site/v0" (factory :deploy-test/site 'new-site-params)
    (content "public/" "www/")
    (config (SiteConfig suffix: "!"))))

GERBIL
  )

  (def deployment-test
    (test-suite "declarative local deployment"
      (test-case "cold publish reports a busy listener in the calling terminal"
        (call-with-temporary-directory "deploy-listen-"
          (lambda (dir)
            (def home (path-expand "server" dir))
            (def secret (path-expand "secret" dir))
            (def source (path-expand "site.ss" dir))
            (def operator (ClientConfig-identity
                           (create-client! "work" #u8(1) directory: (path-expand "profile" dir))))
            (write-file-u8vector secret #u8(7 19))
            (let (listener (open-tcp-server [server-address: "127.0.0.1:0"]))
              (unwind-protect!
                (begin
                  (write-template source #<<GERBIL
prelude: :std/ensemble/server/lang
(defserver site (listen (InetAddress localhost4 ${port})))
GERBIL
                    port: (number->string (socket-info-port-number (tcp-server-socket-info listener))))
                  (let (output (invoke (path-expand "~~bin/gerbil")
                                 ["ensemble" "server" "publish" "--operator" operator "--secret-file" secret
                                  "--home" home source]
                                 stdout-redirection: #t stderr-redirection: #t
                                 check-status: (lambda (status _) (check status ? positive?))))
                    (check output ? (cut string-contains <> "server failed before readiness: Address already in use"))))
                (close-port listener)
                (invoke (path-expand "~~bin/gerbil") ["ensemble" "server" "stop" home]))))))
      (test-case "a server outlives the terminal of the command that starts it"
        (call-with-temporary-directory "deploy-" ; a longer path is too long for a socket on macOS
          (lambda (dir)
            (def home (path-expand "server" dir))
            (def secret (path-expand "secret" dir))
            (def source (path-expand "site.ss" dir))
            (def operator (ClientConfig-identity
                           (create-client! "work" #u8(1) directory: (path-expand "profile" dir))))
            (write-file-u8vector secret #u8(7 19))
            (write-file-string source
              "prelude: :std/ensemble/server/lang\n(defserver site (listen (InetAddress localhost4 0)))\n")
            (unwind-protect!
              (begin
                ;; The command is the first process of its terminal, as with ssh -t. When
                ;; it ends, the system sends SIGHUP to what's left in the foreground.
                (using (command (start-process! (path-expand "~~bin/gerbil")
                                  ["gerbil" "ensemble" "server" "publish" "--operator" operator
                                   "--secret-file" secret "--home" home source]
                                  gxexec: #f terminal: #t)
                                : Process)
                  (unwind-protect!
                    (begin
                      (let (text (with-output-to-u8vector
                                   (lambda ()
                                     (using (output (command.stdout) : Reader)
                                       (let (buffer (make-u8vector 1000))
                                         (let loop ()
                                           (let (count (output.read buffer))
                                             (when (fxpositive? count)
                                               (write-subu8vector buffer 0 count)
                                               (loop)))))))))
                        (using (result (command.wait timeout: 60) : ProcessExit)
                          ;; the output tells why it failed
                          (check [result.code (if (eqv? result.code 0) "" (utf8->string text))] => [0 ""]))))
                    (command.close)))
                (thread-sleep! 1)
                ;; The lock is held as long as the server runs.
                (check-exception (open-output-file/lock (path-expand "server.lock" home) 0)
                                 timeout-error?)
                ;; It answers on its control socket too.
                (using (peer (unix-connect (UnixAddress (path-expand "deploy/control" home)))
                             : StreamSocket)
                  (unwind-protect!
                    (begin
                      (peer.set-input-timeout! (timeout->deadline 10))
                      (write-agent-message peer ["contact"])
                      (check (car (read-agent-message peer)) => "site"))
                    (peer.close))))
              (invoke (path-expand "~~bin/gerbil") ["ensemble" "server" "stop" home])))))
      (test-case "cold factory load, dependency-only change, no-op, drift and rollback"
        (call-with-temporary-directory "deploy-"
          (lambda (dir)
            (def home (path-expand "server" dir))
            (def lib (path-expand "lib" dir))
            (def source (path-expand "server.ss" dir))
            (def secret (path-expand "secret" dir))
            (def data (path-expand "svc/app/site/v0" home))
            (def profile (path-expand "profile" dir))
            (def operator (ClientConfig-identity (create-client! "work" #u8(1) directory: profile)))
            (def mirror (ClientConfig-identity
                         (create-client! "mirror" #u8(2) directory: (path-expand "mirror" dir))))
            ;; The application build path exists only in the bundling process.
            (def (build args)
              (invoke "env" [(string-append "GERBIL_LOADPATH=" lib ":" (path-expand "~~lib")) args ...]
                      stdout-redirection: #t))
            ;; SSH waits for EOF on both output streams before disconnecting.
            (def (cli args)
              (profile-cli ["server" args ...]))
            (def (profile-cli args)
              (invoke (path-expand "~~bin/gerbil") ["ensemble" "-p" "work" "--profile-dir" profile args ...]
                      stdout-redirection: #t stderr-redirection: #t))
            (def (package version)
              (build [(path-expand "~~bin/gerbil") "ensemble" "server" "bundle" source (path-expand version dir)]))
            (def (public name) (path-expand name (path-expand "public" dir)))
            (def (www name) (path-expand name (path-expand "www" data)))
            (def (bundle version)
              (write-template (path-expand "dependency.ss" dir) dependency-template
                message: (object->string version))
              (build [(path-expand "~~bin/gxc") "-d" lib (path-expand "dependency.ss" dir)])
              (unless (file-exists? (path-expand "deploy-test/site.ssi" lib))
                (build [(path-expand "~~bin/gxc") "-d" lib (path-expand "site.ss" dir)]))
              (package version))
            (def (pid) (read-file-string (path-expand "pid" data)))
            (def (home-command verb)
              (string-trim (cli [verb "--operator" operator "--secret-file" secret home])))
            ;; An older runner holds server.lock and closes unknown requests without a reply.
            (def (restart-old-runner)
              (let (path (path-expand "deploy/control" home))
                (when (file-exists? path #f) (delete-file path))
                (using (listener (unix-listen (UnixAddress path)) : ServerSocket)
                  (def (receive-request)
                    (listener.set-input-timeout! (timeout->deadline 10))
                    (using (peer (listener.accept) : StreamSocket)
                      (unwind-protect! (read-agent-message peer) (peer.close))))
                  (let* ((lock (open-output-file/lock (path-expand "server.lock" home)))
                         (worker (spawn-thread
                                  (lambda ()
                                    (unwind-protect!
                                      (let* ((probe (receive-request)) (stop (receive-request)))
                                        [probe stop])
                                      (listener.close)
                                      (device-close lock))))))
                    (unwind-protect!
                      (home-command "restart")
                      (check (thread-join!/error worker) => [["restart"] ["stop"]]))))))
            (def (plan version)
              (cli ["plan" "--home" home "--operator" operator (path-expand version dir)]))
            ;; Publishing loads the application in the calling process, too.
            (def (publish)
              (without-linker-warnings
               (build [(path-expand "~~bin/gerbil") "ensemble" "server" "publish"
                       "--project" dir "--home" home "--operator" operator
                       "--secret-file" secret "server.ss"])))
            (def (deploy version . opts)
              (string-trim (cli ["deploy" "--home" home "--operator" operator
                                 "--secret-file" secret opts ... (path-expand version dir)])))
            (def (check-membership)
              (using (config (read-server-config home) : ServerConfig)
                (check config.aliases => ["declared" "web" "garden"])
                (check (list-sort string<? (map Handle-host config.registries))
                       => (list-sort string<? [operator mirror]))))
            (write-file-string (path-expand "gerbil.pkg" dir) "(package: deploy-test)")
            (write-file-string (path-expand "site.ss" dir)
              (string-append application-source undefined-references))
            (write-file-string source declaration-source)
            (write-file-u8vector secret #u8(7 19))
            (create-directory lib)
            (create-directory* (public ".well-known"))
            (write-file-u8vector (public ".well-known/binary") #u8(0 42 255))
            (write-file-string (public "index.html") "garden")
            (write-file-string (public "old.txt") "old")
            (bundle "first")
            (for-each
             (lambda (name)
               (let (relative (string-append "deploy-test/" name ".o1"))
                 (check (release-file-digest (path-expand relative (path-expand "first/modules" dir)))
                        => (release-file-digest (path-expand relative lib)))))
             '("site" "dependency"))
            (check (plan "first") ? (cut string-contains <> "create"))
            (profile-cli ["addr" "set" "-a" "registries" "-a" "web" operator "inet4:127.0.0.1:1"])
            (profile-cli ["addr" "set" "-a" "registries" "-a" "backup" mirror "inet4:127.0.0.1:2"])
            (check-exception (deploy "first" "--publish-to" "unknown-registry") process-error?)
            (unwind-protect
              (let* ((did (deploy "first" "-a" "web" "--alias" "garden"
                                  "--publish-to" "registries" "--publish-to" "backup"))
                     (original-pid (pid)))
                (check-membership)
                (cli ["contact" "--save" home])
                (let (saved (cli ["list"]))
                  (check saved ? (cut string-contains <> "site"))
                  (check saved ? (cut string-contains <> home)))
                (let (preview (cli ["purge" "--server" "site"]))
                  (check preview ? (cut string-contains <> "WARNING: PERMANENT DATA LOSS"))
                  (check preview ? (cut string-contains <> did))
                  (check preview ? (cut string-contains <> home)))
                (check-exception (cli ["purge" "--server" "site" "--force"]) process-error?)
                (check (pid) => original-pid)
                (let (members (profile-cli ["addr" "lookup" "web"]))
                  (check members ? (cut string-contains <> operator))
                  (check members ? (cut string-contains <> did)))
                ;; Neither service appears in the declaration. A ready native
                ;; Server has initialized both with their default settings.
                (for-each (lambda (name)
                            (check (file-exists? (service-directory name home)) => #t)
                            (check (file-exists? (service-config-path name home)) => #f))
                          ["/sys/repl/v0" "/sys/exec/v0"])
                (check (home-command "restart") => did)
                (check (pid) => original-pid)
                (check did => (ServerConfig-identity (read-server-config home)))
                (check (read-file-string (path-expand "result" data)) => "first!garden")
                (check (read-file-u8vector (www ".well-known/binary")) => #u8(0 42 255))
                (write-file-string (path-expand "user-data" data) "keep")
                (check (plan "first") => "")
                (check (deploy "first") => did)
                (check-membership)
                (write-file-string (www "runtime.txt") "keep")
                (write-file-string (public "index.html") "greenhouse")
                (delete-file (public "old.txt"))
                (package "content-only")
                (let (changes (plan "content-only"))
                  (check changes ? (cut string-contains <> "www/index.html"))
                  (check changes ? (cut string-contains <> "www/old.txt")))
                (let (blob (path-expand (release-file-digest (public "index.html"))
                                        (path-expand "content-only/content" dir)))
                  (write-file-string blob "corrupt")
                  (check-exception (deploy "content-only") process-error?)
                  (check (plan "first") => "")
                  (write-file-string blob "greenhouse"))
                (check (deploy "content-only") => did)
                (check (plan "content-only") => "")
                (check (file-exists? (www "old.txt")) => #f)
                (check (read-file-string (www "index.html")) => "greenhouse")
                ;; Only startup writes result. A content-only deploy keeps the service running.
                (check (read-file-string (path-expand "result" data)) => "first!garden")
                (bundle "second")
                (check (plan "second") ? (cut string-contains <> "restart"))
                (let (output (publish))
                  (check output ? (cut string-contains <> "restart"))
                  (check output ? (cut string-contains <> did)))
                (check (string-trim (publish)) => did)
                (check (read-file-string (path-expand "result" data)) => "second!greenhouse")
                (check (pid) => original-pid)
                (check (home-command "revert") => did)
                (check (read-file-string (path-expand "result" data)) => "first!greenhouse")
                (check (home-command "revert") => did)
                (check (read-file-string (path-expand "result" data)) => "second!greenhouse")
                (check (pid) => original-pid)
                (check (read-file-string (path-expand "user-data" data)) => "keep")
                (write-file-string (public "index.html") "bad release")
                (delete-file (public ".well-known/binary"))
                (write-file-string (public "failed.txt") "temporary")
                (create-symbolic-link secret (public "link"))
                (check-exception (package "linked") process-error?)
                (check (file-exists? (path-expand "linked" dir)) => #f)
                (delete-file (public "link"))
                (bundle "broken")
                (check-exception (deploy "broken") process-error?)
                (check (plan "second") => "")
                (check (pid) => original-pid)
                (check (read-file-string (path-expand "result" data)) => "second!greenhouse")
                (check (read-file-string (www "index.html")) => "greenhouse")
                (check (read-file-u8vector (www ".well-known/binary")) => #u8(0 42 255))
                (check (file-exists? (www "failed.txt")) => #f)
                (check (read-file-string (www "runtime.txt")) => "keep")
                ;; Cold start uses the saved release, including its data and identity.
                (cli ["stop" "--server" "site"])
                (let (status (cli ["status" "--server" "site"]))
                  (check status ? (cut string-contains <> "stopped"))
                  (check status ? (cut string-contains <> did)))
                (check (string-trim (cli ["start" "--server" "site" "--secret-file" secret])) => did)
                (check (cli ["status" "--server" "site"]) ? (cut string-contains <> "running"))
                (check-exception (home-command "start") process-error?)
                (check (read-file-string (path-expand "user-data" data)) => "keep")
                ;; Starting the same release through deploy preserves the previous release.
                (cli ["stop" home])
                (check (string-trim (plan "second")) => "(start)")
                (check (deploy "second") => did)
                (check (home-command "revert") => did)
                (check (read-file-string (path-expand "result" data)) => "first!greenhouse")
                (check (home-command "revert") => did)
                (cli ["stop" home])
                (check (restart-old-runner) => did)
                (check (read-file-string (path-expand "result" data)) => "second!greenhouse")
                ;; A service manager starts the selected release using its own credential.
                (cli ["stop" home])
                (check-exception (home-command "restart") process-error?)
                (let (child (open-process [path: (path-expand "~~bin/gerbil")
                                           arguments: ["ensemble" "server" "boot" "--secret-file" secret home]
                                           stdout-redirection: #t stderr-redirection: #f]))
                  (unwind-protect!
                    (begin
                      ;; A foreground boot can also print native linker diagnostics.
                      (check (let loop ()
                               (let (line (read-line child))
                                 (cond ((eof-object? line) #f)
                                       ((equal? line "ready") #t)
                                       (else (loop)))))
                             => #t)
                      (let (managed-pid (pid))
                        (check (string-trim (cli ["restart" "--operator" operator home])) => did)
                        (check (pid) => managed-pid)
                        (check (read-file-string (path-expand "result" data)) => "second!greenhouse")))
                    (cli ["stop" home])
                    (process-status child)
                    (close-port child)))
                (write-file-string (www "index.html") "manual edit")
                (check-exception (plan "second") process-error?)
                (write-file-string (www "index.html") "greenhouse")
                (write-file-string (service-config-path "/app/site/v0" home) "manual edit")
                (check-exception (plan "second") process-error?)
                (check-exception (cli ["purge" "--did" mirror "--force" home]) process-error?)
                (check-exception (cli ["purge" "--force" home]) process-error?)
                (create-symbolic-link secret (path-expand "external-secret" data))
                (cli ["purge" "--server" "site"])
                (check (read-file-string (path-expand "user-data" data)) => "keep")
                (cli ["purge" "--server" "site" "--force"])
                (check (file-exists? home #f) => #f)
                (check (read-file-u8vector secret) => #u8(7 19)))
              (when (file-exists? home) (cli ["stop" home])))))))))

 (else))
