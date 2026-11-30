;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; :std/db/sqlite unit-test
(import :std/build-config)
(cond-expand
  (config-have-sqlite
   (import :std/test
           :std/iter
           :std/error
           :std/sync/barrier
           ./interface
           ./db
           ./sqlite)
   (export sqlite-test test-setup! test-cleanup!)

   (def (collect q)
     (for/collect (x q) x))

   (def db #f)
   (def (test-setup!)
     (set! db (new-db (sqlite-open ":memory:"))))
   (def (test-cleanup!)
     (DB-close db))

   (def sqlite-test
     (test-suite ":std/db/sqlite"
       (test-case "prepare table"
         (using (stmt (DB-prepare db "CREATE TABLE Users (FirstName VARCHAR, LastName VARCHAR, Secret VARCHAR)")
                      : Statement)
           (check (stmt.exec!) => #!void)
           (stmt.close))

         (using (stmt (DB-prepare db "INSERT INTO Users (FirstName, LastName, Secret) VALUES (?, ?, ?)")
                      : Statement)
           (stmt.bind! '("John" "Smith" "very secret"))
           (check (stmt.exec!) => #!void)
           (stmt.bind! '("Marc" "Smith" "oh so secret"))
           (check (stmt.exec!) => #!void)
           (stmt.close)))

       (test-case "read and modify table"
         (using (stmt (DB-prepare db "SELECT * FROM Users")
                      : Statement)
           (check (collect (stmt.query))
                  => '(#("John" "Smith" "very secret")
                       #("Marc" "Smith" "oh so secret")))
           (stmt.close))

         (using (stmt (DB-prepare db "SELECT * FROM Users WHERE FirstName = ?")
                      : Statement)
           (stmt.bind! '("John"))
           (check (collect (stmt.query))
                  => '(#("John" "Smith" "very secret")))
           (stmt.close))

         (using (stmt (DB-prepare db "DELETE FROM Users WHERE FirstName = ?")
                      : Statement)
           (stmt.bind! '("Marc"))
           (check (stmt.exec!) => #!void)
           (stmt.close))

         (using (stmt (DB-prepare db "SELECT * FROM Users")
                      : Statement)
           (check (collect (stmt.query))
                  => '(#("John" "Smith" "very secret")))
           (stmt.close)))

       (test-case "SMP concurrent prepare/query/bind vs close storm (zero double-free/UAF)"
         (let* ((vm-cores (##current-vm-processor-count))
                (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                               (let ((v (and s (string->number s))))
                                 (if (and (fixnum? v) (fx> v 0)) v 0))))
                (cores (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
                (nworkers (fx* 2 cores)))
           ;; A. Concurrent statement bind/exec/query/reset vs concurrent statement-close
           (let loop ((round 0))
             (when (fx< round 8)
               (let* ((d (new-db (sqlite-open ":memory:")))
                      (init-stmt (DB-prepare d "CREATE TABLE T (k INTEGER, v TEXT)")))
                 (unwind-protect
                   (begin
                     (Statement-exec! init-stmt)
                     (Statement-close init-stmt)
                     (let* ((ins (DB-prepare d "INSERT INTO T VALUES (1, 'ok')"))
                            (sel (DB-prepare d "SELECT k, v FROM T"))
                            (bar (make-barrier (fx+ nworkers 1)))
                            (workers
                             (let mk ((i 0) (acc []))
                               (if (fx< i nworkers)
                                 (mk (fx+ i 1)
                                     (cons
                                      (spawn/name `(smp-sqlite-stmt ,round ,i)
                                        (lambda ()
                                          (barrier-post! bar)
                                          (barrier-wait! bar)
                                          (with-catch
                                           (lambda (e)
                                             (unless (or (ContractViolation? e) (SQLError? e))
                                               (raise e)))
                                           (lambda ()
                                             (case (fxmodulo i 4)
                                               ((0) (Statement-exec! ins))
                                               ((1)
                                                (let ((q (Statement-query sel)))
                                                  (ignore-errors (Query-fetch! q))
                                                  (Query-close q)))
                                               ((2) (Statement-close sel))
                                               (else (Statement-close ins)))))
                                          'ok))
                                      acc))
                                 acc))))
                       (barrier-post! bar)
                       (barrier-wait! bar)
                       (for-each (lambda (th) (check (thread-join! th 5.0) => 'ok)) workers)
                       (Statement-close ins)
                       (Statement-close sel)))
                   (DB-close d)))
               (loop (fx+ round 1))))
           ;; B. Concurrent DB-prepare vs DB-close storm
           (let loop ((round 0))
             (when (fx< round 8)
               (let* ((d (new-db (sqlite-open ":memory:")))
                      (bar (make-barrier (fx+ nworkers 1)))
                      (workers
                       (let mk ((i 0) (acc []))
                         (if (fx< i nworkers)
                           (mk (fx+ i 1)
                               (cons
                                (spawn/name `(smp-sqlite-db ,round ,i)
                                  (lambda ()
                                    (barrier-post! bar)
                                    (barrier-wait! bar)
                                    (with-catch
                                     (lambda (e)
                                       (unless (or (ContractViolation? e) (SQLError? e))
                                         (raise e)))
                                     (lambda ()
                                       (case (fxmodulo i 5)
                                         ((0) (DB-close d))
                                         ((1)
                                          (let ((s (DB-prepare d "SELECT 1")))
                                            (Statement-close s)))
                                         ((2) (DB-query d "SELECT 1" []))
                                         ((3) (DB-exec! d "SELECT 1" []))
                                         (else
                                          (ignore-errors (DB-begin! d))
                                          (ignore-errors (DB-abort! d))))))
                                    'ok))
                                acc))
                           acc))))
                 (barrier-post! bar)
                 (barrier-wait! bar)
                 (for-each (lambda (th) (check (thread-join! th 5.0) => 'ok)) workers)
                 (DB-close d))
               (loop (fx+ round 1))))))))))
