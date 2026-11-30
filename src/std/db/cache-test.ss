;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Prepared statement checkout and return tests
(import :std/build-config)
(cond-expand
 (config-have-sqlite
  (import :std/test
          :std/error
          :std/iter
          :std/sync/barrier
          ./interface
          ./db
          ./sqlite
          ./cache)
  (export cache-test)

  (def cache-test
    (test-suite "statement cache"
      (test-case "put resets and clears; get exclusively borrows"
        (let* ((db (new-db (sqlite-open ":memory:")))
               (cache (StatementCache db))
               (sql "SELECT ?")
               (first #f) (second #f))
          (unwind-protect
            (begin
              (set! first (statement-cache-get cache sql))
              (Statement-bind! first [42])
              (check (for/collect (value (Statement-query first)) value) => [42])
              (statement-cache-put cache sql first)
              (let (reused (statement-cache-get cache sql))
                (check (eq? reused first) => #t)
                ;; SQLite treats an unbound parameter as NULL: put cleared 42.
                (check (for/collect (value (Statement-query reused)) value) => [#f]))
              (set! second (statement-cache-get cache sql))
              (check (eq? first second) => #f)
              (statement-cache-put cache sql first)
              (statement-cache-put cache sql second)
              ;; Returning another instance of the same SQL closes the displaced one.
              (check-exception (Statement-bind! first [1]) ContractViolation?)
              (let (reused (statement-cache-get cache sql))
                (check (eq? reused second) => #t)
                (statement-cache-put cache sql reused)))
            (begin
              (when first (Statement-close first))
              (when second (Statement-close second))
              (statement-cache-close cache)
              (DB-close db)))))

      (test-case "SMP concurrent StatementCache borrow/exec/put vs close storm"
        (let* ((vm-cores (##current-vm-processor-count))
               (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                              (let ((v (and s (string->number s))))
                                (if (and (fixnum? v) (fx> v 0)) v 0))))
               (cores (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
               (nworkers (fx* 2 cores)))
          (let loop ((round 0))
            (when (fx< round 8)
              (let* ((db (new-db (sqlite-open ":memory:")))
                     (cache (StatementCache db))
                     (sql "SELECT ? + 1")
                     (bar (make-barrier (fx+ nworkers 1)))
                     (workers
                      (let mk ((i 0) (acc []))
                        (if (fx< i nworkers)
                          (mk (fx+ i 1)
                              (cons
                               (spawn/name `(smp-stmt-cache ,round ,i)
                                 (lambda ()
                                   (barrier-post! bar)
                                   (barrier-wait! bar)
                                   (if (fx= i 0)
                                     (begin
                                       (thread-sleep! 0.002)
                                       (statement-cache-close cache))
                                     (let lp ((k 0))
                                       (when (fx< k 8)
                                         (with-catch
                                          (lambda (e)
                                            (unless (or (io-closed-error? e)
                                                        (ContractViolation? e)
                                                        (SQLError? e))
                                              (raise e)))
                                          (lambda ()
                                            (let ((stmt (statement-cache-get cache sql)))
                                              (unwind-protect
                                                (begin
                                                  (Statement-bind! stmt [i])
                                                  (let ((rows (for/collect (v (Statement-query stmt)) v)))
                                                    (check rows => [(fx+ i 1)])))
                                                (ignore-errors (statement-cache-put cache sql stmt))))))
                                         (lp (fx+ k 1)))))
                                   'ok))
                               acc))
                          acc))))
                (unwind-protect
                  (begin
                    (barrier-post! bar)
                    (barrier-wait! bar)
                    (for-each (lambda (th) (check (thread-join! th 10.0) => 'ok)) workers))
                  (begin
                    (ignore-errors (statement-cache-close cache))
                    (ignore-errors (DB-close db)))))
              (loop (fx+ round 1))))))))))
