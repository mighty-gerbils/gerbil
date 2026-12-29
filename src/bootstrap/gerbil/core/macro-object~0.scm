(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gerbil/core/macro-object#macro-object::t
    (make-class-type
     'gerbil/core#macro-object::t
     'macro-object
     (list)
     '(macro)
     '()
     '#f))
  (define gerbil/core/macro-object#macro-object?
    (make-class-predicate gerbil/core/macro-object#macro-object::t))
  (define gerbil/core/macro-object#make-macro-object
    (lambda _%$args31533%_
      (apply make-instance
             gerbil/core/macro-object#macro-object::t
             _%$args31533%_)))
  (define gerbil/core/macro-object#macro-object-macro
    (make-class-slot-accessor gerbil/core/macro-object#macro-object::t 'macro))
  (define gerbil/core/macro-object#macro-object-macro-set!
    (make-class-slot-mutator gerbil/core/macro-object#macro-object::t 'macro))
  (define gerbil/core/macro-object#&macro-object-macro
    (make-class-slot-unchecked-accessor
     gerbil/core/macro-object#macro-object::t
     'macro))
  (define gerbil/core/macro-object#&macro-object-macro-set!
    (make-class-slot-unchecked-mutator
     gerbil/core/macro-object#macro-object::t
     'macro))
  (define gerbil/core/macro-object#macro-object::apply-macro-expander
    (lambda (_%self31530%_ _%stx31531%_)
      (gx#core-apply-expander
       (let ((__obj31540 _%self31530%_))
         (if (##structure-direct-instance-of?
              __obj31540
              'gerbil/core#macro-object::t)
             (##unchecked-structure-ref __obj31540 '1 '#f '#f)
             (class-slot-ref
              gerbil/core/macro-object#macro-object::t
              __obj31540
              'macro)))
       _%stx31531%_)))
  (define gerbil/core/macro-object#macro-object::apply-macro-expander::specialize
    (lambda (__klass31535 __method-table31536)
      (if (subclass? __klass31535 gerbil/core/macro-object#macro-object::t)
          (let ((__macro31537
                 (let ((__slot31538 (class-slot-offset __klass31535 'macro)))
                   (if __slot31538
                       __slot31538
                       (error '"Unknown slot" 'macro)))))
            (lambda (_%self31530%_ _%stx31531%_)
              (gx#core-apply-expander
               (##unchecked-structure-ref _%self31530%_ __macro31537 '#f '#f)
               _%stx31531%_)))
          gerbil/core/macro-object#macro-object::apply-macro-expander)))
  (bind-specializer!
   gerbil/core/macro-object#macro-object::apply-macro-expander
   gerbil/core/macro-object#macro-object::apply-macro-expander::specialize)
  (bind-method!
   gerbil/core/macro-object#macro-object::t
   'apply-macro-expander
   gerbil/core/macro-object#macro-object::apply-macro-expander
   '#f))
