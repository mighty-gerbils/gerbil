;;; -*- Gerbil -*-
;;; © vyzo
;;; DB implementation
(import :std/error
        :std/interface
        :std/io/interface
        :std/iter
        ./interface)
(export new-db)

(defclass database
  ((driver :- Driver)
   (begin  :- Statement)
   (commit :- Statement)
   (abort  :- Statement)
   (mx     :- :mutex))
  final: #t
  transparent: #f)

(def (new-db (driver : Driver))
  => DB
  (DB (database driver: driver mx: (make-mutex 'database))))

(def (db-close (self : database))
  (let ((driver #f)
        (begin-stmt #f)
        (commit-stmt #f)
        (abort-stmt #f))
    (do-with-lock self.mx
      (set! driver self.driver)
      (set! begin-stmt self.begin)
      (set! commit-stmt self.commit)
      (set! abort-stmt self.abort)
      (set! self.driver #f)
      (set! self.begin #f)
      (set! self.commit #f)
      (set! self.abort #f))
    (when begin-stmt
      (ignore-errors (Closer-close begin-stmt)))
    (when commit-stmt
      (ignore-errors (Closer-close commit-stmt)))
    (when abort-stmt
      (ignore-errors (Closer-close abort-stmt)))
    (when driver
      (report-errors (Closer-close driver)))))

(defrule (snapshot-driver! where self)
  (let ((driver (do-with-lock (database-mx self) (database-driver self))))
    (unless driver
      (raise-contract-violation where "db has been closed"))
    (:- driver Driver)))

(def (db-prepare (self : database)
                 (sql  : :string))
  => Statement
  (let ((driver (snapshot-driver! db-prepare self)))
    (Driver-prepare driver sql)))

(def (db-exec! (self : database)
               (sql  : :string)
               (args : :list))
  => :void
  (let* ((driver (snapshot-driver! db-exec! self))
         (stmt (Driver-prepare driver sql)))
    (try
     (unless (null? args)
       (Statement-bind! stmt args))
     (Statement-exec! stmt)
     (finally
      (ignore-errors (Statement-close stmt))))))

(def (db-query (self : database)
               (sql  : :string)
               (args : :list))
  => :list
  (let* ((driver (snapshot-driver! db-query self))
         (stmt (Driver-prepare driver sql)))
    (try
     (unless (null? args)
       (Statement-bind! stmt args))
     (for/collect (row (Statement-query stmt))
       row)
     (finally
      (ignore-errors (Statement-close stmt))))))

(defrule (db-txn-do where self sql getf)
  (let ((driver #f)
        (cached #f))
    (do-with-lock (database-mx self)
      (set! driver (database-driver self))
      (set! cached (getf self)))
    (unless driver
      (raise-contract-violation where "db has been closed"))
    (if cached
      (Statement-exec! cached)
      (let ((stmt (Driver-prepare driver sql))
            (use-stmt #f)
            (close-extra? #f)
            (closed? #f))
        (do-with-lock (database-mx self)
          (cond
           ((not (database-driver self))
            (set! closed? #t)
            (set! close-extra? #t))
           ((getf self)
            => (lambda (existing)
                 (set! use-stmt existing)
                 (set! close-extra? #t)))
           (else
            (set! (getf self) stmt)
            (set! use-stmt stmt))))
        (when close-extra?
          (ignore-errors (Statement-close stmt)))
        (when closed?
          (raise-contract-violation where "db has been closed"))
        (Statement-exec! use-stmt)))))

(def (db-begin! (self : database))
  => :void
  (db-txn-do db-begin! self "BEGIN TRANSACTION" database-begin))

(def (db-commit! (self : database))
  => :void
  (db-txn-do db-commit! self "COMMIT" database-commit))

(def (db-abort! (self : database))
  => :void
  (db-txn-do db-abort! self "ROLLBACK" database-abort))

(implement
  (Closer
   (database
    (close __db-close)))
  (Driver
   (database
    (prepare __db-prepare)))
  (DB
   (database
    (exec!   __db-exec!)
    (query   __db-query)
    (begin!  __db-begin!)
    (commit! __db-commit!)
    (abort!  __db-abort!))))
