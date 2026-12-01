;;; -*- Gerbil -*-
;;; © vyzo
;;; Generic database connection pool (parallel lock-free connect + O(1) checkout tracking)
(import :std/error
        :std/log
        :std/sync/mutex-guard
        :std/time/timeout
        ./interface)
(export ConnectionPool ConnectionPool?
        (rename: make-ConnectionPool make-connection-pool)
        connection-pool-get
        connection-pool-put
        connection-pool-release
        connection-pool-close)

(deflogger connection-pool-log name: "/db/connpool")

(def %cp-closed-sentinel  '#(cp-closed))
(def %cp-connect-sentinel '#(cp-connect))
(def %cp-full-sentinel    '#(cp-full))
(def %cp-timeout-sentinel '#(cp-timeout))
(def %cp-woke-sentinel    '#(cp-woke))

(defstruct ConnectionPool
  ((connect :- :procedure)
   (mx      :- :mutex)
   (cv      :- :condvar)
   (conns   :- :list)
   out
   (pending :- :fixnum)
   (waiters :- :fixnum)
   (closed? :- :boolean)
   (max     :? :fixnum))
  constructor: :init!
  final: #t)

(defmethod {:init! ConnectionPool}
  (lambda (self (connect : :procedure) (max :? :fixnum := #f))
    (set! self.connect connect)
    (set! self.mx (make-mutex 'connection-pool))
    (set! self.cv (make-condition-variable 'connection-pool))
    (set! self.conns [])
    (set! self.out (make-table test: eq?))
    (set! self.pending 0)
    (set! self.waiters 0)
    (set! self.closed? #f)
    (set! self.max max)))

;; Non-blocking fast path: pops an idle connection without installing unwind-protect
;; or touching cp.pending. Returns idle Driver, %cp-closed-sentinel, or %cp-full-sentinel
;; (meaning caller should enter the guarded connect/wait slow path).
(def (%cp-get-idle-fast! (cp :- ConnectionPool))
  (let ((mx cp.mx))
    (with-internal-mutex-cancellable! mx
      (cond
       (cp.closed?
        (%mx-unlock! mx)
        %cp-closed-sentinel)
       ((##pair? cp.conns)
        (let ((conn (##car cp.conns)))
          (set! cp.conns (##cdr cp.conns))
          (##table-set! cp.out conn #t)
          (%mx-unlock! mx)
          conn))
       (else
        (%mx-unlock! mx)
        %cp-full-sentinel)))))

;; Single guarded connect-reservation / blocking-wait step.
;; Sets pending-box[0] = #t atomically alongside cp.pending += 1, and records
;; any popped idle connection in out-box[0] atomically alongside cp.out insertion,
;; under (not interrupts-enabled) so the enclosing unwind-protect has zero leak window.
(def (%cp-get-wait-step! (cp :- ConnectionPool) tm state pending-box out-box)
  (let ((mx cp.mx)
        (cv cp.cv))
    (with-internal-mutex-cancellable! mx
      (cond
       (cp.closed?
        (%mx-unlock! mx)
        %cp-closed-sentinel)
       ((##pair? cp.conns)
        (let ((conn (##car cp.conns)))
          (set! cp.conns (##cdr cp.conns))
          (##table-set! cp.out conn #t)
          (##vector-set! out-box 0 conn)
          (%mx-unlock! mx)
          conn))
       ((or (##not cp.max)
            (##fx< (##fx+ (##table-length cp.out) cp.pending) (:- cp.max :fixnum)))
        (set! cp.pending (##fx+ cp.pending 1))
        (##vector-set! pending-box 0 #t)
        (%mx-unlock! mx)
        %cp-connect-sentinel)
       (else
        (let ((wait-tm (if (##flonum? tm)
                         (if (##fl< (##current-time-point) tm) tm #f)
                         tm)))
          (if (##not wait-tm)
            (begin
              (%mx-unlock! mx)
              %cp-timeout-sentinel)
            (begin
              (set! cp.waiters (##fx+ cp.waiters 1))
              (##vector-set! state 0 #t)
              (let ((woke? (%cv-wait! mx cv wait-tm)))
                ;; Waiter cleanup happens immediately on wakeup/timeout under mx
                (with-internal-mutex-uninterruptible! mx
                  (when (##vector-ref state 0)
                    (##vector-set! state 0 #f)
                    (set! cp.waiters (##fx- cp.waiters 1)))
                  (%mx-unlock! mx))
                (if woke? %cp-woke-sentinel %cp-timeout-sentinel))))))))))

;; Cleanup if a parked or freshly woken waiter thread is asynchronously aborted
;; before consuming a slot. Always checks wakeup forwarding even when state[0]
;; was already cleared upon returning from condvar wait!
(def (%cp-get-wait-abort! (cp :- ConnectionPool) state)
  (let ((mx cp.mx)
        (cv cp.cv))
    (with-internal-mutex-uninterruptible! mx
      (when (##vector-ref state 0)
        (##vector-set! state 0 #f)
        (set! cp.waiters (##fx- cp.waiters 1)))
      (let ((forward?
             (and (##fx> cp.waiters 0)
                  (or cp.closed?
                      (##pair? cp.conns)
                      (##not cp.max)
                      (##fx< (##fx+ (##table-length cp.out) cp.pending)
                             (:- cp.max :fixnum))))))
        (%mx-unlock! mx)
        (when forward?
          (%cv-signal! cv))))))

;; Commit a freshly connected Driver under cp.mx, releasing its pending reservation
;; and atomically recording ownership in out-box[0] so an async interrupt before
;; connection-pool-get returns can never strand conn inside cp.out.
;; Returns #t if registered into cp.out, or #f if the pool was closed concurrently.
(def (%cp-connect-commit! (cp :- ConnectionPool) (conn :- Driver) pending-box out-box)
  (let ((mx cp.mx))
    (with-internal-mutex-uninterruptible! mx
      (when (##vector-ref pending-box 0)
        (##vector-set! pending-box 0 #f)
        (set! cp.pending (##fx- cp.pending 1)))
      (if cp.closed?
        (begin
          (%mx-unlock! mx)
          #f)
        (begin
          (##table-set! cp.out conn #t)
          (##vector-set! out-box 0 conn)
          (%mx-unlock! mx)
          #t)))))

;; Return a checked-out connection recorded in out-box[0] if connection-pool-get
;; was asynchronously aborted after inserting it into cp.out and before returning.
;; Returns the Driver to close if the pool is already closed, or #f if returned to cp.conns.
(def (%cp-return-aborted! (cp :- ConnectionPool) out-box)
  (let ((mx cp.mx)
        (cv cp.cv))
    (with-internal-mutex-uninterruptible! mx
      (let ((conn (##vector-ref out-box 0)))
        (if conn
          (begin
            (##vector-set! out-box 0 #f)
            (##table-set! cp.out conn)
            (if cp.closed?
              (begin
                (%mx-unlock! mx)
                conn)
              (begin
                (set! cp.conns (##cons conn cp.conns))
                (let ((wake? (##fx> cp.waiters 0)))
                  (%mx-unlock! mx)
                  (when wake?
                    (%cv-signal! cv)))
                #f)))
          (begin
            (%mx-unlock! mx)
            #f))))))

;; Release a pending reservation on failed/aborted connect and wake one waiter if any.
(def (%cp-connect-abort! (cp :- ConnectionPool) pending-box)
  (let ((mx cp.mx)
        (cv cp.cv))
    (with-internal-mutex-uninterruptible! mx
      (let ((wake?
             (and (##vector-ref pending-box 0)
                  (begin
                    (##vector-set! pending-box 0 #f)
                    (set! cp.pending (##fx- cp.pending 1))
                    (##fx> cp.waiters 0)))))
        (%mx-unlock! mx)
        (when wake?
          (%cv-signal! cv))))))

(def (connection-pool-get (cp : ConnectionPool)
                          (timeo : :t := !NoTimeout))
  => Driver
  (let ((fast (%cp-get-idle-fast! cp)))
    (cond
     ((##eq? fast %cp-closed-sentinel)
      (raise-io-closed connection-pool-get "connection pool has been closed"))
     ((##not (##eq? fast %cp-full-sentinel))
      (:- fast Driver))
     (else
      (let ((tm (if (or (##not timeo) (##eq? timeo !NoTimeout))
                  #t
                  (timeout->abs-timeout timeo #t)))
            (state (vector #f))
            (pending-box (vector #f))
            (out-box (vector #f))
            (conn #f)
            (done? #f))
        (let ((res
               (unwind-protect
                 (let loop ()
                   (let ((r (%cp-get-wait-step! cp tm state pending-box out-box)))
                     (cond
                      ((##eq? r %cp-woke-sentinel)
                       (loop))
                      ((##eq? r %cp-connect-sentinel)
                       (using (c (:- (cp.connect) Driver) :- Driver)
                         (set! conn c)
                         (if (%cp-connect-commit! cp c pending-box out-box)
                           (begin
                             (set! done? #t)
                             c)
                           (begin
                             (set! done? #t)
                             (ignore-errors (c.close))
                             %cp-closed-sentinel))))
                      (else
                       (set! done? #t)
                       r))))
                 (begin
                   (when (##vector-ref pending-box 0)
                     (%cp-connect-abort! cp pending-box))
                   (unless done?
                     (let ((checked (##vector-ref out-box 0)))
                       (cond
                        (checked
                         (let ((to-close (%cp-return-aborted! cp out-box)))
                           (when to-close
                             (using (c to-close :- Driver)
                               (ignore-errors (c.close))))))
                        (conn
                         (using (c conn :- Driver)
                           (ignore-errors (c.close)))))))
                   (unless done?
                     (%cp-get-wait-abort! cp state))))))
          (cond
           ((##eq? res %cp-closed-sentinel)
            (raise-io-closed connection-pool-get "connection pool has been closed"))
           ((##eq? res %cp-timeout-sentinel)
            (raise-timeout connection-pool-get
              "Error getting connection; timeout"))
           (else
            (:- res Driver)))))))))

(def (connection-pool-put (cp : ConnectionPool) (conn : Driver))
  => :void
  (let ((closed?
         (let ((mx cp.mx)
               (cv cp.cv))
           (with-internal-mutex-uninterruptible! mx
             (if cp.closed?
               (begin
                 (%mx-unlock! mx)
                 #t)
               (begin
                 (set! cp.conns (##cons conn cp.conns))
                 (##table-set! cp.out conn)
                 (let ((wake? (##fx> cp.waiters 0)))
                   (%mx-unlock! mx)
                   (when wake?
                     (%cv-signal! cv)))
                 #f))))))
    (when closed?
      (conn.close))
    (void)))

(def (connection-pool-release (cp : ConnectionPool) (conn : Driver))
  => :void
  (let ((mx cp.mx)
        (cv cp.cv))
    (with-internal-mutex-uninterruptible! mx
      (##table-set! cp.out conn)
      (let ((wake? (and (##not cp.closed?) (##fx> cp.waiters 0))))
        (%mx-unlock! mx)
        (when wake?
          (%cv-signal! cv)))))
  (conn.close))

(def (connection-pool-close (cp : ConnectionPool))
  => :void
  (def (close-connection (conn :- Driver))
    => :void
    (try
     (conn.close)
     (catch (e)
       (connection-pool-log.error "error closing connection" exception: e))))

  (let ((empty-out (make-table test: eq?)))
    (let-values (((idle checked-out)
                  (let ((mx cp.mx)
                        (cv cp.cv))
                    (with-internal-mutex-uninterruptible! mx
                      (if cp.closed?
                        (begin
                          (%mx-unlock! mx)
                          (values [] #f))
                        (let ((old-conns cp.conns)
                              (old-out cp.out)
                              (wake? (##fx> cp.waiters 0)))
                          (set! cp.closed? #t)
                          (set! cp.conns [])
                          (set! cp.out empty-out)
                          (%mx-unlock! mx)
                          (when wake?
                            (%cv-broadcast! cv))
                          (values old-conns old-out)))))))
      (for-each close-connection idle)
      (when checked-out
        (table-for-each (lambda (conn _) (close-connection conn)) checked-out))
      (void))))
