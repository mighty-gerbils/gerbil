;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; SRFI-226 Delimited Prompts, Barriers, Composable/Non-Composable & Atomic One-Shot Continuations

(import :std/error
        :std/sync/atomic
        :gerbil/runtime/gambit
        :gerbil/runtime/control
        ./state)
(export #t)

;;;----------------------------------------------------------------------------
;;; Sharded Weak Table for SRFI-226 call/1cc Inspection & Promotion

(def %ONE-SHOT-SHARDS 64)

(def %one-shot-tables
  (let ((v (make-vector %ONE-SHOT-SHARDS #f)))
    (let loop ((i 0))
      (when (fx< i %ONE-SHOT-SHARDS)
        (vector-set! v i (make-table test: eq? weak-keys: #t))
        (loop (fx+ i 1))))
    v))

(def %one-shot-mutexes
  (let ((v (make-vector %ONE-SHOT-SHARDS #f)))
    (let loop ((i 0))
      (when (fx< i %ONE-SHOT-SHARDS)
        (vector-set! v i (make-mutex 'srfi-226-one-shot))
        (loop (fx+ i 1))))
    v))

(def %cont-thunk-tables
  (let ((v (make-vector %ONE-SHOT-SHARDS #f)))
    (let loop ((i 0))
      (when (fx< i %ONE-SHOT-SHARDS)
        (vector-set! v i (make-table test: eq? weak-keys: #t))
        (loop (fx+ i 1))))
    v))

(def (%register-cont-thunk! proc thunk-invoker)
  (let* ((slot (fxand (eq?-hash proc) (fx- %ONE-SHOT-SHARDS 1)))
         (mtx (vector-ref %one-shot-mutexes slot))
         (tbl (vector-ref %cont-thunk-tables slot)))
    (mutex-lock! mtx)
    (table-set! tbl proc thunk-invoker)
    (mutex-unlock! mtx)
    proc))

(def (%lookup-cont-thunk proc)
  (let* ((slot (fxand (eq?-hash proc) (fx- %ONE-SHOT-SHARDS 1)))
         (mtx (vector-ref %one-shot-mutexes slot))
         (tbl (vector-ref %cont-thunk-tables slot)))
    (mutex-lock! mtx)
    (let ((fn (table-ref tbl proc #f)))
      (mutex-unlock! mtx)
      fn)))

(def (%register-one-shot! proc state-box)
  (let* ((slot (fxand (eq?-hash proc) (fx- %ONE-SHOT-SHARDS 1)))
         (mtx (vector-ref %one-shot-mutexes slot))
         (tbl (vector-ref %one-shot-tables slot)))
    (mutex-lock! mtx)
    (table-set! tbl proc state-box)
    (mutex-unlock! mtx)
    proc))

(def (%lookup-one-shot-box proc)
  (let* ((slot (fxand (eq?-hash proc) (fx- %ONE-SHOT-SHARDS 1)))
         (mtx (vector-ref %one-shot-mutexes slot))
         (tbl (vector-ref %one-shot-tables slot)))
    (mutex-lock! mtx)
    (let ((b (table-ref tbl proc #f)))
      (mutex-unlock! mtx)
      b)))

(def (one-shot-continuation? obj)
  => :boolean
  (and (procedure? obj)
       (if (%lookup-one-shot-box obj) #t #f)))

(def (one-shot-continuation-consumed? obj)
  => :boolean
  (let ((b (%lookup-one-shot-box obj)))
    (if b
      (fx= (atomic-fxbox-ref b (memory-order acquire)) %CONT-ONE-SHOT-CONSUMED)
      #f)))

(def (promote-one-shot-continuation! obj)
  => :boolean
  (let ((b (%lookup-one-shot-box obj)))
    (unless b
      (raise-bad-argument promote-one-shot-continuation! "one-shot continuation" obj))
    (let ((prev (atomic-fxbox-compare-and-swap! b
                                                %CONT-ONE-SHOT-LIVE
                                                %CONT-MULTISHOT-COW
                                                (memory-order acquire-release))))
      (cond
       ((or (fx= prev %CONT-ONE-SHOT-LIVE)
            (fx= prev %CONT-MULTISHOT-COW))
        #t)
       (else
        (raise-context-error promote-one-shot-continuation!
                             "cannot promote consumed one-shot continuation" obj))))))

;;;----------------------------------------------------------------------------
;;; Prompts & Barriers

(def (%default-prompt-handler tag)
  (lambda (thunk)
    (call-with-continuation-prompt thunk tag)))

(def (call-with-continuation-prompt (proc : :procedure)
                                    (tag : ContinuationPromptTag := %default-prompt-tag)
                                    (handler : :t := (%default-prompt-handler tag)))
  (##continuation-capture
   (lambda (escape-k)
     (let* ((st (%tc-current))
            (saved-mc (&%TCState-mc st))
            (saved-marks (&%TCState-marks st))
            (saved-barriers (&%TCState-barriers st))
            (saved-handlers (&%TCState-handlers st))
            (frame (%MCFrame 'prompt
                             tag
                             handler
                             escape-k
                             saved-marks
                             saved-barriers
                             saved-handlers)))
       (set! (&%TCState-mc st) (cons frame saved-mc))
       (call-with-values
         (lambda () (%call-with-prompt-exception-guard tag proc))
         %mc-return-vals)))))

(def (continuation-prompt-available? (tag : ContinuationPromptTag := %default-prompt-tag))
  => :boolean
  (let ((st (##thread-control-state)))
    (if (not (%TCState? st))
      #f
      (let loop ((cur (&%TCState-mc st)))
        (cond
         ((null? cur) #f)
         ((and (eq? (&%MCFrame-kind (##car cur)) 'prompt)
               (eq? (&%MCFrame-tag (##car cur)) tag))
          #t)
         (else (loop (##cdr cur))))))))

(def (abort-current-continuation (tag : ContinuationPromptTag)
                                 (a1 : :t := %ABSENT)
                                 (a2 : :t := %ABSENT)
                                 (a3 : :t := %ABSENT)
                                 . more)
  (let ((st (%tc-current)))
    (let-values (((prefix pframe rest) (%mc-split-at-tag (&%TCState-mc st) tag)))
      (unless pframe
        (raise-context-error abort-current-continuation "no prompt found for tag" tag))
      (let ((escape-k (&%MCFrame-escape-k pframe))
            (handler (&%MCFrame-handler pframe)))
        (set! (&%TCState-mc st) rest)
        (set! (&%TCState-marks st) (&%MCFrame-marks pframe))
        (set! (&%TCState-barriers st) (&%MCFrame-barriers pframe))
        (set! (&%TCState-handlers st) (&%MCFrame-handlers pframe))
        (cond
         ((eq? a1 %ABSENT)
          (##continuation-graft escape-k handler))
         ((eq? a2 %ABSENT)
          (##continuation-graft escape-k handler a1))
         ((eq? a3 %ABSENT)
          (##continuation-graft escape-k handler a1 a2))
         ((null? more)
          (##continuation-graft escape-k handler a1 a2 a3))
         (else
          (##continuation-graft escape-k ##apply handler
                                (cons a1 (cons a2 (cons a3 more))))))))))

(def (%pop-barrier-token! st token)
  (let ((bs (&%TCState-barriers st)))
    (if (and (pair? bs) (eq? (##car bs) token))
      (set! (&%TCState-barriers st) (##cdr bs))
      (let loop ((cur bs))
        (cond
         ((null? cur) (void))
         ((eq? (##car cur) token)
          (set! (&%TCState-barriers st) (##cdr cur)))
         (else (loop (##cdr cur))))))))

;; Native non-dynamic-wind continuation barrier: preserves exact barrier
;; linearity across composable/effect replays and keeps barriers live during
;; target dynamic-wind before-thunks.
(def (call-with-continuation-barrier (thunk : :procedure))
  (let* ((st (%tc-current))
         (barrier-token (list 'continuation-barrier))
         (eh (##current-exception-handler))
         (entry-dw (%current-dynwind)))
    (set! (&%TCState-barriers st) (cons barrier-token (&%TCState-barriers st)))
    (let ((res (##with-exception-handler
                (%mc-make-cleanup-eh
                 eh
                 entry-dw
                 (lambda ()
                   (let* ((cst (%tc-current))
                          (saved (&%TCState-barriers cst)))
                     (%pop-barrier-token! cst barrier-token)
                     saved))
                 (lambda (saved)
                   (set! (&%TCState-barriers (%tc-current)) saved)))
                thunk)))
      (%pop-barrier-token! (%tc-current) barrier-token)
      res)))

;; Install SRFI-226 barrier hook into :gerbil/runtime/control so with-lock,
;; do-with-spin-lock, with-unwind-protect, and make-atomic-promise protect
;; critical sections against delimited continuation capture/re-entry.
(__set-continuation-barrier-hook! call-with-continuation-barrier)

;;;----------------------------------------------------------------------------
;;; Composable & Non-Composable Delimited Continuations

(def (call-with-composable-continuation (proc : :procedure)
                                        (tag : ContinuationPromptTag := %default-prompt-tag))
  (let ((st (%tc-current)))
    (let-values (((prefix pframe rest) (%mc-split-at-tag (&%TCState-mc st) tag)))
      (unless pframe
        (raise-context-error call-with-composable-continuation "no prompt found for tag" tag))
      (when (%barrier-between? (&%TCState-barriers st) (&%MCFrame-barriers pframe))
        (raise-context-error call-with-composable-continuation
                             "cannot capture across continuation barrier" tag))
      (let ((captured-marks (%list-prefix-until (&%TCState-marks st) (&%MCFrame-marks pframe)))
            (captured-handlers (%list-prefix-until (&%TCState-handlers st) (&%MCFrame-handlers pframe))))
        (##continuation-capture
         (lambda (sub-k)
           (let ((composable-k
                  (lambda ((v1 %ABSENT) (v2 %ABSENT) (v3 %ABSENT) . more)
                    (##continuation-capture
                     (lambda (caller-k)
                       (let* ((cst (%tc-current))
                              (caller-mc (&%TCState-mc cst))
                              (caller-marks (&%TCState-marks cst))
                              (caller-barriers (&%TCState-barriers cst))
                              (caller-handlers (&%TCState-handlers cst))
                              (uframe (%MCFrame 'underflow
                                                #f
                                                #f
                                                caller-k
                                                caller-marks
                                                caller-barriers
                                                caller-handlers)))
                         (set! (&%TCState-mc cst)
                           (if (null? prefix)
                             (cons uframe caller-mc)
                             (append prefix (cons uframe caller-mc))))
                         (set! (&%TCState-marks cst)
                           (if (null? captured-marks)
                             caller-marks
                             (append captured-marks caller-marks)))
                         (set! (&%TCState-barriers cst) caller-barriers)
                         (set! (&%TCState-handlers cst)
                           (if (null? captured-handlers)
                             caller-handlers
                             (append captured-handlers caller-handlers)))
                         (cond
                          ((eq? v1 %ABSENT) (##continuation-return sub-k))
                          ((eq? v2 %ABSENT) (##continuation-return sub-k v1))
                          ((eq? v3 %ABSENT) (##continuation-return sub-k v1 v2))
                          ((null? more) (##continuation-return sub-k v1 v2 v3))
                          (else (##apply ##continuation-return sub-k v1 v2 v3 more))))))))
                  (thunk-invoker
                   (lambda (thunk)
                     (##continuation-capture
                      (lambda (caller-k)
                        (let* ((cst (%tc-current))
                               (caller-mc (&%TCState-mc cst))
                               (caller-marks (&%TCState-marks cst))
                               (caller-barriers (&%TCState-barriers cst))
                               (caller-handlers (&%TCState-handlers cst))
                               (uframe (%MCFrame 'underflow
                                                 #f
                                                 #f
                                                 caller-k
                                                 caller-marks
                                                 caller-barriers
                                                 caller-handlers)))
                          (set! (&%TCState-mc cst)
                            (if (null? prefix)
                              (cons uframe caller-mc)
                              (append prefix (cons uframe caller-mc))))
                          (set! (&%TCState-marks cst)
                            (if (null? captured-marks)
                              caller-marks
                              (append captured-marks caller-marks)))
                          (set! (&%TCState-barriers cst) caller-barriers)
                          (set! (&%TCState-handlers cst)
                            (if (null? captured-handlers)
                              caller-handlers
                              (append captured-handlers caller-handlers)))
                          (##continuation-graft sub-k thunk)))))))
             (%register-cont-thunk! composable-k thunk-invoker)
             (proc composable-k))))))))

(def (call-with-non-composable-continuation (proc : :procedure)
                                            (tag : ContinuationPromptTag := %default-prompt-tag))
  (let ((st (%tc-current)))
    (let-values (((prefix pframe rest) (%mc-split-at-tag (&%TCState-mc st) tag)))
      (unless pframe
        (raise-context-error call-with-non-composable-continuation "no prompt found for tag" tag))
      (let ((captured-marks (%list-prefix-until (&%TCState-marks st) (&%MCFrame-marks pframe)))
            (captured-barriers (&%TCState-barriers st))
            (captured-handlers (%list-prefix-until (&%TCState-handlers st) (&%MCFrame-handlers pframe))))
        (##continuation-capture
         (lambda (sub-k)
           (let ((noncomp-k
                  (lambda ((v1 %ABSENT) (v2 %ABSENT) (v3 %ABSENT) . more)
                    (let ((cst (%tc-current)))
                      (when (%entering-barrier? captured-barriers (&%TCState-barriers cst))
                        (raise-context-error call-with-non-composable-continuation
                                             "continuation invocation blocked by continuation barrier"))
                      (let-values (((cur-prefix cur-pframe cur-rest) (%mc-split-at-tag (&%TCState-mc cst) tag)))
                        (unless cur-pframe
                          (raise-context-error call-with-non-composable-continuation
                                               "target prompt not active" tag))
                        (set! (&%TCState-mc cst)
                          (if (null? prefix)
                            (cons cur-pframe cur-rest)
                            (append prefix (cons cur-pframe cur-rest))))
                        (set! (&%TCState-marks cst)
                          (if (null? captured-marks)
                            (&%MCFrame-marks cur-pframe)
                            (append captured-marks (&%MCFrame-marks cur-pframe))))
                        (set! (&%TCState-barriers cst) captured-barriers)
                        (set! (&%TCState-handlers cst)
                          (if (null? captured-handlers)
                            (&%MCFrame-handlers cur-pframe)
                            (append captured-handlers (&%MCFrame-handlers cur-pframe))))
                        (cond
                         ((eq? v1 %ABSENT) (##continuation-return sub-k))
                         ((eq? v2 %ABSENT) (##continuation-return sub-k v1))
                         ((eq? v3 %ABSENT) (##continuation-return sub-k v1 v2))
                         ((null? more) (##continuation-return sub-k v1 v2 v3))
                         (else (##apply ##continuation-return sub-k v1 v2 v3 more)))))))
                  (thunk-invoker
                   (lambda (thunk)
                     (let ((cst (%tc-current)))
                       (when (%entering-barrier? captured-barriers (&%TCState-barriers cst))
                         (raise-context-error call-in-continuation
                                              "continuation invocation blocked by continuation barrier"))
                       (let-values (((cur-prefix cur-pframe cur-rest) (%mc-split-at-tag (&%TCState-mc cst) tag)))
                         (unless cur-pframe
                           (raise-context-error call-in-continuation
                                                "target prompt not active" tag))
                         (set! (&%TCState-mc cst)
                           (if (null? prefix)
                             (cons cur-pframe cur-rest)
                             (append prefix (cons cur-pframe cur-rest))))
                         (set! (&%TCState-marks cst)
                           (if (null? captured-marks)
                             (&%MCFrame-marks cur-pframe)
                             (append captured-marks (&%MCFrame-marks cur-pframe))))
                         (set! (&%TCState-barriers cst) captured-barriers)
                         (set! (&%TCState-handlers cst)
                           (if (null? captured-handlers)
                             (&%MCFrame-handlers cur-pframe)
                             (append captured-handlers (&%MCFrame-handlers cur-pframe))))
                         (##continuation-graft sub-k thunk))))))
             (%register-cont-thunk! noncomp-k thunk-invoker)
             (proc noncomp-k))))))))

;;;----------------------------------------------------------------------------
;;; Atomic One-Shot Continuations (call/1cc & composable one-shot)

(def (%wrap-one-shot raw-k (pre-check #f) (raw-thunk-invoker #f))
  (let ((state-box (make-atomic-fxbox %CONT-ONE-SHOT-LIVE))
        (thunk-fn (or raw-thunk-invoker (%lookup-cont-thunk raw-k))))
    (let ((guarded-k
           (lambda ((v1 %ABSENT) (v2 %ABSENT) (v3 %ABSENT) . more)
             (let ((st0 (atomic-fxbox-ref state-box (memory-order acquire))))
               (cond
                ((fx= st0 %CONT-ONE-SHOT-CONSUMED)
                 (raise-context-error call/1cc "one-shot continuation already consumed"))
                ((fx= st0 %CONT-MULTISHOT-COW)
                 (cond
                  ((eq? v1 %ABSENT) (raw-k))
                  ((eq? v2 %ABSENT) (raw-k v1))
                  ((eq? v3 %ABSENT) (raw-k v1 v2))
                  ((null? more) (raw-k v1 v2 v3))
                  (else (apply raw-k v1 v2 v3 more))))
                (else
                 ;; Pre-validate barrier & target prompt BEFORE atomic consumption
                 ;; so a rejected call/1cc invocation never burns a live one-shot k.
                 (when pre-check (pre-check))
                 (let ((prev (atomic-fxbox-compare-and-swap! state-box
                                                             %CONT-ONE-SHOT-LIVE
                                                             %CONT-ONE-SHOT-CONSUMED
                                                             (memory-order acquire-release))))
                   (if (or (fx= prev %CONT-ONE-SHOT-LIVE)
                           (fx= prev %CONT-MULTISHOT-COW))
                     (cond
                      ((eq? v1 %ABSENT) (raw-k))
                      ((eq? v2 %ABSENT) (raw-k v1))
                      ((eq? v3 %ABSENT) (raw-k v1 v2))
                      ((null? more) (raw-k v1 v2 v3))
                      (else (apply raw-k v1 v2 v3 more)))
                     (raise-context-error call/1cc "one-shot continuation already consumed"))))))))
          (guarded-thunk
           (lambda (thunk)
             (let ((st0 (atomic-fxbox-ref state-box (memory-order acquire))))
               (cond
                ((fx= st0 %CONT-ONE-SHOT-CONSUMED)
                 (raise-context-error call-in-continuation "one-shot continuation already consumed"))
                ((fx= st0 %CONT-MULTISHOT-COW)
                 (thunk-fn thunk))
                (else
                 (when pre-check (pre-check))
                 (let ((prev (atomic-fxbox-compare-and-swap! state-box
                                                             %CONT-ONE-SHOT-LIVE
                                                             %CONT-ONE-SHOT-CONSUMED
                                                             (memory-order acquire-release))))
                   (if (or (fx= prev %CONT-ONE-SHOT-LIVE)
                           (fx= prev %CONT-MULTISHOT-COW))
                     (thunk-fn thunk)
                     (raise-context-error call-in-continuation "one-shot continuation already consumed")))))))))
      (when thunk-fn
        (%register-cont-thunk! guarded-k guarded-thunk))
      (%register-one-shot! guarded-k state-box))))

(def (call/1cc (proc : :procedure)
               (tag : ContinuationPromptTag := %default-prompt-tag))
  (if (continuation-prompt-available? tag)
    (let ((captured-barriers (&%TCState-barriers (%tc-current))))
      (call-with-non-composable-continuation
       (lambda (raw-k)
         (proc (%wrap-one-shot
                raw-k
                (lambda ()
                  (let ((cst (%tc-current)))
                    (when (%entering-barrier? captured-barriers (&%TCState-barriers cst))
                      (raise-context-error call/1cc
                                           "continuation invocation blocked by continuation barrier"))
                    (unless (continuation-prompt-available? tag)
                      (raise-context-error call/1cc
                                           "target prompt not active" tag)))))))
       tag))
    (let ((captured-barriers (&%TCState-barriers (%tc-current))))
      (##continuation-capture
       (lambda (raw-k)
         (proc (%wrap-one-shot
                (lambda ((v1 %ABSENT) (v2 %ABSENT) (v3 %ABSENT) . more)
                  (when (%entering-barrier? captured-barriers (&%TCState-barriers (%tc-current)))
                    (raise-context-error call/1cc
                                         "continuation invocation blocked by continuation barrier"))
                  (cond
                   ((eq? v1 %ABSENT) (##continuation-return raw-k))
                   ((eq? v2 %ABSENT) (##continuation-return raw-k v1))
                   ((eq? v3 %ABSENT) (##continuation-return raw-k v1 v2))
                   ((null? more) (##continuation-return raw-k v1 v2 v3))
                   (else (##apply ##continuation-return raw-k v1 v2 v3 more))))
                (lambda ()
                  (when (%entering-barrier? captured-barriers (&%TCState-barriers (%tc-current)))
                    (raise-context-error call/1cc
                                         "continuation invocation blocked by continuation barrier")))
                (lambda (thunk)
                  (when (%entering-barrier? captured-barriers (&%TCState-barriers (%tc-current)))
                    (raise-context-error call-in-continuation
                                         "continuation invocation blocked by continuation barrier"))
                  (##continuation-graft raw-k thunk)))))))))

(def (call-with-one-shot-composable-continuation (proc : :procedure)
                                                 (tag : ContinuationPromptTag := %default-prompt-tag))
  (call-with-composable-continuation
   (lambda (raw-k) (proc (%wrap-one-shot raw-k)))
   tag))

(def (call-in-continuation k (thunk : :procedure))
  (let ((invoker (and (procedure? k) (%lookup-cont-thunk k))))
    (cond
     (invoker (invoker thunk))
     ((##continuation? k) (##continuation-graft k thunk))
     (else (raise-bad-argument call-in-continuation "continuation" k)))))

;;;----------------------------------------------------------------------------
;;; Delimited Control Sugar: reset / shift

(defrule (reset body ...)
  (call-with-continuation-prompt (lambda () body ...)))

(defrule (shift k body ...)
  (call-with-composable-continuation
   (lambda (%srfi226-raw-k)
     (abort-current-continuation
      (default-continuation-prompt-tag)
      (lambda ()
        (let ((k (lambda %srfi226-args
                   (call-with-continuation-prompt
                    (lambda () (apply %srfi226-raw-k %srfi226-args))))))
          body ...))))))
