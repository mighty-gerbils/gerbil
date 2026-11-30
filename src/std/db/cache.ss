;;; -*- Gerbil -*-
;;; © vyzo
;;; DB statement cache
(import :std/error
        :std/iter
        ./interface)
(export #t)

(defstruct StatementCache
  ((db      : DB)
   (table   : HashTable)
   (mx      : :mutex)
   (closed? : :boolean))
  constructor: :init!
  final: #t)

(defmethod {:init! StatementCache}
  (lambda (self (db : DB))
    (set! self.db db)
    (set! self.table (make-hash-table-string))
    (set! self.mx (make-mutex 'statement-cache))
    (set! self.closed? #f)))

;; Borrow an idle statement without resetting it. A cache miss prepares a new
;; statement; every borrowed statement must be returned with statement-cache-put.
;; Thread-safe across concurrent SMP borrowers: each cached statement is lent to
;; at most one caller at a time.
(def (statement-cache-get (self : StatementCache)
                          (sql  : :string))
  => Statement
  (let ((cached
         (do-with-lock self.mx
           (when self.closed?
             (raise-io-closed statement-cache-get "statement cache has been closed"))
           (let ((stmt (self.table.ref sql #f)))
             (when stmt
               (self.table.delete! sql))
             stmt))))
    (if cached
      (:- cached Statement)
      (self.db.prepare sql))))

;; Return a borrowed statement after resetting execution and clearing bindings.
;; Keep one idle statement per SQL string, closing any displaced cached statement
;; (or the returned statement if the cache has been closed).
(def (statement-cache-put (self : StatementCache)
                          (sql  : :string)
                          (stmt : Statement))
  => :void
  (let ((to-close #f))
    (with-catch
     (lambda (e)
       (ignore-errors (stmt.close))
       (raise e))
     (lambda ()
       (stmt.reset!)
       (stmt.clear!)
       (do-with-lock self.mx
         (if self.closed?
           (set! to-close stmt)
           (begin
             (set! to-close (self.table.ref sql #f))
             (self.table.set! sql stmt))))))
    (when to-close
      (ignore-errors (Statement-close to-close))))
  #!void)

;; Close all cached statements atomically and mark the cache closed so future
;; puts close returned statements instead of leaking them.
(def (statement-cache-close (self : StatementCache))
  => :void
  (let ((stmts
         (do-with-lock self.mx
           (set! self.closed? #t)
           (let ((vals (hash-values self.table)))
             (self.table.clear!)
             vals))))
    (for (stmt stmts :- Statement)
      (ignore-errors (stmt.close))))
  #!void)
