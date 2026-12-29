;;; -*- Gerbil -*-
;;; © vyzo
;;; gerbil core prelude: basic syntactic sugar
;;;
prelude: :<root>
package: gerbil/core

(import "runtime" (phi: +1 "runtime" "expander"))
(export (import: Sugar-1 Sugar-2 Sugar-3 QuasiquoteRuntime Quasiquote))

(export #t)

;;; Sugar-1 builds the binding and control forms needed to write Sugar-2. At
;;; this point procedure definitions and transformers use lambda% directly. The
;;; later layers can use the extended lambda syntax.
(module Sugar-1
  (export #t)

  (define-alias defalias define-alias)

  (define-syntax defrules
    (syntax-rules ()
      ((_ id kws clauses ...)
       (identifier? #'id)
       (define-syntax id
         (syntax-rules kws clauses ...)))))

  (defalias define-rules defrules)

  (defrules defrule ()
    ((_ (name . args) body)
     (identifier? #'name)
     (define-syntax name
       (syntax-rules ()
         ((_ . args) body))))
    ((_ (name . args) fender body)
     (identifier? #'name)
     (define-syntax name
       (syntax-rules ()
         ((_ . args) fender body)))))

  ;; The procedure shorthand here lets us define the lambda transformer itself.
  ;; Sugar-3 introduces defsyntax once lambda is available at the transformer's
  ;; phase.
  (defrules defsyntax% ()
    ((_ (id . args) body ...)
     (identifier? #'id)
     (define-syntax id
       (lambda% args body ...)))
    ((_ id expr)
     (identifier? #'id)
     (define-syntax id expr)))

  (defrules define ()
    ((_ (id . args) body ...)
     (identifier? #'id)
     (define-values (id)
       (lambda% args body ...)))
    ((_ id expr)
     (identifier? #'id)
     (define-values (id)
       expr)))

  (defrules let*-values ()
    ((_ () body ...)
     (let-values () body ...))
    ((recur (hd . rest) body ...)
     (let-values (hd)
       (recur rest body ...))))

  ;; A named let immediately applies a recursive procedure. Keep @loop around
  ;; the entire application so the compiler sees both the initial arguments and
  ;; the recursive binding.
  (defrules let ()
    ((_ id ((var arg) ... . rest) body ...)
     (identifier? #'id)
     (begin-annotation @loop
       ((letrec-values (((id) (lambda% (var ... . rest) body ...)))
          id)
        arg ...)))
    ((_ hd body ...)
     (~let let-values hd body ...)))

  (defrules let* ()
    ((_ hd body ...)
     (~let let*-values hd body ...)))

  (defrules letrec ()
    ((_ hd body ...)
     (~let letrec-values hd body ...)))

  (defrules letrec* ()
    ((_ hd body ...)
     (~let letrec*-values hd body ...)))

  ;; Normalize the single-binding shorthand and (values ...) heads once for the
  ;; four let forms. The supplied values form determines the scope of the
  ;; initializers.
  (defsyntax% (~let stx)
    (define-values (let-head?)
      (lambda% (x)
        (syntax-case x (values)
          ((values . ids)
           (stx-andmap identifier? #'ids))
          (_ (identifier? x)))))

    (define-values (let-head)
      (lambda% (x)
        (syntax-case x (values)
          ((values . ids) #'ids)
          (_ (list x)))))

    (syntax-case stx ()
      ((recur form (hd e) . body)
       (let-head? #'hd)
       #'(recur form ((hd e)) . body))
      ((_ form ((hd e) ...) body ...)
       (stx-andmap let-head? #'(hd ...))
       (with-syntax (((hd-bind ...)
                      (stx-map let-head #'(hd ...))))
         #'(form ((hd-bind e) ...) body ...)))))

  (defrules and ()
    ((_) #t)
    ((_ x) x)
    ((recur x . rest)
     (if x (recur . rest) #f)))

  (defrules or ()
    ((_) #f)
    ((_ x) x)
    ((recur x . rest)
     (let ($e x)
       (if $e $e (recur . rest)))))

  ;; Share the clause walk with the typed prelude. The receive macro controls
  ;; just the (test => K) case, where a typed binding can carry information from
  ;; the test into an inline receiver.
  (defrule (cond . clauses)
    (~cond ~cond-receive . clauses))

  (defrule (~cond-receive test K tail)
    (let ($e test)
      (if $e (K $e) tail)))

  (defrules ~cond (else =>)
    ((_ receive) #!void)
    ((_ receive (else body ...))
     (let () body ...))
    ((_ receive (else . _) . _)
     (syntax-error "bad syntax; misplaced else"))
    ((recur receive (test) . rest)
     (let ($e test)
       (if $e $e (recur receive . rest))))
    ((recur receive (test => K) . rest)
     (receive test K (recur receive . rest)))
    ((recur receive (test body ...) . rest)
     (if test (let () body ...) (recur receive . rest))))

  (defrules when ()
    ((_ test expr rest ...)
     (if test (begin expr rest ...) #!void)))

  (defrules unless ()
    ((_ test expr rest ...)
     (if test #!void (begin expr rest ...))))

  (defsyntax% (syntax-error stx)
    (syntax-case stx ()
      ((_ message detail ...)
       (stx-string? #'message)
       (apply raise-syntax-error #f (stx-e #'message) stx
              (syntax->list #'(detail ...))))))

  (defrules compilation-target? ()
    ((_ sym) (eq? (current-compilation-target) 'sym))))

;;; Sugar-2 defines the procedure syntax used by the rest of the prelude. It
;;; also chooses how to implement case while the clause datums are available at
;;; expansion time.
(module Sugar-2
  (import Sugar-1 (phi: +1 Sugar-1))
  (export #t)

  ;; begin with lambda
  ;; Simple argument lists go straight to lambda%. For optional and keyword
  ;; arguments, separate the body from argument dispatch. @rich-lambda
  ;; identifies the generated group for the compiler's arm lifting pass.
  (defsyntax% (lambda stx)
    (define (simple-lambda? hd)
      (stx-andmap identifier? hd))

    (define (opt-lambda? hd)
      (let lp ((rest hd) (opt? #f))
        (syntax-case rest ()
          ((hd . hd-rest)
           (syntax-case #'hd ()
             ((id _)
              (identifier? #'id)
              (lp #'hd-rest #t))
             (_ (and (identifier? #'hd) (not opt?)
                     (lp #'hd-rest #f)))))
          (_ (and opt? (or (stx-null? rest)
                           (identifier? rest)))))))

    (define (opt-lambda-split hd)
      (let lp ((rest hd) (pre '()) (opt '()))
        (syntax-case rest ()
          ((hd . hd-rest)
           (syntax-case #'hd ()
             ((id e)
              (lp #'hd-rest pre
                  (cons (cons #'id #'e) opt)))
             (_ (lp #'hd-rest (cons #'hd pre)
                    opt))))
          (_ (values (reverse pre)
                     (reverse opt)
                     rest)))))

    (define (kw-lambda? hd)
      (let lp ((rest hd) (opt? #f) (key? #f))
        (syntax-case rest ()
          ((key bind . hd-rest)
           (stx-keyword? #'key)
           (syntax-case #'bind ()
             ((id _)
              (and (identifier? #'id)
                   (lp #'hd-rest opt? #t)))
             (_ (and (identifier? #'bind)
                     (lp #'hd-rest opt? #t)))))
          ((#!key id . hd-rest)
           (and (identifier? #'id)
                (lp #'hd-rest opt? #t)))
          ((hd . hd-rest)
           (syntax-case #'hd ()
             ((id _)
              (and (identifier? #'id)
                   (lp #'hd-rest #t key?)))
             (_ (and (identifier? #'hd) (not opt?)
                     (lp #'hd-rest #f key?)))))
          (_ (and key? (or (stx-null? rest)
                           (identifier? rest)))))))

    (define (kw-lambda-split hd)
      (let lp ((rest hd) (kwvar #f) (kwargs '()) (args '()))
        (syntax-case rest ()
          ((kw bind . hd-rest)
           (stx-keyword? #'kw)
           (let (key (stx-e #'kw))
             (if (find (lambda% (kwarg) (eq? key (car kwarg))) kwargs)
               (raise-syntax-error #f "bad syntax; duplicate keyword argument"
                                   stx hd key)
               (syntax-case #'bind ()
                 ((id default)
                  (lp #'hd-rest kwvar
                      (cons (list key #'id #'default)
                            kwargs)
                      args))
                 (_
                  (lp #'hd-rest kwvar
                      (cons (list key #'bind
                                  #'(error "Missing required keyword argument"
                                      kw))
                            kwargs)
                      args))))))
          ((#!key id . hd-rest)
           (if kwvar
             (raise-syntax-error #f "bad syntax; duplicate #!key argument"
                                 stx hd #'id)
             (lp #'hd-rest #'id kwargs args)))
          ((hd . hd-rest)
           (lp #'hd-rest kwvar kwargs (cons #'hd args)))
          (_ (values kwvar (reverse kwargs) (foldl cons rest args))))))

    (define (check-duplicate-bindings hd)
      (let lp ((rest hd) (ids '()))
        (syntax-case rest ()
          ((hd . hd-rest)
           (cond
            ((identifier? #'hd)
             (lp #'hd-rest (cons #'hd ids)))
            ((stx-pair? #'hd)
             (syntax-case #'hd ()
               ((id _)
                (lp #'hd-rest (cons #'id ids)))))
            ((stx-keyword? #'hd)
             (syntax-case #'hd-rest ()
               ((hd . hd-rest)
                (syntax-case #'hd ()
                  ((id _)
                   (lp #'hd-rest (cons #'id ids)))
                  (_ (lp #'hd-rest (cons #'hd ids)))))))
            ((eq? (stx-e #'hd) #!key)
             (syntax-case #'hd-rest ()
               ((id . hd-rest)
                (lp #'hd-rest (cons #'id ids)))))
            (else
             (error "BUG: check-duplicate-bindings" stx rest))))
          (_
           (check-duplicate-identifiers
            (if (stx-null? rest) ids (cons rest ids))
            stx)))))

    ;; Put the user body in one procedure that receives all positional
    ;; arguments, including the values of any defaults.
    (define (generate-opt-primary pre opt tail body)
      (with-syntax (((pre ...)
                     pre)
                    ((opt ...)
                     (map car opt))
                    (tail tail)
                    (body body))
        #'(lambda% (pre ... opt ... . tail) . body)))

    ;; Build a case-lambda arm for each accepted positional arity. Each arm
    ;; supplies just the missing arguments before calling the shared
    ;; implementation.
    (define (generate-opt-dispatch primary pre opt tail)
      (cons (list pre (generate-opt-clause primary pre opt))
            (generate-opt-dispatch* primary pre opt tail)))

    (define (generate-opt-dispatch* primary pre opt tail)
      (let recur ((opt-rest opt) (right '()))
        (cond
         ((pair? opt-rest)
          (with-syntax* (((values hd)
                          (caar opt-rest))
                         ((values rest)
                          (cdr opt-rest))
                         ((values right*)
                          (cons hd right))
                         ((pre-bind ...)
                          pre)
                         ((opt-bind ...)
                          (reverse right))
                         (bind hd))
            (cons
             (list #'(pre-bind ... opt-bind ... bind)
                   (generate-opt-clause primary
                                        (append pre (reverse right*))
                                        rest))
             (recur rest right*))))
         ((stx-null? tail) '())
         (else
          (with-syntax (((pre ...)
                         pre)
                        ((opt ...)
                         (reverse right))
                        (tail tail)
                        (primary primary))
            (list
             (list #'(pre ... opt ... . tail)
                   (syntax/loc stx
                     (apply primary pre ... opt ... tail)))))))))

    ;; Nest the bindings in formal order so a later default can refer to earlier
    ;; arguments.
    (define (generate-opt-clause primary pre opt)
      (let recur ((opt-rest opt) (right '()))
        (if (pair? opt-rest)
          (with-syntax* (((values hd)
                          (car opt-rest))
                         ((values rest)
                          (cdr opt-rest))
                         (bind (car hd))
                         (expr (cdr hd))
                         (body (recur rest (cons #'bind right))))
            #'(let-values (((bind) expr))
                body))
          (with-syntax (((pre ...)
                         pre)
                        ((opt ...)
                         (reverse right))
                        (primary primary))
            (syntax/loc stx
              (primary pre ... opt ...))))))

    ;; Extract keyword values from the dispatch table and pass them to the body
    ;; as arguments. Testing against absent-value distinguishes an omitted
    ;; argument from an explicit #f.
    (define (generate-kw-primary key kwargs args body)
      (define (make-body kwargs kwvals)
        (if (pair? kwargs)
          (let* ((kwarg (car kwargs))
                 (var (cadr kwarg))
                 (default (caddr kwarg))
                 (kwval (car kwvals))
                 (rest-kwargs (cdr kwargs))
                 (rest-kwvals (cdr kwvals)))
            (with-syntax ((var var)
                          (kwval kwval)
                          (default default)
                          (body (make-body rest-kwargs rest-kwvals)))
              #'(let-values (((var) (if (eq? kwval absent-value) default kwval)))
                  body)))
          (cons 'begin body)))

      (define (make-main)
        (with-syntax* ((kwvar (or key (syntax-local-introduce '@@keywords)))
                       ((kwval ...) (gentemps (map cadr kwargs)))
                       (args args)
                       (body (make-body kwargs #'(kwval ...))))
          (syntax/loc stx
            (lambda (kwvar kwval ... . args)
              body))))

      ;; Without #!key the body can't see the table, so the entry is marked
      ;; with the keywords it accepts: the compiler may then call it with the
      ;; arguments as they are and look for those keywords itself.
      (define (make-dispatch main)
        (with-syntax* ((kwvar (or key (syntax-local-introduce '@@keywords)))
                       ((kw ...) (map car kwargs))
                       ((get-kw ...)
                        (map (lambda% (kwarg)
                               (with-syntax ((key (car kwarg)))
                                 #'(symbolic-table-ref kwvar 'key absent-value)))
                             kwargs))
                       (main main)
                       (entry
                        (syntax/loc stx
                          (lambda (kwvar . args)
                            (apply main kwvar get-kw ... args)))))
          (if key
            #'entry
            #'(begin-annotation (@kw-entry kw ...) entry))))

      (with-syntax* ((main-id (genident 'kw-lambda-main))
                     (dispatch (make-dispatch #'main-id))
                     (main (make-main)))
        #'(let-values (((main-id) main))
            dispatch)))

    (define (generate-kw-dispatch primary kwargs strict?)
      ;; when the procedure doesn't accept arbitrary keywords (strict? = #t)
      ;; generate a "perfect hash table" as a vector for the keywords
      ;; this is compile-time generated, with no associated runtime-cost.
      ;; at runtime, keyword-dispatch parses the arguments and builds
      ;; a hash table that is passed as first argument to primary.
      (with-syntax ((pht (and strict? (generate-kw-table (map car kwargs))))
                    (K primary)
                    ($args (genident 'args)))
        #'(lambda% $args (apply keyword-dispatch 'pht K $args))))

    ;; Find a table size at expansion time that gives each declared keyword its
    ;; own position. The runtime dispatcher can then check a candidate with a
    ;; single probe.
    (define (generate-kw-table kws)
      (let rehash ((pht (make-vector (length kws) #f)))
        (let lp ((rest kws))
          (if (pair? rest)
            (let* ((key  (car rest))
                   (rest (cdr rest))
                   (pos  (fxmodulo (keyword-hash key) (vector-length pht))))
              (if (vector-ref pht pos)  ; collision?
                (if (fx< (vector-length pht) 8192)
                  (rehash (make-vector (quotient (fx* 3 (vector-length pht)) 2) #f))
                  (error "Unresolvable keyword collision" kws))
                (begin
                  (vector-set! pht pos key)
                  (lp rest))))
            pht))))

    (syntax-case stx ()
      ((_ hd . body)
       (simple-lambda? #'hd)
       #'(lambda% hd . body))
      ((_ hd . body)
       (opt-lambda? #'hd)
       (with-syntax* (((values pre opt tail)
                       (opt-lambda-split #'hd))
                      ($primary (genident 'opt-lambda))
                      (primary
                       (stx-wrap-source
                        (generate-opt-primary pre opt tail #'body)
                        (stx-source stx)))
                      ((clause ...)
                       (generate-opt-dispatch #'$primary pre opt tail))
                      (dispatch
                       (syntax/loc stx
                         (case-lambda clause ...))))
         #'(begin-annotation @rich-lambda
             (let-values ((($primary) primary))
               dispatch))))
      ((_ hd . body)
       (kw-lambda? #'hd)
       (with-syntax* ((_ (check-duplicate-bindings #'hd))
                      ((values key kwargs args)
                       (kw-lambda-split #'hd))
                      ($primary (genident 'kw-lambda))
                      (primary
                       (stx-wrap-source
                        (generate-kw-primary key kwargs args #'body)
                        (stx-source stx)))
                      (dispatch
                       (stx-wrap-source
                        (generate-kw-dispatch #'$primary kwargs (not key))
                        (stx-source stx))))
         #'(begin-annotation @rich-lambda
             (let-values ((($primary) primary))
               dispatch))))))

  ;; Peel one argument list from a curried head at a time. For example, (def ((f
  ;; x) y) body) becomes (def (f x) (lambda (y) body)).
  (defrules def ()
    ((_ ((head . rest) . args) body ...)
     (def (head . rest)
       (lambda args body ...)))
    ((_ (id . args) macro: macro body ...)
     (and (identifier? #'id) (identifier? #'macro))
     (define-values (id)
       (lambda args body ...)
       macro: macro))
    ((_ (id . args) body ...)
     (identifier? #'id)
     (define-values (id)
       (lambda args body ...)))
    ((_ id expr)
     (identifier? #'id)
     (define-values (id) expr))
    ((_ id expr macro: macro)
     (and (identifier? #'id)
          (identifier? #'macro))
     (define-values (id) expr
       macro: macro)))

  (defrules def* ()
    ((_ id clauses ...)
     (identifier? #'id)
     (define-values (id)
       (case-lambda clauses ...))))

  (defrules defvalues ()
    ((_ hd expr)
     (identifier-list? #'hd)
     (define-values hd expr)))

  ;; Save the key once, including for clauses that pass it to a receiver. ~case
  ;; separates the datums from their bodies and chooses a dispatch strategy
  ;; based on the number and kinds of datums.
  ;; The datums of case are compared where the program runs, so what is a fixnum or an
  ;; immediate object depends on the target, not on this Gerbil: js has 30-bit fixnums,
  ;; and its flonums are never immediate. Portable code (gxc -portable, -portable-fixnums)
  ;; may also run on 32-bit C, so it only has the fixnums of every target.
  (begin-syntax
    (define (target-fixnum? x)
      (if (target-uses-portable-fixnums? (current-compilation-target) (current-portable-fixnums?))
        (portable-fixnum? x)
        (fixnum? x)))

    (define (case-eq-datum? x)
      (or (symbol? x)
          (keyword? x)
          (if (number? x)
            (target-fixnum? x)
            (immediate? x)))))

  (defrules case ()
    ((_ expr clause ...)
     (let ($e expr)
       (~case $e clause ...))))

  (defsyntax% (~case stx)
    (define (parse-clauses e clauses)
      (let lp ((rest clauses) (datums '()) (dispatch '()) (default #f))
        (syntax-case rest ()
          ((clause . rest)
           (syntax-case #'clause (else =>)
             ((else => K)
              (if (stx-null? #'rest)
                (with-syntax ((e e))
                  (lp '() datums dispatch #'(K e)))
                (raise-syntax-error #f "Misplaced else clause" stx #'clause)))
             ((else body ...)
              (if (stx-null? #'rest)
                (lp '() datums dispatch #'(begin body ...))
                (raise-syntax-error #f "Misplaced else clause" stx #'clause)))
             (((datum ...) => K)
              (if (null? #'(datum ...))
                (lp #'rest datums dispatch default)
                (with-syntax ((e e))
                  (lp #'rest
                      (cons (map stx-e #'(datum ...)) datums)
                      (cons #'(K e) dispatch)
                      default))))
             (((datum ...) body ...)
              (if (null? #'(datum ...))
                (lp #'rest datums dispatch default)
                (lp #'rest
                    (cons (map stx-e #'(datum ...)) datums)
                    (cons #'(begin body ...) dispatch)
                    default)))))
          (()
           (begin
             (check-duplicate-datums datums)
             (values (reverse datums) (reverse dispatch) (or default #!void)))))))

    (define (check-duplicate-datums datums)
      (let (ht (make-hash-table))
        (for-each
          (lambda% (lst)
            (for-each
              (lambda% (datum)
                (if (hash-get ht datum)
                  (raise-syntax-error #f "Duplicate datum" stx datum)
                  (hash-put! ht datum #t)))
              lst))
          datums)))

    (define (count-datums datums)
      (foldl (lambda% (lst r) (+ (length lst) r)) 0 datums))

    (define (symbolic-datums? datums)
      (andmap (lambda% (lst) (andmap symbol? lst)) datums))

    (define (char-datums? datums)
      (andmap (lambda% (lst) (andmap char? lst)) datums))

    (define (fixnum-datums? datums)
      (andmap (lambda% (lst) (andmap target-fixnum? lst)) datums))

    (define (eq-datums? datums)
      (andmap (lambda% (lst) (andmap case-eq-datum? lst)) datums))

    (define (generate-simple-case e datums dispatch default)
      (with-syntax ((e e))
        (let recur ((datums datums) (dispatch dispatch))
          (syntax-case datums ()
            (((datum ...) . datums)
             (syntax-case dispatch ()
               ((cont . rest)
                (with-syntax ((E (recur #'datums #'rest)))
                  #'(if (or (~case-test datum e) ...)
                      cont E)))))
            (_ default)))))

    ;; Assign one index per clause. Several datums can lead to the same body
    ;; without duplicating that body in the expansion.
    (define (datum-dispatch-index datums)
      (let lp ((rest datums) (ix 0) (r '()))
        (syntax-case rest ()
          (((datum ...) . rest)
           (lp #'rest (fx1+ ix)
               (foldl (lambda% (x r) (cons (cons x ix) r))
                      r #'(datum ...))))
          (_ r))))

    (define (duplicate-indexes? xs)
      (let (ht (make-hash-table-eq))
        (let lp ((rest xs))
          (if (pair? rest)
            (let (ix (car rest))
              (or (hash-get ht ix)
                  (begin
                    (hash-put! ht ix #t)
                    (lp (cdr rest)))))
            #f))))

    ;; Equal hashes collide for every modulus. Distinct hashes may still need
    ;; an impractically large table. In either case use ordinary comparisons.
    (define (generate-hash-dispatch-table indexes hash-e)
      (let (hs (map (lambda% (x) (hash-e (car x))) indexes))
        (and (not (duplicate-indexes? hs))
             (let lp ((len (* 2 (length indexes))))
               (and (<= len 131072)
                    (let (xs (map (lambda% (h) (fxmodulo h len)) hs))
                      (if (duplicate-indexes? xs)
                        (lp (quotient (fx* len 3) 2))
                        (let (tab (make-vector len #f))
                          (for-each (lambda% (entry x) (vector-set! tab x entry))
                                    indexes xs)
                          tab))))))))

    ;; Other inputs can hit an occupied entry, so each generator still compares
    ;; the key with the stored datum before using its index.
    (define (generate-hash-dispatch e datums dispatch default hash-e generate)
      (let (tab (generate-hash-dispatch-table (datum-dispatch-index datums) hash-e))
        (if tab
          (generate tab)
          (generate-simple-case e datums dispatch default))))

    (define (generate-symbolic-dispatch e datums dispatch default)
      (define (generate tab)
        (if (= (length dispatch) 1)
          (let (tab (vector-map (lambda% (x) (and x (car x))) tab))
            (with-syntax ((e e)
                          (E (genident'default))
                          (t (genident'table))
                          ((cont) dispatch)
                          (default default)
                          (tab tab)
                          (tablen (vector-length tab)))
              #'(let ((E (lambda () default))
                      (t (quote tab)))
                  (if (symbol? e)
                    (let* ((h (##symbol-hash e))
                           (ix (##fxmodulo h tablen))
                           (q (##vector-ref t ix)))
                      (if (eq? q e)
                        cont
                        (E)))
                    (E)))))
          (with-syntax ((e e)
                        (E (genident'default))
                        (t (genident'table))
                        ((dispatch ...) dispatch)
                        (default default)
                        (tab tab)
                        (tablen (vector-length tab)))
            #'(let ((E (lambda () default))
                    (t (quote tab)))
                (if (symbol? e)
                  (let* ((h (##symbol-hash e))
                         (ix (##fxmodulo h tablen))
                         (q (##vector-ref t ix)))
                    (if q
                      (if (eq? (##car q) e)
                        (let (x (##cdr q))
                          (~case-dispatch x dispatch ...))
                        (E))
                      (E)))
                  (E))))))
      (generate-hash-dispatch e datums dispatch default symbol-hash generate))

    (define (max-char datums)
      (foldl (lambda% (lst r) (foldl (lambda% (char r) (max (char->integer char) r))
                                r lst))
             0 datums))

    (define (generate-char-dispatch-table indexes)
      (let* ((ixs (map (lambda% (x) (char->integer (car x))) indexes))
             (len (fx1+ (foldl max 0 ixs)))
             (vec (make-vector len #f)))
        (for-each (lambda% (entry x) (vector-set! vec x (cdr entry)))
                  indexes ixs)
        vec))

    (define (simple-char-range? tab)
      (let (end (vector-length tab))
        (let lp ((i 0))
          (let (ix (vector-ref tab i))
            (if ix
              (let lp2 ((i (fx1+ i)))
                (if (fx< i end)
                  (let (ix* (vector-ref tab i))
                    (if (eq? ix ix*)
                      (lp2 (fx1+ i))
                      #f))
                  #t))
              (lp (fx1+ i)))))))

    (define (char-range-start tab)
      (let lp ((i 0))
        (if (vector-ref tab i)
          i
          (lp (fx1+ i)))))

    (define (generate-char-dispatch e datums dispatch default)
      (if (< (max-char datums) 128)     ; ascii
        (let* ((indexes (datum-dispatch-index datums))
               (tab (generate-char-dispatch-table indexes)))
          (if (simple-char-range? tab)
            (let ((start (char-range-start tab))
                  (end (vector-length tab)))
              (with-syntax ((e e)
                            (E (genident 'default))
                            ((cont) dispatch)
                            (default default)
                            (start start)
                            (end end))
                #'(let (E (lambda () default))
                    (if (char? e)
                      (let (ix (##char->integer e))
                        (if (and (##fx>= ix start) (##fx< ix end))
                          cont
                          (E)))
                      (E)))))
            (with-syntax ((e e)
                          (E (genident'default))
                          (t (genident'table))
                          ((dispatch ...) dispatch)
                          (default default)
                          (tab tab)
                          (tablen (vector-length tab)))
              #'(let ((E (lambda () default))
                      (t (quote tab)))
                  (if (char? e)
                    (let (ix (##char->integer e))
                      (if (##fx< ix tablen)
                        (let (x (##vector-ref t ix))
                          (if x
                            (~case-dispatch x dispatch ...)
                            (E)))
                        (E)))
                    (E))))))
        (generate-char-dispatch/hash e datums dispatch default)))

    (define (generate-char-dispatch/hash e datums dispatch default)
      (define (generate tab)
        (with-syntax ((e e)
                      (E (genident'default))
                      (t (genident'table))
                      ((dispatch ...) dispatch)
                      (default default)
                      (tab tab)
                      (tablen (vector-length tab)))
          #'(let ((E (lambda () default))
                  (t (quote tab)))
              (if (char? e)
                (let* ((h (##char->integer e))
                       (ix (##fxmodulo h tablen))
                       (q (##vector-ref t ix)))
                  (if q
                    (if (eq? (##car q) e)
                      (let (x (##cdr q))
                        (~case-dispatch x dispatch ...))
                      (E))
                    (E)))
                (E)))))
      (generate-hash-dispatch e datums dispatch default char->integer generate))

    (define (min-fixnum datums)
      (foldl (lambda% (lst r) (foldl min r lst))
             (##greatest-fixnum) datums))

    (define (max-fixnum datums)
      (foldl (lambda% (lst r) (foldl max r lst))
             (##least-fixnum) datums))

    (define (generate-fixnum-dispatch-table indexes)
      (let* ((ixs (map car indexes))
             (len (fx1+ (foldl max 0 ixs)))
             (vec (make-vector len #f)))
        (for-each (lambda% (entry x) (vector-set! vec x (cdr entry)))
                  indexes ixs)
        vec))

    (define (generate-fixnum-dispatch e datums dispatch default)
      (if (and (>= (min-fixnum datums) 0)
               (< (max-fixnum datums) 1024))
        (let* ((indexes (datum-dispatch-index datums))
               (tab (generate-fixnum-dispatch-table indexes))
               (dense? (andmap values (vector->list tab))))
          (with-syntax ((e e)
                        (E (genident'default))
                        (t (genident'table))
                        ((dispatch ...) dispatch)
                        (default default)
                        (tab tab)
                        (tablen (vector-length tab)))
            (with-syntax ((do-dispatch
                           (if dense?
                             #'(~case-dispatch x dispatch ...)
                             #'(if x
                                 (~case-dispatch x dispatch ...)
                                 (E)))))
              #'(let ((E (lambda () default))
                      (t (quote tab)))
                  (if (fixnum? e)
                    (if (and (##fx>= e 0) (##fx< e tablen))
                      (let (x (##vector-ref t e))
                        do-dispatch)
                      (E))
                    (E))))))
        (generate-fixnum-dispatch/hash e datums dispatch default)))

    (define (generate-fixnum-dispatch/hash e datums dispatch default)
      (define (generate tab)
        (with-syntax ((e e)
                      (E (genident'default))
                      (t (genident'table))
                      ((dispatch ...) dispatch)
                      (default default)
                      (tab tab)
                      (tablen (vector-length tab)))
          #'(let ((E (lambda () default))
                  (t (quote tab)))
              (if (fixnum? e)
                (let* ((ix (##fxmodulo e tablen))
                       (q (##vector-ref t ix)))
                  (if q
                    (if (eq? (##car q) e)
                      (let (x (##cdr q))
                        (~case-dispatch x dispatch ...))
                      (E))
                    (E)))
                (E)))))
      (generate-hash-dispatch e datums dispatch default values generate))

    (define (generate-generic-dispatch e datums dispatch default)
      (define eq-only? (eq-datums? datums))
      (define (generate tab)
        (with-syntax ((e e)
                      (E (genident 'default))
                      (t (genident 'table))
                      ((dispatch ...) dispatch)
                      (default default)
                      (tab tab)
                      (tablen (vector-length tab))
                      (hashf (if eq-only? 'eq?-hash 'equal?-hash))
                      (eqf (if eq-only? 'eq? 'equal?)))
          #'(let ((E (lambda () default))
                  (t (quote tab)))
              (let* ((h (hashf e))
                     (ix (##fxmodulo h tablen))
                     (q (##vector-ref t ix)))
                (if q
                  (if (eqf (##car q) e)
                    (let (x (##cdr q))
                      (~case-dispatch x dispatch ...))
                    (E))
                  (E))))))
      (generate-hash-dispatch e datums dispatch default
                              (if eq-only? eq?-hash equal?-hash) generate))

    (syntax-case stx ()
      ((_ e clause ...)
       (let* (((values datums dispatch default)
               (parse-clauses #'e #'(clause ...)))
              (datum-count (count-datums datums)))
         (cond
          ((< datum-count 6)
           (generate-simple-case #'e datums dispatch default))
          ((char-datums? datums)
           (generate-char-dispatch #'e datums dispatch default))
          ((fixnum-datums? datums)
           (generate-fixnum-dispatch #'e datums dispatch default))
          ((< datum-count 12)
           (generate-simple-case #'e datums dispatch default))
          ((symbolic-datums? datums)
           (generate-symbolic-dispatch #'e datums dispatch default))
          ((or (not (compilation-target? C)) (current-portable-fixnums?))
           ;; Matching fixnum widths alone do not guarantee matching hashes.
           ;; Even on C, a host fixnum can be a bignum on a 32-bit build.
           (generate-simple-case #'e datums dispatch default))
          (else
           (generate-generic-dispatch #'e datums dispatch default)))))))

  ;; Choose the comparison for each literal when generating a short sequence of
  ;; tests.
  (defsyntax% (~case-test stx)
    (syntax-case stx ()
      ((_ datum e)
       (let (datum-e (stx-e #'datum))
         (cond
          ((case-eq-datum? datum-e)
           #'(eq? 'datum e))
          ((number? datum-e)
           #'(eqv? 'datum e))
          (else
           #'(equal? 'datum e)))))))

  ;; Once a key has matched, x is a valid clause index. Split large groups by
  ;; index and emit the last few alternatives directly. The offset d keeps the
  ;; indices relative to the original group.
  (defrules ~case-dispatch ()
    ((_ x K ...)
     (~case-dispatch* 0 x K ...)))

  (defsyntax% (~case-dispatch* stx)
    (syntax-case stx ()
      ((_ d x)
       #'(quote #!void))
      ((_ d x K)
       #'K)
      ((_ d x K1 K2)
       (with-syntax ((x0 (stx-e #'d)))
         #'(if (##fx= x x0) K1 K2)))
      ((_ d x K1 K2 K3)
       (with-syntax ((x0 (stx-e #'d))
                     (x1 (fx1+ (stx-e #'d))))
         #'(if (##fx= x x0) K1 (if (##fx= x x1) K2 K3))))
      ((_ d x K ...)
       #'(~case-dispatch-bsearch d x K ...))))

  (defsyntax% (~case-dispatch-bsearch stx)
    (define (split lst mid)
      (let lp ((i 0) (rest lst) (left '()))
        (if (fx< i mid)
          (lp (fx1+ i) (cdr rest) (cons (car rest) left))
          (values (reverse left) rest))))

    (syntax-case stx ()
      ((_ d x K ...)
       (let* ((len (length #'(K ...)))
              (mid (quotient len 2))
              ((values left right)
               (split #'(K ...) mid)))
         (with-syntax ((mid mid)
                       ((K-left ...) left)
                       ((K-right ...) right)
                       (d* (fx+ mid (stx-e #'d))))
           #'(if (##fx< x d*)
               (~case-dispatch* d x K-left ...)
               (~case-dispatch* d* x K-right ...)))))))

  (defrules begin0 ()
    ((_ expr) expr)
    ((_ expr rest ...)
     (let ($r expr)
       (%#expression (begin rest ...))
       $r)))

  (defrules rec (values)
    ((_ id expr)
     (identifier? #'id)
     (letrec ((id expr)) id))
    ((_ (values . ids) expr)
     (identifier-list? #'ids)
     (letrec-values ((ids expr))
       (values . ids)))
    ((_ (id . hd) body ...)
     (identifier? #'id)
     (letrec ((id (lambda hd body ...)))
       id)))

  (defrule (alet . args)
    (~alet let . args))

  ;; In alet, evaluate the initializers into temporaries in parallel scope. Bind
  ;; the user names only if every result is true. The caller supplies let or its
  ;; typed counterpart so the test and binding logic stays shared.
  (defsyntax% (~alet stx)
    (define (let-bind? x)
      (syntax-case x ()
        ((hd e) (let-head?  #'hd))
        ((e) #t)
        (_ #f)))

    (define (let-bind x)
      (syntax-case x ()
        ((hd e) x)
        ((e) #'(_ e))))

    (define (let-head? x)
      (syntax-case x (values)
        ((values . ids)
         (stx-andmap identifier? #'ids))
        (_ (identifier? x))))

    (syntax-case stx ()
      ((recur bind (hd e) . body)
       (let-head? #'hd)
       #'(recur bind ((hd e)) . body))
      ((_ bind ((e)) body ...)       ; fast path for alet* test expressions
       #'(and e (let () body ...)))
      ((_ bind (clause ...) body ...)
       (stx-andmap let-bind? #'(clause ...))
       (with-syntax* ((((hd e) ...)
                       (stx-map let-bind #'(clause ...)))
                      (($e ...)
                       (gentemps #'(hd ...))))
         #'(bind (($e e) ...)
             (and $e ...
                  (bind ((hd $e) ...)
                    body ...)))))))

  (defrule (alet* . args)
    (~alet* alet . args))

  ;; Each alet* step guards the next initializer and makes its bindings visible
  ;; there. A clause containing just an expression acts as a test.
  (defrules ~alet* ()
    ((_ bind ()) #t)
    ((_ bind () body ...)
     (let () body ...))
    ((recur bind (hd . rest) body ...)
     (bind (hd)
       (recur bind rest body ...))))

  (defalias and-let* alet*)

  ;; [] ML-style list constructor
  (defrules @list (quote quasiquote)
    ((_) '())
    ((_ quote tl)
     (quote tl))
    ((_ quasiquote tl)
     (quasiquote tl))
    ((_ :: tl) tl)
    ((_ xs dots)
     (ellipsis? #'dots)
     xs)
    ((recur xs dots . rest)
     (ellipsis? #'dots)
     (append xs (recur . rest)))
    ((recur x . xs)
     (cons x (recur . xs)))
    ((_ . tl) tl))

  ;; #"text ${datum} text", or #$tag"text ${datum} text", where the tag is a procedure or a macro
  (defrules @template ()
    ((_ #f texts datum ...)
     (~template () texts datum ...))
    ((_ tag texts datum ...)
     (tag 'texts datum ...)))

  (defrules ~template ()
    ((_ () (text)) text)
    ((_ parts (""))
     (string-template . parts))
    ((_ (part ...) (text))
     (string-template part ... text))
    ((recur (part ...) ("" . texts) datum . data)
     (recur (part ... datum) texts . data))
    ((recur (part ...) (text . texts) datum . data)
     (recur (part ... text datum) texts . data)))

  ;; force accepts an ordinary value, so a literal needs no promise. Only a
  ;; delayed computation needs to choose between the ordinary and atomic
  ;; constructors.
  (defrules delay (quote)
    ((_ datum)
     (stx-datum? #'datum)
     (quote datum))
    ((_ (quote datum))
     (quote datum))
    ((_ expr)
     (make-promise (lambda% () expr))))

  (defrules delay-atomic (quote)
    ((_ datum)
     (stx-datum? #'datum)
     (quote datum))
    ((_ (quote datum))
     (quote datum))
    ((_ expr)
     (make-atomic-promise (lambda% () expr))))

  ;; and end with partial lambda
  (defsyntax% (cut stx)
    (define (generate rest)
      (let lp ((rest rest) (hd '()) (body '()))
        (syntax-case rest ()
          ((e . rest)
           (syntax-case #'e (<> <...>)
             (<>
              (let (arg (genident))
                (lp #'rest (cons arg hd) (cons arg body))))
             (<...>
              (if (stx-null? #'rest)
                (let (tail (genident))
                  (values (foldl cons tail hd)
                          (foldl cons (list tail) body)
                          #t))
                (raise-syntax-error #f "bad syntax; cut ellipsis <...> not in tail position" stx #'e)))
             (_ (lp #'rest hd (cons #'e body)))))
          (_ (values (reverse hd) (reverse body) #f)))))

    (syntax-case stx ()
      ((_ . body)
       (and (stx-list? #'body)
            (not (stx-null? #'body)))
       (with-syntax* (((values hd body tail?)
                       (generate #'body))
                      (hd hd)
                      (body body))
         (if tail?
           #'(lambda% hd (apply . body))
           #'(lambda% hd body))))))

  (defrules <> ())
  (defrules <...> ()))

;;; Sugar-3 can now define transformers using the same procedure syntax at both
;;; phases.
(module Sugar-3
  (import Sugar-1 Sugar-2 (phi: +1 Sugar-1 Sugar-2))
  (export #t)

  (defrules defsyntax ()
    ((_ (id . args) body ...)
     (identifier? #'id)
     (define-syntax id
       (lambda args body ...)))
    ((_ id expr)
     (identifier? #'id)
     (define-syntax id expr)))

  ;; Introduce stx in the definition's context so the clauses can refer to their
  ;; entire input by that name.
  (defsyntax (defsyntax-case stx)
    (syntax-case stx ()
      ((_ name (lit ...) clause ...)
       (with-syntax (($stx (syntax-local-introduce 'stx)))
         #'(defsyntax name
             (lambda ($stx)
               (syntax-case $stx (lit ...)
                 clause ...)))))))

  ;; A constant is an identifier macro that substitutes a quoted datum at each
  ;; use.
  (defrules defconst (quote)
    ((_ id (quote expr))
     (identifier? #'id)
     (defrules id ()
       (x (identifier? #'x) (quote expr))))
    ((recur id expr)
     (and (identifier? #'id) (stx-datum? #'expr))
     (recur id (quote expr)))))

(module QuasiquoteRuntime
  (export #t)
  (import Sugar-1)
  (defrule (qq-quote x) 'x)
  (defrule (qq-list x ...) (list x ...))
  (defrule (qq-list* x y ...) (cons* x y ...))
  (defrule (qq-append x ...) (append x ...)))

(module QuasiquoteExpander
  (export quasiquote-expand)
  (import (phi: -1 QuasiquoteRuntime) Sugar-1 Sugar-2 "expander")

  ;; When translating quasiquote to quasiquote-less forms,
  ;; we maintain two values, a "top" token, and a form that follows.
  ;; The top token can be one of these 8 literals:
  ;;   qq-quote qq-literal qq-null qq-list qq-list* qq-append unquote unquote-splicing
  ;; Here is what they mean for the form:
  ;; qq-null: is an empty list
  ;; qq-literal: is a literal beside the empty list
  ;; qq-quote: a constant form that needs a ' because it contains non-literals inside
  ;; qq-list: a proper list that contains unquoting but no direct unquote-splicing
  ;; qq-list*: a list without direct unquote-splicing before the end, but with improper or unquote-splicing ending
  ;; qq-append: binary only, starts with unquote-splicing, ending may be any of the top tokens
  ;; unquote: a general form to be evaluated
  ;; unquote-splicing: this form must be in a list, in which case it will be unquote-spliced

  ;; Given an expression e under a quasiquote, return two values:
  ;; 1- a top token identifying the context
  ;; 2- a syntax object
  ;; When combining quasiquoted expressions, tokens are used for simplifications.
  (def (quasiquote-expand-0 e)
    (syntax-case e (unquote unquote unquote-splicing quasiquote qq-quote)
      (()
       (values 'qq-null '()))
      #;((qq-quote (unquote-splicing x))
       (values 'unquote-splicing #'x))
      ((qq-quote _)
       (values 'qq-quote e))
      (_ (identifier? e)
         (values 'qq-quote e))
      ((unquote-splicing x)
       (values 'unquote-splicing #'x))
      ((unquote x)
       (values 'unquote #'x))
      ((quasiquote x)
       (quasiquote-expand-0 (quasiquote-expand #'x)))
      ((ax . dx)
       (let-values (((atop a) (quasiquote-expand-0 #'ax))
                    ((dtop d) (quasiquote-expand-0 #'dx)))
         (when (eq? dtop 'unquote-splicing)
           (raise-syntax-error #f ",@ after dot" e))
         (with-syntax* ((aa a) (dd d))
           (if (eq? atop 'unquote-splicing)
             (if (eq? dtop 'qq-null)
               (syntax-case a (unquote-splicing)
                 ((unquote-splicing _) (values 'qq-append #'(aa)))
                 (_ (unquote-expand a)))
               (values 'qq-append
                       (if (eq? dtop 'qq-append)
                         #'(aa . dd)
                         (with-syntax ((d1 (quasiquote-expand-1 dtop d)))
                           #'(aa d1)))))
             (let ((default (lambda ()
                              (with-syntax ((a1 (quasiquote-expand-1 atop a))
                                            (d1 (quasiquote-expand-1 dtop d)))
                                (values 'qq-list* #'(a1 d1))))))
               (case dtop
                 ((qq-quote qq-literal qq-null)
                  (cond
                   ((member atop '(qq-quote qq-literal qq-null))
                    (values 'qq-quote #'(aa . dd)))
                   ((eq? dtop 'qq-null)
                    (with-syntax ((a1 (quasiquote-expand-1 atop a)))
                      (values 'qq-list #'(a1))))
                   (else ;; atop: qq-list qq-list* qq-append unquote
                    (default))))
                 ((qq-list qq-list*)
                  (with-syntax ((a1 (quasiquote-expand-1 atop a)))
                    (values dtop #'(a1 . dd))))
                 (else ;; dtop: qq-append unquote
                  (default))))))))
      (#(r ...)
       (let-values (((top r1) (quasiquote-expand-0 #'(r ...))))
         (with-syntax (((r1 ...) r1))
           (case top
             ((qq-quote qq-literal qq-null) (values 'qq-quote #'#(r1 ...)))
             ((qq-list) (values 'unquote #'(vector r1 ...)))
             ((qq-list*) (values 'unquote #'(list->vector (qq-list* r1 ...))))
             ((qq-append) (values 'unquote #'(list->vector (qq-append r1 ...))))))))
      (#&x
       (let-values (((top x1) (quasiquote-expand-0 #'x)))
         (case top
           ((qq-quote qq-literal qq-null) (values 'qq-quote (with-syntax ((x2 x1)) #'#&x2)))
           ((qq-list qq-list* qq-append unquote)
            (with-syntax ((x2 (quasiquote-expand-1 top x1)))
              (values 'unquote #'(box x2))))
           ((unquote-splicing)
            (raise-syntax-error #f ",@ after #&" #'x)))))
      ;; Else: it's a literal
      (_ (values 'qq-literal e)))) ;; or 'quote e

  (def (unquote-expand e)
    (syntax-case e (unquote unquote-splicing qq-quote qq-list qq-list* qq-append)
      (()
       (values 'qq-null '()))
      (_ (identifier? e)
         (values 'unquote e))
      ((unquote-splicing x) ;; this case should never be called
       (values 'unquote #'(apply qq-append x)))
      ((qq-list . r)
       (values 'qq-list #'r))
      ((qq-list* . r)
       (values 'qq-list* #'r))
      ((qq-append . r)
       (values 'qq-append #'r))
      ((qq-quote ())
       (values 'qq-null #'()))
      ((qq-quote x)
       (values 'qq-quote #'x))
      ((_ . _)
       (values 'unquote e))
      (_ ;; else: literal
       (values 'qq-literal e))))

  ;; Given a top token and an expression, give the quasiquoting
  ;; of the result of the top operation applied to the expression
  (def (quasiquote-expand-1 top x)
    (with-syntax ((xx x))
      (case top
        ((unquote qq-literal)
         x)
        ((qq-null)
         #'(qq-quote ()))
        ((qq-quote)
         #'(qq-quote xx))
        ((qq-list*)
         ;; cannot be simplified to cons in the case of two argument, because
         ;; the first one may be expanded to an unquote-splicing in some outer quasiquote
         ;; and then we'd need logic to de-simplify it in that case.
         (syntax-case x (unquote-splicing qq-quote)
           ((elems ... (unquote-splicing last))
            #'(qq-append (qq-list elems ...) (unquote-splicing last)))
           ((elems ... (qq-quote ()))
            #'(qq-list elems ...))
           (_ #'(qq-list* . xx))))
        ((qq-list)
         #'(qq-list . xx))
        ((qq-append)
         #'(qq-append . xx))
        (else ;; should never happen
         (raise-syntax-error #f "quasiquote-expand-1 error" top x)))))

  (def (quasiquote-expand e)
    (let-values (((top arg) (quasiquote-expand-0 e)))
      (when (eq? top 'unquote-splicing)
        (raise-syntax-error #f ",@ after `" e))
      (quasiquote-expand-1 top arg))))

(module Quasiquote
  (export quasiquote)
  (import (phi: +1 Sugar-1 Sugar-2 QuasiquoteExpander))
  (define-syntax quasiquote
    (lambda% (stx)
      (syntax-case stx ()
        ((_ e) (quasiquote-expand #'e))))))

(import Sugar-1 Sugar-2 Sugar-3 QuasiquoteRuntime Quasiquote)
