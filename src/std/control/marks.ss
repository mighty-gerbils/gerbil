;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; SRFI-226 Continuation Marks (O(1) Per-Thread Slot + ##tail-call-with-r0)

(import :std/error
        :std/sync/atomic
        :gerbil/runtime/gambit
        ./state
        ./prompt)
(export #t)

(def %tail-call-with-r0-prim
  (let ((gv (##global-var-ref (##make-global-var '##tail-call-with-r0))))
    (if (##unbound? gv) #f gv)))

(def %mark-pop-ra #f)

(def (%alist-replace alist key val)
  (let loop ((xs alist) (acc '()))
    (cond
     ((null? xs) (cons (cons key val) (reverse acc)))
     ((eq? (caar xs) key)
      (append (reverse acc) (cons (cons key val) (cdr xs))))
     (else
      (loop (cdr xs) (cons (car xs) acc))))))

(def (%alist-replace-many alist kv-list)
  (let loop ((kvs kv-list) (cur alist))
    (if (null? kvs)
      cur
      (let ((kv (##car kvs)))
        (loop (##cdr kvs) (%alist-replace cur (##car kv) (##cdr kv)))))))

(def (%mark-pop-frame res)
  (let* ((st (%tc-current))
         (ms (&%TCState-marks st)))
    (when (pair? ms)
      (set! (&%TCState-marks st) (##cdr ms)))
    res))

;; Mutable binding prevents `gxc -O` from inlining `%mark-push-and-run!` into
;; `%mark-dispatch` / `%marks-dispatch`, ensuring `with-continuation-mark` and
;; `with-continuation-marks` share a single canonical `%mark-pop-ra` return
;; address for O(1) tail-position mark replacement.
(def %mark-push-and-run! #f)
(set! %mark-push-and-run!
  (lambda (thunk)
    (let ((eh (##current-exception-handler))
          (entry-dw (%current-dynwind)))
      (##with-exception-handler
       (%mc-make-cleanup-eh
        eh
        entry-dw
        (lambda ()
          (let* ((cst (%tc-current))
                 (saved (&%TCState-marks cst)))
            (when (pair? saved)
              (set! (&%TCState-marks cst) (##cdr saved)))
            saved))
        (lambda (saved)
          (set! (&%TCState-marks (%tc-current)) saved)))
       (lambda ()
         (%mark-pop-frame (thunk)))))))

(def (%mark-dispatch caller-r0 kv thunk)
  (let* ((st (%tc-current))
         (ms (&%TCState-marks st))
         (key (##car kv))
         (val (##cdr kv)))
    (if (and %mark-pop-ra (eq? caller-r0 %mark-pop-ra) (pair? ms))
      (begin
        (set! (&%TCState-marks st) (cons (%alist-replace (##car ms) key val) (##cdr ms)))
        (thunk))
      (begin
        (set! (&%TCState-marks st) (cons (list (cons key val)) ms))
        (%mark-push-and-run! thunk)))))

(def (%marks-dispatch caller-r0 kv-list thunk)
  (if (null? kv-list)
    (thunk)
    (let* ((st (%tc-current))
           (ms (&%TCState-marks st)))
      (if (and %mark-pop-ra (eq? caller-r0 %mark-pop-ra) (pair? ms))
        (begin
          (set! (&%TCState-marks st) (cons (%alist-replace-many (##car ms) kv-list) (##cdr ms)))
          (thunk))
        (begin
          (set! (&%TCState-marks st) (cons (%alist-replace-many '() kv-list) ms))
          (%mark-push-and-run! thunk))))))

(def (call-with-continuation-mark key val (thunk : :procedure))
  (if %tail-call-with-r0-prim
    (%tail-call-with-r0-prim %mark-dispatch (cons key val) thunk)
    (let* ((st (%tc-current))
           (ms (&%TCState-marks st))
           (eh (##current-exception-handler))
           (entry-dw (%current-dynwind)))
      (set! (&%TCState-marks st) (cons (list (cons key val)) ms))
      (call-with-values
        (lambda ()
          (##with-exception-handler
           (%mc-make-cleanup-eh
            eh
            entry-dw
            (lambda ()
              (let* ((cst (%tc-current))
                     (saved (&%TCState-marks cst)))
                (when (pair? saved)
                  (set! (&%TCState-marks cst) (##cdr saved)))
                saved))
            (lambda (saved)
              (set! (&%TCState-marks (%tc-current)) saved)))
           thunk))
        (lambda vals
          (let ((cst (%tc-current)))
            (when (pair? (&%TCState-marks cst))
              (set! (&%TCState-marks cst) (##cdr (&%TCState-marks cst)))))
          (apply values vals))))))

(def (call-with-continuation-marks kv-list (thunk : :procedure))
  (if (null? kv-list)
    (thunk)
    (if %tail-call-with-r0-prim
      (%tail-call-with-r0-prim %marks-dispatch kv-list thunk)
      (let* ((st (%tc-current))
             (ms (&%TCState-marks st))
             (eh (##current-exception-handler))
             (entry-dw (%current-dynwind)))
        (set! (&%TCState-marks st) (cons (%alist-replace-many '() kv-list) ms))
        (call-with-values
          (lambda ()
            (##with-exception-handler
             (%mc-make-cleanup-eh
              eh
              entry-dw
              (lambda ()
                (let* ((cst (%tc-current))
                       (saved (&%TCState-marks cst)))
                  (when (pair? saved)
                    (set! (&%TCState-marks cst) (##cdr saved)))
                  saved))
              (lambda (saved)
                (set! (&%TCState-marks (%tc-current)) saved)))
             thunk))
          (lambda vals
            (let ((cst (%tc-current)))
              (when (pair? (&%TCState-marks cst))
                (set! (&%TCState-marks cst) (##cdr (&%TCState-marks cst)))))
            (apply values vals)))))))

(when %tail-call-with-r0-prim
  (call-with-continuation-mark
   '%srfi226-init
   #t
   (lambda ()
     (%tail-call-with-r0-prim
      (lambda (r0 _ __) (set! %mark-pop-ra r0))
      #f
      #f))))

(defrule (with-continuation-mark key val expr)
  (call-with-continuation-mark key val (lambda () expr)))

(defrule (with-continuation-marks ((key val) ...) body ...)
  (call-with-continuation-marks (list (cons key val) ...) (lambda () body ...)))

(def (current-continuation-marks (tag : ContinuationPromptTag := %default-prompt-tag))
  => ContinuationMarkSet
  (let ((st (##thread-control-state)))
    (if (not (%TCState? st))
      (%make-mark-set '() '())
      (let ((mc (&%TCState-mc st))
            (ms (&%TCState-marks st)))
        (let-values (((prefix pframe rest) (%mc-split-at-tag mc tag)))
          (if pframe
            (let ((stop (&%MCFrame-marks pframe)))
              (%make-mark-set (%list-prefix-until ms stop)
                              (%mc-extract-prompt-stops prefix stop)))
            (%make-mark-set ms
                            (%mc-extract-prompt-stops mc '()))))))))

(def (continuation-marks cont (tag : ContinuationPromptTag := %default-prompt-tag))
  => ContinuationMarkSet
  (cond
   ((ContinuationMarkSet? cont)
    (%make-mark-set (%mark-set-slice-frames cont tag)
                    (&ContinuationMarkSet-prompts cont)))
   (else
    (let ((m (%lookup-cont-meta cont)))
      (if m
        (let ((sb (&%ContMeta-state-box m)))
          (if (and sb
                   (fx= (atomic-fxbox-ref sb (memory-order acquire))
                        %CONT-ONE-SHOT-CONSUMED))
            (%make-mark-set '() '())
            (let ((full (%make-mark-set (unbox (&%ContMeta-marks-box m))
                                        (unbox (&%ContMeta-stops-box m)))))
              (%make-mark-set (%mark-set-slice-frames full tag)
                              (&ContinuationMarkSet-prompts full)))))
        (current-continuation-marks tag))))))

(def (continuation-mark-set->list mark-set key (tag : ContinuationPromptTag := %default-prompt-tag))
  => :list
  (let ((frames (if (ContinuationMarkSet? mark-set)
                  (%mark-set-slice-frames mark-set tag)
                  (%mark-set-slice-frames (current-continuation-marks tag) tag))))
    (let loop ((fs frames) (acc '()))
      (if (null? fs)
        (reverse acc)
        (let ((entry (assq key (##car fs))))
          (loop (##cdr fs)
                (if entry (cons (##cdr entry) acc) acc)))))))

(def (continuation-mark-set->list* mark-set key-list (none-v : :t := #f) (tag : ContinuationPromptTag := %default-prompt-tag))
  => :list
  (let ((frames (if (ContinuationMarkSet? mark-set)
                  (%mark-set-slice-frames mark-set tag)
                  (%mark-set-slice-frames (current-continuation-marks tag) tag)))
        (n (length key-list)))
    (let loop ((fs frames) (acc '()))
      (if (null? fs)
        (reverse acc)
        (let ((alist (##car fs))
              (vec (make-vector n none-v))
              (found? #f))
          (let kloop ((ks key-list) (i 0))
            (when (pair? ks)
              (let ((entry (assq (##car ks) alist)))
                (when entry
                  (vector-set! vec i (##cdr entry))
                  (set! found? #t)))
              (kloop (##cdr ks) (fx+ i 1))))
          (loop (##cdr fs)
                (if found? (cons vec acc) acc)))))))

(def (continuation-mark-set-first mark-set key (none-v : :t := #f) (tag : ContinuationPromptTag := %default-prompt-tag))
  (let ((frames (if (ContinuationMarkSet? mark-set)
                  (%mark-set-slice-frames mark-set tag)
                  (%mark-set-slice-frames (current-continuation-marks tag) tag))))
    (let loop ((fs frames))
      (if (null? fs)
        none-v
        (let ((entry (assq key (##car fs))))
          (if entry
            (##cdr entry)
            (loop (##cdr fs))))))))

(def (continuation-mark-set->iterator mark-set key-list (none-v : :t := #f) (tag : ContinuationPromptTag := %default-prompt-tag))
  (let ((frames (if (ContinuationMarkSet? mark-set)
                  (%mark-set-slice-frames mark-set tag)
                  (%mark-set-slice-frames (current-continuation-marks tag) tag)))
        (n (length key-list)))
    (letrec ((make-iter
              (lambda (fs)
                (lambda ()
                  (let loop ((cur fs))
                    (if (null? cur)
                      (values #f (make-iter '()))
                      (let ((alist (##car cur))
                            (vec (make-vector n none-v))
                            (found? #f))
                        (let kloop ((ks key-list) (i 0))
                          (when (pair? ks)
                            (let ((entry (assq (##car ks) alist)))
                              (when entry
                                (vector-set! vec i (##cdr entry))
                                (set! found? #t)))
                            (kloop (##cdr ks) (fx+ i 1))))
                        (if found?
                          (values vec (make-iter (##cdr cur)))
                          (loop (##cdr cur))))))))))
      (make-iter frames))))

(def (call-with-immediate-continuation-mark key (proc : :procedure) (default : :t := #f))
  (let ((st (##thread-control-state)))
    (if (or (not (%TCState? st)) (null? (&%TCState-marks st)))
      (proc default)
      (let ((entry (assq key (##car (&%TCState-marks st)))))
        (proc (if entry (##cdr entry) default))))))
