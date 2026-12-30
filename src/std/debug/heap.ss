;;; -*- Gerbil -*-
;;; © vyzo
;;; heap debugging utilities

(import :std/sync/threads)
(export memory-usage heap-type-stats dump-heap-stats! walk-heap!
        count-still still-objects still-objects/refcount)

(def (memory-usage)
  => List
  (let (stats (##process-statistics))
    `((gc-heap-size . ,(inexact->exact (f64vector-ref stats 15)))
      (gc-alloc     . ,(inexact->exact (f64vector-ref stats 16)))
      (gc-live      . ,(inexact->exact (f64vector-ref stats 17)))
      (gc-movable   . ,(inexact->exact (f64vector-ref stats 18)))
      (gc-still     . ,(inexact->exact (f64vector-ref stats 19))))))

(def (heap-type-stats)
  => (Values :fixnum HashTable)
  (let* ((live (walk-heap!))
         (types (make-hash-table-eq)))
    (hash-for-each
     (lambda (obj _)
       (let (t (class-type-id (class-of obj)))
         (hash-update! types t 1+ 0)))
     live)
    (values (hash-length live) types)))

(def (dump-heap-stats! (port : :port := (current-error-port)))
  => :void
  (##gc)
  (let* ((mem (memory-usage))
         ((values still refcounted)
          (count-still))
         ((values count types)
          (heap-type-stats)))
    (parameterize ((current-output-port port))
      (displayln "=== memory usage ===")
      (for-each (match <> ([key . val] (displayln key ": " val)))
                mem)
      (displayln "=== heap summary ===")
      (displayln "objects: " count)
      (displayln "still: " still)
      (displayln "refcounted: " refcounted)
      (displayln "=== heap type counts ===")
      (for-each (match <> ([key . val] (displayln key " " val)))
                (list-sort (lambda (a b) (> (cdr a) (cdr b))) (hash->list types))))))

;;; still objects
(def (count-still)
  => (Values :fixnum :fixnum)
  (cond-expand
    (gerbil-smp
     (let* ((threads (on-all-processors count-still1))
            (vals (map thread-join!/error threads)))
       (foldl (lambda (v r)
                (with (((values x y) v)
                       ((values rx ry) r))
                  (values (fx+ x rx) (fx+ y ry))))
              (values 0 0)
              vals)))
    (else
     (count-still1))))

(def (count-still1)
  => (:- (Values :fixnum :fixnum))
  (let ((still (count-still-objects))
        (refcounted (count-still-objects/refcount)))
    (values still refcounted)))

(def (still-objects/refcount)
  => :vector
  (get-still count-still-objects/refcount get-still-objects/refcount))

(def (still-objects)
  => :vector
  (get-still count-still-objects get-still-objects))

(def (get-still (countf : :procedure)
                (getf : :procedure))
  => :vector
  (cond-expand
    (gerbil-smp
     (let* ((threads (on-all-processors (cut get-still1 countf getf)))
            (vectors (map thread-join!/error threads)))
       (vector-concatenate vectors)))
    (else
     (get-still1 countf getf))))

(def (get-still1 (countf : :procedure)
                 (getf : :procedure))
  => (:- :vector)
  (let (count (countf))
    (if (fx> count 0)
      (let* ((vec   (make-vector (fx1+ count))) ; + room for the vector itself
             (count (getf vec)))
        (when (fx< count (vector-length vec))
          (vector-shrink! vec count))
        vec)
      '#())))

;;; heap walking
(def (walk-heap! walk: (walk :? :procedure := #f)
                 root: (root : :t := #f))
  => HashTable
  (cond-expand
    (,(compilation-target? C))
    (,(compilation-target? js)
     (count-still-objects)))            ; an error
  (let (seen (make-hash-table-eq))

    (def (visit container i obj)
      (cond
       ((hash-get seen obj)
        (walk-no-recursive-scan))
       ((eq? seen obj)
        (walk-no-recursive-scan))
       ((##mem-allocated? obj)
        (hash-put! seen obj #t)
        (if walk
          (walk container i obj)
          (walk-continue)))
       (else
        (walk-continue))))

    (if root
      (walk-from-object! root visit)
      (walk-from-roots! visit))

    seen))

(def (walk-from-roots! (visit : :procedure))
  => :t
  (def (scan-symbol-and-global-var obj)
    (walk-seq
     (walk-from-object! obj visit)
     (if (##global-var? obj)
       (let (val (##global-var-ref obj))
         (walk-from-object! val visit))
       (walk-continue))))

  (def (scan-keyword obj)
    (walk-from-object! obj visit))

  (def (scan-still obj)
    (walk-from-object! obj visit))

  (walk-interned-symbols! scan-symbol-and-global-var)
  (walk-interned-keywords! scan-keyword)
  (walk-still-objects! scan-still))

(def (walk-still-objects! (scan : :procedure))
  => :void
  (let* ((still (still-objects/refcount))
         (count (vector-length still)))
    (let lp ((i 0))
      (when (fx< i count)
        (scan (##vector-ref still i))
        (lp (fx1+ i))))))

(defrules walk-seq ()
  ((_ e1 e2) (or e1 e2)))

(defrules walk-continue ()
  ((_) #f))

(defrules walk-no-recursive-scan ()
  ((_) absent-obj))

(extern walk-interned-symbols! walk-interned-keywords! walk-from-object!)

;; this code was originally written by Marc Feeley for Guillaume Cartier
;; i have slightly modified it to drop the mutations and counter bitrot
(begin-foreign
  (namespace ("std/debug/heap#"
              walk-interned-symbols!
              walk-interned-keywords!
              walk-from-object!))

  ;; walker macros

  (define-macro (macro-walk-seq expr1 expr2)
    `(or ,expr1 ,expr2))

  (define-macro (macro-walk-continue)
    `#f)

  (define-macro (macro-walk-no-recursive-scan)
    `(macro-absent-obj))

  (define-macro (macro-case-type obj)
    `(let ((obj ,obj))
       (if (##not (##mem-allocated? obj))

         (macro-handle-type-atomic)

         (let ((subtype (##subtype obj)))

           (cond ((##fx= subtype (macro-subtype-pair))
                  ;; This case overlaps with ovector so it must be tested
                  ;; before ovector.
                  (macro-handle-type-simple
                   ##cons
                   (##car ##set-car!)
                   (##cdr ##set-cdr!)))

                 ((macro-subtype-ovector? subtype)
                  (macro-handle-type-object-vector ovector))

                 ((##fx= subtype (macro-subtype-foreign))
                  ;; This case overlaps with bvector so it must be tested
                  ;; before bvector.
                  (macro-handle-type-mixed-vector
                   foreign
                   (##foreign-tags ignore)))

                 ((macro-subtype-bvector? subtype)
                  (macro-handle-type-mixed-vector
                   bvector))

                 ((##fx= subtype (macro-subtype-symbol))
                  (macro-handle-type-mixed-vector
                   symbol
                   (##symbol-name ignore)))

                 ((##fx= subtype (macro-subtype-keyword))
                  (macro-handle-type-mixed-vector
                   keyword
                   (##keyword-name ignore)))

                 ((##fx= subtype (macro-subtype-frame))
                  (macro-handle-type-frame))

                  ((##fx= subtype (macro-subtype-continuation))
                   (macro-handle-type-simple
                    macro-make-continuation
                    (snapshot-continuation-frame ignore)
                    (macro-continuation-denv ignore)))

                   ((##fx= subtype (macro-subtype-weak))
                    (if (##will? obj)

                      (macro-handle-type-simple
                       macro-make-will
                       (##will-testator ignore)
                       (##will-action ignore))

                      ;;TODO: walking a gc-hash-table may be unreliable
                      (macro-handle-type-object-vector gc-hash-table)))

                   ((##fx= subtype (macro-subtype-procedure))
                    (if (##closure? obj)

                      (macro-handle-type-object-vector closure)

                      (macro-handle-type-atomic)))

                   ((##fx= subtype (macro-subtype-return))
                    (macro-handle-type-atomic))

                   ((##fx= subtype (macro-subtype-promise))
                    (macro-handle-type-object-vector promise))

                   (else
                    ;;TODO: this case is impossible (handle like error?)
                    (macro-handle-type-atomic)))))))

  (define-macro (macro-walk-object obj)
    `(let ()

       (define (walk-object container i obj)

         (define-macro (macro-handle-type-atomic)
           `(handle-type-atomic))

         (define (handle-type-atomic)
           (macro-walk-continue))

         (define-macro (macro-handle-type-object-vector type)
           (if (eq? type 'closure)
             `(handle-type-closure)
             `(handle-type-object-vector)))

         (define (handle-type-object-vector)
           ;; These layouts all hold Scheme objects, but their primary tags differ.
           (let ((len (##c-code "___RESULT = ___HD_FIELDS_FIX(___HEADER(___ARG1));" obj)))
             (let loop ((i 0))
               (if (##fx< i len)
                 (macro-walk-object-seq
                  obj i
                  (##c-code "___RESULT = ___BODY(___ARG1)[___INT(___ARG2)];" obj i)
                  (loop (##fx+ i 1)))
                 (macro-walk-continue)))))

         ;; Closures include a native trampoline. Only closure-ref knows its
         ;; layout; scanning it as an ordinary structure treats code as objects.
         (define (handle-type-closure)
           (macro-walk-object-seq
            obj 0 (##closure-code obj)
            (let ((len (##closure-length obj)))
              (let loop ((i 1))
                (if (##fx< i len)
                  (macro-walk-object-seq obj i (##closure-ref obj i)
                                         (loop (##fx+ i 1)))
                  (macro-walk-continue))))))

         (define-macro (macro-handle-type-simple constructor . fields)
           `(macro-handle-fields 0 ,@fields))

         (define-macro (macro-handle-type-mixed-vector type . fields)
           `(macro-handle-fields 0 ,@fields))

         (define-macro (macro-handle-fields i . fields)
           (if (pair? fields)
             (let ((field (car fields)))
               `(macro-walk-object-seq
                 obj ,i (,(car field) obj)
                 (macro-handle-fields ,(+ i 1) ,@(cdr fields))))
             `(macro-walk-continue)))

         (define-macro (macro-handle-type-frame)
           `(handle-type-frame))

         (define (handle-type-frame)
           (macro-walk-object-seq
            obj 0 (##frame-ret obj)
            (let ((fs (##frame-fs obj)))
              (let loop ((i 1))
                (if (##fx< fs i)
                  (macro-walk-continue)
                  (if (##frame-slot-live? obj i)
                    (macro-walk-object-seq
                     obj i (##frame-ref obj i)
                     (loop (##fx+ i 1)))
                    (loop (##fx+ i 1))))))))

         (macro-walk-visit
          (macro-case-type obj)))

       (walk-object #t 0 obj)))

  (define (walk-interned-symbols! proc)
    (##symbol-table-foldl (lambda (result symbol) (or result (proc symbol))) #f))

  (define (walk-interned-keywords! proc)
    (##symkey-table-foldl (lambda (result keyword) (or result (proc keyword)))
                         #f (##keyword-table)))

  (define (walk-from-object! obj visit)
    ;; The scheduler can replace a thread's saved frame while GC materializes it.
    ;; Take a snapshot before asking Gambit for the heap frame.
    (define (snapshot-continuation-frame cont)
      (##continuation-frame (##continuation-copy cont)))

    (define-macro (macro-walk-visit recursive-scan)
      `(let ((result (visit container i obj)))
         (if (##eq? result (macro-walk-no-recursive-scan))
           (macro-walk-continue)
           (macro-walk-seq
            result
            ,recursive-scan))))

    (define-macro (macro-walk-object-seq container i subobject continue)
      `(let* ((container ,container)
              (i ,i)
              (subobject ,subobject))
         (macro-walk-seq
          (walk-object container i subobject)
          ,continue)))

    (macro-walk-object obj)))

;;; still object accounting
(cond-expand
  (,(compilation-target? C)
   (extern
     count-still-objects count-still-objects/refcount
     get-still-objects get-still-objects/refcount)
   (begin-foreign
     (namespace ("std/debug/heap#"
                 count-still-objects count-still-objects/refcount
                 get-still-objects get-still-objects/refcount))

   (c-declare #<<END-C
// Still object layout in Gambit lib/mem.c.
#define ___STILL_LINK_OFS 0
#define ___STILL_REFCOUNT_OFS 1
#define ___STILL_BODY_OFS 6
#ifdef ___USE_HANDLES
#define ___STILL_HAND_OFS 4
#else
#define ___STILL_HAND_OFS ___STILL_BODY_OFS
#endif

static ___SCMOBJ debug_still_object (___WORD *base)
{
  int subtype = ___HD_SUBTYPE(base[___STILL_BODY_OFS-1]);
  int tag = subtype == ___sPAIR ? ___tPAIR :
            subtype == ___sVECTOR ? ___tVECTOR :
            subtype == ___sSTRUCTURE ? ___tSTRUCTURE :
            subtype == ___sFLONUM ? ___tFLONUM : ___tSUBTYPED;
  return ___TAG(base + ___STILL_HAND_OFS - ___REFERENCE_TO_BODY, tag);
}

// Count and fill from the same lists. A GC can promote young still objects
// between the two calls, so read the heads afresh on each visit.
static int debug_still_objects (___processor_state ps, ___SCMOBJ vec, int refcounted)
{
  ___WORD heads[] = {
    ps->mem.still_objs_,
#if ___GENERATIONAL_GC
    ps->mem.young_still_objs_,
#endif
  };
  int limit = vec == ___FAL ? 0 : ___INT(___VECTORLENGTH(vec));
  int count = 0;
  unsigned int i;
  for (i = 0; i < sizeof(heads) / sizeof(heads[0]); ++i)
    {
      ___WORD *base;
      for (base = ___CAST(___WORD*,heads[i]); base != 0;
           base = ___CAST(___WORD*,base[___STILL_LINK_OFS]))
        {
          if (refcounted && !base[___STILL_REFCOUNT_OFS])
            continue;
          if (vec != ___FAL)
            {
              if (count == limit)
                return count;
              ___VECTORSET(vec, ___FIX(count), debug_still_object(base));
            }
          ++count;
        }
    }
  return count;
}
END-C
   )

   (define count-still-objects
     (c-lambda () int "___return(debug_still_objects(___ps, ___FAL, 0));"))

   (define count-still-objects/refcount
     (c-lambda () int "___return(debug_still_objects(___ps, ___FAL, 1));"))

   (define get-still-objects
     (c-lambda (scheme-object) int "___return(debug_still_objects(___ps, ___arg1, 0));"))

   (define get-still-objects/refcount
     (c-lambda (scheme-object) int "___return(debug_still_objects(___ps, ___arg1, 1));"))
   ))
  (,(compilation-target? js)
   (def (count-still-objects)
     (error "JavaScript doesn't let a program see its heap"))
   (def (count-still-objects/refcount)
     (count-still-objects))
   (def (get-still-objects _)
     (count-still-objects))
   (def (get-still-objects/refcount _)
     (count-still-objects))))
