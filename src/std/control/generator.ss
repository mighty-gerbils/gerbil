;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Direct-Style Generators (Zero-Closure Reuse via One-Shot Continuation Rewind)

(import :std/error
        ./effect)
(export make-generator
        yield)

(def %eff-yield (make-effect 'generator-yield))

(def (yield val)
  (perform %eff-yield val))

(def (make-generator (thunk : :procedure))
  (let ((state 'init)
        (saved-k #f))
    (lambda ((send-val (void)))
      (cond
       ((eq? state 'done)
        #!eof)
       ((eq? state 'init)
        (set! state 'running)
        (with-handler
          (((%eff-yield k val)
            (set! saved-k k)
            (set! state 'suspended)
            val)
           (return: (_)
            (set! saved-k #f)
            (set! state 'done)
            #!eof))
          (thunk)))
       ((eq? state 'suspended)
        (let ((k saved-k))
          (set! saved-k #f)
          (set! state 'running)
          (resume k send-val)))
       (else
        (raise-context-error make-generator "cannot reenter running generator"))))))
