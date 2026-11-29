;;; -*- Gerbil -*-
;;; © vyzo
;;; read-write locks
(import :std/error
        :std/interface
        :gerbil/runtime/control
        :gerbil/runtime/util
        ./mutex-guard)
(export RWLock RWLock?
        (rename: make-RWLock make-rwlock)
        rwlock-readers
        rwlock-read-lock!
        rwlock-read-unlock!
        rwlock-write-lock!
        rwlock-write-unlock!
        with-read-lock
        with-write-lock
        with-read-lock-released
        do-with-read-lock
        do-with-write-lock
        do-with-rwlock)

(cond-expand
 (gerbil-smp
  (extern namespace: #f
    macro-mutex-unlock!
    ##mutex-signal-and-condvar-wait!
    ##condvar-signal-no-reschedule!)))

;; Per-processor cache-line-padded striped SMP RWLock (Linux percpu_rwsem style):
;;   cells layout (each hot slot separated by 16 words = 128 bytes on 64-bit,
;;   matching Apple Silicon L2 & x86_64 adjacent-line prefetch granularity):
;;     cells[0]             : write-state bitmask (bit 0 = writer active,
;;                            bit 1 = writer waiting; mutated ONLY under rw.mx)
;;     cells[16 + s*16]     : signed distributed reader count for stripe s
;;                            (s = 0..nstripes-1, indexed by ##current-processor-id).
;;
;; Readers stay 100% wait-free/lock-free with ZERO shared cache-line writes:
;;   - write-state stays in shared L1 S-state across all cores while no writer waits.
;;   - each core updates only its own 128B-padded stripe via single-instruction
;;     hardware fetch-add/fetch-sub (zero CAS retry loops!).
;;   - green-thread migration between read-lock! and read-unlock! is naturally
;;     supported because sum_{s} stripe[s] is the exact active reader count.
(def (%rwlock-next-pow2 (n : :fixnum))
  => :fixnum
  (let loop ((p 1))
    (if (fx>= p n) p (loop (fxarithmetic-shift-left p 1)))))

(defstruct RWLock ((mx              :- :mutex)
                   (rcv             :- :condvar)
                   (wcv             :- :condvar)
                   (cells           :- :vector)
                   (nstripes        :- :fixnum)
                   (mask            :- :fixnum)
                   (writer          :- :thread)
                   (writers-waiting :- :fixnum)
                   (readers-waiting :- :fixnum))
  final: #t
  constructor: :init!)

(defmethod {:init! RWLock}
  (lambda (self (name 'rwlock) (stripes #f))
    (let* ((mx (make-mutex name))
           (rcv (make-condition-variable name))
           (wcv (make-condition-variable name))
           (nstripes
            (if (and (fixnum? stripes) (fx> stripes 0))
              (min 64 (%rwlock-next-pow2 (:- stripes :fixnum)))
              (let ((p (##current-vm-processor-count)))
                (min 64 (%rwlock-next-pow2 (if (and (fixnum? p) (fx> p 0)) p 1))))))
           (cells (make-vector (fx+ 16 (fxarithmetic-shift-left nstripes 4)) 0)))
      (set! self.mx mx)
      (set! self.rcv rcv)
      (set! self.wcv wcv)
      (set! self.cells cells)
      (set! self.nstripes nstripes)
      (set! self.mask (fx- nstripes 1))
      (set! self.writer #f)
      (set! self.writers-waiting 0)
      (set! self.readers-waiting 0))))

(definline (%rwlock-stripe-slot (mask :- :fixnum))
  (fx+ 16 (fxarithmetic-shift-left (fxand (##current-processor-id) mask) 4)))

;; Sum all per-processor reader stripes using the specified memory order code
;; (1 = acquire, 4 = sequentially-consistent).
;; Declared (not interrupts-enabled) because it is invoked while holding anonymous rw.mx.
(def (%rwlock-sum-stripes (cells :- :vector) (nstripes :- :fixnum) (order-code :- :fixnum))
  => :fixnum
  (declare (not interrupts-enabled))
  (let loop ((s 0) (idx 16) (acc 0))
    (if (##fx< s nstripes)
      (loop (##fx+ s 1)
            (##fx+ idx 16)
            (##fx+ acc (:- (__atomic-fx-load cells idx order-code) :fixnum)))
      acc)))

(def (rwlock-readers (rw : RWLock))
  => :fixnum
  (let ((total (%rwlock-sum-stripes rw.cells rw.nstripes 1)))
    (if (fx> total 0) total 0)))

(def (%rwlock-maybe-wake-writer! (rw :- RWLock))
  (cond-expand
   (gerbil-smp
    (let ((mx rw.mx) (wcv rw.wcv) (cells rw.cells) (nstripes rw.nstripes))
      (with-internal-mutex-uninterruptible! mx
        (let ((wake? (and (##fx> rw.writers-waiting 0)
                          (##fx= (%rwlock-sum-stripes cells nstripes 4) 0))))
          (macro-mutex-unlock! mx)
          (when wake?
            (##condvar-signal-no-reschedule! wcv #f))))))
   (else
    (mutex-lock! rw.mx)
    (when (and (fx> rw.writers-waiting 0)
               (fx= (%rwlock-sum-stripes rw.cells rw.nstripes 4) 0))
      (condition-variable-signal! rw.wcv))
    (mutex-unlock! rw.mx))))

;; Non-interruptible Dekker fast path: prevents an async interrupt between
;; stripe fetch-add (+1) and rollback fetch-sub (-1) from stranding a phantom reader,
;; and atomically stores `flag-val` into `flag-box[0]` when provided.
(def (%rwlock-try-read-fast! (cells :- :vector) (mask :- :fixnum) flag-box flag-val)
  (declare (not interrupts-enabled))
  ;; Relaxed pre-check avoids dirtying stripe while writer is active/waiting;
  ;; formal Dekker synchronization happens on the SeqCst fetch-add + SeqCst load below.
  (if (##fx= (:- (__atomic-fx-load cells 0 0) :fixnum) 0)
    (let ((slot (##fx+ 16 (##fxarithmetic-shift-left (##fxand (##current-processor-id) mask) 4))))
      ;; SeqCst fetch-add + SeqCst load pairs with writer's SeqCst fetch-ior of writer-waiting (2)
      ;; or uncontended writer-active (1).
      (__atomic-fx-fetch-add! cells slot 1 4)
      (if (##fx= (:- (__atomic-fx-load cells 0 4) :fixnum) 0)
        (begin
          (when flag-box (##vector-set! flag-box 0 flag-val))
          0)
        (begin
          ;; A writer became active or waiting concurrently: roll back on the
          ;; exact same stripe atomically without interrupt escape.
          (__atomic-fx-fetch-sub! cells slot 1 4)
          1)))
    2))

(def (%rwlock-read-lock-inner! (rw :- RWLock) held-box)
  (let ((rc (:- (%rwlock-try-read-fast! rw.cells rw.mask held-box #t) :fixnum)))
    (cond
     ((##fx= rc 0) (void))
     ((##fx= rc 1)
      (%rwlock-maybe-wake-writer! rw)
      (%rwlock-read-lock-slow! rw held-box #t))
     (else
      (%rwlock-read-lock-slow! rw held-box #t)))))

(def (rwlock-read-lock! (rw : RWLock))
  (%rwlock-read-lock-inner! rw #f))

(def (%rwlock-read-lock-slow! (rw :- RWLock) flag-box flag-val)
  (let ((cells rw.cells)
        (mask rw.mask)
        (mx rw.mx)
        (rcv rw.rcv)
        (waiting? #f))
    (unwind-protect!
      (let slow-loop ()
        (let ((acquired?
               (cond-expand
                (gerbil-smp
                 (with-internal-mutex-cancellable! mx
                   (if (##fx= (:- (__atomic-fx-load cells 0 1) :fixnum) 0)
                     (let ((slot (%rwlock-stripe-slot mask)))
                       (__atomic-fx-fetch-add! cells slot 1 3)
                       (when flag-box (##vector-set! flag-box 0 flag-val))
                       (when waiting?
                         (set! rw.readers-waiting (##fx- rw.readers-waiting 1))
                         (set! waiting? #f))
                       (macro-mutex-unlock! mx)
                       #t)
                     (begin
                       (unless waiting?
                         (set! rw.readers-waiting (##fx+ rw.readers-waiting 1))
                         (set! waiting? #t))
                       (##mutex-signal-and-condvar-wait! mx rcv #t)
                       #f))))
                (else
                 (mutex-lock! mx)
                 (if (fx= (:- (__atomic-fx-load cells 0 1) :fixnum) 0)
                   (let ((slot (%rwlock-stripe-slot mask)))
                     (__atomic-fx-fetch-add! cells slot 1 3)
                     (when flag-box (vector-set! flag-box 0 flag-val))
                     (when waiting?
                       (set! rw.readers-waiting (fx- rw.readers-waiting 1))
                       (set! waiting? #f))
                     (mutex-unlock! mx)
                     #t)
                   (begin
                     (unless waiting?
                       (set! rw.readers-waiting (fx+ rw.readers-waiting 1))
                       (set! waiting? #t))
                     (mutex-unlock! mx rcv)
                     #f))))))
          (if acquired?
            (void)
            (slow-loop))))
      (when waiting?
        (cond-expand
         (gerbil-smp
          (with-internal-mutex-uninterruptible! mx
            (when waiting?
              (set! waiting? #f)
              (set! rw.readers-waiting (##fx- rw.readers-waiting 1)))
            (macro-mutex-unlock! mx)))
         (else
          (mutex-lock! mx)
          (set! rw.readers-waiting (fx- rw.readers-waiting 1))
          (mutex-unlock! mx)))))))

(def (%rwlock-verify-unbalanced-unlock! (rw :- RWLock) (slot :- :fixnum))
  ;; Rare slow path: only reached when stripe went <= 0 AND lock-free sum < 0.
  ;; Freeze new fast-path readers via bit 1 under rw.mx so SeqCst scan is exact
  ;; even under concurrent cross-processor migrations.
  (let ((cells rw.cells)
        (nstripes rw.nstripes)
        (mx rw.mx)
        (wcv rw.wcv)
        (rcv rw.rcv)
        (unbalanced? #f))
    (cond-expand
     (gerbil-smp
      (with-internal-mutex-uninterruptible! mx
        (let* ((set-bit? (##fx= (##fxand (:- (__atomic-fx-load cells 0 1) :fixnum) 2) 0))
               (_ (when set-bit?
                    (__atomic-fx-fetch-ior! cells 0 2 4)))
               (total (%rwlock-sum-stripes cells nstripes 4))
               (wake-w? #f)
               (wake-r? #f))
          (cond
           ((##fx< total 0)
            (__atomic-fx-fetch-add! cells slot 1 0)
            (set! unbalanced? #t))
           ((and (##fx= total 0) (##fx> rw.writers-waiting 0))
            (set! wake-w? #t)))
          (when (and set-bit? (##fx= rw.writers-waiting 0))
            (__atomic-fx-fetch-and! cells 0 -3 2)
            (when (and (##not rw.writer) (##fx> rw.readers-waiting 0))
              (set! wake-r? #t)))
          (macro-mutex-unlock! mx)
          (when wake-w?
            (##condvar-signal-no-reschedule! wcv #f))
          (when wake-r?
            (##condvar-signal-no-reschedule! rcv #t)))))
     (else
      (mutex-lock! mx)
      (let ((set-bit? (fx= (fxand (:- (__atomic-fx-load cells 0 1) :fixnum) 2) 0)))
        (when set-bit?
          (__atomic-fx-fetch-ior! cells 0 2 4))
        (let ((total (%rwlock-sum-stripes cells nstripes 4)))
          (cond
           ((fx< total 0)
            (__atomic-fx-fetch-add! cells slot 1 0)
            (set! unbalanced? #t))
           ((and (fx= total 0) (fx> rw.writers-waiting 0))
            (condition-variable-signal! wcv))))
        (when (and set-bit? (fx= rw.writers-waiting 0))
          (__atomic-fx-fetch-and! cells 0 -3 2)
          (when (and (not rw.writer) (fx> rw.readers-waiting 0))
            (condition-variable-broadcast! rcv))))
      (mutex-unlock! mx)))
    (when unbalanced?
      (raise-context-error rwlock-read-unlock! "rwlock is not read locked" rw))))

(def (rwlock-read-unlock! (rw : RWLock))
  (let* ((cells rw.cells)
         (slot (%rwlock-stripe-slot rw.mask))
         ;; SeqCst fetch-sub + SeqCst load pairs with writer's SeqCst fetch-ior of writer-waiting (2).
         (prev (:- (__atomic-fx-fetch-sub! cells slot 1 4) :fixnum))
         (ws (:- (__atomic-fx-load cells 0 4) :fixnum)))
    (cond
     ((and (fx= ws 0) (fx>= prev 1))
      ;; Zero-contention fast path: own cache line only, no writer waiting!
      (void))
     ((fx> (fxand ws 2) 0)
      ;; Writer is waiting (or active): check exact sum under rw.mx.
      (let ((unbalanced? #f)
            (mx rw.mx)
            (wcv rw.wcv)
            (nstripes rw.nstripes))
        (cond-expand
         (gerbil-smp
          (with-internal-mutex-uninterruptible! mx
            (let* ((total (%rwlock-sum-stripes cells nstripes 4))
                   (wake-w? #f))
              (cond
               ((##fx< total 0)
                (__atomic-fx-fetch-add! cells slot 1 0)
                (set! unbalanced? #t))
               ((and (##fx= total 0) (##fx> rw.writers-waiting 0))
                (set! wake-w? #t)))
              (macro-mutex-unlock! mx)
              (when wake-w?
                (##condvar-signal-no-reschedule! wcv #f)))))
         (else
          (mutex-lock! mx)
          (let ((total (%rwlock-sum-stripes cells nstripes 4)))
            (cond
             ((fx< total 0)
              (__atomic-fx-fetch-add! cells slot 1 0)
              (set! unbalanced? #t))
             ((and (fx= total 0) (fx> rw.writers-waiting 0))
              (condition-variable-signal! wcv))))
          (mutex-unlock! mx)))
        (when unbalanced?
          (raise-context-error rwlock-read-unlock! "rwlock is not read locked" rw))
        (void)))
     (else
      ;; ws has no waiting writer (ws=0 or ws=1), and prev <= 0 (either migrated
      ;; reader or unbalanced unlock): check lock-free sum before slow freeze.
      (when (fx< (%rwlock-sum-stripes cells rw.nstripes 4) 0)
        (%rwlock-verify-unbalanced-unlock! rw slot))
      (void)))))

(def (%rwlock-write-lock-slow! (rw :- RWLock) held-box)
  (let ((cells rw.cells)
        (nstripes rw.nstripes)
        (mx rw.mx)
        (wcv rw.wcv)
        (rcv rw.rcv)
        (registered? #f))
    (unwind-protect!
      (let loop ()
        (let ((acquired?
               (cond-expand
                (gerbil-smp
                 (with-internal-mutex-cancellable! mx
                   (unless registered?
                     (set! rw.writers-waiting (##fx+ rw.writers-waiting 1))
                     (set! registered? #t)
                     (when (##fx= rw.writers-waiting 1)
                       ;; Publish writer-waiting bit (2) with SeqCst before observing reader stripes.
                       (__atomic-fx-fetch-ior! cells 0 2 4)))
                   (if (and (##not rw.writer)
                            (##fx= (%rwlock-sum-stripes cells nstripes 4) 0))
                     (begin
                       (set! rw.writers-waiting (##fx- rw.writers-waiting 1))
                       (set! registered? #f)
                       ;; Set writer-active (1) BEFORE clearing writer-waiting (2) so bits 0..1
                       ;; are never both 0 during handoff and no reader can sneak in.
                       (__atomic-fx-fetch-ior! cells 0 1 3)
                       (when (##fx= rw.writers-waiting 0)
                         (__atomic-fx-fetch-and! cells 0 -3 2))
                       (set! rw.writer (##current-thread))
                       (when held-box (##vector-set! held-box 0 #t))
                       (macro-mutex-unlock! mx)
                       #t)
                     (begin
                       (##mutex-signal-and-condvar-wait! mx wcv #t)
                       #f))))
                (else
                 (mutex-lock! mx)
                 (unless registered?
                   (set! rw.writers-waiting (fx+ rw.writers-waiting 1))
                   (set! registered? #t)
                   (when (fx= rw.writers-waiting 1)
                     (__atomic-fx-fetch-ior! cells 0 2 4)))
                 (if (and (not rw.writer)
                          (fx= (%rwlock-sum-stripes cells nstripes 4) 0))
                   (begin
                     (set! rw.writers-waiting (fx- rw.writers-waiting 1))
                     (set! registered? #f)
                     (__atomic-fx-fetch-ior! cells 0 1 3)
                     (when (fx= rw.writers-waiting 0)
                       (__atomic-fx-fetch-and! cells 0 -3 2))
                     (set! rw.writer (current-thread))
                     (when held-box (vector-set! held-box 0 #t))
                     (mutex-unlock! mx)
                     #t)
                   (begin
                     (mutex-unlock! mx wcv)
                     #f))))))
          (if acquired?
            (void)
            (loop))))
      (when registered?
        (cond-expand
         (gerbil-smp
          (with-internal-mutex-uninterruptible! mx
            (if registered?
              (begin
                (set! registered? #f)
                (set! rw.writers-waiting (##fx- rw.writers-waiting 1))
                ;; Forward wakeup if another writer is still queued and lock is free,
                ;; otherwise clear writer-waiting bit and broadcast queued readers.
                (let ((wake
                       (cond
                        ((##fx= rw.writers-waiting 0)
                         (__atomic-fx-fetch-and! cells 0 -3 2)
                         (if (and (##not rw.writer) (##fx> rw.readers-waiting 0)) 2 0))
                        ((and (##not rw.writer)
                              (##fx= (%rwlock-sum-stripes cells nstripes 4) 0))
                         1)
                        (else 0))))
                  (macro-mutex-unlock! mx)
                  (cond
                   ((##fx= wake 1) (##condvar-signal-no-reschedule! wcv #f))
                   ((##fx= wake 2) (##condvar-signal-no-reschedule! rcv #t)))))
              (macro-mutex-unlock! mx))))
         (else
          (mutex-lock! mx)
          (set! rw.writers-waiting (fx- rw.writers-waiting 1))
          (cond
           ((fx= rw.writers-waiting 0)
            (__atomic-fx-fetch-and! cells 0 -3 2)
            (when (and (not rw.writer) (fx> rw.readers-waiting 0))
              (condition-variable-broadcast! rcv)))
           ((and (not rw.writer)
                 (fx= (%rwlock-sum-stripes cells nstripes 4) 0))
            (condition-variable-signal! wcv)))
          (mutex-unlock! mx)))))))

(def (%rwlock-write-lock-inner! (rw :- RWLock) held-box)
  ;; Fast path for uncontended write acquisition (single SeqCst RMW, no unwind-protect):
  (let ((cells rw.cells)
        (nstripes rw.nstripes)
        (mx rw.mx)
        (rcv rw.rcv))
    (let ((acquired?
           (cond-expand
            (gerbil-smp
             (with-internal-mutex-cancellable! mx
               (if (and (##not rw.writer) (##fx= rw.writers-waiting 0))
                 (begin
                   (__atomic-fx-fetch-ior! cells 0 1 4)
                   (if (##fx= (%rwlock-sum-stripes cells nstripes 4) 0)
                     (begin
                       (set! rw.writer (##current-thread))
                       (when held-box (##vector-set! held-box 0 #t))
                       (macro-mutex-unlock! mx)
                       #t)
                     (let ((wake-r?
                            (begin
                              (__atomic-fx-fetch-and! cells 0 -2 2)
                              (##fx> rw.readers-waiting 0))))
                       (macro-mutex-unlock! mx)
                       (when wake-r?
                         (##condvar-signal-no-reschedule! rcv #t))
                       #f)))
                 (begin
                   (macro-mutex-unlock! mx)
                   #f))))
            (else
             (mutex-lock! mx)
             (if (and (not rw.writer) (fx= rw.writers-waiting 0))
               (begin
                 (__atomic-fx-fetch-ior! cells 0 1 4)
                 (if (fx= (%rwlock-sum-stripes cells nstripes 4) 0)
                   (begin
                     (set! rw.writer (current-thread))
                     (when held-box (vector-set! held-box 0 #t))
                     (mutex-unlock! mx)
                     #t)
                   (begin
                     (__atomic-fx-fetch-and! cells 0 -2 2)
                     (when (fx> rw.readers-waiting 0)
                       (condition-variable-broadcast! rcv))
                     (mutex-unlock! mx)
                     #f)))
               (begin
                 (mutex-unlock! mx)
                 #f))))))
      (if acquired?
        (void)
        (%rwlock-write-lock-slow! rw held-box)))))

(def (rwlock-write-lock! (rw : RWLock))
  (%rwlock-write-lock-inner! rw #f))

(def (rwlock-write-unlock! (rw : RWLock))
  (cond-expand
   (gerbil-smp
    (let ((mx rw.mx)
          (wcv rw.wcv)
          (rcv rw.rcv)
          (err? #f))
      (with-internal-mutex-uninterruptible! mx
        (if rw.writer
          (let ((wake
                 (begin
                   (set! rw.writer #f)
                   (__atomic-fx-fetch-and! rw.cells 0 -2 2)
                   (cond
                    ((##fx> rw.writers-waiting 0) 1)
                    ((##fx> rw.readers-waiting 0) 2)
                    (else 0)))))
            (macro-mutex-unlock! mx)
            (cond
             ((##fx= wake 1) (##condvar-signal-no-reschedule! wcv #f))
             ((##fx= wake 2) (##condvar-signal-no-reschedule! rcv #t))))
          (begin
            (set! err? #t)
            (macro-mutex-unlock! mx))))
      (when err?
        (raise-context-error rwlock-write-unlock! "rwlock is not write locked" rw))
      (void)))
   (else
    (mutex-lock! rw.mx)
    (unless rw.writer
      (mutex-unlock! rw.mx)
      (raise-context-error rwlock-write-unlock! "rwlock is not write locked" rw))
    (set! rw.writer #f)
    (__atomic-fx-fetch-and! rw.cells 0 -2 2)
    (cond
     ((fx> rw.writers-waiting 0)
      (condition-variable-signal! rw.wcv))
     ((fx> rw.readers-waiting 0)
      (condition-variable-broadcast! rw.rcv)))
    (mutex-unlock! rw.mx))))

;; Pair only completed entry with exit; entry may itself release a read lock.
;; Guard body with SRFI-226 runtime continuation barrier so delimited captures
;; cannot escape or re-enter the critical section without balancing unlock.
;; Standard read/write/inverse-read scopes dispatch directly to atomic flag-box
;; helpers (`with-read-lock`, `with-write-lock`, `with-read-lock-released`) so
;; async `##thread-intr!` cannot leak locks, double-unlock, or corrupt stripes.
(defrules do-with-rwlock (rwlock-read-lock! rwlock-read-unlock! rwlock-write-lock! rwlock-write-unlock!)
  ((_ rw expr rwlock-read-lock! rwlock-read-unlock!)
   (with-read-lock rw (lambda () expr)))
  ((_ rw expr rwlock-write-lock! rwlock-write-unlock!)
   (with-write-lock rw (lambda () expr)))
  ((_ rw expr rwlock-read-unlock! rwlock-read-lock!)
   (with-read-lock-released rw (lambda () expr)))
  ((_ rw expr enter! exit!)
   (let ((__rw rw)
         (handler (current-exception-handler))
         (entered? #f))
     (with-exception-handler
      (lambda (e)
        (with-catch void
          (lambda ()
            (when entered?
              (set! entered? #f)
              (exit! __rw))
            (handler e)))
        ;; if the handler returns here the state is inconsistent -- we need to bail
        (##thread-end-with-uncaught-exception! e))
      (lambda ()
        (enter! __rw)
        (set! entered? #t)
        (let (result (__call-with-runtime-barrier (lambda () expr)))
          (when entered?
            (set! entered? #f)
            (exit! __rw))
          result))))))

(defrules do-with-read-lock ()
  ((_ rw expr)
   (with-read-lock rw (lambda () expr)))
  ((_ rw expr ~ type)
   (and (identifier? #'~)
        (member #'~ '(: :-) free-identifier=?))
   (~ (with-read-lock rw (lambda () expr))
      type)))

(defrules do-with-write-lock ()
  ((_ rw expr)
   (with-write-lock rw (lambda () expr)))
  ((_ rw expr ~ type)
   (and (identifier? #'~)
        (member #'~ '(: :-) free-identifier=?))
   (~ (with-write-lock rw (lambda () expr))
      type)))

;; Atomic non-interruptible check-and-unlock helpers for async-interrupt-safe
;; with-read-lock / with-write-lock (zero window between lock acquisition/release
;; and held-box flag update, and zero interrupt abort during contended wakeup/unlock).
(def (%rwlock-read-unlock-if-held! (rw :- RWLock) held-box)
  (cond-expand
   (gerbil-smp
    (let ((cells rw.cells)
          (mask rw.mask)
          (mx rw.mx)
          (wcv rw.wcv)
          (nstripes rw.nstripes))
      (declare (not interrupts-enabled))
      (when (##vector-ref held-box 0)
        (##vector-set! held-box 0 #f)
        (let* ((slot (##fx+ 16 (##fxarithmetic-shift-left (##fxand (##current-processor-id) mask) 4)))
               (_ (__atomic-fx-fetch-sub! cells slot 1 4))
               (ws (:- (__atomic-fx-load cells 0 4) :fixnum)))
          (when (##fx> (##fxand ws 2) 0)
            (with-internal-mutex-uninterruptible! mx
              (let ((wake-w? (and (##fx= (%rwlock-sum-stripes cells nstripes 4) 0)
                                  (##fx> rw.writers-waiting 0))))
                (macro-mutex-unlock! mx)
                (when wake-w?
                  (##condvar-signal-no-reschedule! wcv #f)))))))))
   (else
    (when (vector-ref held-box 0)
      (vector-set! held-box 0 #f)
      (rwlock-read-unlock! rw)))))

(def (%rwlock-write-unlock-if-held! (rw :- RWLock) held-box)
  (cond-expand
   (gerbil-smp
    (let ((mx rw.mx)
          (wcv rw.wcv)
          (rcv rw.rcv))
      (declare (not interrupts-enabled))
      (when (##vector-ref held-box 0)
        (with-internal-mutex-uninterruptible! mx
          (let ((wake
                 (if (##vector-ref held-box 0)
                   (begin
                     ;; Clear held-box ONLY while holding mx alongside rw.writer = #f
                     ;; so an async interrupt during contended mx wait can never lose unlock.
                     (##vector-set! held-box 0 #f)
                     (if rw.writer
                       (begin
                         (set! rw.writer #f)
                         (__atomic-fx-fetch-and! rw.cells 0 -2 2)
                         (cond
                          ((##fx> rw.writers-waiting 0) 1)
                          ((##fx> rw.readers-waiting 0) 2)
                          (else 0)))
                       0))
                   0)))
            (macro-mutex-unlock! mx)
            (cond
             ((##fx= wake 1) (##condvar-signal-no-reschedule! wcv #f))
             ((##fx= wake 2) (##condvar-signal-no-reschedule! rcv #t))))))))
   (else
    (when (vector-ref held-box 0)
      (vector-set! held-box 0 #f)
      (rwlock-write-unlock! rw)))))

(def (with-read-lock (rw : RWLock) (proc : :procedure))
  (let ((handler (current-exception-handler))
        (held-box (vector #f)))
    (with-exception-handler
     (lambda (e)
       (with-catch void
         (lambda ()
           (%rwlock-read-unlock-if-held! rw held-box)
           (handler e)))
       ;; if the handler returns here the state is inconsistent -- we need to bail
       (##thread-end-with-uncaught-exception! e))
     (lambda ()
       (%rwlock-read-lock-inner! rw held-box)
       (let (result (__call-with-runtime-barrier proc))
         (%rwlock-read-unlock-if-held! rw held-box)
         result)))))

(def (with-write-lock (rw : RWLock) (proc : :procedure))
  (let ((handler (current-exception-handler))
        (held-box (vector #f)))
    (with-exception-handler
     (lambda (e)
       (with-catch void
         (lambda ()
           (%rwlock-write-unlock-if-held! rw held-box)
           (handler e)))
       ;; if the handler returns here the state is inconsistent -- we need to bail
       (##thread-end-with-uncaught-exception! e))
     (lambda ()
       (%rwlock-write-lock-inner! rw held-box)
       (let (result (__call-with-runtime-barrier proc))
         (%rwlock-write-unlock-if-held! rw held-box)
         result)))))

(def (%rwlock-read-release-into! (rw :- RWLock) rel-box)
  (cond-expand
   (gerbil-smp
    (let ((cells rw.cells)
          (mask rw.mask)
          (mx rw.mx)
          (wcv rw.wcv)
          (nstripes rw.nstripes))
      (declare (not interrupts-enabled))
      (##vector-set! rel-box 0 #t)
      (let* ((slot (##fx+ 16 (##fxarithmetic-shift-left (##fxand (##current-processor-id) mask) 4)))
             (_ (__atomic-fx-fetch-sub! cells slot 1 4))
             (ws (:- (__atomic-fx-load cells 0 4) :fixnum)))
        (when (##fx> (##fxand ws 2) 0)
          (with-internal-mutex-uninterruptible! mx
            (let ((wake-w? (and (##fx= (%rwlock-sum-stripes cells nstripes 4) 0)
                                (##fx> rw.writers-waiting 0))))
              (macro-mutex-unlock! mx)
              (when wake-w?
                (##condvar-signal-no-reschedule! wcv #f))))))))
   (else
    (vector-set! rel-box 0 #t)
    (rwlock-read-unlock! rw))))

(def (%rwlock-read-reacquire-slow! (rw :- RWLock) rel-box init-rc reraise?)
  (let ((has-err? #f)
        (err-val #f)
        (need-wake? (##fx= init-rc 1)))
    (let loop ()
      (when (##vector-ref rel-box 0)
        (##continuation-capture
         (lambda (cont)
           (##with-exception-handler
            (lambda (e)
              (declare (not interrupts-enabled))
              (unless has-err?
                (set! has-err? #t)
                (set! err-val e))
              (##continuation-return cont #f))
            (lambda ()
              (when need-wake?
                (set! need-wake? #f)
                (%rwlock-maybe-wake-writer! rw))
              (when (##vector-ref rel-box 0)
                (%rwlock-read-lock-slow! rw rel-box #f))))))
        (when (##vector-ref rel-box 0)
          (loop))))
    (when (and reraise? has-err?)
      (raise err-val))))

(def (%rwlock-read-reacquire-if-released! (rw :- RWLock) rel-box reraise?)
  (cond-expand
   (gerbil-smp
    (let ((fast-state
           (let ()
             (declare (not interrupts-enabled))
             (if (##not (##vector-ref rel-box 0))
               0
               (%rwlock-try-read-fast! rw.cells rw.mask rel-box #f)))))
      (unless (##fx= (:- fast-state :fixnum) 0)
        (%rwlock-read-reacquire-slow! rw rel-box fast-state reraise?))))
   (else
    (when (vector-ref rel-box 0)
      (rwlock-read-lock! rw)
      (vector-set! rel-box 0 #f)))))

;; Async-interrupt-safe inverse read scope (temporarily relinquishes a held read lock
;; while executing `proc`, e.g. blocking on socket I/O so another thread can close the
;; socket, then restores the read lock on both normal return and exception unwind with
;; zero double-unlock or double-reacquire windows).
(def (with-read-lock-released (rw : RWLock) (proc : :procedure))
  (let ((handler (current-exception-handler))
        (rel-box (vector #f)))
    (with-exception-handler
     (lambda (e)
       (with-catch void
         (lambda ()
           (%rwlock-read-reacquire-if-released! rw rel-box #f)
           (handler e)))
       ;; if the handler returns here the state is inconsistent -- we need to bail
       (##thread-end-with-uncaught-exception! e))
     (lambda ()
       (%rwlock-read-release-into! rw rel-box)
       (let (result (__call-with-runtime-barrier proc))
         (%rwlock-read-reacquire-if-released! rw rel-box #t)
         result)))))

;; methods for the Locker interface
(implement Locker RWLock
  (read-lock!    __rwlock-read-lock!)
  (read-unlock!  __rwlock-read-unlock!)
  (write-lock!   __rwlock-write-lock!)
  (write-unlock! __rwlock-write-unlock!))
