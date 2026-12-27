;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Private managed scheduling, accepted-stream dispatch and framed socket workers
(import :std/error
        :std/interface
        :std/io/interface
        :std/iter
        :std/net/address
        :std/number/misc
        :std/struct/queue
        :std/time/time
        :std/time/timeout
        ../ucan/interface
        ./interface
        ./snapshot
        ./auth
        ./handshake
        ./log
        ./config
        ./error
        ./capacity
        ./wire
        ./renewal
        ./thread
        ./stream
        ./connection-state
        ./connection-renewal)
(export (struct-out ConnectionScheduler
                    ConnectionWork
                    ConnectionStream)
        make-connection-scheduler
        connection-control-reserve!
        connection-control-available
        connection-control-fill!
        connection-control-cancel!
        connection-scheduler-register!
        connection-scheduler-credit!
        connection-scheduler-fin!
        connection-scheduler-reset!
        connection-scheduler-remove!
        connection-scheduler-next!
        connection-work-release!
        connection-scheduler-close!
        (struct-out ConnectionParent)
        make-connection-parent
        connection-parent-attach!
        connection-parent-start!
        connection-parent-register!
        connection-parent-next!
        connection-parent-release!
        connection-parent-reset!
        connection-parent-remove!
        connection-parent-close!
        connection-parent-join!
        (struct-out NetworkConnection
                    ConnectionOpening)
        connection-opening-cancel!
        connection-dispatch-opening!
        make-network-connection
        connection-streams
        connection-activate!
        connection-shutdown!
        connection-expiration
        connection-enable-renewable!
        connection-protect-renewal!
        connection-request-renewal!
        connection-renewal-close!
        connection-renewal-dispatch!)

;; At most one bounded traversal per turn. Rotation before commit preserves progress
;; if a stream throws; errors propagate for parent cleanup, never blanket-suppressed.
(def (connection-scheduler-data! (self : ConnectionScheduler))
  => (Maybe ConnectionWork)
  (let loop ((remaining self.streams.length))
    (if (fxzero? remaining)
      #f
      (let (entry (queue-peek self.streams))
        ;; Allocate the new node before removing the old ownership reference.
        (enqueue! self.streams entry)
        (dequeue! self.streams)
        (let (stream entry.io)
          ;; Publish the parent's provisional owner BEFORE commitment or encoding.
          ;; Its stream reference suffices even if commit raises before returning
          ;; the slice. Raw schedulers retain their immediate error cleanup below.
          (let (provisional
                (and self.parent-owned?
                     (ConnectionWork owner: self type: frame-data id: entry.id size: 0
                                     state: 'in-flight stream: stream)))
            (when provisional (set! self.in-flight provisional))
            (or (try
                  (let-values (((bytes start end)
                                (stream-io-data-commit! stream self.quantum #t self.parent-owned?)))
                    (if bytes
                      (using (work (or provisional
                                       (ConnectionWork owner: self type: frame-data id: entry.id size: 0
                                                       state: 'in-flight stream: stream))
                                   :- ConnectionWork)
                        (set! work.size (fx- end start))
                        (set! work.bytes bytes)
                        (set! work.start start)
                        (set! work.end end)
                        (set! work.header
                          (encode-frame-header
                           (FrameHeader type: frame-data stream-id: entry.id payload-length: work.size)
                           limits: self.limits))
                        (set! self.in-flight work)
                        (set! self.control-run 0)
                        work)
                      (begin
                        ;; No commitment: retire only the provisional record, without
                        ;; calling release on an ineligible stream or taking its locks.
                        (when provisional
                          (set! self.in-flight #f)
                          (using (provisional :- ConnectionWork)
                            (set! provisional.state 'released)
                            (set! provisional.stream #f)))
                        #f)))
                  (catch (failure)
                    (if self.parent-owned?
                      (begin
                        (set! self.error failure)
                        (set! self.closed? #t))
                      ;; Attempt abort before ending provisional ownership.
                      (try
                        (stream-io-abort! stream failure)
                        (finally
                          (if self.in-flight
                            (connection-work-release! self.in-flight)
                            (stream-io-data-release! stream)))))
                    (raise failure)))
                (loop (fx1- remaining)))))))))

;; Managed FIN/credit are checked again at selection. The reservation stays queued
;; and accounted through commitment/construction. Parent failure promotes it for
;; socket-first cleanup; raw failure aborts/releases it locally.
;; Do not use raw fill's cancellation path after acquiring StreamIO ownership.
(def (connection-control-select! (work : ConnectionWork))
  => (Maybe ConnectionWork)
  (using (self work.owner :- ConnectionScheduler)
    (let (selected?
          (if work.request
            (connection-renewal-request-select! work)
            (if work.renewal
              (connection-renewal-select! work)
              (if work.opening
                (connection-opening-select! work)
                (if (and work.stream (not (fx= work.type frame-reset)))
                  (try
                    (let* ((credit? (fx= work.type frame-window-update))
                           (value (stream-io-control-commit! work.stream credit?)))
                      (and (if credit? (fx> value 0) value)
                           (begin
                             (set! work.header
                               (encode-frame-header
                                (FrameHeader type: work.type stream-id: work.id payload-length: work.size)
                                limits: self.limits))
                             (set! work.bytes
                               (encode-frame-payload work.type (if credit? [value] []) limits: self.limits))
                             (set! work.end work.size)
                             #t)))
                    (catch (failure)
                      (if self.parent-owned?
                        (begin
                          ;; The head may already own FIN or a credit grant. Promote it
                          ;; out of the cancelable queue without returning its budget.
                          (dequeue! self.controls)
                          (set! work.state 'in-flight)
                          (set! self.in-flight work)
                          (set! self.error failure)
                          (set! self.closed? #t))
                        (try
                          (stream-io-abort! work.stream failure)
                          (finally
                            (try
                              (when (fx= work.type frame-fin)
                                (stream-io-fin-release! work.stream))
                              (finally (connection-control-cancel! work))))))
                      (raise failure)))
                  #t)))))
      (if selected?
        (begin
          (dequeue! self.controls)
          (set! work.state 'in-flight)
          (set! self.in-flight work)
          (when (fx< self.control-run self.limits.control-burst)
            (set! self.control-run (fx1+ self.control-run)))
          work)
        (begin
          (connection-control-cancel! work)
          #f)))))

;; One transport borrow at a time prevents a worker-local backlog and enforces
;; wire selection order. No ready DATA means controls continue beyond the burst.
(def (connection-scheduler-next! (self : ConnectionScheduler))
  => (Maybe ConnectionWork)
  (when self.closed?
    (raise-io-closed connection-scheduler-next! "Scheduler closed"))
  (if self.in-flight
    #f
    (let (data-turn? (fx>= self.control-run self.limits.control-burst))
      (or (and data-turn? (connection-scheduler-data! self))
          (let loop ()
            (let (control (queue-peek self.controls #f))
              (if (and control (eq? control.state 'ready))
                (or (connection-control-select! control) (loop))
                (and (not data-turn?) (connection-scheduler-data! self)))))))))

;; Call only once transport no longer borrows header/bytes, on success OR failure.
;; Transport failure must close the scheduler first, aborting DATA/FIN before release.
;; Raw StreamIO release aborts on deadline failure and cleans up raised errors
;; locally. With a supplied lease, unknown exceptions retain work for parent cleanup.
;; A DATA/FIN release deferred by the connection lease returns #f with ALL ownership
;; retained. The parent must close/abort, then retry without the gate. Default is void.
;; After ATTEMPTING release the consumer must not use the cached header/payload:
;; an unknown exception can follow partial local progress, handled by idempotent retry.
(def (connection-work-release! (work              :  ConnectionWork)
                               (connection-expire :? :integer := #f))
  => (Maybe :void)
  (when (eq? work.state 'in-flight)
    (using (self work.owner :- ConnectionScheduler)
      (let (released? (not connection-expire))
        (try
          (try
            (set! released?
              (not (eq? (cond
                         ((fx= work.type frame-data)
                          (stream-io-data-release! work.stream connection-expire))
                         ((and work.stream (fx= work.type frame-fin))
                          (stream-io-fin-release! work.stream connection-expire)))
                        #f)))
            (finally
              ;; Raw failures finish locally; leased failures retain unfinished
              ;; ownership until socket-first close and an ungated release.
              (when released?
                (unless (fx= work.type frame-data)
                  (set! self.control-frames (fx1- self.control-frames))
                  (set! self.control-bytes (fx- self.control-bytes (fx+ frame-header-size work.size)))
                  (when work.protected?
                    (set! self.renewal-frames (fx1- self.renewal-frames))
                    (set! self.renewal-bytes (fx- self.renewal-bytes (fx+ frame-header-size work.size)))))
                (set! self.in-flight #f)
                (set! work.state 'released)
                (set! work.header #u8())
                (set! work.bytes #u8())
                (set! work.stream #f)
                (set! work.start 0)
                (set! work.end 0)
                ;; The outer catch already owns failure cleanup. Do not establish
                ;; another allocating protection boundary after releasing work.
                (when work.opening (connection-opening-released! work))
                (when work.renewal (connection-renewal-released! work))
                (set! work.opening #f)
                (set! work.renewal #f)
                (set! work.request #f))))
          (catch (failure)
            ;; Preserve unfinished DATA/FIN ownership, but clear references after
            ;; irreversible release even when its notification did not return.
            (when (eq? work.state 'released)
              (set! work.opening #f)
              (set! work.renewal #f)
              (set! work.request #f))
            ;; Include late finalization failures before unwinding parent mx.
            (when (and connection-expire (not self.closed?))
              (set! self.error failure)
              (set! self.closed? #t))
            (raise failure)))
        (if released? (void) #f)))))

;;; Accepted-stream parent and fixed transport lifetime

(def (make-connection-parent (limits       : ConnectionLimits)
                             (peer-data    : :integer)
                             (peer-control : :integer))
  => ConnectionParent
  (let (self (ConnectionParent scheduler: (make-connection-scheduler limits peer-data peer-control)))
    ;; Set the private cleanup owner before the service can reserve any control.
    (set! self.scheduler.parent-owned? #t)
    (set! self.scheduler.parent self)
    (with-stream-io-lock self.mx
      (set! self.worker (spawn-network-thread 'connection-parent-service
                         (lambda () (connection-parent-service-thread self)))))
    self))

;; Trusted establishment handoff, not authentication: caller has completed CONFIRM
;; and stopped ALL handshake IO/ownership, including ownership of any pre-TLS view.
;; Consume a separately owned socket even on rejection. Configure it before taking
;; parent locks; no worker may use it until this call succeeds. Retain the view and
;; fixed expire after close, both for one-time attachment and idempotent close retry.
;; expire is deliberately :t so malformed metadata also reaches socket cleanup.
(def (connection-parent-attach! (self   : ConnectionParent)
                                (socket : StreamSocket)
                                (expire : :t))
  => :void
  (let (attached? #f)
    (try
      (unless (uint64? expire)
        (raise-io-error connection-parent-attach! "Invalid connection expiration" expire))
      (socket.set-input-timeout! !NoTimeout)
      (socket.set-output-timeout! !NoTimeout)
      (with-stream-io-lock self.mx
        (with-stream-io-lock self.wake.mx
          (connection-parent-check-live! self)
          (when self.socket
            (raise-io-error connection-parent-attach! "Transport already attached"))
          (unless (> expire (current-time-seconds))
            (raise-io-closed connection-parent-attach! "Connection authorization expired"))
          (set! self.socket socket)
          (set! self.expire expire)
          (set! attached? #t)
          (stream-wake-signal-locked! self.wake #t)))
      (catch (failure)
        (try
          (unless attached? (connection-transport-close! socket))
          (finally
            (when (or attached? (with-stream-io-lock self.mx self.closed?))
              (connection-parent-close! self failure))))
        (raise failure)))))

;; Register an already accepted IO exactly once. Hold BOTH stream locks so neither
;; direction can see a partial attachment. Acquire the leaf before publication;
;; rejection/interrupted acquisition leaves the IO untouched, including IO owned
;; by another parent. No blocking operation follows the enqueue/attachment pair.
(def (connection-parent-register! (self : ConnectionParent)
                                  (id   : :integer)
                                  (io   : StreamIO))
  => :void
  (try
    (with-stream-io-lock self.mx
      (when self.started?
        (raise-io-error connection-parent-register! "Accepted setup is already sealed" id))
      (with-stream-io-lock io.input-mx
        (with-stream-io-lock io.output-mx
          (when io.wake
            (raise-io-error connection-parent-register! "Stream already attached" id))
          (with-stream-io-lock self.wake.mx
            (connection-parent-check-live! self)
            (connection-scheduler-register! self.scheduler id io)
            (set! io.wake self.wake)
            (stream-wake-signal-locked! self.wake #t)))))
    (catch (failure)
      ;; Ordinary registry rejection still leaves a healthy parent and IO alone.
      (when (with-stream-io-lock self.mx self.closed?)
        (connection-parent-close! self failure))
      (raise failure))))

;; The bounded registry is not mutated during iteration. Ordinary sweeps are O(N)
;; observations/admissions via entries; cancellation can additionally traverse the
;; bounded control queue. Retirement is explicit, not an implicit protocol-ID policy.
(def (connection-parent-service-thread (self : ConnectionParent))
  => :void
  (try
    (let loop ((deadline #f))
      (stream-wake-take! self.wake #t deadline)
      (when self.connection (connection-renewal-reap! self.connection))
      (let ((next #f) (closed? #f))
        (with-stream-io-lock self.mx
          (set! closed? self.scheduler.closed?)
          (unless closed?
            (connection-parent-check-live! self)
            (set! next (and self.expire (seconds->time self.expire)))
            (when self.connection
              (set! next (connection-service-openings! self.connection next))
              (set! next (connection-renewal-service! self.connection next)))
            (for (entry (in-queue self.scheduler.streams) :- ConnectionStream)
              (let-values (((aborted? active) (stream-io-status entry.io)))
                (connection-parent-check-live! self)
                (if aborted?
                  (unless entry.reset?
                    (connection-stream-reset! self.scheduler entry reason-closed #t))
                  (begin
                    (connection-stream-control! self.scheduler entry #t)
                    (connection-stream-control! self.scheduler entry #f)))
                (when (and active (or (not next) (< (time->seconds active) (time->seconds next))))
                  (set! next active))))
            (connection-parent-check-live! self)
            ;; Output may have consumed its own wake before these admissions.
            (stream-wake-signal! self.wake #f)))
        ;; Service may cancel the last stale credit/FIN retaining a completed
        ;; opening. Reap after that scan rather than wait for unrelated traffic.
        (when self.connection (connection-reap-openings! self.connection))
        (unless closed? (loop next))))
    (catch (failure)
      (connection-parent-close! self failure)
      (raise failure))))

;; Blocking single-consumer selection. Clear output readiness before each scan;
;; service cannot consume this bit, nor can output consume the timer's bit.
(def (connection-parent-next! (self : ConnectionParent))
  => ConnectionWork
  (let (work #f :? ConnectionWork)
    (try
      (let loop ((wait? #f))
        => ConnectionWork
        (stream-wake-take! self.wake #f #f wait?)
        (with-stream-io-lock self.mx
          (connection-parent-check-live! self)
          (let (borrowed self.scheduler.in-flight)
            (try
              (set! work (connection-scheduler-next! self.scheduler))
              (finally
                ;; A raising selection can retain provisional DATA or promoted FIN/
                ;; credit. Never claim a work item already borrowed by the consumer.
                (unless borrowed (set! work self.scheduler.in-flight)))))
          ;; Selection can wait for stream locks. Do not hand newly selected work
          ;; to the consumer if the lease expired during that wait.
          (connection-parent-check-live! self))
        (let (selected work)
          (or selected (loop #t))))
      (catch (failure)
        (try
          (connection-parent-close! self failure)
          (finally
            ;; Only this call's untransferred work, NEVER an earlier consumer borrow.
            (when work (connection-parent-release-owned! self work))))
        (raise failure)))))

;; The caller has already attempted socket-first close/abort and ended the borrow.
;; Never re-enter close or retry a failed release. Notify outside the release lock.
(def (connection-parent-release-owned! (self : ConnectionParent)
                                       (work : ConnectionWork))
  => :void
  (try
    (with-stream-io-lock self.mx
      (connection-work-release! work))
    (finally (stream-wake-signal! self.wake))))

;; Call only after the real output borrow ends, including on shutdown. Failure
;; closes the socket before abort/release; cleanup remains mandatory on every path.
(def (connection-parent-release! (self : ConnectionParent)
                                 (work : ConnectionWork))
  => :void
  (when
      (try
        (with-stream-io-lock self.mx
          (unless self.closed? (connection-parent-check-live! self))
          (if self.closed?
              #t
              (begin
                (connection-parent-check-live! self (not (connection-work-release! work self.expire)))
                (stream-wake-signal! self.wake)
                #f)))
        (catch (failure)
          ;; Mandatory cleanup after any failed operation, not an operation retry.
          (try
            (connection-parent-close! self failure)
            (finally (connection-parent-release-owned! self work)))
          (raise failure)))
    ;; Outside the operation catch: a close that rethrows must not be closed again.
    (try
      (connection-parent-close! self)
      (finally (connection-parent-release-owned! self work)))))

;; A remote RESET must use send? = #f here, not abort the IO first outside mx.
(def (connection-parent-reset! (self   : ConnectionParent)
                               (id     : :integer)
                               (reason : :integer)
                               (send?  : :boolean := #t))
  => (Maybe ConnectionWork)
  (try
    (with-stream-io-lock self.mx
      (connection-parent-check-live! self)
      (let (work (connection-scheduler-reset! self.scheduler id reason send?))
        (connection-parent-check-live! self)
        work))
    (catch (failure)
      (connection-parent-close! self failure)
      (raise failure))))

;; Retains the one-time attachment; an IO cannot be recycled into another parent.
(def (connection-parent-remove! (self : ConnectionParent)
                                (id   : :integer))
  => :void
  (with-stream-io-lock self.mx
    (unless self.closed?
      (let (entry (connection-scheduler-find self.scheduler id))
        (when entry
          (using (entry :- ConnectionStream)
            (let-values (((aborted? active) (stream-io-status entry.io)))
              ;; Require a terminal snapshot, not merely the absence of an abort:
              ;; active IO could abort before the raw scheduler's retirement check.
              (when active
                (raise-io-error connection-parent-remove! "Stream not retired" id))
              (when (and aborted? (not entry.reset?))
                (raise-io-error connection-parent-remove! "Stream RESET pending service" id)))))))
    (connection-scheduler-remove! self.scheduler id)))

;; Join every published worker even if an earlier worker failed. Capture relative
;; timeout once for the entire join, and skip the caller rather than self-joining.
;; Snapshot under mx so partial startup cannot hide an already started worker.
;; The same deadline bounds snapshot acquisition; either wait raises Timeout when
;; no explicit timeout value was supplied. Caller cancellation remains unchanged.
;; Call outside all parent/stream/wake locks, normally after close!.
(def (connection-parent-join! (self          : ConnectionParent)
                              (timeout       : :t := absent-obj)
                              (timeout-value : :t := absent-obj))
  => :t
  (let* ((deadline (if (real? timeout)
                     (seconds->time (+ (##current-time-point) timeout))
                     timeout))
         (workers
          (unwind-protect!
            (and (mutex-lock! self.mx deadline)
                 [self.worker self.reader-worker self.writer-worker])
            (when (eq? (mutex-state self.mx) (current-thread))
              (mutex-unlock! self.mx))))
         (marker (box #f)) (failed? #f) (failure #f))
    (if (not workers)
      (if (eq? timeout-value absent-obj)
        (raise-timeout connection-parent-join! "Worker snapshot timed out" timeout)
        timeout-value)
      (let loop ((rest workers))
        (if (null? rest)
          (if failed? (raise failure) (void))
          (let (worker (car rest))
            (if (or (not worker) (eq? worker (current-thread)))
              (loop (cdr rest))
              (let (result
                    (try
                      (thread-join! worker deadline
                                    (if (eq? timeout-value absent-obj) absent-obj marker))
                      ;; Only this wrapper proves the worker terminated. A join
                      ;; timeout or other join-operation failure is NOT
                      ;; worker completion and must escape without being hidden.
                      (catch (uncaught-exception? e)
                        (unless failed?
                          (set! failed? #t)
                          (set! failure (uncaught-exception-reason e))))
                      (catch (join-timeout-exception? e)
                        (raise-timeout connection-parent-join! "Thread join timed out" worker timeout))))
                ;; Marked workers return failures after unwinding. Inspect the
                ;; result here, not a catch-all around join: a worker may itself
                ;; raise Timeout, and we must still join the remaining workers.
                (when (and (NetworkThreadError? result) (not failed?))
                  (set! failed? #t)
                  (set! failure (NetworkThreadError-exception result)))
                (if (eq? result marker) timeout-value (loop (cdr rest)))))))))))

;;; Restricted accepted-stream transport bridge

;; Raw preaccepted setup requires completed OPEN/acceptance ordering with no pending
;; admissions. Public activation installs its admission owner and starts at zero.
;; Explicit marks come from committed local OPENs and
;; observed peer OPENs, never accepted-object insertion order. Zero means none.
;; This bridge seals registration; future asynchronous OPEN admission must observe
;; IDs separately before inserting accepted objects. No IDs are allocated here.
;; The caller relinquishes manual socket IO and scheduler consumption before entry.
;; Failure consumes the parent: close before joining any partially started workers.
(def (connection-parent-start! (self          : ConnectionParent)
                               (initiator?    : :boolean)
                               (local-open-id : :integer)
                               (peer-open-id  : :integer))
  => :void
  (try
    (with-stream-io-lock self.mx
      (try
        (connection-parent-check-live! self)
        (unless self.socket
          (raise-io-error connection-parent-start! "No established transport attached"))
        (when (or self.started? self.scheduler.in-flight)
          (raise-io-error connection-parent-start! "Transport already started or output still borrowed"))
        (unless (and (uint64? local-open-id) (uint64? peer-open-id)
                     (or (zero? local-open-id) (eq? (odd? local-open-id) initiator?))
                     (or (zero? peer-open-id) (not (eq? (odd? peer-open-id) initiator?))))
          (raise-io-error connection-parent-start! "Invalid OPEN high-water marks"
                          local-open-id peer-open-id))
        (for (entry (in-queue self.scheduler.streams) :- ConnectionStream)
          (when (> entry.id (if (eq? (odd? entry.id) initiator?) local-open-id peer-open-id))
            (raise-io-error connection-parent-start! "Accepted stream exceeds OPEN high-water mark" entry.id)))
        (set! self.initiator? initiator?)
        (set! self.local-open-id local-open-id)
        (set! self.peer-open-id peer-open-id)
        (set! self.started? #t)
        ;; Workers first acquire mx. Neither IO nor cleanup can run before both
        ;; handles are published, or startup failure has been recorded below.
        (set! self.reader-worker
          (spawn-network-thread 'connection-reader (lambda () (connection-parent-reader-thread self))))
        (set! self.writer-worker
          (spawn-network-thread 'connection-writer (lambda () (connection-parent-writer-thread self))))
        (catch (failure)
          (unless (or self.closed? self.scheduler.closed?)
            (set! self.scheduler.error failure)
            (set! self.scheduler.closed? #t))
          (raise failure))))
    (catch (failure)
      ;; Dynamic cleanup: close's inner finalizers must finish native close and
      ;; abort before join. Fast cleanup can run before those finalizers unwind.
      (try
        (connection-parent-close! self failure)
        (finally
          (try
            (connection-parent-join! self)
            ;; Workers report this same first failure after their cleanup. Do not
            ;; mask unrelated join/cancellation errors as successful startup cleanup.
            (catch (e) (unless (eq? e self.error) (raise e))))))
      (raise self.error))))

;; One exact header and one bounded payload, no read-ahead queue. Header validation
;; precedes allocation, including phase restrictions of this accepted-only bridge.
;; Reader.need already implements exact minimum/EOF; no private short-read repair.
(def (connection-parent-reader-thread (self : ConnectionParent))
  => :void
  (try
    (using (socket (with-stream-io-lock self.mx
                     (connection-parent-check-live! self)
                     self.socket) :- StreamSocket)
      (let (reader (socket.reader))
        (let ((bytes (make-u8vector frame-header-size)) (limits self.scheduler.limits))
          (let loop ()
            (reader.read bytes 0 frame-header-size frame-header-size)
            (let (header (decode-frame-header bytes limits: limits))
              (unless (or (fx<= (if self.connection frame-open frame-open-accept) header.type frame-reset)
                          (and self.connection (renewal-frame? header.type)))
                (raise-io-error connection-parent-reader-thread "Unexpected established frame type" header.type))
              (unless (fixnum? header.payload-length)
                (raise-io-error connection-parent-reader-thread "Frame exceeds native buffer capacity" header.payload-length))
              (let* ((size header.payload-length :- :fixnum) (payload (make-u8vector size)))
                (when (fx> size 0) (reader.read payload 0 size size))
                (connection-parent-dispatch! self header payload)))
            (loop)))))
    (catch (failure)
      (connection-parent-close! self failure)
      (raise self.error))))

;; Header/payload are already bounded; raw DATA is copied only into its receive ring,
;; not through the generic payload decoder. Non-live frames require only a valid
;; envelope. Lookup, lifecycle gating and transitions serialize against retirement,
;; reset, expiry AND application IO. Never classify exceptions by class or text.
(def (connection-parent-dispatch! (self    : ConnectionParent)
                                  (header  : FrameHeader)
                                  (payload : :u8vector))
  => :void
  (with-stream-io-lock self.mx
    (try
      (connection-parent-check-live! self)
      (if (and self.connection
               (if (renewal-frame? header.type)
                 (begin (connection-renewal-dispatch! self.connection header payload) #t)
                 (connection-dispatch-opening! self.connection header payload)))
        (void)
        (let ((id header.stream-id) (type header.type))
          (when (> id (if (eq? (odd? id) self.initiator?) self.local-open-id self.peer-open-id))
            (raise-io-error connection-parent-dispatch! "Frame for unopened stream" type id))
          (let (entry (connection-scheduler-find self.scheduler id))
            (when entry
              (using ((entry :- ConnectionStream) (io entry.io :- StreamIO))
                (let (reset? #f)
                  (with-stream-io-lock io.input-mx
                    (with-stream-io-lock io.output-mx
                      (connection-parent-check-live! self)
                      (stream-io-expire-locked! io)
                      (cond
                       (io.state.aborted?
                        ;; Peer RESET also suppresses a queued local RESET. Discard its
                        ;; payload like other late frames; do not resurrect the stream.
                        (set! reset? (fx= type frame-reset)))
                       ((stream-retirable? io.state) (void))
                       (else
                        (case type
                          ((#x13) (stream-receive! io.state payload))
                          ((#x14)
                           (stream-credit-receive! io.state
                                                   (##vector-ref (decode-frame-payload type payload limits: self.scheduler.limits) 0)))
                          ((#x15) (stream-fin-receive! io.state))
                          ((#x16)
                           (let (reason (##vector-ref (decode-frame-payload type payload limits: self.scheduler.limits) 0))
                             (set! entry.reset? #t)
                             (set! reset? #t)
                             (stream-io-abort-locked!
                              io (network-rejection-error 'connection-parent-dispatch! "Peer reset stream" reason [id]))))
                          (else
                           (raise-io-error connection-parent-dispatch! "Unexpected accepted-stream frame" type id)))
                        (condition-variable-broadcast! io.input-cv)
                        (condition-variable-broadcast! io.output-cv)
                        (stream-wake-signal! self.wake)))))
                  ;; The raw reset wrapper acquires stream locks itself. Drop those
                  ;; before cancelling managed work; retain parent serialization.
                  (when reset?
                    (connection-stream-reset! self.scheduler entry reason-closed #f))))))))
      (connection-parent-check-live! self)
      (catch (failure)
        ;; Publish before mx unwinds, so another worker cannot win with a secondary
        ;; socket/closed error while the reader is on its way to native close.
        (unless (or self.closed? self.scheduler.closed?)
          (set! self.scheduler.error failure)
          (set! self.scheduler.closed? #t))
        (raise failure)))))

;; Writer permits short counts. Keep header and borrowed payload separate, and
;; reject no-progress/invalid counts rather than spin or abandon framing silently.
(def (connection-transport-write! (writer : Writer)
                                  (bytes  : :u8vector)
                                  (start  : :fixnum)
                                  (end    : :fixnum))
  => :void
  (let loop ((offset start))
    (when (fx< offset end)
      (let (count (writer.write bytes offset end))
        (unless (fx<= 1 count (fx- end offset))
          (raise-io-error connection-transport-write! "Invalid transport Writer count" count))
        (loop (fx+ offset count))))))

;; next/release own their own exception cleanup. Only the actual IO catch closes
;; here; do not replay native close because an inner cleanup completed and raised.
;; Abandoning even part of a frame is connection-fatal, never resumable output.
(def (connection-parent-writer-thread (self : ConnectionParent))
  => :void
  (let (writer
        (try
          (using (socket (with-stream-io-lock self.mx
                           (connection-parent-check-live! self)
                           self.socket) :- StreamSocket)
            (socket.writer))
          (catch (failure)
            (connection-parent-close! self failure)
            (raise self.error))))
    (let loop ()
      (let (work (connection-parent-next! self))
        (let (failed? #f)
          ;; Keep dynamic ordering through close's inner finalizers: work release
          ;; must not run while native close/stream abort is still unwinding.
          (try
            (connection-transport-write! writer work.header 0 frame-header-size)
            (connection-transport-write! writer work.bytes work.start work.end)
            (catch (failure)
              (set! failed? #t)
              (connection-parent-close! self failure)
              (raise self.error))
            ;; Native IO has unwound before releasing the ONE selected frame.
            ;; After our own close attempt use release-only cleanup, even if close
            ;; raised. Never replay close or hide a distinct cleanup exception.
            (finally
              (if failed?
                (connection-parent-release-owned! self work)
                (connection-parent-release! self work))))))
      (loop))))

;;; Public original-lease connection and bounded stream admission

(defmethod {:init! NetworkConnection}
  (lambda (self
           (network   : Network)
           (monitor   : NetworkMonitor)
           (candidate : Handshake)
           (config    : NetworkConfig)
           (limits    : ConnectionLimits)
           (capacity  :? NetworkCapacity := #f))
    (set! self.network network)
    (set! self.monitor monitor)
    (set! self.candidate candidate)
    (set! self.config config)
    (set! self.capacity capacity)
    (set! self.address (candidate.socket.address))
    (set! self.peer-address (candidate.socket.peer-address))
    (set! self.openings [])
    (set! self.renewal (RenewalScope coordinator?: candidate.initiator?))
    (set! self.renewal-cv (make-condition-variable 'connection-renewal))
    (set! self.timeout-mx (make-mutex 'connection-timeouts))
    (set! self.input-timeout config.connection-input-timeout)
    (set! self.output-timeout config.connection-output-timeout)
    ;; Complete fallible view allocation before creating the owned service thread.
    (set! self.this (Connection self))
    (set! self.parent (make-connection-parent limits candidate.output-limits.data-payload
                                              candidate.output-limits.control-payload))))

;; Observe admission and IO retirement under the normal parent -> input -> output
;; lock order. Pending opens, cancelled entries, and retired IO are not active.
(def (connection-streams (self : NetworkConnection))
  => List
  (with-stream-io-lock self.parent.mx
    (let (now (current-time-seconds))
      (if (and self.ready? (not self.parent.closed?) (> self.parent.expire now))
        (filter-map
         (lambda ((entry :- ConnectionOpening))
           (and entry.success? (not entry.cancelled?) (not entry.done?)
                (with-stream-io-lock entry.io.input-mx
                  (with-stream-io-lock entry.io.output-mx
                    (and (not entry.io.state.aborted?)
                         (not (stream-retirable? entry.io.state))
                         (> entry.io.expire now)
                         (StreamInfo peer: self.candidate.peer
                                     address: self.address peer-address: self.peer-address
                                     id: entry.id protocol: entry.protocol
                                     direction: entry.direction expire: entry.io.expire))))))
         self.openings)
        []))))

(def (make-network-connection (network   : Network)
                              (monitor   : NetworkMonitor)
                              (candidate : Handshake)
                              (config    : NetworkConfig)
                              (limits    : ConnectionLimits)
                              (capacity  :? NetworkCapacity := #f))
  => NetworkConnection
  (NetworkConnection network monitor candidate config limits capacity))

;; Consume the final socket only after all handshake IO and ownership has ended.
;; Timeout serialization is separate from parent/stream locks and never used by IO.
(def (connection-activate! (self : NetworkConnection))
  => :void
  (unless (eq? self.candidate.phase 'confirmed)
    (raise-context-error connection-activate! "Connection has not completed CONFIRM"))
  (when self.candidate.adaptive? (connection-protect-renewal! self))
  ;; Attach and start each own their failure cleanup. Do not catch their rethrows
  ;; in the timeout-configuration boundary and replay an already attempted close.
  (connection-parent-attach! self.parent self.candidate.socket self.candidate.expire)
  (try
    (with-stream-io-lock self.timeout-mx
      (self.candidate.socket.set-input-timeout! self.input-timeout)
      (self.candidate.socket.set-output-timeout! self.output-timeout)
      (with-stream-io-lock self.parent.mx
        (connection-parent-check-live! self.parent)
        (set! self.parent.connection self)
        (set! self.ready? #t)))
    (catch (failure)
      (connection-parent-close! self.parent failure)
      (raise failure)))
  (connection-parent-start! self.parent self.candidate.initiator? 0 0))

(def (network-connection-network (self : NetworkConnection))
  => Network
  self.network)

(def (network-connection-address (self : NetworkConnection))
  => Address
  self.address)

(def (network-connection-peer-address (self : NetworkConnection))
  => Address
  self.peer-address)

(def (network-connection-peer (self : NetworkConnection))
  => :string
  ;; Published connections have completed peer authentication.
  (:- self.candidate.peer :string))

(def (network-connection-expire (self : NetworkConnection))
  => :integer
  (connection-expiration self))

(def (network-connection-direction (self : NetworkConnection))
  => :fixnum
  (if self.candidate.initiator? DIRECTION-OUT DIRECTION-IN))

(def (network-connection-close (self : NetworkConnection))
  => :void
  (connection-parent-close! self.parent))

(def (network-connection-set-input-timeout! (self    : NetworkConnection)
                                            (timeout : IOTimeout))
  => :void
  (connection-set-timeout! self timeout #t))

(def (network-connection-set-output-timeout! (self    : NetworkConnection)
                                             (timeout : IOTimeout))
  => :void
  (connection-set-timeout! self timeout #f))

(def (connection-set-timeout! (self    : NetworkConnection)
                              (timeout : IOTimeout)
                              (input?  : :boolean))
  => :void
  (try
    (with-stream-io-lock self.timeout-mx
      (with-stream-io-lock self.parent.mx
        (connection-parent-check-live! self.parent)
        (if input? (set! self.input-timeout timeout) (set! self.output-timeout timeout)))
      (when self.ready?
        (if input?
          (self.candidate.socket.set-input-timeout! timeout)
          (self.candidate.socket.set-output-timeout! timeout))))
    (catch (failure)
      ;; A live check can publish expiry; this operation owns socket-first cleanup.
      (connection-parent-close! self.parent failure)
      (raise failure))))

;; Admission calls hold parent mx. Slots count preparation and notification work,
;; not just accepted IO. Reaping is done outside locks before reserving locally.
(def (connection-opening-capacity? (self : NetworkConnection))
  => :boolean
  (and (fx< (length self.openings) self.parent.scheduler.limits.total-streams)
       (fx< (foldl (lambda (entry n)
                     (if entry.pending? (fx1+ n) n)) 0 self.openings)
            self.parent.scheduler.limits.pending-streams)))

;; Parent mutex precedes the shared capacity mutex. Reserve before allocating an
;; opening or spawning a worker; refusal has no retained state or callback work.
(def (connection-reserve-opening! (self      : NetworkConnection)
                                   (direction : :fixnum)
                                   (deadline  : :integer))
  => (Maybe ConnectionOpening)
  (and (connection-opening-capacity? self)
       (or (not self.capacity) (network-capacity-reserve! self.capacity direction))
       (try
         (let (entry (ConnectionOpening owner: self direction: direction deadline: deadline
                                         charged?: (not (not self.capacity))))
           (set! self.openings (cons entry self.openings))
           entry)
         (catch (e)
           (when self.capacity (network-capacity-release! self.capacity direction))
           (raise e)))))

;; Parent mutex held, after actual reaping or a failed spawn with no worker.
(def (connection-release-opening! (entry : ConnectionOpening))
  => :void
  (using (self entry.owner :- NetworkConnection)
    (set! self.openings (remq1 entry self.openings))
    (when entry.charged?
      (set! entry.charged? #f)
      (network-capacity-release! self.capacity entry.direction))))

(def (connection-open-stream! (self           :  NetworkConnection)
                              (protocol       :  :string)
                              (auth           :? Token := #f)
                              ttl: (ttl       :~ (? (or not positive-integer?)) := #f)
                              expire: (expire :~ (? (or not uint64?))           := #f)
                              lease: (lease   :~ (one-of #f connection) := #f))
  => Stream
  (when (and lease (or ttl expire))
    (raise-bad-argument connection-open-stream! "Lease policy excludes ttl/expire overrides"))
  (when lease (connection-protect-renewal! self))
  (let* ((now (current-time-seconds))
         (preferred (if lease (connection-expiration self)
                        (resolve-auth-expiration now self.config.stream-ttl ttl: ttl expire: expire)))
         (deadline (operation-deadline now self.config.stream-open-timeout))
         (required (if (or ttl expire) preferred (min preferred deadline))))
    (using (entry #f :? ConnectionOpening)
      (try
        (connection-reap-openings! self)
        (set! entry
            (with-stream-io-lock self.parent.mx
              (connection-parent-check-live! self.parent)
              (unless self.ready?
                (raise-io-closed connection-open-stream! "Connection is not established"))
              (let (entry (connection-reserve-opening! self DIRECTION-OUT deadline))
                (unless entry
                  (raise-resource-limit-exceeded connection-open-stream! "Stream admission capacity exhausted"))
                (using (entry :- ConnectionOpening)
                  (try
                    (set! entry.protocol protocol)
                    (set! entry.preferred preferred)
                    (set! entry.required required)
                    (set! entry.auth auth)
                    (set! entry.linked? (not (not lease)))
                    (set! entry.worker (spawn-network-thread 'connection-opening (cut connection-opening-thread entry)))
                    entry
                    (catch (failure)
                      (connection-release-opening! entry)
                      (raise failure)))))))
        (using (entry :- ConnectionOpening)
          (with-stream-io-lock self.parent.mx
            (let loop ()
              (connection-opening-check! entry)
              (if entry.success?
                ;; Successful admission has installed the public stream view.
                (:- entry.stream Stream)
                (begin
                  (mutex-unlock! self.parent.mx entry.cv
                                 (seconds->time (min deadline (connection-opening-expiration entry) self.parent.expire)))
                  (mutex-lock! self.parent.mx)
                  (loop))))))
        (catch (failure)
          (if (with-stream-io-lock self.parent.mx (or self.parent.closed? self.parent.scheduler.closed?))
            (connection-parent-close! self.parent failure)
            (when entry
              (try
                (with-stream-io-lock self.parent.mx
                  (connection-opening-cancel! entry failure reason-cancelled #t))
                (catch (cleanup)
                  (connection-parent-close! self.parent cleanup)
                  (raise cleanup)))))
          (raise failure))))))

(implement
 (Closer
  (NetworkConnection
   (close __network-connection-close)))
 (NetworkTimeout
  (NetworkConnection
   (set-input-timeout! __network-connection-set-input-timeout!)
   (set-output-timeout! __network-connection-set-output-timeout!)))
 (Connection
  (NetworkConnection
   (network __network-connection-network)
   (address __network-connection-address)
   (peer-address __network-connection-peer-address)
   (peer __network-connection-peer)
   (direction __network-connection-direction)
   (expire __network-connection-expire)
   (open-stream! __connection-open-stream!))))

;; Caller holds parent mx. Before credential selection a linked OPEN's captured
;; target is only a coverage requirement, not the renewed parent's liveness bound.
(def (connection-opening-expiration (entry : ConnectionOpening))
  => :integer
  (cond
   (entry.io entry.io.expire)
   ((> entry.expire 0) entry.expire)
   ;; Linked openings belong to an attached, established parent.
   (entry.linked? (:- entry.owner.parent.expire :integer))
   (else entry.required)))

;; Call under parent mx, including after every asynchronous result and wait.
(def (connection-opening-check! (entry : ConnectionOpening))
  => :void
  (when entry.cancelled?
    (raise entry.error))
  (connection-parent-check-live! entry.owner.parent)
  (let (now (current-time-seconds))
    (when (and entry.pending? (>= now entry.deadline))
      (raise-establishment-timeout connection-opening-check! #f))
    (when (>= now (connection-opening-expiration entry))
      (raise-io-closed connection-opening-check! "Stream authorization expired"))))

;; These errors are stored for the opening's waiter, not raised in the service
;; or frame dispatcher. Some callers also observe authorization/IO retirement;
;; only an elapsed operation deadline earns establishment-timeout provenance.
(def (connection-opening-timeout (entry   : ConnectionOpening)
                                (where   : :symbol)
                                (message : :string))
  => Timeout
  (if (>= (current-time-seconds) entry.deadline)
    (EstablishmentTimeout message where: where irritants: [where])
    (Timeout message where: where irritants: [where])))

;; Only this owner attaches a newly accepted IO; no public raw registration after
;; startup and no inference of OPEN order from accepted-object insertion order.
;; Return 'ok on registration success (including already registered), or a
;; rejection reason symbol ('cancelled, 'closed, 'timeout) observed under the
;; stream locks; the caller cancels locally AFTER releasing them. Connection
;; expiry still raises.
(def (connection-opening-register! (entry : ConnectionOpening))
  => :symbol
  (if entry.registered?
    'ok
    (using ((p entry.owner.parent :- ConnectionParent) (io entry.io :- StreamIO))
      (with-stream-io-lock io.input-mx
        (with-stream-io-lock io.output-mx
          (with-stream-io-lock p.wake.mx
            (connection-parent-check-live! p)
            (let (now (current-time-seconds))
              (cond
               (entry.cancelled? 'cancelled)
               (io.state.aborted? 'closed)
               ((or (>= now entry.deadline) (>= now io.expire)) 'timeout)
               (else
                (when (and entry.linked? (not entry.renewal))
                  (set! entry.renewal
                    (RenewalScope id: entry.id coordinator?: (fx= entry.direction DIRECTION-OUT)
                                  automatic?: #t seed: entry.auth desired: p.expire
                                  ;; OPEN already offered credentials for this horizon.
                                  ;; A shorter selection gets its own renewal timer.
                                  attempted-target: (if (< io.expire entry.preferred) entry.preferred 0))))
                (connection-scheduler-register! p.scheduler entry.id io)
                (set! io.wake p.wake)
                (set! entry.registered? #t)
                (stream-wake-signal-locked! p.wake #t)
                'ok)))))))))

;; Selection is parent-serialized and precedes IO. ACCEPT selection may enable
;; receive dispatch because the peer can reply before local write release; the
;; one-work scheduler still prevents response DATA from preceding ACCEPT output.
(def (connection-opening-select! (work : ConnectionWork))
  => :boolean
  (using ((entry work.opening :- ConnectionOpening) (p entry.owner.parent :- ConnectionParent))
    (if (or (fx= work.type frame-reset) (fx= work.type frame-open-reject))
      #t
      (begin
        (when (and (not entry.cancelled?)
                   (or (>= (current-time-seconds) entry.deadline)
                       (>= (current-time-seconds) (connection-opening-expiration entry))))
          (connection-opening-cancel! entry (connection-opening-timeout entry 'connection-opening-select! "Stream opening timed out")
                                      reason-timeout #t))
        (and (not entry.cancelled?)
             (cond
              ((fx= work.type frame-open)
               (let (id (if (zero? p.local-open-id) (if p.initiator? 1 2) (+ p.local-open-id 2)))
                 (if (> id #xffffffffffffffff)
                   (begin
                     (connection-opening-cancel! entry (ResourceLimitExceeded "Stream IDs exhausted" where: 'connection-opening-select!)
                                                 reason-limit #f)
                     #f)
                   (begin
                     (set! work.header
                       (encode-frame-header (FrameHeader type: frame-open stream-id: id payload-length: work.size)
                                            limits: p.scheduler.limits))
                     (set! work.id id)
                     (set! entry.id id)
                     (set! p.local-open-id id)
                     (set! entry.phase 'sent)
                     #t))))
              ((fx= work.type frame-open-accept)
               (case (connection-opening-register! entry)
                 ((ok)
                  (set! entry.phase 'accept-sent)
                  #t)
                 ((closed)
                  (connection-opening-cancel! entry
                                              (network-rejection-error 'connection-opening-select!
                                                                       "Stream closed before acceptance"
                                                                       reason-closed)
                                              reason-closed #t)
                  #f)
                 ((timeout)
                  (connection-opening-cancel! entry
                                              (connection-opening-timeout entry 'connection-opening-select!
                                                                          "Stream admission expired before acceptance")
                                              reason-timeout #t)
                  #f)
                 (else #f)))
              (else #t)))))))

(def (connection-opening-released! (work : ConnectionWork))
  => :void
  (using (entry work.opening :- ConnectionOpening)
    (when (and (fx= work.type frame-open-accept) (not entry.cancelled?))
      (set! entry.accepted? #t))
    (condition-variable-broadcast! entry.cv)))

;; True means handled by pending/opening lifecycle; false falls through to atomic
;; accepted-IO dispatch. Peer OPEN high-water advances BEFORE admission/verification.
(def (connection-dispatch-opening! (self    : NetworkConnection)
                                   (header  : FrameHeader)
                                   (payload : :u8vector))
  => :boolean
  (using (p self.parent :- ConnectionParent)
    (let ((id header.stream-id) (type header.type))
      (if (fx= type frame-open)
        (begin
          (unless (and (not (eq? (odd? id) p.initiator?)) (> id p.peer-open-id))
            (raise-io-error connection-dispatch-opening! "Invalid peer OPEN ID" id))
          (set! p.peer-open-id id)
          (let* ((fields (decode-frame-payload type payload limits: p.scheduler.limits))
                 (linked? (fx= (##vector-ref fields 4) lease-mode-adaptive)))
            (unless (> (##vector-ref fields 1) 0)
              (raise-io-error connection-dispatch-opening! "Invalid OPEN expiration"))
            (let (entry (and (connection-opening-capacity? self)
                            (or (not linked?) (connection-protect-renewal-locked! self))
                            (connection-reserve-opening! self DIRECTION-IN
                              (operation-deadline (current-time-seconds) self.config.stream-open-timeout))))
              (if entry
                (using (entry :- ConnectionOpening)
                  ;; Reserve before decoding tokens. The wire codec only checks
                  ;; bounded fields here; crypto/context work is on the worker.
                  (try
                    (set! entry.id id)
                    (set! entry.linked? linked?)
                    (set! entry.protocol (##vector-ref fields 0))
                    (set! entry.required (##vector-ref fields 1))
                    (set! entry.peer-window (##vector-ref fields 2))
                    (set! entry.blobs (##vector-ref fields 3))
                    (set! entry.worker (spawn-network-thread 'connection-admission (cut connection-opening-thread entry)))
                    (catch (failure)
                      (connection-release-opening! entry)
                      (raise failure))))
                (begin
                  ;; Capacity refusal skips token deserialization/authorization, not
                  ;; mandatory outer field validation of a fresh OPEN.
                  (decode-frame-payload type payload limits: p.scheduler.limits)
                  (using (work (connection-control-reserve! p.scheduler frame-open-reject id 2 #t) :- ConnectionWork)
                    (connection-control-fill! work [reason-limit]))))))
          (stream-wake-signal! p.wake)
          #t)
        (let (entry (find (lambda (entry) (= entry.id id)) self.openings))
          (and entry
               (using (entry :- ConnectionOpening)
                 ;; Expired pending work is non-live before interpreting an ACK.
                 ;; Elapsed local time is not a forged/invalid acknowledgment.
                 (when (and entry.pending? (not entry.cancelled?)
                            (or (>= (current-time-seconds) entry.deadline)
                                (>= (current-time-seconds) (connection-opening-expiration entry))))
                   (connection-opening-cancel! entry
                                               (connection-opening-timeout entry 'connection-dispatch-opening! "Stream opening expired")
                                               reason-timeout #t))
                 (cond
                  (entry.cancelled? #t)
                  ((and entry.registered? (not entry.pending?)) #f)
                  ((fx= type frame-reset)
                   (let (reason (##vector-ref (decode-frame-payload type payload limits: p.scheduler.limits) 0))
                     (connection-opening-cancel! entry
                                                  (network-rejection-error 'connection-dispatch-opening! "Peer reset stream" reason)
                                                 reason #f))
                   #t)
                  ((or (fx= type frame-open-accept) (fx= type frame-open-reject))
                   (unless (and (fx= entry.direction DIRECTION-OUT) (eq? entry.phase 'sent))
                     (raise-io-error connection-dispatch-opening! "Unexpected opening acknowledgment" type id))
                   (let (fields (decode-frame-payload type payload limits: p.scheduler.limits))
                     (if (fx= type frame-open-reject)
                       (connection-opening-cancel! entry
                                                    (peer-authorization-error 'connection-dispatch-opening! "Stream open rejected"
                                                                              (##vector-ref fields 0) self.candidate.peer
                                                                              entry.protocol entry.required)
                                                    reason-refused #f)
                       (let (index (##vector-ref fields 0))
                         (unless (< index (vector-length entry.tokens))
                           (raise-io-error connection-dispatch-opening! "Invalid selected stream credential" index))
                         (using (token (##vector-ref entry.tokens index) :- Token)
                           (unless (and (uint64? token.expire) (>= token.expire entry.required))
                             (raise-io-error connection-dispatch-opening! "Invalid selected stream lifetime"))
                           (set! entry.expire token.expire)
                           ;; Expiry was observed above in this transition. Do
                           ;; not turn a second clock read in a constructor into
                           ;; a connection-fatal exception across the boundary.
                           (set! entry.io (StreamIO (make-stream-state p.scheduler.limits.stream-limits
                                                                       (##vector-ref fields 1))
                                                    token.expire self.config.stream-input-timeout
                                                    self.config.stream-output-timeout))
                           (case (connection-opening-register! entry)
                             ((ok)
                              (set! entry.phase 'accepted)
                              (set! entry.accepted? #t)
                              (condition-variable-broadcast! entry.cv))
                             ((closed)
                              (connection-opening-cancel! entry
                                                          (network-rejection-error 'connection-dispatch-opening!
                                                                                   "Stream closed before acceptance"
                                                                                   reason-closed)
                                                          reason-closed #t))
                             ((timeout)
                              (connection-opening-cancel! entry
                                                          (connection-opening-timeout entry 'connection-dispatch-opening!
                                                                                      "Stream admission expired before acceptance")
                                                          reason-timeout #t))
                             (else (void)))))))
                   #t)
                  ((not entry.registered?)
                   (raise-io-error connection-dispatch-opening! "Stream data/control before acceptance" type id))
                  (else #f)))))))))

;; Wait on the reservation's CV, not socket IO. One immutable opening deadline
;; covers preparation, queueing, acceptance and callbacks; later stream life is
;; bounded by its installed credential and the current connection lease.
(def (connection-opening-await! (entry     : ConnectionOpening)
                                (terminal? : :boolean))
  => :void
  (using (p entry.owner.parent :- ConnectionParent)
    (with-stream-io-lock p.mx
      (let loop ()
        (unless (and terminal? (or entry.cancelled? (stream-io-retirable? entry.io)))
          (connection-opening-check! entry)
          (unless (and (not terminal?) entry.accepted?)
            (let (deadline (min p.expire
                                (if entry.pending? entry.deadline entry.io.expire)
                                (connection-opening-expiration entry)))
              (mutex-unlock! p.mx entry.cv (seconds->time deadline))
              (mutex-lock! p.mx)
              (loop))))))))

;; Account the whole available encoding allowance before producing any wire blobs.
;; The worker owns an unqueued OPEN while encoding; cancellation
;; keeps that budget charged until this dynamic finalizer ends staging ownership.
(def (connection-prepare-open! (entry : ConnectionOpening))
  => :void
  (using ((self entry.owner :- NetworkConnection) (p self.parent :- ConnectionParent))
    (let* ((tokens (if entry.linked?
                     (make-adaptive-auth-tokens self.candidate.context self.candidate.host self.candidate.peer
                                                entry.protocol entry.required 0 (current-time-seconds)
                                                self.config.stream-ttl seed: entry.auth preferred: entry.preferred)
                     (make-auth-tokens self.candidate.context self.candidate.host self.candidate.peer
                                       entry.protocol entry.preferred 0 (current-time-seconds) entry.auth entry.required)))
           (mode (if entry.linked? lease-mode-adaptive lease-mode-fixed))
           (base (frame-payload-size frame-open
                                     [entry.protocol entry.required p.scheduler.limits.stream-limits.recv-window [] mode]
                                     p.scheduler.limits)))
      (when (null? tokens)
        (raise (network-rejection-error 'connection-prepare-open! "No stream credentials" reason-no-credentials)))
      (with-stream-io-lock p.mx
        (connection-opening-check! entry)
        (let (allowance (min p.scheduler.control-limit
                             (- (connection-control-available p.scheduler #f) frame-header-size)))
          (when (< allowance base)
            (raise-resource-limit-exceeded connection-prepare-open! "Stream control capacity exhausted"))
          (let (work (connection-control-reserve! p.scheduler frame-open 0 allowance #f #f))
            (unless work
              (raise-resource-limit-exceeded connection-prepare-open! "Stream control capacity exhausted"))
            (using (work :- ConnectionWork) (set! work.opening entry))
            (set! entry.control work)
            (set! entry.staging? #t))))
      (try
        (let* ((blobs (encode-auth-bundle tokens (fx- entry.control.size (fx- base 4))))
               (fields [entry.protocol entry.required p.scheduler.limits.stream-limits.recv-window blobs mode])
               (size (frame-payload-size frame-open fields p.scheduler.limits)))
          (with-stream-io-lock p.mx
            (connection-opening-check! entry)
            (set! entry.tokens (list->vector tokens))
            (set! entry.control.opening entry)
            ;; Refund only unused allowance; payload ownership stays charged until
            ;; the real writer releases the selected frame, including on failure.
            (set! p.scheduler.control-bytes
              (fx- p.scheduler.control-bytes (fx- entry.control.size size)))
            (set! entry.control.size size)
            (connection-control-fill! entry.control fields)
            (set! entry.staging? #f)
            (stream-wake-signal! p.wake)))
        (finally
          ;; Encoding has unwound before ending its reservation. Cooperative
          ;; cancellation never releases budget while this worker still encodes.
          (try
            (with-stream-io-lock p.mx
              (when entry.staging?
                (connection-control-cancel! entry.control)
                (set! entry.staging? #f)))
            (finally (stream-wake-signal! p.wake))))))))

;; Catch only around the external callback, so normal timeout/authorization
;; failures are not mislabeled as callback failures. Preserve arbitrary values.
(def (connection-allow-stream? (entry : ConnectionOpening))
  => :boolean
  (using (self entry.owner :- NetworkConnection)
    (try
      (self.monitor.allow-stream? self.candidate.peer entry.protocol entry.direction)
      (catch (failure)
        (unless (Closed? failure)
          (log.error "Stream admission callback failed" peer: self.candidate.peer
                     protocol: entry.protocol exception: (exception->string failure)))
        (raise failure)))))

(def (connection-opening-thread (entry : ConnectionOpening))
  => :void
  (using ((self entry.owner :- NetworkConnection) (p self.parent :- ConnectionParent))
    (def (cancel-operation! (failure : :t))
      => :boolean
      (with-stream-io-lock p.mx
        (if (or p.closed? p.scheduler.closed?)
          #t
          (begin
            (connection-opening-cancel! entry failure reason-refused #t)
            #f))))
    (try
      ;; Initial gate publishes the worker handle before any external callback.
      (with-stream-io-lock p.mx (connection-opening-check! entry))
      (log.debug "Stream opening" host: self.candidate.host peer: self.candidate.peer
                 protocol: entry.protocol direction: entry.direction stream: entry.id)
      (if (fx= entry.direction DIRECTION-OUT)
        (begin
          (unless (connection-allow-stream? entry)
            (raise (network-rejection-error 'connection-opening-thread "Outgoing stream admission refused" reason-refused)))
          (connection-prepare-open! entry)
          (connection-opening-await! entry #f))
        (let (selection (select-auth-candidate self.candidate.context (decode-auth-bundle entry.blobs)
                                               self.candidate.peer self.candidate.host entry.protocol
                                               entry.required 0 (current-time-seconds)))
          (unless selection.candidate
            (with-stream-io-lock p.mx
              (connection-opening-cancel! entry
                                          (network-rejection-error 'connection-opening-thread "Stream authorization refused" selection.reason)
                                          selection.reason #t))
            (raise entry.error))
          (unless (connection-allow-stream? entry)
            (raise (network-rejection-error 'connection-opening-thread "Incoming stream admission refused" reason-refused)))
          (with-stream-io-lock p.mx
            (connection-opening-check! entry)
            (set! entry.expire selection.candidate.token.expire)
            (set! entry.io (make-stream-io p.scheduler.limits.stream-limits entry.peer-window entry.expire self.config))
            ;; Preserve the ORIGINAL wire index for ACCEPT, not selection order.
            (set! entry.tokens (vector selection.candidate.index)))))
      (with-stream-io-lock p.mx
        (connection-opening-check! entry)
        (set! entry.stream (new-stream self.this entry.id entry.direction entry.protocol entry.io)))
      (try
        (self.monitor.on-open-stream entry.stream)
        (catch (failure)
          (unless (Closed? failure)
            (log.error "Stream open callback failed" peer: self.candidate.peer
                       protocol: entry.protocol exception: (exception->string failure)))
          (raise failure)))
      ;; Only this worker consumes notification eligibility. Publish normal return
      ;; before its next interruptible acquisition, even if the callback closed IO.
      (set! entry.notified? #t)
      (log.debug "Stream admitted" host: self.candidate.host peer: self.candidate.peer
                 protocol: entry.protocol direction: entry.direction stream: entry.id)
      (with-stream-io-lock p.mx
        (connection-opening-check! entry)
        (when (StreamState-aborted? entry.io.state)
          (raise-io-closed connection-opening-thread "Stream closed during admission"))
        (when (fx= entry.direction DIRECTION-IN)
          (set! entry.control
            (connection-opening-control! entry frame-open-accept
                                         [(##vector-ref entry.tokens 0) p.scheduler.limits.stream-limits.recv-window] #t))))
      (when (fx= entry.direction DIRECTION-IN) (connection-opening-await! entry #f))
      (with-stream-io-lock p.mx
        (connection-opening-check! entry)
        (set! entry.pending? #f)
        (set! entry.success? #t)
        (set! entry.blobs [])
        (set! entry.tokens #())
        (when entry.renewal (set! entry.renewal.desired p.expire))
        (set! entry.auth #f)
         (condition-variable-broadcast! entry.cv)
         (stream-wake-signal! p.wake))
      (log.debug "Stream opened" host: self.candidate.host peer: self.candidate.peer
                 protocol: entry.protocol direction: entry.direction stream: entry.id
                 expire: entry.expire)
      (connection-opening-await! entry #t)
      (catch (failure)
        (log.debug "Stream operation failed" host: self.candidate.host peer: self.candidate.peer
                   protocol: entry.protocol direction: entry.direction stream: entry.id
                   phase: (if entry.success? 'open 'opening)
                   exception: (exception->string failure))
        (let (close?
              (try
                (cancel-operation! failure)
                (catch (fatal)
                  (connection-parent-close! p fatal)
                  (raise fatal))))
          ;; No enclosing operation catch may replay an attempted native close.
          (when close? (connection-parent-close! p failure))))
      (finally
        (try
           (when entry.notified?
             (log.debug "Stream closed" host: self.candidate.host peer: self.candidate.peer
                        protocol: entry.protocol direction: entry.direction stream: entry.id)
             (try
              (self.monitor.on-close-stream entry.stream)
              (catch (failure)
                (log.error "Stream close callback failed" exception: (exception->string failure)))))
          (finally
            ;; Publish completion only after callback cleanup has returned; the
            ;; passive wake is outside the ownership/publication critical section.
            (try
              (with-stream-io-lock p.mx
                (set! entry.done? #t)
                (condition-variable-broadcast! entry.cv))
              (finally (stream-wake-signal! p.wake)))))))))

;; Service is the sole reap owner. Local callers may also reap before reservation;
;; joining completed workers happens outside mx and final removal rechecks identity.
;; joined? is private to shutdown after its complete owned-worker join barrier.
(def (connection-reap-openings! (self    : NetworkConnection)
                                (joined? : :boolean := #f))
  => :void
  (let (done (with-stream-io-lock self.parent.mx
               (filter (lambda (entry) entry.done?) self.openings)))
    (for-each
      (lambda ((entry :- ConnectionOpening))
        (when (and (not joined?) entry.worker (not (eq? entry.worker (current-thread))))
          (network-thread-join! entry.worker))
        (with-stream-io-lock self.parent.mx
          (when (and (memq entry self.openings)
                     (or (not entry.renewal) (null? entry.renewal.owned))
                     (or (not entry.control) (eq? entry.control.state 'released))
                     (or (not entry.terminal) (eq? entry.terminal.state 'released)))
            (let (registered (and entry.registered? (connection-scheduler-find self.parent.scheduler entry.id)))
              (when (or (not registered)
                        (using (registered :- ConnectionStream)
                          (and (stream-io-retirable? entry.io)
                               (or (not self.parent.scheduler.in-flight)
                                   (not (= (ConnectionWork-id self.parent.scheduler.in-flight) entry.id)))
                               (andmap (lambda (work) (or (not work) (eq? (ConnectionWork-state work) 'released)))
                                       [registered.credit registered.fin registered.reset])
                               (or (not (StreamState-aborted? entry.io.state)) registered.reset? self.parent.closed?))))
                (when registered (connection-scheduler-remove! self.parent.scheduler entry.id))
                (connection-release-opening! entry))))))
      done)))

(def (connection-service-openings! (self     :  NetworkConnection)
                                   (deadline :? :time))
  => (Maybe :time)
  (let (next deadline)
    (for-each
      (lambda (entry)
        (unless entry.cancelled?
          (when (and entry.pending? (>= (current-time-seconds) entry.deadline))
            (connection-opening-cancel! entry (connection-opening-timeout entry 'connection-service-openings! "Stream opening timed out")
                                        reason-timeout #t))
          (when (and entry.pending? (not entry.cancelled?)
                     (or (not next) (< entry.deadline (time->seconds next))))
            (set! next (seconds->time entry.deadline))))
        (condition-variable-broadcast! entry.cv))
      self.openings)
    next))

;; Network reapers call only outside callbacks/locks. Complete stream notifications
;; before the owner emits connection-close. The close failure is expected; distinct
;; cleanup failures remain observable after attempting every owned worker join.
(def (connection-shutdown! (self : NetworkConnection))
  => :void
  (let ((failed? #f) (failure #f) (joined? #t))
    (def (record (e : :t))
      (unless (or failed? (eq? e self.parent.error))
        (set! failed? #t)
        (set! failure e)))
    (def (join-worker (worker : :thread))
      => :void
      (try
        (let (result (thread-join! worker))
          (when (NetworkThreadError? result)
            (record (NetworkThreadError-exception result))))
        ;; These wrappers prove termination. Retain worker failures while joining
        ;; every owner; do not confuse an arbitrary join error with completion.
        (catch (uncaught-exception? e) (record (uncaught-exception-reason e)))
        (catch (terminated-thread-exception? e) (record e)))
      (void))
    (try (connection-parent-close! self.parent) (catch (e) (record e)))
    (let (workers (with-stream-io-lock self.parent.mx
                    (append [self.parent.worker self.parent.reader-worker self.parent.writer-worker]
                            (map (lambda (entry) entry.worker) self.openings)
                            (connection-renewal-workers self))))
      (for-each
        (lambda (worker)
          (when worker
            (if (eq? worker (current-thread))
              (set! joined? #f)
              (join-worker worker))))
        workers))
    ;; Service can exit before a verifier or output owner finishes. Only the join
    ;; barrier permits final retirement; do not rejoin and replace recorded errors.
    (when joined?
      (try
        (connection-renewal-reap! self #t)
        (with-stream-io-lock self.parent.mx
          (for-each
            (lambda ((scope :- RenewalScope))
              (when (null? scope.owned)
                (set! scope.operation #f))
              (when (and scope.wire-request
                         (memq scope.wire-request.state '(succeeded failed))
                         (or (not scope.wire-request.control)
                             (eq? (ConnectionWork-state scope.wire-request.control) 'released)))
                (set! scope.wire-request #f)))
            (connection-renewal-scopes self)))
        (catch (e) (record e)))
      (try (connection-reap-openings! self #t) (catch (e) (record e))))
    (when failed?
      (raise failure))))
