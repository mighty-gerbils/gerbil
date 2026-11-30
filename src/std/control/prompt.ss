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
;;; Sharded Weak Registry for Delimited & Atomic One-Shot Continuation Metadata

(def %ONE-SHOT-SHARDS 64)

(defstruct %ContMeta
  (kind          ; 'composable | 'noncomp | 'raw
   tag           ; ContinuationPromptTag or #f
   state-box     ; atomic-fxbox for one-shot continuations, or #f
   marks-box     ; box of captured marks list (cleared on one-shot consumption)
   stops-box     ; box of prompt-stops alist (cleared on one-shot consumption)
   prefix-box)   ; box of captured mc prefix (cleared on one-shot consumption)
  final: #t)

(def %cont-meta-tables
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
    (do-with-lock mtx
      (table-set! tbl proc thunk-invoker))
    proc))

(def (%lookup-cont-thunk proc)
  (let* ((slot (fxand (eq?-hash proc) (fx- %ONE-SHOT-SHARDS 1)))
         (mtx (vector-ref %one-shot-mutexes slot))
         (tbl (vector-ref %cont-thunk-tables slot)))
    (do-with-lock mtx
      (table-ref tbl proc #f))))

(def (%register-cont-meta! proc meta)
  (let* ((slot (fxand (eq?-hash proc) (fx- %ONE-SHOT-SHARDS 1)))
         (mtx (vector-ref %one-shot-mutexes slot))
         (tbl (vector-ref %cont-meta-tables slot)))
    (do-with-lock mtx
      (table-set! tbl proc meta))
    proc))

(def (%lookup-cont-meta proc)
  (if (procedure? proc)
    (let* ((slot (fxand (eq?-hash proc) (fx- %ONE-SHOT-SHARDS 1)))
           (mtx (vector-ref %one-shot-mutexes slot))
           (tbl (vector-ref %cont-meta-tables slot)))
      (do-with-lock mtx
        (table-ref tbl proc #f)))
    #f))

(def (continuation? obj)
  => :boolean
  (if (##continuation? obj)
    #t
    (if (%lookup-cont-meta obj) #t #f)))

(def (non-composable-continuation? obj)
  => :boolean
  (if (##continuation? obj)
    #t
    (let ((m (%lookup-cont-meta obj)))
      (if (and m
               (or (eq? (&%ContMeta-kind m) 'noncomp)
                   (eq? (&%ContMeta-kind m) 'raw)))
        #t
        #f))))

(def (one-shot-continuation? obj)
  => :boolean
  (let ((m (%lookup-cont-meta obj)))
    (if (and m (&%ContMeta-state-box m)) #t #f)))

(def (one-shot-composable-continuation? obj)
  => :boolean
  (let ((m (%lookup-cont-meta obj)))
    (if (and m
             (&%ContMeta-state-box m)
             (eq? (&%ContMeta-kind m) 'composable))
      #t
      #f)))

(def (one-shot-non-composable-continuation? obj)
  => :boolean
  (let ((m (%lookup-cont-meta obj)))
    (if (and m
             (&%ContMeta-state-box m)
             (or (eq? (&%ContMeta-kind m) 'noncomp)
                 (eq? (&%ContMeta-kind m) 'raw)))
      #t
      #f)))

(def (one-shot-continuation-state obj)
  (let ((m (%lookup-cont-meta obj)))
    (if (not (and m (&%ContMeta-state-box m)))
      #f
      (let ((st (atomic-fxbox-ref (&%ContMeta-state-box m) (memory-order acquire))))
        (cond
         ((fx= st %CONT-ONE-SHOT-LIVE)     'live)
         ((fx= st %CONT-ONE-SHOT-CONSUMED) 'consumed)
         ((fx= st %CONT-MULTISHOT-COW)     'promoted)
         (else #f))))))

(def (one-shot-continuation-consumed? obj)
  => :boolean
  (eq? (one-shot-continuation-state obj) 'consumed))

(def (one-shot-continuation-promoted? obj)
  => :boolean
  (eq? (one-shot-continuation-state obj) 'promoted))

(def (promote-one-shot-continuation! obj)
  => :boolean
  (let* ((m (%lookup-cont-meta obj))
         (b (and m (&%ContMeta-state-box m))))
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
        (%raise-consumed-continuation!
         'promote-one-shot-continuation!
         "cannot promote consumed one-shot continuation"
         obj))))))

;;;----------------------------------------------------------------------------
;;; Prompts & Barriers

(def (%default-prompt-handler tag)
  (lambda (thunk)
    (call-with-continuation-prompt thunk tag)))

(def (call-with-continuation-prompt (proc : :procedure)
                                    (tag : ContinuationPromptTag := %default-prompt-tag)
                                    (handler : :t := #f))
  (let ((h (or handler (%default-prompt-handler tag))))
    (##continuation-capture
     (lambda (escape-k)
       (let* ((st (%tc-current))
              (saved-mc (&%TCState-mc st))
              (saved-marks (&%TCState-marks st))
              (saved-barriers (&%TCState-barriers st))
              (saved-handlers (&%TCState-handlers st))
              (frame (%MCFrame 'prompt
                               tag
                               h
                               escape-k
                               saved-marks
                               saved-barriers
                               saved-handlers)))
         (set! (&%TCState-mc st) (cons frame saved-mc))
         (call-with-values
           (lambda () (%call-with-prompt-exception-guard tag proc))
           %mc-return-vals))))))

(def (continuation-prompt-available? (tag : ContinuationPromptTag := %default-prompt-tag)
                                     (cont : :t := %ABSENT))
  => :boolean
  (if (eq? cont %ABSENT)
    (let ((st (##thread-control-state)))
      (if (not (%TCState? st))
        #f
        (let loop ((cur (&%TCState-mc st)))
          (cond
           ((null? cur) #f)
           ((and (eq? (&%MCFrame-kind (##car cur)) 'prompt)
                 (eq? (&%MCFrame-tag (##car cur)) tag))
            #t)
           (else (loop (##cdr cur)))))))
    (let ((m (%lookup-cont-meta cont)))
      (if (not m)
        #f
        (let ((sb (&%ContMeta-state-box m)))
          (if (and sb
                   (fx= (atomic-fxbox-ref sb (memory-order acquire))
                        %CONT-ONE-SHOT-CONSUMED))
            #f
            (if (and (eq? (&%ContMeta-kind m) 'noncomp)
                     (eq? (&%ContMeta-tag m) tag))
              #t
              (let loop ((cur (unbox (&%ContMeta-prefix-box m))))
                (cond
                 ((null? cur) #f)
                 ((and (eq? (&%MCFrame-kind (##car cur)) 'prompt)
                       (eq? (&%MCFrame-tag (##car cur)) tag))
                  #t)
                 (else (loop (##cdr cur))))))))))))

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
      (let* ((pf-marks (&%MCFrame-marks pframe))
             (captured-marks (%list-prefix-until (&%TCState-marks st) pf-marks))
             (captured-stops (%mc-extract-prompt-stops prefix pf-marks))
             (captured-handlers (%list-prefix-until (&%TCState-handlers st) (&%MCFrame-handlers pframe)))
             (prompt-denv (let ((pek (&%MCFrame-escape-k pframe)))
                            (and pek (##continuation? pek) (##continuation-denv pek))))
             (prefix-deltas (%mc-relativize-prefix-denv prefix prompt-denv)))
        (##continuation-capture
         (lambda (sub-k)
           (let* ((sub-delta (%mc-denv-relativize (##continuation-denv sub-k) prompt-denv))
                  (denv-delta (%mc-pack-denv-delta sub-delta prefix-deltas))
                  (composable-k
                   (lambda ((v1 %ABSENT) (v2 %ABSENT) (v3 %ABSENT) . more)
                     (##continuation-capture
                      (lambda (caller-k)
                        (let* ((cst (%tc-current))
                               (caller-mc (&%TCState-mc cst))
                               (caller-marks (&%TCState-marks cst))
                               (caller-barriers (&%TCState-barriers cst))
                               (caller-handlers (&%TCState-handlers cst))
                               (base-denv (##continuation-denv caller-k))
                               (rsub-k (%mc-rebase-cont-denv sub-k denv-delta base-denv))
                               (rprefix (%mc-clone-and-rebase-prefix prefix denv-delta base-denv))
                               (uframe (%MCFrame 'underflow
                                                 #f
                                                 #f
                                                 caller-k
                                                 caller-marks
                                                 caller-barriers
                                                 caller-handlers)))
                          (set! (&%TCState-mc cst)
                            (if (null? rprefix)
                              (cons uframe caller-mc)
                              (append rprefix (cons uframe caller-mc))))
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
                           ((eq? v1 %ABSENT) (##continuation-return rsub-k))
                           ((eq? v2 %ABSENT) (##continuation-return rsub-k v1))
                           ((eq? v3 %ABSENT) (##continuation-return rsub-k v1 v2))
                           ((null? more) (##continuation-return rsub-k v1 v2 v3))
                           (else (##apply ##continuation-return rsub-k v1 v2 v3 more))))))))
                  (thunk-invoker
                   (lambda (thunk)
                     (##continuation-capture
                      (lambda (caller-k)
                        (let* ((cst (%tc-current))
                               (caller-mc (&%TCState-mc cst))
                               (caller-marks (&%TCState-marks cst))
                               (caller-barriers (&%TCState-barriers cst))
                               (caller-handlers (&%TCState-handlers cst))
                               (base-denv (##continuation-denv caller-k))
                               (rsub-k (%mc-rebase-cont-denv sub-k denv-delta base-denv))
                               (rprefix (%mc-clone-and-rebase-prefix prefix denv-delta base-denv))
                               (uframe (%MCFrame 'underflow
                                                 #f
                                                 #f
                                                 caller-k
                                                 caller-marks
                                                 caller-barriers
                                                 caller-handlers)))
                          (set! (&%TCState-mc cst)
                            (if (null? rprefix)
                              (cons uframe caller-mc)
                              (append rprefix (cons uframe caller-mc))))
                          (set! (&%TCState-marks cst)
                            (if (null? captured-marks)
                              caller-marks
                              (append captured-marks caller-marks)))
                          (set! (&%TCState-barriers cst) caller-barriers)
                          (set! (&%TCState-handlers cst)
                            (if (null? captured-handlers)
                              caller-handlers
                              (append captured-handlers caller-handlers)))
                          (##continuation-graft rsub-k thunk)))))))
             (%register-cont-thunk! composable-k thunk-invoker)
             (%register-cont-meta!
              composable-k
              (%ContMeta 'composable tag #f
                         (box captured-marks)
                         (box captured-stops)
                         (box prefix)))
             (proc composable-k))))))))

(def (call-with-non-composable-continuation (proc : :procedure)
                                            (tag : ContinuationPromptTag := %default-prompt-tag))
  (let ((st (%tc-current)))
    (let-values (((prefix pframe rest) (%mc-split-at-tag (&%TCState-mc st) tag)))
      (unless pframe
        (raise-context-error call-with-non-composable-continuation "no prompt found for tag" tag))
      (let* ((pf-marks (&%MCFrame-marks pframe))
             (captured-marks (%list-prefix-until (&%TCState-marks st) pf-marks))
             (captured-stops (%mc-extract-prompt-stops prefix pf-marks))
             (captured-barriers (&%TCState-barriers st))
             (captured-handlers (%list-prefix-until (&%TCState-handlers st) (&%MCFrame-handlers pframe)))
             (prompt-denv (let ((pek (&%MCFrame-escape-k pframe)))
                            (and pek (##continuation? pek) (##continuation-denv pek))))
             (prefix-deltas (%mc-relativize-prefix-denv prefix prompt-denv)))
        (##continuation-capture
         (lambda (sub-k)
           (let* ((sub-delta (%mc-denv-relativize (##continuation-denv sub-k) prompt-denv))
                  (denv-delta (%mc-pack-denv-delta sub-delta prefix-deltas))
                  (noncomp-k
                   (lambda ((v1 %ABSENT) (v2 %ABSENT) (v3 %ABSENT) . more)
                     (let ((cst (%tc-current)))
                       (when (%entering-barrier? captured-barriers (&%TCState-barriers cst))
                         (raise-context-error call-with-non-composable-continuation
                                              "continuation invocation blocked by continuation barrier"))
                       (let-values (((cur-prefix cur-pframe cur-rest) (%mc-split-at-tag (&%TCState-mc cst) tag)))
                         (unless cur-pframe
                           (raise-context-error call-with-non-composable-continuation
                                                "target prompt not active" tag))
                         (let* ((cur-pek (&%MCFrame-escape-k cur-pframe))
                                (base-denv (and cur-pek (##continuation? cur-pek) (##continuation-denv cur-pek)))
                                (rsub-k (%mc-rebase-cont-denv sub-k denv-delta base-denv))
                                (rprefix (%mc-clone-and-rebase-prefix prefix denv-delta base-denv)))
                           (set! (&%TCState-mc cst)
                             (if (null? rprefix)
                               (cons cur-pframe cur-rest)
                               (append rprefix (cons cur-pframe cur-rest))))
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
                            ((eq? v1 %ABSENT) (##continuation-return rsub-k))
                            ((eq? v2 %ABSENT) (##continuation-return rsub-k v1))
                            ((eq? v3 %ABSENT) (##continuation-return rsub-k v1 v2))
                            ((null? more) (##continuation-return rsub-k v1 v2 v3))
                            (else (##apply ##continuation-return rsub-k v1 v2 v3 more))))))))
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
                         (let* ((cur-pek (&%MCFrame-escape-k cur-pframe))
                                (base-denv (and cur-pek (##continuation? cur-pek) (##continuation-denv cur-pek)))
                                (rsub-k (%mc-rebase-cont-denv sub-k denv-delta base-denv))
                                (rprefix (%mc-clone-and-rebase-prefix prefix denv-delta base-denv)))
                           (set! (&%TCState-mc cst)
                             (if (null? rprefix)
                               (cons cur-pframe cur-rest)
                               (append rprefix (cons cur-pframe cur-rest))))
                           (set! (&%TCState-marks cst)
                             (if (null? captured-marks)
                               (&%MCFrame-marks cur-pframe)
                               (append captured-marks (&%MCFrame-marks cur-pframe))))
                           (set! (&%TCState-barriers cst) captured-barriers)
                           (set! (&%TCState-handlers cst)
                             (if (null? captured-handlers)
                               (&%MCFrame-handlers cur-pframe)
                               (append captured-handlers (&%MCFrame-handlers cur-pframe))))
                           (##continuation-graft rsub-k thunk)))))))
             (%register-cont-thunk! noncomp-k thunk-invoker)
             (%register-cont-meta!
              noncomp-k
              (%ContMeta 'noncomp tag #f
                         (box captured-marks)
                         (box captured-stops)
                         (box prefix)))
             (proc noncomp-k))))))))

;;;----------------------------------------------------------------------------
;;; Atomic One-Shot Continuations (call/1cc, one-shot composable & non-composable)

(def (%wrap-one-shot raw-k kind tag (pre-check #f) (raw-thunk-invoker #f))
  (let* ((state-box (make-atomic-fxbox %CONT-ONE-SHOT-LIVE))
         (raw-box (box raw-k))
         (thunk-box (box (or raw-thunk-invoker (%lookup-cont-thunk raw-k))))
         (raw-meta (%lookup-cont-meta raw-k))
         (marks-box (box (if raw-meta (unbox (&%ContMeta-marks-box raw-meta)) '())))
         (stops-box (box (if raw-meta (unbox (&%ContMeta-stops-box raw-meta)) '())))
         (prefix-box (box (if raw-meta (unbox (&%ContMeta-prefix-box raw-meta)) '())))
         (clear-consumed!
          (lambda ()
            (set-box! raw-box #f)
            (set-box! thunk-box #f)
            (set-box! marks-box '())
            (set-box! stops-box '())
            (set-box! prefix-box '())))
         (guarded-k #f))
    (set! guarded-k
      (lambda ((v1 %ABSENT) (v2 %ABSENT) (v3 %ABSENT) . more)
        (let ((st0 (atomic-fxbox-ref state-box (memory-order acquire))))
          (cond
           ((fx= st0 %CONT-ONE-SHOT-CONSUMED)
            (%raise-consumed-continuation! 'call/1cc "one-shot continuation already consumed" guarded-k))
           ((fx= st0 %CONT-MULTISHOT-COW)
            (let ((k (unbox raw-box)))
              (cond
               ((eq? v1 %ABSENT) (k))
               ((eq? v2 %ABSENT) (k v1))
               ((eq? v3 %ABSENT) (k v1 v2))
               ((null? more) (k v1 v2 v3))
               (else (apply k v1 v2 v3 more)))))
           (else
            ;; Pre-validate barrier & target prompt BEFORE atomic consumption
            ;; so a rejected invocation never consumes a live one-shot continuation.
            (when pre-check (pre-check))
            (let ((prev (atomic-fxbox-compare-and-swap! state-box
                                                        %CONT-ONE-SHOT-LIVE
                                                        %CONT-ONE-SHOT-CONSUMED
                                                        (memory-order acquire-release))))
              (cond
               ((fx= prev %CONT-ONE-SHOT-LIVE)
                (let ((k (unbox raw-box)))
                  (clear-consumed!)
                  (cond
                   ((eq? v1 %ABSENT) (k))
                   ((eq? v2 %ABSENT) (k v1))
                   ((eq? v3 %ABSENT) (k v1 v2))
                   ((null? more) (k v1 v2 v3))
                   (else (apply k v1 v2 v3 more)))))
               ((fx= prev %CONT-MULTISHOT-COW)
                (let ((k (unbox raw-box)))
                  (cond
                   ((eq? v1 %ABSENT) (k))
                   ((eq? v2 %ABSENT) (k v1))
                   ((eq? v3 %ABSENT) (k v1 v2))
                   ((null? more) (k v1 v2 v3))
                   (else (apply k v1 v2 v3 more)))))
               (else
                (%raise-consumed-continuation! 'call/1cc "one-shot continuation already consumed" guarded-k)))))))))
    (let ((guarded-thunk
           (lambda (thunk)
             (let ((st0 (atomic-fxbox-ref state-box (memory-order acquire))))
               (cond
                ((fx= st0 %CONT-ONE-SHOT-CONSUMED)
                 (%raise-consumed-continuation! 'call-in-continuation "one-shot continuation already consumed" guarded-k))
                ((fx= st0 %CONT-MULTISHOT-COW)
                 ((unbox thunk-box) thunk))
                (else
                 (when pre-check (pre-check))
                 (let ((prev (atomic-fxbox-compare-and-swap! state-box
                                                             %CONT-ONE-SHOT-LIVE
                                                             %CONT-ONE-SHOT-CONSUMED
                                                             (memory-order acquire-release))))
                   (cond
                    ((fx= prev %CONT-ONE-SHOT-LIVE)
                     (let ((tf (unbox thunk-box)))
                       (clear-consumed!)
                       (tf thunk)))
                    ((fx= prev %CONT-MULTISHOT-COW)
                     ((unbox thunk-box) thunk))
                    (else
                     (%raise-consumed-continuation! 'call-in-continuation "one-shot continuation already consumed" guarded-k))))))))))
      (when (unbox thunk-box)
        (%register-cont-thunk! guarded-k guarded-thunk))
      (%register-cont-meta!
       guarded-k
       (%ContMeta kind tag state-box marks-box stops-box prefix-box)))))

(def (call-with-one-shot-non-composable-continuation (proc : :procedure)
                                                     (tag : ContinuationPromptTag := %default-prompt-tag))
  (let ((captured-barriers (&%TCState-barriers (%tc-current))))
    (call-with-non-composable-continuation
     (lambda (raw-k)
       (proc (%wrap-one-shot
              raw-k
              'noncomp
              tag
              (lambda ()
                (let ((cst (%tc-current)))
                  (when (%entering-barrier? captured-barriers (&%TCState-barriers cst))
                    (raise-context-error call-with-one-shot-non-composable-continuation
                                         "continuation invocation blocked by continuation barrier"))
                  (unless (continuation-prompt-available? tag)
                    (raise-context-error call-with-one-shot-non-composable-continuation
                                         "target prompt not active" tag)))))))
     tag)))

(def (call/1cc (proc : :procedure)
               (tag : ContinuationPromptTag := %default-prompt-tag))
  (if (continuation-prompt-available? tag)
    (call-with-one-shot-non-composable-continuation proc tag)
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
                'raw
                #f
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
   (lambda (raw-k) (proc (%wrap-one-shot raw-k 'composable tag)))
   tag))

(def (call-in-continuation k (proc : :procedure) . args)
  (let ((thunk (if (null? args) proc (lambda () (apply proc args))))
        (invoker (and (procedure? k) (%lookup-cont-thunk k))))
    (cond
     (invoker (invoker thunk))
     ((##continuation? k) (##continuation-graft k thunk))
     (else (raise-bad-argument call-in-continuation "continuation" k)))))

(def (call-in k (proc : :procedure) . args)
  (unless (non-composable-continuation? k)
    (raise-bad-argument call-in "non-composable continuation" k))
  (if (null? args)
    (call-in-continuation k proc)
    (apply call-in-continuation k proc args)))

(def (return-to k . vals)
  (unless (non-composable-continuation? k)
    (raise-bad-argument return-to "non-composable continuation" k))
  (call-in-continuation k (lambda () (apply values vals))))

;;;----------------------------------------------------------------------------
;;; Delimited Control Sugar: unwind-protect / reset / shift / reset-at / shift-at

(defrule (unwind-protect protected cleanup ...)
  (dynamic-wind
    void
    (lambda () (call-with-continuation-barrier (lambda () protected)))
    (lambda () cleanup ...)))

(defrule (reset body ...)
  (call-with-continuation-prompt (lambda () body ...)))

(defrule (reset-at tag body ...)
  (call-with-continuation-prompt (lambda () body ...) tag))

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

(defrule (shift-at tag-expr k body ...)
  (let ((%srfi226-tag tag-expr))
    (call-with-composable-continuation
     (lambda (%srfi226-raw-k)
       (abort-current-continuation
        %srfi226-tag
        (lambda ()
          (let ((k (lambda %srfi226-args
                     (call-with-continuation-prompt
                      (lambda () (apply %srfi226-raw-k %srfi226-args))
                      %srfi226-tag))))
            body ...))))
     %srfi226-tag)))
