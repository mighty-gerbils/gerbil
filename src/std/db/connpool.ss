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

(cond-expand
 (gerbil-smp
  (extern namespace: #f
    macro-mutex-unlock!
    ##mutex-signal-and-condvar-wait!
    ##condvar-signal-no-reschedule!)))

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
  (cond-expand
   (gerbil-smp
    (let ((mx cp.mx))
      (with-internal-mutex-cancellable! mx
        (cond
         (cp.closed?
          (macro-mutex-unlock! mx)
          %cp-closed-sentinel)
         ((##pair? cp.conns)
          (let ((conn (##car cp.conns)))
            (set! cp.conns (##cdr cp.conns))
            (##table-set! cp.out conn #t)
            (macro-mutex-unlock! mx)
            conn))
         (else
          (macro-mutex-unlock! mx)
          %cp-full-sentinel)))))
   (else
    (mutex-lock! cp.mx)
    (cond
     (cp.closed?
      (mutex-unlock! cp.mx)
      %cp-closed-sentinel)
     ((pair? cp.conns)
      (let ((conn (car cp.conns)))
        (set! cp.conns (cdr cp.conns))
        (table-set! cp.out conn #t)
        (mutex-unlock! cp.mx)
        conn))
     (else
      (mutex-unlock! cp.mx)
      %cp-full-sentinel)))))

;; Single guarded connect-reservation / blocking-wait step.
;; Sets pending-box[0] = #t atomically alongside cp.pending += 1, and records
;; any popped idle connection in out-box[0] atomically alongside cp.out insertion,
;; under (not interrupts-enabled) so the enclosing unwind-protect has zero leak window.
(def (%cp-get-wait-step! (cp :- ConnectionPool) tm state pending-box out-box)
  (cond-expand
   (gerbil-smp
    (let ((mx cp.mx)
          (cv cp.cv))
      (with-internal-mutex-cancellable! mx
        (cond
         (cp.closed?
          (macro-mutex-unlock! mx)
          %cp-closed-sentinel)
         ((##pair? cp.conns)
          (let ((conn (##car cp.conns)))
            (set! cp.conns (##cdr cp.conns))
            (##table-set! cp.out conn #t)
            (##vector-set! out-box 0 conn)
            (macro-mutex-unlock! mx)
            conn))
         ((or (##not cp.max)
              (##fx< (##fx+ (##table-length cp.out) cp.pending) (:- cp.max :fixnum)))
          (set! cp.pending (##fx+ cp.pending 1))
          (##vector-set! pending-box 0 #t)
          (macro-mutex-unlock! mx)
          %cp-connect-sentinel)
         (else
          (let ((wait-tm (if (##flonum? tm)
                           (if (##fl< (##current-time-point) tm) tm #f)
                           tm)))
            (if (##not wait-tm)
              (begin
                (macro-mutex-unlock! mx)
                %cp-timeout-sentinel)
              (begin
                (set! cp.waiters (##fx+ cp.waiters 1))
                (##vector-set! state 0 #t)
                (let ((woke? (##mutex-signal-and-condvar-wait! mx cv wait-tm)))
                  ;; Waiter cleanup happens immediately on wakeup/timeout under mx
                  (with-internal-mutex-uninterruptible! mx
                    (when (##vector-ref state 0)
                      (##vector-set! state 0 #f)
                      (set! cp.waiters (##fx- cp.waiters 1)))
                    (macro-mutex-unlock! mx))
                  (if woke? %cp-woke-sentinel %cp-timeout-sentinel))))))))))
   (else
    (mutex-lock! cp.mx)
    (cond
     (cp.closed?
      (mutex-unlock! cp.mx)
      %cp-closed-sentinel)
     ((pair? cp.conns)
      (let ((conn (car cp.conns)))
        (set! cp.conns (cdr cp.conns))
        (table-set! cp.out conn #t)
        (vector-set! out-box 0 conn)
        (mutex-unlock! cp.mx)
        conn))
     ((or (not cp.max)
          (fx< (fx+ (table-length cp.out) cp.pending) (:- cp.max :fixnum)))
      (set! cp.pending (fx+ cp.pending 1))
      (vector-set! pending-box 0 #t)
      (mutex-unlock! cp.mx)
      %cp-connect-sentinel)
     (else
      (set! cp.waiters (fx+ cp.waiters 1))
      (vector-set! state 0 #t)
      (let ((woke? (mutex-unlock! cp.mx cp.cv (if (flonum? tm) (seconds->time tm) #f))))
        (mutex-lock! cp.mx)
        (when (vector-ref state 0)
          (vector-set! state 0 #f)
          (set! cp.waiters (fx- cp.waiters 1)))
        (mutex-unlock! cp.mx)
        (if woke? %cp-woke-sentinel %cp-timeout-sentinel)))))))

;; Cleanup if a parked or freshly woken waiter thread is asynchronously aborted
;; before consuming a slot. Always checks wakeup forwarding even when state[0]
;; was already cleared upon returning from condvar wait!
(def (%cp-get-wait-abort! (cp :- ConnectionPool) state)
  (cond-expand
   (gerbil-smp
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
          (macro-mutex-unlock! mx)
          (when forward?
            (##condvar-signal-no-reschedule! cv #f))))))
   (else
    (mutex-lock! cp.mx)
    (when (vector-ref state 0)
      (vector-set! state 0 #f)
      (set! cp.waiters (fx- cp.waiters 1)))
    (let ((forward?
           (and (fx> cp.waiters 0)
                (or cp.closed?
                    (pair? cp.conns)
                    (not cp.max)
                    (fx< (fx+ (table-length cp.out) cp.pending)
                         (:- cp.max :fixnum))))))
      (when forward?
        (condition-variable-signal! cp.cv))
      (mutex-unlock! cp.mx)))))

;; Commit a freshly connected Driver under cp.mx, releasing its pending reservation
;; and atomically recording ownership in out-box[0] so an async interrupt before
;; connection-pool-get returns can never strand conn inside cp.out.
;; Returns #t if registered into cp.out, or #f if the pool was closed concurrently.
(def (%cp-connect-commit! (cp :- ConnectionPool) (conn :- Driver) pending-box out-box)
  (cond-expand
   (gerbil-smp
    (let ((mx cp.mx))
      (with-internal-mutex-uninterruptible! mx
        (when (##vector-ref pending-box 0)
          (##vector-set! pending-box 0 #f)
          (set! cp.pending (##fx- cp.pending 1)))
        (if cp.closed?
          (begin
            (macro-mutex-unlock! mx)
            #f)
          (begin
            (##table-set! cp.out conn #t)
            (##vector-set! out-box 0 conn)
            (macro-mutex-unlock! mx)
            #t)))))
   (else
    (mutex-lock! cp.mx)
    (when (vector-ref pending-box 0)
      (vector-set! pending-box 0 #f)
      (set! cp.pending (fx- cp.pending 1)))
    (if cp.closed?
      (begin
        (mutex-unlock! cp.mx)
        #f)
      (begin
        (table-set! cp.out conn #t)
        (vector-set! out-box 0 conn)
        (mutex-unlock! cp.mx)
        #t)))))

;; Return a checked-out connection recorded in out-box[0] if connection-pool-get
;; was asynchronously aborted after inserting it into cp.out and before returning.
;; Returns the Driver to close if the pool is already closed, or #f if returned to cp.conns.
(def (%cp-return-aborted! (cp :- ConnectionPool) out-box)
  (cond-expand
   (gerbil-smp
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
                  (macro-mutex-unlock! mx)
                  conn)
                (begin
                  (set! cp.conns (##cons conn cp.conns))
                  (let ((wake? (##fx> cp.waiters 0)))
                    (macro-mutex-unlock! mx)
                    (when wake?
                      (##condvar-signal-no-reschedule! cv #f)))
                  #f)))
            (begin
              (macro-mutex-unlock! mx)
              #f))))))
   (else
    (mutex-lock! cp.mx)
    (let ((conn (vector-ref out-box 0)))
      (if conn
        (begin
          (vector-set! out-box 0 #f)
          (table-set! cp.out conn)
          (if cp.closed?
            (begin
              (mutex-unlock! cp.mx)
              conn)
            (begin
              (set! cp.conns (cons conn cp.conns))
              (when (fx> cp.waiters 0)
                (condition-variable-signal! cp.cv))
              (mutex-unlock! cp.mx)
              #f)))
        (begin
          (mutex-unlock! cp.mx)
          #f))))))

;; Release a pending reservation on failed/aborted connect and wake one waiter if any.
(def (%cp-connect-abort! (cp :- ConnectionPool) pending-box)
  (cond-expand
   (gerbil-smp
    (let ((mx cp.mx)
          (cv cp.cv))
      (with-internal-mutex-uninterruptible! mx
        (let ((wake?
               (and (##vector-ref pending-box 0)
                    (begin
                      (##vector-set! pending-box 0 #f)
                      (set! cp.pending (##fx- cp.pending 1))
                      (##fx> cp.waiters 0)))))
          (macro-mutex-unlock! mx)
          (when wake?
            (##condvar-signal-no-reschedule! cv #f))))))
   (else
    (mutex-lock! cp.mx)
    (when (vector-ref pending-box 0)
      (vector-set! pending-box 0 #f)
      (set! cp.pending (fx- cp.pending 1))
      (when (fx> cp.waiters 0)
        (condition-variable-signal! cp.cv)))
    (mutex-unlock! cp.mx))))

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
         (cond-expand
          (gerbil-smp
           (let ((mx cp.mx)
                 (cv cp.cv))
             (with-internal-mutex-uninterruptible! mx
               (if cp.closed?
                 (begin
                   (macro-mutex-unlock! mx)
                   #t)
                 (begin
                   (set! cp.conns (##cons conn cp.conns))
                   (##table-set! cp.out conn)
                   (let ((wake? (##fx> cp.waiters 0)))
                     (macro-mutex-unlock! mx)
                     (when wake?
                       (##condvar-signal-no-reschedule! cv #f)))
                   #f)))))
          (else
           (mutex-lock! cp.mx)
           (if cp.closed?
             (begin
               (mutex-unlock! cp.mx)
               #t)
             (begin
               (set! cp.conns (cons conn cp.conns))
               (table-set! cp.out conn)
               (when (fx> cp.waiters 0)
                 (condition-variable-signal! cp.cv))
               (mutex-unlock! cp.mx)
               #f))))))
    (when closed?
      (conn.close))
    (void)))

(def (connection-pool-release (cp : ConnectionPool) (conn : Driver))
  => :void
  (cond-expand
   (gerbil-smp
    (let ((mx cp.mx)
          (cv cp.cv))
      (with-internal-mutex-uninterruptible! mx
        (##table-set! cp.out conn)
        (let ((wake? (and (##not cp.closed?) (##fx> cp.waiters 0))))
          (macro-mutex-unlock! mx)
          (when wake?
            (##condvar-signal-no-reschedule! cv #f))))))
   (else
    (mutex-lock! cp.mx)
    (table-set! cp.out conn)
    (when (and (not cp.closed?) (fx> cp.waiters 0))
      (condition-variable-signal! cp.cv))
    (mutex-unlock! cp.mx)))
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
                  (cond-expand
                   (gerbil-smp
                    (let ((mx cp.mx)
                          (cv cp.cv))
                      (with-internal-mutex-uninterruptible! mx
                        (if cp.closed?
                          (begin
                            (macro-mutex-unlock! mx)
                            (values [] #f))
                          (let ((old-conns cp.conns)
                                (old-out cp.out)
                                (wake? (##fx> cp.waiters 0)))
                            (set! cp.closed? #t)
                            (set! cp.conns [])
                            (set! cp.out empty-out)
                            (macro-mutex-unlock! mx)
                            (when wake?
                              (##condvar-signal-no-reschedule! cv #t))
                            (values old-conns old-out))))))
                   (else
                    (mutex-lock! cp.mx)
                    (if cp.closed?
                      (begin
                        (mutex-unlock! cp.mx)
                        (values [] #f))
                      (let ((old-conns cp.conns)
                            (old-out cp.out)
                            (wake? (fx> cp.waiters 0)))
                        (set! cp.closed? #t)
                        (set! cp.conns [])
                        (set! cp.out empty-out)
                        (when wake?
                          (condition-variable-broadcast! cp.cv))
                        (mutex-unlock! cp.mx)
                        (values old-conns old-out)))))))
      (for-each close-connection idle)
      (when checked-out
        (table-for-each (lambda (conn _) (close-connection conn)) checked-out))
      (void))))
