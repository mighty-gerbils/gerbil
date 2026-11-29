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
   cap-a2        ; slot 10: transient scratch arg 2
   pctx-eh       ; slot 11: scope-matched exception handler for parallel ctx
   pctx-dw)      ; slot 12: scope-matched dynwind for parallel ctx
  final: #t)

(def (%tc-current)
  (let ((st (##thread-control-state)))
    (if (%TCState? st)
      st
      (let ((fresh (%TCState '() '() '() '() #f #f #f #f #f #f #f #f)))
        (##thread-control-state-set! fresh)
        fresh))))

;; Discover the current thread's `denv` field slot once at load time so
;; `%current-dynwind` stays O(1) without hardcoding Gambit struct layouts.
(def %thread-denv-slot
  (##continuation-capture
   (lambda (k)
     (let* ((d (##continuation-denv k))
            (t (##current-thread))
            (n (##structure-length t)))
       (let loop ((i 1))
         (cond
          ((fx>= i n) #f)
          ((eq? (##unchecked-structure-ref t i #f #f) d) i)
          (else (loop (fx+ i 1)))))))))

(def (%current-dynwind)
  (and %thread-denv-slot
       (##vector-ref
        (##unchecked-structure-ref (##current-thread) %thread-denv-slot #f #f)
        1)))

(def (%dw-level d) (##vector-ref d 0))
(def (%dw-after d) (##vector-ref d 2))
(def (%dw-cont d)  (##vector-ref d 3))

(def (%mc-dw-lca d1 d2)
  (let loop ((a d1) (b d2))
    (cond
     ((eq? a b) a)
     ((fx> (%dw-level a) (%dw-level b))
      (loop (##vector-ref (##continuation-denv (%dw-cont a)) 1) b))
     ((fx> (%dw-level b) (%dw-level a))
      (loop a (##vector-ref (##continuation-denv (%dw-cont b)) 1)))
     (else
      (loop (##vector-ref (##continuation-denv (%dw-cont a)) 1)
            (##vector-ref (##continuation-denv (%dw-cont b)) 1))))))

(def (%mc-unwind-dw-to! cur-dw target-dw continue-thunk)
  (let ((lca (%mc-dw-lca cur-dw target-dw)))
    (let loop ((c cur-dw))
      (if (or (eq? c lca) (fx= (%dw-level c) 0))
        (continue-thunk)
        (let ((c-cont (%dw-cont c))
              (c-after (%dw-after c)))
          (##continuation-graft-no-winding
           c-cont
           (lambda ()
             (c-after)
             (loop (##vector-ref (##continuation-denv c-cont) 1)))))))))

(def %gambit-catcher-eh-code
  (with-exception-catcher
   (lambda (e) e)
   (lambda ()
     (let ((eh (##current-exception-handler)))
       (and (##closure? eh) (##closure-code eh))))))

(def %gerbil-catch-eh-code
  (with-catch
   (lambda (e) e)
   (lambda ()
     (let ((eh (##current-exception-handler)))
       (and (##closure? eh) (##closure-code eh))))))

;; Non-inlinable constructor ensures every escaping cleanup EH closure shares
;; the exact same `##closure-code` pointer (`%mc-escaping-cleanup-eh-code`)
;; even under `gxc -O` intra-module inlining.
(def %make-escaping-cleanup-eh-ctor #f)
(set! %make-escaping-cleanup-eh-ctor
  (lambda (cur-eh entry-dw cleanup! restore!)
    (lambda (exc)
      (let ((cur-dw (%current-dynwind)))
        (if (and cur-dw entry-dw
                 (not (eq? cur-dw entry-dw))
                 (fx> (%dw-level cur-dw) (%dw-level entry-dw)))
          (%mc-unwind-dw-to!
           cur-dw
           entry-dw
           (lambda ()
             (let ((saved (cleanup!)))
               (let ((r (##with-exception-handler cur-eh (lambda () (cur-eh exc)))))
                 (restore! saved)
                 r))))
          (let ((saved (cleanup!)))
            (let ((r (##with-exception-handler cur-eh (lambda () (cur-eh exc)))))
              (restore! saved)
              r)))))))

(def %mc-escaping-cleanup-eh-code
  (let ((eh (%make-escaping-cleanup-eh-ctor #f #f #f #f)))
    (and (##closure? eh) (##closure-code eh))))

(def (%mc-escaping-eh? eh)
  (and (##closure? eh)
       (let ((c (##closure-code eh)))
         (or (eq? c %gambit-catcher-eh-code)
             (eq? c %gerbil-catch-eh-code)
             (eq? c %mc-escaping-cleanup-eh-code)))))

(def (%mc-make-cleanup-eh cur-eh entry-dw cleanup! restore!)
  (if (%mc-escaping-eh? cur-eh)
    (%make-escaping-cleanup-eh-ctor cur-eh entry-dw cleanup! restore!)
    (lambda (exc)
      (let ((saved (cleanup!)))
        (let ((r (##with-exception-handler cur-eh (lambda () (cur-eh exc)))))
          (restore! saved)
          r)))))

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
  (let ((outer-eh (##current-exception-handler))
        (entry-dw (%current-dynwind)))
    (##with-exception-handler
     (%mc-make-cleanup-eh
      outer-eh
      entry-dw
      (lambda ()
        ;; Transactional prompt unwind: inner dynamic-wind after-thunks have
        ;; already executed with the enclosing prompt/marks/barriers/handlers
        ;; intact; now locate and pop up to `tag` on the CURRENT thread's %TCState.
        (let* ((cst (%tc-current))
               (prev-mc (&%TCState-mc cst))
               (prev-marks (&%TCState-marks cst))
               (prev-barriers (&%TCState-barriers cst))
               (prev-handlers (&%TCState-handlers cst)))
          (let-values (((_ pf rest) (%mc-split-at-tag prev-mc tag)))
            (if pf
              (begin
                (set! (&%TCState-mc cst) rest)
                (set! (&%TCState-marks cst) (&%MCFrame-marks pf))
                (set! (&%TCState-barriers cst) (&%MCFrame-barriers pf))
                (set! (&%TCState-handlers cst) (&%MCFrame-handlers pf))
                (##vector prev-mc prev-marks prev-barriers prev-handlers))
              #f))))
      (lambda (saved)
        (when saved
          (let ((rst (%tc-current)))
            (set! (&%TCState-mc rst) (##vector-ref saved 0))
            (set! (&%TCState-marks rst) (##vector-ref saved 1))
            (set! (&%TCState-barriers rst) (##vector-ref saved 2))
            (set! (&%TCState-handlers rst) (##vector-ref saved 3))))))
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
        (let* ((prev-pctx-eh (&%TCState-pctx-eh st))
               (prev-pctx-dw (&%TCState-pctx-dw st))
               (eh (##current-exception-handler))
               (entry-dw (%current-dynwind))
               (wrapper-eh
                (%mc-make-cleanup-eh
                 eh
                 entry-dw
                 (lambda ()
                   (let* ((cst (%tc-current))
                          (saved (##vector (&%TCState-marks cst)
                                           (&%TCState-handlers cst)
                                           (&%TCState-pctx-eh cst)
                                           (&%TCState-pctx-dw cst))))
                     (set! (&%TCState-marks cst) prev-ms)
                     (set! (&%TCState-handlers cst) prev-hs)
                     (set! (&%TCState-pctx-eh cst) prev-pctx-eh)
                     (set! (&%TCState-pctx-dw cst) prev-pctx-dw)
                     saved))
                 (lambda (saved)
                   (let ((rst (%tc-current)))
                     (set! (&%TCState-marks rst) (##vector-ref saved 0))
                     (set! (&%TCState-handlers rst) (##vector-ref saved 1))
                     (set! (&%TCState-pctx-eh rst) (##vector-ref saved 2))
                     (set! (&%TCState-pctx-dw rst) (##vector-ref saved 3)))))))
          (set! (&%TCState-marks st) new-ms)
          (set! (&%TCState-handlers st) new-hs)
          (set! (&%TCState-pctx-eh st) wrapper-eh)
          (set! (&%TCState-pctx-dw st) entry-dw)
          (let ((res (##with-exception-handler wrapper-eh thunk)))
            (let ((cst (%tc-current)))
              (set! (&%TCState-marks cst) prev-ms)
              (set! (&%TCState-handlers cst) prev-hs)
              (set! (&%TCState-pctx-eh cst) prev-pctx-eh)
              (set! (&%TCState-pctx-dw cst) prev-pctx-dw))
            res))))))

(def (spawn/control (proc : :procedure) . args)
  (let ((pctx (capture-parallel-control-context)))
    (if (not pctx)
      (if (null? args)
        (spawn proc)
        (apply spawn proc args))
      (spawn
       (lambda ()
         (call-with-parallel-control-context
          pctx
          (lambda ()
            (if (null? args) (proc) (apply proc args)))))))))
