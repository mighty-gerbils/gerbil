;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Renewable authorization: parent-serialized protocol and existing transport
(import :std/error
        :std/time/time
        :std/vector/u8vector
        ../ucan/interface
        ./auth
        ./error
        ./wire
        ./renewal
        ./thread
        ./stream
        ./connection-state)
(export connection-protect-renewal!
        connection-enable-renewable!
        connection-request-renewal!
        connection-renewal-workers
        connection-renewal-request-select!
        connection-renewal-select!
        connection-renewal-released!
        connection-renewal-dispatch!
        connection-renewal-service!
        connection-renewal-reap!)

(def (connection-protect-renewal! (self : NetworkConnection))
  => :void
  (try
    (with-stream-io-lock self.parent.mx
      (connection-parent-check-live! self.parent)
      (unless (connection-protect-renewal-locked! self)
        (raise-resource-limit-exceeded connection-protect-renewal! "Renewal protection capacity unavailable")))
    (catch (failure)
      (when (with-stream-io-lock self.parent.mx self.parent.closed?)
        (connection-parent-close! self.parent failure))
      (raise failure))))

(def (connection-enable-renewable! (self :  NetworkConnection)
                                   (seed :? Token := #f))
  => :void
  (try
    (with-stream-io-lock self.parent.mx
      (connection-parent-check-live! self.parent)
      (unless (connection-protect-renewal-locked! self)
        (raise-resource-limit-exceeded connection-enable-renewable! "Renewal protection capacity unavailable"))
      (set! self.renewal.automatic? #t)
      (when seed (set! self.renewal.seed seed))
      (stream-wake-signal! self.parent.wake))
    (catch (failure)
      (when (with-stream-io-lock self.parent.mx self.parent.closed?)
        (connection-parent-close! self.parent failure))
      (raise failure))))

;; Finite callers own their waiting record, not the shared round/encoder. The
;; Network calls outside its mutex. A timed-out waiter cannot revoke other callers.
(def (connection-request-renewal! (self     :  NetworkConnection)
                                  (required :  :integer)
                                  (deadline :  :integer)
                                  (auth     :? Token := #f))
  => :void
  (let (request (RenewalRequest target: required deadline: deadline auth: auth scope: self.renewal))
    (try
      (with-stream-io-lock self.parent.mx
        (connection-parent-check-live! self.parent)
        (unless self.ready?
          (raise-io-closed connection-request-renewal! "Connection is not established"))
        (when (> required self.parent.expire)
          (unless (connection-protect-renewal-locked! self)
            (raise-resource-limit-exceeded connection-request-renewal! "Renewal protection capacity unavailable"))
          (set! self.renewal.request-order (+ self.renewal.request-order 1))
          (set! request.order self.renewal.request-order)
          (set! self.renewal.requests (cons request self.renewal.requests))
          (when self.renewal.operation
            (renewal-add-parent! self.renewal.operation auth))
          (stream-wake-signal! self.parent.wake)
          (let loop ()
            (connection-parent-check-live! self.parent)
            (case request.state
              ((succeeded) (void))
              ((failed)
               (raise request.error))
              (else
               (when (>= (current-time-seconds) deadline)
                 (set! request.state 'failed)
                 (set! request.error (Timeout "Renewal request timed out" where: 'connection-request-renewal!
                                              irritants: [required]))
                 (raise request.error))
               (mutex-unlock! self.parent.mx self.renewal-cv
                              (seconds->time (min deadline self.parent.expire)))
               (mutex-lock! self.parent.mx)
               (loop))))))
      (catch (failure)
        (when (with-stream-io-lock self.parent.mx self.parent.closed?)
          (connection-parent-close! self.parent failure))
        (raise failure))
      (finally
        (with-stream-io-lock self.parent.mx
          (set! self.renewal.requests (remq1 request self.renewal.requests)))))))

(def (connection-renewal-entry (self  : NetworkConnection)
                               (scope : RenewalScope))
  => (Maybe ConnectionOpening)
  (and (> scope.id 0)
       (find (lambda (entry) (= entry.id scope.id)) self.openings)))

;; Parent lease is checked separately. No class predicate can establish liveness
;; of a nullable IO: branch on the actual live entry before accessing it. Graceful
;; retirement stops new work, not a transaction already owned by this scope.
(def (connection-renewal-expire (self      : NetworkConnection)
                                (scope     : RenewalScope)
                                (existing? : :boolean := #f))
  => :integer
  (if (zero? scope.id)
    (or self.parent.expire self.candidate.expire)
    (let (entry (connection-renewal-entry self scope))
      (if entry
        (using (entry :- ConnectionOpening)
          (if (and entry.io (not entry.cancelled?) (or existing? (not entry.done?)))
            (let-values (((aborted? active) (stream-io-status entry.io)))
              (if (and (not aborted?) (or active existing?)) entry.io.expire 0))
            0))
        0))))

(def (connection-renewal-workers (self : NetworkConnection))
  => (List :thread)
  (foldl (lambda (scope result)
           (foldl (lambda (round result)
                    (if round.worker (cons round.worker result) result)) result scope.owned))
         [] (connection-renewal-scopes self)))

(def (connection-work-network (work : ConnectionWork))
  => NetworkConnection
  (using (parent work.owner.parent :? ConnectionParent)
    (if parent
      (or parent.connection
          (raise-context-error connection-work-network "Renewal work has no connection"))
      (raise-context-error connection-work-network "Renewal work has no parent"))))

;; Round/control owners are explicit fields on scheduler work. This helper never
;; writes a socket, and its caller holds parent mx through admission/publication.
(def (connection-renewal-send! (self       :  NetworkConnection)
                               (round      :? RenewalRound)
                               (request    :? RenewalRequest)
                               (type       :  :fixnum)
                               (id         :  :integer)
                               (fields     :  List)
                               (mandatory? :  :boolean := #t))
  => ConnectionWork
  (using (scheduler self.parent.scheduler :- ConnectionScheduler)
    (let* ((size (frame-payload-size type fields scheduler.limits))
           (protected? (and (renewal-connection-frame? type) scheduler.protected?))
           (work (connection-control-reserve! scheduler type id size mandatory? #t protected?)))
      (unless work
        (raise-resource-limit-exceeded connection-renewal-send! "Renewal control capacity unavailable"))
      (using (work :- ConnectionWork)
        ;; Reservation precedes owner-list allocation; retain local cleanup until
        ;; publication completes so a failed attachment cannot strand a FIFO head.
        (let (fill-owned? #f)
          (try
            (set! work.renewal round)
            (set! work.request request)
            (when round (set! round.controls (cons work round.controls)))
            (when request (set! request.control work))
            (set! fill-owned? #t)
            (connection-control-fill! work fields)
            (set! fill-owned? #f)
            (stream-wake-signal! self.parent.wake)
            work
            (catch (failure)
              (if fill-owned?
                ;; Fill already attempted cancellation on codec failure. A still
                ;; owned reservation means cleanup failed: close, never retry it.
                (unless (or (eq? work.state 'released) scheduler.closed?)
                  (set! scheduler.error failure)
                  (set! scheduler.closed? #t))
                (try
                  (connection-control-cancel! work)
                  (catch (cleanup)
                    ;; Failed cancellation may leave an unpublished reservation
                    ;; in the FIFO; socket-first close retains its ownership.
                    (unless scheduler.closed?
                      (set! scheduler.error cleanup)
                      (set! scheduler.closed? #t))
                    (raise cleanup))))
              (raise failure))))))))

(def (connection-renewal-request-select! (work : ConnectionWork))
  => :boolean
  (using (request work.request :- RenewalRequest)
    (cond
     ((fx= work.type frame-renew-result) #t)
     ((or (not (eq? request.state 'pending)) (>= (current-time-seconds) request.deadline))
      (set! request.state 'failed)
      (set! request.error (Timeout "Renewal request timed out" where: 'connection-renewal-request-select!))
      #f)
     (else (set! request.state 'sent) #t))))

;; Caller supplies parent serialization. Protocol retirement does not return
;; staging/in-flight ownership; reaping waits for the actual worker and controls.
(def (connection-renewal-fail! (self    : NetworkConnection)
                               (round   : RenewalRound)
                               (failure : :t)
                               (reason  : :fixnum)
                               (notify? : :boolean := #t))
  => :void
  (unless round.retired?
    (set! round.failed? #t)
    (set! round.error failure)
    (set! round.reason reason)
    (set! round.retired? #t)
    (set! round.phase 'failed)
    (when (eq? round.scope.active round) (set! round.scope.active #f))
    (for-each
      (lambda ((work :- ConnectionWork))
        (unless (eq? work.state 'staging) (connection-control-cancel! work)))
      round.controls)
    (cond
     (round.committed?
      (if (zero? round.scope.id)
        (unless self.parent.scheduler.closed?
          (set! self.parent.scheduler.error failure)
          (set! self.parent.scheduler.closed? #t))
        (let (entry (connection-renewal-entry self round.scope))
          (when entry (connection-opening-cancel! entry failure reason #t)))))
     ((and notify? round.visible? (not self.parent.scheduler.closed?))
      (connection-renewal-send! self round #f
                                (if (zero? round.scope.id) frame-renew-abort frame-stream-renew-abort)
                                round.scope.id [round.id reason])))
    (when round.operation
      (set! round.operation.error failure)
      (set! round.operation.reason reason)
      (set! round.operation.retry?
        (and round.coordinator? (not round.committed?) round.peer-failure?
             (or (fx= reason reason-auth-failed) (fx= reason reason-lifetime))))
      (set! round.operation.finished? (not round.operation.retry?)))
    (condition-variable-broadcast! round.cv)
    (condition-variable-broadcast! self.renewal-cv)
    (stream-wake-signal! self.parent.wake)))

(def (connection-renewal-live? (self  : NetworkConnection)
                               (round : RenewalRound))
  => :boolean
  (connection-parent-check-live! self.parent)
  (unless round.retired?
    (let (expire (connection-renewal-expire self round.scope #t))
      ;; Looking up stream life can wait for directional locks. Observe the cutoff
      ;; afterward; ordinary stream retirement is a handled transition, not bad wire.
      (connection-parent-check-live! self.parent)
      (when (or (>= (current-time-seconds) round.deadline) (>= (current-time-seconds) expire))
        (connection-renewal-fail! self round
                                  (Timeout "Renewal operation expired" where: 'connection-renewal-live?) reason-timeout))))
  (connection-parent-check-live! self.parent)
  (not round.retired?))

;; Worker checks may throw to unwind preparation. Reader installation uses the
;; boolean observer, never a blanket catch that hides genuine protocol errors.
(def (connection-renewal-check! (self  : NetworkConnection)
                                (round : RenewalRound))
  => :void
  (unless (connection-renewal-live? self round)
    (if round.failed?
      (raise round.error)
      (raise-io-closed connection-renewal-check! "Renewal round has completed"))))

;; No callbacks or crypto under publication locks. The receiving stream lock gate
;; must recheck the parent lease after waiting; it cannot resurrect expired state.
(def (connection-renewal-install! (self  : NetworkConnection)
                                  (round : RenewalRound))
  => :boolean
  (and (connection-renewal-live? self round)
       (let (now (current-time-seconds))
         (unless (and (> round.expire round.old-expire) (>= round.expire round.target)
                      (> round.expire now) (>= round.expire round.headroom))
           (raise-io-error connection-renewal-install! "Invalid renewal installation lifetime"))
         (if (zero? round.scope.id)
           (begin
             (set! self.parent.expire round.expire)
             (set! round.installed? #t)
             (for-each
               (lambda (entry)
                 (when entry.renewal (set! entry.renewal.desired round.expire))
                 (condition-variable-broadcast! entry.cv))
               self.openings)
             #t)
           (let (entry (connection-renewal-entry self round.scope))
             (and entry
                  (using (entry :- ConnectionOpening)
                    (and entry.io (not entry.cancelled?)
                         (with-stream-io-lock entry.io.input-mx
                           (with-stream-io-lock entry.io.output-mx
                             (connection-parent-check-live! self.parent)
                             (and (not round.retired?) (< (current-time-seconds) round.deadline)
                                  (stream-io-install-lease-locked! entry.io round.expire round.committed?)
                                  (begin (set! round.installed? #t) #t))))))))))))

(def (connection-renewal-complete! (self  : NetworkConnection)
                                   (round : RenewalRound))
  => :void
  (set! round.retired? #t)
  (set! round.phase 'complete)
  (when (eq? round.scope.active round) (set! round.scope.active #f))
  (when round.operation (set! round.operation.finished? #t))
  (condition-variable-broadcast! round.cv)
  (condition-variable-broadcast! self.renewal-cv)
  (stream-wake-signal! self.parent.wake))

(def (connection-renewal-select! (work : ConnectionWork))
  => :boolean
  (using ((self (connection-work-network work) :- NetworkConnection)
          (round work.renewal :- RenewalRound))
    (cond
     ((renewal-abort? work.type) #t)
     (round.retired? #f)
     (else
      (and (connection-renewal-live? self round)
           (begin
             (case (ConnectionWork-type work)
               ((#x22 #x30) (set! round.phase 'offered) (set! round.visible? #t))
               ((#x23 #x31) (set! round.phase 'auth-sent))
               ((#x24 #x32) (set! round.phase 'commit-sent) (set! round.committed? #t))
               ((#x25 #x33) (set! round.phase 'ack-sent)))
             #t))))))

(def (connection-renewal-released! (work : ConnectionWork))
  => :void
  (using (round work.renewal :- RenewalRound)
    (when (and (not round.retired?) (or (fx= work.type frame-renew-ack) (fx= work.type frame-stream-renew-ack)))
      (let (self (connection-work-network work))
        (when (connection-renewal-live? self round)
          (connection-renewal-complete! self round))))))

;; Fixed operation choice ordering stays local; the peer only sees opaque grants.
(def (connection-renewal-operation (self      :  NetworkConnection)
                                   (scope     :  RenewalScope)
                                   (target    :  :integer)
                                   (deadline  :  :integer)
                                   (adaptive? :  :boolean)
                                   (request   :? RenewalRequest := #f))
  => RenewalOperation
  (let (operation (RenewalOperation target: target deadline: deadline adaptive?: adaptive? request: request
                                    provide?: (or adaptive? (not (and request request.auth)))))
    (when request (renewal-add-parent! operation request.auth))
    (renewal-add-parent! operation scope.seed)
    (for-each (lambda (q) (renewal-add-parent! operation q.auth)) scope.requests)
    operation))

(def (connection-renewal-slot? (self  : NetworkConnection)
                               (scope : RenewalScope))
  => :boolean
  (and (null? scope.owned)
       (using (scheduler self.parent.scheduler :- ConnectionScheduler)
         (let* ((protected? (zero? scope.id))
                (used (if protected? scheduler.renewal-frames (fx- scheduler.control-frames scheduler.renewal-frames)))
                (limit (if protected? 4 (fx- scheduler.limits.pending-control-frames (if scheduler.protected? 4 0))))
                (minimum (if scope.coordinator? (if protected? 29 28) (if protected? 16 12)))
                (allowance (if (and (not scope.coordinator?) (not protected?)) minimum scheduler.control-limit)))
           (and (< used limit) (>= scheduler.control-limit minimum)
                ;; No token has been serialized yet. Admit a full per-frame
                ;; allowance, not a tiny currently free prefix that would turn
                ;; transient contention into a failed automatic credential round.
                (>= (connection-control-available scheduler protected?) (+ frame-header-size allowance)))))
       (or (zero? scope.id)
           (< (foldl
                (lambda (entry n)
                  (if (and entry.renewal (eq? entry.renewal.coordinator? scope.coordinator?))
                    (+ n (length entry.renewal.owned)) n)) 0 self.openings)
              self.parent.scheduler.limits.renewing-streams))))

;; Caller has already observed/allocated the correlation ID and owns a worker slot.
(def (connection-renewal-start! (self  : NetworkConnection)
                                (round : RenewalRound))
  => :void
  ;; Stage capacity is part of admission, before consuming the automatic attempt
  ;; or starting credential work. A stalled ordinary encoder leaves wanted work
  ;; pending rather than turning temporary pressure into a terminal attempt.
  (try
    (unless (and (not round.coordinator?) (> round.scope.id 0))
      (let* ((scheduler self.parent.scheduler)
             (protected? (zero? round.scope.id))
             (type (if round.coordinator?
                     (if protected? frame-renew-offer frame-stream-renew-offer) frame-renew-auth))
             (allowance (min (ConnectionScheduler-control-limit scheduler)
                             (- (connection-control-available scheduler protected?) frame-header-size)))
             (work (connection-control-reserve! scheduler type round.scope.id allowance #f #f protected?)))
        (unless work
          (raise-resource-limit-exceeded connection-renewal-start! "Renewal staging admission failed"))
        (using (work :- ConnectionWork) (set! work.renewal round))
        (set! round.staging-work work)
        (set! round.controls (cons work round.controls))))
    (set! round.scope.active round)
    (set! round.scope.owned (cons round round.scope.owned))
    (set! round.worker (spawn-network-thread 'connection-renewal-round (cut connection-renewal-thread self round)))
    (catch (failure)
      (when round.staging-work (connection-control-cancel! round.staging-work))
      (set! round.worker-done? #t)
      (connection-renewal-fail! self round failure reason-internal))))

;; One bounded input descriptor may wait for local ACK release. Deferred OFFERs
;; retain their original deadline and correlation, never a preparation worker.
(def (connection-renewal-new-offer! (self   : NetworkConnection)
                                    (scope  : RenewalScope)
                                    (id     : :integer)
                                    (fields : :vector))
  => :void
  (let* ((now (current-time-seconds))
         (target (##vector-ref fields 1))
         (deadline (min (##vector-ref fields 2) (operation-deadline now self.config.renewal-timeout)))
         (adaptive? (and (zero? scope.id) (fx= (##vector-ref fields 4) lease-mode-adaptive)))
         (old (connection-renewal-expire self scope)))
    (unless (> target 0)
      (raise-io-error connection-renewal-new-offer! "Zero renewal target"))
    (let (round (RenewalRound scope: scope id: id target: target deadline: deadline
                              headroom: (auth-headroom now self.config.renewal-timeout)
                              old-expire: old adaptive?: adaptive? coordinator?: #f
                              visible?: #t peer-fields: fields))
      (cond
       (scope.deferred
        (raise-io-error connection-renewal-new-offer! "Overlapping deferred renewal offers"))
       ((or (>= now deadline) (>= now old))
        (connection-renewal-fail! self round (Timeout "Expired renewal offer" where: 'connection-renewal-new-offer!)
                                  reason-timeout))
       ((or (< old round.headroom) (< self.parent.expire round.headroom))
        (connection-renewal-fail! self round (network-rejection-error 'connection-renewal-new-offer! "Insufficient renewal headroom" reason-headroom)
                                  reason-headroom))
       ((and scope.active (eq? scope.active.phase 'ack-sent))
        (set! round.phase 'deferred)
        (set! scope.deferred round))
       (scope.active
        (raise-io-error connection-renewal-new-offer! "Overlapping renewal offers"))
       ((or (not (connection-protect-renewal-locked! self)) (not (connection-renewal-slot? self scope)))
        (connection-renewal-fail! self round (ResourceLimitExceeded "Renewal capacity unavailable" where: 'connection-renewal-new-offer!)
                                  reason-limit))
       (else
        (set! round.operation
          (connection-renewal-operation self scope target deadline adaptive? scope.wire-request))
        (set! scope.operation round.operation)
        (connection-renewal-start! self round))))))

;; Renewal dispatch runs before OPEN-ID dispatch. Extract only correlation before
;; deciding whether payload fields are live; retired token bundles are not decoded.
(def (connection-renewal-dispatch! (self    : NetworkConnection)
                                   (header  : FrameHeader)
                                   (payload : :u8vector))
  => :void
  (using (p self.parent :- ConnectionParent)
    (let* ((type header.type) (stream-id header.stream-id)
           (id (&u8vector-uint-ref/be payload 0 8))
           (entry (and (> stream-id 0)
                       (find (lambda (entry) (= entry.id stream-id)) self.openings))))
      (unless (> id 0)
        (raise-io-error connection-renewal-dispatch! "Zero renewal correlation ID"))
      (cond
       ((and (> stream-id 0) (not entry))
        (when (> stream-id (if (eq? (odd? stream-id) p.initiator?) p.local-open-id p.peer-open-id))
          (raise-io-error connection-renewal-dispatch! "Renewal for unopened stream" stream-id)))
       ((and entry
             (using (entry :- ConnectionOpening)
               (or entry.cancelled?
                   (and entry.done? (not (and entry.renewal entry.renewal.active)))
                   (and entry.io
                        (let-values (((aborted? active) (stream-io-status entry.io)))
                          (or aborted?
                              (and (not active)
                                   (not (and entry.renewal entry.renewal.active)))))))))
        (void))
       (else
        (let (scope
              (if entry
                (using (entry :- ConnectionOpening)
                  (unless (and entry.linked? entry.renewal entry.registered?)
                    (raise-io-error connection-renewal-dispatch! "Renewal for fixed or pending stream" stream-id))
                  entry.renewal)
                self.renewal))
          (using (scope :- RenewalScope)
            (when scope.active (connection-renewal-live? self scope.active))
            (when (and scope.deferred (not (connection-renewal-live? self scope.deferred)))
              (set! scope.deferred #f))
            (connection-parent-check-live! p)
            (cond
             ((fx= type frame-renew-request)
              (unless scope.coordinator?
                (raise-io-error connection-renewal-dispatch! "Coordinator sent a renewal REQUEST"))
              (when (and scope.remote-request (= id scope.remote-request.id)
                         (eq? scope.remote-request.state 'pending)
                         (< (current-time-seconds) scope.remote-request.deadline))
                (raise-io-error connection-renewal-dispatch! "Duplicate live renewal REQUEST"))
              (when (> id scope.request-id)
                (let* ((fields (decode-frame-payload type payload limits: p.scheduler.limits))
                       (target (##vector-ref fields 1)) (deadline (##vector-ref fields 2)))
                  (unless (> target 0)
                    (raise-io-error connection-renewal-dispatch! "Zero request target"))
                  (when (and scope.remote-request (< (current-time-seconds) scope.remote-request.deadline)
                             (eq? scope.remote-request.state 'pending))
                    (raise-io-error connection-renewal-dispatch! "Overlapping renewal requests"))
                  (when (and scope.remote-request scope.remote-request.control)
                    (connection-control-cancel! scope.remote-request.control))
                  (set! scope.request-id id)
                  (set! scope.request-order (+ scope.request-order 1))
                  (set! scope.remote-request
                    (RenewalRequest target: target deadline: deadline id: id scope: scope
                                    order: scope.request-order
                                    adaptive?: (fx= (##vector-ref fields 3) lease-mode-adaptive)))
                  (unless (connection-protect-renewal-locked! self)
                    (connection-renewal-result! self scope.remote-request reason-limit)))))
             ((fx= type frame-renew-result)
              (when scope.coordinator?
                (raise-io-error connection-renewal-dispatch! "Responder sent renewal RESULT"))
              (when (> id scope.request-id)
                (raise-io-error connection-renewal-dispatch! "RESULT for future request" id))
              (when (and scope.wire-request (= id scope.wire-request.id))
                (when (and (memq scope.wire-request.state '(pending sent))
                           (>= (current-time-seconds) scope.wire-request.deadline))
                  (set! scope.wire-request.state 'failed)
                  (set! scope.wire-request.error
                    (Timeout "Renewal request expired" where: 'connection-renewal-dispatch!)))
                (when (memq scope.wire-request.state '(pending sent))
                  (let (status (##vector-ref (decode-frame-payload type payload limits: p.scheduler.limits) 1))
                    (unless (eq? scope.wire-request.state 'sent)
                      (raise-io-error connection-renewal-dispatch! "RESULT before REQUEST commitment"))
                    (when (and (fxzero? status) (< p.expire scope.wire-request.target))
                      (raise-io-error connection-renewal-dispatch! "RESULT without installed coverage"))
                    (set! scope.wire-request.result status)
                    (set! scope.wire-request.state (if (fxzero? status) 'succeeded 'failed))
                    (unless (fxzero? status)
                      (set! scope.wire-request.error
                        (network-rejection-error 'connection-renewal-dispatch! "Peer declined renewal request" status)))))))
             ((renewal-offer? type)
              (when scope.coordinator?
                (raise-io-error connection-renewal-dispatch! "Renewal OFFER from wrong role"))
              (when (or (and scope.active (= id scope.active.id))
                        (and scope.deferred (= id scope.deferred.id)))
                (raise-io-error connection-renewal-dispatch! "Duplicate live renewal OFFER"))
              (when (> id scope.last-id)
                (set! scope.last-id id)
                (connection-renewal-new-offer! self scope id
                                               (decode-frame-payload type payload limits: p.scheduler.limits))))
             ((and scope.deferred (= id scope.deferred.id))
              (if (renewal-abort? type)
                (let ((deferred scope.deferred)
                      (fields (decode-frame-payload type payload limits: p.scheduler.limits)))
                  (set! scope.deferred #f)
                  (connection-renewal-fail! self deferred
                                            (network-rejection-error 'connection-renewal-dispatch! "Deferred renewal abandoned"
                                                                     (##vector-ref fields 1))
                                            (##vector-ref fields 1) #f))
                (raise-io-error connection-renewal-dispatch! "Message before deferred OFFER admission" type)))
             ((and scope.active (= id scope.active.id))
              (using (round scope.active :- RenewalRound)
                (let (fields (decode-frame-payload type payload limits: p.scheduler.limits))
                  (cond
                   ((renewal-abort? type)
                    (set! round.peer-failure? #t)
                    (connection-renewal-fail! self round
                                              (network-rejection-error 'connection-renewal-dispatch! "Peer aborted renewal"
                                                                       (##vector-ref fields 1))
                                              (##vector-ref fields 1) #f))
                   ((or (fx= type frame-renew-auth) (fx= type frame-stream-renew-auth))
                    (unless (and round.coordinator? (eq? round.phase 'offered))
                      (raise-io-error connection-renewal-dispatch! "Unexpected renewal AUTH"))
                    (let (index (##vector-ref fields 1))
                      (unless (< index (vector-length round.tokens))
                        (raise-io-error connection-renewal-dispatch! "Invalid selected renewal index" index))
                      (set! round.selected (##vector-ref round.tokens index)))
                    (set! round.peer-fields fields)
                    (set! round.phase 'auth-received)
                    (condition-variable-broadcast! round.cv))
                   ((or (fx= type frame-renew-commit) (fx= type frame-stream-renew-commit))
                    (unless (and (not round.coordinator?) (eq? round.phase 'auth-sent))
                      (raise-io-error connection-renewal-dispatch! "Unexpected renewal COMMIT"))
                    (when (zero? scope.id)
                      (let (index (##vector-ref fields 1))
                        (unless (< index (vector-length round.tokens))
                          (raise-io-error connection-renewal-dispatch! "Invalid selected renewal index" index))
                        (set! round.selected (##vector-ref round.tokens index))
                        (set! round.expire (min round.selected.expire round.peer-token.expire))))
                    ;; Reserve and order ACK before exposing the installed lease
                    ;; to service-generated linked-stream OFFERs.
                    (set! round.committed? #t)
                    (connection-renewal-send! self round #f
                                              (if (zero? scope.id) frame-renew-ack frame-stream-renew-ack)
                                              scope.id [round.id])
                    (if (connection-renewal-install! self round)
                      (set! round.phase 'ack-ready)
                      (connection-renewal-fail! self round
                                                (Closed "Stream expired before renewal installation" where: 'connection-renewal-dispatch!)
                                                reason-lifetime)))
                   ((or (fx= type frame-renew-ack) (fx= type frame-stream-renew-ack))
                    (unless (and round.coordinator? (eq? round.phase 'commit-sent))
                      (raise-io-error connection-renewal-dispatch! "Unexpected renewal ACK"))
                    (if (connection-renewal-install! self round)
                      (connection-renewal-complete! self round)
                      (connection-renewal-fail! self round
                                                (Closed "Stream expired before renewal installation" where: 'connection-renewal-dispatch!)
                                                reason-lifetime)))
                   (else
                    (raise-io-error connection-renewal-dispatch! "Unexpected renewal frame" type))))))
             ((> id scope.last-id)
              (raise-io-error connection-renewal-dispatch! "Response for future renewal round" id)))))))
      (condition-variable-broadcast! self.renewal-cv)
      (stream-wake-signal! p.wake))))

;; Preparation is the only credential/encoding worker for its charged scope. It
;; never holds parent/stream locks while invoking capability context operations.
(def (connection-renewal-encode! (self   : NetworkConnection)
                                 (round  : RenewalRound)
                                 (type   : :fixnum)
                                 (prefix : List)
                                 (suffix : List))
  => :void
  (using (p self.parent :- ConnectionParent)
    (let (tokens
          (let next-choice ()
            (let (tokens
                  (if round.adaptive?
                    (make-adaptive-auth-tokens self.candidate.context self.candidate.host self.candidate.peer
                                               (if (zero? round.scope.id) proto:/network/connect
                                                   (ConnectionOpening-protocol (connection-renewal-entry self round.scope)))
                                               round.target round.headroom (current-time-seconds)
                                               (if (zero? round.scope.id) self.config.connection-ttl self.config.stream-ttl)
                                               seed: (or round.parent round.scope.seed)
                                               preferred: (if (zero? round.scope.id) round.target (connection-expiration self)))
                    (make-auth-tokens self.candidate.context self.candidate.host self.candidate.peer
                                      proto:/network/connect round.target round.headroom (current-time-seconds) round.parent)))
              (if (pair? tokens) tokens
                  (let-values (((available? parent)
                                (with-stream-io-lock p.mx
                                  (connection-renewal-check! self round)
                                  (renewal-next-parent! round.operation round.target round.headroom (current-time-seconds)))))
                    (if available?
                      (begin (set! round.parent parent) (next-choice))
                      (begin
                        (with-stream-io-lock p.mx
                          (connection-renewal-fail! self round
                                                    (network-rejection-error 'connection-renewal-encode! "No eligible renewal credentials" reason-no-credentials)
                                                    reason-no-credentials))
                        (raise round.error))))))))
      (let* ((base (frame-payload-size type (append prefix [[]] suffix) p.scheduler.limits))
             (protected? (zero? round.scope.id))
             (work
              (with-stream-io-lock p.mx
                (connection-renewal-check! self round)
                (unless round.staging-work
                  (raise-context-error connection-renewal-encode! "Missing admitted encoding ownership"))
                round.staging-work)))
        (using (work :- ConnectionWork)
          (unless (and (eq? work.state 'staging) (fx= work.type type) (fx>= work.size base))
            (raise-context-error connection-renewal-encode! "Invalid admitted encoding ownership"))
          (try
            (let* ((blobs (encode-auth-bundle tokens (fx- work.size (fx- base 4))))
                   (fields (append prefix [blobs] suffix))
                   (size (frame-payload-size type fields p.scheduler.limits)))
              (with-stream-io-lock p.mx
                (connection-renewal-check! self round)
                (set! round.tokens (list->vector tokens))
                (let (unused (fx- work.size size))
                  (set! p.scheduler.control-bytes (fx- p.scheduler.control-bytes unused))
                  (when protected? (set! p.scheduler.renewal-bytes (fx- p.scheduler.renewal-bytes unused))))
                (set! work.size size)
                (connection-control-fill! work fields)
                (set! round.phase (if (renewal-offer? type) 'offer-ready 'auth-ready))
                (stream-wake-signal! p.wake)))
            (finally
              (with-stream-io-lock p.mx
                (when (eq? work.state 'staging) (connection-control-cancel! work))
                (stream-wake-signal! p.wake)))))))))

(def (connection-renewal-await! (self  : NetworkConnection)
                                (round : RenewalRound)
                                (phase : :symbol))
  => :void
  (with-stream-io-lock self.parent.mx
    (let loop ()
      (cond
       ((and (eq? phase 'complete) round.retired?)
        (when round.failed?
          (raise round.error)))
       (else
        (connection-renewal-check! self round)
        (unless (eq? round.phase phase)
          (mutex-unlock! self.parent.mx round.cv
                         (seconds->time (min round.deadline self.parent.expire
                                             (connection-renewal-expire self round.scope #t))))
          (mutex-lock! self.parent.mx)
          (loop)))))))

(def (connection-renewal-thread (self  : NetworkConnection)
                                (round : RenewalRound))
  => :void
  (try
    (with-stream-io-lock self.parent.mx (connection-renewal-check! self round))
    (if round.coordinator?
      (begin
        (connection-renewal-encode! self round
                                    (if (zero? round.scope.id) frame-renew-offer frame-stream-renew-offer)
                                    [round.id round.target round.deadline]
                                    (if (zero? round.scope.id) [(if round.adaptive? lease-mode-adaptive lease-mode-fixed)] []))
        (connection-renewal-await! self round 'auth-received)
        (if (zero? round.scope.id)
          (using (selection
                  (select-auth-candidate self.candidate.context
                                         (decode-auth-bundle (##vector-ref round.peer-fields 2))
                                         self.candidate.peer self.candidate.host proto:/network/connect
                                         round.target round.headroom (current-time-seconds)) :- AuthSelection)
            (with-stream-io-lock self.parent.mx
              (connection-renewal-check! self round)
              (if selection.candidate
                (begin
                  (set! round.peer-token selection.candidate.token)
                  (set! round.selected-index selection.candidate.index)
                  (set! round.expire (min round.selected.expire round.peer-token.expire)))
                (connection-renewal-fail! self round
                                          (network-rejection-error 'connection-renewal-thread "Peer renewal authorization refused" selection.reason)
                                          selection.reason))))
          (with-stream-io-lock self.parent.mx
            (connection-renewal-check! self round)
            (set! round.expire round.selected.expire)))
        (with-stream-io-lock self.parent.mx
          (connection-renewal-check! self round)
          (unless (and (>= round.expire round.target) (>= round.expire round.headroom)
                       (> round.expire round.old-expire) (> round.expire (current-time-seconds)))
            (connection-renewal-fail! self round
                                      (network-rejection-error 'connection-renewal-thread "Selected renewal credential no longer covers target" reason-lifetime)
                                      reason-lifetime))
          (connection-renewal-check! self round)
          (connection-renewal-send! self round #f
                                    (if (zero? round.scope.id) frame-renew-commit frame-stream-renew-commit)
                                    round.scope.id
                                    (if (zero? round.scope.id) [round.id round.selected-index] [round.id]))
          (set! round.phase 'commit-ready)))
      (using (selection
              (select-auth-candidate self.candidate.context
                                     (decode-auth-bundle (##vector-ref round.peer-fields 3))
                                     self.candidate.peer self.candidate.host
                                     (if (zero? round.scope.id) proto:/network/connect
                                         (ConnectionOpening-protocol (connection-renewal-entry self round.scope)))
                                     round.target round.headroom (current-time-seconds)) :- AuthSelection)
        (with-stream-io-lock self.parent.mx
          (connection-renewal-check! self round)
          (if selection.candidate
            (begin
              (set! round.peer-token selection.candidate.token)
              (set! round.selected-index selection.candidate.index)
              (set! round.expire selection.candidate.token.expire))
            (connection-renewal-fail! self round
                                      (network-rejection-error 'connection-renewal-thread "Renewal authorization refused" selection.reason)
                                      selection.reason)))
        (if (zero? round.scope.id)
          (begin
            (with-stream-io-lock self.parent.mx
              (connection-renewal-check! self round)
              (let-values (((available? parent)
                            (renewal-next-parent! round.operation round.target round.headroom (current-time-seconds))))
                (unless available?
                  (raise (network-rejection-error 'connection-renewal-thread "No renewal credential choices" reason-no-credentials)))
                (set! round.parent parent)))
            (connection-renewal-encode! self round frame-renew-auth [round.id round.selected-index] []))
          (with-stream-io-lock self.parent.mx
            (connection-renewal-check! self round)
            (connection-renewal-send! self round #f frame-stream-renew-auth round.scope.id
                                      [round.id round.selected-index])
            (set! round.phase 'auth-ready)))))
    (connection-renewal-await! self round 'complete)
    (catch (failure)
      (if (with-stream-io-lock self.parent.mx (or self.parent.closed? self.parent.scheduler.closed?))
        (connection-parent-close! self.parent failure)
        (try
          (with-stream-io-lock self.parent.mx
            (connection-renewal-fail! self round failure reason-internal))
          (catch (fatal) (connection-parent-close! self.parent fatal) (raise fatal)))))
    (finally
      (with-stream-io-lock self.parent.mx
        (when (and round.staging-work (eq? (ConnectionWork-state round.staging-work) 'staging))
          (connection-control-cancel! round.staging-work))
        (set! round.worker-done? #t)
        (condition-variable-broadcast! self.renewal-cv)
        (stream-wake-signal! self.parent.wake)))))

;; Select the next round only after old preparation/output ownership has retired.
;; It inherits the operation's immutable target and budget, not a new caller clock.
(def (connection-renewal-launch! (self      : NetworkConnection)
                                 (scope     : RenewalScope)
                                 (operation : RenewalOperation))
  => :void
  (let* ((now (current-time-seconds))
         (old (connection-renewal-expire self scope))
         (headroom (auth-headroom now self.config.renewal-timeout)))
    (cond
     ((or (>= now operation.deadline) (< old headroom) (< self.parent.expire headroom))
      (set! operation.finished? #t)
      (set! operation.reason (if (>= now operation.deadline) reason-timeout reason-headroom))
      (set! operation.error (network-rejection-error 'connection-renewal-launch! "Renewal no longer has operation headroom" operation.reason)))
     ((or scope.exhausted? (= scope.last-id #xffffffffffffffff))
      (set! scope.exhausted? #t)
      (set! operation.finished? #t)
      (set! operation.retry? #f)
      (set! operation.reason reason-limit)
      (set! operation.error (ResourceLimitExceeded "Renewal IDs exhausted" where: 'connection-renewal-launch!)))
     ((connection-renewal-slot? self scope)
      (let-values (((available? parent) (renewal-next-parent! operation operation.target headroom now)))
        (cond
         ((not available?)
          (set! operation.finished? #t)
          (when (fxzero? operation.reason)
            (set! operation.reason reason-no-credentials)
            (set! operation.error (network-rejection-error 'connection-renewal-launch! "No remaining renewal credential choices" reason-no-credentials))))
         (else
          (let (id (+ scope.last-id 1))
            (set! scope.last-id id)
            (set! operation.retry? #f)
            (connection-renewal-start!
             self (RenewalRound scope: scope id: id target: operation.target deadline: operation.deadline
                                headroom: headroom old-expire: old adaptive?: operation.adaptive?
                                coordinator?: #t operation: operation parent: parent))))))))))

(def (connection-renewal-result! (self    : NetworkConnection)
                                 (request : RenewalRequest)
                                 (status  : :fixnum))
  => :void
  (when (>= (current-time-seconds) request.deadline)
    (set! status reason-timeout))
  (set! request.state (if (fxzero? status) 'succeeded 'failed))
  (set! request.result status)
  (connection-renewal-send! self #f request frame-renew-result 0 [request.id status])
  (void))

(def (connection-renewal-settle! (self  : NetworkConnection)
                                 (scope : RenewalScope))
  => :void
  (def (pending? (request : RenewalRequest))
    => :boolean
    (when (and (eq? request.state 'pending) (>= (current-time-seconds) request.deadline))
      (set! request.state 'failed)
      (set! request.error (Timeout "Renewal caller timed out" where: 'connection-renewal-settle!)))
    (eq? request.state 'pending))
  (let (expire (connection-renewal-expire self scope))
    ;; Each pending interest owns its cutoff, even when a longer shared operation
    ;; has installed coverage. Already settled results survive later lock waits.
    (when (and scope.remote-request (eq? scope.remote-request.state 'pending)
               (>= (current-time-seconds) scope.remote-request.deadline))
      (connection-renewal-result! self scope.remote-request reason-timeout))
    (using ((operation scope.operation :? RenewalOperation)
            (wire scope.wire-request :? RenewalRequest))
      (when (and operation operation.finished?)
        (when scope.coordinator?
          (for-each
            (lambda (request)
              (when (pending? request)
                (cond
                 ((<= request.target expire) (set! request.state 'succeeded))
                 ((<= request.target operation.target)
                  (set! request.state 'failed)
                  (set! request.error operation.error)))))
            scope.requests)
          (when (and scope.remote-request (eq? scope.remote-request.state 'pending))
            (cond
             ((<= scope.remote-request.target expire)
              (connection-renewal-result! self scope.remote-request reason-ok))
             ((<= scope.remote-request.target operation.target)
              (connection-renewal-result! self scope.remote-request operation.reason)))))
        (set! scope.operation #f))
      (when wire
        (when (and (memq wire.state '(pending sent)) (>= (current-time-seconds) wire.deadline))
          (set! wire.state 'failed)
          (set! wire.error (Timeout "Renewal request expired" where: 'connection-renewal-settle!))
          (when wire.control (connection-control-cancel! wire.control)))
        (when (memq wire.state '(succeeded failed))
          (for-each
            (lambda (request)
              (when (and (pending? request)
                         (or (<= request.target wire.target)
                             (and (eq? wire.state 'succeeded) (<= request.target expire))))
                (set! request.state wire.state)
                (set! request.error wire.error)))
            scope.requests)
          (when (or (not wire.control) (eq? (ConnectionWork-state wire.control) 'released))
            (set! scope.wire-request #f))))
      ;; Terminal wire results may still own output. Reconsider namespace limits
      ;; after settlement without waiting for that borrow or retired worker slots.
      (let (wire-pending? (and scope.wire-request (memq scope.wire-request.state '(pending sent))))
        (when (and (not scope.active) (not scope.deferred) (not wire-pending?)
                   (if scope.coordinator?
                     (= scope.last-id #xffffffffffffffff)
                     (and (zero? scope.id) (= scope.request-id #xffffffffffffffff))))
          (set! scope.exhausted? #t)
          (when scope.operation
            (set! scope.operation.finished? #t)
            (set! scope.operation.retry? #f)
            (set! scope.operation.reason reason-limit)
            (set! scope.operation.error (ResourceLimitExceeded "Renewal namespace exhausted" where: 'connection-renewal-settle!))
            (set! scope.operation #f)))
        (let (exhausted? (and scope.exhausted? (not scope.active) (not scope.deferred)
                              (not scope.operation) (not wire-pending?)))
          (for-each
            (lambda (request)
              (when (pending? request)
                (cond
                 ((and (<= request.target expire) (or scope.coordinator? (not wire-pending?)))
                  (set! request.state 'succeeded))
                 (exhausted?
                  (set! request.state 'failed)
                  (set! request.error (ResourceLimitExceeded "Renewal namespace exhausted" where: 'connection-renewal-settle!))))))
            scope.requests)
          (when (and scope.remote-request (eq? scope.remote-request.state 'pending))
            (cond
             ((<= scope.remote-request.target expire)
              (connection-renewal-result! self scope.remote-request reason-ok))
             (exhausted?
              (connection-renewal-result! self scope.remote-request reason-limit))))))
      (condition-variable-broadcast! self.renewal-cv))))

;; A positive inter-generation spacing prevents immediate successful-renewal loops
;; on short configured root windows. Capacity waiting does not consume an attempt.
(def (connection-renewal-auto-due (self   : NetworkConnection)
                                  (scope  : RenewalScope)
                                  (expire : :integer))
  => :integer
  (let* ((timeout self.config.renewal-timeout)
         (linked (foldl (lambda (entry n)
                          (if (and entry.linked? (not entry.done?) (not entry.cancelled?)) (fx1+ n) n)) 0 self.openings))
         (limit self.parent.scheduler.limits.renewing-streams)
         (waves (quotient (+ linked limit -1) limit))
         (trigger (max 0 (- expire (* (if (zero? scope.id) (+ 2 waves) waves) timeout) 1))))
    (if (= scope.trigger-expire expire)
      (set! scope.trigger (min scope.trigger trigger))
      (begin (set! scope.trigger-expire expire) (set! scope.trigger trigger)))
    ;; A parent extension schedules uncovered streams immediately. Otherwise a
    ;; shorter grant renews near its own expiry, leaving time for the queued waves.
    (max (if (and (> scope.id 0) (not (= scope.desired scope.attempted-target))) 0 scope.trigger)
         (+ scope.last-auto-start timeout))))

(def (connection-renewal-request-wire! (self    : NetworkConnection)
                                       (scope   : RenewalScope)
                                       (request : RenewalRequest))
  => :void
  (if (= scope.request-id #xffffffffffffffff)
    (begin
      (set! scope.exhausted? #t)
      (set! request.state 'failed)
      (set! request.error (ResourceLimitExceeded "Renewal request IDs exhausted" where: 'connection-renewal-request-wire!)))
    (let (id (+ scope.request-id 1))
      (set! scope.request-id id)
      (let (wire (RenewalRequest target: request.target deadline: request.deadline
                                 adaptive?: request.adaptive? auth: request.auth scope: scope id: id))
        (set! scope.wire-request wire)
        (connection-renewal-send! self #f wire frame-renew-request 0
                                  [id wire.target wire.deadline
                                      (if wire.adaptive? lease-mode-adaptive lease-mode-fixed)] #f)))))

;; No IO/crypto/callbacks. The single parent service owns timing and only starts
;; bounded workers. Deferred input has its own original deadline/correlation.
(def (connection-renewal-service! (self     :  NetworkConnection)
                                  (deadline :? :time))
  => (Maybe :time)
  (let ((next deadline) (now (current-time-seconds)))
    (def (wake-at (seconds : :integer))
      (when (and (> seconds now) (or (not next) (< seconds (time->seconds next))))
        (set! next (seconds->time seconds))))
    (for-each
      (lambda (scope)
        (let (expire (connection-renewal-expire self scope))
          (when scope.active
            (connection-renewal-live? self scope.active)
            (when scope.active (wake-at scope.active.deadline)))
          (when scope.deferred
            (cond
             ((or (>= now scope.deferred.deadline) (>= now expire))
              (using (round scope.deferred :- RenewalRound)
                (set! scope.deferred #f)
                (connection-renewal-fail! self round
                                          (Timeout "Deferred renewal expired" where: 'connection-renewal-service!) reason-timeout)))
             ((and (not scope.active) (null? scope.owned))
              (using (round scope.deferred :- RenewalRound)
                (set! scope.deferred #f)
                (if (connection-renewal-slot? self scope)
                  (begin
                    (set! round.headroom (auth-headroom now self.config.renewal-timeout))
                    (set! round.old-expire expire)
                    (set! round.operation (connection-renewal-operation self scope round.target round.deadline
                                                                        round.adaptive? scope.wire-request))
                    (set! scope.operation round.operation)
                    (if (and (>= expire round.headroom) (>= self.parent.expire round.headroom))
                      (connection-renewal-start! self round)
                      (connection-renewal-fail! self round
                                                (network-rejection-error 'connection-renewal-service! "Deferred renewal lacks headroom" reason-headroom) reason-headroom)))
                  (connection-renewal-fail! self round
                                            (ResourceLimitExceeded "Deferred renewal lacks capacity" where: 'connection-renewal-service!) reason-limit))))
             (else (wake-at scope.deferred.deadline))))
          (connection-renewal-settle! self scope)
          (for-each (lambda (request)
                      (when (eq? request.state 'pending) (wake-at request.deadline))) scope.requests)
          (when (and scope.remote-request (eq? scope.remote-request.state 'pending))
            (wake-at scope.remote-request.deadline))
          (when scope.wire-request (wake-at scope.wire-request.deadline))
          (when (and (> expire now) (not scope.exhausted?) (not scope.active) (not scope.deferred))
            (cond
             (scope.operation
              (wake-at scope.operation.deadline)
              (when scope.coordinator? (connection-renewal-launch! self scope scope.operation)))
             (else
              (using (request
                      (let ((local (find (lambda (q) (eq? q.state 'pending)) (reverse scope.requests)))
                            (remote (and scope.remote-request (eq? scope.remote-request.state 'pending) scope.remote-request)))
                        (cond ((not local) remote) ((not remote) local)
                              ((< (RenewalRequest-order local) (RenewalRequest-order remote)) local)
                              (else remote)))
                      :? RenewalRequest)
                (cond
                 ((and request (or scope.coordinator? (not scope.wire-request)))
                  (when (connection-renewal-slot? self scope)
                    (if scope.coordinator?
                      (begin
                        (set! scope.operation
                          (connection-renewal-operation self scope (max request.target (+ expire 1))
                                                        (min request.deadline (operation-deadline now self.config.renewal-timeout))
                                                        request.adaptive? request))
                        (connection-renewal-launch! self scope scope.operation))
                      (connection-renewal-request-wire! self scope request))))
                 ((and scope.automatic? (or (zero? scope.id) scope.coordinator?)
                       (or (not (= scope.attempted expire))
                           (and (> scope.id 0) (not (= scope.attempted-target scope.desired))))
                       (or (zero? scope.id) (> scope.desired expire)))
                  (let (due (connection-renewal-auto-due self scope expire))
                    (if (> due now)
                      (wake-at due)
                      (cond
                       ((= expire #xffffffffffffffff) (set! scope.exhausted? #t))
                       ((or (< expire (auth-headroom now self.config.renewal-timeout))
                            (< self.parent.expire (auth-headroom now self.config.renewal-timeout)))
                        (set! scope.attempted expire)
                        (set! scope.attempted-target scope.desired))
                       ((and (not scope.wire-request) (connection-renewal-slot? self scope))
                        (set! scope.attempted expire)
                        (set! scope.attempted-target scope.desired)
                        (set! scope.last-auto-start now)
                        (let (request (RenewalRequest target: (+ expire 1)
                                                      deadline: (operation-deadline now self.config.renewal-timeout)
                                                      adaptive?: #t auth: scope.seed scope: scope))
                          (if scope.coordinator?
                            (begin
                              (set! scope.operation (connection-renewal-operation self scope request.target request.deadline #t request))
                              (set! scope.operation.automatic? #t)
                              (connection-renewal-launch! self scope scope.operation))
                            (connection-renewal-request-wire! self scope request)))))))))))))
          (when scope.operation
            (wake-at scope.operation.deadline))
          ;; Request-ID exhaustion has no operation to trigger the usual end-of-
          ;; pass settlement. Wake every uncovered caller before service sleeps.
          (when (or scope.exhausted? (and scope.operation scope.operation.finished?))
            (connection-renewal-settle! self scope))))
      (connection-renewal-scopes self))
    next))

;; Join only workers that have finished all preparation, outside parent mx. Slots
;; and snapshots retire after both worker completion and all selected IO release.
;; Shutdown supplies joined? only after joining every owned worker itself.
(def (connection-renewal-reap! (self    : NetworkConnection)
                               (joined? : :boolean := #f))
  => :void
  (let (done (with-stream-io-lock self.parent.mx
               (foldl (lambda (scope result)
                        (foldl (lambda (round result)
                                 (if round.worker-done? (cons round result) result)) result scope.owned))
                      [] (connection-renewal-scopes self))))
    (for-each
      (lambda ((round :- RenewalRound))
        (when (and (not joined?) round.worker (not (eq? round.worker (current-thread))))
          (network-thread-join! round.worker))
        (with-stream-io-lock self.parent.mx
          (when (and round.retired?
                     (renewal-controls-released? round
                                                 (lambda ((work :- ConnectionWork)) (eq? work.state 'released))))
            (set! round.scope.owned (remq1 round round.scope.owned))
            (set! round.tokens #())
            (set! round.peer-fields #())
            (set! round.parent #f)
            (stream-wake-signal! self.parent.wake))))
      done)))
