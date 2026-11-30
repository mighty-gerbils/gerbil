;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; True-multicore SMP tests for :std/control (SRFI-226, algebraic effects, generators, barriers).

(import :std/test
        :std/error
        :std/iter
        :std/control
        :std/sync/atomic
        :std/sync/spinlock
        :std/sync/rwlock
        :std/sync/channel)
(export control-test)

(define-effect eff-ask)
(define-effect eff-flip)
(define-effect eff-step)

(def control-test
  (test-suite "SRFI-226 control features & algebraic effects (:std/control)"
    (test-case "prompts, abort, reset and shift"
      (def tag (make-continuation-prompt-tag 'my-tag))
      (check (continuation-prompt-tag? tag) => #t)
      (check (continuation-prompt-available? tag) => #f)
      (check
       (call-with-continuation-prompt
        (lambda ()
          (check (continuation-prompt-available? tag) => #t)
          (+ 1 (abort-current-continuation tag 41)))
        tag
        (lambda (v) (+ v 1)))
       => 42)
      (check (reset (+ 10 (shift k (* 2 (k (k 5)))))) => 50)
      (check (reset (+ 1 (shift _ 99))) => 99))

    (test-case "continuation marks and exception-safe cleanup"
      ;; Use non-tail wrappers so all 3 frames are distinct both with and without
      ;; O(1) tail-call mark merging (##tail-call-with-r0).
      (def (id x) x)
      (check
       (with-continuation-mark 'k 1
         (id (with-continuation-mark 'k 2
               (id (with-continuation-mark 'other 'x
                     (let ((ms (current-continuation-marks)))
                       (list (continuation-mark-set? ms)
                             (continuation-mark-set->list ms 'k)
                             (continuation-mark-set-first ms 'k)
                             (call-with-immediate-continuation-mark 'other values #f)
                             (continuation-mark-set->list* ms '(k other) '-))))))))
       => (list #t '(2 1) 2 'x (list '#(- x) '#(2 -) '#(1 -))))
      ;; Exception unwinding must pop marks cleanly
      (check
       (with-continuation-mark 'outer 'ok
         (with-catch (lambda (_) (continuation-mark-set-first (current-continuation-marks) 'inner 'gone))
           (lambda ()
             (with-continuation-mark 'inner 'leaked
               (error "boom")))))
       => 'gone))

    (test-case "continuation barriers protect with-lock, do-with-spin-lock, and with-unwind-protect"
      (def mx (make-mutex 'barrier-mx))
      (def sl (SpinLock))
      ;; Direct barrier blocks composable capture
      (check-exception
       (reset
         (call-with-continuation-barrier
          (lambda ()
            (shift k (k 1)))))
       ContextError?)
      ;; with-lock blocks delimited capture AND unlocks mutex cleanly!
      (check-exception
       (reset
         (with-lock mx
           (lambda ()
             (shift k (k 1)))))
       ContextError?)
      ;; Verify mutex was unlocked cleanly by acquiring immediately
      (check (with-lock mx (lambda () 'unlocked-ok)) => 'unlocked-ok)
      ;; do-with-spin-lock blocks delimited capture AND unlocks SpinLock cleanly!
      (check-exception
       (reset
         (do-with-spin-lock sl
           (shift k (k 1))))
       ContextError?)
      (check (do-with-spin-lock sl 'spin-unlocked-ok) => 'spin-unlocked-ok))

    (test-case "SRFI-226 call/1cc atomic one-shot linearizability across SMP cores"
      (def captured #f)
      (def res
        (reset
          (+ 100
             (call/1cc
              (lambda (k)
                (set! captured k)
                (check (one-shot-continuation? k) => #t)
                (check (one-shot-continuation-consumed? k) => #f)
                (k 23))))))
      (check res => 123)
      (check (one-shot-continuation-consumed? captured) => #t)
      (check-exception (captured 1) ContextError?)
      ;; All-core threads race on the same one-shot composable continuation -> strictly 1 wins!
      ;; Capture raced-k on a clean thread (outside gxtest's dynamic-wind/unwind-protect)
      ;; so any racing core can legally invoke the captured continuation.
      (def nthr (max 4 (##current-vm-processor-count)))
      (def raced-k #f)
      (thread-join!
       (thread-start!
        (make-thread
         (lambda ()
           (reset
             (let ((v (call-with-one-shot-composable-continuation
                       (lambda (k)
                         (set! raced-k k)
                         (abort-current-continuation (default-continuation-prompt-tag) (lambda () 'captured))))))
               (* v 2)))))))
      (def wins (make-atomic-fxbox 0))
      (def fails (make-atomic-fxbox 0))
      (def start (make-atomic-fxbox 0))
      (def threads
        (for/collect (tid (in-range nthr))
          (thread-start!
           (make-thread
            (lambda ()
              (let spin ()
                (when (fx= (atomic-fxbox-ref start (memory-order acquire)) 0)
                  (spin)))
              (with-catch
               (lambda (e)
                 (when (ContextError? e)
                   (atomic-fxbox-fetch-add! fails 1)))
               (lambda ()
                 (let ((r (raced-k (+ tid 1))))
                   (when (fx= r (* (+ tid 1) 2))
                     (atomic-fxbox-fetch-add! wins 1))))))))))
      (atomic-fxbox-set! start 1 (memory-order release))
      (for-each thread-join! threads)
      (check (atomic-fxbox-ref wins) => 1)
      (check (atomic-fxbox-ref fails) => (- nthr 1))
      ;; Promote one-shot to multi-shot
      (def promo-k #f)
      (reset
        (let ((v (call-with-one-shot-composable-continuation
                  (lambda (k)
                    (set! promo-k k)
                    (abort-current-continuation (default-continuation-prompt-tag) (lambda () 'ok))))))
          (+ v 10)))
      (check (promote-one-shot-continuation! promo-k) => #t)
      (check (promo-k 5) => 15)
      (check (promo-k 20) => 30))

    (test-case "algebraic effects: tail fast path, C-runtime rewind, multishot, capabilities, generators"
      ;; Koka tail-resumptive zero-capture fast path
      (check
       (with-handler
         ((tail: (eff-ask) 42))
         (+ (perform eff-ask) (perform eff-ask)))
       => 84)
      ;; Suspending one-shot with C-runtime stack rewind (##continuation-try-rewind-oneshot!)
      (check
       (with-handler
         (((eff-step k x) (resume k (+ x 1)))
          (return: (v) (* v 10)))
         (let loop ((i 0) (acc 0))
           (if (fx= i 500)
             acc
             (loop (fx+ i 1) (perform eff-step acc)))))
       => 5000)
      ;; Multi-shot nondeterminism via resume-multishot
      (check
       (with-handler
         (((eff-flip k)
           (append (resume-multishot k #t)
                   (resume-multishot k #f)))
          (return: (v) (list v)))
         (let ((a (perform eff-flip))
               (b (perform eff-flip)))
           (cons a b)))
       => '((#t . #t) (#t . #f) (#f . #t) (#f . #f)))
      ;; Lexa O(1) lexical capabilities
      (check
       (call-with-tail-capability
        (lambda (x) (* x 3))
        (lambda (cap)
          (check (effect-capability? cap) => #t)
          (+ (perform-cap cap 4) (perform-cap cap 10))))
       => 42)
      ;; Direct-style generator
      (def gen
        (make-generator
         (lambda ()
           (let loop ((i 0))
             (when (fx< i 5)
               (yield (* i i))
               (loop (fx+ i 1)))))))
      (check (list (gen) (gen) (gen) (gen) (gen) (gen))
             => (list 0 1 4 9 16 #!eof)))

    (test-case "Exception unwinding cleanly pops prompts, effect handlers, capabilities & marks (zero TCState leak)"
      (def ptag (make-continuation-prompt-tag 'exn-unwind-tag))
      (def mkey (list 'exn-unwind-mark))
      (def eff-tmp (make-effect 'exn-unwind-eff))
      ;; 1. Exception escaping call-with-continuation-prompt
      (check-exception
       (call-with-continuation-prompt
        (lambda ()
          (with-continuation-mark mkey 'leaked
            (error "prompt-boom")))
        ptag)
       Error?)
      (check (continuation-prompt-available? ptag) => #f)
      (check (continuation-mark-set-first (current-continuation-marks) mkey #f) => #f)
      ;; 2. Exception escaping suspending with-handler
      (check-exception
       (with-handler
         (((eff-tmp k x) (resume k (+ x 1))))
         (with-continuation-mark mkey 'handler-leaked
           (error "handler-boom")))
       Error?)
      ;; Performing eff-tmp now MUST fail as unhandled (not jump into dead escape-k!)
      (check-exception (perform eff-tmp 1) ContextError?)
      (check (continuation-mark-set-first (current-continuation-marks) mkey #f) => #f)
      ;; 3. Exception escaping call-with-suspend-capability
      (def escaped-cap #f)
      (check-exception
       (call-with-suspend-capability
        (lambda (k x) (resume k (+ x 1)))
        (lambda (cap)
          (set! escaped-cap cap)
          (error "cap-boom")))
       Error?)
      (check-exception (perform-cap escaped-cap 1) ContextError?))

    (test-case "Cross-thread EffectContinuation one-shot handoff & RWLock continuation-barrier enforcement"
      ;; 1. Thread A captures one-shot EffectContinuation, hands it over Channel to Thread B,
      ;;    Thread B resumes it safely across OS threads without stack-rewind corruption.
      (def eff-handoff (make-effect 'cross-thread-handoff))
      (def ch (make-channel 4))
      (def result-ch (make-channel 4))
      (def producer
        (spawn/name 'ek-producer
          (lambda ()
            (let ((out
                   (with-handler
                     (((eff-handoff k x)
                       (channel-put ch (cons k x))
                       'suspended-on-a))
                     (let ((v (perform eff-handoff 21)))
                       (channel-put result-ch (* v 2))
                       'resumed-done))))
              out))))
      (def consumer
        (spawn/name 'ek-consumer
          (lambda ()
            (let* ((pair (channel-get ch))
                   (k (car pair))
                   (x (cdr pair)))
              ;; Resume Thread A's continuation on Thread B!
              (resume k (+ x 100))))))
      (check (thread-join! producer 5) => 'suspended-on-a)
      (check (thread-join! consumer 5) => 'resumed-done)
      (check (channel-get result-ch 5) => 242)

      ;; 2. RWLock with-read-lock and with-write-lock enforce SRFI-226 continuation barriers
      (def rw (make-rwlock 'barrier-rw))
      (def btag (make-continuation-prompt-tag 'rw-barrier-tag))
      (check-exception
       (call-with-continuation-prompt
        (lambda ()
          (with-read-lock rw
            (lambda ()
              (call-with-composable-continuation (lambda (k) (k 1)) btag))))
        btag)
       ContextError?)
      (check-exception
       (call-with-continuation-prompt
        (lambda ()
          (with-write-lock rw
            (lambda ()
              (call-with-composable-continuation (lambda (k) (k 1)) btag))))
        btag)
       ContextError?)
      ;; RWLock must remain completely unlocked and usable after both barrier exceptions!
      (check (with-write-lock rw (lambda () 'rw-healthy)) => 'rw-healthy)
      (check (with-read-lock rw (lambda () 'rw-readable)) => 'rw-readable))

    (test-case "SMP inline atomic EffectContinuation: 8-thread racing one-shot resume exact-1-winner + 0/1/2/3-arg perform"
      ;; 1. Verify 0-arg, 1-arg, 2-arg, and 3-arg suspending perform + perform-cap fast paths
      (def e0 (make-effect 'e0))
      (def e1 (make-effect 'e1))
      (def e2 (make-effect 'e2))
      (def e3 (make-effect 'e3))
      (def res
        (with-handler
          (((e0 k) (resume k 'zero))
           ((e1 k a) (resume k (+ a 1)))
           ((e2 k a b) (resume k (+ a b)))
           ((e3 k a b c) (resume k (+ a b c))))
          (list (perform e0)
                (perform e1 10)
                (perform e2 20 30)
                (perform e3 1 2 3))))
      (check res => '(zero 11 50 6))

      ;; 2. 8 concurrent threads race to resume the SAME one-shot EffectContinuation:
      ;;    EXACTLY 1 thread wins via inline __atomic-struct-cas!, all 7 losers get ContextError!
      (def race-eff (make-effect 'race-oneshot))
      (def rounds 20)
      (def total-wins (make-atomic-fxbox 0))
      (def total-losses (make-atomic-fxbox 0))
      (let rloop ((r 0))
        (when (fx< r rounds)
          (let ((k-ch (make-channel 1))
                (done-ch (make-channel 4)))
            ;; Capture on a clean thread outside gxtest's unwind-protect frame!
            (let ((cap-thr
                   (spawn/name 'ek-cap
                     (lambda ()
                       (with-handler
                         (((race-eff k) (channel-put k-ch k) 'captured))
                         (let ((v (perform race-eff)))
                           (channel-put done-ch v)))))))
              (let ((captured-k (channel-get k-ch 5)))
                (thread-join! cap-thr 5)
                (let ((racers
                       (let loop ((i 0) (acc '()))
                         (if (fx= i 8)
                           acc
                           (let ((id i))
                             (loop (fx+ i 1)
                                   (cons
                                    (spawn/name 'ek-race
                                      (lambda ()
                                        (with-catch
                                         (lambda (e)
                                           (if (ContextError? e)
                                             (atomic-fxbox-fetch-add! total-losses 1 (memory-order relaxed))
                                             (raise e)))
                                         (lambda ()
                                           (resume captured-k id)
                                           (atomic-fxbox-fetch-add! total-wins 1 (memory-order relaxed))))))
                                    acc)))))))
                  (for-each thread-join! racers)
                  (let ((winner (channel-get done-ch 5)))
                    (check (and (fixnum? winner) (fx>= winner 0) (fx< winner 8)) => #t))))))
          (rloop (fx+ r 1))))
      (check (atomic-fxbox-ref total-wins (memory-order acquire)) => rounds)
      (check (atomic-fxbox-ref total-losses (memory-order acquire)) => (* rounds 7)))

    (test-case "Fixed-arity & variadic perform/resume/resume-multishot/perform-cap + all-core concurrent rewind stress"
      ;; 1. Multi-value resume (0, 1, 2, 3 values) via def* fixed-arity and variadic paths
      (def eff-mv (make-effect 'mv))
      (check
       (with-handler
         (((eff-mv k mode)
           (case mode
             ((0) (resume k))
             ((1) (resume k 11))
             ((2) (resume k 20 22))
             ((3) (resume k 30 31 32)))))
         (let* ((r0 (call-with-values (lambda () (perform eff-mv 0)) list))
                (r1 (perform eff-mv 1))
                (r2 (call-with-values (lambda () (perform eff-mv 2)) list))
                (r3 (call-with-values (lambda () (perform eff-mv 3)) list)))
           (list r0 r1 r2 r3)))
       => (list '() 11 '(20 22) '(30 31 32)))

      ;; 2. Multi-value resume-multishot (0, 1, 2, 3 values)
      (def eff-msmv (make-effect 'msmv))
      (check
       (with-handler
         (((eff-msmv k)
           (list (resume-multishot k 1 2)
                 (resume-multishot k 10 20)))
          (return: (v) v))
         (let-values (((a b) (perform eff-msmv)))
           (+ a b)))
       => '(3 30))

      ;; 3. 0/1/2/3-arg perform-cap for both tail and suspending capabilities
      (check
       (call-with-tail-capability
        (lambda args (apply + args))
        (lambda (cap)
          (list (perform-cap cap)
                (perform-cap cap 5)
                (perform-cap cap 5 6)
                (perform-cap cap 5 6 7))))
       => '(0 5 11 18))
      (check
       (call-with-suspend-capability
        (lambda (k . args) (resume k (apply + args)))
        (lambda (cap)
          (list (perform-cap cap)
                (perform-cap cap 5)
                (perform-cap cap 5 6)
                (perform-cap cap 5 6 7))))
       => '(0 5 11 18))

      ;; 4. All-core concurrent suspending perform + one-shot rewind resume stress
      (def nthr (max 4 (##current-vm-processor-count)))
      (def iters 400)
      (def eff-inc (make-effect 'par-inc))
      (def threads
        (for/collect (tid (in-range nthr))
          (spawn/name 'ctrl-rewind-stress
            (lambda ()
              (with-handler
                (((eff-inc k x) (resume k (fx+ x 1))))
                (let loop ((i 0) (acc tid))
                  (if (fx= i iters)
                    acc
                    (loop (fx+ i 1) (perform eff-inc acc)))))))))
      (let ((results (map (lambda (t) (thread-join! t 10)) threads)))
        (check results
               => (for/collect (tid (in-range nthr)) (fx+ tid iters)))))

    (test-case "SMP deep-stack cross-section continuation restore + variadic #!rest overflow (zero ABBA deadlock)"
      (def nthr (max 4 (##current-vm-processor-count)))
      (def iters 60)
      (def eff-hop (make-effect 'deep-rest-hop))
      (def (var-sum a b . rest)
        (let loop ((xs rest) (acc (fx+ a b)))
          (if (null? xs) acc (loop (cdr xs) (fx+ acc (car xs))))))
      (def (deep-rest depth i)
        (if (fx= depth 0)
          (let ((v (make-vector 32 i)))
            (fx+ (vector-ref v 0) (var-sum 1 2 3 4 5 6 7 8)))
          (let ((a (fx+ depth 1))
                (b (fx+ depth 2))
                (c (fx+ depth 3))
                (d (fx+ depth 4)))
            (fx+ (deep-rest (fx- depth 1) i)
                 (fxand (fx+ a b c d) 3)))))
      (def (deep-cont depth i)
        (if (fx= depth 0)
          (fx+ (perform eff-hop i) (var-sum 1 2 3 4 5 6))
          (let ((a (fx+ depth 1))
                (b (fx+ depth 2))
                (c (fx+ depth 3))
                (d (fx+ depth 4)))
            (fx+ (deep-cont (fx- depth 1) i)
                 (fxand (fx+ a b c d) 1)))))
      (def resumer
        (spawn/name 'deep-rest-resumer
          (lambda ()
            (let loop ()
              (let ((msg (thread-receive)))
                (when (pair? msg)
                  (let ((k (car msg))
                        (v (cadr msg))
                        (reply-thr (cddr msg)))
                    (thread-send reply-thr (resume k (fx+ v 1)))
                    (loop))))))))
      (def threads
        (for/collect (tid (in-range nthr))
          (spawn/name 'deep-rest-cont-abba
            (lambda ()
              (let ((self (current-thread)))
                (let loop ((i 0) (ok #t))
                  (if (fx< i iters)
                    (let* ((r1 (deep-rest 240 i))
                           (r2 (with-handler
                                 (((eff-hop k v)
                                   (if (fx= (fxand i 3) 0)
                                     (begin
                                       (thread-send resumer (cons k (cons v self)))
                                       (thread-receive))
                                     (fx+ (resume k (fx+ v 1)) 0))))
                                 (deep-cont 200 i))))
                      (when (and (fx= tid 0) (fx= (fxand i 15) 15))
                        (##gc))
                      (loop (fx+ i 1)
                            (and ok (fixnum? r1) (fx>= r1 i)
                                 (fixnum? r2) (fx>= r2 (fx+ i 22)))))
                    ok)))))))
      (let ((results (map (lambda (t) (thread-join! t 15)) threads)))
        (thread-send resumer 'stop)
        (thread-join! resumer 5)
        (check results => (for/collect (_ (in-range nthr)) #t))))

    (test-case "call/1cc pre-CAS validation: barrier or missing prompt never burns live one-shot k"
      ;; 1. Missing target prompt rejects without consuming; later invocation under active prompt succeeds.
      (let ((pt (make-continuation-prompt-tag 'one-shot-precheck-pt))
            (saved #f))
        (call-with-continuation-prompt
         (lambda ()
           (let ((v (call/1cc (lambda (k) (set! saved k) 'cap) pt)))
             (if (eq? v 'cap) 'done (list 'resumed v))))
         pt)
        (check-exception (saved 1) true)
        (check (one-shot-continuation-consumed? saved) => #f)
        (check (call-with-continuation-prompt (lambda () (saved 42)) pt) => '(resumed 42))
        (check (one-shot-continuation-consumed? saved) => #t)
        (check-exception (saved 99) true))

      ;; 2. Prompted call/1cc captured inside barrier: rejected outside barrier without burning,
      ;;    remains promotable & unconsumed.
      (let ((pt (make-continuation-prompt-tag 'one-shot-barrier-pt))
            (saved #f)
            (reentered #f))
        (call-with-continuation-prompt
         (lambda ()
           (call-with-continuation-barrier
            (lambda ()
              (let ((v (call/1cc (lambda (k) (set! saved k) 'cap) pt)))
                (unless (eq? v 'cap) (set! reentered v))))))
         pt)
        (check-exception
         (call-with-continuation-prompt (lambda () (saved 'bad)) pt)
         true)
        (check reentered => #f)
        (check (one-shot-continuation-consumed? saved) => #f)
        (check (promote-one-shot-continuation! saved) => #t))

      ;; 3. Unprompted call/1cc captured inside barrier: rejected outside barrier without burning.
      (let ((saved #f))
        (call-with-continuation-barrier
         (lambda ()
           (call/1cc (lambda (k) (set! saved k) 'cap))))
        (check-exception (saved 'bad) true)
        (check (one-shot-continuation-consumed? saved) => #f)
        (check (promote-one-shot-continuation! saved) => #t)))

    (test-case "tail-resumptive handler dynamic scope isolation and same-effect delegation"
      ;; 1. Outer tail: handler performing e2 MUST reach outer e2 handler, never hijacked by inner e2.
      (let ((e1 (make-effect 'tail-scope-e1))
            (e2 (make-effect 'tail-scope-e2)))
        (check
         (with-handler ((tail: (e2 x) (list 'outer-e2 x)))
           (with-handler ((tail: (e1 x) (perform e2 x)))
             (with-handler ((tail: (e2 x) (list 'inner-e2 x)))
               (list (perform e1 99) (perform e2 7)))))
         => '((outer-e2 99) (inner-e2 7))))

      ;; 2. Same-effect tail: handler delegating (perform e1 ...) reaches enclosing handler cleanly.
      (let ((e1 (make-effect 'tail-delegate-e1)))
        (check
         (with-handler ((tail: (e1 x) (list 'outer-e1 x)))
           (with-handler ((tail: (e1 x) (list 'inner-e1 (perform e1 (fx+ x 1)))))
             (perform e1 10)))
         => '(inner-e1 (outer-e1 11))))

      ;; 3. Exception raised inside outer tail: handler restores inner handlers cleanly.
      (let ((e1 (make-effect 'tail-exc-e1))
            (e2 (make-effect 'tail-exc-e2)))
        (check
         (with-handler ((tail: (e1 x) (raise 'tail-boom)))
           (with-handler ((tail: (e2 x) (list 'inner-alive x)))
             (let ((caught (with-catch (lambda (e) e) (lambda () (perform e1 1)))))
               (list caught (perform e2 5)))))
         => '(tail-boom (inner-alive 5))))

      ;; 4. Outer suspending effect triggered inside tail: handler splices paused prefix on resume.
      (let ((e-susp (make-effect 'tail-outer-susp))
            (e1 (make-effect 'tail-mid-e1))
            (e2 (make-effect 'tail-inner-e2)))
        (check
         (with-handler (((e-susp k x) (resume k (fx* x 10))))
           (with-handler ((tail: (e1 x) (fx+ (perform e-susp x) 1)))
             (with-handler ((tail: (e2 x) (list 'inner-ok x)))
               (let ((v (perform e1 4)))
                 (list v (perform e2 v))))))
         => '(41 (inner-ok 41)))))

    (test-case "native continuation-barrier linearity, call-in-continuation & resume-with-exception"
      ;; 1. Composable replay inside nested continuation barriers leaks 0 barriers and never poisons outer capture.
      (let ((pt-out (make-continuation-prompt-tag 'gb-bar-out))
            (pt-in  (make-continuation-prompt-tag 'gb-bar-in))
            (saved #f))
        (call-with-continuation-prompt
         (lambda () (fx+ 1 (call-with-composable-continuation (lambda (k) (set! saved k) 0) pt-in)))
         pt-in)
        (check
         (call-with-continuation-prompt
          (lambda ()
            (call-with-continuation-barrier
             (lambda ()
               (call-with-continuation-barrier
                (lambda () (fx+ (saved 10) (saved 20))))))
            (call-with-composable-continuation (lambda (k) (k 77)) pt-out))
          pt-out)
         => 77))

      ;; 2. call-in-continuation on composable & one-shot continuations (with pre-CAS rejection).
      (let ((pt (make-continuation-prompt-tag 'gb-cic-comp))
            (saved #f))
        (call-with-continuation-prompt
         (lambda ()
           (with-catch
            (lambda (e) (list 'caught-in-k e))
            (lambda ()
              (fx+ 10 (call-with-composable-continuation (lambda (k) (set! saved k) 0) pt)))))
         pt)
        (check (call-in-continuation saved (lambda () 32)) => 42)
        (check (call-in-continuation saved (lambda () (raise 'cic-err))) => '(caught-in-k cic-err)))

      (let ((pt (make-continuation-prompt-tag 'gb-cic-1cc))
            (saved #f))
        (call-with-continuation-prompt
         (lambda ()
           (let ((v (call/1cc (lambda (k) (set! saved k) 'cap) pt)))
             (if (eq? v 'cap) 'init (list 'got v))))
         pt)
        (check-exception (call-in-continuation saved (lambda () 1)) true)
        (check (one-shot-continuation-consumed? saved) => #f)
        (check (call-with-continuation-prompt
                (lambda () (call-in-continuation saved (lambda () 88)))
                pt)
               => '(got 88))
        (check (one-shot-continuation-consumed? saved) => #t))

      ;; 3. resume-with-exception & resume-with-thunk on one-shot & promoted multi-shot effect continuations.
      (let ((e1 (make-effect 'gb-rwe-1))
            (e2 (make-effect 'gb-rwe-ms))
            (k-ms #f))
        (check
         (with-handler (((e1 k v) (resume-with-exception k (list 'err v))))
           (with-catch
            (lambda (e) (list 'recovered e))
            (lambda () (perform e1 9))))
         => '(recovered (err 9)))
        (with-handler (((e2 k v) (set! k-ms k) 'susp))
          (with-catch
           (lambda (e) (list 'ms-caught e))
           (lambda () (fx+ 100 (perform e2 0)))))
        (check (resume-multishot k-ms 23) => 123)
        (check (resume-with-exception k-ms 'boom) => '(ms-caught boom))
        (check (resume-with-thunk k-ms (lambda () 55)) => 155)))

    (test-case "modal tail capability region confinement: deactivation, scope isolation & cross-thread rejection"
      ;; 1. Leaked tail capability is deactivated after normal exit and after escaping exception.
      (let ((leaked #f) (leaked-exc #f))
        (check (call-with-tail-capability (lambda (x) (fx+ x 1))
                                          (lambda (c) (set! leaked c) (perform-cap c 41)))
               => 42)
        (check-exception (perform-cap leaked 99) true)
        (check (with-catch (lambda (e) e)
                           (lambda ()
                             (call-with-tail-capability (lambda (x) x)
                                                        (lambda (c) (set! leaked-exc c) (raise 'cap-boom)))))
               => 'cap-boom)
        (check-exception (perform-cap leaked-exc 1) true))

      ;; 2. Creation-site dynamic handler scope isolation for tail capabilities.
      (let ((e-outer (make-effect 'gb-cap-outer)))
        (check
         (with-handler ((tail: (e-outer) 'outer-val))
           (call-with-tail-capability
            (lambda () (perform e-outer))
            (lambda (cap)
              (with-handler ((tail: (e-outer) 'inner-val))
                (list (perform-cap cap) (perform e-outer))))))
         => '(outer-val inner-val)))

      ;; 3. Cross-thread invocation of an active tail capability is strictly rejected.
      (let ((b-res #f))
        (call-with-tail-capability
         (lambda (x) (list 'bad-cross x))
         (lambda (cap)
           (let ((tb (spawn (lambda ()
                              (set! b-res
                                (with-catch (lambda (e) 'rejected-ok)
                                            (lambda () (perform-cap cap 42))))))))
             (thread-join! tb 5))))
        (check b-res => 'rejected-ok)))

    (test-case "parallel control-context propagation: tail handlers & marks across spawned threads"
      (let ((e-cfg (make-effect 'gb-par-cfg))
            (e-susp (make-effect 'gb-par-susp))
            (child-res #f)
            (post-clean #f))
        (with-handler ((tail: (e-cfg x) (fx+ x 10)))
          (with-handler (((e-susp k v) (resume k v)))
            (with-continuation-mark 'gb-par-mk 'trace-42
              (let* ((pctx (capture-parallel-control-context))
                     (t (spawn
                         (lambda ()
                           (set! child-res
                             (call-with-parallel-control-context
                              pctx
                              (lambda ()
                                (list (perform e-cfg 5)
                                      (continuation-mark-set-first (current-continuation-marks) 'gb-par-mk #f)
                                      (with-catch (lambda (_) 'susp-rejected)
                                                  (lambda () (perform e-susp 1)))))))
                           (set! post-clean
                             (list (continuation-mark-set-first (current-continuation-marks) 'gb-par-mk #f)
                                   (with-catch (lambda (_) 'unhandled-ok)
                                               (lambda () (perform e-cfg 1)))))))))
                (thread-join! t 5)))))
        (check child-res => '(15 trace-42 susp-rejected))
        (check post-clean => '(#f unhandled-ok))))

    (test-case "scope-matched tail-perform elision: intervening catcher, dynamic-wind & continuable exceptions"
      (let ((e-elide (make-effect 'gb-elide-e)))
        ;; 1. Direct elided tail perform loop + continuable outer exception
        (check
         (with-exception-handler
          (lambda (exc)
            (if (with-catch (lambda (_) #t) (lambda () (perform e-elide 0) #f))
              100
              -999))
          (lambda ()
            (with-handler ((tail: (e-elide x)
                             (if (fx= x 0) (raise 'gb-cont-sig) (fx+ x 1))))
              (let ((a (perform e-elide 0)))
                (perform e-elide a)))))
         => 101)

        ;; 2. Intervening catcher inside with-handler disables elision and sees e-elide active
        (check
         (with-handler ((tail: (e-elide x)
                          (if (fx= x 0) (raise 'gb-catch-boom) (fx+ x 2))))
           (with-catch
            (lambda (_) (perform e-elide 40))
            (lambda () (perform e-elide 0))))
         => 42)

        ;; 3. Intervening dynamic-wind disables elision and sees e-elide active in after-thunk
        (let ((after-val #f))
          (check
           (with-catch
            (lambda (e) e)
            (lambda ()
              (with-handler ((tail: (e-elide x)
                               (if (fx= x 0) (raise 'gb-dw-boom) (fx+ x 5))))
                (dynamic-wind
                  void
                  (lambda () (perform e-elide 0))
                  (lambda () (set! after-val (perform e-elide 10)))))))
           => 'gb-dw-boom)
          (check after-val => 15))))

    (test-case "transactional prompt, mark & barrier unwinding across inner dynamic-wind + spawn/control"
      (let ((pt-out (make-continuation-prompt-tag 'gb-tx-pt-out))
            (pt (make-continuation-prompt-tag 'gb-tx-pt))
            (after-obs #f))
        ;; 1. Inner dynamic-wind after-thunk sees enclosing prompt, mark & barrier intact,
        ;;    and outer catcher observes zero leaked prompt, mark, or barrier!
        (check
         (call-with-continuation-prompt
          (lambda ()
            (with-catch
             (lambda (e)
               (list e
                     (continuation-prompt-available? pt)
                     (continuation-mark-set-first (current-continuation-marks) 'gb-tx-mk #f)
                     (call-with-composable-continuation (lambda (k) 'no-leaked-barrier) pt-out)))
             (lambda ()
               (call-with-continuation-prompt
                (lambda ()
                  (with-continuation-mark 'gb-tx-mk 'mk-live
                    (call-with-continuation-barrier
                     (lambda ()
                       (dynamic-wind
                         void
                         (lambda () (raise 'tx-boom))
                         (lambda ()
                           (set! after-obs
                             (list (continuation-prompt-available? pt)
                                   (continuation-mark-set-first (current-continuation-marks pt) 'gb-tx-mk #f)
                                   (with-catch (lambda (_) 'barrier-enforced)
                                               (lambda () (call-with-composable-continuation (lambda (k) (k 0)) pt)))))))))))
                pt))))
          pt-out)
         => '(tx-boom #f #f no-leaked-barrier))
        (check after-obs => '(#t mk-live barrier-enforced)))

      ;; 2. abort-current-continuation recovery inside inner dynamic-wind after-thunk succeeds!
      (let ((pt (make-continuation-prompt-tag 'gb-tx-abort)))
        (check
         (with-catch
          (lambda (e) (list 'escaped e))
          (lambda ()
            (call-with-continuation-prompt
             (lambda ()
               (dynamic-wind
                 void
                 (lambda () (raise 'orig-err))
                 (lambda () (abort-current-continuation pt 'recovered-in-after))))
             pt
             (lambda (v) v))))
         => 'recovered-in-after))

      ;; 3. spawn/control propagates tail: handlers & marks automatically into spawned threads.
      (let ((e-cfg (make-effect 'gb-spawn-cfg))
            (res #f))
        (with-handler ((tail: (e-cfg x) (fx+ x 100)))
          (with-continuation-mark 'gb-spawn-mk 'tr-88
            (let ((t (spawn/control
                      (lambda (a)
                        (set! res
                          (list (perform e-cfg a)
                                (continuation-mark-set-first (current-continuation-marks) 'gb-spawn-mk #f))))
                      23)))
              (thread-join! t 5))))
        (check res => '(123 tr-88)))

      ;; 4. Direct ##with-exception-handler scope-matched tail: elision & transactional
      ;;    call-with-tail-capability unwinding across inner dynamic-wind after-thunk.
      (let ((e-fast (make-effect 'gb-fast-tail))
            (cap-after-obs #f)
            (cap-outer-obs #f))
        (check
         (with-handler ((tail: (e-fast x) (fx+ x 1)))
           (let loop ((i 0) (acc 0))
             (if (fx< i 1000)
               (loop (fx+ i 1) (perform e-fast acc))
               acc)))
         => 1000)
        ;; Inside inner with-catch, fallback restores handlers cleanly if tail: raises.
        (check
         (with-handler ((tail: (e-fast x) (if (fx= x 0) (raise 'tail-err) (fx+ x 10))))
           (list
            (with-catch (lambda (e) (list 'caught e (perform e-fast 5)))
                        (lambda () (perform e-fast 0)))
            (perform e-fast 7)))
         => '((caught tail-err 15) 17))
        ;; Transactional call-with-tail-capability: live during inner after-thunk, revoked at outer catcher.
        (let ((escaped-cap #f))
          (check
           (with-catch
            (lambda (e)
              (set! cap-outer-obs
                (with-catch (lambda (_) 'revoked)
                            (lambda () (perform-cap escaped-cap 1))))
              e)
            (lambda ()
              (call-with-tail-capability
               (lambda (x) (fx* x 3))
               (lambda (cap)
                 (set! escaped-cap cap)
                 (dynamic-wind
                   void
                   (lambda () (raise 'cap-boom))
                   (lambda () (set! cap-after-obs (perform-cap cap 7))))))))
           => 'cap-boom)
          (check cap-after-obs => 21)
          (check cap-outer-obs => 'revoked)))

    (test-case "SRFI-226 & one-shot continuation API parity, marks slicing, and delimited parameterization"
      ;; 1. Opaque identity for prompt tags and mark keys
      (def t1 (make-continuation-prompt-tag 'same))
      (def t2 (make-continuation-prompt-tag 'same))
      (check (equal? t1 t2) => #f)
      (check (equal? t1 t1) => #t)
      (def k1 (make-continuation-mark-key 'same))
      (def k2 (make-continuation-mark-key 'same))
      (check (continuation-mark-key? k1) => #t)
      (check (continuation-mark-key? 'same) => #f)
      (check (equal? k1 k2) => #f)
      (check (equal? k1 k1) => #t)

      ;; 2. #f default prompt handler, reset-at/shift-at, unwind-protect
      (check
       (call-with-continuation-prompt
        (lambda () (abort-current-continuation t1 (lambda () 'default-handled)))
        t1
        #f)
       => 'default-handled)
      (check
       (reset-at t1 (+ 10 (shift-at t1 k (* 2 (k (k 5))))))
       => 50)
      (let ((cleaned #f))
        (check (unwind-protect (+ 20 22) (set! cleaned #t)) => 42)
        (check cleaned => #t)
        (set! cleaned #f)
        (check-exception
         (reset-at t1
           (unwind-protect
            (call-with-composable-continuation (lambda (k) (k 1)) t1)
            (set! cleaned #t)))
         ContextError?)
        (check cleaned => #t))

      ;; 3. Predicates, one-shot states, ConsumedContinuationError, call-in/return-to
      (let ((comp-k #f)
            (os-comp #f)
            (os-noncomp #f))
        (call-with-continuation-prompt
         (lambda ()
           (with-continuation-mark k1 'captured-mark
             (begin
               (call-with-composable-continuation (lambda (k) (set! comp-k k) 0) t1)
               (+ 1 (call-with-one-shot-composable-continuation (lambda (k) (set! os-comp k) 0) t1)))))
         t1)
        (call-with-continuation-prompt
         (lambda ()
           (call-with-one-shot-non-composable-continuation
            (lambda (k) (set! os-noncomp k) 'init)
            t1))
         t1)
        (check (continuation? comp-k) => #t)
        (check (non-composable-continuation? comp-k) => #f)
        (check (continuation? os-comp) => #t)
        (check (one-shot-composable-continuation? os-comp) => #t)
        (check (one-shot-non-composable-continuation? os-comp) => #f)
        (check (one-shot-continuation-state os-comp) => 'live)
        (check (one-shot-continuation-promoted? os-comp) => #f)
        (check (one-shot-continuation-state 42) => #f)
        (check (continuation? os-noncomp) => #t)
        (check (non-composable-continuation? os-noncomp) => #t)
        (check (one-shot-non-composable-continuation? os-noncomp) => #t)
        (check (continuation-prompt-available? t1 os-noncomp) => #t)
        (check (continuation-prompt-available? t2 os-noncomp) => #f)
        ;; Captured mark inspection before and after consumption
        (check (continuation-mark-set-first (continuation-marks os-comp t1) k1 #f) => 'captured-mark)
        ;; call-in-continuation with extra arguments; call-in/return-to enforce non-composable
        (check (call-in-continuation comp-k + 10 20 12) => 43)
        (check-exception (call-in os-comp + 1 2) ContractViolation?)
        (check-exception (return-to os-comp 1) ContractViolation?)
        ;; Rejected call-in / return-to on composable one-shot never consumes it
        (check (one-shot-continuation-state os-comp) => 'live)
        (check (call-in-continuation os-comp (lambda (a b) (+ a b)) 10 31) => 42)
        (check (one-shot-continuation-state os-comp) => 'consumed)
        (check (continuation-mark-set-first (continuation-marks os-comp t1) k1 'empty) => 'empty)
        ;; ConsumedContinuationError is both consumed-continuation-error? and ContextError?
        (let ((caught #f))
          (with-catch
           (lambda (e) (set! caught e))
           (lambda () (os-comp 1)))
          (check (consumed-continuation-error? caught) => #t)
          (check (ContextError? caught) => #t)
          (check (string? (consumed-continuation-error-message caught)) => #t)
          (check (eq? (consumed-continuation-error-continuation caught) os-comp) => #t))
        ;; call-in and return-to on non-composable one-shot under active prompt
        (let ((os-nc2 #f))
          (call-with-continuation-prompt
           (lambda ()
             (call-with-one-shot-non-composable-continuation
              (lambda (k) (set! os-nc2 k) 'init)
              t1))
           t1)
          (check
           (call-with-continuation-prompt
            (lambda () (call-in os-nc2 (lambda (a b) (+ a b)) 19 23))
            t1)
           => 42)
          (check (one-shot-continuation-state os-nc2) => 'consumed))
        (check
         (call-with-continuation-prompt
          (lambda () (return-to os-noncomp 'returned-ok))
          t1)
         => 'returned-ok)
        (check (one-shot-continuation-state os-noncomp) => 'consumed)
        (check (continuation-prompt-available? t1 os-noncomp) => #f))

      ;; 4. with-continuation-marks, nested prompt-tag slicing, and iterator
      (let ((outer-t (make-continuation-prompt-tag 'outer-m))
            (inner-t (make-continuation-prompt-tag 'inner-m)))
        (call-with-continuation-prompt
         (lambda ()
           (with-continuation-marks ((k1 'outer-1) (k2 'outer-2))
             (call-with-continuation-prompt
              (lambda ()
                (with-continuation-marks ((k1 'inner-1) (k2 'inner-2))
                  (let* ((ms (current-continuation-marks outer-t))
                         (all-k1 (continuation-mark-set->list ms k1 outer-t))
                         (sliced-k1 (continuation-mark-set->list ms k1 inner-t))
                         (iter (continuation-mark-set->iterator ms (list k1 k2) '- outer-t)))
                    (let-values (((v1 it1) (iter)))
                      (let-values (((v2 it2) (it1)))
                        (let-values (((v3 _) (it2)))
                          (check all-k1 => '(inner-1 outer-1))
                          (check sliced-k1 => '(inner-1))
                          (check v1 => '#(inner-1 inner-2))
                          (check v2 => '#(outer-1 outer-2))
                          (check v3 => #f)))))))
              inner-t)))
         outer-t))

      ;; 5. Delimited parameterization isolation (composable, non-composable, one-shot, and effects)
      (let ((p-outer (make-parameter 'init-outer))
            (p-inner (make-parameter 'init-inner))
            (pt (make-continuation-prompt-tag 'param-pt))
            (k-comp #f)
            (k-nc #f)
            (k-os #f))
        (parameterize ((p-outer 'cap-outer))
          (call-with-continuation-prompt
           (lambda ()
             (parameterize ((p-inner 'cap-inner))
               (let ((x (call-with-composable-continuation
                         (lambda (k) (set! k-comp k) 'cap)
                         pt)))
                 (list x (p-outer) (p-inner)))))
           pt)
          (call-with-continuation-prompt
           (lambda ()
             (parameterize ((p-inner 'cap-inner))
               (let ((x (call-with-non-composable-continuation
                         (lambda (k) (set! k-nc k) 'cap)
                         pt)))
                 (list x (p-outer) (p-inner)))))
           pt)
          (call-with-continuation-prompt
           (lambda ()
             (parameterize ((p-inner 'cap-inner))
               (let ((x (call-with-one-shot-composable-continuation
                         (lambda (k) (set! k-os k) 'cap)
                         pt)))
                 (list x (p-outer) (p-inner)))))
           pt))
        (check
         (parameterize ((p-outer 'invoke-outer))
           (list (k-comp 'a)
                 (k-os 'b)
                 (call-with-continuation-prompt (lambda () (k-nc 'c)) pt)))
         => '((a invoke-outer cap-inner)
              (b invoke-outer cap-inner)
              (c invoke-outer cap-inner)))
        ;; Algebraic effect resume observes outer parameterize at resume site
        (let ((e-param (make-effect 'e-param))
              (saved-ek #f))
          (parameterize ((p-outer 'cap-eff-outer))
            (with-handler (((e-param k) (set! saved-ek k) 'susp))
              (parameterize ((p-inner 'cap-eff-inner))
                (let ((v (perform e-param)))
                  (list v (p-outer) (p-inner))))))
          (check
           (parameterize ((p-outer 'resume-eff-outer))
             (resume saved-ek 'ok))
           => '(ok resume-eff-outer cap-eff-inner))))))))
