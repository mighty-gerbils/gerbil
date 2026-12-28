;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Loader RPCs, persistent uploads, and native module loading
(import :std/build-config)
(cond-expand
 (config-have-sqlite
  (import :std/test
          :std/error
          :std/interface
          :std/actor
          :std/io
          :std/crypto/random
          :std/misc/process
          :std/format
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
          (only-in :std/ensemble/client/modules upload-service-module!)
          ./loader)
  (export loader-test)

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

  (def (call-with-loader-hosts (directory : :string)
                               (proc      : :procedure)
                               config: (loader-config : LoaderConfig := (LoaderConfig)))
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
               ["/network" "/ensemble/actor" proto:/sys/loader proto:/actor/control])
              (for-each
               (lambda (protocol)
                 (ucan/CapabilityContext-add-input-anchor!
                  ca (ucan/CapabilityContext-grant! cb ucan/DELEGATE b a protocol expire)))
               ["/network" "/ensemble/actor"])
              (using (server (new-host b cb config: config resolver-config: #f
                                      listen: [(InetAddress localhost4 0)])
                             : Host)
                (unwind-protect
                  (using (client (new-host a ca config: config resolver-config: #f) : Host)
                    (unwind-protect
                      (using ((resolver (client.resolver) : Resolver)
                              (control (server.network-control) : NetworkControl)
                              (supervisor (server.supervisor) : Supervisor))
                        (resolver.add-host! b (control.listening))
                        (supervisor.start!
                         (new-loader-params loader-config directory: directory))
                        (thread-join!/error
                         (spawn/name 'loader-client
                           loader-client-thread client server proc a b)))
                      (client.close)))
                  (server.close))))
            (ucan/CapabilityContext-close ca)
            (ucan/CapabilityContext-close cb)))
        (store.close)))
    (void))

  (def (loader-client-thread (client : Host)
                                      (server : Host)
                                      (proc   : :procedure)
                                      (a      : :string)
                                      (b      : :string))
    => :void
    (call-with-host client
      (lambda ()
        (register-actor!)
        (proc client server (new-loader-client (Handle b actor:/sys/loader)) a b)))
    (void))


  (def (upload-names (loader : Loader))
    => List
    (map (lambda ((entry :- ModuleUpload)) entry.name) (loader.list-uploads)))

  (def (compile-fixture (directory : :string)
                        (name      : :string)
                        (code      : :string))
    => :u8vector
    (let ((source (path-expand (string-append name ".scm") directory))
          (object (path-expand (string-append name ".o1") directory)))
      (call-with-output-file source (cut display code <>))
      (invoke (path-expand "~~bin/gsc") ["-o" object source])
      (read-bytes object)))

  ;; Model a provisioned Server home copied from a different build target.
  (def (set-upload-arch! (directory : :string)
                         (name      : :string)
                         (arch      : :string))
    => :void
    (let (path (path-expand (string-append "uploads/" name "/metadata") directory))
      (using (metadata (call-with-file-reader path
                         (lambda (input) (call-with-buffered-reader input read-object)))
                       : ModuleUpload)
        (set! metadata.arch arch)
        (call-with-file-writer path
          (lambda (output)
            (call-with-buffered-writer output
              (lambda (writer) (write-object writer metadata))))))))

  (def loader-test
    (test-suite "Loader service"
      (test-case "uploaded application factory restores in a fresh Server process"
        (call-with-temporary-directory "service-deploy-"
          (lambda (dir)
            (let ((home (path-expand "server" dir)) (lib (path-expand "lib" dir))
                  (source (path-expand "service.ss" dir))
                  (name "/app/deploy-test/v0") (pass #u8(9 4)))
              (create-directory lib)
              (write-file-string source
                (string-append
                 "prelude: :gerbil/base\npackage: service-fixture\n(import :std/actor :std/sync/completion :std/ensemble/host/supervisor/interface)\n(export factory)\n"
                 (object->string
                  '(def (factory config)
                     (ActorParams name: "/app/deploy-test/v0"
                       run: (lambda (ready)
                              (completion-post! ready (void))
                              (let/cc done
                                (<- protocol: proto:/actor/control
                                    ((!Shutdown) (--> (!OK 'shutdown)) (done (void)))))))))))
              (invoke (path-expand "~~bin/gxc") ["-d" lib source])
              (create-server! "service.example" pass directory: home)
              (call-with-loader-hosts (service-directory actor:/sys/loader home)
                (lambda ((client : Host) remote (loader : Loader) a b)
                  (let (before (load-path))
                    (unwind-protect
                      (begin
                        (add-load-path! lib)
                        (using (spec (upload-service-module! loader ':service-fixture/service 'factory host: client)
                                     : ServiceModule)
                          (check (pair? spec.uploads) => #t)
                          (write-service-module! name spec home)))
                      (set-load-path! before)))))
              (invoke (path-expand "~~bin/gerbil")
                ["-e" (object->string
                       `(begin
                          (import :std/ensemble/server :std/ensemble/svc/sys/loader)
                          (using (server (new-server ,home ',pass system: [(cons actor:/sys/loader new-loader-params)]) : Server)
                            (unwind-protect
                              (unless (server.service ,name) (error "factory did not publish readiness"))
                              (server.close)))))])))))
      (test-case "metadata and configuration are readable and enforce limits"
        (using (config (read-object-from-string (format "%s" (LoaderConfig ttl: 60 max-transfers: 0 max-upload: 0))) : LoaderConfig)
          (check config.ttl => 60)
          (check config.max-transfers => 0)
          (check config.max-upload => 0))
        (check-exception (LoaderConfig ttl: 0) ContractViolation?)
        (check-exception (LoaderConfig ttl: .5) ContractViolation?)
        (check-exception (LoaderConfig max-transfers: -1) ContractViolation?)
        (check-exception (LoaderConfig max-upload: -1) ContractViolation?))

      (test-case "uploads persist service restart without loading and can be deleted"
        (call-with-temporary-directory "loader-test-"
          (lambda (dir)
            (call-with-loader-hosts dir
              (lambda ((client : Host) (server : Host) (loader : Loader) a b)
                (for-each
                 (lambda (encoding)
                   (let* ((name (symbol->string encoding))
                          (ticket (loader.upload name "test/unused" "unused-loader" "older-version" (system-type-string) 3 encoding: encoding)))
                     (upload-bytes client b ticket #u8(1 2 3))
                     (check-exception (upload-bytes client b ticket #u8(1 2 3)) exception?)))
                 '(none zlib))
                (check (upload-names loader) => ["none" "zlib"])
                (check-exception (loader.upload "none" "test/unused" "unused-loader" "older-version" (system-type-string) 3) ActorError?)
                (using (supervisor (server.supervisor) : Supervisor)
                  (supervisor.stop! actor:/sys/loader)
                  (supervisor.restart! actor:/sys/loader))
                (check (upload-names loader) => ["none" "zlib"])
                (using (metadata (car (loader.list-uploads)) : ModuleUpload)
                  (check metadata.module => "test/unused")
                  (check metadata.loader => "unused-loader")
                  (check metadata.version => "older-version")
                  (check metadata.arch => (system-type-string))
                  (check metadata.size => 3))
                (check-exception (loader.load-module "none") ActorError?)
                (check (not (assoc "test/unused" (list-modules))) => #t)
                (check (loader.delete-upload "none") => #t)
                (check (loader.delete-upload "none") => #f)
                (check (upload-names loader) => ["zlib"]))))))

      (test-case "short and oversized transfers publish nothing and release names"
        (call-with-temporary-directory "loader-test-"
          (lambda (dir)
            (call-with-loader-hosts dir
              (lambda ((client : Host) (server : Host) (loader : Loader) a b)
                (for-each
                 (lambda (encoding)
                   (for-each
                    (lambda (bytes)
                      (let (name (string-append (symbol->string encoding) (number->string (u8vector-length bytes))))
                        (check-exception
                         (upload-bytes client b (loader.upload name "test/unused" "unused" (gerbil-version-string) (system-type-string) 3 encoding: encoding) bytes)
                         exception?)))
                    [#u8(1) #u8(1 2 3 4)]))
                 '(none zlib))
                (check-exception
                 (loader.upload "foreign" "test/unused" "unused" (gerbil-version-string) "foreign-target" 1)
                 ActorError?)
                (check (loader.list-uploads) => [])
                (check-exception (loader.upload "../escape" "test/unused" "unused" "v" (system-type-string) 1) ActorError?)
                (check-exception (loader.delete-upload "../escape") ActorError?)
                (check-exception (loader.upload "empty" "test/unused" "" "v" (system-type-string) 1) ActorError?)
                (check-exception (loader.upload "big" "test/unused" "unused" "v" (system-type-string) 5) ActorError?))
              config: (LoaderConfig max-upload: 4)))))

      (test-case "pending expiry and shutdown discard staging but preserve completed uploads"
        (call-with-temporary-directory "loader-test-"
          (lambda (dir)
            (call-with-loader-hosts dir
              (lambda ((client : Host) (server : Host) (loader : Loader) a b)
                (upload-bytes client b (loader.upload "saved" "test/unused" "unused" "v" (system-type-string) 1) #u8(1))
                (loader.upload "pending" "test/unused" "unused" "v" (system-type-string) 1)
                (check-exception (loader.upload "second" "test/unused" "unused" "v" (system-type-string) 1) ActorError?)
                (check-exception (loader.delete-upload "pending") ActorError?)
                (thread-sleep! 3)
                (loader.upload "pending" "test/unused" "unused" "v" (system-type-string) 1)
                (using (supervisor (server.supervisor) : Supervisor)
                  (supervisor.stop! actor:/sys/loader)
                  (check (directory-files [path: (path-expand "uploads" dir) ignore-hidden: 'dot-and-dot-dot]) => ["saved"])
                  (supervisor.restart! actor:/sys/loader))
                (check (upload-names loader) => ["saved"]))
              config: (LoaderConfig ttl: 2 max-transfers: 1)))))

      (test-case "architecture is mandatory even with the load and reload version override"
        (call-with-temporary-directory "loader-version-test-"
          (lambda (dir)
            (let* ((marker (path-expand "version-marker" dir))
                   (first (compile-fixture dir "loader-version-first"
                            (object->string `(call-with-output-file ,marker (lambda (p) (display "first" p))))))
                   (second (compile-fixture dir "loader-version-second"
                             (object->string `(call-with-output-file ,marker (lambda (p) (display "second" p)))))))
              (call-with-loader-hosts (path-expand "home" dir)
                (lambda ((client : Host) (server : Host) (loader : Loader) a b)
                  (upload-bytes client b
                    (loader.upload "first" "test/loader-version" "loader-version-first.o1" "different-version" (system-type-string)
                                   (u8vector-length first)) first)
                  (check-exception (loader.load-module "first") ActorError?)
                  (check (file-exists? marker) => #f)
                  (set-upload-arch! (path-expand "home" dir) "first" "foreign-target")
                  (using (supervisor (server.supervisor) : Supervisor)
                    (supervisor.stop! actor:/sys/loader)
                    (supervisor.restart! actor:/sys/loader))
                  (check-exception (loader.load-module "first" check-version: #f) ActorError?)
                  (check (file-exists? marker) => #f)
                  (check (assoc "test/loader-version" (list-modules)) => #f)
                  (set-upload-arch! (path-expand "home" dir) "first" (system-type-string))
                  (loader.load-module "first" check-version: #f)
                  (check (call-with-input-file marker (cut read-line <> #f)) => "first")
                  (upload-bytes client b
                    (loader.upload "second" "test/loader-version" "loader-version-second.o1" "different-version" (system-type-string)
                                   (u8vector-length second)) second)
                  (check-exception (loader.reload-module "second") ActorError?)
                  (set-upload-arch! (path-expand "home" dir) "second" "foreign-target")
                  (let (registered (assoc "test/loader-version" (list-modules)))
                    (check-exception (loader.reload-module "second" check-version: #f) ActorError?)
                    (check (assoc "test/loader-version" (list-modules)) => registered))
                  (check (call-with-input-file marker (cut read-line <> #f)) => "first")
                  (set-upload-arch! (path-expand "home" dir) "second" (system-type-string))
                  (loader.reload-module "second" check-version: #f)
                  ;; Repeating the selected upload must retain the loaded artifact.
                  (loader.reload-module "second" check-version: #f)
                  (check (call-with-input-file marker (cut read-line <> #f)) => "second")))))))

      (test-case "raw loads use their loader name, enter runtime reflection, and survive artifact deletion"
        (call-with-temporary-directory "loader-test-"
          (lambda (dir)
            (let ((bytes (compile-fixture dir "ensemble-loader-fixture"
                          "(define ensemble-loader-fixture-value 123)"))
                  (home (path-expand "home" dir)))
              (call-with-loader-hosts home
                (lambda ((client : Host) (server : Host) (loader : Loader) a b)
                  (upload-bytes client b
                    (loader.upload "different-filename" "test/ensemble-loader-fixture" "ensemble-loader-fixture.o1" (gerbil-version-string) (system-type-string) (u8vector-length bytes)) bytes)
                  ;; Restart a separate runtime and explicitly load the persisted upload there.
                  (invoke (path-expand "~~bin/gerbil")
                    ["-e" (string-append
                            "(import :std/ensemble/svc/sys/loader/runtime) (loader-load-upload! "
                            (object->string (path-expand "uploads" home)) " \"different-filename\")")])
                  (let (paths (load-path))
                    (loader.load-module "different-filename")
                    (check (load-path) => paths))
                  (check (string? (cdr (assoc "test/ensemble-loader-fixture" (list-modules)))) => #t)
                  (check-exception (loader.load-module "different-filename") ActorError?)
                  (using (module (find (lambda ((entry :- LoadedModule))
                                        (string=? entry.name "test/ensemble-loader-fixture"))
                                      (loader.list-loaded-modules))
                                 : LoadedModule)
                    (check module.state => 'loaded)
                    (check (path-strip-directory module.path) => "artifact.o1"))
                  (check (loader.delete-upload "different-filename") => #t)
                  (check (string? (cdr (assoc "test/ensemble-loader-fixture" (list-modules)))) => #t)))))))

      (test-case "a failing initializer reports its error without claiming rollback or stopping Loader"
        (call-with-temporary-directory "loader-test-"
          (lambda (dir)
            (let (bytes (compile-fixture dir "ensemble-loader-failure" "(error \"load failed\")"))
              (call-with-loader-hosts (path-expand "home" dir)
                (lambda ((client : Host) (server : Host) (loader : Loader) a b)
                  (upload-bytes client b
                    (loader.upload "failure" "test/ensemble-loader-failure" "ensemble-loader-failure.o1" (gerbil-version-string) (system-type-string) (u8vector-length bytes)) bytes)
                  (check-exception (loader.load-module "failure") ActorError?)
                  (using (module (find (lambda ((entry :- LoadedModule))
                                        (string=? entry.name "test/ensemble-loader-failure"))
                                      (loader.list-loaded-modules))
                                 : LoadedModule)
                    (check module.state => 'error)
                    (check (and (string? module.error) (string-contains module.error "load failed")) ? values))
                  (check (upload-names loader) => ["failure"])
                  (check (loader.delete-upload "failure") => #t))))))))))
 (else (export)))
