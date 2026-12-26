;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Filesystem control actor and owned transfers
(import :std/log
        :std/actor
        :std/error
        :std/interface
        :std/io
        :std/os/fcntl
        :std/sync/completion
        :std/ensemble/svc/util
        :std/time/time
        :std/ensemble/host/interface
        :std/ensemble/host/supervisor/interface
        (only-in :std/ensemble/host/util with-first-error)
        :std/ensemble/server/config
        :std/ensemble/svc/proto/data
        ./interface
        ./proto
        ./files
        (except-in ../../proto/transfer log log.error log.warn log.info log.debug log.verbose))
(export new-fs-params)

(deflogger log name: "/ensemble/svc/sys/fs")

(defclass fs-service
  ((host      : Host)
   (peer      : LocalActor)
   (config    : FSConfig)
   (roots     : (List fs-root))
   (transfers : List := []))
  final: #t)

(def (fs-roots (self : fs-service))
  => List
  (map (lambda ((root :- fs-root)) (FSRoot name: root.name read-only: root.read-only)) self.roots))

(def (fs-prune! (self : fs-service))
  => :void
  (set! self.transfers
    (filter (lambda ((entry :- service-transfer))
              (not (do-with-lock entry.mutex (eq? entry.state 'done)))) self.transfers)))

(def (fs-status (self : fs-service))
  => FSStatus
  (let ((pending 0) (active 0))
    (for-each
     (lambda ((entry :- service-transfer))
       (case (do-with-lock entry.mutex entry.state)
         ((pending) (set! pending (fx1+ pending)))
         ((active closing) (set! active (fx1+ active)))))
     self.transfers)
    (FSStatus roots: (fs-roots self) pending: pending active: active)))

(def (fs-check-capacity! (self : fs-service))
  => :void
  (fs-prune! self)
  (when (and (fxpositive? self.config.max-transfers)
             (>= (length self.transfers) self.config.max-transfers))
    (raise-io-error FS "transfer capacity exhausted")))

(def (fs-check-reservations! (self : fs-service)
                             (path : :string))
  => :void
  (fs-prune! self)
  (for-each
   (lambda ((entry :- service-transfer))
     (when (and entry.destination
                (or (string=? entry.destination path)
                    (string-prefix? (string-append path "/") entry.destination)))
       (raise-contract-violation FS "destination has a pending upload")))
   self.transfers))

(def (fs-publish! (self      : fs-service)
                  (request   : Envelope)
                  (root      : :string)
                  (path      : :string)
                  (operation : :symbol)
                  (handler   : StreamHandler)
                  (encoding  : :symbol)
                  (destination :? :string := #f))
  => DataTransfer
  (using ((control (self.host.network-control) : NetworkControl)
          (entry (service-transfer owner: self.peer handler: handler name: (string-append root "/" path)
                              operation: operation destination: destination)
                 : service-transfer))
    (set! self.transfers (cons entry self.transfers))
    (let ((client (request-source-host request (control.host)))
          (expire (+ (current-time-seconds) self.config.ttl)))
      (using (ticket (publish-data! self.host client (StreamHandler entry) expire encoding: encoding)
                      : DataTransfer)
        (set! entry.protocol ticket.protocol)
        (log.debug "transfer offered" operation: operation root: root path: path encoding: encoding)
        ticket))))

(def (fs-get-file (self     : fs-service)
                  (request  : Envelope)
                  (name     : :string)
                  (path     : :string)
                  (encoding : :symbol))
  => FSDownload
  (fs-check-capacity! self)
  (using (root (fs-find-root self.roots name) : fs-root)
    (let (file (fs-path root path))
      (fs-regular! file)
      (using (entry (fs-entry path file) : FSEntry)
        (FSDownload entry: entry
          transfer: (fs-publish! self request name path 'download
                      (new-download-handler
                       (delimit-reader (open-file-reader file flags: O_NOFOLLOW) entry.size)
                       encoding: encoding)
                      encoding))))))

(def (fs-put-file (self     : fs-service)
                  (request  : Envelope)
                  (name     : :string)
                  (path     : :string)
                  (size     : :integer)
                  (encoding : :symbol))
  => DataTransfer
  (fs-check-capacity! self)
  (when (and (positive? self.config.max-upload) (> size self.config.max-upload))
    (raise-io-error FS.put-file "upload size limit exceeded"))
  (using (root (fs-find-root self.roots name) : fs-root)
    (let (destination (fs-path root path write: #t))
      (fs-check-reservations! self destination)
      (fs-publish! self request name path 'upload
        (new-upload-handler (new-fs-upload root path) size encoding: encoding)
        encoding destination))))

(def (fs-stat (self : fs-service)
              (name : :string)
              (path : :string))
  => (Maybe FSEntry)
  (let (file (fs-path (fs-find-root self.roots name) path))
    (and (file-exists? file #f) (fs-entry path file))))

(def (fs-touch (self : fs-service)
               (name : :string)
               (path : :string))
  => :void
  (let (file (fs-path (fs-find-root self.roots name) path write: #t))
    (fs-check-reservations! self file)
    (try
     (close-output-port (open-output-file [path: file create: #t permissions: #o600]))
     (log.debug "file created" root: name path: path)
     (catch (file-exists-exception? _) (fs-regular! file)))))

(def (fs-mkdir (self : fs-service)
               (name : :string)
               (path : :string))
  => :void
  (let (file (fs-path (fs-find-root self.roots name) path write: #t))
    (fs-check-reservations! self file)
    (create-directory [path: file permissions: #o700])
    (log.debug "directory created" root: name path: path)))

(def (fs-delete (self      : fs-service)
                (name      : :string)
                (path      : :string)
                (recursive : :boolean))
  => :boolean
  (let (file (fs-path (fs-find-root self.roots name) path write: #t))
    (fs-check-reservations! self file)
    (and (file-exists? file #f)
         (begin
           (fs-delete-path file recursive)
           (log.debug "path deleted" root: name path: path recursive: recursive)
           #t))))

(defrule (fs-request operation body ...)
  (with-service-reply @envelope
    (e (log.debug "filesystem request failed" operation: operation exception: (exception->string e)))
    (log.verbose "filesystem request" operation: operation)
    body ...))

(def (fs-loop (self : fs-service))
  => :void
  (let/cc done
    (while #t
      (<- protocol: proto:/sys/fs
          ((!Roots) (fs-request 'roots (fs-roots self)))
          ((!Stat root: root path: path) (fs-request 'stat (fs-stat self root path)))
          ((!List root: root path: path)
           (fs-request 'list (fs-list-files (fs-find-root self.roots root) path self.config.max-entries)))
          ((!GetFile root: root path: path encoding: encoding)
           (fs-request 'get-file (fs-get-file self @envelope root path encoding)))
          ((!PutFile root: root path: path size: size encoding: encoding)
           (fs-request 'put-file (fs-put-file self @envelope root path size encoding)))
          ((!Touch root: root path: path) (fs-request 'touch (fs-touch self root path)))
          ((!Mkdir root: root path: path) (fs-request 'mkdir (fs-mkdir self root path)))
          ((!Delete root: root path: path recursive: recursive)
           (fs-request 'delete (fs-delete self root path recursive)))
          protocol: proto:transfer/events
          ((!TransferDone transfer: entry)
           (using (entry :- service-transfer)
             (when entry.thread
               (join-worker! entry.thread log.debug "error joining transfer")))
           (set! self.transfers (remq1 entry self.transfers)))
          protocol: proto:/actor/control
          ,(@status (fs-request 'status (fs-status self)))
          ,(@ping)
          ,(@shutdown (done (void)))
          ,@(@unexpected log.warn)))))

(def (fs-close (self : fs-service))
  => :void
  (log.info "filesystem service stopping")
  (using (control (self.host.network-control) : NetworkControl)
    (with-first-error (attempt failed? failure)
      (for-each (lambda ((entry :- service-transfer))
                  (attempt (lambda () (service-transfer-stop! entry control)))) self.transfers)
      (when failed? (raise failure))))
  (log.info "filesystem service stopped"))

(def (fs-thread (ready     : Completion)
                (config    : FSConfig)
                (directory : :string))
  => :void
  (with-service-error ready log.error "filesystem service failed"
    (create-directory* directory)
    (parameterize ((current-directory directory))
      (using (self (fs-service host: (current-host) peer: (actor-local-peer)
                               config: config roots: (fs-open-roots config))
                   : fs-service)
        (unwind-protect!
          (begin
            (log.info "filesystem service started" roots: (map (lambda ((root :- fs-root)) root.name) self.roots))
            (completion-post! ready (void))
            (fs-loop self))
          (fs-close self))))))

(def (new-fs-params (config :? FSConfig := #f)
                    directory: (directory : :string := (service-directory actor:/sys/fs)))
  => ActorParams
  (let (directory (path-expand directory))
    (ActorParams name: actor:/sys/fs
                 run: (lambda (ready) (fs-thread ready (or config (FSConfig)) directory)))))
