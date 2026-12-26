;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Native executions through the Server and an authenticated remote Host
(import :std/build-config)
(cond-expand
 (config-have-sqlite
  (import :std/test :std/actor :std/error :std/io :std/os/signal :std/os/error
          :std/os/process
          (only-in :std/format read-object-from-string)
          (only-in :std/misc/process invoke)
          (only-in :std/ensemble/client/modules upload-exec-module!)
          :std/ensemble/address
          :std/net/address :std/sync/threads :std/time/time
          :std/ensemble/server :std/ensemble/server/util :std/ensemble/host/api
          :std/ensemble/keystore/interface :std/ensemble/keystore/memory
          (only-in :std/ensemble/host/supervisor/interface SupervisorConfig)
          (prefix-in :std/ensemble/ucan/interface ucan/)
          (prefix-in :std/ensemble/ucan/ext ucan/)
          (only-in :std/ensemble/ucan/context open-capability-context)
          (only-in :std/ensemble/ucan/did public-key-bytes->did DID-KEY-ED25519-code)
          ./cap ./control
          (only-in ./exec/group execution-start-order execution-replica-count)
          ./exec ./fs)
  (export exec-test with-exec-server)

  (def true-program
    (if (file-exists? "/bin/true") "/bin/true" "/usr/bin/true"))
  (def false-program
    (if (file-exists? "/bin/false") "/bin/false" "/usr/bin/false"))

  (def (add-grants! (issuer : ucan/CapabilityContext) (receiver : ucan/CapabilityContext)
                    from to protocols)
    (for-each
     (lambda (protocol)
       (ucan/CapabilityContext-add-input-anchor! receiver
         (ucan/CapabilityContext-grant! issuer ucan/DELEGATE from to protocol
                                        (+ (current-time-seconds) 7200))))
     protocols))

  (def (test-host-config)
    (normalize-host-config (HostConfig memory-budget: (expt 2 28))
                           max-connections: 8 max-streams: 16))

  (def (with-exec-temp-dir prefix proc)
    (call-with-temporary-directory prefix
      (lambda (dir)
        (proc (path-strip-trailing-directory-separator (path-normalize dir))))))

  (def (with-exec-server root proc (exec-config (ExecConfig capacity: 1 replay-size: 16 grace: .1))
                         (provision void) (extra-system []))
    (def home (path-expand "server" root))
    (def pass #u8(4 3 2 1))
    (using ((config (create-server! "exec.example" pass directory: home) : ServerConfig)
            (keys (make-memory-keystore pass) : Keystore))
      (unwind-protect
        (using (caps (open-capability-context ":memory:" keys) : ucan/CapabilityContext)
          (unwind-protect
            (let ((client-id (keys.generate-key!)) (server-id config.identity))
              (set! config.host-config (test-host-config))
              (set! config.listen [(InetAddress localhost4 0)])
              (write-server-config! home config)
              (write-service-config! actor:/sys/exec exec-config home)
              (provision home)
              (ucan/CapabilityContext-add-root! caps client-id)
              (call-with-server-capabilities home pass
                (lambda ((remote : ucan/CapabilityContext))
                  (add-grants! caps remote client-id server-id
                               ["/network" "/ensemble/actor" proto:/actor/control proto:/sys/exec
                                (map car extra-system) ...])
                  (add-grants! remote caps server-id client-id ["/network" "/ensemble/actor"])))
              (using (server
                      (new-server home pass logger-on-error: void
                        system: [(cons actor:/sys/exec new-exec-params) extra-system ...])
                      : Server)
                (unwind-protect
                  (using (client (new-host client-id caps config: (test-host-config) resolver-config: #f)
                                 : Host)
                    (unwind-protect
                      (using ((host (server.host) : Host)
                              (net (host.network-control) : NetworkControl)
                              (resolver (client.resolver) : Resolver))
                        (resolver.add-host! server-id (net.listening))
                        (call-with-host client
                          (lambda ()
                            (thread-join!/error
                             (spawn/name 'exec-client-test
                               (lambda ()
                                 (register-actor!)
                                 (proc (new-exec-client (Handle server-id actor:/sys/exec)
                                                        timeout: (cond-expand (darwin 60) (else 10))))))))))
                      (client.close)))
                  (server.close))))
            (ucan/CapabilityContext-close caps)))
        (keys.close))))

  (def (process-gone? pid)
    (try (kill pid 0) #f
         (catch (e)
           (if (and (os-error? e) (fx= (OSError-errno e) ESRCH)) #t (raise e)))))

  ;; Rollback can stop the child before it publishes its pid. For a
  ;; normal shutdown, wait for publication before closing the server.
  (def (wait-for-pid pid-file)
    (let wait ((attempts 100))
      (cond
       ((file-exists? pid-file) (call-with-input-file pid-file read))
       ((zero? attempts) #f)
       (else (thread-sleep! .02) (wait (fx1- attempts))))))

  (def (read-exact (source : Reader) count)
    (let (bytes (make-u8vector count))
      (source.read bytes 0 count count)
      bytes))

  (def (wait-member (pool : ExecutionGroup) index predicate)
    (let (deadline (+ (##current-time-point) 8))
      (let wait ()
        (let (member (list-ref (pool.members) index))
          (cond
           ((predicate member) member)
           ((> (##current-time-point) deadline) (error "replica state timed out" member))
           (else (thread-sleep! .02) (wait)))))))

  (def exec-test
    (test-suite "Exec service"
      (test-case "published ports in an execution config"
        (with-exec-temp-dir "exec-ports-"
          (lambda (home)
            (write-execution-config! "site"
              (ExecContainer image: "site" ports: [(ExecPort container-port: 8080
                                                            bind: (InetAddress localhost6 8443)
                                                            announce: [(ScopedAddress "vpn.internal" (DNSAddress "site" 0))
                                                                       (DNSAddress "site.example" 443)])])
              home)
            (using ((spec (read-execution-config "site" home) : ExecContainer)
                    (port (car spec.ports) : ExecPort))
              (check port.container-port => 8080)
              (check port.bind => (InetAddress localhost6 8443))
              (check port.announce => [(ScopedAddress "vpn.internal" (DNSAddress "site" 0))
                                       (DNSAddress "site.example" 443)])
              (check port.protocol => 'tcp))))
        (using (legacy (read-object-from-string
                        "#{std/ensemble/svc/sys/exec/interface#ExecContainer::t image: \"site\" entrypoint: #f pull: #f}")
                       : ExecContainer)
          (check (or legacy.ports []) => []))
        (check-exception (ExecPort container-port: 0) ContractViolation?)
        (check-exception (ExecPort container-port: 80 bind: localhost4) ContractViolation?)
        (check-exception
         (ExecPort container-port: 80 announce: [(ScopedAddress "vpn.internal" (UnixAddress "/tmp/service"))])
         ContractViolation?))

      (test-case "local Podman image, isolated IO, retained exit and terminal resize"
        (alet (image (getenv "GERBIL_TEST_PODMAN_IMAGE" #f))
          (with-exec-temp-dir "exec-container-"
            (lambda (root)
              (with-exec-server root
                (lambda ((exec : Exec))
                  (using (status (exec.status) : ExecStatus) (check status.podman => #t))
                  (check-exception
                   (exec.execute (ExecParams program: (ExecContainer image: "localhost/gerbil-exec-missing:missing")))
                   actor-error?)
                  (check-exception
                   (exec.execute (ExecParams program: (ExecContainer image: image pull: #t)))
                   actor-error?)
                  (using ((job (exec.execute
                                (ExecParams program: (ExecContainer image: image entrypoint: "/bin/sh")
                                            arguments: ["-c" "read x; printf '%s|%s' \"$x\" \"$VALUE\"; printf err >&2; exit 17"]
                                            environment: ["VALUE=two words"]))
                               : Execution)
                          (info (job.status) : ExecutionInfo)
                          (io (job.attach) : ExecutionIO))
                    (check (string-length info.container-id) => 64)
                    (check info.ports => [])
                    (check info.scope => 'contained)
                    (using (input (io.stdin) : Writer) (input.write (string->utf8 "hello\n")))
                    (check (read-all-from-reader (io.stdout)) => (string->utf8 "hello|two words"))
                    (check (read-all-from-reader (io.stderr)) => (string->utf8 "err"))
                    (using (result (job.wait timeout: 10) : ExecutionExit) (check result.code => 17))
                    (io.close))
                  (using ((job (exec.execute
                                (ExecParams program: (ExecContainer image: image entrypoint: "/bin/sh")
                                            arguments: ["-c" (string-append
                                                               "stty -echo; stty size; n=0; "
                                                               "while [ \"$(stty size)\" = '24 80' ] && [ $n -lt 100 ]; "
                                                               "do n=$((n+1)); sleep .05; done; stty size; read x")]
                                            terminal: #t rows: 24 columns: 80))
                               : Execution)
                          (io (job.attach) : ExecutionIO)
                          (input (io.stdin) : Writer))
                    (check (io.stderr) => #f)
                    (call-with-buffered-reader (io.stdout)
                      (lambda ((output : BufferedReader))
                        (check (output.read-line-utf8) => "24 80\r")
                        (io.resize 40 100)
                        (check (output.read-line-utf8) => "40 100\r")
                        (input.write (string->utf8 "done\n"))
                        (using (result (job.wait timeout: 10) : ExecutionExit) (check result.code => 0))))
                    (io.close))
                  ;; The payload can exit before execute returns. Its mapping
                  ;; must still be available after the engine removes the ID.
                  (using ((short (exec.execute
                                  (ExecParams program: (ExecContainer image: image entrypoint: "/bin/true"
                                                        ports: [(ExecPort container-port: 8000 protocol: 'udp)
                                                                (ExecPort container-port: 8000
                                                                  announce: [(DNSAddress "proxy.example" 443)
                                                                             (InetAddress inaddr-any4 0)
                                                                             (ScopedAddress "vpn.internal" (InetAddress inaddr-any6 0))
                                                                             (ScopedAddress "vpn.internal" (DNSAddress "direct" 0))
                                                                             (ScopedAddress "edge.internal" (DNSAddress "direct" 443))])])))
                                 : Execution)
                          (result (short.wait timeout: 10) : ExecutionExit)
                          (info (short.status) : ExecutionInfo)
                          (mapping (find (lambda ((p : ExecPort)) (eq? p.protocol 'udp)) info.ports)
                                   : ExecPort)
                          (tcp (find (lambda ((p : ExecPort)) (eq? p.protocol 'tcp)) info.ports)
                               : ExecPort))
                    (check result.code => 0)
                    (check mapping.protocol => 'udp)
                    (check mapping.bind.net => localhost4)
                    (check mapping.announce => [(ScopedAddress "node.internal" mapping.bind)])
                    (check tcp.announce => [(DNSAddress "proxy.example" 443)
                                            (ScopedAddress "vpn.internal" (DNSAddress "direct" tcp.bind.port))
                                            (ScopedAddress "edge.internal" (DNSAddress "direct" 443))])
                    (check mapping.container-port => 8000)
                    (check (fxpositive? mapping.bind.port) => #t))
                  (using ((group (exec.execute-group
                                  (ExecutionSpec name: "site" shared: "content" replicas: 2
                                    params: (ExecParams program: (ExecContainer image: image entrypoint: "/bin/sh"
                                                                  ports: [(ExecPort container-port: 8080
                                                                            bind: (InetAddress inaddr-any4 0))])
                                             arguments: ["-c" "pwd && cat \"$GERBIL_EXEC_SHARED/site\" || exit 42; exec sleep 120"])))
                                 : ExecutionGroup)
                          (job (group.execution 0) : Execution)
                          (io (job.attach) : ExecutionIO)
                          (status (group.status) : ExecutionGroupStatus))
                    (let (ports
                          (map (lambda ((member : ExecutionMember))
                                 (using (port (car member.execution.ports) : ExecPort)
                                   (check port.protocol => 'tcp)
                                   (check (invoke "/usr/bin/podman"
                                                  ["port" member.execution.container-id "8080/tcp"]
                                                  stdout-redirection: #t coprocess: read-line)
                                          => (string-append "0.0.0.0:" (number->string port.bind.port)))
                                   (check port.announce => [(DNSAddress "node.example" port.bind.port)
                                                            (ScopedAddress "node.internal" (InetAddress localhost4 port.bind.port))
                                                            (ScopedAddress "vpn.internal" (DNSAddress "web" port.bind.port))
                                                            (ScopedAddress "edge.internal" (DNSAddress "web" port.bind.port))
                                                            (ScopedAddress "node.internal" (InetAddress localhost6 port.bind.port))])
                                   port.bind.port))
                               status.members))
                      (check (fx= (car ports) (cadr ports)) => #f))
                    (let (expected (string->utf8 "/execution/private\nsite content\n"))
                      (check (read-exact (io.stdout) (u8vector-length expected)) => expected))
                    (job.detach)
                    (group.stop)
                    (group.remove)))
                (ExecConfig podman: "/usr/bin/podman" capacity: 2 grace: 0)
                (lambda (home)
                  (using (config (read-server-config home) : ServerConfig)
                    (set! config.announce [(DNSAddress "node.example" 7000)
                                           (ScopedAddress "node.internal" (InetAddress localhost4 7000))
                                           (ScopedAddress "vpn.internal" (DNSAddress "web" 7000))
                                           (ScopedAddress "edge.internal" (DNSAddress "web" 7000))
                                           (ScopedAddress "node.internal" (InetAddress localhost6 7000))
                                           (ScopedAddress "node.internal" (UnixAddress "/run/web"))])
                    (write-server-config! home config))
                  (let (dir (path-expand "content" (execution-directory "site" home)))
                    (create-directory* dir #o755)
                    (call-with-output-file (path-expand "site" dir)
                      (lambda (port) (display "site content\n" port))))))))))
      (test-case "killing a Server removes its container and preserves an independent sibling"
        (alet (image (getenv "GERBIL_TEST_PODMAN_IMAGE" #f))
          (with-exec-temp-dir "exec-container-owner-"
            (lambda (root)
              (def home (path-expand "victim" root))
              (def pass #u8(2 8))
              (def runtime (path-expand "~~bin/gerbil"))
              (def config (ExecConfig podman: "/usr/bin/podman" grace: 0))
              (def (exists? id)
                (let (status #f)
                  (invoke "/usr/bin/podman" ["--remote=false" "container" "exists" id]
                          check-status: (lambda (value args) (set! status value)))
                  (case status ((0) #t) ((256) #f) (else (error "Podman storage unavailable" status)))))
              (create-server! "victim" pass directory: home)
              (write-service-config! actor:/sys/exec config home)
              (with-exec-server root
                (lambda ((exec : Exec))
                  (let (code
                        `(begin
                           (import :std/actor :std/ensemble/server :std/ensemble/svc/sys/exec)
                           (using (server (new-server ,home ',pass system: [(cons actor:/sys/exec new-exec-params)])
                                          : Server)
                             (call-with-server server
                               (lambda ()
                                 (register-actor!)
                                 (using ((exec (new-exec-client (server.service actor:/sys/exec)) : Exec)
                                         (job (exec.execute (ExecParams program: (ExecContainer image: ,image entrypoint: "/bin/sleep")
                                                                       arguments: ["120"])) : Execution)
                                         (info (job.status) : ExecutionInfo))
                                   (displayln info.container-id) (force-output) (thread-sleep! 120)))))))
                    (using ((sibling (exec.execute (ExecParams program: (ExecContainer image: image entrypoint: "/bin/sleep")
                                                               arguments: ["120"])) : Execution)
                            (info (sibling.status) : ExecutionInfo)
                            (owner (start-process! runtime [runtime "-e" (object->string code)]) : Process))
                      (unwind-protect
                        (call-with-buffered-reader (owner.stdout)
                          (lambda ((output : BufferedReader))
                            (let (id (output.read-line-utf8))
                              (check (string-length id) => 64)
                              (check (exists? id) => #t)
                              (owner.signal SIGKILL)
                              (owner.wait timeout: 5)
                              (let (deadline (+ (current-time-seconds) 10))
                                (let wait ()
                                  (when (and (exists? id) (< (current-time-seconds) deadline))
                                    (thread-sleep! .05) (wait))))
                              (check (exists? id) => #f)
                              (check (exists? info.container-id) => #t)
                              (sibling.signal SIGKILL)
                              (sibling.wait timeout: 10)
                              (check (exists? info.container-id) => #f))))
                        (owner.close)))))
                config)))))
      (test-case "parent can control both home types and named children inherit its other roots"
        (with-exec-temp-dir "subserver-trust-"
          (lambda (root)
            (def pass #u8(2 3))
            (def home (path-expand "parent" root))
            (def slot "subservers/provisioned")
            (def supplied (path-expand "server" (path-expand slot home)))
            (def image (getenv "GERBIL_TEST_SUBSERVER_IMAGE" #f))
            (def announcements [(InetAddress localhost4 0) (DNSAddress "localhost" 0)
                                (ScopedAddress "vpn.internal" (DNSAddress "child" 443))])
            (def container
              (and image
                   (ExecContainer image: image
                     ports: [(ExecPort container-port: 9443
                               announce: [(ScopedAddress "public" (InetAddress localhost4 0))])
                             (ExecPort container-port: 8080)])))
            (def previous-did #f)
            (def other (public-key-bytes->did DID-KEY-ED25519-code (make-u8vector 32 12)))
            (def local-root (public-key-bytes->did DID-KEY-ED25519-code (make-u8vector 32 13)))
            (def config (ExecConfig podman: (and image "/usr/bin/podman")
                                    environment: [(string-append "GAMBOPT=~~=" (path-expand ".." (path-expand "~~bin")))]))
            (using (parent (create-server! "parent" pass directory: home) : ServerConfig)
              (set! parent.host-config (test-host-config))
              (write-server-config! home parent)
              (using (child (create-server! "provisioned" pass directory: supplied) : ServerConfig)
                (set! child.listen [(InetAddress localhost4 0)])
                (write-server-config! supplied child))
              (call-with-server-capabilities supplied pass
                (lambda ((ctx : ucan/CapabilityContext)) (ucan/CapabilityContext-add-root! ctx local-root)))
              (call-with-server-keystore home pass (lambda ((store : Keystore)) (store.put-passphrase! slot pass)))
              (using (server (new-server home pass logger-on-error: void
                               system: [(cons actor:/sys/exec (lambda (_) (new-exec-params config)))])
                             : Server)
                (unwind-protect
                  (call-with-server server
                    (lambda ()
                      (thread-join!/error
                       (spawn/name 'subserver-admin
                         (lambda ()
                           (register-actor!)
                           (using ((exec (new-exec-client (server.service actor:/sys/exec)
                                                          timeout: (cond-expand (darwin 90) (else 30))) : Exec)
                                   (host (server.host) : Host)
                                   (resolver (host.resolver) : Resolver)
                                   (cap (server.capabilities) : Cap))
                             (cap.add-root! other)
                             (cap.add-input-anchor!
                              (cap.grant! ucan/DELEGATE other "*" "/test/inherited" (+ (current-time-seconds) 1800)))
                             (for-each
                              (lambda ((program : ExecSubserver))
                                (using ((job (exec.execute (ExecParams program: program
                                                             environment: (and program.container []))) : Execution)
                                        (info (job.status) : ExecutionInfo)
                                        (child info.subserver : SubserverInfo)
                                        (remote (new-cap-client (Handle child.did actor:/sys/cap)) : Cap)
                                        (control (new-control-client (Handle child.did actor:/sys/control) timeout: 2)
                                                 : Control))
                                  (when (and program.announce (not program.port))
                                    (using (first (car child.addresses) : InetAddress)
                                      (check (fxpositive? first.port) => #t)
                                      (check child.addresses
                                             => [(InetAddress localhost4 first.port) (DNSAddress "localhost" first.port)
                                                 (ScopedAddress "vpn.internal" (DNSAddress "child" 443))])))
                                  (when program.container
                                    (check (string-length info.container-id) => 64)
                                    (check (length info.ports) => (if program.port 2 1))
                                    (using (port (find (lambda ((p : ExecPort))
                                                        (fx= p.container-port (or program.port 8443)))
                                                       info.ports)
                                                 : ExecPort)
                                      (check child.addresses => port.announce)
                                      (when program.port
                                        (check child.addresses => [(ScopedAddress "public" port.bind)]))
                                      (check (fxpositive? port.bind.port) => #t))
                                    (using (saved (read-server-config
                                                   (path-expand "server" (path-expand program.name (path-expand "subservers" home))))
                                                  : ServerConfig)
                                      (check saved.identity => child.did)
                                      (check saved.listen => [(InetAddress localhost4 0)])
                                      (check (or saved.announce []) => []))
                                    (unless program.provisioned
                                      (when previous-did (check child.did => previous-did))
                                      (set! previous-did child.did)))
                                  (resolver.add-host! child.did child.addresses)
                                  (when program.container
                                    (using ((remote-exec (new-exec-client (Handle child.did actor:/sys/exec)) : Exec)
                                            (worker (remote-exec.execute (ExecParams program: "/bin/true")) : Execution)
                                            (result (worker.wait timeout: 10) : ExecutionExit))
                                      (check result.code => 0)))
                                  (let (roots (remote.roots))
                                    (check (and (member parent.identity roots) #t) => #t)
                                    (check (member parent.identity (remote.roots #f)) => #f)
                                    (check (and (member other roots) #t) => (not program.provisioned))
                                    (check (and (member local-root roots) #t) => program.provisioned))
                                  (check (map ucan/Token-protocol (remote.input-anchors))
                                         => (if program.provisioned [] ["/test/inherited"]))
                                  (let (expire (+ (current-time-seconds) 300))
                                    (using ((link (remote.grant! ucan/INVOKE parent.identity parent.identity "/network/connect/v0" expire)
                                                  : ucan/Token)
                                            (admin (remote.grant! ucan/INVOKE parent.identity parent.identity proto:/sys/control expire)
                                                   : ucan/Token)
                                            (transport (cap.verify link) : CapVerification)
                                            (control-access (cap.verify admin) : CapVerification))
                                      (check transport.valid? => #t)
                                      (check control-access.valid? => #f)
                                      (check (control.status) ? ControlStatus?)
                                      ;; Shutdown may close the connection before the acknowledgement arrives.
                                      ;; The process exit below establishes the outcome independently.
                                      (try (control.shutdown!) (catch (Timeout? _) (void)))
                                      (using ((result (job.wait timeout: (cond-expand (darwin 30) (else 10))) : ExecutionExit)
                                              (after-exit (cap.verify link) : CapVerification))
                                        (check result.code => 0)
                                        (check after-exit.valid? => #f))))))
                              [(ExecSubserver name: "named" listen: inaddr-any4 announce: announcements)
                               (ExecSubserver name: "provisioned" provisioned: #t)
                               (if container
                                 (let (named (ExecSubserver name: "container-child" container: container port: 9443
                                                            announce: announcements))
                                   [named named (ExecSubserver name: "provisioned" provisioned: #t
                                                               announce: announcements container: (ExecContainer image: image))])
                                 []) ...])))))))
                  (server.close)))))))
      (test-case "a managed subserver reports its bound port and reuses its identity"
        (with-exec-temp-dir "exec-subserver-"
          (lambda (root)
            (with-exec-server root
              (lambda ((exec : Exec))
                (def (run-child announce)
                  (using ((job (exec.execute (ExecParams program: (ExecSubserver name: "child.example" announce: announce)))
                               : Execution)
                          (status (job.status) : ExecutionInfo)
                          (info status.subserver : SubserverInfo))
                    (unwind-protect
                      (begin
                        (check info.name => "child.example")
                        (using (address (car info.addresses) : InetAddress)
                          (check address.net => localhost4)
                          (check (> address.port 0) => #t))
                        info.did)
                      (job.stop)
                      (job.wait timeout: 10))))
                (let (first (run-child #f))
                  (check (run-child localhost4) => first)))
              (ExecConfig environment: [(string-append "GAMBOPT=~~=" (path-expand ".." (path-expand "~~bin")))]
                          grace: .1)))))
      (test-case "a provisioned child supervises a subserver that launches a worker"
        (with-exec-temp-dir "exec-nested-"
          (lambda (root)
            (def delegated (getenv "GERBIL_TEST_CGROUP_ROOT" #f))
            (def contained? (and delegated #t))
            (def env [(string-append "GAMBOPT=~~=" (path-expand ".." (path-expand "~~bin")))])
            (def marker (path-expand "worker" root))
            (def child (ExecSubserver name: "child" provisioned: #t))
            (def grandchild (ExecSubserver name: "grandchild" provisioned: #t))
            (def worker (ExecParams program: "/bin/sh" arguments: ["-c" "echo $$ > \"$1\"; exec sleep 60" "sh" marker]
                                    cgroup: contained?))
            (def (prepare parent pass slot (program : ExecSubserver) name params)
              (let (home (path-expand (string-append slot "/server") parent))
                (call-with-server-keystore parent pass
                  (lambda ((keys : Keystore)) (keys.put-passphrase! slot #u8(42))))
                (using (cfg (create-server! program.name #u8(42) directory: home) : ServerConfig)
                  (set! cfg.host-config (test-host-config))
                  (set! cfg.listen [(InetAddress localhost4 0)])
                  (write-server-config! home cfg))
                (write-service-config! actor:/sys/exec
                  (ExecConfig environment: env grace: .1 executions: [(ExecutionSpec name: name params: params)])
                  home)
                home))
            (with-exec-server root
              (lambda ((exec : Exec))
                (using ((sibling (exec.execute (ExecParams program: "/bin/sleep" arguments: ["60"] cgroup: contained?)) : Execution)
                        (job (exec.execute (ExecParams program: child cgroup: contained?)) : Execution))
                  (unwind-protect
                    (begin
                      (let wait ((attempts 100))
                        (unless (or (file-exists? marker) (zero? attempts))
                          (thread-sleep! .02)
                          (wait (fx1- attempts))))
                      (check (file-exists? marker) => #t)
                      (job.stop)
                      (job.wait timeout: 10)
                      (using (status (sibling.status) : ExecutionInfo)
                        (check (process-gone? status.pid) => #f))
                      (when delegated
                        ;; Only the sibling scope remains below this test's private root.
                        (check (length (filter (cut string-prefix? "gxexec-" <>) (directory-files delegated))) => 1)))
                    (sibling.stop)
                    (sibling.wait timeout: 10))))
              (ExecConfig environment: env grace: .1 cgroup-root: delegated)
              (lambda (home)
                (let (b (prepare home #u8(4 3 2 1) "subservers/child" child "nested"
                                 (ExecParams program: grandchild cgroup: contained?)))
                  (prepare b #u8(42) "exec/nested/replicas/0/subservers/grandchild" grandchild "worker" worker)))))))
      (test-case "a supervised module restarts from its uploaded release"
        (with-exec-temp-dir "exec-modules-"
          (lambda (root)
            (def lib (path-expand "lib" root))
            (def dep (path-expand "dep.ss" root))
            (def worker (path-expand "worker.ss" root))
            (def home (path-expand "server" root))
            (def (module-config . groups)
              ;; Point the uninstalled test binary at its build tree.
              (let (build (path-expand ".." (path-expand "~~bin")))
                (ExecConfig environment: [(string-append "GAMBOPT=~~=" build)]
                            executions: groups)))
            (def expected
              (string->utf8 (string-append "--debug|" (path-expand "exec/web/replicas/0/.gerbil" home) "\n")))
            (def (check-worker (job : Execution))
              (using (io (job.attach) : ExecutionIO)
                (check (read-exact (io.stdout) (u8vector-length expected)) => expected)
                (job.detach)))
            (create-directory lib)
            (write-file-string dep
              "prelude: :gerbil/core\npackage: exec-fixture\n(export serve)\n(def (serve arg) (when (getenv \"GERBIL_HOME\" #f) (error \"unexpected GERBIL_HOME\")) (when (equal? arg \"--once\") (exit 42)) (displayln arg \"|\" (gerbil-path)) (force-output) (thread-sleep! 60))\n")
            (write-file-string worker
              "prelude: :gerbil/core\npackage: exec-fixture\nnamespace: web-worker\n(import \"dep\")\n(export start)\n(def (start arg) (serve arg))\n")
            (invoke (path-expand "~~bin/gxc") ["-d" lib dep worker])
            (invoke (path-expand "~~bin/gxc") ["-d" lib dep])
            (with-exec-server root
              (lambda ((exec : Exec))
                (using ((config (read-server-config home) : ServerConfig)
                        (fs (new-fs-client (Handle config.identity actor:/sys/fs)) : FS)
                        (module
                         (let (saved (load-path))
                           (unwind-protect
                             (begin
                               (add-load-path! lib)
                               (using (bare (upload-exec-module! fs ':exec-fixture/worker 'start)
                                            : ExecModule)
                                 (check bare.entry => "web-worker#start"))
                               (upload-exec-module! fs ':exec-fixture/worker 'exec-fixture/dep#serve))
                             (set-load-path! saved)))
                         : ExecModule))
                  (check module.entry => "exec-fixture/dep#serve")
                  (using ((prior (fs.stat "share" (string-append module.library "/exec-fixture/dep~0.o1"))
                                 : FSEntry)
                          (current (fs.stat "share" (string-append module.library "/exec-fixture/dep~0.o2"))
                                   : FSEntry))
                    (check prior.size => 0)
                    (check current.size => (file-info-size (file-info (path-expand "exec-fixture/dep~0.o2" lib)))))
                  (check (fs.stat "share" (string-append module.library "/exec-fixture/worker.ssi")) => #f)
                  (let (spec (ExecutionSpec name: "web" restart: 'permanent private: #f shared: "site"
                               params: (ExecParams program: module arguments: ["--debug"])))
                    (write-service-config! actor:/sys/exec
                      (module-config (ExecutionSpec name: "boot"
                                       params: (ExecParams program: module arguments: ["--once"])))
                      home)
                    (using ((pool (exec.execute-group spec) : ExecutionGroup)
                            (job (pool.execution 0) : Execution)
                            (old (job.status) : ExecutionInfo))
                      (check old.program => "exec-fixture/worker")
                      (check-worker job)
                      (job.signal SIGKILL)
                      (wait-member pool 0
                        (lambda ((m : ExecutionMember))
                          (and m.execution (not m.execution.finished) (not (equal? m.execution.id old.id)))))
                      (check-worker (pool.execution 0))
                      (pool.remove)))
                  (set! module.version "different-gerbil-version")
                  (using ((job (exec.execute (ExecParams program: module arguments: ["--once"])) : Execution)
                          (result (job.wait timeout: 10) : ExecutionExit)
                          (io (job.attach) : ExecutionIO))
                    (unwind-protect
                      (begin
                        (check result.code ? positive?)
                        (check (ormap (lambda (reader)
                                        (string-contains (utf8->string (read-all-from-reader reader))
                                                         "module Gerbil version mismatch"))
                                      [(io.stdout) (io.stderr)])
                               ? number?))
                      (io.close)))
                  (using ((job (exec.execute (ExecParams program: module arguments: ["--once"]
                                               allow-version-mismatch: #t))
                               : Execution)
                          (result (job.wait timeout: 10) : ExecutionExit))
                    (check result.code => 42))
                  (set! module.arch "wrong-architecture")
                  (check-exception (exec.execute (ExecParams program: module allow-version-mismatch: #t))
                                   actor-error?)))
              (module-config)
              void [(cons actor:/sys/fs new-fs-params)])
            ;; Boot from the saved spec with the upload service offline.
            (using (server (new-server home #u8(4 3 2 1) logger-on-error: void
                             system: [(cons actor:/sys/exec new-exec-params)]) : Server)
              (unwind-protect
                (thread-join!/error
                 (spawn/name 'verify-module-restart
                   (lambda ()
                     (call-with-server server
                       (lambda ()
                         (using ((exec (new-exec-client (server.service actor:/sys/exec)) : Exec)
                                 (pool (exec.group "boot") : ExecutionGroup)
                                 (job (pool.execution 0) : Execution)
                                 (result (job.wait timeout: 10) : ExecutionExit))
                           (check result.code => 42)))))))
                (server.close))))))

      (test-case "validate the entire startup profile before launch"
        (def legacy
          (read-object-from-string
           (string-append "#{std/ensemble/svc/sys/exec/interface#ExecConfig::t "
                          "capacity: 32 replay-size: 65536 grant-ttl: 3600 environment: () "
                          "helper: \"~~bin/gxexec\" grace: 5 cgroup-root: #f}")))
        (def params (ExecParams program: "/bin/true"))
        (def (spec name . deps)
          (ExecutionSpec name: name params: params dependencies: deps))
        (check (execution-start-order legacy) => [])
        (for-each
         (lambda (specs)
           (check-exception (execution-start-order (ExecConfig executions: specs)) ContextError?))
         [[(spec "a") (spec "a")]
          [(spec "a" "missing")]
          [(spec "a" "b") (spec "b" "a")]
          [(spec "a" "a")]
          [(spec "a") (spec "b" "a" "a")]])
        (check-exception
         (execution-start-order (ExecConfig capacity: 1 executions: [(spec "a") (spec "b")]))
         ContextError?)
        (check (execution-replica-count (ExecutionSpec name: "cpu" params: params replicas: 'cpus))
               => (##cpu-count)))

      (test-case "persisted startup groups and their packaged configuration are ready at Server open"
        (with-exec-temp-dir "exec-startup-"
          (lambda (root)
            (with-exec-server root
              (lambda ((exec : Exec))
                (let (groups (exec.groups))
                  (check (map ExecutionGroupStatus-name groups) => ["base" "site/web"])
                  (check (map ExecutionGroupStatus-running groups) => [1 2]))
                (using ((pool (exec.group "site/web") : ExecutionGroup)
                        (job (pool.execution 1) : Execution)
                        (io (job.attach) : ExecutionIO))
                  (check (read-exact (io.stdout) 5) => (string->utf8 "8080\n"))
                  (job.detach)))
              (ExecConfig capacity: 3 executions:
                [(ExecutionSpec name: "site/web" dependencies: ["base"] replicas: 2
                   params: (ExecParams program: "/bin/sh"
                             arguments: ["-c" "cat \"$GERBIL_EXEC_CONFIG\"; exec sleep 60"]))
                 (ExecutionSpec name: "base" params: (ExecParams program: "/bin/sleep" arguments: ["60"]))])
              (lambda (home) (write-execution-config! "site/web" 8080 home))))))

      (test-case "a failed startup group rolls back earlier processes and the home can restart"
        (with-exec-temp-dir "exec-rollback-"
          (lambda (root)
            (let* ((home (path-expand "server" root))
                   (pid-file (path-expand "pid" home))
                   (pass #u8(1 3 5))
                   (system [(cons actor:/sys/exec new-exec-params)])
                   (base (ExecutionSpec name: "base"
                           params: (ExecParams program: "/bin/sh"
                                     arguments: ["-c" "echo $$ > \"$1.new\" && mv \"$1.new\" \"$1\" && exec sleep 60" "sh" pid-file]))))
              (create-server! "rollback.example" pass directory: home)
              (write-service-config! actor:/sys/exec
                (ExecConfig executions: [base (ExecutionSpec name: "bad" dependencies: ["base"]
                                                params: (ExecParams program: "/missing-startup-program"))])
                home)
              (check-exception (new-server home pass system: system logger-on-error: void) actor-error?)
              (alet (pid (wait-for-pid pid-file))
                (check (process-gone? pid) => #t))
              (when (file-exists? pid-file) (delete-file pid-file))
              (write-service-config! actor:/sys/exec (ExecConfig executions: [base]) home)
              (using (server (new-server home pass system: system logger-on-error: void) : Server)
                (let (pid (try (wait-for-pid pid-file) (finally (server.close))))
                  (check (and pid (process-gone? pid)) => #t)))))))

      (test-case "supervised slots replace one worker and shutdown reaps the whole pool"
        (with-exec-temp-dir "exec-pool-"
          (lambda (home)
            (let (pids
                  (with-exec-server home
                    (lambda ((exec : Exec))
                      (def cgroup? (and (getenv "GERBIL_TEST_CGROUP_ROOT" #f) #t))
                      (def spec
                        (ExecutionSpec name: "web" replicas: 2 restart: 'permanent shared: "share"
                          params: (ExecParams program: "/bin/sh"
                                    cgroup: cgroup?
                                    arguments: ["-c" "echo \"$PWD|$GERBIL_EXEC_SHARED\"; exec sleep 60"])))
                      (using ((pool (exec.execute-group spec) : ExecutionGroup)
                              (again (exec.group "web") : ExecutionGroup)
                              (initial (again.status) : ExecutionGroupStatus)
                              (first (pool.execution 0) : Execution)
                              (old (first.status) : ExecutionInfo)
                              (sibling (pool.execution 1) : Execution)
                              (other (sibling.status) : ExecutionInfo))
                        (check initial.running => 2)
                        (check old.scope => (if cgroup? 'contained 'group))
                        (check other.scope => old.scope)
                        (check (map ExecutionMember-index initial.members) => [0 1])
                        (check (map ExecutionGroupStatus-name (exec.groups)) => ["web"])
                        (check-exception (exec.execute-group spec) actor-error?)
                        (check-exception (pool.execution 2) actor-error?)
                        (check-exception (exec.execute (ExecParams program: true-program)) actor-error?)
                        (using ((io (first.attach) : ExecutionIO)
                                (output (io.stdout) : Reader))
                          (let (expected (string->utf8
                                          (string-append (path-expand "server/exec/web/replicas/0" home)
                                                         "|" (path-expand "server/exec/web/share" home) "\n")))
                            (check (read-exact output (u8vector-length expected)) => expected))
                          (first.detach))
                        (first.signal SIGKILL)
                        (wait-member pool 0
                          (lambda ((member : ExecutionMember))
                            (and member.execution (not member.execution.finished)
                                 (not (equal? member.execution.id old.id)))))
                        (using ((new (pool.execution 0) : Execution)
                                (replacement (new.status) : ExecutionInfo)
                                (unchanged (sibling.status) : ExecutionInfo))
                          (check (process-gone? old.pid) => #t)
                          (check (equal? replacement.id old.id) => #f)
                          (check-exception (exec.execution old.id) actor-error?)
                          (check unchanged.pid => other.pid)
                          [replacement.pid unchanged.pid])))
                    (ExecConfig capacity: 2 grace: .1 cgroup-root: (getenv "GERBIL_TEST_CGROUP_ROOT" #f))))
              (check (map process-gone? pids) => [#t #t])))))

      (test-case "short commands, exhausted restart budget and intentional member stop"
        (with-exec-temp-dir "exec-policy-"
          (lambda (home)
            (with-exec-server home
              (lambda ((exec : Exec))
                (using ((pool (exec.execute-group
                               (ExecutionSpec name: "environment" shared: "site"
                                 params: (ExecParams program: "/bin/sh" terminal: #t term: "xterm"
                                           environment: ["TERM=" "GERBIL_EXEC_CONFIG=conf"
                                                         "GERBIL_EXEC_PRIVATE=private" "GERBIL_EXEC_SHARED=site"]
                                           arguments: ["-c" "test \"$TERM|$GERBIL_EXEC_CONFIG|$GERBIL_EXEC_PRIVATE|$GERBIL_EXEC_SHARED\" = '|conf|private|site'"])))
                             : ExecutionGroup)
                        (job (pool.execution 0) : Execution)
                        (result (job.wait timeout: 10) : ExecutionExit))
                  (check result.code => 0)
                  (pool.remove))
                (using (once (exec.execute-group
                              (ExecutionSpec name: "task" restart: 'transient
                                params: (ExecParams program: true-program)))
                             : ExecutionGroup)
                  (using (member (wait-member once 0 (lambda ((m : ExecutionMember))
                                                       (eq? m.state 'stopped))) : ExecutionMember)
                    (check member.execution.exit.code => 0)
                    (check member.restarts => 0))
                  (once.remove))
                (using (failing (exec.execute-group
                                 (ExecutionSpec name: "task" restart: 'transient
                                   supervisor: (SupervisorConfig restart-limit: 1)
                                   params: (ExecParams program: false-program)))
                                : ExecutionGroup)
                  (using (member (wait-member failing 0 (lambda ((m : ExecutionMember))
                                                          (eq? m.state 'failed))) : ExecutionMember)
                    (check member.execution.exit.code => 1)
                    (check member.restarts => 1)
                    (check member.failure ? string?))
                  (failing.remove))
                (using ((pool (exec.execute-group
                               (ExecutionSpec name: "task" restart: 'permanent private: #f shared: "site"
                                 params: (ExecParams program: "/bin/sh"
                                           arguments: ["-c" "pwd; exec sleep 60"])))
                              : ExecutionGroup)
                        (run (pool.execution 0) : Execution)
                        (io (run.attach) : ExecutionIO))
                  (let (expected (string->utf8 (string-append (path-expand "server/exec/task/site" home) "\n")))
                    (check (read-exact (io.stdout) (u8vector-length expected)) => expected))
                  (run.stop)
                  (using (status (run.wait) : ExecutionExit)
                    (check status.signal => SIGTERM))
                  (using (member (wait-member pool 0 (lambda ((m : ExecutionMember))
                                                       (eq? m.state 'stopped))) : ExecutionMember)
                    (check member.restarts => 0))
                  (pool.remove)))
              (ExecConfig capacity: 1 replay-size: 2048 grace: .1)))))

      (test-case "group dependency lifecycle, admission rollback and stale group handles"
        (with-exec-temp-dir "exec-dependencies-"
          (lambda (home)
            (with-exec-server home
              (lambda ((exec : Exec))
                (def params (ExecParams program: "/bin/sleep" arguments: ["60"]))
                (def spec (ExecutionSpec name: "base" params: params))
                (check-exception
                 (exec.execute-group (ExecutionSpec name: "base"
                                       params: (ExecParams program: "/missing-group-executable")))
                 actor-error?)
                (check (exec.groups) => [])
                ;; The first process starts before the second directory fails.
                (let (dirs (path-expand "server/exec/partial/replicas" home))
                  (create-directory* dirs)
                  (call-with-output-file (path-expand "1" dirs) (lambda (_) (void)))
                  (check-exception
                   (exec.execute-group (ExecutionSpec name: "partial" replicas: 2 params: params))
                   actor-error?)
                  (check (exec.groups) => [])
                  (check (exec.executions) => []))
                (using ((base (exec.execute-group spec) : ExecutionGroup)
                        (dep (exec.execute-group (ExecutionSpec name: "dependent" params: params
                                                   dependencies: ["base"])) : ExecutionGroup)
                        (run (dep.execution 0) : Execution)
                        (before (run.status) : ExecutionInfo))
                  (check-exception (base.remove) actor-error?)
                  (base.stop)
                  (using (status (dep.status) : ExecutionGroupStatus)
                    (check status.running => 0))
                  (check (process-gone? before.pid) => #t)
                  (base.restart)
                  (using ((new (dep.execution 0) : Execution)
                          (after (new.status) : ExecutionInfo))
                    (check (equal? before.id after.id) => #f))
                  (dep.remove)
                  (base.remove)
                  (check (exec.groups) => [])
                  (using (fresh (exec.execute-group spec) : ExecutionGroup)
                    (check-exception (base.stop) actor-error?)
                    (fresh.remove))))
              (ExecConfig capacity: 2 grace: .1)))))

      (test-case "detach, reacquire by id, reattach to same PID, and stop on Server shutdown"
        (with-exec-temp-dir "exec-service-"
          (lambda (home)
            (let (pid
                  (with-exec-server home
                    (lambda ((exec : Exec))
                      (using ((run (exec.execute (ExecParams program: "/bin/cat")) : Execution)
                              (info (run.status) : ExecutionInfo)
                              (io (run.attach) : ExecutionIO)
                              (input (io.stdin) : Writer))
                        (check (map ExecutionInfo-id (exec.executions)) => [info.id])
                        (input.write #u8(1 2 3))
                        (check (read-exact (io.stdout) 3) => #u8(1 2 3))
                        (using (again (exec.execution info.id) : Execution)
                          (check-exception (again.attach) actor-error?)
                          (run.detach)
                          (using ((next (again.attach resume: (ExecutionPosition stdout: 3)) : ExecutionIO)
                                  (input (next.stdin) : Writer)
                                  (current (again.status) : ExecutionInfo))
                            (check current.pid => info.pid)
                            (input.write #u8(4))
                            (check (read-exact (next.stdout) 1) => #u8(4))
                            (again.detach)
                            info.pid))))))
              (check (process-gone? pid) => #t)))))

      (test-case "stdin EOF, separate stderr, retained exit, signals and disconnect policy"
        (with-exec-temp-dir "exec-pipes-"
          (lambda (home)
            (with-exec-server home
              (lambda ((exec : Exec))
                (check-exception (exec.execute (ExecParams program: "/missing-exec-test")) actor-error?)
                (check-exception (exec.execute (ExecParams program: (ExecContainer image: "localhost/test")))
                                 actor-error?)
                (check-exception (exec.execute (ExecParams program: true-program cgroup: #t)) actor-error?)
                (using ((job (exec.execute
                              (ExecParams program: "/bin/sh"
                                          arguments: ["-c" "cat; printf err >&2; exit 7"]))
                             : Execution)
                        (io (job.attach) : ExecutionIO)
                        (input (io.stdin) : Writer))
                  (input.write #u8(42))
                  (input.close)
                  (check (read-all-from-reader (io.stdout)) => #u8(42))
                  (check (read-all-from-reader (io.stderr)) => (string->utf8 "err"))
                  (using (result (job.wait timeout: 10) : ExecutionExit)
                    (check result.code => 7))
                  (check-exception (exec.execute (ExecParams program: true-program)) actor-error?)
                  (io.close))
                (using ((job (exec.execute (ExecParams program: "/bin/cat")) : Execution)
                        (io (job.attach) : ExecutionIO)
                        (input (io.stdin) : Writer)
                        (output (io.stdout) : Reader))
                  (for-each
                   (lambda (chunk)
                     (let (bytes (string->utf8 chunk))
                       (input.write bytes)
                       (check (read-exact output (u8vector-length bytes)) => bytes)))
                   '("0123456789" "0123456789"))
                  (job.detach)
                  (check-exception (job.attach resume: (ExecutionPosition stdout: 0)) actor-error?)
                  (using ((next (job.attach) : ExecutionIO)
                          (start (next.start) : ExecutionPosition))
                    (check start.stdout => 4)
                    (check (read-exact (next.stdout) 16) => (string->utf8 "4567890123456789"))
                    ;; Reset the lease stream without a close RPC. The owner
                    ;; observes transport loss and applies the default stop policy.
                    (using (reader (next.stdout) : Reader) (reader.close))
                    (using (result (job.wait timeout: 10) : ExecutionExit)
                      (check result.signal => SIGTERM))
                    (next.close)))
                (for-each
                 (lambda (policy)
                   (using ((job (exec.execute
                                 (ExecParams program: "/bin/sleep" arguments: ["60"]
                                             terminal: #t on-disconnect: policy))
                                : Execution)
                           (io (job.attach) : ExecutionIO))
                     (check (io.stderr) => #f)
                     (io.resize 40 100)
                     (io.close)
                     (when (eq? policy 'detach)
                       (using (info (job.status) : ExecutionInfo)
                         (check info.exit => #f))
                       (job.signal SIGTERM))
                     (using (result (job.wait timeout: 10) : ExecutionExit)
                       (check result.signal => SIGTERM))))
                 '(stop detach))
                (using (job (exec.execute (ExecParams program: "/bin/sleep" arguments: ["60"]))
                            : Execution)
                  (check-exception (job.wait timeout: .05) Timeout?)
                  (job.stop)
                  (using (exit (job.wait timeout: 10) : ExecutionExit)
                    (check exit.signal => SIGTERM)))))))))))

 (else (export)))
