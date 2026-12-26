;;; The module for sync.mjs and sync-bench.mjs: js-sync of :std/js, a synchronous call from
;;; JavaScript into Gerbil. The sync-* exports are functions of JavaScript that return the
;;; value; the others are procedures of Gerbil, which return a promise.
(import :std/js :std/iter)
(export guarded? sync-add sync-shout sync-words sync-vector sync-fail sync-raise
        sync-raise-js sync-rethrow async-fail async-raise async-raise-js async-rethrow
        exception-message
        sync-js sync-nested sync-nested-param sync-param sync-param-inner call-with-p
        sync-sleep sync-lock sync-join sync-await sync-wind-fail sync-wind-sleep wound-count
        async-add async-sleep-add async-thread-sum async-promise call-js
        sync-arg-js sync-arg-js-call sync-arg-same sync-proc-arg sync-show
        async-arg-js async-arg-same sync-fire fired
        start-others stop-others ticks
        add sync-noop sync-call-loop scheme-call-loop)

;; whether the runtime lets js-sync see a thread switch (the setter of
;; RTS.names._thread_save2, see gambit/gambit-scheme/names.sh)
(def (guarded?)
  (##inline-host-expression
   "@host2scm@(Object.getOwnPropertyDescriptor(RTS.names, '_thread_save2')?.set !== undefined)"))

;; values
(def sync-add (js-sync (lambda (a b) (+ a b))))
(def sync-shout (js-sync (lambda (s) (string-append (string-upcase s) "!"))))
(def sync-words (js-sync (lambda (s) (string-split s #\space))))
(def sync-vector (js-sync (lambda (n) (make-vector n n))))
(def sync-js (js-sync (lambda (x) (list (js "@1@ * 2" x) (js-call (js-global 'Math) "max" 1 x)))))

;; errors
(def sync-fail (js-sync (lambda (x) (error "sync-fail: bad thing" x))))
(def sync-raise (js-sync (lambda (x) (raise x))))
(def sync-raise-js (js-sync (lambda (message) (raise (js-new 'Error message)))))
;; f is a function of JavaScript that throws
(def sync-rethrow (js-sync (lambda (f) (with-catch (lambda (e) (raise e)) f))))
(def (async-fail x) (error "async-fail: bad thing" x))
(def (async-raise x) (raise x))
(def (async-raise-js message) (raise (js-new 'Error message)))
(def (async-rethrow f) (with-catch (lambda (e) (raise e)) f))
;; the property scheme of an Error is the exception
(def (exception-message e) (error-message e))

;; Scheme -> JavaScript -> Scheme: f is a function of JavaScript, which may call back
(def sync-nested
  (js-sync (lambda (f x)
             (let* ((before (* 2 x)) (y (f x)))
               (list y before (* 2 x))))))

;; parameters
(def p (make-parameter 'top))
(def sync-param (js-sync (lambda () (p))))
(def sync-param-inner (js-sync (lambda () (list (parameterize ((p 'inner)) (p)) (p)))))
(def sync-nested-param
  (js-sync (lambda (f) (parameterize ((p 'outer)) (let (y (f)) (list y (p)))))))
(def (call-with-p value f) (parameterize ((p value)) (f)))

;; a function of JavaScript as an argument, handed back to JavaScript, where it is itself
(def sync-arg-js (js-sync (lambda (f x) (+ 1 (js "@1@(@2@)" f x)))))
(def sync-arg-js-call (js-sync (lambda (f x) (+ 1 (js-call f "call" #f x)))))
(def sync-arg-same (js-sync (lambda (f) f)))
(def (async-arg-js f x) (+ 1 (js "@1@(@2@)" f x)))
(def (async-arg-same f) f)
;; JavaScript that uses the value of a procedure it gets needs a js-sync one
(def sync-proc-arg (js-sync (lambda (f x) (f (js-sync (lambda (y) (* y 10))) x))))
;; how a value of JavaScript looks in Gerbil
(def sync-show (js-sync (lambda (x) (object->string x))))

;; JavaScript that calls a procedure during a synchronous call queues the call
(def fire-sum 0)
(def (fired) fire-sum)
(def sync-fire
  (js-sync (lambda ()
             (js! "[1, 2, 3].forEach(@1@)" (lambda (x . _) (set! fire-sum (+ fire-sum x))))
             'fired)))

;; blocking, which a synchronous call can't do
(def mx (make-mutex 'held))
(def holder #f)
(def sleeper #f)
(def ticker #f)
(def tick-count 0)
(def (start-others)
  (set! holder (spawn (lambda () (mutex-lock! mx) (thread-receive) (mutex-unlock! mx) 'holder)))
  (set! sleeper (spawn (lambda () (thread-receive) 'sleeper)))
  (set! ticker (spawn (lambda () (let lp () (thread-sleep! 0.005) (set! tick-count (+ tick-count 1)) (lp)))))
  (thread-sleep! 0.02)
  (eq? (mutex-state mx) holder))
(def (ticks) tick-count)
(def (stop-others)
  (thread-send holder 'stop)
  (thread-send sleeper 'stop)
  (thread-terminate! ticker)
  (list (thread-join! holder) (thread-join! sleeper)))
(def sync-sleep (js-sync (lambda (x) (thread-sleep! 0.01) (+ x 1))))
(def sync-lock (js-sync (lambda () (mutex-lock! mx) (mutex-unlock! mx) 'locked)))
(def sync-join (js-sync (lambda () (thread-join! sleeper))))
(def sync-await (js-sync (lambda () (js "new Promise((resolve) => setTimeout(() => resolve(1), 1))"))))

;; dynamic-wind
(def wound 0)
(def (wound-count) wound)
(def (wind thunk) (dynamic-wind void thunk (lambda () (set! wound (+ wound 1)))))
(def sync-wind-fail (js-sync (lambda () (wind (lambda () (error "wind fail"))))))
(def sync-wind-sleep (js-sync (lambda () (wind (lambda () (thread-sleep! 0.01))))))

;; asynchronous calls
(def (async-add a b) (+ a b))
(def (async-sleep-add a b) (thread-sleep! 0.01) (+ a b))
(def (async-thread-sum n)
  (let (threads (for/collect (i (in-range n)) (spawn (lambda () (thread-sleep! 0.005) i))))
    (apply + (map thread-join! threads))))
(def (async-promise x)
  (+ 1 (js "new Promise((resolve) => setTimeout(() => resolve(@1@), 5))" x)))
;; in a thread of Gerbil: calls the JavaScript function f
(def (call-js f . args) (list (apply f args) 'after))

;; for the benchmark
(def (add a b) (+ a b))
(def sync-noop (js-sync (lambda () #f)))
;; a call of a procedure in a mutable binding, which isn't inlined
(def add-fn (lambda (a b) (+ a b)))
(set! add-fn add-fn)
(def (scheme-call-loop n)
  (let lp ((i 0) (s 0))
    (if (< i n) (lp (+ i 1) (add-fn s 1)) s)))
(def sync-call-loop (js-sync scheme-call-loop))
