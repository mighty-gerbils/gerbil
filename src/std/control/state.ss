;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; SRFI-226 Prompt Tags, Metacontinuation Frames & Per-Thread Control State

(import :std/error
        :gerbil/runtime/gambit)
(export #t)

;;;----------------------------------------------------------------------------
;;; Constants & Atomic One-Shot Continuation States

(def %CONT-ONE-SHOT-LIVE     0)
(def %CONT-ONE-SHOT-CONSUMED 1)
(def %CONT-MULTISHOT-COW     2)
(def %ABSENT (list 'srfi-226-absent))

;;;----------------------------------------------------------------------------
;;; Prompt Tags

(defstruct ContinuationPromptTag (name) final: #t)

(def (make-continuation-prompt-tag (name : :t := 'prompt))
  => ContinuationPromptTag
  (ContinuationPromptTag name))

(defalias continuation-prompt-tag? ContinuationPromptTag?)

(def %default-prompt-tag (ContinuationPromptTag 'default))

(def (default-continuation-prompt-tag)
  => ContinuationPromptTag
  %default-prompt-tag)

;;;----------------------------------------------------------------------------
;;; Metacontinuation Frames & Native Per-Thread Control State
;;;
;;; IMPORTANT: TCState field slot 5 MUST remain `rewind-escape` to match
;;; Gambit modern-c's C primitive `##continuation-try-rewind-oneshot!`
;;; which reads `___FIELD(STRUCTURE, tc, 5)`.

(defstruct %MCFrame
  (kind      ; 'prompt or 'underflow
   tag       ; ContinuationPromptTag or #f
   handler   ; abort handler proc or #f
   escape-k  ; native Gambit continuation
   marks     ; saved mark stack outside this frame
   barriers  ; saved barrier stack outside this frame
   handlers) ; saved effect handler stack outside this frame
  final: #t)

(defstruct %TCState
  (mc            ; slot 1: list of %MCFrame
   marks         ; slot 2: list of alists (innermost first)
   barriers      ; slot 3: list of barrier tokens
   handlers      ; slot 4: list of %HandlerFrame
   rewind-escape ; slot 5: escape-k for ##continuation-try-rewind-oneshot!
   rewind-frame  ; slot 6: %HandlerFrame for non-tail fallback
   cap-frame     ; slot 7: transient scratch for zero-closure ##continuation-capture
   cap-proc      ; slot 8: transient scratch handler proc
   cap-a1        ; slot 9: transient scratch arg 1
   cap-a2)       ; slot 10: transient scratch arg 2
  final: #t)

(def (%tc-current)
  (let ((st (##thread-control-state)))
    (if (%TCState? st)
      st
      (let ((fresh (%TCState '() '() '() '() #f #f #f #f #f #f)))
        (##thread-control-state-set! fresh)
        fresh))))

;;;----------------------------------------------------------------------------
;;; Continuation Mark Sets

(defstruct ContinuationMarkSet (frames) final: #t)
(defalias continuation-mark-set? ContinuationMarkSet?)

;;;----------------------------------------------------------------------------
;;; Internal Metacontinuation & Exception-Guard Helpers

(def (%mc-return1 val)
  (let* ((st (%tc-current))
         (mc (&%TCState-mc st)))
    (if (null? mc)
      val
      (let ((top (##car mc))
            (rest (##cdr mc)))
        (set! (&%TCState-mc st) rest)
        (set! (&%TCState-marks st) (&%MCFrame-marks top))
        (set! (&%TCState-barriers st) (&%MCFrame-barriers top))
        (set! (&%TCState-handlers st) (&%MCFrame-handlers top))
        (##continuation-return (&%MCFrame-escape-k top) val)))))

(def (%mc-return-vals (v1 %ABSENT) (v2 %ABSENT) (v3 %ABSENT) . more)
  (let* ((st (%tc-current))
         (mc (&%TCState-mc st)))
    (if (null? mc)
      (cond
       ((eq? v1 %ABSENT) (values))
       ((eq? v2 %ABSENT) v1)
       ((eq? v3 %ABSENT) (values v1 v2))
       ((null? more) (values v1 v2 v3))
       (else (apply values v1 v2 v3 more)))
      (let ((top (##car mc))
            (rest (##cdr mc)))
        (set! (&%TCState-mc st) rest)
        (set! (&%TCState-marks st) (&%MCFrame-marks top))
        (set! (&%TCState-barriers st) (&%MCFrame-barriers top))
        (set! (&%TCState-handlers st) (&%MCFrame-handlers top))
        (let ((k (&%MCFrame-escape-k top)))
          (cond
           ((eq? v1 %ABSENT) (##continuation-return k))
           ((eq? v2 %ABSENT) (##continuation-return k v1))
           ((eq? v3 %ABSENT) (##continuation-return k v1 v2))
           ((null? more) (##continuation-return k v1 v2 v3))
           (else (##apply ##continuation-return k v1 v2 v3 more))))))))

(def (%mc-split-at-tag mc tag)
  (if (and (pair? mc)
           (eq? (&%MCFrame-kind (##car mc)) 'prompt)
           (eq? (&%MCFrame-tag (##car mc)) tag))
    (values '() (##car mc) (##cdr mc))
    (let loop ((cur mc) (rev-prefix '()))
      (cond
       ((null? cur)
        (values #f #f #f))
       ((and (eq? (&%MCFrame-kind (##car cur)) 'prompt)
             (eq? (&%MCFrame-tag (##car cur)) tag))
        (values (reverse rev-prefix) (##car cur) (##cdr cur)))
       (else
        (loop (##cdr cur) (cons (##car cur) rev-prefix)))))))

(def (%list-prefix-until xs stop-tail)
  (if (eq? xs stop-tail)
    '()
    (let loop ((cur xs) (acc '()))
      (if (or (eq? cur stop-tail) (null? cur))
        (reverse acc)
        (loop (##cdr cur) (cons (##car cur) acc))))))

(def (%entering-barrier? captured-barriers current-barriers)
  (let loop ((bs captured-barriers))
    (cond
     ((null? bs) #f)
     ((memq (##car bs) current-barriers) (loop (##cdr bs)))
     (else #t))))

(def (%barrier-between? current-barriers pframe-barriers)
  (not (eq? current-barriers pframe-barriers)))

(def (%call-with-prompt-exception-guard tag thunk)
  (let ((outer-eh (current-exception-handler)))
    (with-exception-handler
     (lambda (e)
       ;; Dynamically locate and pop up to `tag` on the CURRENT thread's %TCState
       ;; (critical for continuations resumed across SMP threads) before forwarding
       ;; to `outer-eh`. Restores state only if a continuable handler returns.
       (let* ((cst (%tc-current))
              (prev-mc (&%TCState-mc cst))
              (prev-marks (&%TCState-marks cst))
              (prev-barriers (&%TCState-barriers cst))
              (prev-handlers (&%TCState-handlers cst)))
         (let-values (((_ pf rest) (%mc-split-at-tag prev-mc tag)))
           (when pf
             (set! (&%TCState-mc cst) rest)
             (set! (&%TCState-marks cst) (&%MCFrame-marks pf))
             (set! (&%TCState-barriers cst) (&%MCFrame-barriers pf))
             (set! (&%TCState-handlers cst) (&%MCFrame-handlers pf)))
           (let ((res (outer-eh e)))
             (when pf
               (let ((rst (%tc-current)))
                 (set! (&%TCState-mc rst) prev-mc)
                 (set! (&%TCState-marks rst) prev-marks)
                 (set! (&%TCState-barriers rst) prev-barriers)
                 (set! (&%TCState-handlers rst) prev-handlers)))
             res))))
     thunk)))

(def (capture-parallel-control-context)
  (let ((st (##thread-control-state)))
    (if (not (%TCState? st))
      #f
      (let ((ms (&%TCState-marks st))
            (hs (&%TCState-handlers st)))
        (if (and (null? ms) (null? hs))
          #f
          (cons ms hs))))))

(def (call-with-parallel-control-context pctx (thunk : :procedure))
  (if (not pctx)
    (thunk)
    (let* ((st (%tc-current))
           (prev-ms (&%TCState-marks st))
           (prev-hs (&%TCState-handlers st))
           (new-ms (##car pctx))
           (new-hs (##cdr pctx)))
      (if (and (eq? prev-ms new-ms) (eq? prev-hs new-hs))
        (thunk)
        (let ((eh (current-exception-handler)))
          (set! (&%TCState-marks st) new-ms)
          (set! (&%TCState-handlers st) new-hs)
          (let ((res (with-exception-handler
                      (lambda (e)
                        (let* ((cst (%tc-current))
                               (saved-ms (&%TCState-marks cst))
                               (saved-hs (&%TCState-handlers cst)))
                          (set! (&%TCState-marks cst) prev-ms)
                          (set! (&%TCState-handlers cst) prev-hs)
                          (let ((r (eh e)))
                            (let ((rst (%tc-current)))
                              (set! (&%TCState-marks rst) saved-ms)
                              (set! (&%TCState-handlers rst) saved-hs))
                            r)))
                      thunk)))
            (let ((cst (%tc-current)))
              (set! (&%TCState-marks cst) prev-ms)
              (set! (&%TCState-handlers cst) prev-hs))
            res))))))
