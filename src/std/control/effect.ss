;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Direct-Style Algebraic Effects (Koka Tail Fast Path + OCaml-5 Suspend +
;;; Gambit C-Runtime One-Shot Stack Rewind + Lexa O(1) Capabilities)

(import :std/error
        :gerbil/runtime/gambit
        :gerbil/runtime/util
        ./state)
(export #t)

;; Module-local fast lookups so perform/resume avoid cross-module hops.
(defrule (%tc-fast)
  (let ((st (##thread-control-state)))
    (if (%TCState? st)
      st
      (%tc-current))))

(defrule (%current-dynwind-fast)
  (and %thread-denv-slot
       (##vector-ref
        (##unchecked-structure-ref (##current-thread) %thread-denv-slot #f #f)
        1)))

(defstruct Effect (name) final: #t)

(def (make-effect (name : :t := 'effect))
  => Effect
  (Effect name))

(defalias effect? Effect?)
(defalias effect-name Effect-name)

(defrule (define-effect name)
  (def name (make-effect 'name)))

(defstruct %HandlerEntry (effect kind proc) final: #t)
(def (%make-handler-entry eff kind proc)
  (%HandlerEntry eff kind proc))

(defstruct %HandlerFrame (tag entries eh dw) final: #t)

;; IMPORTANT: EffectContinuation slot 8 MUST remain `state` (inline fixnum:
;; 0=LIVE, 1=CONSUMED, 2=MULTISHOT_COW) for zero-box __atomic-struct-cas!.
(defstruct EffectContinuation
  (sub-k    ; slot 1: native Gambit continuation
   pframe   ; slot 2: saved prompt frame for zero-alloc tail-resume
   prefix   ; slot 3: metacontinuation prefix frames
   marks    ; slot 4: captured continuation marks
   handlers ; slot 5: captured inner effect handlers
   frame    ; slot 6: deep handler frame to reinstall on resume
   thread   ; slot 7: capturing carrier thread (guards C-runtime stack-rewind fast path)
   state)   ; slot 8: inline atomic fixnum (0=LIVE, 1=CONSUMED, 2=MULTISHOT_COW)
  final: #t)

(defalias effect-continuation? EffectContinuation?)

(def (%entries-lookup entries eff)
  (let loop ((es entries))
    (cond
     ((null? es) #f)
     ((eq? (&%HandlerEntry-effect (##car es)) eff) (##car es))
     (else (loop (##cdr es))))))

(def (%find-handler-frame handlers eff)
  (let loop ((hs handlers))
    (if (null? hs)
      (values #f #f)
      (let* ((frame (##car hs))
             (entry (%entries-lookup (&%HandlerFrame-entries frame) eff)))
        (if entry
          (values frame entry)
          (loop (##cdr hs)))))))

(def (%find-handler-frame-and-tail handlers eff)
  (let loop ((hs handlers))
    (if (null? hs)
      (values #f #f '())
      (let* ((frame (##car hs))
             (entry (%entries-lookup (&%HandlerFrame-entries frame) eff)))
        (if entry
          (values frame entry (##cdr hs))
          (loop (##cdr hs)))))))

(def (%handlers-prefix-before handlers target-frame)
  (if (or (null? handlers) (eq? (##car handlers) target-frame))
    '()
    (let loop ((hs handlers) (acc '()))
      (if (or (null? hs) (eq? (##car hs) target-frame))
        (reverse acc)
        (loop (##cdr hs) (cons (##car hs) acc))))))

(def (%all-tail-entries? entries)
  (let loop ((es entries))
    (cond
     ((null? es) #t)
     ((eq? (&%HandlerEntry-kind (##car es)) 'tail) (loop (##cdr es)))
     (else #f))))

(def (%call-with-handler-entries entries return-fn thunk)
  (if (%all-tail-entries? entries)
    ;; Koka ICFP '21 Tail-Resumptive Fast Path: zero prompt, zero capture!
    (let* ((st (%tc-fast))
           (saved-handlers (&%TCState-handlers st))
           (eh (##current-exception-handler))
           (entry-dw (%current-dynwind-fast))
           (wrapper-eh
            (%mc-make-cleanup-eh
             eh
             entry-dw
             (lambda ()
               (let* ((cst (%tc-fast))
                      (saved-h (&%TCState-handlers cst)))
                 (set! (&%TCState-handlers cst) saved-handlers)
                 saved-h))
             (lambda (saved-h)
               (set! (&%TCState-handlers (%tc-fast)) saved-h))))
           (frame (%HandlerFrame #f entries wrapper-eh entry-dw)))
      (set! (&%TCState-handlers st) (cons frame saved-handlers))
      (let ((res (##with-exception-handler wrapper-eh thunk)))
        (set! (&%TCState-handlers (%tc-fast)) saved-handlers)
        (if return-fn (return-fn res) res)))
    ;; Suspending Handler Path: single ##continuation-capture prompt
    (let* ((tag (make-continuation-prompt-tag 'effect-handler))
           (frame (%HandlerFrame tag entries #f #f)))
      (##continuation-capture
       (lambda (escape-k)
         (let* ((st (%tc-fast))
                (saved-mc (&%TCState-mc st))
                (saved-marks (&%TCState-marks st))
                (saved-barriers (&%TCState-barriers st))
                (saved-handlers (&%TCState-handlers st))
                (pframe (%MCFrame 'prompt
                                  tag
                                  #f
                                  escape-k
                                  saved-marks
                                  saved-barriers
                                  saved-handlers)))
           (set! (&%TCState-mc st) (cons pframe saved-mc))
           (set! (&%TCState-handlers st) (cons frame saved-handlers))
           (let ((res (%call-with-prompt-exception-guard tag thunk)))
             (if return-fn
               (%mc-return1 (return-fn res))
               (%mc-return1 res)))))))))

;; Zero-closure 1-arg ##continuation-capture receivers using thread-local
;; %TCState scratch slots (cleared immediately before graft -> 0 GC retention).
(def (%perform-cont-0! sub-k)
  (let* ((st (%tc-fast))
         (frame (&%TCState-cap-frame st))
         (proc (&%TCState-cap-proc st))
         (mc (&%TCState-mc st))
         (pframe (##car mc))
         (rest (##cdr mc))
         (cur-marks (&%TCState-marks st))
         (pf-marks (&%MCFrame-marks pframe))
         (cap-marks (if (eq? cur-marks pf-marks) '() (%list-prefix-until cur-marks pf-marks)))
         (cur-hs (&%TCState-handlers st))
         (cap-handlers (if (and (pair? cur-hs) (eq? (##car cur-hs) frame))
                         '()
                         (%handlers-prefix-before cur-hs frame)))
         (escape-k (&%MCFrame-escape-k pframe))
         (ek (EffectContinuation
              sub-k pframe '() cap-marks cap-handlers frame (##current-thread)
              %CONT-ONE-SHOT-LIVE)))
    (set! (&%TCState-cap-frame st) #f)
    (set! (&%TCState-cap-proc st) #f)
    (set! (&%TCState-mc st) rest)
    (set! (&%TCState-marks st) pf-marks)
    (set! (&%TCState-barriers st) (&%MCFrame-barriers pframe))
    (set! (&%TCState-handlers st) (&%MCFrame-handlers pframe))
    (##continuation-graft escape-k proc ek)))

(def (%perform-cont-1! sub-k)
  (let* ((st (%tc-fast))
         (frame (&%TCState-cap-frame st))
         (proc (&%TCState-cap-proc st))
         (a1 (&%TCState-cap-a1 st))
         (mc (&%TCState-mc st))
         (pframe (##car mc))
         (rest (##cdr mc))
         (cur-marks (&%TCState-marks st))
         (pf-marks (&%MCFrame-marks pframe))
         (cap-marks (if (eq? cur-marks pf-marks) '() (%list-prefix-until cur-marks pf-marks)))
         (cur-hs (&%TCState-handlers st))
         (cap-handlers (if (and (pair? cur-hs) (eq? (##car cur-hs) frame))
                         '()
                         (%handlers-prefix-before cur-hs frame)))
         (escape-k (&%MCFrame-escape-k pframe))
         (ek (EffectContinuation
              sub-k pframe '() cap-marks cap-handlers frame (##current-thread)
              %CONT-ONE-SHOT-LIVE)))
    (set! (&%TCState-cap-frame st) #f)
    (set! (&%TCState-cap-proc st) #f)
    (set! (&%TCState-cap-a1 st) #f)
    (set! (&%TCState-mc st) rest)
    (set! (&%TCState-marks st) pf-marks)
    (set! (&%TCState-barriers st) (&%MCFrame-barriers pframe))
    (set! (&%TCState-handlers st) (&%MCFrame-handlers pframe))
    (##continuation-graft escape-k proc ek a1)))

(def (%perform-cont-2! sub-k)
  (let* ((st (%tc-fast))
         (frame (&%TCState-cap-frame st))
         (proc (&%TCState-cap-proc st))
         (a1 (&%TCState-cap-a1 st))
         (a2 (&%TCState-cap-a2 st))
         (mc (&%TCState-mc st))
         (pframe (##car mc))
         (rest (##cdr mc))
         (cur-marks (&%TCState-marks st))
         (pf-marks (&%MCFrame-marks pframe))
         (cap-marks (if (eq? cur-marks pf-marks) '() (%list-prefix-until cur-marks pf-marks)))
         (cur-hs (&%TCState-handlers st))
         (cap-handlers (if (and (pair? cur-hs) (eq? (##car cur-hs) frame))
                         '()
                         (%handlers-prefix-before cur-hs frame)))
         (escape-k (&%MCFrame-escape-k pframe))
         (ek (EffectContinuation
              sub-k pframe '() cap-marks cap-handlers frame (##current-thread)
              %CONT-ONE-SHOT-LIVE)))
    (set! (&%TCState-cap-frame st) #f)
    (set! (&%TCState-cap-proc st) #f)
    (set! (&%TCState-cap-a1 st) #f)
    (set! (&%TCState-cap-a2 st) #f)
    (set! (&%TCState-mc st) rest)
    (set! (&%TCState-marks st) pf-marks)
    (set! (&%TCState-barriers st) (&%MCFrame-barriers pframe))
    (set! (&%TCState-handlers st) (&%MCFrame-handlers pframe))
    (##continuation-graft escape-k proc ek a1 a2)))

(def (%perform-capture-fast! st frame proc a1 a2)
  (declare (not interrupts-enabled))
  (set! (&%TCState-cap-frame st) frame)
  (set! (&%TCState-cap-proc st) proc)
  (cond
   ((eq? a1 %ABSENT)
    (##continuation-capture %perform-cont-0!))
   ((eq? a2 %ABSENT)
    (set! (&%TCState-cap-a1 st) a1)
    (##continuation-capture %perform-cont-1!))
   (else
    (set! (&%TCState-cap-a1 st) a1)
    (set! (&%TCState-cap-a2 st) a2)
    (##continuation-capture %perform-cont-2!))))

(def (%perform-tail-invoke st handlers frame entry outer-handlers a1 a2 more)
  ;; Koka Tail-Resumptive Fast Path with deep-handler dynamic scope isolation:
  ;; temporarily shift (&%TCState-handlers st) to outer-handlers so outer
  ;; tail clauses cannot be hijacked by inner handlers and same-effect
  ;; delegation reaches enclosing handlers without self-recursion.
  (let ((proc (&%HandlerEntry-proc entry))
        (eh (##current-exception-handler))
        (cur-dw (%current-dynwind-fast)))
    (set! (&%TCState-handlers st) outer-handlers)
    (if (or (and (eq? eh (&%HandlerFrame-eh frame))
                 cur-dw
                 (eq? cur-dw (&%HandlerFrame-dw frame)))
            (and (eq? eh (&%TCState-pctx-eh st))
                 cur-dw
                 (eq? cur-dw (&%TCState-pctx-dw st))))
      ;; Scope-matched zero-allocation fast path: no exception handler or
      ;; dynamic-wind intervenes between the handler / parallel-ctx boundary
      ;; and this perform.
      (let ((res (cond
                  ((eq? a1 %ABSENT) (proc))
                  ((eq? a2 %ABSENT) (proc a1))
                  ((null? more)     (proc a1 a2))
                  (else             (apply proc a1 a2 more)))))
        (let* ((cst (%tc-fast))
               (cur-h (&%TCState-handlers cst)))
          (set! (&%TCState-handlers cst)
            (if (eq? cur-h outer-handlers)
              handlers
              (append (%list-prefix-until handlers outer-handlers) cur-h))))
        res)
      (let ((res
             (##with-exception-handler
              (%mc-make-cleanup-eh
               eh
               cur-dw
               (lambda ()
                 (let* ((cst (%tc-fast))
                        (saved-h (&%TCState-handlers cst)))
                   (set! (&%TCState-handlers cst)
                     (if (eq? saved-h outer-handlers)
                       handlers
                       (append (%list-prefix-until handlers outer-handlers) saved-h)))
                   saved-h))
               (lambda (saved-h)
                 (set! (&%TCState-handlers (%tc-fast)) saved-h)))
              (lambda ()
                (cond
                 ((eq? a1 %ABSENT) (proc))
                 ((eq? a2 %ABSENT) (proc a1))
                 ((null? more)     (proc a1 a2))
                 (else             (apply proc a1 a2 more)))))))
        (let* ((cst (%tc-fast))
               (cur-h (&%TCState-handlers cst)))
          (set! (&%TCState-handlers cst)
            (if (eq? cur-h outer-handlers)
              handlers
              (append (%list-prefix-until handlers outer-handlers) cur-h))))
        res))))

(def (%perform-dispatch (eff :- Effect) a1 a2 more)
  (let* ((st (%tc-fast))
         (handlers (&%TCState-handlers st)))
    ;; O(1) inline fast hit for top-frame first entry (both tail: and suspend:,
    ;; avoiding let-values + %find-handler-frame-and-tail on the hot path).
    (if (and (pair? handlers)
             (let* ((f0 (##car handlers))
                    (es0 (&%HandlerFrame-entries f0)))
               (and (pair? es0)
                    (eq? (&%HandlerEntry-effect (##car es0)) eff))))
      (let* ((f0 (##car handlers))
             (e0 (##car (&%HandlerFrame-entries f0))))
        (if (eq? (&%HandlerEntry-kind e0) 'tail)
          (%perform-tail-invoke st handlers f0 e0 (##cdr handlers) a1 a2 more)
          (let ((mc (&%TCState-mc st)))
            (if (and (null? more)
                     (pair? mc)
                     (let ((pf (##car mc)))
                       (and (eq? (&%MCFrame-kind pf) 'prompt)
                            (eq? (&%MCFrame-tag pf) (&%HandlerFrame-tag f0))
                            (eq? (&%TCState-barriers st) (&%MCFrame-barriers pf)))))
              (%perform-capture-fast! st f0 (&%HandlerEntry-proc e0) a1 a2)
              (%perform-suspend-slow st handlers f0 e0 a1 a2 more)))))
      (let-values (((frame entry outer-handlers) (%find-handler-frame-and-tail handlers eff)))
        (unless frame
          (raise-context-error perform "unhandled effect" (effect-name eff)))
        (if (eq? (&%HandlerEntry-kind entry) 'tail)
          (%perform-tail-invoke st handlers frame entry outer-handlers a1 a2 more)
          (%perform-suspend-slow st handlers frame entry a1 a2 more))))))

(def (%perform-suspend-slow st handlers frame entry a1 a2 more)
  ;; Suspending Effect: zero-closure ##continuation-capture + ##continuation-graft!
  (let ((tag (&%HandlerFrame-tag frame))
        (proc (&%HandlerEntry-proc entry))
        (mc (&%TCState-mc st)))
    (if (and (pair? mc)
             (eq? (&%MCFrame-kind (##car mc)) 'prompt)
             (eq? (&%MCFrame-tag (##car mc)) tag)
             (eq? (&%TCState-barriers st) (&%MCFrame-barriers (##car mc))))
      (if (null? more)
        (%perform-capture-fast! st frame proc a1 a2)
        (let* ((pframe (##car mc))
               (rest (##cdr mc))
               (cap-marks (%list-prefix-until (&%TCState-marks st)
                                              (&%MCFrame-marks pframe)))
               (cap-handlers (%handlers-prefix-before handlers frame))
               (escape-k (&%MCFrame-escape-k pframe)))
          (##continuation-capture
           (lambda (sub-k)
             (let ((ek (EffectContinuation
                        sub-k pframe '() cap-marks cap-handlers frame (##current-thread)
                        %CONT-ONE-SHOT-LIVE)))
               (set! (&%TCState-mc st) rest)
               (set! (&%TCState-marks st) (&%MCFrame-marks pframe))
               (set! (&%TCState-barriers st) (&%MCFrame-barriers pframe))
               (set! (&%TCState-handlers st) (&%MCFrame-handlers pframe))
               (##continuation-graft escape-k ##apply proc
                                     (cons ek (cons a1 (cons a2 more)))))))))
      (let-values (((prefix pframe rest) (%mc-split-at-tag mc tag)))
        (unless pframe
          (raise-context-error perform "handler prompt not active" (effect-name (&%HandlerEntry-effect entry))))
        (when (%barrier-between? (&%TCState-barriers st)
                                 (&%MCFrame-barriers pframe))
          (raise-context-error perform "cannot suspend across continuation barrier"
                               (effect-name (&%HandlerEntry-effect entry))))
        (let ((cap-marks (%list-prefix-until (&%TCState-marks st)
                                             (&%MCFrame-marks pframe)))
              (cap-handlers (%handlers-prefix-before handlers frame))
              (escape-k (&%MCFrame-escape-k pframe)))
          (##continuation-capture
           (lambda (sub-k)
             (let ((ek (EffectContinuation
                        sub-k pframe prefix cap-marks cap-handlers frame (##current-thread)
                        %CONT-ONE-SHOT-LIVE)))
               (set! (&%TCState-mc st) rest)
               (set! (&%TCState-marks st) (&%MCFrame-marks pframe))
               (set! (&%TCState-barriers st) (&%MCFrame-barriers pframe))
               (set! (&%TCState-handlers st) (&%MCFrame-handlers pframe))
               (cond
                ((eq? a1 %ABSENT)
                 (##continuation-graft escape-k proc ek))
                ((eq? a2 %ABSENT)
                 (##continuation-graft escape-k proc ek a1))
                ((null? more)
                 (##continuation-graft escape-k proc ek a1 a2))
                (else
                 (##continuation-graft escape-k ##apply proc
                                       (cons ek (cons a1 (cons a2 more))))))))))))))

;; Fixed-arity case-lambda avoids ##apply / Gambit #!rest overhead for 0/1/2-arg perform.
(def* perform
  (((eff : Effect))
   (%perform-dispatch eff %ABSENT %ABSENT '()))
  (((eff : Effect) a1)
   (%perform-dispatch eff a1 %ABSENT '()))
  (((eff : Effect) a1 a2)
   (%perform-dispatch eff a1 a2 '()))
  (((eff : Effect) a1 a2 . more)
   (%perform-dispatch eff a1 a2 more)))

(def (%resume-non-tail-fallback sub-k v1)
  (let* ((st (%tc-fast))
         (frame (&%TCState-rewind-frame st))
         (mc (&%TCState-mc st))
         (hs (&%TCState-handlers st)))
    ;; Undo speculative pframe reinstall before capturing caller-k
    (set! (&%TCState-rewind-frame st) #f)
    (set! (&%TCState-mc st) (##cdr mc))
    (set! (&%TCState-handlers st) (##cdr hs))
    (##continuation-capture
     (lambda (caller-k)
       (let* ((caller-mc (&%TCState-mc st))
              (caller-marks (&%TCState-marks st))
              (caller-barriers (&%TCState-barriers st))
              (caller-handlers (&%TCState-handlers st))
              (pframe (%MCFrame 'prompt
                                (&%HandlerFrame-tag frame)
                                #f
                                caller-k
                                caller-marks
                                caller-barriers
                                caller-handlers)))
         (set! (&%TCState-mc st) (cons pframe caller-mc))
         (set! (&%TCState-handlers st) (cons frame caller-handlers))
         (##continuation-return sub-k v1))))))

(def (%resume-checked ek v1 v2 more (clear? #f))
  (let ((sub-k (&EffectContinuation-sub-k ek))
        (cap-pframe (&EffectContinuation-pframe ek))
        (prefix (&EffectContinuation-prefix ek))
        (cap-marks (&EffectContinuation-marks ek))
        (cap-handlers (&EffectContinuation-handlers ek))
        (frame (&EffectContinuation-frame ek)))
    (when clear?
      (set! (&EffectContinuation-sub-k ek) #f)
      (set! (&EffectContinuation-pframe ek) #f)
      (set! (&EffectContinuation-prefix ek) '())
      (set! (&EffectContinuation-marks ek) '())
      (set! (&EffectContinuation-handlers ek) '())
      (set! (&EffectContinuation-frame ek) #f)
      (set! (&EffectContinuation-thread ek) #f))
    (##continuation-capture
     (lambda (caller-k)
       (let* ((cst (%tc-fast))
              (caller-mc (&%TCState-mc cst))
              (caller-marks (&%TCState-marks cst))
              (caller-barriers (&%TCState-barriers cst))
              (caller-handlers (&%TCState-handlers cst))
              (base-denv (##continuation-denv caller-k))
              (rsub-k (%mc-rebase-cont-denv-from-pframe sub-k cap-pframe base-denv))
              (rprefix (%mc-clone-and-rebase-prefix-from-pframe prefix cap-pframe base-denv))
              (pframe (%MCFrame 'prompt
                                (&%HandlerFrame-tag frame)
                                #f
                                caller-k
                                caller-marks
                                caller-barriers
                                caller-handlers)))
         (set! (&%TCState-mc cst)
           (if (null? rprefix)
             (cons pframe caller-mc)
             (append rprefix (cons pframe caller-mc))))
         (set! (&%TCState-marks cst)
           (if (null? cap-marks)
             caller-marks
             (append cap-marks caller-marks)))
         (set! (&%TCState-barriers cst) caller-barriers)
         (set! (&%TCState-handlers cst)
           (if (null? cap-handlers)
             (cons frame caller-handlers)
             (append cap-handlers (cons frame caller-handlers))))
         (cond
          ((eq? v1 %ABSENT) (##continuation-return rsub-k))
          ((eq? v2 %ABSENT) (##continuation-return rsub-k v1))
          ((null? more)     (##continuation-return rsub-k v1 v2))
          (else             (##apply ##continuation-return rsub-k v1 v2 more))))))))

(def (%denv-matches-rewind? sub-k pframe)
  (and %thread-denv-slot
       (let* ((cur-denv (##unchecked-structure-ref (##current-thread) %thread-denv-slot #f #f))
              (sub-denv (##continuation-denv sub-k))
              (pek (&%MCFrame-escape-k pframe))
              (p-denv (and pek (##continuation? pek) (##continuation-denv pek))))
         (and p-denv
              (eq? (##vector-ref sub-denv 0) (##vector-ref p-denv 0))
              (eq? (##vector-ref sub-denv 0) (##vector-ref cur-denv 0))
              (eq? (##vector-ref sub-denv 5) (##vector-ref cur-denv 5))
              (eq? (##vector-ref sub-denv 6) (##vector-ref cur-denv 6))))))

(def (%resume-1 (ek :- EffectContinuation) v1)
  (let ((prev (:- (__atomic-struct-cas! ek 8 %CONT-ONE-SHOT-LIVE %CONT-ONE-SHOT-CONSUMED 3) :fixnum)))
    (unless (or (fx= prev %CONT-ONE-SHOT-LIVE)
                (fx= prev %CONT-MULTISHOT-COW))
      (%raise-consumed-continuation! 'resume "effect continuation already consumed" ek))
    ;; C-runtime one-shot stack rewind on single-value same-thread resume
    ;; whenever no dynamic parameterization change requires denv rebasing.
    (if (and (fx= prev %CONT-ONE-SHOT-LIVE)
             (null? (&EffectContinuation-prefix ek))
             (null? (&EffectContinuation-marks ek))
             (null? (&EffectContinuation-handlers ek))
             (&EffectContinuation-pframe ek)
             (eq? (&EffectContinuation-thread ek) (##current-thread))
             (%denv-matches-rewind? (&EffectContinuation-sub-k ek)
                                    (&EffectContinuation-pframe ek)))
      (let* ((sub-k (&EffectContinuation-sub-k ek))
             (pframe (&EffectContinuation-pframe ek))
             (frame (&EffectContinuation-frame ek))
             (st (%tc-fast)))
        ;; Sever heap references to sub-k before C-runtime stack rewind!
        (set! (&EffectContinuation-sub-k ek) #f)
        (set! (&EffectContinuation-pframe ek) #f)
        (set! (&EffectContinuation-frame ek) #f)
        (set! (&EffectContinuation-thread ek) #f)
        (set! (&%TCState-mc st) (cons pframe (&%TCState-mc st)))
        (set! (&%TCState-handlers st) (cons frame (&%TCState-handlers st)))
        (set! (&%TCState-rewind-escape st) (&%MCFrame-escape-k pframe))
        (set! (&%TCState-rewind-frame st) frame)
        (##continuation-try-rewind-oneshot! sub-k v1 %resume-non-tail-fallback))
      (%resume-checked ek v1 %ABSENT '() (fx= prev %CONT-ONE-SHOT-LIVE)))))

(def (%resume-multi (ek :- EffectContinuation) v1 v2 more)
  (let ((prev (:- (__atomic-struct-cas! ek 8 %CONT-ONE-SHOT-LIVE %CONT-ONE-SHOT-CONSUMED 3) :fixnum)))
    (unless (or (fx= prev %CONT-ONE-SHOT-LIVE)
                (fx= prev %CONT-MULTISHOT-COW))
      (%raise-consumed-continuation! 'resume "effect continuation already consumed" ek))
    (%resume-checked ek v1 v2 more (fx= prev %CONT-ONE-SHOT-LIVE))))

;; Fixed-arity case-lambda avoids ##apply / Gambit #!rest overhead for 0/1/2-value resume.
(def* resume
  (((ek : EffectContinuation))
   (%resume-multi ek %ABSENT %ABSENT '()))
  (((ek : EffectContinuation) v1)
   (%resume-1 ek v1))
  (((ek : EffectContinuation) v1 v2)
   (%resume-multi ek v1 v2 '()))
  (((ek : EffectContinuation) v1 v2 . more)
   (%resume-multi ek v1 v2 more)))

(def (%resume-multishot-dispatch (ek :- EffectContinuation) v1 v2 more)
  (let ((prev (:- (__atomic-struct-cas! ek 8 %CONT-ONE-SHOT-LIVE %CONT-MULTISHOT-COW 3) :fixnum)))
    (unless (or (fx= prev %CONT-ONE-SHOT-LIVE)
                (fx= prev %CONT-MULTISHOT-COW))
      (%raise-consumed-continuation! 'resume-multishot "cannot promote consumed one-shot continuation" ek))
    (%resume-checked ek v1 v2 more #f)))

(def* resume-multishot
  (((ek : EffectContinuation))
   (%resume-multishot-dispatch ek %ABSENT %ABSENT '()))
  (((ek : EffectContinuation) v1)
   (%resume-multishot-dispatch ek v1 %ABSENT '()))
  (((ek : EffectContinuation) v1 v2)
   (%resume-multishot-dispatch ek v1 v2 '()))
  (((ek : EffectContinuation) v1 v2 . more)
   (%resume-multishot-dispatch ek v1 v2 more)))

(def (%resume-checked-thunk ek thunk clear?)
  (let ((sub-k (&EffectContinuation-sub-k ek))
        (cap-pframe (&EffectContinuation-pframe ek))
        (prefix (&EffectContinuation-prefix ek))
        (cap-marks (&EffectContinuation-marks ek))
        (cap-handlers (&EffectContinuation-handlers ek))
        (frame (&EffectContinuation-frame ek)))
    (when clear?
      (set! (&EffectContinuation-sub-k ek) #f)
      (set! (&EffectContinuation-pframe ek) #f)
      (set! (&EffectContinuation-prefix ek) '())
      (set! (&EffectContinuation-marks ek) '())
      (set! (&EffectContinuation-handlers ek) '())
      (set! (&EffectContinuation-frame ek) #f)
      (set! (&EffectContinuation-thread ek) #f))
    (##continuation-capture
     (lambda (caller-k)
       (let* ((cst (%tc-fast))
              (caller-mc (&%TCState-mc cst))
              (caller-marks (&%TCState-marks cst))
              (caller-barriers (&%TCState-barriers cst))
              (caller-handlers (&%TCState-handlers cst))
              (base-denv (##continuation-denv caller-k))
              (rsub-k (%mc-rebase-cont-denv-from-pframe sub-k cap-pframe base-denv))
              (rprefix (%mc-clone-and-rebase-prefix-from-pframe prefix cap-pframe base-denv))
              (pframe (%MCFrame 'prompt
                                (&%HandlerFrame-tag frame)
                                #f
                                caller-k
                                caller-marks
                                caller-barriers
                                caller-handlers)))
         (set! (&%TCState-mc cst)
           (if (null? rprefix)
             (cons pframe caller-mc)
             (append rprefix (cons pframe caller-mc))))
         (set! (&%TCState-marks cst)
           (if (null? cap-marks)
             caller-marks
             (append cap-marks caller-marks)))
         (set! (&%TCState-barriers cst) caller-barriers)
         (set! (&%TCState-handlers cst)
           (if (null? cap-handlers)
             (cons frame caller-handlers)
             (append cap-handlers (cons frame caller-handlers))))
         (##continuation-graft rsub-k thunk))))))

(def (resume-with-thunk (ek : EffectContinuation) (thunk : :procedure))
  (let ((prev (:- (__atomic-struct-cas! ek 8 %CONT-ONE-SHOT-LIVE %CONT-ONE-SHOT-CONSUMED 3) :fixnum)))
    (unless (or (fx= prev %CONT-ONE-SHOT-LIVE)
                (fx= prev %CONT-MULTISHOT-COW))
      (%raise-consumed-continuation! 'resume-with-thunk "effect continuation already consumed" ek))
    (%resume-checked-thunk ek thunk (fx= prev %CONT-ONE-SHOT-LIVE))))

(def (resume-with-exception (ek : EffectContinuation) exc)
  (resume-with-thunk ek (lambda () (raise exc))))

;;;----------------------------------------------------------------------------
;;; Lexa O(1) Lexical Capability Handles

(defstruct EffectCapability (kind proc frame) final: #t)
(defalias effect-capability? EffectCapability?)

(def (%cap-split-handlers cur-h outer-handlers)
  (if (null? outer-handlers)
    (values cur-h '())
    (let ((top-frame (##car outer-handlers)))
      (let loop ((p cur-h) (acc '()))
        (cond
         ((null? p)
          (values #f outer-handlers))
         ((eq? (##car p) top-frame)
          (values (reverse acc) p))
         (else
          (loop (##cdr p) (cons (##car p) acc))))))))

(def (call-with-tail-capability (handler-proc : :procedure) (body-proc : :procedure))
  (let* ((st (%tc-fast))
         (outer-handlers (&%TCState-handlers st))
         ;; 3-slot modal region metadata: #(live? owner-tc outer-handlers)
         (meta (##vector #t st outer-handlers))
         (cap (EffectCapability 'tail handler-proc meta))
         (eh (##current-exception-handler))
         (entry-dw (%current-dynwind-fast)))
    (let ((res (##with-exception-handler
                (%mc-make-cleanup-eh
                 eh
                 entry-dw
                 (lambda ()
                   (let ((prev (##vector-ref meta 0)))
                     (##vector-set! meta 0 #f)
                     prev))
                 (lambda (prev)
                   (##vector-set! meta 0 prev)))
                (lambda () (body-proc cap)))))
      (##vector-set! meta 0 #f)
      res)))

(def (call-with-suspend-capability (handler-proc : :procedure) (body-proc : :procedure))
  (let* ((eff (Effect 'capability))
         (tag (make-continuation-prompt-tag 'cap-handler))
         (entry (%HandlerEntry eff 'suspend handler-proc))
         (frame (%HandlerFrame tag (list entry) #f #f))
         (cap (EffectCapability 'suspend handler-proc frame)))
    (##continuation-capture
     (lambda (escape-k)
       (let* ((st (%tc-fast))
              (saved-mc (&%TCState-mc st))
              (saved-marks (&%TCState-marks st))
              (saved-barriers (&%TCState-barriers st))
              (saved-handlers (&%TCState-handlers st))
              (pframe (%MCFrame 'prompt
                                tag
                                #f
                                escape-k
                                saved-marks
                                saved-barriers
                                saved-handlers)))
         (set! (&%TCState-mc st) (cons pframe saved-mc))
         (set! (&%TCState-handlers st) (cons frame saved-handlers))
         (%mc-return1 (%call-with-prompt-exception-guard tag (lambda () (body-proc cap)))))))))

(def (%perform-cap-dispatch (cap :- EffectCapability) a1 a2 more)
  (if (eq? (&EffectCapability-kind cap) 'tail)
    (let* ((meta (&EffectCapability-frame cap))
           (st (##thread-control-state)))
      (unless (and (##vector-ref meta 0)
                   (eq? st (##vector-ref meta 1)))
        (raise-context-error perform-cap "capability handler no longer active" cap))
      (let* ((proc (&EffectCapability-proc cap))
             (outer-handlers (##vector-ref meta 2))
             (cur-h (&%TCState-handlers st)))
        (if (eq? cur-h outer-handlers)
          (cond
           ((eq? a1 %ABSENT) (proc))
           ((eq? a2 %ABSENT) (proc a1))
           ((null? more)     (proc a1 a2))
           (else             (apply proc a1 a2 more)))
          (let-values (((prefix target-h) (%cap-split-handlers cur-h outer-handlers)))
            (if (eq? target-h cur-h)
              (cond
               ((eq? a1 %ABSENT) (proc))
               ((eq? a2 %ABSENT) (proc a1))
               ((null? more)     (proc a1 a2))
               (else             (apply proc a1 a2 more)))
              (let ((eh (##current-exception-handler))
                    (cur-dw (%current-dynwind-fast)))
                (set! (&%TCState-handlers st) target-h)
                (let ((res
                       (##with-exception-handler
                        (%mc-make-cleanup-eh
                         eh
                         cur-dw
                         (lambda ()
                           (let* ((cst (%tc-fast))
                                  (saved-h (&%TCState-handlers cst)))
                             (set! (&%TCState-handlers cst)
                               (if (eq? saved-h target-h)
                                 cur-h
                                 (if prefix (append prefix saved-h) saved-h)))
                             saved-h))
                         (lambda (saved-h)
                           (set! (&%TCState-handlers (%tc-fast)) saved-h)))
                        (lambda ()
                          (cond
                           ((eq? a1 %ABSENT) (proc))
                           ((eq? a2 %ABSENT) (proc a1))
                           ((null? more)     (proc a1 a2))
                           (else             (apply proc a1 a2 more)))))))
                  (let* ((cst (%tc-fast))
                         (after-h (&%TCState-handlers cst)))
                    (set! (&%TCState-handlers cst)
                      (if (eq? after-h target-h)
                        cur-h
                        (if prefix (append prefix after-h) after-h))))
                  res)))))))
    (let* ((st (%tc-fast))
           (frame (&EffectCapability-frame cap))
           (tag (&%HandlerFrame-tag frame))
           (proc (&EffectCapability-proc cap))
           (mc (&%TCState-mc st))
           (handlers (&%TCState-handlers st)))
      (if (and (pair? mc)
               (eq? (&%MCFrame-kind (##car mc)) 'prompt)
               (eq? (&%MCFrame-tag (##car mc)) tag)
               (not (%barrier-between? (&%TCState-barriers st)
                                       (&%MCFrame-barriers (##car mc)))))
        (if (null? more)
          (%perform-capture-fast! st frame proc a1 a2)
          (let* ((pframe (##car mc))
                 (rest (##cdr mc))
                 (cap-marks (%list-prefix-until (&%TCState-marks st)
                                                (&%MCFrame-marks pframe)))
                 (cap-handlers (%handlers-prefix-before handlers frame))
                 (escape-k (&%MCFrame-escape-k pframe)))
            (##continuation-capture
             (lambda (sub-k)
               (let ((ek (EffectContinuation
                          sub-k pframe '() cap-marks cap-handlers frame (current-thread)
                          %CONT-ONE-SHOT-LIVE)))
                 (set! (&%TCState-mc st) rest)
                 (set! (&%TCState-marks st) (&%MCFrame-marks pframe))
                 (set! (&%TCState-barriers st) (&%MCFrame-barriers pframe))
                 (set! (&%TCState-handlers st) (&%MCFrame-handlers pframe))
                 (##continuation-graft escape-k ##apply proc
                                       (cons ek (cons a1 (cons a2 more)))))))))
        (let-values (((prefix pframe rest) (%mc-split-at-tag mc tag)))
          (unless pframe
            (raise-context-error perform-cap "capability prompt not active"))
          (when (%barrier-between? (&%TCState-barriers st) (&%MCFrame-barriers pframe))
            (raise-context-error perform-cap "cannot suspend across continuation barrier"))
          (let ((cap-marks (%list-prefix-until (&%TCState-marks st) (&%MCFrame-marks pframe)))
                (cap-handlers (%handlers-prefix-before handlers frame))
                (escape-k (&%MCFrame-escape-k pframe)))
            (##continuation-capture
             (lambda (sub-k)
               (let ((ek (EffectContinuation
                          sub-k pframe prefix cap-marks cap-handlers frame (current-thread)
                          %CONT-ONE-SHOT-LIVE)))
                 (set! (&%TCState-mc st) rest)
                 (set! (&%TCState-marks st) (&%MCFrame-marks pframe))
                 (set! (&%TCState-barriers st) (&%MCFrame-barriers pframe))
                 (set! (&%TCState-handlers st) (&%MCFrame-handlers pframe))
                 (cond
                  ((eq? a1 %ABSENT) (##continuation-graft escape-k proc ek))
                  ((eq? a2 %ABSENT) (##continuation-graft escape-k proc ek a1))
                  ((null? more)     (##continuation-graft escape-k proc ek a1 a2))
                  (else             (##continuation-graft escape-k ##apply proc
                                                          (cons ek (cons a1 (cons a2 more)))))))))))))))

(def* perform-cap
  (((cap : EffectCapability))
   (%perform-cap-dispatch cap %ABSENT %ABSENT '()))
  (((cap : EffectCapability) a1)
   (%perform-cap-dispatch cap a1 %ABSENT '()))
  (((cap : EffectCapability) a1 a2)
   (%perform-cap-dispatch cap a1 a2 '()))
  (((cap : EffectCapability) a1 a2 . more)
   (%perform-cap-dispatch cap a1 a2 more)))

;;;----------------------------------------------------------------------------
;;; with-handler Syntax

(defsyntax (with-handler stx)
  (syntax-case stx ()
    ((_ (clause ...) body ...)
     (let loop ((cs (syntax->list #'(clause ...)))
                (entries '())
                (ret-fn #'#f))
       (if (null? cs)
         (with-syntax (((entry-expr ...) (reverse entries))
                       (ret-expr ret-fn))
           #'(%call-with-handler-entries
              (list entry-expr ...)
              ret-expr
              (lambda () body ...)))
         (syntax-case (car cs) ()
           ((return: (x) rbody ...)
            (loop (cdr cs) entries #'(lambda (x) rbody ...)))
           ((tail: (eff args ...) hbody ...)
            (loop (cdr cs)
                  (cons #'(%make-handler-entry eff 'tail (lambda (args ...) hbody ...))
                        entries)
                  ret-fn))
           (((eff args ...) hbody ...)
            (loop (cdr cs)
                  (cons #'(%make-handler-entry eff 'suspend (lambda (args ...) hbody ...))
                        entries)
                  ret-fn))))))))
