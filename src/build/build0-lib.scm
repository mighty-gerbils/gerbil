(define default-gambit-gsc
  (path-expand "bin/gsc"
               (getenv "GERBIL_BUILD_PREFIX" (path-expand "~~"))))

(define (gambit-gsc)
  (getenv "GERBIL_GSC" default-gambit-gsc))

(define (displayln . args)
  (for-each display args)
  (newline)
  (force-output))

(define (gerbil-build-cores)
  (let* ((val (getenv "GERBIL_BUILD_CORES" #f))
         (n (and val (string->number val))))
    (if (and (integer? n) (> n 0)) n (max 1 (##core-count)))))

(define (read-all-as-lines port)
  (let loop ((lines '()))
    (let ((line (read-line port)))
      (if (string? line)
        (loop (cons line lines))
        (reverse lines)))))

;; Return #t iff form is a pure (begin ...) / (load-module "<str>") loader expression.
(define (pure-loader-expr? form)
  (and (pair? form)
       (cond
        ((eq? (car form) 'load-module)
         (and (pair? (cdr form))
              (string? (cadr form))
              (null? (cddr form))))
        ((eq? (car form) 'begin)
         (let loop ((rest (cdr form)))
           (cond
            ((null? rest) #t)
            ((pair? rest)
             (and (pure-loader-expr? (car rest))
                  (loop (cdr rest))))
            (else #f))))
        (else #f))))

;; Return #t iff path contains only (declare ...) and pure (begin ... (load-module ...))
;; forms (no definitions or runtime code), so boot-gxi can load it directly from .scm.
(define (pure-loader-scm? path)
  (call-with-input-file path
    (lambda (port)
      (let loop ((saw-loader? #f))
        (let ((form (read port)))
          (cond
           ((eof-object? form) saw-loader?)
           ((and (pair? form) (eq? (car form) 'declare))
            (loop saw-loader?))
           ((pure-loader-expr? form)
            (loop #t))
           (else #f)))))))

;; Return #t iff path ends with ~<N>.scm for a positive integer phase N > 0.
(define (phi-scm? path)
  (let* ((len (string-length path))
         (has-scm? (and (>= len 6)
                        (string=? (substring path (- len 4) len) ".scm"))))
    (and has-scm?
         (let ((end (- len 4)))
           (let loop ((i (- end 1)))
             (cond
              ((< i 0) #f)
              ((char=? (string-ref path i) #\~)
               (let ((n (string->number (substring path (+ i 1) end))))
                 (and (integer? n) (> n 0))))
              ((char=? (string-ref path i) #\/) #f)
              (else (loop (- i 1)))))))))

(define (merge-sort-desc lst key-fn)
  (define (merge a b)
    (cond
     ((null? a) b)
     ((null? b) a)
     ((>= (car (car a)) (car (car b)))
      (cons (car a) (merge (cdr a) b)))
     (else
      (cons (car b) (merge a (cdr b))))))
  (define (msort xs n)
    (if (<= n 1)
      xs
      (let* ((half (quotient n 2))
             (left (let take ((k half) (r xs) (acc '()))
                     (if (= k 0) (reverse acc) (take (- k 1) (cdr r) (cons (car r) acc)))))
             (right (list-tail xs half)))
        (merge (msort left half) (msort right (- n half))))))
  (let ((keyed (map (lambda (x) (cons (key-fn x) x)) lst)))
    (map cdr (msort keyed (length keyed)))))

(define (sort-by-size-desc paths)
  (merge-sort-desc paths (lambda (p) (file-info-size (file-info p)))))

;; Persistent gsc -i worker loop: resets Gambit compiler state before each
;; compile-file request and returns a structured (stage0-result seq status diag)
;; record on its original protocol output port.
(define stage0-worker-loop-expr
  (string-append
   "(let ((proto-in (current-input-port))"
   "      (proto-out (current-output-port))"
   "      (saved-cte ##interaction-cte)"
   "      (saved-features (##cond-expand-features))"
   "      (saved-rt (##readtable-copy (current-readtable)))"
   "      (saved-dir (current-directory)))"
   "  (let loop ()"
   "    (let ((req (read proto-in)))"
   "      (if (pair? req)"
   "        (let* ((seq (car req))"
   "               (modf (cadr req))"
   "               (compile-opts (caddr req))"
   "               (cc-opts (cadddr req))"
   "               (diag-port (open-output-string))"
   "               (status"
   "                (dynamic-wind"
   "                  (lambda () #f)"
   "                  (lambda ()"
   "                    (set! ##interaction-cte saved-cte)"
   "                    (##cond-expand-features saved-features)"
   "                    (current-readtable (##readtable-copy saved-rt))"
   "                    (current-directory saved-dir)"
   "                    (with-exception-catcher"
   "                      (lambda (exn)"
   "                        (display-exception exn diag-port)"
   "                        (quote err))"
   "                      (lambda ()"
   "                        (parameterize ((current-output-port diag-port))"
   "                          (if (compile-file modf options: compile-opts cc-options: cc-opts)"
   "                            (quote ok)"
   "                            (quote err))))))"
   "                  (lambda ()"
   "                    (set! ##interaction-cte saved-cte)"
   "                    (##cond-expand-features saved-features)"
   "                    (current-readtable (##readtable-copy saved-rt))"
   "                    (current-directory saved-dir)))))"
   "          (write (list (quote stage0-result) seq status (get-output-string diag-port)) proto-out)"
   "          (newline proto-out)"
   "          (force-output proto-out)"
   "          (if (eq? status (quote ok))"
   "            (loop)"
   "            (exit 1)))))))"))

;; Compile a queue of .scm files across N persistent gsc -i workers.
;; Stops dispatching on first failure, cleanly shuts down and reaps all workers,
;; and raises an error so build0.scm never exits 0 on a failed compilation.
(define (parallel-compile-stage0 queue job-spec-fn)
  (let* ((max-workers (min (gerbil-build-cores) (length queue)))
         (mu (make-mutex 'stage0-queue))
         (pending queue)
         (next-seq 0)
         (first-error #f))
    (define (pop-next!)
      (mutex-lock! mu)
      (let ((item (if (or first-error (null? pending))
                    #f
                    (let ((hd (car pending)))
                      (set! pending (cdr pending))
                      (set! next-seq (+ next-seq 1))
                      (cons next-seq hd)))))
        (mutex-unlock! mu)
        item))
    (define (record-error! err)
      (mutex-lock! mu)
      (if (not first-error)
        (set! first-error err))
      (mutex-unlock! mu))
    (define (log-line! . args)
      (mutex-lock! mu)
      (apply displayln args)
      (mutex-unlock! mu))
    (define (run-worker)
      (let ((proc (open-process
                   (list path: (gambit-gsc)
                         arguments: (list "-i"
                                          "-e" "(include \"~~lib/_gambit#.scm\")"
                                          "-e" stage0-worker-loop-expr)
                         stdin-redirection: #t
                         stdout-redirection: #t
                         stderr-redirection: #f))))
        (dynamic-wind
          (lambda () #f)
          (lambda ()
            (let loop ()
              (let ((job (pop-next!)))
                (if job
                  (let* ((seq (car job))
                         (modf (cdr job))
                         (spec (job-spec-fn modf))
                         (compile-opts (car spec))
                         (cc-opts (cdr spec)))
                    (log-line! "... compile " modf)
                    (write (list seq modf compile-opts cc-opts) proc)
                    (newline proc)
                    (force-output proc)
                    (let ((reply
                           (let read-loop ()
                             (let ((line (read-line proc)))
                               (cond
                                ((eof-object? line) line)
                                ((and (>= (string-length line) 15)
                                      (string=? (substring line 0 15) "(stage0-result "))
                                 (call-with-input-string line read))
                                (else
                                 (mutex-lock! mu)
                                 (display line (current-error-port))
                                 (newline (current-error-port))
                                 (force-output (current-error-port))
                                 (mutex-unlock! mu)
                                 (read-loop)))))))
                      (if (and (pair? reply)
                               (eq? (car reply) 'stage0-result)
                               (eqv? (cadr reply) seq))
                        (let ((status (caddr reply))
                              (diag (cadddr reply)))
                          (if (and (string? diag) (> (string-length diag) 0))
                            (begin
                              (mutex-lock! mu)
                              (display diag (current-error-port))
                              (force-output (current-error-port))
                              (mutex-unlock! mu)))
                          (if (eq? status 'ok)
                            (loop)
                            (record-error! (list "Compilation error; gsc failed" modf))))
                        (record-error! (list "Compilation error; unexpected gsc worker reply" modf reply)))))))))
          (lambda ()
            (close-output-port proc)
            (let ((status (process-status proc)))
              (close-input-port proc)
              (if (and (not (zero? status)) (not first-error))
                (record-error! (list "Compilation error; gsc worker exited nonzero" status))))))))
    (if (> max-workers 0)
      (let ((threads
             (let loop ((i 0) (acc '()))
               (if (= i max-workers)
                 acc
                 (let ((th (make-thread run-worker (list 'stage0-worker i))))
                   (thread-start! th)
                   (loop (+ i 1) (cons th acc)))))))
        (for-each thread-join! threads)
        (if first-error
          (apply error first-error))))))
