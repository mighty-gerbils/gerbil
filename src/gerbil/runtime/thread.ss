;;; -*- Gerbil -*-
;;; © vyzo
;;; Gerbil thread primitives
prelude: "../core"
package: gerbil/runtime
namespace: #f

(import "gambit" "util" "control" "error" "hash")
(export #t)

;; the system thread group
(def __system_thread-group
   (make-thread-group 'system))

(def (system-thread-group) => :thread-group
  __system_thread-group)

(def (make-system-thread (thunk : :procedure) (name : :symbol)) => :thread
  (make-thread (cut thread-main thunk) name (system-thread-group)))

(def (system-thread! (thunk : :procedure) (name : :symbol)) => :thread
  (thread-start! (make-system-thread thunk name)))

(def (system-actor! (thunk : :procedure) (name : :symbol)) => :thread
  (spawn-actor thunk [] name (system-thread-group)))

;; spawn an actor thread apply f to args
(def (spawn (f : :procedure) . args)
  => :thread
  (spawn-actor f args '#!void #f))

;; spawn a named actor thread
(def (spawn/name name (f : :procedure) . args)
  => :thread
  (spawn-actor f args name #f))

;; spawn a named actor thread with a new thread group
(def (spawn/group name (f : :procedure) . args)
  => :thread
  (let (tgroup (make-thread-group name))
    (spawn-actor f args name tgroup)))

(def (spawn-actor (f      : :procedure)
                  (args   : :list)
                  (name   : :t)
                  (tgroup :? :thread-group))
  => :thread
  (let* ((thunk (if (null? args) f (cut apply f args)))
         (thunk (cut with-exception-stack-trace thunk))
         (tgroup (or tgroup (current-thread-group))))
    (thread-start!
     (thread-init!
      (construct-actor-thread #f #f)
      (cut thread-main thunk) name tgroup))))

(def (spawn-thread thunk (name absent-obj) (tgroup absent-obj))
  (thread-start!
   (make-thread (cut thread-main thunk) name tgroup)))

(def (thread-main thunk)
  ;; install an abortive handler to force stack unwinding
  ;; this ensures that unwind-protect finalizers are invoked if
  ;; the actor exits with an unhandled exception.
  ;; debugging: when the unhandled-actor-exception-hook is set, then
  ;; it is invoked with the continuation and exception before unwinding
  ;; the stack.
  ;; in particular, set the hook to dump-stack-trace! to dump the
  ;; continuation backtrace together with the exception to ##stderr-port
  (with-exception-handler
   (lambda (exn)
     (##continuation-capture
      (lambda (cont)
        (when (procedure? __unhandled-actor-exception-hook)
          (with-catch void (cut __unhandled-actor-exception-hook cont exn)))
        (##thread-control-state-set! #f)
        ;; unwind stack and continue with the primordial exception handler
        ;; see discussion in gambit#295 about ##continuation-last
        (##continuation-graft
         (##continuation-last cont)
         ##primordial-exception-handler
         exn))))
   (lambda ()
     (let ((res (thunk)))
       (##thread-control-state-set! #f)
       res))))

;;; thread locals
(def (thread-local-ref key (default absent-obj))
  (let (tab (thread-local-table))
    (hash-ref tab key default)))

(def (thread-local-get key)
  (thread-local-ref key #f))

(def (thread-local-set! key value)
  (let (tab (thread-local-table))
    (hash-put! tab key value)))

(def (thread-local-delete! key)
  (let (tab (thread-local-table))
    (hash-remove! tab key)))

(def (thread-local-table)
  (let (thr (current-thread))
    (cond
     ((actor-thread? thr)
      (cond
       ((actor-thread-locals thr))
       (else
        (let (tab (make-hash-table-eq))
          (actor-thread-locals-set! thr tab)
          tab))))
     ((eq? thr ##primordial-thread)
      __primordial-thread-locals)
     (else
      (with-lock __thread-locals-mutex
        (lambda ()
          (cond
           ((hash-get __thread-locals thr))
           (else
            (let (tab (make-hash-table-eq))
              (hash-put! __thread-locals thr tab)
              tab)))))))))

(def __primordial-thread-locals
  (make-hash-table-eq))
(def __thread-locals
  (make-hash-table-eq weak-keys: #t))
(def __thread-locals-mutex
  (make-mutex 'thread-locals))

;;; actor debug hooks
(defmutable* unhandled-actor-exception-hook #f :? :procedure)

;;; utitilities
(def (current-thread-group)
  (thread-thread-group (current-thread)))

(def (with-lock (mx : :mutex) (proc : :procedure))
  (let ((handler (current-exception-handler))
        (self (##current-thread))
        (state (##vector 0)))
    (with-exception-handler
     (lambda (e)
       (declare (not interrupts-enabled))
       (__runtime-mx-unlock-if-held! mx self state)
       (with-catch void
         (lambda ()
           (declare (interrupts-enabled))
           (handler e)))
       ;; if the handler returns here the state is inconsistent -- we need to bail
       (##thread-end-with-uncaught-exception! e))
     (lambda ()
       (__runtime-mx-lock-into! mx self state)
       (let (result (__call-with-runtime-barrier proc))
         (__runtime-mx-unlock-if-held! mx self state)
         result)))))

(def (with-dynamic-lock (mx : :mutex) (proc : :procedure))
  (__with-dynamic-mutex-lock mx proc))

;; utilities for exception printing
(def (with-exception-stack-trace (thunk : :procedure)
                                 (error-port : :port := (current-error-port)))
  (with-exception-handler
   (let (E (current-exception-handler))
     (lambda (exn)
       (continuation-capture
        (lambda (cont)
          (when (dump-stack-trace?)
            (dump-stack-trace! cont exn error-port))
          (E exn)))))
   thunk))

(def (dump-stack-trace! cont exn (error-port (current-error-port)))
  (let ((out (open-output-string)))
    (fix-port-width! out)
    (display "*** Unhandled exception in " out)
    (display (current-thread) out)
    (newline out)
    (display-exception exn out)

    ;; only do that if there no stack trace in the exception already
    (unless (StackTrace? exn)
      (display "Continuation backtrace: " out)
      (newline out)
      (display-continuation-backtrace cont out))
    (##write-string (get-output-string out) error-port)))

(def (thread-dead? (thread : :thread)) => :boolean
  (not (macro-thread-end-condvar thread)))

;; actor thread type
(extern
  actor-thread? construct-actor-thread
  actor-thread-state actor-thread-state-set!
  actor-thread-locals actor-thread-locals-set!)
(begin-foreign
  (define-type-of-thread actor-thread
    constructor: construct-actor-thread
    id: actor::t
    state
    locals))
