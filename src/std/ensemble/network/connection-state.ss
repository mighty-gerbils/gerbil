;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Connection records, control scheduling and cancellation shared by the connection modules
(import :std/error
        :std/io/interface
        :std/iter
        :std/net/address
        :std/struct/queue
        :std/time/time
        :std/time/timeout
        ../ucan/interface
        ./interface
        ./handshake
        ./config
        ./error
        ./capacity
        ./wire
        ./renewal
        ./stream)
(export (struct-out ConnectionWork
                    ConnectionStream
                    ConnectionScheduler
                    ConnectionParent
                    NetworkConnection
                    ConnectionOpening)
        make-connection-scheduler
        connection-control-reserve!
        connection-control-available
        connection-control-fill!
        connection-control-cancel!
        connection-scheduler-register!
        connection-scheduler-find
        connection-scheduler-credit!
        connection-scheduler-fin!
        connection-stream-control!
        connection-scheduler-reset!
        connection-stream-reset!
        connection-scheduler-remove!
        connection-scheduler-close!
        connection-parent-check-live!
        connection-parent-close!
        connection-transport-close!
        connection-expiration
        connection-opening-control!
        connection-opening-cancel!
        connection-protect-renewal-locked!
        connection-renewal-scopes
        connection-renewal-close!)

(deftype @NetworkConnection NetworkConnection)
(deftype @ConnectionOpening ConnectionOpening)
(deftype @ConnectionParent ConnectionParent)
(deftype @ConnectionScheduler ConnectionScheduler)

;; Reserved controls and unselected managed FIN/credit have no serialized storage.
;; DATA borrows a ring slice; callers must not retain any buffers after release.
(defclass ConnectionWork
  ((owner      :  @ConnectionScheduler)
   (type       :  :fixnum)
   (id         :  :integer)
   (size       :  :fixnum)
   (state      :  :symbol := 'reserved)
   (stream     :? StreamIO := #f)
   (opening    :? @ConnectionOpening := #f)
   (renewal    :? RenewalRound := #f)
   (request    :? RenewalRequest := #f)
   (protected? :  :boolean := #f)
   (header     :  :u8vector := #u8())
   (bytes      :  :u8vector := #u8())
   (start      :  :fixnum := 0)
   (end        :  :fixnum := 0))
  final: #t)

;; Bounded by the live registry, never lifetime IDs. Credit may reference the next
;; pending update while self.in-flight owns the previous one. Retain reset? through
;; completion to suppress duplicates until the parent actually removes this entry.
(defclass ConnectionStream
  ((id     :  :integer)
   (io     :  StreamIO)
   (credit :? ConnectionWork := #f)
   (fin    :? ConnectionWork := #f)
   (reset  :? ConnectionWork := #f)
   (reset? :  :boolean := #f))
  final: #t)

(definstance ControlQueue (QueueOf ConnectionWork))
(definstance StreamQueue (QueueOf ConnectionStream))

;; These records are private implementation contracts, not a Connection facade.
;; One caller serializes ALL transitions, including fill, close and release.
;; error defaults to raw closed state; parent-owned fatal paths replace it before
;; publishing closed?. Raw API closed checks keep their contextual Closed errors.
(defclass ConnectionScheduler
  ((limits         :  ConnectionLimits)
   (quantum        :  :fixnum)
   (control-limit  :  :integer)
   (controls       :  ControlQueue := (ControlQueue))
   (streams        :  StreamQueue := (StreamQueue))
   (control-frames :  :fixnum := 0)
   (control-bytes  :  :fixnum := 0)
   (control-run    :  :fixnum := 0)
   (protected?     :  :boolean := #f)
   (renewal-frames :  :fixnum := 0)
   (renewal-bytes  :  :fixnum := 0)
   (in-flight      :  :t := #f)
   (closed?        :  :boolean := #f)
   (error          :  :t := (Closed "Scheduler closed" where: 'connection-scheduler-close!))
   (parent-owned?  :  :boolean := #f)
   (parent         :? @ConnectionParent := #f))
  final: #t)

;; Retain immutable local limits; peer advertisements never raise local ceilings.
(def (make-connection-scheduler (limits       : ConnectionLimits)
                                (peer-data    : :integer)
                                (peer-control : :integer))
  => ConnectionScheduler
  (unless (<= 1 peer-data #xffffffff)
    (raise-io-error make-connection-scheduler "Invalid peer DATA limit" peer-data))
  (unless (<= 1 peer-control #xffffffff)
    (raise-io-error make-connection-scheduler "Invalid peer control limit" peer-control))
  (ConnectionScheduler limits: limits
                       quantum: (min limits.data-payload peer-data (##greatest-fixnum))
                       control-limit: (min limits.control-payload peer-control)))

;; Fixed-size established-stream controls and owner-managed variable OPEN. Validate
;; the envelope without allocating header/payload. OPEN has no ID until selection;
;; queued? = #f charges staging ownership without making an encoder a FIFO barrier.
;; #f is local capacity refusal. Raw mandatory overflow closes/aborts, then raises.
;; A parent-owned scheduler defers abort so its owner can close the socket first.
(def (connection-control-reserve! (self       : ConnectionScheduler)
                                  (type       : :fixnum)
                                  (id         : :integer)
                                  (size       : :integer)
                                  (mandatory? : :boolean)
                                  (queued?    : :boolean := #t)
                                  (protected? : :boolean := #f))
  => (Maybe ConnectionWork)
  (when self.closed?
    (raise-io-closed connection-control-reserve! "Scheduler closed"))
  (let (expected (cond
                  ((fx= type frame-open) size)
                  ((fx= type frame-open-accept) 8)
                  ((or (fx= type frame-open-reject) (fx= type frame-reset)) 2)
                  ((fx= type frame-window-update) 4)
                  ((fx= type frame-fin) 0)
                  ((renewal-frame? type)
                   (case type
                     ((#x20) 25) ((#x21 #x26 #x34) 10)
                     ((#x24 #x31) 12) ((#x25 #x32 #x33) 8)
                     (else size)))
                  (else
                   (raise-io-error connection-control-reserve!
                                   "Unsupported scheduler control type" type))))
    (unless (and (if (or (fx= type frame-open) (renewal-connection-frame? type))
                   (= id 0) (<= 1 id #xffffffffffffffff))
                 (<= (case type ((#x10) 21) ((#x22) 29) ((#x23) 16) ((#x30) 28) (else 0))
                     size (fx- (##greatest-fixnum) frame-header-size))
                 (or (not protected?) self.protected?)
                 (= size expected))
      (raise-io-error connection-control-reserve! "Invalid control envelope" type id size))
    (let (cost (fx+ frame-header-size expected))
      (if (or (> size self.control-limit)
              (fx>= (if protected? self.renewal-frames (fx- self.control-frames self.renewal-frames))
                    (if protected? 4 (fx- self.limits.pending-control-frames (if self.protected? 4 0))))
              (> cost (connection-control-available self protected?)))
        (if mandatory?
          (let (failure (ResourceLimitExceeded "Mandatory control capacity exhausted" where: 'connection-control-reserve!))
            (if self.parent-owned?
              (begin
                (set! self.error failure)
                (set! self.closed? #t))
              (connection-scheduler-close! self))
            (raise failure))
          #f)
        (let (work (ConnectionWork owner: self type: type id: id size: expected
                                   protected?: protected?
                                   state: (if queued? 'reserved 'staging)))
          (when queued? (enqueue! self.controls work))
          (set! self.control-frames (fx1+ self.control-frames))
          (set! self.control-bytes (fx+ self.control-bytes cost))
          (when protected?
            (set! self.renewal-frames (fx1+ self.renewal-frames))
            (set! self.renewal-bytes (fx+ self.renewal-bytes cost)))
          work)))))

;; Available header-inclusive bytes in one partition, without preallocating it.
(def (connection-control-available (self       : ConnectionScheduler)
                                   (protected? : :boolean))
  => (:- :integer)
  (if protected?
    (- (renewal-protected-bytes self.limits) self.renewal-bytes)
    (- self.limits.pending-control-bytes
       (if self.protected? (renewal-protected-bytes self.limits) 0)
       (fx- self.control-bytes self.renewal-bytes))))

;; Fill exactly once after admission. Codec errors cancel the reservation before
;; propagating. A pending head blocks later controls, but never independent DATA.
(def (connection-control-fill! (work   : ConnectionWork)
                               (fields : List))
  => :void
  (unless (and (memq work.state '(reserved staging)) (not work.stream))
    (raise-io-closed connection-control-fill! "Control reservation is not pending"))
  (try
    (unless (fx= work.type frame-open)
      (set! work.header
        (encode-frame-header
         (FrameHeader type: work.type stream-id: work.id payload-length: work.size)
         limits: work.owner.limits)))
    (set! work.bytes (encode-frame-payload work.type fields limits: work.owner.limits))
    (set! work.end work.size)
    (when (eq? work.state 'staging) (enqueue! work.owner.controls work))
    (set! work.state 'ready)
    (catch (failure)
      (connection-control-cancel! work)
      (raise failure))))

;; Cancellation removes the node immediately, so repeated reserve/cancel cannot
;; leave unbounded tombstones. Selected work can only be released by the transport.
(def (connection-control-cancel! (work : ConnectionWork))
  => :void
  (when (memq work.state '(reserved ready staging))
    (using (self work.owner :- ConnectionScheduler)
      (unless (eq? work.state 'staging)
        (if (eq? (queue-peek self.controls #f) work)
          (dequeue! self.controls)
          (queue-remove! self.controls (cut eq? <> work))))
      (set! self.control-frames (fx1- self.control-frames))
      (set! self.control-bytes (fx- self.control-bytes (fx+ frame-header-size work.size)))
      (when work.protected?
        (set! self.renewal-frames (fx1- self.renewal-frames))
        (set! self.renewal-bytes (fx- self.renewal-bytes (fx+ frame-header-size work.size))))
      (set! work.state 'released)
      (set! work.header #u8())
      (set! work.bytes #u8())
      (set! work.stream #f)
      (set! work.opening #f)
      (set! work.renewal #f)
      (set! work.request #f)
      (set! work.end 0))))

;; Parent must finish acceptance wire ordering BEFORE registering an accepted IO.
;; Registry is bounded by total-streams, not lifetime IDs; no parity/history policy.
(def (connection-scheduler-register! (self   : ConnectionScheduler)
                                     (id     : :integer)
                                     (stream : StreamIO))
  => :void
  (when self.closed?
    (raise-io-closed connection-scheduler-register! "Scheduler closed"))
  (unless (<= 1 id #xffffffffffffffff)
    (raise-io-error connection-scheduler-register! "Invalid stream ID" id))
  (when (fx>= self.streams.length self.limits.total-streams)
    (raise-resource-limit-exceeded connection-scheduler-register! "Stream registry full"))
  (for (entry (in-queue self.streams) :- ConnectionStream)
    (when (or (= entry.id id) (eq? entry.io stream))
      (raise-io-error connection-scheduler-register! "Duplicate stream" id)))
  (enqueue! self.streams (ConnectionStream id: id io: stream)))

;; Only explicit progress hooks search by ID; selection rotates the registry and
;; follows existing control references without a pending-ready registry scan.
(def (connection-scheduler-find (self : ConnectionScheduler)
                                (id   : :integer))
  => (Maybe ConnectionStream)
  (let/cc return
    (for (entry (in-queue self.streams) :- ConnectionStream)
      (when (= entry.id id) (return entry)))
    #f))

;; The parent calls after Reader progress or Writer.close/DATA release. Reserve
;; mandatory capacity before encoding or granting credit. Repeated reads coalesce
;; in StreamIO until selection; a selected credit allows one new pending update.
(def (connection-scheduler-credit! (self : ConnectionScheduler)
                                   (id   : :integer))
  => (Maybe ConnectionWork)
  (connection-scheduler-control! self id #t))

(def (connection-scheduler-fin! (self : ConnectionScheduler)
                                (id   : :integer))
  => (Maybe ConnectionWork)
  (connection-scheduler-control! self id #f))

(def (connection-scheduler-control! (self    : ConnectionScheduler)
                                    (id      : :integer)
                                    (credit? : :boolean))
  => (Maybe ConnectionWork)
  (when self.closed?
    (raise-io-closed connection-scheduler-control! "Scheduler closed"))
  (let (entry (connection-scheduler-find self id))
    (and entry (connection-stream-control! self entry credit?))))

;; Entry-based service sweeps avoid repeating the bounded ID lookup for every IO.
(def (connection-stream-control! (self    : ConnectionScheduler)
                                 (entry   : ConnectionStream)
                                 (credit? : :boolean))
  => (Maybe ConnectionWork)
  (let (pending (if credit? entry.credit entry.fin))
    (cond
     ((or entry.reset? (not (stream-io-control-ready? entry.io credit?)))
      (when pending (connection-control-cancel! pending))
      #f)
     ((and pending (eq? (ConnectionWork-state pending) 'ready)) pending)
     (else
      (using (work (connection-control-reserve!
                    self (if credit? frame-window-update frame-fin)
                    entry.id (if credit? 4 0) #t) :- ConnectionWork)
        (set! work.stream entry.io)
        (if credit? (set! entry.credit work) (set! entry.fin work))
        (set! work.state 'ready)
        work)))))

;; Abort before discarding unsent managed work. A peer RESET (send? = #f) also
;; suppresses a queued local RESET, never a transport-owned frame. Failed queue
;; preparation remains owned for close. The raw hook does not install notifications.
(def (connection-scheduler-reset! (self   : ConnectionScheduler)
                                  (id     : :integer)
                                  (reason : :integer)
                                  (send?  : :boolean := #t))
  => (Maybe ConnectionWork)
  (when self.closed?
    (raise-io-closed connection-scheduler-reset! "Scheduler closed"))
  (unless (<= 1 reason #xffff)
    (raise-io-error connection-scheduler-reset! "Invalid RESET reason" reason))
  (let (entry (connection-scheduler-find self id))
    (and entry (connection-stream-reset! self entry reason send?))))

(def (connection-stream-reset! (self   : ConnectionScheduler)
                               (entry  : ConnectionStream)
                               (reason : :integer)
                               (send?  : :boolean))
  => (Maybe ConnectionWork)
  ;; Suppress peer echo BEFORE abort publishes its wake; the parent operation lock
  ;; excludes service/selection until queued local work has also been cancelled.
  (unless send? (set! entry.reset? #t))
  (try
    (stream-io-abort! entry.io)
    (finally
      (when entry.credit (connection-control-cancel! entry.credit))
      (when entry.fin (connection-control-cancel! entry.fin))
      (when (and (not send?) entry.reset)
        (connection-control-cancel! entry.reset))))
  (and send? (not entry.reset?)
       (using (work (connection-control-reserve! self frame-reset entry.id 2 #t) :- ConnectionWork)
         (set! entry.reset work)
         (connection-control-fill! work [reason])
         (set! work.stream entry.io)
         (set! entry.reset? #t)
         work)))

;; Parent removes only after stream ownership AND managed control work retire.
;; This does not abort or reclaim the parent's protocol slots/notifications.
(def (connection-scheduler-remove! (self : ConnectionScheduler)
                                   (id   : :integer))
  => :void
  (when self.in-flight
    (using (work self.in-flight :- ConnectionWork)
      (when (= work.id id)
        (raise-io-error connection-scheduler-remove! "Stream frame still borrowed" id))))
  (let (entry (connection-scheduler-find self id))
    (when entry
      (using (entry :- ConnectionStream)
        (for-each
         (lambda (work)
           (when (and work (not (eq? (ConnectionWork-state work) 'released)))
             (raise-io-error connection-scheduler-remove! "Stream controls still owned" id)))
         [entry.credit entry.fin entry.reset])
        (unless (stream-io-retirable? entry.io)
          (raise-io-error connection-scheduler-remove! "Stream not retired" id)))
      (queue-remove! self.streams (cut eq? <> entry)))))

;; Close discards queued and unfilled controls, but retains in-flight storage and
;; its budget until transport release. Repeated close is idempotent.
(def (connection-scheduler-close! (self : ConnectionScheduler))
  => :void
  (set! self.closed? #t)
  ;; Unqueued encoding reservations remain owned by their admission workers.
  (let loop ()
    (unless (queue-empty? self.controls)
      (connection-control-cancel! (queue-peek self.controls))
      (loop)))
  (for (entry (in-queue self.streams) :- ConnectionStream)
    (stream-io-abort! entry.io)))

;; ALL scheduler transitions go through mx. The scheduler field is internal
;; observation only: never mix raw transitions with a running parent. One service
;; thread continues while the writer/output consumer borrows its ONE work item.
(defclass ConnectionParent
  ((scheduler     :  ConnectionScheduler)
   (mx            :  :mutex := (make-mutex 'connection-parent))
   (wake          :  StreamWake := (StreamWake))
   (worker        :? :thread := #f)
   (reader-worker :? :thread := #f)
   (writer-worker :? :thread := #f)
   (started?      :  :boolean := #f)
   (initiator?    :  :boolean := #f)
   (local-open-id :  :integer := 0)
   (peer-open-id  :  :integer := 0)
   (connection    :? @NetworkConnection := #f)
   (socket        :? StreamSocket := #f)
   (expire        :? :integer := #f)
   (closed?       :  :boolean := #f)
   (error         :  :t := #f))
  final: #t)

;; Caller holds mx. Expiry closes admission atomically, without stream cleanup or
;; socket IO under the lock. The enclosing boundary closes the socket after unwind.
;; Fatal paths publish scheduler.error with closed? under mx BEFORE unwinding.
;; closed?, not error truthiness, distinguishes a failure (which may be #f).
;; expired? carries an authoritative stream-lock observation across lock release;
;; even a backwards clock adjustment must not undo that observed expiration.
;; An unattached parent remains useful for standalone accepted-IO scheduling.
(def (connection-parent-check-live! (self     : ConnectionParent)
                                    (expired? : :boolean := #f))
  => :void
  (when (and (not self.closed?)
             (or self.scheduler.closed? expired?
                 (and self.expire (>= (current-time-seconds) self.expire))))
    (set! self.error (if self.scheduler.closed?
                         self.scheduler.error
                         (Closed "Connection authorization expired"
                                 where: 'connection-parent-check-live!)))
    (set! self.closed? #t)
    (set! self.scheduler.error self.error)
    (set! self.scheduler.closed? #t))
  (when self.closed? (raise self.error)))

;; Stop admission, then close the retained native view OUTSIDE every parent/stream/
;; wake lock, BEFORE wake/abort cleanup can block or raise. Native close is idempotent
;; (including TLS native-state release), so concurrent/repeated close has one owner.
;; NEVER release an external borrow or join here. Each cleanup phase is attempted once.
(def (connection-parent-close! (self    : ConnectionParent)
                               (failure : :t := (Closed "Connection parent closed" where: 'connection-parent-close!)))
  => :void
  (try
    (with-stream-io-lock self.mx
      ;; Failure values need not be truthy or even exception objects.
      ;; A fatal scheduler transition already won over this explicit close.
      (unless self.closed?
        (set! self.error (if self.scheduler.closed? self.scheduler.error failure))
        (set! self.closed? #t))
      (set! self.scheduler.error self.error)
      (set! self.scheduler.closed? #t)
      (void))
    (finally
      ;; Preserve socket-before-abort ordering even when native close or wake fails.
      (try
        (when self.socket (connection-transport-close! self.socket))
        (finally
          (try
            (stream-wake-signal! self.wake)
            (finally
              (with-stream-io-lock self.mx
                (connection-scheduler-close! self.scheduler)
                (when self.connection
                  (for-each
                    (lambda (opening)
                      (connection-opening-cancel! opening self.error reason-closed #f))
                    self.connection.openings)
                  (connection-renewal-close! self.connection self.error))))))))))

;; The retained high-level view owns native close; never close a raw pre-TLS alias.
(def (connection-transport-close! (socket : StreamSocket))
  => :void
  (socket.close))

;; The Network owns connection notifications and invokes activate only after
;; CONFIRM/setup handoff. Stream admission/notifications belong to this connection.
(defclass NetworkConnection
  ((this           : Connection)
   (network        : Network)
   (monitor        : NetworkMonitor)
   (candidate      : Handshake)
   (config         : NetworkConfig)
   (capacity       :? NetworkCapacity)
   (parent         : ConnectionParent)
   (address        : Address)
   (peer-address   : Address)
   (ready?         : :boolean)
   (openings       : (List @ConnectionOpening))
   (renewal        : RenewalScope)
   (renewal-cv     : :condvar)
   (timeout-mx     : :mutex)
   (input-timeout  : IOTimeout)
   (output-timeout : IOTimeout))
  final: #t
  constructor: :init!)

;; One reservation per stream, retained through its worker/notifications, protocol
;; controls and actual IO retirement. No detached admission queue or task backlog.
(defclass ConnectionOpening
  ((owner         :  NetworkConnection)
   (direction     :  :fixnum)
   (deadline      :  :integer)
   (protocol      :  :string := "")
   (preferred     :  :integer := 0) ; outgoing proof expiry
   (required      :  :integer := 0) ; minimum on the wire
   (expire        :  :integer := 0)
   (peer-window   :  :integer := 0)
   (id            :  :integer := 0)
   (auth          :? Token := #f)
   (linked?       :  :boolean := #f)
   (renewal       :? RenewalScope := #f)
   (blobs         :  (List :u8vector) := [])
   (tokens        :  :vector := #())
   (phase         :  :symbol := 'preparing)
   (pending?      :  :boolean := #t)
   (accepted?     :  :boolean := #f)
   (success?      :  :boolean := #f)
   (cancelled?    :  :boolean := #f)
   (cancel-send?  :  :boolean := #f)
   (cancel-reason :  :fixnum := reason-cancelled)
   (staging?      :  :boolean := #f)
   (error         :  :t := #f)
   (io            :? StreamIO := #f)
   (stream        :? Stream := #f)
   (registered?   :  :boolean := #f)
   (notified?     :  :boolean := #f)
   (control       :? ConnectionWork := #f)
   (terminal      :? ConnectionWork := #f)
   (worker        :? :thread := #f)
   (done?         :  :boolean := #f)
   (charged?      :  :boolean := #f)
   (cv            :  :condvar := (make-condition-variable 'stream-admission)))
  final: #t)

(def (connection-expiration (self : NetworkConnection))
  => :integer
  (with-stream-io-lock self.parent.mx
    (or self.parent.expire self.candidate.expire)))

;; Reserve before serializing. OPEN carries id=0 until selection commits the next
;; ID in actual writer order. All other controls already have a wire-observed ID.
(def (connection-opening-control! (entry      : ConnectionOpening)
                                  (type       : :fixnum)
                                  (fields     : List)
                                  (mandatory? : :boolean))
  => ConnectionWork
  (using (p entry.owner.parent :- ConnectionParent)
    (let* ((size (frame-payload-size type fields p.scheduler.limits))
           (work (connection-control-reserve! p.scheduler type
                                              (if (fx= type frame-open) 0 entry.id) size mandatory?)))
      (unless work
        (raise-resource-limit-exceeded connection-opening-control! "Stream control capacity exhausted"))
      (using (work :- ConnectionWork)
        (set! work.opening entry)
        (connection-control-fill! work fields)
        (stream-wake-signal! p.wake)
        work))))

;; Cancellation marks first failure and wakes the local caller immediately, but
;; retains the reservation until the worker and all protocol ownership have ended.
(def (connection-opening-cancel! (entry   : ConnectionOpening)
                                 (failure : :t)
                                 (reason  : :fixnum)
                                 (send?   : :boolean))
  => :void
  (using (p entry.owner.parent :- ConnectionParent)
    (unless entry.cancelled?
      (set! entry.cancelled? #t)
      (set! entry.error failure)
      (set! entry.cancel-reason reason)
      (set! entry.cancel-send? send?))
    (unless send? (set! entry.cancel-send? #f))
    ;; Publication is not cleanup completion: a retry must still abort an exposed
    ;; but unregistered IO whose first lock acquisition was interrupted.
    (try
      (when entry.io (stream-io-abort! entry.io))
      (when (and entry.control (not entry.staging?))
        (connection-control-cancel! entry.control))
      (cond
       (entry.registered?
        (unless p.scheduler.closed?
          (connection-scheduler-reset! p.scheduler entry.id entry.cancel-reason entry.cancel-send?)))
       ((and entry.cancel-send? (not entry.terminal) (not p.scheduler.closed?) (> entry.id 0))
        (set! entry.terminal
          (connection-opening-control! entry
                                       (if (and (fx= entry.direction DIRECTION-IN)
                                                (not (eq? entry.phase 'accept-sent)))
                                         frame-open-reject frame-reset)
                                       [entry.cancel-reason] #t))))
      (unless entry.cancel-send?
        (when entry.terminal (connection-control-cancel! entry.terminal)))
      (finally
        (condition-variable-broadcast! entry.cv)
        (stream-wake-signal! p.wake)))))

;; Called under parent mx. Protect capacity atomically, without revoking an
;; existing borrow or increasing the configured aggregate limits.
(def (connection-protect-renewal-locked! (self : NetworkConnection))
  => :boolean
  (using (scheduler self.parent.scheduler :- ConnectionScheduler)
    (or scheduler.protected?
        (and (>= scheduler.limits.pending-control-frames 4)
             (>= scheduler.limits.pending-control-bytes (renewal-protected-bytes scheduler.limits))
             (<= scheduler.control-frames (fx- scheduler.limits.pending-control-frames 4))
             (<= scheduler.control-bytes (- scheduler.limits.pending-control-bytes
                                            (renewal-protected-bytes scheduler.limits)))
             (begin (set! scheduler.protected? #t) #t)))))

(def (connection-renewal-scopes (self : NetworkConnection))
  => (List RenewalScope)
  (cons self.renewal
        (map cdr
             (list-sort (lambda (a
                                 b)
                          (< (car a) (car b)))
                        (filter-map (lambda (entry)
                                      (and entry.renewal
                                           (cons (if entry.io entry.io.expire 0) entry.renewal))) self.openings)))))

(def (connection-renewal-close! (self    : NetworkConnection)
                                (failure : :t))
  => :void
  (for-each
    (lambda (scope)
      (for-each (lambda (request)
                  (when (eq? request.state 'pending)
                    (set! request.state 'failed)
                    (set! request.error failure))) scope.requests)
      (when scope.wire-request
        (set! scope.wire-request.state 'failed)
        (set! scope.wire-request.error failure))
      (when scope.deferred
        (set! scope.deferred.retired? #t)
        (set! scope.deferred #f))
      (for-each
        (lambda (round)
          (unless round.retired?
            (set! round.retired? #t)
            (set! round.failed? #t)
            (set! round.error failure)
            (set! round.phase 'failed))
          (condition-variable-broadcast! round.cv))
        scope.owned)
      (set! scope.active #f))
    (connection-renewal-scopes self))
  (condition-variable-broadcast! self.renewal-cv))
