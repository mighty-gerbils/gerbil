;;; -*- Gerbil -*-
;;; © vyzo
;;; Gerbil runtime assorted utilities
prelude: "../core"
package: gerbil/runtime
namespace: #f

(import "gambit")
(export #t)

;; predefine this so that we can raise it before it is defined (bootstrap)
;; it also needs to be a runtime binding, so we don't defmutable
(def raise-contract-violation-error error
  : :procedure)
(set! raise-contract-violation-error raise-contract-violation-error)

(def __raise-contract-violation
  (lambda (ctx contract-expr value)
    (error "contract violation" context: ctx contract: contract-expr value: value))
  : :procedure)
(set! __raise-contract-violation __raise-contract-violation)

(defrules declare-inline ()
  ((_ proc inline-rules)
   (begin-annotation (@inline proc) 'inline-rules)))

;;; low level locks
(defrules __make-inline-lock ()
  ((_) (vector 0 #f)))

(defrules __lock-inline! ()
  ((_ mx max-spin)
   (let ()
     (declare (not interrupts-enabled))
     (let again ((spin 0))
       (cond
        ((##fx= (##vector-cas! mx 0 1 0) 0)
         (##vector-set! mx 1 (current-thread)))
        ((< spin max-spin)
         (cond-expand
           ((not gerbil-smp)
            (##thread-yield!)))
         (again (+ spin 1)))
        (else
         (let (owner (##vector-ref mx 1))
           (cond
            ((eq? owner (macro-current-thread))
             (##thread-deadlock-action!))
            ((not (macro-thread-end-condvar owner))
             (##thread-deadlock-action!))
            (else
             (##thread-yield!)
             (again 0)))))))))
  ((_ mx)
   (__lock-inline! mx 10)))

(defrules __unlock-inline! ()
  ((_ mx)
   (let ()
     (declare (not interrupts-enabled))
     (##vector-set! mx 1 #f)
     (##vector-cas! mx 0 0 1))))

(defrule (__do-inline-lock! lock expr)
  (begin
    (__lock-inline! lock)
    (begin0 expr
      (__unlock-inline! lock))))

;;;

(def (displayln . args)
  => :void
  (for-each display args)
  (newline))

(def (display* . args)
  => :void
  (for-each display args))

(def (file-newer? (file1 : :string)
                  (file2 : :string))
  => :boolean
  (def (modification-time (file :- :string))
    (time->seconds
     (file-info-last-modification-time
      (file-info file #t))))

  (> (modification-time file1)
     (modification-time file2)))

(def (create-directory* (dir   : :string)
                        (perms : :fixnum := #o755 ))
  => :void
  (def (create1 (path :- :string))
    (cond
     ((file-exists? path)
      (unless (eq? (file-type path) 'directory)
        (abort! (raise-contract-violation-error "Path component is not a directory"
                                                value: path))))
     (else
      (with-exception-catcher
       (lambda (exn)
         ;; another process or thread can create it first
         (unless (and (file-exists? path) (eq? (file-type path) 'directory))
           (raise exn)))
       (lambda ()
         (create-directory (if perms [path: path permissions: perms] path)))))))

  ;; paths on Windows can have both separators, as Gambit's own have \
  (def separator
    (cond-expand
      ((or windows mingw64 mingw32) (lambda (c) (or (eq? c #\/) (eq? c #\\))))
      (else #\/)))

  (unless (file-exists? dir)
    (let lp ((start 0 :- :fixnum))
      (cond
       ((string-index dir separator start)
        => (lambda ((x :- :fixnum))
             (when (> x 0)
               (create1 (substring dir 0 x)))
             (lp (+ x 1))))
       (else
        (create1 dir)))))
  (void))

(def (move-file (src : :string) (dest : :string) (replace? : :boolean := #t))
  => :void
  (def (force-move-it)
    (let (tmp (and replace?
                   (file-exists? dest)
                   (string-append dest "." (number->string (##current-time-point)))))
      (when tmp
        (rename-file dest tmp))
      (with-exception-catcher
       (lambda (e)
         (when tmp
           (rename-file tmp dest #t))
         (raise e))
       (lambda ()
         (let (fi (file-info src #f))
           (if (eq? (file-info-type fi) 'symbolic-link)
             ;; there is no portable way to get the immediate link, so the
             ;; best we can do is to normalize the path
             (create-symbolic-link (path-normalize src) dest)
             (copy-file src dest)))
         (delete-file src)
         (when tmp
           (with-exception-catcher void (cut delete-file tmp)))))))

  (with-exception-catcher
   (lambda (e)
     ;; ideally we would check the exception for errno=EXDEV, but this is
     ;; not portable, so we just try to force move it if it exists
     (if (file-exists? src)
       (force-move-it)
       (raise e)))
   (cut rename-file src dest replace?))
  (void))

(def absent-obj
  (##absent-object))

(def absent-value
  '#(#!void))

(def (true . ignore)
  => :true
  #t)

(declare-inline true
  (ast-rules (%#call %#ref)
    ((%#call _ (%#ref arg) ...)
     (%#quote #t))
    ((%#call _ arg ...)
     (%#begin arg ... (%#quote #t)))))

(def (true? obj)
  => :boolean
  (eq? obj #t))

(declare-inline true?
  (ast-rules (%#call)
    ((%#call _ arg)
     (%#call (%#ref eq?) arg (%#quote #t)))))

(def (false . ignore)
  => :false
  #f)

(declare-inline false
  (ast-rules (%#call %#ref)
    ((%#call _ (%#ref arg) ...)
     (%#quote #f))
    ((%#call _ arg ...)
     (%#begin arg ... (%#quote #f)))))

(def (void . ignore)
  => :void
  #!void)

(declare-inline void
  (ast-rules (%#call %#ref)
    ((%#call _ (%#ref arg) ...)
     (%#quote #!void))
    ((%#call _ arg ...)
     (%#begin arg ... (%#quote #!void)))))

(def (void? obj)
  => :boolean
  (eq? obj #!void))

(declare-inline void?
  (ast-rules (%#call)
    ((%#call _ arg)
     (%#call (%#ref eq?) arg (%#quote #!void)))))

(def (dssl-object? obj)
  => :boolean
  (and (memq obj '(#!key #!rest #!optional)) #t))
(def (dssl-key-object? obj)
  => :boolean
  (eq? obj #!key))
(def (dssl-rest-object? obj)
  => :boolean
  (eq? obj #!rest))
(def (dssl-optional-object? obj)
  => :boolean
  (eq? obj #!optional))

(cond-expand
  (,(compilation-target? C)
   (def (immediate? obj)
     => :boolean
     (not (##mem-allocated? obj))))
  (,(compilation-target? js)
   (include "js/util.ss"))
  (else
   (syntax-error "unsupported compilation target")))

;; Integer domains accepted by the homogeneous vector setters. Wide elements
;; may be bignums, depending on the target word size.
(defrules definteger-predicates ()
  ((_ check <=? (name low high) ...)
   (begin
     (def (name x)
       => :boolean
       (and (check x) (<=? low x high))) ...)))

(definteger-predicates fixnum? fx<=
  (u8?  0 255)
  (s8?  -128 127)
  (u16? 0 65535)
  (s16? -32768 32767))

(definteger-predicates exact-integer? <=
  (u32? 0 #xffffffff)
  (s32? #x-80000000 #x7fffffff)
  (u64? 0 #xffffffffffffffff)
  (s64? #x-8000000000000000 #x7fffffffffffffff))

(def (pair-or-null? obj)
  => :boolean
  (or (pair? obj) (null? obj)))

(def (values-count obj)
  => (:- :fixnum)
  (if (##values? obj)
    (##values-length obj)
    1))

(declare-inline values-count
  (lambda (ast)
    (ast-case ast (%#call %#ref)
      ((%#call _ (%#ref var))
       #'(%#if (%#call (%#ref ##values?) (%#ref var))
               (%#call (%#ref ##values-length) (%#ref var))
               (%#quote 1)))
      ((%#call recur expr)
       (with-syntax (($values (make-symbol (gensym '__values))))
         #'(%#let-values ((($values) expr))
                         (%#call recur (%#ref $values))))))))

(def (values-ref obj (k : :fixnum))
  (if (##values? obj)
    (##values-ref obj k)
    obj))

(def (values->list obj)
  => (:- List)
  (if (##values? obj)
    (##values->list obj)
    (list obj)))

(declare-inline values->list
  (lambda (ast)
    (ast-case ast (%#call %#ref)
      ((%#call _ (%#ref var))
       #'(%#if (%#call (%#ref ##values?) (%#ref var))
               (%#call (%#ref ##values->list) (%#ref var))
               (%#call (%#ref list) (%#ref var))))
      ((%#call recur expr)
       (with-syntax (($values (make-symbol (gensym '__values))))
         #'(%#let-values ((($values) expr))
                         (%#call recur (%#ref $values))))))))

(def {R I T} (foldl1 (f : (Fn (T (U I R)) R))
                     (iv : I)
                     (lst :^ (List T)))
  => (:- (U I R))
  (let lp ((rest lst) (r iv))
    (match rest
      ([x . rest]
       (lp rest (f x r)))
      (else r))))

(def {R I T1 T2} (foldl2 (f : (Fn (T1 T2 (U I R)) R))
                         (iv : I)
                         (lst1 :^ (List T1))
                         (lst2 :^ (List T2)))
  => (:- (U I R))
  (let lp ((rest1 lst1) (rest2 lst2) (r iv))
    (match rest1
      ([x1 . rest1]
       (match rest2
         ([x2 . rest2]
          (lp rest1 rest2 (f x1 x2 r)))
         (else r)))
      (else r))))

(def* {R I T1 T2 T3 T ...} foldl
  (((f : (Fn (T1 (U I R)) R))
    (iv : I)
    (lst :^ (List T1)))
   => (U I R)
   (__foldl1 f iv lst))
  (((f : (Fn (T1 T2 (U I R)) R))
    (iv : I)
    (lst1 :^ (List T1))
    (lst2 :^ (List T2)))
   => (U I R)
   (__foldl2 f iv lst1 lst2))
  (((f : (Fn (T1 T2 T3 T ... (U I R)) R))
    (iv : I)
    (lst1 :^ (List T1))
    (lst2 :^ (List T2))
    (lst3 :^ (List T3))
    (rest :^ (List T)) ...)
   => (:- (U I R))
   (apply __foldl* f iv lst1 lst2 lst3 rest)))

(def (foldl* (f : :procedure) iv . rest)
  (let recur ((iv iv) (rest rest))
    (if (andmap1 pair? rest)
      (recur (apply f
               (:- (foldr1 (lambda (xs r) (cons (car xs) r))
                           (list iv) rest)
                   List))
             (map cdr rest))
      iv)))

(def {R I T} (foldr1 (f : (Fn (T (U I R)) R))
                     (iv : I)
                     (lst :^ (List T)))
  => (:- (U I R))
  (let recur ((rest lst))
    (match rest
      ([x . rest]
       (f x (recur rest)))
      (else iv))))

(def {R I T1 T2} (foldr2 (f : (Fn (T1 T2 (U I R)) R))
                         (iv : I)
                         (lst1 :^ (List T1))
                         (lst2 :^ (List T2)))
  => (:- (U I R))
  (let recur ((rest1 lst1) (rest2 lst2))
    (match rest1
      ([x1 . rest1]
       (match rest2
         ([x2 . rest2]
          (f x1 x2 (recur rest1 rest2)))
         (else iv)))
      (else iv))))

(def* {R I T1 T2 T3 T ...} foldr
  (((f : (Fn (T1 (U I R)) R))
    (iv : I)
    (lst :^ (List T1)))
   => (U I R)
   (__foldr1 f iv lst))
  (((f : (Fn (T1 T2 (U I R)) R))
    (iv : I)
    (lst1 :^ (List T1))
    (lst2 :^ (List T2)))
   => (U I R)
   (__foldr2 f iv lst1 lst2))
  (((f : (Fn (T1 T2 T3 T ... (U I R)) R))
    (iv : I)
    (lst1 :^ (List T1))
    (lst2 :^ (List T2))
    (lst3 :^ (List T3))
    (rest :^ (List T)) ...)
   => (:- (U I R))
   (apply __foldr* f iv lst1 lst2 lst3 rest)))

(def (foldr* (f : :procedure) iv . rest)
  (let recur ((rest rest))
    (if (andmap1 pair? rest)
      (apply f
        (:- (foldr1 (lambda (xs r) (cons (car xs) r))
                    (list (recur (map cdr rest)))
                    rest)
            List))
      iv)))

;; Destructively remove the empty lists from a list of lists, returns the list.
;; : (List (List X)) -> (List (NonEmptyList X))
(def (remove-nulls! lists)
  (def (process-tails! previous-cell rest)
    (match rest
      ([[] . r] (set-cdr! (:- previous-cell :pair) (remove-nulls! r)))
      ([_ . r] (process-tails! rest r))
      (_ (void))))
  (match lists
    ([[] . r] (remove-nulls! r))
    ([_ . r] (process-tails! lists r) lists)
    (_ lists))) ;; []

;; : (List X) X -> (NonEmptyList X)
(def (append1! l x)
  => (:- List)
  (let (l2 [x])
    (if (pair? l)
      (begin
        (set-cdr! (##last-pair l) l2)
        l)
      l2)))

;; Append the elements of the list in the first argument to the front of the list
;; in second argument until an element satisfies a predicate.
;; Return two values, the rest of the first list including the element
;; satisfying the predicate if any (or the empty list if none exists),
;; and the tail with the reverse of the rhead up till then appended in front.
;; : (X -> Bool) (List X) (List X) -> (List X) (List X)
(def (append-reverse-until (pred : :procedure) rhead tail)
  => (Values :t :t)
  (let loop ((rhead rhead) (tail tail))
    => (Values :t :t)
    (match rhead
      ([] (values [] tail))
      ([a :: r]
       (if (pred a)
         (values rhead tail)
         (loop r (cons a tail)))))))

(def* box-of?
  (((pred : :procedure))
   (lambda (value) (box-of? pred value)))
  (((pred : :procedure) value)
   => :boolean
   (and (box? value) (pred (unbox value)) #t)))

(def* pair-of?
  (((head? : :procedure) (tail? : :procedure))
   (lambda (val) (pair-of? head? tail? val)))
  (((head? : :procedure) (tail? : :procedure) val)
   => :boolean
   (and (pair? val) (head? (car val)) (tail? (cdr val)) #t)))

;; The predicate leaves the spine intact. Slow follows cells already visited
;; by rest, advancing once for every two elements checked.
(def* list-of?
  (((pred : :procedure))
   (lambda (xs) (list-of? pred xs)))
  (((pred : :procedure) xs)
   => :boolean
   (let loop ((rest xs) (slow xs) (advance? #f))
     => :boolean
     (cond
      ((pair? rest)
       (and (pred (car rest))
            (let ((next (cdr rest))
                  (slow (if advance? (cdr slow) slow)))
              (and (not (eq? next slow))
                   (loop next slow (not advance?))))))
      (else (null? rest))))))

(def* vector-of?
  (((pred : :procedure))
   (lambda (v) (vector-of? pred v)))
  (((pred : :procedure) v)
   => :boolean
   (and (vector? v)
        (let (n (vector-length v))
          (let loop ((i 0))
            (or (= i n)
                (and (pred (vector-ref v i))
                     (loop (+ i 1)))))))))

(def* plist-of?
  (((key? : :procedure) (value? : :procedure))
   (lambda (xs) (plist-of? key? value? xs)))
  (((key? : :procedure) (value? : :procedure) xs)
   => :boolean
   (let loop ((rest xs) (slow xs))
     => :boolean
     (cond
      ((pair? rest)
       (and (key? (car rest))
            (let (entry (cdr rest))
              (and (pair? entry) (value? (car entry))
                   (let ((next (cdr entry)) (slow (cdr slow)))
                     (and (not (eq? next slow)) (loop next slow)))))))
      (else (null? rest))))))

(def {T} (andmap1 (f : (Fn (T) :t))
                  (lst :^ (List T)))
  => :boolean
  (let lp ((rest lst))
    => :boolean
    (match rest
      ([x . rest]
       (and (f x) (lp rest)))
      (else #t))))

(def {T1 T2} (andmap2 (f : (Fn (T1 T2) :t))
                      (lst1 :^ (List T1))
                      (lst2 :^ (List T2)))
  => :boolean
  (let lp ((rest1 lst1) (rest2 lst2))
    => :boolean
    (match rest1
      ([x1 . rest1]
       (match rest2
         ([x2 . rest2]
          (and (f x1 x2) (lp rest1 rest2)))
         (else #t)))
      (else #t))))

(def* {T1 T2 T3 T ...} andmap
  (((f : (Fn (T1) :t))
    (lst :^ (List T1)))
   => :boolean
   (__andmap1 f lst))
  (((f : (Fn (T1 T2) :t))
    (lst1 :^ (List T1))
    (lst2 :^ (List T2)))
   => :boolean
   (__andmap2 f lst1 lst2))
  (((f : (Fn (T1 T2 T3 T ...) :t))
    (lst1 :^ (List T1))
    (lst2 :^ (List T2))
    (lst3 :^ (List T3))
    (rest :^ (List T)) ...)
   => :boolean
   (apply __andmap* f lst1 lst2 lst3 rest)))

(def (andmap* (f : :procedure) . rest)
  => :boolean
  (let recur ((rest rest))
    => :boolean
    (if (andmap1 pair? rest)
      (and (apply f (map car rest))
           (recur (map cdr rest)))
      #t)))

(def {R T} (ormap1 (f : (Fn (T) R))
                   (lst :^ (List T)))
  => (:- (Maybe R))
  (let lp ((rest lst))
    (match rest
      ([x . rest]
       (or (f x) (lp rest)))
      (else #f))))

(def {R T1 T2} (ormap2 (f : (Fn (T1 T2) R))
                       (lst1 :^ (List T1))
                       (lst2 :^ (List T2)))
  => (:- (Maybe R))
  (let lp ((rest1 lst1) (rest2 lst2))
    (match rest1
      ([x1 . rest1]
       (match rest2
         ([x2 . rest2]
          (or (f x1 x2) (lp rest1 rest2)))
         (else #f)))
      (else #f))))

(def* {R T1 T2 T3 T ...} ormap
  (((f : (Fn (T1) R))
    (lst :^ (List T1)))
   => (Maybe R)
   (__ormap1 f lst))
  (((f : (Fn (T1 T2) R))
    (lst1 :^ (List T1))
    (lst2 :^ (List T2)))
   => (Maybe R)
   (__ormap2 f lst1 lst2))
  (((f : (Fn (T1 T2 T3 T ...) R))
    (lst1 :^ (List T1))
    (lst2 :^ (List T2))
    (lst3 :^ (List T3))
    (rest :^ (List T)) ...)
   => (:- (Maybe R))
   (apply __ormap* f lst1 lst2 lst3 rest)))

(def (ormap* (f : :procedure) . rest)
  (let recur ((rest rest))
    (if (andmap1 pair? rest)
      (or (apply f (map car rest))
          (recur (map cdr rest)))
      #f)))

(def {R T} (filter-map1 (f : (Fn (T) (Maybe R)))
                        (lst :^ (List T)))
  => (:- (List R))
  (let recur ((rest lst))
    (match rest
      ([x . rest]
       (cond
        ((f x) => (lambda (r) (cons r (recur rest))))
        (else (recur rest))))
      (else []))))

(def {R T1 T2} (filter-map2 (f : (Fn (T1 T2) (Maybe R)))
                            (lst1 :^ (List T1))
                            (lst2 :^ (List T2)))
  => (:- (List R))
  (let recur ((rest1 lst1) (rest2 lst2))
    (match rest1
      ([x1 . rest1]
       (match rest2
         ([x2 . rest2]
          (cond
           ((f x1 x2) => (lambda (r) (cons r (recur rest1 rest2))))
           (else (recur rest1 rest2))))
         (else [])))
      (else []))))

(def* {R T1 T2 T3 T ...} filter-map
  (((f : (Fn (T1) (Maybe R)))
    (lst :^ (List T1)))
   => (:- (List R))
   (__filter-map1 f lst))
  (((f : (Fn (T1 T2) (Maybe R)))
    (lst1 :^ (List T1))
    (lst2 :^ (List T2)))
   => (:- (List R))
   (__filter-map2 f lst1 lst2))
  (((f : (Fn (T1 T2 T3 T ...) (Maybe R)))
    (lst1 :^ (List T1))
    (lst2 :^ (List T2))
    (lst3 :^ (List T3))
    (rest :^ (List T)) ...)
   => (:- (List R))
   (apply __filter-map* f lst1 lst2 lst3 rest)))

(def (filter-map* (f : :procedure) . rest)
  => (:- List)
  (let recur ((rest rest))
    (if (andmap1 pair? rest)
      (cond
       ((apply f (map car rest))
        => (lambda (r) (cons r (recur (map cdr rest)))))
       (else
        (recur (map cdr rest))))
      [])))

(defrules defaget ()
  ((_ aget aget/else assf)
   (begin
     (def* {K V D} aget
       ((key
         (lst :^ (AList K V)))
        => (:^ (Maybe V))
        (:- (defaget fetch: assf key lst #f) (Maybe V)))
       ((key
         (lst :^ (AList K V))
         (default : D))
        => (:^ (U V D))
        (:- (defaget fetch: assf key lst default) (U V D))))
     (def {K V D} (aget/else key
                             (lst :^ (AList K V))
                             (on-miss : (Fn () D)))
       => (:^ (U V D))
       (:- (defaget fetch: assf key lst (on-miss)) (U V D)))))
  ((_ fetch: assf key lst miss)
   (cond
    ((and (pair? lst) (assf key lst)) => cdr)
    (else miss))))

(defaget agetq agetq/else assq)
(defaget agetv agetv/else assv)
(defaget aget aget/else assoc)

;; backwards compatibility aliases until we switch to the new name
(def assgetq agetq)
(def assgetv agetv)
(def assget  aget)

(defrules defpget ()
  ((_ pget pget/else cmp)
   (begin
     (def* {K V D} pget
       ((key
         (lst :^ (PList K V)))
        => (:^ (Maybe V))
        (:- (defpget lookup: cmp key lst #f) (Maybe V)))
       ((key
         (lst :^ (PList K V))
         (default : D))
        => (:^ (U V D))
        (:- (defpget lookup: cmp key lst default) (U V D))))
     (def {K V D} (pget/else key
                             (lst :^ (PList K V))
                             (on-miss : (Fn () D)))
       => (:^ (U V D))
       (:- (defpget lookup: cmp key lst (on-miss)) (U V D)))))
  ((_ lookup: cmp key lst miss)
   (let lp ((rest lst))
     (match rest
       ([k v . rest]
        (if (cmp k key) v (lp rest)))
       (else miss)))))

(defpget pgetq pgetq/else eq?)
(defpget pgetv pgetv/else eqv?)
(defpget pget pget/else equal?)

(def {T} (find (pred : (Fn (T) :t))
               (lst :^ (List T)))
  (cond
   ((memf pred lst) => ##car)
   (else #f)))

(def {T} (memf (proc : (Fn (T) :t))
               (lst :^ (List T)))
  (let lp ((rest lst))
    (match rest
      ([hd . tl]
       (if (proc hd) rest (lp tl)))
      (else #f))))

(defrules defremove1 ()
  ((_ remove cmp)
   (def {T} (remove el
                    (lst :^ (List T)))
     => (:^ (List T))
     (:- (let lp ((rest lst) (r []))
           (match rest
             ([hd . rest]
              (if (cmp el hd)
                (foldl1 cons rest r)
                (lp rest (cons hd r))))
             (else lst)))
         (List T)))))

(defremove1 remove1 equal?)
(defremove1 remv1 eqv?)
(defremove1 remq1 eq?)

(def {T} (remf (proc : (Fn (T) :t))
               (lst :^ (List T)))
  => (:^ (List T))
  (:- (let lp ((rest lst) (r []))
        (match rest
          ([hd . rest]
           (if (proc hd)
             (foldl1 cons rest r)
             (lp rest (cons hd r))))
          (else lst)))
      (List T)))

(def (1+ (x : :number)) => :number
  (+ x 1))

(declare-inline 1+
  (ast-rules (%#call)
    ((%#call _ arg)
     (%#call (%#ref +) arg (%#quote 1)))))

(def (1- (x : :number)) => :number
  (- x 1))

(declare-inline 1-
  (ast-rules (%#call)
    ((%#call _ arg)
     (%#call (%#ref -) arg (%#quote 1)))))

(def (fx1+ (x : :fixnum)) => :fixnum
  (fx+ x 1))

(declare-inline fx1+
  (ast-rules (%#call)
    ((%#call _ arg)
     (%#call (%#ref fx+) arg (%#quote 1)))))

(def (fx1- (x : :fixnum)) => :fixnum
  (fx- x 1))

(declare-inline fx1-
  (ast-rules (%#call)
    ((%#call _ arg)
     (%#call (%#ref fx-) arg (%#quote 1)))))

(def fxshift
  fxarithmetic-shift)
(def fx/
  fxquotient)
(def fx%
  fxremainder)
(def (fx>=0? x) => :boolean
  (and (fixnum? x) (>= x 0)))
(def nonnegative-fixnum? fx>=0?)
(def (fx>0? x) => :boolean
  (and (fixnum? x) (> x 0)))
(def (fx=0? x) => :boolean
  (##fx= x 0))
(def (fx<0? x) => :boolean
  (and (fixnum? x) (< x 0)))
(def (fx<=0? x) => :boolean
  (and (fixnum? x) (<= x 0)))

(def (interned-symbol? x)
  => :boolean
  (and (symbol? x)
       (not (uninterned-symbol? x))))

(def (display-as-string x (port :~ output-port? :- :port))
  => :void
  (cond
   ((or (string? x) (symbol? x) (keyword? x) (number? x) (char? x))
    (display x port))
   ((pair? x)
    (display-as-string (car x) port)
    (display-as-string (cdr x) port))
   ((vector? x)
    (vector-for-each (cut display-as-string <> port) x))
   ((or (null? x) (void? x) (eof-object? x) (boolean? x))
    (void))
   (else
    (abort! (raise-contract-violation-error "cannot convert as string"
                                            value: x)))))

(def* as-string
  ((x) => :string
   (cond
    ((string? x) x)
    ((symbol? x)
     (symbol->string x))
    ((keyword? x)
     (keyword->string x))
    ((number? x)
     (number->string x))
    (else
     (call-with-output-string [] (cut display-as-string x <>)))))
  (args => :string
   (call-with-output-string [] (cut display-as-string args <>))))

;; The parts of a template, one after the other as `display` shows them. `#"..."` is a call of
;; this.
(def (string-template . parts)
  => :string
  (let loop ((rest parts) (strings []))
    (if (pair? rest)
      (let (x (car rest))
        (loop (cdr rest)
              (cons (if (string? x) x (call-with-output-string [] (cut display x <>)))
                    strings)))
      (apply string-append (reverse! strings)))))

(def* make-symbol
  ((x) => :symbol
   (cond
    ((not (symbol? x)) (string->symbol (as-string x)))
    ((uninterned-symbol? x) (string->symbol (symbol->string x)))
    (else x)))
  (args => :symbol
   (string->symbol (apply as-string args))))

(def* make-keyword
  ((x) => :keyword
   (cond
    ((not (keyword? x)) (string->keyword (as-string x)))
    ((uninterned-keyword? x) (string->keyword (keyword->string x)))
    (else x)))
  (args => :keyword
   (string->keyword (apply as-string args))))

(def (interned-keyword? x)
  => :boolean
  (and (keyword? x)
       (not (uninterned-keyword? x))))

(def (symbol->keyword (sym : :symbol))
  => :keyword
  (if (uninterned-symbol? sym)
    (string->uninterned-keyword (symbol->string sym))
    (string->keyword (symbol->string sym))))

(def (keyword->symbol (sym : :keyword))
  => :symbol
  (if (uninterned-keyword? sym)
    (string->uninterned-symbol (keyword->string sym))
    (string->symbol (keyword->string sym))))

(def (bytes->string (bstr : :u8vector)
                       (enc  : :symbol := 'UTF-8))
  => :string
  (if (eq? enc 'UTF-8)
    (utf8->string bstr)
    (let* ((in (open-input-u8vector `(char-encoding: ,enc init: ,bstr)))
           (len (u8vector-length bstr))
           (out (make-string len))
           (n (read-substring out 0 len in)))
      (string-shrink! out n)
      out)))

(def (string->bytes (str : :string)
                       (enc : :symbol := 'UTF-8))
  => :u8vector
  (if (eq? enc 'UTF-8)
    (string->utf8 str)
    (substring->bytes str 0 (string-length str) enc)))

(def (substring->bytes (str : :string)
                       (start :~ fx>=0? :- :fixnum)
                       (end :~ fx>=0? :- :fixnum)
                       (enc 'UTF-8))
  => :u8vector
  (if (eq? enc 'UTF-8)
    (string->utf8 str start end)
    (let ((out (open-output-u8vector `(char-encoding: ,enc))))
      (write-substring str start end out)
      (get-output-u8vector out))))

(def (string-empty? (str : :string))
  => :boolean
  (fxzero? (string-length str)))

;; Forward search uses [start, end). Inverted bounds denote an empty search.
(def (string-index (str : :string)
                   (criterion :~ (? (or char? procedure?)) :- (U :char (Fn (:char) :t)))
                   (start :~ fx>=0? :- :fixnum := 0)
                   (end :~ (maybe (in-range-inclusive? #f (string-length str)))
                        :- (Maybe :fixnum) := #f))
  => (:- (Maybe :fixnum))
  (let (end (or end (string-length str)))
    (if (char? criterion)
      (__string-index/char str criterion start end)
      (__string-index/pred str criterion start end))))

(def (__string-index/char (str :- :string)
                          (char :- :char)
                          (start :- :fixnum)
                          (end :- :fixnum))
  (let lp ((k start))
    (and (< k end)
         (if (eq? char (##string-ref str k))
           k
           (lp (+ k 1))))))

(def (__string-index/pred (str :- :string)
                          (pred? :- :procedure)
                          (start :- :fixnum)
                          (end :- :fixnum))
  (let lp ((k start))
    (and (< k end)
         (if (pred? (##string-ref str k))
           k
           (lp (+ k 1))))))

;; Reverse search includes both bounds. A negative start denotes an empty search.
(def (string-rindex (str : :string)
                    (criterion :~ (? (or char? procedure?)) :- (U :char (Fn (:char) :t)))
                    (start :~ (in-range? #f (string-length str))
                           :- :fixnum := (:- (- (string-length str) 1) :fixnum))
                    (end :~ fx>=0? :- :fixnum := 0))
  => (:- (Maybe :fixnum))
  (if (char? criterion)
    (__string-rindex/char str criterion start end)
    (__string-rindex/pred str criterion start end)))

(def (__string-rindex/char (str :- :string)
                           (char :- :char)
                           (start :- :fixnum)
                           (end :- :fixnum))
  (let lp ((k start :- :fixnum))
    (and (>= k end)
         (if (eq? char (##string-ref str k))
           k
           (lp (- k 1))))))

(def (__string-rindex/pred (str :- :string)
                           (pred? :- :procedure)
                           (start :- :fixnum)
                           (end :- :fixnum))
  (let lp ((k start :- :fixnum))
    (and (>= k end)
         (if (pred? (##string-ref str k))
           k
           (lp (- k 1))))))

(def (string-split (str : :string) (char : :char))
  => (:- (List :string))
  (let ((len (string-length str)))
    (let lp ((start 0 :- :fixnum) (r '()))
      (cond
       ((string-index str char start)
        => (lambda ((end :- :fixnum))
             (lp (+ end 1) (cons (##substring str start end) r))))
       ((< start len)
        (foldl cons (list (##substring str start len)) r))
       (else
        (reverse! r))))))

(def (string-join (strs :^ (List :string))
                  (join : (U :char :string)))
  => :string
  (def (join-length strs jlen)
    => (:- :fixnum)
    (let lp ((len 0 :- :fixnum) (rest strs))
      (match rest
        ([hd . rest]
         (if (string? hd)
           (if (pair? rest)
             (lp (fx+ (string-length hd) jlen len) rest)
             (fx+ (string-length hd)
                  len))
           (abort! (raise-contract-violation-error "expected string"
                                                   value: hd))))
        (else 0))))

  (let* ((join (if (char? join) (string join) (:- join :string)))
         (jlen (string-length join))
         (olen (join-length strs jlen))
         (ostr (make-string olen)))
    (let lp ((rest strs) (k 0 :- :fixnum))
      => :string
      (match rest
        ([hd . rest]
         ;; join-length checked every element in the first traversal.
         (let ((hdlen (string-length (:- hd :string))))
           (if (pair? rest)
             (let (end (+ k hdlen) :- :fixnum)
               (##substring-move! hd 0 hdlen ostr k)
               (##substring-move! join 0 jlen ostr end)
               (lp rest (+ end jlen)))
             (begin
               (##substring-move! hd 0 hdlen ostr k)
               ostr))))
        (else ""))))) ; empty

;; ##read-subu8vector and ##write-subu8vector need a port of bytes, and don't check it:
;; a string port has no bytes, and crashed them.
(def (__byte-input-port? obj)
  (and (input-port? obj) (binary-port? obj)))
(def (__byte-output-port? obj)
  (and (output-port? obj) (binary-port? obj)))

(def (read-u8vector (bytes : :u8vector)
                    (port  :~ __byte-input-port? :- :port)
                    (start :~ (in-range? 0 (u8vector-length bytes)) :- :fixnum
                           := 0)
                    (end   :~ (in-range-inclusive? start (u8vector-length bytes))  :- :fixnum
                           := (u8vector-length bytes)))
  => (:- :fixnum)
  (##read-subu8vector bytes start end port))

(def (write-u8vector (bytes : :u8vector)
                     (port  :~ __byte-output-port? :- :port)
                     (start :- :fixnum := 0)
                     (end   :~ (in-range-inclusive? start (u8vector-length bytes)) :- :fixnum
                            := (u8vector-length bytes)))
  => (:- :void)
  (##write-subu8vector bytes start end port))

(defrules DBG ()
  ((_ . a) (DBG/1 1 . a)))

(defrules DBG/1 (quote)
  ;; Each expr can be optionally prefixed by a quoted name, which defaults to the quoted expr
  ;; 1. Specially recognize the last expression and its name (if any)
  ((d 1 tag exprs ... 'name expr)
   (d 2 () (exprs ...) tag name expr))
  ((d 1 tag exprs ... expr)
   (d 2 () (exprs ...) tag expr expr))
  ((_ 1 tag)
   (DBG-helper tag '() '() #f #f))
  ;; 2. Process each intermediate expr and its name, accumulating (name expr) in reverse
  ((d 2 l ('name expr . r) . a)
   (d 2 ((name expr) . l) r . a))
  ((d 2 l (expr . r) . a)
   (d 2 ((expr expr) . l) r . a))
  ((d 2 l () . a)
   (d 3 () l . a))
  ;; 3. reverse intermediate exprs back in order, then expand to DBG-helper
  ((d 3 l (h . r) . a)
   (d 3 (h . l) r . a))
  ((d 3 ((names exprs) ...) () tag name expr)
   (let ((tagval tag)
         (thunk (lambda () expr)))
     (if tagval
       (DBG-helper tagval '(names ...) (list (lambda () exprs) ...) 'name thunk)
       (thunk)))))

(def DBG-printer (make-parameter write))

(def (DBG-helper tag dbg-exprs dbg-thunks expr thunk)
  (letrec
      ((o (current-output-port))
       (e (current-error-port))
       (p (DBG-printer))
       (f (lambda () (force-output o) (force-output e)))
       (d (lambda (x) (display x e)))
       (w (lambda (x) (p x e)))
       (n (lambda () (newline e)))
       (v (lambda (l) (for-each (lambda (x) (d " ") (w x)) l) (n)))
       (x (lambda (expr thunk)
            (call-with-values thunk
              (lambda x (f) (d "  ") (w expr) (d " =>") (v x) (f) (apply values x))))))
    (if tag
      (begin
        (unless (void? tag) (f) (d tag) (n))
        (for-each x dbg-exprs dbg-thunks)
        (if thunk (x expr thunk) (void)))
      (if thunk (thunk) (void)))))
