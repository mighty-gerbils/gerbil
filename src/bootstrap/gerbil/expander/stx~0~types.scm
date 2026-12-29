(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |gx[1]#_g235580_|
    (##structure
     gx#syntax-quote::t
     'identifier-wrap
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g235581_|
    (##structure
     gx#syntax-quote::t
     'syntax-wrap
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g235582_|
    (##structure
     gx#syntax-quote::t
     'syntax-quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/expander/stx~0~types#identifier-wrap?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235580_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#identifier-wrap-marks
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235580_|)
       'marks
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#identifier-wrap-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235580_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#identifier-wrap-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235580_|)
       'source
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#identifier-wrap-marks-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235580_|)
       'marks
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#identifier-wrap-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235580_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#identifier-wrap-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235580_|)
       'source
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#&identifier-wrap-marks
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235580_|)
       'marks
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&identifier-wrap-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235580_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&identifier-wrap-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235580_|)
       'source
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&identifier-wrap-marks-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235580_|)
       'marks
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&identifier-wrap-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235580_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&identifier-wrap-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235580_|)
       'source
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#syntax-wrap?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235581_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#syntax-wrap-mark
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235581_|)
       'mark
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#syntax-wrap-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235581_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#syntax-wrap-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235581_|)
       'source
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#syntax-wrap-mark-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235581_|)
       'mark
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#syntax-wrap-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235581_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#syntax-wrap-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235581_|)
       'source
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#&syntax-wrap-mark
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235581_|)
       'mark
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&syntax-wrap-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235581_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&syntax-wrap-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235581_|)
       'source
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&syntax-wrap-mark-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235581_|)
       'mark
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&syntax-wrap-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235581_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&syntax-wrap-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235581_|)
       'source
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#syntax-quote?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235582_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#syntax-quote-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235582_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#syntax-quote-marks
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235582_|)
       'marks
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#syntax-quote-binding
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235582_|)
       'binding
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#syntax-quote-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235582_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#syntax-quote-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235582_|)
       'source
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#syntax-quote-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235582_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#syntax-quote-marks-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235582_|)
       'marks
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#syntax-quote-binding-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235582_|)
       'binding
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#syntax-quote-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235582_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#syntax-quote-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235582_|)
       'source
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#&syntax-quote-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235582_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&syntax-quote-marks
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235582_|)
       'marks
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&syntax-quote-binding
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235582_|)
       'binding
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&syntax-quote-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235582_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&syntax-quote-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235582_|)
       'source
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&syntax-quote-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235582_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&syntax-quote-marks-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235582_|)
       'marks
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&syntax-quote-binding-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235582_|)
       'binding
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&syntax-quote-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235582_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&syntax-quote-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235582_|)
       'source
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#datum->syntax
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (datum required #f ())
           (src optional #f ())
           (quote? optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/expander/stx~0~types#stx-unwrap
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (marks optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/stx~0~types#stx-identifier
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((template required #f ()) (args rest #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/stx~0~types#genident
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((e optional #f ()) (src optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/stx~0~types#stx-for-each
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((f required #f ()) (stx required #f ())) #f)
         (((f required #f ()) (xstx required #f ()) (ystx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/stx~0~types#stx-map
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((f required #f ()) (stx required #f ())) #f)
         (((f required #f ()) (xstx required #f ()) (ystx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/stx~0~types#stx-plist?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (key? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/stx~0~types#stx-getq
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((key required #f ()) (stx required #f ()) (key=? optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/expander/stx~0~types#stx-plist-assq
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((key required #f ()) (stx required #f ()) (key=? optional #f ()))
          #f))
       '#t
       'lambda))))
