;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; SRFI-226 Continuation Marks (O(1) Per-Thread Slot + ##tail-call-with-r0)

(import :std/error
        :gerbil/runtime/gambit
        ./state)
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

(def (%mark-pop-frame res)
  (let* ((st (%tc-current))
         (ms (&%TCState-marks st)))
    (when (pair? ms)
      (set! (&%TCState-marks st) (##cdr ms)))
    res))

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
             (%mark-pop-frame (thunk)))))))))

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

(def (current-continuation-marks (tag : ContinuationPromptTag := %default-prompt-tag))
  => ContinuationMarkSet
  (let ((st (##thread-control-state)))
    (if (not (%TCState? st))
      (ContinuationMarkSet '())
      (let-values (((prefix pframe rest) (%mc-split-at-tag (&%TCState-mc st) tag)))
        (if pframe
          (ContinuationMarkSet (%list-prefix-until (&%TCState-marks st) (&%MCFrame-marks pframe)))
          (ContinuationMarkSet (&%TCState-marks st)))))))

(def (continuation-marks cont (tag : ContinuationPromptTag := %default-prompt-tag))
  => ContinuationMarkSet
  (if (ContinuationMarkSet? cont)
    cont
    (current-continuation-marks tag)))

(def (continuation-mark-set->list mark-set key (tag : ContinuationPromptTag := %default-prompt-tag))
  => :list
  (let ((frames (if (ContinuationMarkSet? mark-set)
                  (&ContinuationMarkSet-frames mark-set)
                  (&ContinuationMarkSet-frames (current-continuation-marks tag)))))
    (let loop ((fs frames) (acc '()))
      (if (null? fs)
        (reverse acc)
        (let ((entry (assq key (##car fs))))
          (loop (##cdr fs)
                (if entry (cons (##cdr entry) acc) acc)))))))

(def (continuation-mark-set->list* mark-set key-list (none-v : :t := #f) (tag : ContinuationPromptTag := %default-prompt-tag))
  => :list
  (let ((frames (if (ContinuationMarkSet? mark-set)
                  (&ContinuationMarkSet-frames mark-set)
                  (&ContinuationMarkSet-frames (current-continuation-marks tag))))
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
                  (&ContinuationMarkSet-frames mark-set)
                  (&ContinuationMarkSet-frames (current-continuation-marks tag)))))
    (let loop ((fs frames))
      (if (null? fs)
        none-v
        (let ((entry (assq key (##car fs))))
          (if entry
            (##cdr entry)
            (loop (##cdr fs))))))))

(def (call-with-immediate-continuation-mark key (proc : :procedure) (default : :t := #f))
  (let ((st (##thread-control-state)))
    (if (or (not (%TCState? st)) (null? (&%TCState-marks st)))
      (proc default)
      (let ((entry (assq key (##car (&%TCState-marks st)))))
        (proc (if entry (##cdr entry) default))))))
