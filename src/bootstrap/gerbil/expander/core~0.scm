(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (not safe))
  (define gx#current-expander-context (make-parameter '#f))
  (define gx#current-expander-marks (make-parameter '()))
  (define gx#current-expander-phi (make-parameter '0))
  (define gx#current-expander-path (make-parameter '()))
  (define gx#current-expander-eval (make-parameter '#f))
  (define gx#current-expander-compile (make-parameter '#f))
  (define gx#current-expander-module-eval (make-parameter '#f))
  (define gx#current-expander-module-import (make-parameter '#f))
  (define gx#current-expander-module-prelude (make-parameter '#f))
  (define gx#current-expander-allow-rebind? (make-parameter '#f))
  (define gx#current-expander-compiling? (make-parameter '#f))
  (define gx#current-expander-postpone-bodies? (make-parameter '#f))
  (define gx#current-compilation-target (make-parameter 'C))
  (define gx#current-portable-fixnums? (make-parameter '#f))
  (define gx#portable-fixnum?
    (lambda (_%x240645%_)
      (if (fixnum? _%x240645%_)
          (let ((_%max240647%_ (macro-max-fixnum32)))
            (if (##fx>= _%x240645%_ (fxnot _%max240647%_))
                (fx<= _%x240645%_ _%max240647%_)
                '#f))
          '#f)))
  (define gx#expander-context::t
    (##fast-call
     make-class-type
     'gx#expander-context::t
     'expander-context
     (list)
     '(id table)
     (cons (cons 'struct: '#t) '((print: id)))
     ':init!))
  (define gx#expander-context?
    (##fast-call __make-class-predicate gx#expander-context::t))
  (define gx#make-expander-context
    (lambda _%$args240642%_
      (##apply make-instance gx#expander-context::t _%$args240642%_)))
  (define gx#expander-context-id
    (##fast-call __make-class-slot-accessor gx#expander-context::t 'id))
  (define gx#expander-context-table
    (##fast-call __make-class-slot-accessor gx#expander-context::t 'table))
  (define gx#expander-context-id-set!
    (##fast-call __make-class-slot-mutator gx#expander-context::t 'id))
  (define gx#expander-context-table-set!
    (##fast-call __make-class-slot-mutator gx#expander-context::t 'table))
  (define gx#&expander-context-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#expander-context::t
     'id))
  (define gx#&expander-context-table
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#expander-context::t
     'table))
  (define gx#&expander-context-id-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#expander-context::t
     'id))
  (define gx#&expander-context-table-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#expander-context::t
     'table))
  (define gx#root-context::t
    (##fast-call
     make-class-type
     'gx#root-context::t
     'root-context
     (list gx#expander-context::t)
     '()
     (cons (cons 'struct: '#t) '())
     ':init!))
  (define gx#root-context?
    (##fast-call __make-class-predicate gx#root-context::t))
  (define gx#make-root-context
    (lambda _%$args240639%_
      (##apply make-instance gx#root-context::t _%$args240639%_)))
  (define gx#root-context-id
    (##fast-call __make-class-slot-accessor gx#root-context::t 'id))
  (define gx#root-context-table
    (##fast-call __make-class-slot-accessor gx#root-context::t 'table))
  (define gx#root-context-id-set!
    (##fast-call __make-class-slot-mutator gx#root-context::t 'id))
  (define gx#root-context-table-set!
    (##fast-call __make-class-slot-mutator gx#root-context::t 'table))
  (define gx#&root-context-id
    (##fast-call __make-class-slot-unchecked-accessor gx#root-context::t 'id))
  (define gx#&root-context-table
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#root-context::t
     'table))
  (define gx#&root-context-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#root-context::t 'id))
  (define gx#&root-context-table-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#root-context::t
     'table))
  (define gx#phi-context::t
    (##fast-call
     make-class-type
     'gx#phi-context::t
     'phi-context
     (list gx#expander-context::t)
     '(super up down)
     (cons (cons 'struct: '#t) '((print:)))
     ':init!))
  (define gx#phi-context?
    (##fast-call __make-class-predicate gx#phi-context::t))
  (define gx#make-phi-context
    (lambda _%$args240636%_
      (##apply make-instance gx#phi-context::t _%$args240636%_)))
  (define gx#phi-context-super
    (##fast-call __make-class-slot-accessor gx#phi-context::t 'super))
  (define gx#phi-context-up
    (##fast-call __make-class-slot-accessor gx#phi-context::t 'up))
  (define gx#phi-context-down
    (##fast-call __make-class-slot-accessor gx#phi-context::t 'down))
  (define gx#phi-context-id
    (##fast-call __make-class-slot-accessor gx#phi-context::t 'id))
  (define gx#phi-context-table
    (##fast-call __make-class-slot-accessor gx#phi-context::t 'table))
  (define gx#phi-context-super-set!
    (##fast-call __make-class-slot-mutator gx#phi-context::t 'super))
  (define gx#phi-context-up-set!
    (##fast-call __make-class-slot-mutator gx#phi-context::t 'up))
  (define gx#phi-context-down-set!
    (##fast-call __make-class-slot-mutator gx#phi-context::t 'down))
  (define gx#phi-context-id-set!
    (##fast-call __make-class-slot-mutator gx#phi-context::t 'id))
  (define gx#phi-context-table-set!
    (##fast-call __make-class-slot-mutator gx#phi-context::t 'table))
  (define gx#&phi-context-super
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#phi-context::t
     'super))
  (define gx#&phi-context-up
    (##fast-call __make-class-slot-unchecked-accessor gx#phi-context::t 'up))
  (define gx#&phi-context-down
    (##fast-call __make-class-slot-unchecked-accessor gx#phi-context::t 'down))
  (define gx#&phi-context-id
    (##fast-call __make-class-slot-unchecked-accessor gx#phi-context::t 'id))
  (define gx#&phi-context-table
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#phi-context::t
     'table))
  (define gx#&phi-context-super-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#phi-context::t 'super))
  (define gx#&phi-context-up-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#phi-context::t 'up))
  (define gx#&phi-context-down-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#phi-context::t 'down))
  (define gx#&phi-context-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#phi-context::t 'id))
  (define gx#&phi-context-table-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#phi-context::t 'table))
  (define gx#top-context::t
    (##fast-call
     make-class-type
     'gx#top-context::t
     'top-context
     (list gx#phi-context::t)
     '()
     (cons (cons 'struct: '#t) '())
     ':init!))
  (define gx#top-context?
    (##fast-call __make-class-predicate gx#top-context::t))
  (define gx#make-top-context
    (lambda _%$args240633%_
      (##apply make-instance gx#top-context::t _%$args240633%_)))
  (define gx#top-context-id
    (##fast-call __make-class-slot-accessor gx#top-context::t 'id))
  (define gx#top-context-table
    (##fast-call __make-class-slot-accessor gx#top-context::t 'table))
  (define gx#top-context-super
    (##fast-call __make-class-slot-accessor gx#top-context::t 'super))
  (define gx#top-context-up
    (##fast-call __make-class-slot-accessor gx#top-context::t 'up))
  (define gx#top-context-down
    (##fast-call __make-class-slot-accessor gx#top-context::t 'down))
  (define gx#top-context-id-set!
    (##fast-call __make-class-slot-mutator gx#top-context::t 'id))
  (define gx#top-context-table-set!
    (##fast-call __make-class-slot-mutator gx#top-context::t 'table))
  (define gx#top-context-super-set!
    (##fast-call __make-class-slot-mutator gx#top-context::t 'super))
  (define gx#top-context-up-set!
    (##fast-call __make-class-slot-mutator gx#top-context::t 'up))
  (define gx#top-context-down-set!
    (##fast-call __make-class-slot-mutator gx#top-context::t 'down))
  (define gx#&top-context-id
    (##fast-call __make-class-slot-unchecked-accessor gx#top-context::t 'id))
  (define gx#&top-context-table
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#top-context::t
     'table))
  (define gx#&top-context-super
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#top-context::t
     'super))
  (define gx#&top-context-up
    (##fast-call __make-class-slot-unchecked-accessor gx#top-context::t 'up))
  (define gx#&top-context-down
    (##fast-call __make-class-slot-unchecked-accessor gx#top-context::t 'down))
  (define gx#&top-context-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#top-context::t 'id))
  (define gx#&top-context-table-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#top-context::t 'table))
  (define gx#&top-context-super-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#top-context::t 'super))
  (define gx#&top-context-up-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#top-context::t 'up))
  (define gx#&top-context-down-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#top-context::t 'down))
  (define gx#module-context::t
    (##fast-call
     make-class-type
     'gx#module-context::t
     'module-context
     (list gx#top-context::t)
     '(ns path import export e code submodules)
     (cons (cons 'struct: '#t) '((print:)))
     ':init!))
  (define gx#module-context?
    (##fast-call __make-class-predicate gx#module-context::t))
  (define gx#make-module-context
    (lambda _%$args240630%_
      (##apply make-instance gx#module-context::t _%$args240630%_)))
  (define gx#module-context-ns
    (##fast-call __make-class-slot-accessor gx#module-context::t 'ns))
  (define gx#module-context-path
    (##fast-call __make-class-slot-accessor gx#module-context::t 'path))
  (define gx#module-context-import
    (##fast-call __make-class-slot-accessor gx#module-context::t 'import))
  (define gx#module-context-export
    (##fast-call __make-class-slot-accessor gx#module-context::t 'export))
  (define gx#module-context-e
    (##fast-call __make-class-slot-accessor gx#module-context::t 'e))
  (define gx#module-context-code
    (##fast-call __make-class-slot-accessor gx#module-context::t 'code))
  (define gx#module-context-submodules
    (##fast-call __make-class-slot-accessor gx#module-context::t 'submodules))
  (define gx#module-context-id
    (##fast-call __make-class-slot-accessor gx#module-context::t 'id))
  (define gx#module-context-table
    (##fast-call __make-class-slot-accessor gx#module-context::t 'table))
  (define gx#module-context-super
    (##fast-call __make-class-slot-accessor gx#module-context::t 'super))
  (define gx#module-context-up
    (##fast-call __make-class-slot-accessor gx#module-context::t 'up))
  (define gx#module-context-down
    (##fast-call __make-class-slot-accessor gx#module-context::t 'down))
  (define gx#module-context-ns-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'ns))
  (define gx#module-context-path-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'path))
  (define gx#module-context-import-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'import))
  (define gx#module-context-export-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'export))
  (define gx#module-context-e-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'e))
  (define gx#module-context-code-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'code))
  (define gx#module-context-submodules-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'submodules))
  (define gx#module-context-id-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'id))
  (define gx#module-context-table-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'table))
  (define gx#module-context-super-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'super))
  (define gx#module-context-up-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'up))
  (define gx#module-context-down-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'down))
  (define gx#&module-context-ns
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-context::t
     'ns))
  (define gx#&module-context-path
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-context::t
     'path))
  (define gx#&module-context-import
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-context::t
     'import))
  (define gx#&module-context-export
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-context::t
     'export))
  (define gx#&module-context-e
    (##fast-call __make-class-slot-unchecked-accessor gx#module-context::t 'e))
  (define gx#&module-context-code
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-context::t
     'code))
  (define gx#&module-context-submodules
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-context::t
     'submodules))
  (define gx#&module-context-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-context::t
     'id))
  (define gx#&module-context-table
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-context::t
     'table))
  (define gx#&module-context-super
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-context::t
     'super))
  (define gx#&module-context-up
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-context::t
     'up))
  (define gx#&module-context-down
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-context::t
     'down))
  (define gx#&module-context-ns-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#module-context::t 'ns))
  (define gx#&module-context-path-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-context::t
     'path))
  (define gx#&module-context-import-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-context::t
     'import))
  (define gx#&module-context-export-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-context::t
     'export))
  (define gx#&module-context-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#module-context::t 'e))
  (define gx#&module-context-code-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-context::t
     'code))
  (define gx#&module-context-submodules-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-context::t
     'submodules))
  (define gx#&module-context-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#module-context::t 'id))
  (define gx#&module-context-table-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-context::t
     'table))
  (define gx#&module-context-super-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-context::t
     'super))
  (define gx#&module-context-up-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#module-context::t 'up))
  (define gx#&module-context-down-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-context::t
     'down))
  (define gx#prelude-context::t
    (##fast-call
     make-class-type
     'gx#prelude-context::t
     'prelude-context
     (list gx#top-context::t)
     '(path import e)
     (cons (cons 'struct: '#t) '((print:)))
     ':init!))
  (define gx#prelude-context?
    (##fast-call __make-class-predicate gx#prelude-context::t))
  (define gx#make-prelude-context
    (lambda _%$args240627%_
      (##apply make-instance gx#prelude-context::t _%$args240627%_)))
  (define gx#prelude-context-path
    (##fast-call __make-class-slot-accessor gx#prelude-context::t 'path))
  (define gx#prelude-context-import
    (##fast-call __make-class-slot-accessor gx#prelude-context::t 'import))
  (define gx#prelude-context-e
    (##fast-call __make-class-slot-accessor gx#prelude-context::t 'e))
  (define gx#prelude-context-id
    (##fast-call __make-class-slot-accessor gx#prelude-context::t 'id))
  (define gx#prelude-context-table
    (##fast-call __make-class-slot-accessor gx#prelude-context::t 'table))
  (define gx#prelude-context-super
    (##fast-call __make-class-slot-accessor gx#prelude-context::t 'super))
  (define gx#prelude-context-up
    (##fast-call __make-class-slot-accessor gx#prelude-context::t 'up))
  (define gx#prelude-context-down
    (##fast-call __make-class-slot-accessor gx#prelude-context::t 'down))
  (define gx#prelude-context-path-set!
    (##fast-call __make-class-slot-mutator gx#prelude-context::t 'path))
  (define gx#prelude-context-import-set!
    (##fast-call __make-class-slot-mutator gx#prelude-context::t 'import))
  (define gx#prelude-context-e-set!
    (##fast-call __make-class-slot-mutator gx#prelude-context::t 'e))
  (define gx#prelude-context-id-set!
    (##fast-call __make-class-slot-mutator gx#prelude-context::t 'id))
  (define gx#prelude-context-table-set!
    (##fast-call __make-class-slot-mutator gx#prelude-context::t 'table))
  (define gx#prelude-context-super-set!
    (##fast-call __make-class-slot-mutator gx#prelude-context::t 'super))
  (define gx#prelude-context-up-set!
    (##fast-call __make-class-slot-mutator gx#prelude-context::t 'up))
  (define gx#prelude-context-down-set!
    (##fast-call __make-class-slot-mutator gx#prelude-context::t 'down))
  (define gx#&prelude-context-path
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#prelude-context::t
     'path))
  (define gx#&prelude-context-import
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#prelude-context::t
     'import))
  (define gx#&prelude-context-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#prelude-context::t
     'e))
  (define gx#&prelude-context-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#prelude-context::t
     'id))
  (define gx#&prelude-context-table
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#prelude-context::t
     'table))
  (define gx#&prelude-context-super
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#prelude-context::t
     'super))
  (define gx#&prelude-context-up
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#prelude-context::t
     'up))
  (define gx#&prelude-context-down
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#prelude-context::t
     'down))
  (define gx#&prelude-context-path-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#prelude-context::t
     'path))
  (define gx#&prelude-context-import-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#prelude-context::t
     'import))
  (define gx#&prelude-context-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#prelude-context::t 'e))
  (define gx#&prelude-context-id-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#prelude-context::t
     'id))
  (define gx#&prelude-context-table-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#prelude-context::t
     'table))
  (define gx#&prelude-context-super-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#prelude-context::t
     'super))
  (define gx#&prelude-context-up-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#prelude-context::t
     'up))
  (define gx#&prelude-context-down-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#prelude-context::t
     'down))
  (define gx#local-context::t
    (##fast-call
     make-class-type
     'gx#local-context::t
     'local-context
     (list gx#phi-context::t)
     '()
     (cons (cons 'struct: '#t) '())
     ':init!))
  (define gx#local-context?
    (##fast-call __make-class-predicate gx#local-context::t))
  (define gx#make-local-context
    (lambda _%$args240624%_
      (##apply make-instance gx#local-context::t _%$args240624%_)))
  (define gx#local-context-id
    (##fast-call __make-class-slot-accessor gx#local-context::t 'id))
  (define gx#local-context-table
    (##fast-call __make-class-slot-accessor gx#local-context::t 'table))
  (define gx#local-context-super
    (##fast-call __make-class-slot-accessor gx#local-context::t 'super))
  (define gx#local-context-up
    (##fast-call __make-class-slot-accessor gx#local-context::t 'up))
  (define gx#local-context-down
    (##fast-call __make-class-slot-accessor gx#local-context::t 'down))
  (define gx#local-context-id-set!
    (##fast-call __make-class-slot-mutator gx#local-context::t 'id))
  (define gx#local-context-table-set!
    (##fast-call __make-class-slot-mutator gx#local-context::t 'table))
  (define gx#local-context-super-set!
    (##fast-call __make-class-slot-mutator gx#local-context::t 'super))
  (define gx#local-context-up-set!
    (##fast-call __make-class-slot-mutator gx#local-context::t 'up))
  (define gx#local-context-down-set!
    (##fast-call __make-class-slot-mutator gx#local-context::t 'down))
  (define gx#&local-context-id
    (##fast-call __make-class-slot-unchecked-accessor gx#local-context::t 'id))
  (define gx#&local-context-table
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-context::t
     'table))
  (define gx#&local-context-super
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-context::t
     'super))
  (define gx#&local-context-up
    (##fast-call __make-class-slot-unchecked-accessor gx#local-context::t 'up))
  (define gx#&local-context-down
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-context::t
     'down))
  (define gx#&local-context-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#local-context::t 'id))
  (define gx#&local-context-table-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#local-context::t
     'table))
  (define gx#&local-context-super-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#local-context::t
     'super))
  (define gx#&local-context-up-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#local-context::t 'up))
  (define gx#&local-context-down-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#local-context::t
     'down))
  (define gx#phi-context:::init!__%
    (lambda (_%self240574%_ _%id240575%_ _%super240576%_ _%view240577%_)
      (let ((_%self240587%_ _%self240574%_))
        (##unchecked-structure-set! _%self240587%_ _%id240575%_ '1 '#f '#f)
        (##unchecked-structure-set!
         _%self240587%_
         (let ((_%$e240600%_ _%view240577%_))
           (if _%$e240600%_
               _%$e240600%_
               (##fast-call make-symbolic-table__% '#f '0)))
         '2
         '#f
         '#f)
        (##unchecked-structure-set!
         _%self240587%_
         _%super240576%_
         '3
         '#f
         '#f))))
  (define gx#phi-context:::init!__0
    (lambda (_%self240606%_ _%id240607%_)
      (let* ((_%super240609%_ (gx#current-expander-context))
             (_%view240611%_ '#f))
        (gx#phi-context:::init!__%
         _%self240606%_
         _%id240607%_
         _%super240609%_
         _%view240611%_))))
  (define gx#phi-context:::init!__1
    (lambda (_%self240613%_ _%id240614%_ _%super240615%_)
      (let ((_%view240617%_ '#f))
        (gx#phi-context:::init!__%
         _%self240613%_
         _%id240614%_
         _%super240615%_
         _%view240617%_))))
  (define gx#phi-context:::init!
    (lambda (_g240690_
             _g240691_
             #!optional
             (_g240692_ '#!missing-argument)
             (_g240693_ '#!missing-argument))
      (cond ((##eq? _g240692_ '#!missing-argument)
             (gx#phi-context:::init!__0 _g240690_ _g240691_))
            ((##eq? _g240693_ '#!missing-argument)
             (gx#phi-context:::init!__1 _g240690_ _g240691_ _g240692_))
            (else
             (gx#phi-context:::init!__%
              _g240690_
              _g240691_
              _g240692_
              _g240693_)))))
  (##fast-call
   bind-method!__%
   gx#phi-context::t
   ':init!
   gx#phi-context:::init!
   '#f)
  (define gx#local-context:::init!__%
    (lambda (_%self240413%_ _%super240414%_)
      (let* ((_%self240424%_ _%self240413%_)
             (_%id240436%_ (##gensym 'L))
             (_%table240438%_
              (if _%super240414%_
                  (##fast-call
                   gx#make-local-view__0
                   _%id240436%_
                   (##unchecked-structure-ref _%super240414%_ '2 '#f '#f)
                   _%super240414%_)
                  (##fast-call make-symbolic-table__% '#f '0))))
        (##unchecked-structure-set! _%self240424%_ _%id240436%_ '1 '#f '#f)
        (##unchecked-structure-set! _%self240424%_ _%table240438%_ '2 '#f '#f)
        (##unchecked-structure-set!
         _%self240424%_
         _%super240414%_
         '3
         '#f
         '#f))))
  (define gx#local-context:::init!__0
    (lambda (_%self240444%_)
      (let ((_%super240446%_ (gx#current-expander-context)))
        (gx#local-context:::init!__% _%self240444%_ _%super240446%_))))
  (define gx#local-context:::init!
    (lambda (_g240694_ #!optional (_g240695_ '#!missing-argument))
      (cond ((##eq? _g240695_ '#!missing-argument)
             (gx#local-context:::init!__0 _g240694_))
            (else (gx#local-context:::init!__% _g240694_ _g240695_)))))
  (##fast-call
   bind-method!__%
   gx#local-context::t
   ':init!
   gx#local-context:::init!
   '#f)
  (define gx#binding::t
    (##fast-call
     make-class-type
     'gx#binding::t
     'binding
     (list)
     '(id key phi properties)
     (cons (cons 'struct: '#t) '((print: id)))
     ':init!))
  (define gx#binding? (##fast-call __make-class-predicate gx#binding::t))
  (define gx#make-binding
    (lambda _%$args240287%_
      (##apply make-instance gx#binding::t _%$args240287%_)))
  (define gx#binding-id
    (##fast-call __make-class-slot-accessor gx#binding::t 'id))
  (define gx#binding-key
    (##fast-call __make-class-slot-accessor gx#binding::t 'key))
  (define gx#binding-phi
    (##fast-call __make-class-slot-accessor gx#binding::t 'phi))
  (define gx#binding-properties
    (##fast-call __make-class-slot-accessor gx#binding::t 'properties))
  (define gx#binding-id-set!
    (##fast-call __make-class-slot-mutator gx#binding::t 'id))
  (define gx#binding-key-set!
    (##fast-call __make-class-slot-mutator gx#binding::t 'key))
  (define gx#binding-phi-set!
    (##fast-call __make-class-slot-mutator gx#binding::t 'phi))
  (define gx#binding-properties-set!
    (##fast-call __make-class-slot-mutator gx#binding::t 'properties))
  (define gx#&binding-id
    (##fast-call __make-class-slot-unchecked-accessor gx#binding::t 'id))
  (define gx#&binding-key
    (##fast-call __make-class-slot-unchecked-accessor gx#binding::t 'key))
  (define gx#&binding-phi
    (##fast-call __make-class-slot-unchecked-accessor gx#binding::t 'phi))
  (define gx#&binding-properties
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#binding::t
     'properties))
  (define gx#&binding-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#binding::t 'id))
  (define gx#&binding-key-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#binding::t 'key))
  (define gx#&binding-phi-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#binding::t 'phi))
  (define gx#&binding-properties-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#binding::t
     'properties))
  (define gx#binding:::init!
    (lambda (_%self240261%_ _%id240262%_ _%key240263%_ _%phi240264%_)
      (let ((_%self240274%_ _%self240261%_))
        (##unchecked-structure-set! _%self240274%_ _%id240262%_ '1 '#f '#f)
        (##unchecked-structure-set! _%self240274%_ _%key240263%_ '2 '#f '#f)
        (##unchecked-structure-set! _%self240274%_ _%phi240264%_ '3 '#f '#f))))
  (##fast-call bind-method!__% gx#binding::t ':init! gx#binding:::init! '#f)
  (define gx#runtime-binding::t
    (##fast-call
     make-class-type
     'gx#runtime-binding::t
     'runtime-binding
     (list gx#binding::t)
     '(type macro mutable?)
     (cons (cons 'struct: '#t) '((print:)))
     ':init!))
  (define gx#runtime-binding?
    (##fast-call __make-class-predicate gx#runtime-binding::t))
  (define gx#make-runtime-binding
    (lambda _%$args240136%_
      (##apply make-instance gx#runtime-binding::t _%$args240136%_)))
  (define gx#runtime-binding-type
    (##fast-call __make-class-slot-accessor gx#runtime-binding::t 'type))
  (define gx#runtime-binding-macro
    (##fast-call __make-class-slot-accessor gx#runtime-binding::t 'macro))
  (define gx#runtime-binding-mutable?
    (##fast-call __make-class-slot-accessor gx#runtime-binding::t 'mutable?))
  (define gx#runtime-binding-id
    (##fast-call __make-class-slot-accessor gx#runtime-binding::t 'id))
  (define gx#runtime-binding-key
    (##fast-call __make-class-slot-accessor gx#runtime-binding::t 'key))
  (define gx#runtime-binding-phi
    (##fast-call __make-class-slot-accessor gx#runtime-binding::t 'phi))
  (define gx#runtime-binding-properties
    (##fast-call __make-class-slot-accessor gx#runtime-binding::t 'properties))
  (define gx#runtime-binding-type-set!
    (##fast-call __make-class-slot-mutator gx#runtime-binding::t 'type))
  (define gx#runtime-binding-macro-set!
    (##fast-call __make-class-slot-mutator gx#runtime-binding::t 'macro))
  (define gx#runtime-binding-mutable?-set!
    (##fast-call __make-class-slot-mutator gx#runtime-binding::t 'mutable?))
  (define gx#runtime-binding-id-set!
    (##fast-call __make-class-slot-mutator gx#runtime-binding::t 'id))
  (define gx#runtime-binding-key-set!
    (##fast-call __make-class-slot-mutator gx#runtime-binding::t 'key))
  (define gx#runtime-binding-phi-set!
    (##fast-call __make-class-slot-mutator gx#runtime-binding::t 'phi))
  (define gx#runtime-binding-properties-set!
    (##fast-call __make-class-slot-mutator gx#runtime-binding::t 'properties))
  (define gx#&runtime-binding-type
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#runtime-binding::t
     'type))
  (define gx#&runtime-binding-macro
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#runtime-binding::t
     'macro))
  (define gx#&runtime-binding-mutable?
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#runtime-binding::t
     'mutable?))
  (define gx#&runtime-binding-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#runtime-binding::t
     'id))
  (define gx#&runtime-binding-key
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#runtime-binding::t
     'key))
  (define gx#&runtime-binding-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#runtime-binding::t
     'phi))
  (define gx#&runtime-binding-properties
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#runtime-binding::t
     'properties))
  (define gx#&runtime-binding-type-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#runtime-binding::t
     'type))
  (define gx#&runtime-binding-macro-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#runtime-binding::t
     'macro))
  (define gx#&runtime-binding-mutable?-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#runtime-binding::t
     'mutable?))
  (define gx#&runtime-binding-id-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#runtime-binding::t
     'id))
  (define gx#&runtime-binding-key-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#runtime-binding::t
     'key))
  (define gx#&runtime-binding-phi-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#runtime-binding::t
     'phi))
  (define gx#&runtime-binding-properties-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#runtime-binding::t
     'properties))
  (define gx#local-binding::t
    (##fast-call
     make-class-type
     'gx#local-binding::t
     'local-binding
     (list gx#runtime-binding::t)
     '()
     (cons (cons 'struct: '#t) '())
     ':init!))
  (define gx#local-binding?
    (##fast-call __make-class-predicate gx#local-binding::t))
  (define gx#make-local-binding
    (lambda _%$args240133%_
      (##apply make-instance gx#local-binding::t _%$args240133%_)))
  (define gx#local-binding-id
    (##fast-call __make-class-slot-accessor gx#local-binding::t 'id))
  (define gx#local-binding-key
    (##fast-call __make-class-slot-accessor gx#local-binding::t 'key))
  (define gx#local-binding-phi
    (##fast-call __make-class-slot-accessor gx#local-binding::t 'phi))
  (define gx#local-binding-properties
    (##fast-call __make-class-slot-accessor gx#local-binding::t 'properties))
  (define gx#local-binding-type
    (##fast-call __make-class-slot-accessor gx#local-binding::t 'type))
  (define gx#local-binding-macro
    (##fast-call __make-class-slot-accessor gx#local-binding::t 'macro))
  (define gx#local-binding-mutable?
    (##fast-call __make-class-slot-accessor gx#local-binding::t 'mutable?))
  (define gx#local-binding-id-set!
    (##fast-call __make-class-slot-mutator gx#local-binding::t 'id))
  (define gx#local-binding-key-set!
    (##fast-call __make-class-slot-mutator gx#local-binding::t 'key))
  (define gx#local-binding-phi-set!
    (##fast-call __make-class-slot-mutator gx#local-binding::t 'phi))
  (define gx#local-binding-properties-set!
    (##fast-call __make-class-slot-mutator gx#local-binding::t 'properties))
  (define gx#local-binding-type-set!
    (##fast-call __make-class-slot-mutator gx#local-binding::t 'type))
  (define gx#local-binding-macro-set!
    (##fast-call __make-class-slot-mutator gx#local-binding::t 'macro))
  (define gx#local-binding-mutable?-set!
    (##fast-call __make-class-slot-mutator gx#local-binding::t 'mutable?))
  (define gx#&local-binding-id
    (##fast-call __make-class-slot-unchecked-accessor gx#local-binding::t 'id))
  (define gx#&local-binding-key
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-binding::t
     'key))
  (define gx#&local-binding-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-binding::t
     'phi))
  (define gx#&local-binding-properties
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-binding::t
     'properties))
  (define gx#&local-binding-type
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-binding::t
     'type))
  (define gx#&local-binding-macro
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-binding::t
     'macro))
  (define gx#&local-binding-mutable?
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-binding::t
     'mutable?))
  (define gx#&local-binding-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#local-binding::t 'id))
  (define gx#&local-binding-key-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#local-binding::t 'key))
  (define gx#&local-binding-phi-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#local-binding::t 'phi))
  (define gx#&local-binding-properties-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#local-binding::t
     'properties))
  (define gx#&local-binding-type-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#local-binding::t
     'type))
  (define gx#&local-binding-macro-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#local-binding::t
     'macro))
  (define gx#&local-binding-mutable?-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#local-binding::t
     'mutable?))
  (define gx#top-binding::t
    (##fast-call
     make-class-type
     'gx#top-binding::t
     'top-binding
     (list gx#runtime-binding::t)
     '()
     (cons (cons 'struct: '#t) '())
     ':init!))
  (define gx#top-binding?
    (##fast-call __make-class-predicate gx#top-binding::t))
  (define gx#make-top-binding
    (lambda _%$args240130%_
      (##apply make-instance gx#top-binding::t _%$args240130%_)))
  (define gx#top-binding-id
    (##fast-call __make-class-slot-accessor gx#top-binding::t 'id))
  (define gx#top-binding-key
    (##fast-call __make-class-slot-accessor gx#top-binding::t 'key))
  (define gx#top-binding-phi
    (##fast-call __make-class-slot-accessor gx#top-binding::t 'phi))
  (define gx#top-binding-properties
    (##fast-call __make-class-slot-accessor gx#top-binding::t 'properties))
  (define gx#top-binding-type
    (##fast-call __make-class-slot-accessor gx#top-binding::t 'type))
  (define gx#top-binding-macro
    (##fast-call __make-class-slot-accessor gx#top-binding::t 'macro))
  (define gx#top-binding-mutable?
    (##fast-call __make-class-slot-accessor gx#top-binding::t 'mutable?))
  (define gx#top-binding-id-set!
    (##fast-call __make-class-slot-mutator gx#top-binding::t 'id))
  (define gx#top-binding-key-set!
    (##fast-call __make-class-slot-mutator gx#top-binding::t 'key))
  (define gx#top-binding-phi-set!
    (##fast-call __make-class-slot-mutator gx#top-binding::t 'phi))
  (define gx#top-binding-properties-set!
    (##fast-call __make-class-slot-mutator gx#top-binding::t 'properties))
  (define gx#top-binding-type-set!
    (##fast-call __make-class-slot-mutator gx#top-binding::t 'type))
  (define gx#top-binding-macro-set!
    (##fast-call __make-class-slot-mutator gx#top-binding::t 'macro))
  (define gx#top-binding-mutable?-set!
    (##fast-call __make-class-slot-mutator gx#top-binding::t 'mutable?))
  (define gx#&top-binding-id
    (##fast-call __make-class-slot-unchecked-accessor gx#top-binding::t 'id))
  (define gx#&top-binding-key
    (##fast-call __make-class-slot-unchecked-accessor gx#top-binding::t 'key))
  (define gx#&top-binding-phi
    (##fast-call __make-class-slot-unchecked-accessor gx#top-binding::t 'phi))
  (define gx#&top-binding-properties
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#top-binding::t
     'properties))
  (define gx#&top-binding-type
    (##fast-call __make-class-slot-unchecked-accessor gx#top-binding::t 'type))
  (define gx#&top-binding-macro
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#top-binding::t
     'macro))
  (define gx#&top-binding-mutable?
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#top-binding::t
     'mutable?))
  (define gx#&top-binding-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#top-binding::t 'id))
  (define gx#&top-binding-key-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#top-binding::t 'key))
  (define gx#&top-binding-phi-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#top-binding::t 'phi))
  (define gx#&top-binding-properties-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#top-binding::t
     'properties))
  (define gx#&top-binding-type-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#top-binding::t 'type))
  (define gx#&top-binding-macro-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#top-binding::t 'macro))
  (define gx#&top-binding-mutable?-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#top-binding::t
     'mutable?))
  (define gx#module-binding::t
    (##fast-call
     make-class-type
     'gx#module-binding::t
     'module-binding
     (list gx#top-binding::t)
     '(context)
     (cons (cons 'struct: '#t) '((print:)))
     ':init!))
  (define gx#module-binding?
    (##fast-call __make-class-predicate gx#module-binding::t))
  (define gx#make-module-binding
    (lambda _%$args240127%_
      (##apply make-instance gx#module-binding::t _%$args240127%_)))
  (define gx#module-binding-context
    (##fast-call __make-class-slot-accessor gx#module-binding::t 'context))
  (define gx#module-binding-id
    (##fast-call __make-class-slot-accessor gx#module-binding::t 'id))
  (define gx#module-binding-key
    (##fast-call __make-class-slot-accessor gx#module-binding::t 'key))
  (define gx#module-binding-phi
    (##fast-call __make-class-slot-accessor gx#module-binding::t 'phi))
  (define gx#module-binding-properties
    (##fast-call __make-class-slot-accessor gx#module-binding::t 'properties))
  (define gx#module-binding-type
    (##fast-call __make-class-slot-accessor gx#module-binding::t 'type))
  (define gx#module-binding-macro
    (##fast-call __make-class-slot-accessor gx#module-binding::t 'macro))
  (define gx#module-binding-mutable?
    (##fast-call __make-class-slot-accessor gx#module-binding::t 'mutable?))
  (define gx#module-binding-context-set!
    (##fast-call __make-class-slot-mutator gx#module-binding::t 'context))
  (define gx#module-binding-id-set!
    (##fast-call __make-class-slot-mutator gx#module-binding::t 'id))
  (define gx#module-binding-key-set!
    (##fast-call __make-class-slot-mutator gx#module-binding::t 'key))
  (define gx#module-binding-phi-set!
    (##fast-call __make-class-slot-mutator gx#module-binding::t 'phi))
  (define gx#module-binding-properties-set!
    (##fast-call __make-class-slot-mutator gx#module-binding::t 'properties))
  (define gx#module-binding-type-set!
    (##fast-call __make-class-slot-mutator gx#module-binding::t 'type))
  (define gx#module-binding-macro-set!
    (##fast-call __make-class-slot-mutator gx#module-binding::t 'macro))
  (define gx#module-binding-mutable?-set!
    (##fast-call __make-class-slot-mutator gx#module-binding::t 'mutable?))
  (define gx#&module-binding-context
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-binding::t
     'context))
  (define gx#&module-binding-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-binding::t
     'id))
  (define gx#&module-binding-key
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-binding::t
     'key))
  (define gx#&module-binding-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-binding::t
     'phi))
  (define gx#&module-binding-properties
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-binding::t
     'properties))
  (define gx#&module-binding-type
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-binding::t
     'type))
  (define gx#&module-binding-macro
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-binding::t
     'macro))
  (define gx#&module-binding-mutable?
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-binding::t
     'mutable?))
  (define gx#&module-binding-context-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-binding::t
     'context))
  (define gx#&module-binding-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#module-binding::t 'id))
  (define gx#&module-binding-key-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-binding::t
     'key))
  (define gx#&module-binding-phi-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-binding::t
     'phi))
  (define gx#&module-binding-properties-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-binding::t
     'properties))
  (define gx#&module-binding-type-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-binding::t
     'type))
  (define gx#&module-binding-macro-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-binding::t
     'macro))
  (define gx#&module-binding-mutable?-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-binding::t
     'mutable?))
  (define gx#extern-binding::t
    (##fast-call
     make-class-type
     'gx#extern-binding::t
     'extern-binding
     (list gx#top-binding::t)
     '()
     (cons (cons 'struct: '#t) '())
     ':init!))
  (define gx#extern-binding?
    (##fast-call __make-class-predicate gx#extern-binding::t))
  (define gx#make-extern-binding
    (lambda _%$args240124%_
      (##apply make-instance gx#extern-binding::t _%$args240124%_)))
  (define gx#extern-binding-id
    (##fast-call __make-class-slot-accessor gx#extern-binding::t 'id))
  (define gx#extern-binding-key
    (##fast-call __make-class-slot-accessor gx#extern-binding::t 'key))
  (define gx#extern-binding-phi
    (##fast-call __make-class-slot-accessor gx#extern-binding::t 'phi))
  (define gx#extern-binding-properties
    (##fast-call __make-class-slot-accessor gx#extern-binding::t 'properties))
  (define gx#extern-binding-type
    (##fast-call __make-class-slot-accessor gx#extern-binding::t 'type))
  (define gx#extern-binding-macro
    (##fast-call __make-class-slot-accessor gx#extern-binding::t 'macro))
  (define gx#extern-binding-mutable?
    (##fast-call __make-class-slot-accessor gx#extern-binding::t 'mutable?))
  (define gx#extern-binding-id-set!
    (##fast-call __make-class-slot-mutator gx#extern-binding::t 'id))
  (define gx#extern-binding-key-set!
    (##fast-call __make-class-slot-mutator gx#extern-binding::t 'key))
  (define gx#extern-binding-phi-set!
    (##fast-call __make-class-slot-mutator gx#extern-binding::t 'phi))
  (define gx#extern-binding-properties-set!
    (##fast-call __make-class-slot-mutator gx#extern-binding::t 'properties))
  (define gx#extern-binding-type-set!
    (##fast-call __make-class-slot-mutator gx#extern-binding::t 'type))
  (define gx#extern-binding-macro-set!
    (##fast-call __make-class-slot-mutator gx#extern-binding::t 'macro))
  (define gx#extern-binding-mutable?-set!
    (##fast-call __make-class-slot-mutator gx#extern-binding::t 'mutable?))
  (define gx#&extern-binding-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#extern-binding::t
     'id))
  (define gx#&extern-binding-key
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#extern-binding::t
     'key))
  (define gx#&extern-binding-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#extern-binding::t
     'phi))
  (define gx#&extern-binding-properties
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#extern-binding::t
     'properties))
  (define gx#&extern-binding-type
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#extern-binding::t
     'type))
  (define gx#&extern-binding-macro
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#extern-binding::t
     'macro))
  (define gx#&extern-binding-mutable?
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#extern-binding::t
     'mutable?))
  (define gx#&extern-binding-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#extern-binding::t 'id))
  (define gx#&extern-binding-key-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#extern-binding::t
     'key))
  (define gx#&extern-binding-phi-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#extern-binding::t
     'phi))
  (define gx#&extern-binding-properties-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#extern-binding::t
     'properties))
  (define gx#&extern-binding-type-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#extern-binding::t
     'type))
  (define gx#&extern-binding-macro-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#extern-binding::t
     'macro))
  (define gx#&extern-binding-mutable?-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#extern-binding::t
     'mutable?))
  (define gx#runtime-binding:::init! gx#binding:::init!)
  (##fast-call
   bind-method!__%
   gx#runtime-binding::t
   ':init!
   gx#runtime-binding:::init!
   '#f)
  (define gx#local-binding:::init! gx#binding:::init!)
  (##fast-call
   bind-method!__%
   gx#local-binding::t
   ':init!
   gx#local-binding:::init!
   '#f)
  (define gx#top-binding:::init! gx#binding:::init!)
  (##fast-call
   bind-method!__%
   gx#top-binding::t
   ':init!
   gx#top-binding:::init!
   '#f)
  (define gx#module-binding:::init!
    (lambda (_%self239731%_
             _%id239732%_
             _%key239733%_
             _%phi239734%_
             _%ctx239735%_)
      (let ((_%self239745%_ _%self239731%_))
        (gx#binding:::init!
         _%self239745%_
         _%id239732%_
         _%key239733%_
         _%phi239734%_)
        (##unchecked-structure-set! _%self239745%_ _%ctx239735%_ '8 '#f '#f))))
  (##fast-call
   bind-method!__%
   gx#module-binding::t
   ':init!
   gx#module-binding:::init!
   '#f)
  (define gx#extern-binding:::init! gx#binding:::init!)
  (##fast-call
   bind-method!__%
   gx#extern-binding::t
   ':init!
   gx#extern-binding:::init!
   '#f)
  (define gx#syntax-binding::t
    (##fast-call
     make-class-type
     'gx#syntax-binding::t
     'syntax-binding
     (list gx#binding::t)
     '(e)
     (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '((print:))))
     ':init!))
  (define gx#syntax-binding?
    (##fast-call __make-class-predicate gx#syntax-binding::t))
  (define gx#make-syntax-binding
    (lambda _%$args239484%_
      (##apply make-instance gx#syntax-binding::t _%$args239484%_)))
  (define gx#syntax-binding-e
    (##fast-call __make-class-slot-accessor gx#syntax-binding::t 'e))
  (define gx#syntax-binding-id
    (##fast-call __make-class-slot-accessor gx#syntax-binding::t 'id))
  (define gx#syntax-binding-key
    (##fast-call __make-class-slot-accessor gx#syntax-binding::t 'key))
  (define gx#syntax-binding-phi
    (##fast-call __make-class-slot-accessor gx#syntax-binding::t 'phi))
  (define gx#syntax-binding-properties
    (##fast-call __make-class-slot-accessor gx#syntax-binding::t 'properties))
  (define gx#syntax-binding-e-set!
    (##fast-call __make-class-slot-mutator gx#syntax-binding::t 'e))
  (define gx#syntax-binding-id-set!
    (##fast-call __make-class-slot-mutator gx#syntax-binding::t 'id))
  (define gx#syntax-binding-key-set!
    (##fast-call __make-class-slot-mutator gx#syntax-binding::t 'key))
  (define gx#syntax-binding-phi-set!
    (##fast-call __make-class-slot-mutator gx#syntax-binding::t 'phi))
  (define gx#syntax-binding-properties-set!
    (##fast-call __make-class-slot-mutator gx#syntax-binding::t 'properties))
  (define gx#&syntax-binding-e
    (##fast-call __make-class-slot-unchecked-accessor gx#syntax-binding::t 'e))
  (define gx#&syntax-binding-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#syntax-binding::t
     'id))
  (define gx#&syntax-binding-key
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#syntax-binding::t
     'key))
  (define gx#&syntax-binding-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#syntax-binding::t
     'phi))
  (define gx#&syntax-binding-properties
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#syntax-binding::t
     'properties))
  (define gx#&syntax-binding-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#syntax-binding::t 'e))
  (define gx#&syntax-binding-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#syntax-binding::t 'id))
  (define gx#&syntax-binding-key-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#syntax-binding::t
     'key))
  (define gx#&syntax-binding-phi-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#syntax-binding::t
     'phi))
  (define gx#&syntax-binding-properties-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#syntax-binding::t
     'properties))
  (define gx#import-binding::t
    (##fast-call
     make-class-type
     'gx#import-binding::t
     'import-binding
     (list gx#binding::t)
     '(e context weak?)
     (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '((print:))))
     ':init!))
  (define gx#import-binding?
    (##fast-call __make-class-predicate gx#import-binding::t))
  (define gx#make-import-binding
    (lambda _%$args239481%_
      (##apply make-instance gx#import-binding::t _%$args239481%_)))
  (define gx#import-binding-e
    (##fast-call __make-class-slot-accessor gx#import-binding::t 'e))
  (define gx#import-binding-context
    (##fast-call __make-class-slot-accessor gx#import-binding::t 'context))
  (define gx#import-binding-weak?
    (##fast-call __make-class-slot-accessor gx#import-binding::t 'weak?))
  (define gx#import-binding-id
    (##fast-call __make-class-slot-accessor gx#import-binding::t 'id))
  (define gx#import-binding-key
    (##fast-call __make-class-slot-accessor gx#import-binding::t 'key))
  (define gx#import-binding-phi
    (##fast-call __make-class-slot-accessor gx#import-binding::t 'phi))
  (define gx#import-binding-properties
    (##fast-call __make-class-slot-accessor gx#import-binding::t 'properties))
  (define gx#import-binding-e-set!
    (##fast-call __make-class-slot-mutator gx#import-binding::t 'e))
  (define gx#import-binding-context-set!
    (##fast-call __make-class-slot-mutator gx#import-binding::t 'context))
  (define gx#import-binding-weak?-set!
    (##fast-call __make-class-slot-mutator gx#import-binding::t 'weak?))
  (define gx#import-binding-id-set!
    (##fast-call __make-class-slot-mutator gx#import-binding::t 'id))
  (define gx#import-binding-key-set!
    (##fast-call __make-class-slot-mutator gx#import-binding::t 'key))
  (define gx#import-binding-phi-set!
    (##fast-call __make-class-slot-mutator gx#import-binding::t 'phi))
  (define gx#import-binding-properties-set!
    (##fast-call __make-class-slot-mutator gx#import-binding::t 'properties))
  (define gx#&import-binding-e
    (##fast-call __make-class-slot-unchecked-accessor gx#import-binding::t 'e))
  (define gx#&import-binding-context
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-binding::t
     'context))
  (define gx#&import-binding-weak?
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-binding::t
     'weak?))
  (define gx#&import-binding-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-binding::t
     'id))
  (define gx#&import-binding-key
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-binding::t
     'key))
  (define gx#&import-binding-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-binding::t
     'phi))
  (define gx#&import-binding-properties
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-binding::t
     'properties))
  (define gx#&import-binding-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#import-binding::t 'e))
  (define gx#&import-binding-context-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#import-binding::t
     'context))
  (define gx#&import-binding-weak?-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#import-binding::t
     'weak?))
  (define gx#&import-binding-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#import-binding::t 'id))
  (define gx#&import-binding-key-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#import-binding::t
     'key))
  (define gx#&import-binding-phi-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#import-binding::t
     'phi))
  (define gx#&import-binding-properties-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#import-binding::t
     'properties))
  (define gx#alias-binding::t
    (##fast-call
     make-class-type
     'gx#alias-binding::t
     'alias-binding
     (list gx#binding::t)
     '(e)
     (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '((print: e))))
     ':init!))
  (define gx#alias-binding?
    (##fast-call __make-class-predicate gx#alias-binding::t))
  (define gx#make-alias-binding
    (lambda _%$args239478%_
      (##apply make-instance gx#alias-binding::t _%$args239478%_)))
  (define gx#alias-binding-e
    (##fast-call __make-class-slot-accessor gx#alias-binding::t 'e))
  (define gx#alias-binding-id
    (##fast-call __make-class-slot-accessor gx#alias-binding::t 'id))
  (define gx#alias-binding-key
    (##fast-call __make-class-slot-accessor gx#alias-binding::t 'key))
  (define gx#alias-binding-phi
    (##fast-call __make-class-slot-accessor gx#alias-binding::t 'phi))
  (define gx#alias-binding-properties
    (##fast-call __make-class-slot-accessor gx#alias-binding::t 'properties))
  (define gx#alias-binding-e-set!
    (##fast-call __make-class-slot-mutator gx#alias-binding::t 'e))
  (define gx#alias-binding-id-set!
    (##fast-call __make-class-slot-mutator gx#alias-binding::t 'id))
  (define gx#alias-binding-key-set!
    (##fast-call __make-class-slot-mutator gx#alias-binding::t 'key))
  (define gx#alias-binding-phi-set!
    (##fast-call __make-class-slot-mutator gx#alias-binding::t 'phi))
  (define gx#alias-binding-properties-set!
    (##fast-call __make-class-slot-mutator gx#alias-binding::t 'properties))
  (define gx#&alias-binding-e
    (##fast-call __make-class-slot-unchecked-accessor gx#alias-binding::t 'e))
  (define gx#&alias-binding-id
    (##fast-call __make-class-slot-unchecked-accessor gx#alias-binding::t 'id))
  (define gx#&alias-binding-key
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#alias-binding::t
     'key))
  (define gx#&alias-binding-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#alias-binding::t
     'phi))
  (define gx#&alias-binding-properties
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#alias-binding::t
     'properties))
  (define gx#&alias-binding-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#alias-binding::t 'e))
  (define gx#&alias-binding-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#alias-binding::t 'id))
  (define gx#&alias-binding-key-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#alias-binding::t 'key))
  (define gx#&alias-binding-phi-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#alias-binding::t 'phi))
  (define gx#&alias-binding-properties-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#alias-binding::t
     'properties))
  (define gx#syntax-binding:::init!
    (lambda (_%self239451%_
             _%id239452%_
             _%key239453%_
             _%phi239454%_
             _%e239455%_)
      (let ((_%self239465%_ _%self239451%_))
        (gx#binding:::init!
         _%self239465%_
         _%id239452%_
         _%key239453%_
         _%phi239454%_)
        (##unchecked-structure-set! _%self239465%_ _%e239455%_ '5 '#f '#f))))
  (##fast-call
   bind-method!__%
   gx#syntax-binding::t
   ':init!
   gx#syntax-binding:::init!
   '#f)
  (define gx#import-binding:::init!
    (lambda (_%self239300%_
             _%id239301%_
             _%key239302%_
             _%phi239303%_
             _%e239304%_
             _%ctx239305%_
             _%weak?239306%_)
      (let ((_%self239316%_ _%self239300%_))
        (gx#binding:::init!
         _%self239316%_
         _%id239301%_
         _%key239302%_
         _%phi239303%_)
        (##unchecked-structure-set! _%self239316%_ _%e239304%_ '5 '#f '#f)
        (##unchecked-structure-set! _%self239316%_ _%ctx239305%_ '6 '#f '#f)
        (##unchecked-structure-set!
         _%self239316%_
         _%weak?239306%_
         '7
         '#f
         '#f))))
  (##fast-call
   bind-method!__%
   gx#import-binding::t
   ':init!
   gx#import-binding:::init!
   '#f)
  (define gx#alias-binding:::init!
    (lambda (_%self239151%_
             _%id239152%_
             _%key239153%_
             _%phi239154%_
             _%e239155%_)
      (let ((_%self239165%_ _%self239151%_))
        (gx#binding:::init!
         _%self239165%_
         _%id239152%_
         _%key239153%_
         _%phi239154%_)
        (##unchecked-structure-set! _%self239165%_ _%e239155%_ '5 '#f '#f))))
  (##fast-call
   bind-method!__%
   gx#alias-binding::t
   ':init!
   gx#alias-binding:::init!
   '#f)
  (define gx#expander::t
    (##fast-call
     make-class-type
     'gx#expander::t
     'expander
     (list)
     '(e)
     (cons (cons 'struct: '#t) '((print:)))
     '#f))
  (define gx#expander? (##fast-call __make-class-predicate gx#expander::t))
  (define gx#make-expander
    (lambda _%$args239026%_
      (##apply make-instance gx#expander::t _%$args239026%_)))
  (define gx#expander-e
    (##fast-call __make-class-slot-accessor gx#expander::t 'e))
  (define gx#expander-e-set!
    (##fast-call __make-class-slot-mutator gx#expander::t 'e))
  (define gx#&expander-e
    (##fast-call __make-class-slot-unchecked-accessor gx#expander::t 'e))
  (define gx#&expander-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#expander::t 'e))
  (define gx#core-expander::t
    (##fast-call
     make-class-type
     'gx#core-expander::t
     'core-expander
     (list gx#expander::t)
     '(id compile-top)
     (cons (cons 'struct: '#t) '((print: id)))
     '#f))
  (define gx#core-expander?
    (##fast-call __make-class-predicate gx#core-expander::t))
  (define gx#make-core-expander
    (lambda _%$args239023%_
      (##apply make-instance gx#core-expander::t _%$args239023%_)))
  (define gx#core-expander-id
    (##fast-call __make-class-slot-accessor gx#core-expander::t 'id))
  (define gx#core-expander-compile-top
    (##fast-call __make-class-slot-accessor gx#core-expander::t 'compile-top))
  (define gx#core-expander-e
    (##fast-call __make-class-slot-accessor gx#core-expander::t 'e))
  (define gx#core-expander-id-set!
    (##fast-call __make-class-slot-mutator gx#core-expander::t 'id))
  (define gx#core-expander-compile-top-set!
    (##fast-call __make-class-slot-mutator gx#core-expander::t 'compile-top))
  (define gx#core-expander-e-set!
    (##fast-call __make-class-slot-mutator gx#core-expander::t 'e))
  (define gx#&core-expander-id
    (##fast-call __make-class-slot-unchecked-accessor gx#core-expander::t 'id))
  (define gx#&core-expander-compile-top
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#core-expander::t
     'compile-top))
  (define gx#&core-expander-e
    (##fast-call __make-class-slot-unchecked-accessor gx#core-expander::t 'e))
  (define gx#&core-expander-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#core-expander::t 'id))
  (define gx#&core-expander-compile-top-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#core-expander::t
     'compile-top))
  (define gx#&core-expander-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#core-expander::t 'e))
  (define gx#expression-form::t
    (##fast-call
     make-class-type
     'gx#expression-form::t
     'expression-form
     (list gx#core-expander::t)
     '()
     (cons (cons 'struct: '#t) '())
     '#f))
  (define gx#expression-form?
    (##fast-call __make-class-predicate gx#expression-form::t))
  (define gx#make-expression-form
    (lambda _%$args239020%_
      (##apply make-instance gx#expression-form::t _%$args239020%_)))
  (define gx#expression-form-e
    (##fast-call __make-class-slot-accessor gx#expression-form::t 'e))
  (define gx#expression-form-id
    (##fast-call __make-class-slot-accessor gx#expression-form::t 'id))
  (define gx#expression-form-compile-top
    (##fast-call
     __make-class-slot-accessor
     gx#expression-form::t
     'compile-top))
  (define gx#expression-form-e-set!
    (##fast-call __make-class-slot-mutator gx#expression-form::t 'e))
  (define gx#expression-form-id-set!
    (##fast-call __make-class-slot-mutator gx#expression-form::t 'id))
  (define gx#expression-form-compile-top-set!
    (##fast-call __make-class-slot-mutator gx#expression-form::t 'compile-top))
  (define gx#&expression-form-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#expression-form::t
     'e))
  (define gx#&expression-form-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#expression-form::t
     'id))
  (define gx#&expression-form-compile-top
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#expression-form::t
     'compile-top))
  (define gx#&expression-form-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#expression-form::t 'e))
  (define gx#&expression-form-id-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#expression-form::t
     'id))
  (define gx#&expression-form-compile-top-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#expression-form::t
     'compile-top))
  (define gx#special-form::t
    (##fast-call
     make-class-type
     'gx#special-form::t
     'special-form
     (list gx#core-expander::t)
     '()
     (cons (cons 'struct: '#t) '())
     '#f))
  (define gx#special-form?
    (##fast-call __make-class-predicate gx#special-form::t))
  (define gx#make-special-form
    (lambda _%$args239017%_
      (##apply make-instance gx#special-form::t _%$args239017%_)))
  (define gx#special-form-e
    (##fast-call __make-class-slot-accessor gx#special-form::t 'e))
  (define gx#special-form-id
    (##fast-call __make-class-slot-accessor gx#special-form::t 'id))
  (define gx#special-form-compile-top
    (##fast-call __make-class-slot-accessor gx#special-form::t 'compile-top))
  (define gx#special-form-e-set!
    (##fast-call __make-class-slot-mutator gx#special-form::t 'e))
  (define gx#special-form-id-set!
    (##fast-call __make-class-slot-mutator gx#special-form::t 'id))
  (define gx#special-form-compile-top-set!
    (##fast-call __make-class-slot-mutator gx#special-form::t 'compile-top))
  (define gx#&special-form-e
    (##fast-call __make-class-slot-unchecked-accessor gx#special-form::t 'e))
  (define gx#&special-form-id
    (##fast-call __make-class-slot-unchecked-accessor gx#special-form::t 'id))
  (define gx#&special-form-compile-top
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#special-form::t
     'compile-top))
  (define gx#&special-form-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#special-form::t 'e))
  (define gx#&special-form-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#special-form::t 'id))
  (define gx#&special-form-compile-top-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#special-form::t
     'compile-top))
  (define gx#definition-form::t
    (##fast-call
     make-class-type
     'gx#definition-form::t
     'definition-form
     (list gx#special-form::t)
     '()
     (cons (cons 'struct: '#t) '())
     '#f))
  (define gx#definition-form?
    (##fast-call __make-class-predicate gx#definition-form::t))
  (define gx#make-definition-form
    (lambda _%$args239014%_
      (##apply make-instance gx#definition-form::t _%$args239014%_)))
  (define gx#definition-form-e
    (##fast-call __make-class-slot-accessor gx#definition-form::t 'e))
  (define gx#definition-form-id
    (##fast-call __make-class-slot-accessor gx#definition-form::t 'id))
  (define gx#definition-form-compile-top
    (##fast-call
     __make-class-slot-accessor
     gx#definition-form::t
     'compile-top))
  (define gx#definition-form-e-set!
    (##fast-call __make-class-slot-mutator gx#definition-form::t 'e))
  (define gx#definition-form-id-set!
    (##fast-call __make-class-slot-mutator gx#definition-form::t 'id))
  (define gx#definition-form-compile-top-set!
    (##fast-call __make-class-slot-mutator gx#definition-form::t 'compile-top))
  (define gx#&definition-form-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#definition-form::t
     'e))
  (define gx#&definition-form-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#definition-form::t
     'id))
  (define gx#&definition-form-compile-top
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#definition-form::t
     'compile-top))
  (define gx#&definition-form-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#definition-form::t 'e))
  (define gx#&definition-form-id-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#definition-form::t
     'id))
  (define gx#&definition-form-compile-top-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#definition-form::t
     'compile-top))
  (define gx#top-special-form::t
    (##fast-call
     make-class-type
     'gx#top-special-form::t
     'top-special-form
     (list gx#special-form::t)
     '()
     (cons (cons 'struct: '#t) '())
     '#f))
  (define gx#top-special-form?
    (##fast-call __make-class-predicate gx#top-special-form::t))
  (define gx#make-top-special-form
    (lambda _%$args239011%_
      (##apply make-instance gx#top-special-form::t _%$args239011%_)))
  (define gx#top-special-form-e
    (##fast-call __make-class-slot-accessor gx#top-special-form::t 'e))
  (define gx#top-special-form-id
    (##fast-call __make-class-slot-accessor gx#top-special-form::t 'id))
  (define gx#top-special-form-compile-top
    (##fast-call
     __make-class-slot-accessor
     gx#top-special-form::t
     'compile-top))
  (define gx#top-special-form-e-set!
    (##fast-call __make-class-slot-mutator gx#top-special-form::t 'e))
  (define gx#top-special-form-id-set!
    (##fast-call __make-class-slot-mutator gx#top-special-form::t 'id))
  (define gx#top-special-form-compile-top-set!
    (##fast-call
     __make-class-slot-mutator
     gx#top-special-form::t
     'compile-top))
  (define gx#&top-special-form-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#top-special-form::t
     'e))
  (define gx#&top-special-form-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#top-special-form::t
     'id))
  (define gx#&top-special-form-compile-top
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#top-special-form::t
     'compile-top))
  (define gx#&top-special-form-e-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#top-special-form::t
     'e))
  (define gx#&top-special-form-id-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#top-special-form::t
     'id))
  (define gx#&top-special-form-compile-top-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#top-special-form::t
     'compile-top))
  (define gx#module-special-form::t
    (##fast-call
     make-class-type
     'gx#module-special-form::t
     'module-special-form
     (list gx#top-special-form::t)
     '()
     (cons (cons 'struct: '#t) '())
     '#f))
  (define gx#module-special-form?
    (##fast-call __make-class-predicate gx#module-special-form::t))
  (define gx#make-module-special-form
    (lambda _%$args239008%_
      (##apply make-instance gx#module-special-form::t _%$args239008%_)))
  (define gx#module-special-form-e
    (##fast-call __make-class-slot-accessor gx#module-special-form::t 'e))
  (define gx#module-special-form-id
    (##fast-call __make-class-slot-accessor gx#module-special-form::t 'id))
  (define gx#module-special-form-compile-top
    (##fast-call
     __make-class-slot-accessor
     gx#module-special-form::t
     'compile-top))
  (define gx#module-special-form-e-set!
    (##fast-call __make-class-slot-mutator gx#module-special-form::t 'e))
  (define gx#module-special-form-id-set!
    (##fast-call __make-class-slot-mutator gx#module-special-form::t 'id))
  (define gx#module-special-form-compile-top-set!
    (##fast-call
     __make-class-slot-mutator
     gx#module-special-form::t
     'compile-top))
  (define gx#&module-special-form-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-special-form::t
     'e))
  (define gx#&module-special-form-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-special-form::t
     'id))
  (define gx#&module-special-form-compile-top
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-special-form::t
     'compile-top))
  (define gx#&module-special-form-e-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-special-form::t
     'e))
  (define gx#&module-special-form-id-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-special-form::t
     'id))
  (define gx#&module-special-form-compile-top-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-special-form::t
     'compile-top))
  (define gx#feature-expander::t
    (##fast-call
     make-class-type
     'gx#feature-expander::t
     'feature-expander
     (list gx#expander::t)
     '()
     (cons (cons 'struct: '#t) '())
     '#f))
  (define gx#feature-expander?
    (##fast-call __make-class-predicate gx#feature-expander::t))
  (define gx#make-feature-expander
    (lambda _%$args239005%_
      (##apply make-instance gx#feature-expander::t _%$args239005%_)))
  (define gx#feature-expander-e
    (##fast-call __make-class-slot-accessor gx#feature-expander::t 'e))
  (define gx#feature-expander-e-set!
    (##fast-call __make-class-slot-mutator gx#feature-expander::t 'e))
  (define gx#&feature-expander-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#feature-expander::t
     'e))
  (define gx#&feature-expander-e-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#feature-expander::t
     'e))
  (define gx#private-feature-expander::t
    (##fast-call
     make-class-type
     'gx#private-feature-expander::t
     'private-feature-expander
     (list gx#feature-expander::t)
     '()
     (cons (cons 'struct: '#t) '())
     '#f))
  (define gx#private-feature-expander?
    (##fast-call __make-class-predicate gx#private-feature-expander::t))
  (define gx#make-private-feature-expander
    (lambda _%$args239002%_
      (##apply make-instance gx#private-feature-expander::t _%$args239002%_)))
  (define gx#private-feature-expander-e
    (##fast-call __make-class-slot-accessor gx#private-feature-expander::t 'e))
  (define gx#private-feature-expander-e-set!
    (##fast-call __make-class-slot-mutator gx#private-feature-expander::t 'e))
  (define gx#&private-feature-expander-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#private-feature-expander::t
     'e))
  (define gx#&private-feature-expander-e-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#private-feature-expander::t
     'e))
  (define gx#reserved-expander::t
    (##fast-call
     make-class-type
     'gx#reserved-expander::t
     'reserved-expander
     (list gx#expander::t)
     '()
     (cons (cons 'struct: '#t) '())
     '#f))
  (define gx#reserved-expander?
    (##fast-call __make-class-predicate gx#reserved-expander::t))
  (define gx#make-reserved-expander
    (lambda _%$args238999%_
      (##apply make-instance gx#reserved-expander::t _%$args238999%_)))
  (define gx#reserved-expander-e
    (##fast-call __make-class-slot-accessor gx#reserved-expander::t 'e))
  (define gx#reserved-expander-e-set!
    (##fast-call __make-class-slot-mutator gx#reserved-expander::t 'e))
  (define gx#&reserved-expander-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#reserved-expander::t
     'e))
  (define gx#&reserved-expander-e-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#reserved-expander::t
     'e))
  (define gx#macro-expander::t
    (##fast-call
     make-class-type
     'gx#macro-expander::t
     'macro-expander
     (list gx#expander::t)
     '()
     (cons (cons 'struct: '#t) '())
     '#f))
  (define gx#macro-expander?
    (##fast-call __make-class-predicate gx#macro-expander::t))
  (define gx#make-macro-expander
    (lambda _%$args238996%_
      (##apply make-instance gx#macro-expander::t _%$args238996%_)))
  (define gx#macro-expander-e
    (##fast-call __make-class-slot-accessor gx#macro-expander::t 'e))
  (define gx#macro-expander-e-set!
    (##fast-call __make-class-slot-mutator gx#macro-expander::t 'e))
  (define gx#&macro-expander-e
    (##fast-call __make-class-slot-unchecked-accessor gx#macro-expander::t 'e))
  (define gx#&macro-expander-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#macro-expander::t 'e))
  (define gx#rename-macro-expander::t
    (##fast-call
     make-class-type
     'gx#rename-macro-expander::t
     'rename-macro-expander
     (list gx#macro-expander::t)
     '()
     (cons (cons 'struct: '#t) '())
     '#f))
  (define gx#rename-macro-expander?
    (##fast-call __make-class-predicate gx#rename-macro-expander::t))
  (define gx#make-rename-macro-expander
    (lambda _%$args238993%_
      (##apply make-instance gx#rename-macro-expander::t _%$args238993%_)))
  (define gx#rename-macro-expander-e
    (##fast-call __make-class-slot-accessor gx#rename-macro-expander::t 'e))
  (define gx#rename-macro-expander-e-set!
    (##fast-call __make-class-slot-mutator gx#rename-macro-expander::t 'e))
  (define gx#&rename-macro-expander-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#rename-macro-expander::t
     'e))
  (define gx#&rename-macro-expander-e-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#rename-macro-expander::t
     'e))
  (define gx#user-expander::t
    (##fast-call
     make-class-type
     'gx#user-expander::t
     'user-expander
     (list gx#macro-expander::t)
     '(context phi)
     (cons (cons 'struct: '#t) '((print:)))
     '#f))
  (define gx#user-expander?
    (##fast-call __make-class-predicate gx#user-expander::t))
  (define gx#make-user-expander
    (lambda _%$args238990%_
      (##apply make-instance gx#user-expander::t _%$args238990%_)))
  (define gx#user-expander-context
    (##fast-call __make-class-slot-accessor gx#user-expander::t 'context))
  (define gx#user-expander-phi
    (##fast-call __make-class-slot-accessor gx#user-expander::t 'phi))
  (define gx#user-expander-e
    (##fast-call __make-class-slot-accessor gx#user-expander::t 'e))
  (define gx#user-expander-context-set!
    (##fast-call __make-class-slot-mutator gx#user-expander::t 'context))
  (define gx#user-expander-phi-set!
    (##fast-call __make-class-slot-mutator gx#user-expander::t 'phi))
  (define gx#user-expander-e-set!
    (##fast-call __make-class-slot-mutator gx#user-expander::t 'e))
  (define gx#&user-expander-context
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#user-expander::t
     'context))
  (define gx#&user-expander-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#user-expander::t
     'phi))
  (define gx#&user-expander-e
    (##fast-call __make-class-slot-unchecked-accessor gx#user-expander::t 'e))
  (define gx#&user-expander-context-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#user-expander::t
     'context))
  (define gx#&user-expander-phi-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#user-expander::t 'phi))
  (define gx#&user-expander-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#user-expander::t 'e))
  (define gx#expander-mark::t
    (##fast-call
     make-class-type
     'gx#expander-mark::t
     'expander-mark
     (list)
     '(subst context phi trace)
     (cons (cons 'struct: '#t) '((print:)))
     '#f))
  (define gx#expander-mark?
    (##fast-call __make-class-predicate gx#expander-mark::t))
  (define gx#make-expander-mark
    (lambda _%$args238987%_
      (##apply make-instance gx#expander-mark::t _%$args238987%_)))
  (define gx#expander-mark-subst
    (##fast-call __make-class-slot-accessor gx#expander-mark::t 'subst))
  (define gx#expander-mark-context
    (##fast-call __make-class-slot-accessor gx#expander-mark::t 'context))
  (define gx#expander-mark-phi
    (##fast-call __make-class-slot-accessor gx#expander-mark::t 'phi))
  (define gx#expander-mark-trace
    (##fast-call __make-class-slot-accessor gx#expander-mark::t 'trace))
  (define gx#expander-mark-subst-set!
    (##fast-call __make-class-slot-mutator gx#expander-mark::t 'subst))
  (define gx#expander-mark-context-set!
    (##fast-call __make-class-slot-mutator gx#expander-mark::t 'context))
  (define gx#expander-mark-phi-set!
    (##fast-call __make-class-slot-mutator gx#expander-mark::t 'phi))
  (define gx#expander-mark-trace-set!
    (##fast-call __make-class-slot-mutator gx#expander-mark::t 'trace))
  (define gx#&expander-mark-subst
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#expander-mark::t
     'subst))
  (define gx#&expander-mark-context
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#expander-mark::t
     'context))
  (define gx#&expander-mark-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#expander-mark::t
     'phi))
  (define gx#&expander-mark-trace
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#expander-mark::t
     'trace))
  (define gx#&expander-mark-subst-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#expander-mark::t
     'subst))
  (define gx#&expander-mark-context-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#expander-mark::t
     'context))
  (define gx#&expander-mark-phi-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#expander-mark::t 'phi))
  (define gx#&expander-mark-trace-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#expander-mark::t
     'trace))
  (define gx#raise-syntax-error
    (lambda (_%ctx238971%_ _%message238972%_ _%stx238973%_ . _%details238974%_)
      (let ((_%ctx238985%_
             (let ((_%$e238976%_ _%ctx238971%_))
               (if _%$e238976%_
                   _%$e238976%_
                   (let ((_%$e238979%_ (gx#core-context-top__0)))
                     (if _%$e238979%_
                         (let ((_%ctx238982%_ _%$e238979%_))
                           (list 'expand
                                 (##structure-ref
                                  _%ctx238982%_
                                  '1
                                  gx#expander-context::t
                                  '#f)))
                         '#f))))))
        (##fast-call
         raise
         (##fast-call
          make-syntax-error
          _%message238972%_
          (cons _%stx238973%_ _%details238974%_)
          _%ctx238985%_
          (gx#current-expander-context)
          (gx#current-expander-marks)
          (gx#current-expander-phi))))))
  (define gx#eval-syntax__%
    (lambda (_%stx238958%_ _%expression?238959%_)
      (gx#eval-syntax*
       (gx#core-expand__% _%stx238958%_ _%expression?238959%_))))
  (define gx#eval-syntax__0
    (lambda (_%stx238964%_)
      (let ((_%expression?238966%_ '#f))
        (gx#eval-syntax__% _%stx238964%_ _%expression?238966%_))))
  (define gx#eval-syntax
    (lambda (_g240696_ #!optional (_g240697_ '#!missing-argument))
      (cond ((##eq? _g240697_ '#!missing-argument)
             (gx#eval-syntax__0 _g240696_))
            (else (gx#eval-syntax__% _g240696_ _g240697_)))))
  (define gx#eval-syntax+1__%
    (lambda (_%stx238943%_ _%expression?238944%_)
      (##fast-call
       call-with-parameters__1
       (lambda () (gx#eval-syntax__% _%stx238943%_ _%expression?238944%_))
       gx#current-expander-phi
       (fx+ (gx#current-expander-phi) '1))))
  (define gx#eval-syntax+1__0
    (lambda (_%stx238950%_)
      (let ((_%expression?238952%_ '#f))
        (gx#eval-syntax+1__% _%stx238950%_ _%expression?238952%_))))
  (define gx#eval-syntax+1
    (lambda (_g240698_ #!optional (_g240699_ '#!missing-argument))
      (cond ((##eq? _g240699_ '#!missing-argument)
             (gx#eval-syntax+1__0 _g240698_))
            (else (gx#eval-syntax+1__% _g240698_ _g240699_)))))
  (define gx#eval-expression+1
    (lambda (_%stx238940%_) (gx#eval-syntax+1__% _%stx238940%_ '#t)))
  (define gx#eval-syntax*
    (lambda (_%stx238938%_)
      ((gx#current-expander-eval)
       ((gx#current-expander-compile) _%stx238938%_))))
  (define gx#core-expand__%
    (lambda (_%stx238921%_ _%expression?238922%_)
      (letrec ((_%expand238924%_
                (lambda ()
                  (if _%expression?238922%_
                      (gx#core-expand-expression _%stx238921%_)
                      (gx#core-expand-top _%stx238921%_)))))
        (if (gx#current-local-index)
            (_%expand238924%_)
            (##fast-call
             call-with-parameters__1
             (lambda () (_%expand238924%_))
             gx#current-local-index
             (##fast-call gx#make-local-index))))))
  (define gx#core-expand__0
    (lambda (_%stx238931%_)
      (let ((_%expression?238933%_ '#f))
        (gx#core-expand__% _%stx238931%_ _%expression?238933%_))))
  (define gx#core-expand
    (lambda (_g240700_ #!optional (_g240701_ '#!missing-argument))
      (cond ((##eq? _g240701_ '#!missing-argument)
             (gx#core-expand__0 _g240700_))
            (else (gx#core-expand__% _g240700_ _g240701_)))))
  (define gx#core-expand-top
    (lambda (_%stx238888%_)
      (let* ((_%stx238890%_ (gx#core-expand*__0 _%stx238888%_))
             (_%$%e238891238898%_ _%stx238890%_)
             (_%$%E238893238902%_
              (lambda () (gx#core-expand-expression _%stx238890%_)))
             (_%$%E238892238916%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e238891238898%_)
                    (let ((_%$%e238894238906%_
                           (##fast-call gx#syntax-e _%$%e238891238898%_)))
                      (let ((_%$%hd238895238909%_ (##car _%$%e238894238906%_))
                            (_%$%tl238896238911%_ (##cdr _%$%e238894238906%_)))
                        (let ((_%form238914%_ _%$%hd238895238909%_))
                          (if (gx#core-bound-identifier?__0 _%form238914%_)
                              _%stx238890%_
                              (_%$%E238893238902%_)))))
                    (_%$%E238893238902%_)))))
        (_%$%E238892238916%_))))
  (define gx#core-expand-expression
    (lambda (_%stx238818%_)
      (letrec ((_%sealed-expression?238820%_
                (lambda (_%hd238858%_)
                  (if (##fast-call gx#sealed-syntax? _%hd238858%_)
                      (let* ((_%$%e238859238866%_ _%hd238858%_)
                             (_%$%E238861238870%_ (lambda () '#f))
                             (_%$%E238860238884%_
                              (lambda ()
                                (if (##fast-call
                                     gx#stx-pair?
                                     _%$%e238859238866%_)
                                    (let ((_%$%e238862238874%_
                                           (##fast-call
                                            gx#syntax-e
                                            _%$%e238859238866%_)))
                                      (let ((_%$%hd238863238877%_
                                             (##car _%$%e238862238874%_))
                                            (_%$%tl238864238879%_
                                             (##cdr _%$%e238862238874%_)))
                                        (let ((_%form238882%_
                                               _%$%hd238863238877%_))
                                          (gx#core-bound-identifier?__%
                                           _%form238882%_
                                           gx#expression-form-binding?))))
                                    (_%$%E238861238870%_)))))
                        (_%$%E238860238884%_))
                      '#f)))
               (_%illegal-expression238821%_
                (lambda (_%hd238855%_ . _%_238856%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; illegal expression"
                   _%stx238818%_
                   _%hd238855%_)))
               (_%expand-e238824%_
                (lambda (_%form238847%_ _%hd238848%_)
                  (let ((_%bind238850%_
                         (if (##structure-instance-of?
                              _%form238847%_
                              'gx#binding::t)
                             _%form238847%_
                             (gx#resolve-identifier__0 _%form238847%_))))
                    (if (gx#core-expander-binding? _%bind238850%_)
                        (gx#core-apply-expander__0
                         (##unchecked-structure-ref _%bind238850%_ '5 '#f '#f)
                         (##fast-call
                          gx#stx-wrap-source
                          _%hd238848%_
                          (##fast-call gx#stx-source _%stx238818%_)))
                        (if (##structure-direct-instance-of?
                             _%bind238850%_
                             'gx#syntax-binding::t)
                            (gx#core-expand-expression
                             (gx#core-apply-expander__0
                              (##unchecked-structure-ref
                               _%bind238850%_
                               '5
                               '#f
                               '#f)
                              (##fast-call
                               gx#stx-wrap-source
                               _%hd238848%_
                               (##fast-call gx#stx-source _%stx238818%_))))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; missing expander"
                             _%stx238818%_
                             _%form238847%_)))))))
        (let ((_%hd238826%_ (gx#core-expand-head _%stx238818%_)))
          (if (_%sealed-expression?238820%_ _%hd238826%_)
              _%hd238826%_
              (if (##fast-call gx#stx-pair? _%hd238826%_)
                  (let* ((_%form238830%_ (##fast-call gx#stx-car _%hd238826%_))
                         (_%bind238832%_
                          (if (##fast-call gx#identifier? _%form238830%_)
                              (gx#resolve-identifier__0 _%form238830%_)
                              '#f)))
                    (if (or (not _%bind238832%_)
                            (not (gx#core-expander-binding? _%bind238832%_)))
                        (_%expand-e238824%_ '%%app (cons '%%app _%hd238826%_))
                        (if (eq? (##unchecked-structure-ref
                                  _%bind238832%_
                                  '1
                                  '#f
                                  '#f)
                                 '%#begin)
                            (gx#core-expand-block*
                             _%hd238826%_
                             _%illegal-expression238821%_)
                            (if (gx#expression-form-binding? _%bind238832%_)
                                (_%expand-e238824%_
                                 _%bind238832%_
                                 _%hd238826%_)
                                (if (gx#direct-special-form-binding?
                                     _%bind238832%_)
                                    (gx#core-expand-expression
                                     (_%expand-e238824%_
                                      _%bind238832%_
                                      _%hd238826%_))
                                    (_%illegal-expression238821%_
                                     _%hd238826%_))))))
                  (if (gx#core-bound-identifier?__0 _%hd238826%_)
                      (_%illegal-expression238821%_ _%hd238826%_)
                      (if (##fast-call gx#identifier? _%hd238826%_)
                          (_%expand-e238824%_
                           '%%ref
                           (cons '%%ref (cons _%hd238826%_ '())))
                          (if (##fast-call gx#stx-datum? _%hd238826%_)
                              (_%expand-e238824%_
                               '%#quote
                               (cons '%#quote (cons _%hd238826%_ '())))
                              (_%illegal-expression238821%_
                               _%hd238826%_))))))))))
  (define gx#core-expand-expression+1
    (lambda (_%stx238813%_)
      (##fast-call
       call-with-parameters__1
       (lambda ()
         (let ((_%stx238816%_ (gx#core-expand-expression _%stx238813%_)))
           (values _%stx238816%_ (gx#eval-syntax* _%stx238816%_))))
       gx#current-expander-phi
       (fx+ (gx#current-expander-phi) '1))))
  (define gx#core-expand*__%
    (lambda (_%stx238794%_ _%stop?238795%_)
      (let _%lp238797%_ ((_%stx238799%_ _%stx238794%_))
        (if (_%stop?238795%_ _%stx238799%_)
            _%stx238799%_
            (let ((_%rstx238801%_ (gx#core-expand1 _%stx238799%_)))
              (if (eq? _%stx238799%_ _%rstx238801%_)
                  _%stx238799%_
                  (_%lp238797%_ _%rstx238801%_)))))))
  (define gx#core-expand*__0
    (lambda (_%stx238806%_)
      (let ((_%stop?238808%_ false))
        (gx#core-expand*__% _%stx238806%_ _%stop?238808%_))))
  (define gx#core-expand*
    (lambda (_g240702_ #!optional (_g240703_ '#!missing-argument))
      (cond ((##eq? _g240703_ '#!missing-argument)
             (gx#core-expand*__0 _g240702_))
            (else (gx#core-expand*__% _g240702_ _g240703_)))))
  (define gx#core-expand1
    (lambda (_%stx238746%_)
      (letrec ((_%step238748%_
                (lambda (_%hd238785%_)
                  (let ((_%bind238787%_
                         (gx#resolve-identifier__0 _%hd238785%_)))
                    (if (##structure-instance-of?
                         _%bind238787%_
                         'gx#runtime-binding::t)
                        _%stx238746%_
                        (if (##structure-direct-instance-of?
                             _%bind238787%_
                             'gx#syntax-binding::t)
                            (gx#core-apply-expander__0
                             (##unchecked-structure-ref
                              _%bind238787%_
                              '5
                              '#f
                              '#f)
                             _%stx238746%_)
                            (if _%bind238787%_
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; no binding for head"
                                 _%stx238746%_)
                                _%stx238746%_)))))))
        (let* ((_%$%e238749238757%_ _%stx238746%_)
               (_%$%E238755238761%_ (lambda () _%stx238746%_))
               (_%$%E238751238767%_
                (lambda ()
                  (let ((_%hd238765%_ _%$%e238749238757%_))
                    (if (##fast-call gx#identifier? _%hd238765%_)
                        (_%step238748%_ _%hd238765%_)
                        (_%$%E238755238761%_)))))
               (_%$%E238750238781%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e238749238757%_)
                      (let ((_%$%e238752238771%_
                             (##fast-call gx#syntax-e _%$%e238749238757%_)))
                        (let ((_%$%hd238753238774%_
                               (##car _%$%e238752238771%_))
                              (_%$%tl238754238776%_
                               (##cdr _%$%e238752238771%_)))
                          (let ((_%hd238779%_ _%$%hd238753238774%_))
                            (if (##fast-call gx#identifier? _%hd238779%_)
                                (_%step238748%_ _%hd238779%_)
                                (_%$%E238751238767%_)))))
                      (_%$%E238751238767%_)))))
          (_%$%E238750238781%_)))))
  (define gx#core-expand-head
    (lambda (_%stx238712%_)
      (letrec ((_%stop?238714%_
                (lambda (_%stx238716%_)
                  (let* ((_%$%e238717238724%_ _%stx238716%_)
                         (_%$%E238719238728%_ (lambda () '#f))
                         (_%$%E238718238742%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e238717238724%_)
                                (let ((_%$%e238720238732%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e238717238724%_)))
                                  (let ((_%$%hd238721238735%_
                                         (##car _%$%e238720238732%_))
                                        (_%$%tl238722238737%_
                                         (##cdr _%$%e238720238732%_)))
                                    (let ((_%hd238740%_ _%$%hd238721238735%_))
                                      (gx#core-bound-identifier?__0
                                       _%hd238740%_))))
                                (_%$%E238719238728%_)))))
                    (_%$%E238718238742%_)))))
        (gx#core-expand*__% _%stx238712%_ _%stop?238714%_))))
  (define gx#core-expand-block__%
    (lambda (_%stx238518%_
             _%expand-special238519%_
             _%begin-form238520%_
             _%expand-e238521%_)
      (letrec ((_%expand-splice238523%_
                (lambda (_%hd238686%_
                         _%body238687%_
                         _%rest238688%_
                         _%r238689%_)
                  (if (##fast-call gx#stx-list? _%body238687%_)
                      (_%K238527%_
                       (##fast-call
                        gx#stx-foldr
                        cons
                        _%rest238688%_
                        _%body238687%_)
                       _%r238689%_)
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; splice body isn't a list"
                       _%stx238518%_
                       _%hd238686%_))))
               (_%expand-cond-expand238524%_
                (lambda (_%hd238682%_ _%rest238683%_ _%r238684%_)
                  (_%K238527%_
                   (cons (gx#core-expand-cond-expand% _%hd238682%_)
                         _%rest238683%_)
                   _%r238684%_)))
               (_%expand-include238525%_
                (lambda (_%hd238631%_ _%rest238632%_ _%r238633%_)
                  (let* ((_%$%e238634238644%_ _%hd238631%_)
                         (_%$%E238636238648%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid syntax-case clause"
                             _%$%e238634238644%_)))
                         (_%$%E238635238678%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e238634238644%_)
                                (let ((_%$%e238637238652%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e238634238644%_)))
                                  (let ((_%$%hd238638238655%_
                                         (##car _%$%e238637238652%_))
                                        (_%$%tl238639238657%_
                                         (##cdr _%$%e238637238652%_)))
                                    (if (##fast-call
                                         gx#stx-pair?
                                         _%$%tl238639238657%_)
                                        (let ((_%$%e238640238660%_
                                               (##fast-call
                                                gx#syntax-e
                                                _%$%tl238639238657%_)))
                                          (let ((_%$%hd238641238663%_
                                                 (##car _%$%e238640238660%_))
                                                (_%$%tl238642238665%_
                                                 (##cdr _%$%e238640238660%_)))
                                            (let ((_%path238668%_
                                                   _%$%hd238641238663%_))
                                              (if (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl238642238665%_)
                                                  (if (##fast-call
                                                       gx#stx-string?
                                                       _%path238668%_)
                                                      (let* ((_%rpath238670%_
                                                              (gx#core-resolve-path__%
                                                               _%path238668%_
                                                               (##fast-call
                                                                gx#stx-source
                                                                _%hd238631%_)))
                                                             (_%block238672%_
                                                              (gx#core-expand-include%__%
                                                               _%hd238631%_
                                                               _%rpath238670%_))
                                                             (_%rbody238675%_
                                                              (##fast-call
                                                               call-with-parameters__1
                                                               (lambda ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#core-expand-block__%
                          _%block238672%_
                          _%expand-special238519%_
                          '#f
                          _%expand-e238521%_))
                       gx#current-expander-path
                       (cons _%rpath238670%_ (gx#current-expander-path)))))
                (_%K238527%_
                 _%rest238632%_
                 (append _%rbody238675%_ _%r238633%_)))
              (_%$%E238636238648%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%$%E238636238648%_)))))
                                        (_%$%E238636238648%_))))
                                (_%$%E238636238648%_)))))
                    (_%$%E238635238678%_))))
               (_%expand-expression238526%_
                (lambda (_%hd238627%_ _%rest238628%_ _%r238629%_)
                  (_%K238527%_
                   _%rest238628%_
                   (cons (_%expand-e238521%_ _%hd238627%_) _%r238629%_))))
               (_%K238527%_
                (lambda (_%rest238557%_ _%r238558%_)
                  (let* ((_%$%e238559238566%_ _%rest238557%_)
                         (_%$%E238561238570%_
                          (lambda ()
                            (if _%begin-form238520%_
                                (gx#core-quote-syntax__1
                                 (gx#core-cons
                                  _%begin-form238520%_
                                  (reverse _%r238558%_))
                                 (##fast-call gx#stx-source _%stx238518%_))
                                _%r238558%_)))
                         (_%$%E238560238623%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e238559238566%_)
                                (let ((_%$%e238562238574%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e238559238566%_)))
                                  (let ((_%$%hd238563238577%_
                                         (##car _%$%e238562238574%_))
                                        (_%$%tl238564238579%_
                                         (##cdr _%$%e238562238574%_)))
                                    (let* ((_%hd238582%_ _%$%hd238563238577%_)
                                           (_%rest238584%_
                                            _%$%tl238564238579%_)
                                           (_%hd238586%_
                                            (gx#core-expand-head _%hd238582%_))
                                           (_%$%e238587238594%_ _%hd238586%_)
                                           (_%$%E238589238598%_
                                            (lambda ()
                                              (_%expand-expression238526%_
                                               _%hd238586%_
                                               _%rest238584%_
                                               _%r238558%_)))
                                           (_%$%E238588238619%_
                                            (lambda ()
                                              (if (##fast-call
                                                   gx#stx-pair?
                                                   _%$%e238587238594%_)
                                                  (let ((_%$%e238590238602%_
                                                         (##fast-call
                                                          gx#syntax-e
                                                          _%$%e238587238594%_)))
                                                    (let ((_%$%hd238591238605%_
                                                           (##car _%$%e238590238602%_))
                                                          (_%$%tl238592238607%_
                                                           (##cdr _%$%e238590238602%_)))
                                                      (let* ((_%form238610%_
                                                              _%$%hd238591238605%_)
                                                             (_%body238612%_
                                                              _%$%tl238592238607%_)
                                                             (_%bind238614%_
                                                              (if (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           gx#identifier?
                           _%form238610%_)
                          (gx#resolve-identifier__0 _%form238610%_)
                          '#f)))
                (if (gx#special-form-binding? _%bind238614%_)
                    (let ((_%$e238616%_
                           (##unchecked-structure-ref
                            _%bind238614%_
                            '1
                            '#f
                            '#f)))
                      (if (eq? '%#begin _%$e238616%_)
                          (_%expand-splice238523%_
                           _%hd238586%_
                           _%body238612%_
                           _%rest238584%_
                           _%r238558%_)
                          (if (eq? '%#cond-expand _%$e238616%_)
                              (_%expand-cond-expand238524%_
                               _%hd238586%_
                               _%rest238584%_
                               _%r238558%_)
                              (if (eq? '%#include _%$e238616%_)
                                  (_%expand-include238525%_
                                   _%hd238586%_
                                   _%rest238584%_
                                   _%r238558%_)
                                  (_%expand-special238519%_
                                   _%hd238586%_
                                   _%K238527%_
                                   _%rest238584%_
                                   _%r238558%_)))))
                    (_%expand-expression238526%_
                     _%hd238586%_
                     _%rest238584%_
                     _%r238558%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%$%E238589238598%_)))))
                                      (_%$%E238588238619%_))))
                                (_%$%E238561238570%_)))))
                    (_%$%E238560238623%_)))))
        (let* ((_%$%e238528238535%_ _%stx238518%_)
               (_%$%E238530238539%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e238528238535%_)))
               (_%$%E238529238553%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e238528238535%_)
                      (let ((_%$%e238531238543%_
                             (##fast-call gx#syntax-e _%$%e238528238535%_)))
                        (let ((_%$%hd238532238546%_
                               (##car _%$%e238531238543%_))
                              (_%$%tl238533238548%_
                               (##cdr _%$%e238531238543%_)))
                          (let ((_%body238551%_ _%$%tl238533238548%_))
                            (if (##fast-call gx#stx-list? _%body238551%_)
                                (_%K238527%_ _%body238551%_ '())
                                (_%$%E238530238539%_)))))
                      (_%$%E238530238539%_)))))
          (_%$%E238529238553%_)))))
  (define gx#core-expand-block__0
    (lambda (_%stx238694%_ _%expand-special238695%_)
      (let* ((_%begin-form238697%_ '%#begin)
             (_%expand-e238699%_ gx#core-expand-expression))
        (gx#core-expand-block__%
         _%stx238694%_
         _%expand-special238695%_
         _%begin-form238697%_
         _%expand-e238699%_))))
  (define gx#core-expand-block__1
    (lambda (_%stx238701%_ _%expand-special238702%_ _%begin-form238703%_)
      (let ((_%expand-e238705%_ gx#core-expand-expression))
        (gx#core-expand-block__%
         _%stx238701%_
         _%expand-special238702%_
         _%begin-form238703%_
         _%expand-e238705%_))))
  (define gx#core-expand-block
    (lambda (_g240704_
             _g240705_
             #!optional
             (_g240706_ '#!missing-argument)
             (_g240707_ '#!missing-argument))
      (cond ((##eq? _g240706_ '#!missing-argument)
             (gx#core-expand-block__0 _g240704_ _g240705_))
            ((##eq? _g240707_ '#!missing-argument)
             (gx#core-expand-block__1 _g240704_ _g240705_ _g240706_))
            (else
             (gx#core-expand-block__%
              _g240704_
              _g240705_
              _g240706_
              _g240707_)))))
  (define gx#core-expand-block*
    (lambda (_%stx238466%_ _%expand-special238467%_)
      (let* ((_%$%g238468238479%_
              (gx#core-expand-block__1
               _%stx238466%_
               _%expand-special238467%_
               '#f))
             (_%$%E238472238483%_
              (lambda ()
                (error '"No clause matching"
                       _%$%g238468238479%_
                       '([])
                       '([expr])
                       '(body))
                '#!void)))
        (let ((_%$%K238477238514%_
               (lambda ()
                 (gx#raise-syntax-error
                  '#f
                  '"Bad syntax; empty block"
                  _%stx238466%_)))
              (_%$%K238474238500%_ (lambda (_%expr238498%_) _%expr238498%_))
              (_%$%K238473238489%_
               (lambda (_%body238487%_)
                 (gx#core-quote-syntax__1
                  (gx#core-cons '%#begin (reverse _%body238487%_))
                  (##fast-call gx#stx-source _%stx238466%_)))))
          (let ((_%$%try-match238470238510%_
                 (lambda ()
                   (if (pair? _%$%g238468238479%_)
                       (let ((_%$%tl238476238505%_ (##cdr _%$%g238468238479%_))
                             (_%$%hd238475238503%_
                              (##car _%$%g238468238479%_)))
                         (if (null? _%$%tl238476238505%_)
                             (let ((_%expr238508%_ _%$%hd238475238503%_))
                               (_%$%K238474238500%_ _%expr238508%_))
                             (let ((_%body238492%_ _%$%g238468238479%_))
                               (_%$%K238473238489%_ _%body238492%_))))
                       (let ((_%body238492%_ _%$%g238468238479%_))
                         (_%$%K238473238489%_ _%body238492%_))))))
            (if (null? _%$%g238468238479%_)
                (_%$%K238477238514%_)
                (_%$%try-match238470238510%_)))))))
  (define gx#core-expand-cond-expand%
    (lambda (_%stx238292%_)
      (letrec ((_%satisfied?238294%_
                (lambda (_%condition238395%_)
                  (let* ((_%$%e238396238411%_ _%condition238395%_)
                         (_%$%E238406238415%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid syntax-case clause"
                             _%$%e238396238411%_)))
                         (_%$%E238399238434%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e238396238411%_)
                                (let ((_%$%e238407238419%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e238396238411%_)))
                                  (let ((_%$%hd238408238422%_
                                         (##car _%$%e238407238419%_))
                                        (_%$%tl238409238424%_
                                         (##cdr _%$%e238407238419%_)))
                                    (let* ((_%combinator238427%_
                                            _%$%hd238408238422%_)
                                           (_%body238429%_
                                            _%$%tl238409238424%_))
                                      (if (##fast-call
                                           gx#stx-list?
                                           _%body238429%_)
                                          (let ((_%$e238431%_
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%combinator238427%_)))
                                            (if (eq? 'not _%$e238431%_)
                                                (not (##fast-call
                                                      gx#stx-ormap
                                                      _%satisfied?238294%_
                                                      _%body238429%_))
                                                (if (eq? 'and _%$e238431%_)
                                                    (##fast-call
                                                     gx#stx-andmap
                                                     _%satisfied?238294%_
                                                     _%body238429%_)
                                                    (if (eq? 'or _%$e238431%_)
                                                        (##fast-call
                                                         gx#stx-ormap
                                                         _%satisfied?238294%_
                                                         _%body238429%_)
                                                        (if (eq? 'defined
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$e238431%_)
                    (##fast-call
                     gx#stx-andmap
                     gx#core-resolve-identifier
                     _%body238429%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; bad cond-expannd combinator"
                     _%stx238292%_
                     _%combinator238427%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (_%$%E238406238415%_)))))
                                (_%$%E238406238415%_))))
                         (_%$%E238398238456%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e238396238411%_)
                                (let ((_%$%e238400238438%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e238396238411%_)))
                                  (let ((_%$%hd238401238441%_
                                         (##car _%$%e238400238438%_))
                                        (_%$%tl238402238443%_
                                         (##cdr _%$%e238400238438%_)))
                                    (if (and (##fast-call
                                              gx#identifier?
                                              _%$%hd238401238441%_)
                                             (gx#core-identifier=?
                                              _%$%hd238401238441%_
                                              'unquote))
                                        (if (##fast-call
                                             gx#stx-pair?
                                             _%$%tl238402238443%_)
                                            (let ((_%$%e238403238446%_
                                                   (##fast-call
                                                    gx#syntax-e
                                                    _%$%tl238402238443%_)))
                                              (let ((_%$%hd238404238449%_
                                                     (##car _%$%e238403238446%_))
                                                    (_%$%tl238405238451%_
                                                     (##cdr _%$%e238403238446%_)))
                                                (let ((_%expr238454%_
                                                       _%$%hd238404238449%_))
                                                  (if (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl238405238451%_)
                                                      (gx#eval-syntax+1__0
                                                       _%expr238454%_)
                                                      (_%$%E238399238434%_)))))
                                            (_%$%E238399238434%_))
                                        (_%$%E238399238434%_))))
                                (_%$%E238399238434%_))))
                         (_%$%E238397238462%_
                          (lambda ()
                            (let ((_%id238460%_ _%$%e238396238411%_))
                              (if (##fast-call gx#identifier? _%id238460%_)
                                  (gx#core-bound-identifier?__%
                                   _%id238460%_
                                   gx#feature-binding?)
                                  (_%$%E238398238456%_))))))
                    (_%$%E238397238462%_))))
               (_%loop238295%_
                (lambda (_%rest238325%_)
                  (let* ((_%$%e238326238334%_ _%rest238325%_)
                         (_%$%E238332238338%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid syntax-case clause"
                             _%$%e238326238334%_)))
                         (_%$%E238328238342%_
                          (lambda ()
                            (if (##fast-call gx#stx-null? _%$%e238326238334%_)
                                '()
                                (_%$%E238332238338%_))))
                         (_%$%E238327238391%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e238326238334%_)
                                (let ((_%$%e238329238346%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e238326238334%_)))
                                  (let ((_%$%hd238330238349%_
                                         (##car _%$%e238329238346%_))
                                        (_%$%tl238331238351%_
                                         (##cdr _%$%e238329238346%_)))
                                    (let* ((_%hd238354%_ _%$%hd238330238349%_)
                                           (_%rest238356%_
                                            _%$%tl238331238351%_)
                                           (_%$%e238357238364%_ _%hd238354%_)
                                           (_%$%E238359238368%_
                                            (lambda ()
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid syntax-case clause"
                                               _%$%e238357238364%_)))
                                           (_%$%E238358238387%_
                                            (lambda ()
                                              (if (##fast-call
                                                   gx#stx-pair?
                                                   _%$%e238357238364%_)
                                                  (let ((_%$%e238360238372%_
                                                         (##fast-call
                                                          gx#syntax-e
                                                          _%$%e238357238364%_)))
                                                    (let ((_%$%hd238361238375%_
                                                           (##car _%$%e238360238372%_))
                                                          (_%$%tl238362238377%_
                                                           (##cdr _%$%e238360238372%_)))
                                                      (let* ((_%condition238380%_
                                                              _%$%hd238361238375%_)
                                                             (_%body238382%_
                                                              _%$%tl238362238377%_))
                                                        (if (##fast-call
                                                             gx#stx-eq?
                                                             _%condition238380%_
                                                             'else)
                                                            (if (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%rest238356%_)
                        _%body238382%_
                        (gx#raise-syntax-error
                         '#f
                         '"Bad syntax; clauses after else"
                         _%stx238292%_
                         _%hd238354%_))
                    (if (_%satisfied?238294%_ _%condition238380%_)
                        _%body238382%_
                        (_%loop238295%_ _%rest238356%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%$%E238359238368%_)))))
                                      (_%$%E238358238387%_))))
                                (_%$%E238328238342%_)))))
                    (_%$%E238327238391%_)))))
        (let* ((_%$%e238296238303%_ _%stx238292%_)
               (_%$%E238298238307%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e238296238303%_)))
               (_%$%E238297238321%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e238296238303%_)
                      (let ((_%$%e238299238311%_
                             (##fast-call gx#syntax-e _%$%e238296238303%_)))
                        (let ((_%$%hd238300238314%_
                               (##car _%$%e238299238311%_))
                              (_%$%tl238301238316%_
                               (##cdr _%$%e238299238311%_)))
                          (let ((_%clauses238319%_ _%$%tl238301238316%_))
                            (if (##fast-call gx#stx-list? _%clauses238319%_)
                                (gx#core-cons
                                 'begin
                                 (_%loop238295%_ _%clauses238319%_))
                                (_%$%E238298238307%_)))))
                      (_%$%E238298238307%_)))))
          (_%$%E238297238321%_)))))
  (define gx#core-expand-include%__%
    (lambda (_%stx238235%_ _%rpath238236%_)
      (let* ((_%$%e238237238247%_ _%stx238235%_)
             (_%$%E238239238251%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e238237238247%_)))
             (_%$%E238238238278%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e238237238247%_)
                    (let ((_%$%e238240238255%_
                           (##fast-call gx#syntax-e _%$%e238237238247%_)))
                      (let ((_%$%hd238241238258%_ (##car _%$%e238240238255%_))
                            (_%$%tl238242238260%_ (##cdr _%$%e238240238255%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl238242238260%_)
                            (let ((_%$%e238243238263%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl238242238260%_)))
                              (let ((_%$%hd238244238266%_
                                     (##car _%$%e238243238263%_))
                                    (_%$%tl238245238268%_
                                     (##cdr _%$%e238243238263%_)))
                                (let ((_%path238271%_ _%$%hd238244238266%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl238245238268%_)
                                      (if (##fast-call
                                           gx#stx-string?
                                           _%path238271%_)
                                          (let ((_%rpath238276%_
                                                 (let ((_%$e238273%_
                                                        _%rpath238236%_))
                                                   (if _%$e238273%_
                                                       _%$e238273%_
                                                       (gx#core-resolve-path__%
                                                        _%path238271%_
                                                        (##fast-call
                                                         gx#stx-source
                                                         _%stx238235%_))))))
                                            (if (member _%rpath238276%_
                                                        (gx#current-expander-path))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; cyclic expansion"
                                                 _%stx238235%_
                                                 (append (member _%rpath238276%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (reverse (gx#current-expander-path)))
                 (cons _%rpath238276%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (gx#syntax-local-rewrap
                                                 (##fast-call
                                                  gx#stx-wrap-source
                                                  (gx#core-cons
                                                   'begin
                                                   (##fast-call
                                                    read-syntax-from-file
                                                    _%rpath238276%_))
                                                  (##fast-call
                                                   gx#stx-source
                                                   _%stx238235%_)))))
                                          (_%$%E238239238251%_))
                                      (_%$%E238239238251%_)))))
                            (_%$%E238239238251%_))))
                    (_%$%E238239238251%_)))))
        (_%$%E238238238278%_))))
  (define gx#core-expand-include%__0
    (lambda (_%stx238285%_)
      (let ((_%rpath238287%_ '#f))
        (gx#core-expand-include%__% _%stx238285%_ _%rpath238287%_))))
  (define gx#core-expand-include%
    (lambda (_g240708_ #!optional (_g240709_ '#!missing-argument))
      (cond ((##eq? _g240709_ '#!missing-argument)
             (gx#core-expand-include%__0 _g240708_))
            (else (gx#core-expand-include%__% _g240708_ _g240709_)))))
  (define gx#core-apply-expander__%
    (lambda (_%K238201%_ _%stx238202%_ _%method238203%_)
      (if (procedure? _%K238201%_)
          (let ((_%$e238206%_ (##fast-call gx#stx-source _%stx238202%_)))
            (if _%$e238206%_
                (##fast-call
                 gx#stx-wrap-source
                 (_%K238201%_ _%stx238202%_)
                 _%$e238206%_)
                (_%K238201%_ _%stx238202%_)))
          (let ((_%$e238214%_
                 (##fast-call bound-method-ref _%K238201%_ _%method238203%_)))
            (if _%$e238214%_
                (gx#core-apply-expander__%
                 _%$e238214%_
                 _%stx238202%_
                 _%method238203%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; no expander method"
                 _%stx238202%_
                 _%method238203%_))))))
  (define gx#core-apply-expander__0
    (lambda (_%K238225%_ _%stx238226%_)
      (let ((_%method238228%_ 'apply-macro-expander))
        (gx#core-apply-expander__%
         _%K238225%_
         _%stx238226%_
         _%method238228%_))))
  (define gx#core-apply-expander
    (lambda (_g240710_ _g240711_ #!optional (_g240712_ '#!missing-argument))
      (cond ((##eq? _g240712_ '#!missing-argument)
             (gx#core-apply-expander__0 _g240710_ _g240711_))
            (else (gx#core-apply-expander__% _g240710_ _g240711_ _g240712_)))))
  (define gx#expander::apply-macro-expander
    (lambda (_%self238177%_ _%stx238178%_)
      (let ((_%self238188%_ _%self238177%_))
        (gx#raise-syntax-error
         '#f
         '"Bad syntax; no applicable expander"
         _%stx238178%_))))
  (##fast-call
   bind-method!__%
   gx#expander::t
   'apply-macro-expander
   gx#expander::apply-macro-expander
   '#f)
  (define gx#macro-expander::apply-macro-expander
    (lambda (_%self238011%_ _%stx238012%_)
      (let* ((_%self238022%_ _%self238011%_)
             (_%$%self238033238039%_ _%self238022%_)
             (_%$%E238035238042%_
              (lambda ()
                (error '"No clause matching"
                       _%$%self238033238039%_
                       '((macro-expander K)))
                '#!void))
             (_%$%K238036238047%_
              (lambda (_%K238045%_)
                (gx#core-apply-expander__0 _%K238045%_ _%stx238012%_)))
             (_%$%e238037238050%_
              (##unchecked-structure-ref _%$%self238033238039%_ '1 '#f '#f))
             (_%K238053%_ _%$%e238037238050%_))
        (_%$%K238036238047%_ _%K238053%_))))
  (##fast-call
   bind-method!__%
   gx#macro-expander::t
   'apply-macro-expander
   gx#macro-expander::apply-macro-expander
   '#f)
  (define gx#core-expander::apply-macro-expander
    (lambda (_%self237845%_ _%stx237846%_)
      (let ((_%self237856%_ _%self237845%_))
        (if (##fast-call gx#sealed-syntax? _%stx237846%_)
            _%stx237846%_
            (let* ((_%$%self237867237873%_ _%self237856%_)
                   (_%$%E237869237876%_
                    (lambda ()
                      (error '"No clause matching"
                             _%$%self237867237873%_
                             '((core-expander K)))
                      '#!void))
                   (_%$%K237870237881%_
                    (lambda (_%K237879%_)
                      (gx#core-apply-expander__0 _%K237879%_ _%stx237846%_)))
                   (_%$%e237871237884%_
                    (##unchecked-structure-ref
                     _%$%self237867237873%_
                     '1
                     '#f
                     '#f))
                   (_%K237887%_ _%$%e237871237884%_))
              (_%$%K237870237881%_ _%K237887%_))))))
  (##fast-call
   bind-method!__%
   gx#core-expander::t
   'apply-macro-expander
   gx#core-expander::apply-macro-expander
   '#f)
  (define gx#top-special-form::apply-macro-expander__%
    (lambda (_%self237686%_ _%stx237687%_ _%top?237688%_)
      (let ((_%self237698%_ _%self237686%_))
        (if (and gx#__DEBUG-EXPANDER gx#__DEBUG-VERBOSE)
            (begin
              (displayln
               '"@expand "
               (##fast-call gx#syntax->datum _%stx237687%_))
              (force-output))
            '#!void)
        (if (_%top?237688%_ (gx#current-expander-context))
            (gx#core-expander::apply-macro-expander
             _%self237698%_
             _%stx237687%_)
            (gx#raise-syntax-error
             '#f
             '"Bad syntax; illegal context"
             _%stx237687%_)))))
  (define gx#top-special-form::apply-macro-expander__0
    (lambda (_%self237714%_ _%stx237715%_)
      (let ((_%top?237717%_ gx#top-context?))
        (gx#top-special-form::apply-macro-expander__%
         _%self237714%_
         _%stx237715%_
         _%top?237717%_))))
  (define gx#top-special-form::apply-macro-expander
    (lambda (_g240713_ _g240714_ #!optional (_g240715_ '#!missing-argument))
      (cond ((##eq? _g240715_ '#!missing-argument)
             (gx#top-special-form::apply-macro-expander__0
              _g240713_
              _g240714_))
            (else
             (gx#top-special-form::apply-macro-expander__%
              _g240713_
              _g240714_
              _g240715_)))))
  (##fast-call
   bind-method!__%
   gx#top-special-form::t
   'apply-macro-expander
   gx#top-special-form::apply-macro-expander
   '#f)
  (define gx#module-special-form::apply-macro-expander
    (lambda (_%self237540%_ _%stx237541%_)
      (let ((_%self237551%_ _%self237540%_))
        (gx#top-special-form::apply-macro-expander__%
         _%self237551%_
         _%stx237541%_
         gx#module-context?))))
  (##fast-call
   bind-method!__%
   gx#module-special-form::t
   'apply-macro-expander
   gx#module-special-form::apply-macro-expander
   '#f)
  (define gx#rename-macro-expander::apply-macro-expander
    (lambda (_%self237346%_ _%stx237347%_)
      (let* ((_%self237357%_ _%self237346%_)
             (_%$%self237368237374%_ _%self237357%_)
             (_%$%E237370237377%_
              (lambda ()
                (error '"No clause matching"
                       _%$%self237368237374%_
                       '((rename-macro-expander id)))
                '#!void))
             (_%$%K237371237410%_
              (lambda (_%id237380%_)
                (let* ((_%$%e237381237388%_ _%stx237347%_)
                       (_%$%E237383237392%_
                        (lambda ()
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid syntax-case clause"
                           _%$%e237381237388%_)))
                       (_%$%E237382237406%_
                        (lambda ()
                          (if (##fast-call gx#stx-pair? _%$%e237381237388%_)
                              (let ((_%$%e237384237396%_
                                     (##fast-call
                                      gx#syntax-e
                                      _%$%e237381237388%_)))
                                (let ((_%$%hd237385237399%_
                                       (##car _%$%e237384237396%_))
                                      (_%$%tl237386237401%_
                                       (##cdr _%$%e237384237396%_)))
                                  (let ((_%body237404%_ _%$%tl237386237401%_))
                                    (gx#core-cons
                                     _%id237380%_
                                     _%body237404%_))))
                              (_%$%E237383237392%_)))))
                  (_%$%E237382237406%_))))
             (_%$%e237372237413%_
              (##unchecked-structure-ref _%$%self237368237374%_ '1 '#f '#f))
             (_%id237416%_ _%$%e237372237413%_))
        (_%$%K237371237410%_ _%id237416%_))))
  (##fast-call
   bind-method!__%
   gx#rename-macro-expander::t
   'apply-macro-expander
   gx#rename-macro-expander::apply-macro-expander
   '#f)
  (define gx#core-apply-user-expander__%
    (lambda (_%self237173%_ _%stx237174%_ _%method237175%_)
      (if gx#__DEBUG-EXPANDER
          (begin
            (displayln
             '"@expand "
             (##fast-call gx#syntax->datum _%stx237174%_))
            (force-output))
          '#!void)
      (let* ((_%$%self237176237184%_ _%self237173%_)
             (_%$%E237178237187%_
              (lambda ()
                (error '"No clause matching"
                       _%$%self237176237184%_
                       '((user-expander K ctx phi)))
                '#!void))
             (_%$%K237179237194%_
              (lambda (_%phi237190%_ _%ctx237191%_ _%K237192%_)
                (gx#core-apply-user-macro
                 _%K237192%_
                 _%stx237174%_
                 _%ctx237191%_
                 _%phi237190%_
                 _%method237175%_))))
        (if (##structure-instance-of?
             _%$%self237176237184%_
             'gx#user-expander::t)
            (let* ((_%$%e237180237197%_
                    (##unchecked-structure-ref
                     _%$%self237176237184%_
                     '1
                     '#f
                     '#f))
                   (_%K237200%_ _%$%e237180237197%_)
                   (_%$%e237181237202%_
                    (##unchecked-structure-ref
                     _%$%self237176237184%_
                     '2
                     '#f
                     '#f))
                   (_%ctx237205%_ _%$%e237181237202%_)
                   (_%$%e237182237207%_
                    (##unchecked-structure-ref
                     _%$%self237176237184%_
                     '3
                     '#f
                     '#f))
                   (_%phi237210%_ _%$%e237182237207%_))
              (_%$%K237179237194%_ _%phi237210%_ _%ctx237205%_ _%K237200%_))
            (_%$%E237178237187%_)))))
  (define gx#core-apply-user-expander__0
    (lambda (_%self237215%_ _%stx237216%_)
      (let ((_%method237218%_ 'apply-macro-expander))
        (gx#core-apply-user-expander__%
         _%self237215%_
         _%stx237216%_
         _%method237218%_))))
  (define gx#core-apply-user-expander
    (lambda (_g240716_ _g240717_ #!optional (_g240718_ '#!missing-argument))
      (cond ((##eq? _g240718_ '#!missing-argument)
             (gx#core-apply-user-expander__0 _g240716_ _g240717_))
            (else
             (gx#core-apply-user-expander__% _g240716_ _g240717_ _g240718_)))))
  (define gx#core-apply-user-macro
    (lambda (_%K237161%_
             _%stx237162%_
             _%ctx237163%_
             _%phi237164%_
             _%method237165%_)
      (let ((_%mark237167%_
             (##structure
              gx#expander-mark::t
              '#f
              _%ctx237163%_
              _%phi237164%_
              _%stx237162%_)))
        (##fast-call
         call-with-parameters__1
         (lambda ()
           (##fast-call
            gx#stx-apply-mark
            (gx#core-apply-expander__%
             _%K237161%_
             (##fast-call gx#stx-apply-mark _%stx237162%_ _%mark237167%_)
             _%method237165%_)
            _%mark237167%_))
         gx#current-expander-marks
         (cons _%mark237167%_ (gx#current-expander-marks))))))
  (define gx#user-expander::apply-macro-expander gx#core-apply-user-expander)
  (##fast-call
   bind-method!__%
   gx#user-expander::t
   'apply-macro-expander
   gx#user-expander::apply-macro-expander
   '#f)
  (define gx#user-expander::apply-type-expander
    (lambda (_%self237015%_ _%stx237016%_)
      (let ((_%self237026%_ _%self237015%_))
        (if (procedure? (##unchecked-structure-ref _%self237026%_ '1 '#f '#f))
            (gx#raise-syntax-error
             '#f
             '"Expected a type macro in type position"
             _%stx237016%_)
            '#!void)
        (gx#core-apply-user-expander__%
         _%self237026%_
         _%stx237016%_
         'apply-type-expander))))
  (##fast-call
   bind-method!__%
   gx#user-expander::t
   'apply-type-expander
   gx#user-expander::apply-type-expander
   '#f)
  (define gx#core-terminal-binding
    (lambda (_%qid236887%_ _%phi236888%_)
      (let ((_%slot236890%_
             (##unchecked-structure-ref _%qid236887%_ '5 '#f '#f)))
        (if (pair? _%slot236890%_)
            (if (fx= _%phi236888%_ (##car _%slot236890%_))
                (##cdr _%slot236890%_)
                '#f)
            (if (fxzero? _%phi236888%_) _%slot236890%_ '#f)))))
  (define gx#resolve-identifier__%
    (lambda (_%stx236850%_ _%phi236851%_ _%ctx236852%_)
      (let ((_%$e236859%_
             (let ((_%$%qid236853236855%_
                    (##fast-call gx#sealed-syntax-unwrap _%stx236850%_)))
               (if _%$%qid236853236855%_
                   (let ((_%qid236857%_ _%$%qid236853236855%_))
                     (gx#core-terminal-binding _%qid236857%_ _%phi236851%_))
                   '#f))))
        (if _%$e236859%_
            _%$e236859%_
            (let _%lp236862%_ ((_%bind236864%_
                                (gx#core-resolve-identifier__%
                                 _%stx236850%_
                                 _%phi236851%_
                                 _%ctx236852%_)))
              (if (##structure-direct-instance-of?
                   _%bind236864%_
                   'gx#import-binding::t)
                  (_%lp236862%_
                   (##unchecked-structure-ref _%bind236864%_ '5 '#f '#f))
                  (if (##structure-direct-instance-of?
                       _%bind236864%_
                       'gx#alias-binding::t)
                      (_%lp236862%_
                       (gx#core-resolve-identifier__%
                        (##unchecked-structure-ref _%bind236864%_ '5 '#f '#f)
                        _%phi236851%_
                        _%ctx236852%_))
                      _%bind236864%_)))))))
  (define gx#resolve-identifier__0
    (lambda (_%stx236872%_)
      (let* ((_%phi236874%_ (gx#current-expander-phi))
             (_%ctx236876%_ (gx#current-expander-context)))
        (gx#resolve-identifier__% _%stx236872%_ _%phi236874%_ _%ctx236876%_))))
  (define gx#resolve-identifier__1
    (lambda (_%stx236878%_ _%phi236879%_)
      (let ((_%ctx236881%_ (gx#current-expander-context)))
        (gx#resolve-identifier__% _%stx236878%_ _%phi236879%_ _%ctx236881%_))))
  (define gx#resolve-identifier
    (lambda (_g240719_
             #!optional
             (_g240720_ '#!missing-argument)
             (_g240721_ '#!missing-argument))
      (cond ((##eq? _g240720_ '#!missing-argument)
             (gx#resolve-identifier__0 _g240719_))
            ((##eq? _g240721_ '#!missing-argument)
             (gx#resolve-identifier__1 _g240719_ _g240720_))
            (else (gx#resolve-identifier__% _g240719_ _g240720_ _g240721_)))))
  (define gx#bind-identifier!__%
    (lambda (_%stx236805%_
             _%val236806%_
             _%rebind?236807%_
             _%phi236808%_
             _%ctx236809%_)
      (let ((_%rebind?236814%_
             (if _%rebind?236807%_
                 (if (procedure? _%rebind?236807%_) _%rebind?236807%_ true)
                 gx#core-context-rebind?)))
        (gx#core-bind!__%
         (gx#core-identifier-key _%stx236805%_)
         _%val236806%_
         _%rebind?236814%_
         _%phi236808%_
         _%ctx236809%_))))
  (define gx#bind-identifier!__0
    (lambda (_%stx236819%_ _%val236820%_)
      (let* ((_%rebind?236822%_ '#f)
             (_%phi236824%_ (gx#current-expander-phi))
             (_%ctx236826%_ (gx#current-expander-context)))
        (gx#bind-identifier!__%
         _%stx236819%_
         _%val236820%_
         _%rebind?236822%_
         _%phi236824%_
         _%ctx236826%_))))
  (define gx#bind-identifier!__1
    (lambda (_%stx236828%_ _%val236829%_ _%rebind?236830%_)
      (let* ((_%phi236832%_ (gx#current-expander-phi))
             (_%ctx236834%_ (gx#current-expander-context)))
        (gx#bind-identifier!__%
         _%stx236828%_
         _%val236829%_
         _%rebind?236830%_
         _%phi236832%_
         _%ctx236834%_))))
  (define gx#bind-identifier!__2
    (lambda (_%stx236836%_ _%val236837%_ _%rebind?236838%_ _%phi236839%_)
      (let ((_%ctx236841%_ (gx#current-expander-context)))
        (gx#bind-identifier!__%
         _%stx236836%_
         _%val236837%_
         _%rebind?236838%_
         _%phi236839%_
         _%ctx236841%_))))
  (define gx#bind-identifier!
    (lambda (_g240722_
             _g240723_
             #!optional
             (_g240724_ '#!missing-argument)
             (_g240725_ '#!missing-argument)
             (_g240726_ '#!missing-argument))
      (cond ((##eq? _g240724_ '#!missing-argument)
             (gx#bind-identifier!__0 _g240722_ _g240723_))
            ((##eq? _g240725_ '#!missing-argument)
             (gx#bind-identifier!__1 _g240722_ _g240723_ _g240724_))
            ((##eq? _g240726_ '#!missing-argument)
             (gx#bind-identifier!__2 _g240722_ _g240723_ _g240724_ _g240725_))
            (else
             (gx#bind-identifier!__%
              _g240722_
              _g240723_
              _g240724_
              _g240725_
              _g240726_)))))
  (define gx#core-resolve-identifier__%
    (lambda (_%stx236766%_ _%phi236767%_ _%ctx236768%_)
      (let _%lp236770%_ ((_%e236772%_ _%stx236766%_)
                         (_%marks236773%_ (gx#current-expander-marks)))
        (if (symbol? _%e236772%_)
            (gx#core-resolve-binding
             _%e236772%_
             _%phi236767%_
             _%phi236767%_
             _%ctx236768%_
             (if (or (null? _%marks236773%_) (null? (cdr _%marks236773%_)))
                 _%marks236773%_
                 (reverse _%marks236773%_)))
            (if (##structure? _%e236772%_)
                (let ((_%$e236780%_
                       (##type-id (##structure-type _%e236772%_))))
                  (if (eq? 'gx#syntax-quote::t _%$e236780%_)
                      (let ((_%sym236783%_
                             (##unchecked-structure-ref
                              _%e236772%_
                              '1
                              '#f
                              '#f)))
                        (if (symbol? _%sym236783%_)
                            (gx#core-resolve-binding
                             _%sym236783%_
                             _%phi236767%_
                             '0
                             (##unchecked-structure-ref _%e236772%_ '3 '#f '#f)
                             (##unchecked-structure-ref
                              _%e236772%_
                              '4
                              '#f
                              '#f))
                            (_%lp236770%_ _%sym236783%_ _%marks236773%_)))
                      (if (eq? 'gx#identifier-wrap::t _%$e236780%_)
                          (gx#core-resolve-binding
                           (##unchecked-structure-ref _%e236772%_ '1 '#f '#f)
                           _%phi236767%_
                           _%phi236767%_
                           _%ctx236768%_
                           (if (null? _%marks236773%_)
                               (##unchecked-structure-ref
                                _%e236772%_
                                '3
                                '#f
                                '#f)
                               (##fast-call
                                foldl__0
                                gx#apply-mark
                                (##unchecked-structure-ref
                                 _%e236772%_
                                 '3
                                 '#f
                                 '#f)
                                _%marks236773%_)))
                          (if (eq? 'gx#syntax-wrap::t _%$e236780%_)
                              (_%lp236770%_
                               (##unchecked-structure-ref
                                _%e236772%_
                                '1
                                '#f
                                '#f)
                               (##fast-call
                                gx#apply-mark
                                (##unchecked-structure-ref
                                 _%e236772%_
                                 '3
                                 '#f
                                 '#f)
                                _%marks236773%_))
                              (if (eq? 'AST::t _%$e236780%_)
                                  (_%lp236770%_
                                   (##unchecked-structure-ref
                                    _%e236772%_
                                    '1
                                    '#f
                                    '#f)
                                   _%marks236773%_)
                                  (if (##structure-instance-of?
                                       _%e236772%_
                                       'AST::t)
                                      (_%lp236770%_
                                       (##unchecked-structure-ref
                                        _%e236772%_
                                        '1
                                        '#f
                                        '#f)
                                       _%marks236773%_)
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad identifier"
                                       _%stx236766%_)))))))
                (gx#raise-syntax-error
                 '#f
                 '"Bad identifier"
                 _%stx236766%_))))))
  (define gx#core-resolve-identifier__0
    (lambda (_%stx236789%_)
      (let* ((_%phi236791%_ (gx#current-expander-phi))
             (_%ctx236793%_ (gx#current-expander-context)))
        (gx#core-resolve-identifier__%
         _%stx236789%_
         _%phi236791%_
         _%ctx236793%_))))
  (define gx#core-resolve-identifier__1
    (lambda (_%stx236795%_ _%phi236796%_)
      (let ((_%ctx236798%_ (gx#current-expander-context)))
        (gx#core-resolve-identifier__%
         _%stx236795%_
         _%phi236796%_
         _%ctx236798%_))))
  (define gx#core-resolve-identifier
    (lambda (_g240727_
             #!optional
             (_g240728_ '#!missing-argument)
             (_g240729_ '#!missing-argument))
      (cond ((##eq? _g240728_ '#!missing-argument)
             (gx#core-resolve-identifier__0 _g240727_))
            ((##eq? _g240729_ '#!missing-argument)
             (gx#core-resolve-identifier__1 _g240727_ _g240728_))
            (else
             (gx#core-resolve-identifier__% _g240727_ _g240728_ _g240729_)))))
  (define gx#core-resolve-binding-in
    (lambda (_%ctx236749%_ _%phi236750%_ _%src-phi236751%_ _%key236752%_)
      (let _%lp236754%_ ((_%ctx236756%_
                          (gx#core-context-shift _%ctx236749%_ _%phi236750%_))
                         (_%dphi236757%_
                          (fx- _%phi236750%_ _%src-phi236751%_)))
        (let ((_%$e236759%_
               (gx#core-context-resolve _%ctx236756%_ _%key236752%_)))
          (if _%$e236759%_
              _%$e236759%_
              (if (##fxzero? _%dphi236757%_)
                  '#f
                  (if (##fxpositive? _%dphi236757%_)
                      (_%lp236754%_
                       (gx#core-context-shift _%ctx236756%_ '-1)
                       (fx- _%dphi236757%_ '1))
                      (_%lp236754%_
                       (gx#core-context-shift _%ctx236756%_ '1)
                       (fx+ _%dphi236757%_ '1)))))))))
  (define gx#core-resolve-binding
    (lambda (_%id236727%_
             _%phi236728%_
             _%src-phi236729%_
             _%ctx236730%_
             _%marks236731%_)
      (let _%lp236733%_ ((_%ctx236735%_ _%ctx236730%_)
                         (_%src-phi236736%_ _%src-phi236729%_)
                         (_%rest236737%_ _%marks236731%_))
        (if (pair? _%rest236737%_)
            (let* ((_%hd236739%_ (##car _%rest236737%_))
                   (_%subst236741%_
                    (##unchecked-structure-ref _%hd236739%_ '1 '#f '#f))
                   (_%$e236746%_
                    (let ((_%key236744%_
                           (if _%subst236741%_
                               (##fast-call
                                hash-get
                                _%subst236741%_
                                _%id236727%_)
                               '#f)))
                      (if _%key236744%_
                          (gx#core-resolve-binding-in
                           _%ctx236735%_
                           _%phi236728%_
                           _%src-phi236736%_
                           _%key236744%_)
                          '#f))))
              (if _%$e236746%_
                  _%$e236746%_
                  (_%lp236733%_
                   (##unchecked-structure-ref _%hd236739%_ '2 '#f '#f)
                   (##unchecked-structure-ref _%hd236739%_ '3 '#f '#f)
                   (##cdr _%rest236737%_))))
            (gx#core-resolve-binding-in
             _%ctx236735%_
             _%phi236728%_
             _%src-phi236736%_
             _%id236727%_)))))
  (define gx#core-bind!__%
    (lambda (_%key236598%_
             _%val236599%_
             _%rebind?236600%_
             _%phi236601%_
             _%ctx236602%_)
      (letrec ((_%update-binding236604%_
                (lambda (_%xval236676%_)
                  (if (or (_%rebind?236600%_
                           _%ctx236602%_
                           _%xval236676%_
                           _%val236599%_)
                          (and (##structure-direct-instance-of?
                                _%xval236676%_
                                'gx#import-binding::t)
                               (or (##unchecked-structure-ref
                                    _%xval236676%_
                                    '7
                                    '#f
                                    '#f)
                                   (and (##structure-instance-of?
                                         _%val236599%_
                                         'gx#binding::t)
                                        (not (##structure-direct-instance-of?
                                              _%val236599%_
                                              'gx#import-binding::t)))))
                          (and (##structure-instance-of?
                                _%xval236676%_
                                'gx#extern-binding::t)
                               (##structure-instance-of?
                                _%val236599%_
                                'gx#runtime-binding::t)
                               (eq? (##unchecked-structure-ref
                                     _%val236599%_
                                     '1
                                     '#f
                                     '#f)
                                    (##unchecked-structure-ref
                                     _%xval236676%_
                                     '1
                                     '#f
                                     '#f))))
                      _%val236599%_
                      (if (and (##structure-direct-instance-of?
                                _%val236599%_
                                'gx#import-binding::t)
                               (or (##unchecked-structure-ref
                                    _%val236599%_
                                    '7
                                    '#f
                                    '#f)
                                   (and (##structure-instance-of?
                                         _%xval236676%_
                                         'gx#binding::t)
                                        (eq? (##unchecked-structure-ref
                                              _%val236599%_
                                              '1
                                              '#f
                                              '#f)
                                             (##unchecked-structure-ref
                                              _%xval236676%_
                                              '1
                                              '#f
                                              '#f)))))
                          _%xval236676%_
                          (if (and (##structure-direct-instance-of?
                                    _%val236599%_
                                    'gx#import-binding::t)
                                   (##structure-instance-of?
                                    _%xval236676%_
                                    'gx#binding::t))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad binding; import conflict"
                               _%key236598%_
                               (cons (##unchecked-structure-ref
                                      _%val236599%_
                                      '1
                                      '#f
                                      '#f)
                                     (cons (##structure-ref
                                            (##unchecked-structure-ref
                                             _%val236599%_
                                             '6
                                             '#f
                                             '#f)
                                            '1
                                            gx#expander-context::t
                                            '#f)
                                           '()))
                               (cons (##unchecked-structure-ref
                                      _%xval236676%_
                                      '1
                                      '#f
                                      '#f)
                                     (cons (if (##structure-direct-instance-of?
                                                _%xval236676%_
                                                'gx#import-binding::t)
                                               (##structure-ref
                                                (##unchecked-structure-ref
                                                 _%xval236676%_
                                                 '6
                                                 '#f
                                                 '#f)
                                                '1
                                                gx#expander-context::t
                                                '#f)
                                               _%xval236676%_)
                                           '())))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad binding; rebind conflict"
                               _%key236598%_
                               _%val236599%_
                               _%xval236676%_))))))
               (_%gensubst236605%_
                (lambda (_%subst236671%_ _%id236672%_)
                  (let ((_%eid236674%_
                         (gensym (if (uninterned-symbol? _%id236672%_)
                                     '%
                                     _%id236672%_))))
                    (##fast-call
                     hash-put!
                     _%subst236671%_
                     _%id236672%_
                     _%eid236674%_)
                    _%eid236674%_)))
               (_%subst!236606%_
                (lambda (_%key236608%_)
                  (let* ((_%$%key236609236617%_ _%key236608%_)
                         (_%$%else236611236625%_ (lambda () _%key236608%_))
                         (_%$%K236613236659%_
                          (lambda (_%mark236628%_ _%id236629%_)
                            (let* ((_%$%mark236630236636%_ _%mark236628%_)
                                   (_%$%E236632236639%_
                                    (lambda ()
                                      (error '"No clause matching"
                                             _%$%mark236630236636%_
                                             '((expander-mark subst)))
                                      '#!void))
                                   (_%$%K236633236651%_
                                    (lambda (_%subst236642%_)
                                      (if _%subst236642%_
                                          (let ((_%$e236647%_
                                                 (##fast-call
                                                  hash-get
                                                  _%subst236642%_
                                                  _%id236629%_)))
                                            (if _%$e236647%_
                                                _%$e236647%_
                                                (_%gensubst236605%_
                                                 _%subst236642%_
                                                 _%id236629%_)))
                                          (let ((_%subst236645%_
                                                 (make-hash-table-eq
                                                  'seed:
                                                  '0)))
                                            (##unchecked-structure-set!
                                             _%mark236628%_
                                             _%subst236645%_
                                             '1
                                             '#f
                                             '#f)
                                            (_%gensubst236605%_
                                             _%subst236645%_
                                             _%id236629%_))))))
                              (if (##structure-instance-of?
                                   _%$%mark236630236636%_
                                   'gx#expander-mark::t)
                                  (let* ((_%$%e236634236654%_
                                          (##unchecked-structure-ref
                                           _%$%mark236630236636%_
                                           '1
                                           '#f
                                           '#f))
                                         (_%subst236657%_ _%$%e236634236654%_))
                                    (_%$%K236633236651%_ _%subst236657%_))
                                  (_%$%E236632236639%_))))))
                    (if (pair? _%$%key236609236617%_)
                        (let ((_%$%hd236614236662%_
                               (##car _%$%key236609236617%_))
                              (_%$%tl236615236664%_
                               (##cdr _%$%key236609236617%_)))
                          (let* ((_%id236667%_ _%$%hd236614236662%_)
                                 (_%mark236669%_ _%$%tl236615236664%_))
                            (_%$%K236613236659%_ _%mark236669%_ _%id236667%_)))
                        (_%$%else236611236625%_))))))
        (if (and gx#__DEBUG-EXPANDER gx#__DEBUG-VERBOSE)
            (begin (displayln '"@bind " _%key236598%_) (force-output))
            '#!void)
        (gx#core-context-bind!
         (gx#core-context-shift _%ctx236602%_ _%phi236601%_)
         (_%subst!236606%_ _%key236598%_)
         _%val236599%_
         _%update-binding236604%_))))
  (define gx#core-bind!__0
    (lambda (_%key236697%_ _%val236698%_)
      (let* ((_%rebind?236700%_ false)
             (_%phi236702%_ (gx#current-expander-phi))
             (_%ctx236704%_ (gx#current-expander-context)))
        (gx#core-bind!__%
         _%key236697%_
         _%val236698%_
         _%rebind?236700%_
         _%phi236702%_
         _%ctx236704%_))))
  (define gx#core-bind!__1
    (lambda (_%key236706%_ _%val236707%_ _%rebind?236708%_)
      (let* ((_%phi236710%_ (gx#current-expander-phi))
             (_%ctx236712%_ (gx#current-expander-context)))
        (gx#core-bind!__%
         _%key236706%_
         _%val236707%_
         _%rebind?236708%_
         _%phi236710%_
         _%ctx236712%_))))
  (define gx#core-bind!__2
    (lambda (_%key236714%_ _%val236715%_ _%rebind?236716%_ _%phi236717%_)
      (let ((_%ctx236719%_ (gx#current-expander-context)))
        (gx#core-bind!__%
         _%key236714%_
         _%val236715%_
         _%rebind?236716%_
         _%phi236717%_
         _%ctx236719%_))))
  (define gx#core-bind!
    (lambda (_g240730_
             _g240731_
             #!optional
             (_g240732_ '#!missing-argument)
             (_g240733_ '#!missing-argument)
             (_g240734_ '#!missing-argument))
      (cond ((##eq? _g240732_ '#!missing-argument)
             (gx#core-bind!__0 _g240730_ _g240731_))
            ((##eq? _g240733_ '#!missing-argument)
             (gx#core-bind!__1 _g240730_ _g240731_ _g240732_))
            ((##eq? _g240734_ '#!missing-argument)
             (gx#core-bind!__2 _g240730_ _g240731_ _g240732_ _g240733_))
            (else
             (gx#core-bind!__%
              _g240730_
              _g240731_
              _g240732_
              _g240733_
              _g240734_)))))
  (define gx#core-identifier-key
    (lambda (_%stx236529%_)
      (if (symbol? _%stx236529%_)
          (let* ((_%$%g236531236539%_ (gx#current-expander-marks))
                 (_%$%else236533236547%_ (lambda () _%stx236529%_))
                 (_%$%K236535236552%_
                  (lambda (_%hd236550%_) (cons _%stx236529%_ _%hd236550%_))))
            (if (pair? _%$%g236531236539%_)
                (let* ((_%$%hd236536236555%_ (##car _%$%g236531236539%_))
                       (_%hd236558%_ _%$%hd236536236555%_))
                  (_%$%K236535236552%_ _%hd236558%_))
                (_%$%else236533236547%_)))
          (if (##fast-call gx#identifier? _%stx236529%_)
              (let* ((_%id236561%_ (gx#syntax-local-unwrap _%stx236529%_))
                     (_%eid236563%_ (##fast-call gx#stx-e _%id236561%_))
                     (_%marks236565%_
                      (##fast-call gx#stx-identifier-marks* _%id236561%_))
                     (_%$%marks236567236575%_ _%marks236565%_)
                     (_%$%else236569236583%_ (lambda () _%eid236563%_))
                     (_%$%K236571236588%_
                      (lambda (_%hd236586%_)
                        (cons _%eid236563%_ _%hd236586%_))))
                (if (pair? _%$%marks236567236575%_)
                    (let* ((_%$%hd236572236591%_
                            (##car _%$%marks236567236575%_))
                           (_%hd236594%_ _%$%hd236572236591%_))
                      (_%$%K236571236588%_ _%hd236594%_))
                    (_%$%else236569236583%_)))
              (gx#raise-syntax-error '#f '"Bad identifier" _%stx236529%_)))))
  (define gx#&phi-context? gx#phi-context?)
  (define gx#core-context-shift-alloc
    (lambda (_%ctx236523%_ _%super236524%_)
      (let ((_%id236526%_ (##gensym 'phi))
            (_%table236527%_
             (##unchecked-structure-ref _%ctx236523%_ '2 '#f '#f)))
        (let ((__obj240689
               (##structure gx#phi-context::t '#f '#f '#f '#f '#f)))
          (gx#phi-context:::init!__%
           __obj240689
           _%id236526%_
           _%super236524%_
           (if (##structure-direct-instance-of?
                _%table236527%_
                'gx#local-table-view::t)
               (##fast-call
                gx#make-local-view__%
                _%id236526%_
                (##unchecked-structure-ref _%super236524%_ '2 '#f '#f)
                _%super236524%_
                _%table236527%_)
               '#f))
          __obj240689))))
  (define gx#core-context-shift-up
    (lambda (_%ctx236510%_)
      (let ((_%$e236512%_
             (##unchecked-structure-ref _%ctx236510%_ '3 '#f '#f)))
        (if _%$e236512%_
            (let* ((_%super236515%_ _%$e236512%_)
                   (_%super+1236517%_
                    (gx#core-context-shift _%super236515%_ '1))
                   (_%ctx+1236519%_
                    (gx#core-context-shift-alloc
                     _%ctx236510%_
                     _%super+1236517%_)))
              (##unchecked-structure-set!
               _%ctx236510%_
               _%ctx+1236519%_
               '4
               '#f
               '#f)
              (##unchecked-structure-set!
               _%ctx+1236519%_
               _%ctx236510%_
               '5
               '#f
               '#f)
              _%ctx+1236519%_)
            (error '"Bad context" _%ctx236510%_)))))
  (define gx#core-context-shift-down
    (lambda (_%ctx236497%_)
      (let ((_%$e236499%_
             (##unchecked-structure-ref _%ctx236497%_ '3 '#f '#f)))
        (if _%$e236499%_
            (let* ((_%super236502%_ _%$e236499%_)
                   (_%super-1236504%_
                    (gx#core-context-shift _%super236502%_ '-1))
                   (_%ctx-1236506%_
                    (gx#core-context-shift-alloc
                     _%ctx236497%_
                     _%super-1236504%_)))
              (##unchecked-structure-set!
               _%ctx-1236506%_
               _%ctx236497%_
               '4
               '#f
               '#f)
              (##unchecked-structure-set!
               _%ctx236497%_
               _%ctx-1236506%_
               '5
               '#f
               '#f)
              _%ctx-1236506%_)
            (error '"Bad context" _%ctx236497%_)))))
  (define gx#core-context-shift
    (lambda (_%ctx236480%_ _%phi236481%_)
      (let _%lp236483%_ ((_%ctx236485%_ _%ctx236480%_)
                         (_%phi236486%_ _%phi236481%_))
        (if (fxzero? _%phi236486%_)
            _%ctx236485%_
            (if (##structure-instance-of? _%ctx236485%_ 'gx#phi-context::t)
                (if (fxpositive? _%phi236486%_)
                    (_%lp236483%_
                     (let ((_%$e236490%_
                            (##unchecked-structure-ref
                             _%ctx236485%_
                             '4
                             '#f
                             '#f)))
                       (if _%$e236490%_
                           _%$e236490%_
                           (gx#core-context-shift-up _%ctx236485%_)))
                     (fx- _%phi236486%_ '1))
                    (_%lp236483%_
                     (let ((_%$e236493%_
                            (##unchecked-structure-ref
                             _%ctx236485%_
                             '5
                             '#f
                             '#f)))
                       (if _%$e236493%_
                           _%$e236493%_
                           (gx#core-context-shift-down _%ctx236485%_)))
                     (fx+ _%phi236486%_ '1)))
                _%ctx236485%_)))))
  (define gx#core-context-get
    (lambda (_%ctx236475%_ _%key236476%_)
      (let ((_%table236478%_
             (##unchecked-structure-ref _%ctx236475%_ '2 '#f '#f)))
        (if (##structure-direct-instance-of?
             _%table236478%_
             'gx#local-table-view::t)
            (##fast-call gx#local-table-ref _%table236478%_ _%key236476%_ '#f)
            (##fast-call
             symbolic-table-ref
             _%table236478%_
             _%key236476%_
             '#f)))))
  (define gx#core-context-put!
    (lambda (_%ctx236469%_ _%key236470%_ _%val236471%_)
      (let ((_%table236473%_
             (##unchecked-structure-ref _%ctx236469%_ '2 '#f '#f)))
        (if (##structure-direct-instance-of?
             _%table236473%_
             'gx#local-table-view::t)
            (##fast-call
             gx#local-table-set!
             _%table236473%_
             _%key236470%_
             _%val236471%_)
            (##fast-call
             symbolic-table-set!
             _%table236473%_
             _%key236470%_
             _%val236471%_)))
      _%val236471%_))
  (define gx#core-context-resolve
    (lambda (_%ctx236442%_ _%key236443%_)
      (let _%walk236445%_ ((_%ctx236447%_ _%ctx236442%_))
        (let ((_%table236449%_
               (##unchecked-structure-ref _%ctx236447%_ '2 '#f '#f)))
          (if (##structure-direct-instance-of?
               _%table236449%_
               'gx#local-table-view::t)
              (let ((_%index236451%_
                     (##unchecked-structure-ref _%table236449%_ '1 '#f '#f))
                    (_%boundary236452%_
                     (##unchecked-structure-ref _%table236449%_ '3 '#f '#f)))
                (let ((_%$e236463%_
                       (if (##fast-call
                            gx#local-name-present?
                            _%index236451%_
                            _%key236443%_)
                           (let _%local236454%_ ((_%ctx236456%_ _%ctx236447%_))
                             (let ((_%$e236458%_
                                    (##fast-call
                                     gx#probe-local-binding
                                     _%index236451%_
                                     (##unchecked-structure-ref
                                      _%ctx236456%_
                                      '1
                                      '#f
                                      '#f)
                                     _%key236443%_
                                     '#f)))
                               (if _%$e236458%_
                                   _%$e236458%_
                                   (let ((_%parent236461%_
                                          (##unchecked-structure-ref
                                           _%ctx236456%_
                                           '3
                                           '#f
                                           '#f)))
                                     (if (eq? _%parent236461%_
                                              _%boundary236452%_)
                                         '#f
                                         (_%local236454%_
                                          _%parent236461%_))))))
                           '#f)))
                  (if _%$e236463%_
                      _%$e236463%_
                      (_%walk236445%_ _%boundary236452%_))))
              (let ((_%$e236466%_
                     (##fast-call
                      symbolic-table-ref
                      _%table236449%_
                      _%key236443%_
                      '#f)))
                (if _%$e236466%_
                    _%$e236466%_
                    (if (##structure-instance-of?
                         _%ctx236447%_
                         'gx#phi-context::t)
                        (if (##unchecked-structure-ref
                             _%ctx236447%_
                             '3
                             '#f
                             '#f)
                            (_%walk236445%_
                             (##unchecked-structure-ref
                              _%ctx236447%_
                              '3
                              '#f
                              '#f))
                            '#f)
                        '#f))))))))
  (define gx#core-context-bind!
    (lambda (_%ctx236431%_ _%key236432%_ _%val236433%_ _%rebind236434%_)
      (let ((_%$e236436%_ (gx#core-context-get _%ctx236431%_ _%key236432%_)))
        (if _%$e236436%_
            (let ((_%xval236439%_ _%$e236436%_))
              (gx#core-context-put!
               _%ctx236431%_
               _%key236432%_
               (_%rebind236434%_ _%xval236439%_)))
            (gx#core-context-put!
             _%ctx236431%_
             _%key236432%_
             _%val236433%_)))))
  (define gx#core-context-top__%
    (lambda (_%ctx236406%_ _%stop?236407%_)
      (let _%lp236409%_ ((_%ctx236411%_ _%ctx236406%_))
        (if (_%stop?236407%_ _%ctx236411%_)
            _%ctx236411%_
            (if (##structure-instance-of? _%ctx236411%_ 'gx#phi-context::t)
                (_%lp236409%_
                 (##unchecked-structure-ref _%ctx236411%_ '3 '#f '#f))
                '#f)))))
  (define gx#core-context-top__0
    (lambda ()
      (let* ((_%ctx236420%_ (gx#current-expander-context))
             (_%stop?236422%_ gx#top-context?))
        (gx#core-context-top__% _%ctx236420%_ _%stop?236422%_))))
  (define gx#core-context-top__1
    (lambda (_%ctx236424%_)
      (let ((_%stop?236426%_ gx#top-context?))
        (gx#core-context-top__% _%ctx236424%_ _%stop?236426%_))))
  (define gx#core-context-top
    (lambda (#!optional
             (_g240735_ '#!missing-argument)
             (_g240736_ '#!missing-argument))
      (cond ((##eq? _g240735_ '#!missing-argument) (gx#core-context-top__0))
            ((##eq? _g240736_ '#!missing-argument)
             (gx#core-context-top__1 _g240735_))
            (else (gx#core-context-top__% _g240735_ _g240736_)))))
  (define gx#core-context-root__%
    (lambda (_%ctx236391%_)
      (let _%lp236393%_ ((_%ctx236395%_ _%ctx236391%_))
        (if (##structure-instance-of? _%ctx236395%_ 'gx#phi-context::t)
            (_%lp236393%_ (##unchecked-structure-ref _%ctx236395%_ '3 '#f '#f))
            _%ctx236395%_))))
  (define gx#core-context-root__0
    (lambda ()
      (let ((_%ctx236401%_ (gx#current-expander-context)))
        (gx#core-context-root__% _%ctx236401%_))))
  (define gx#core-context-root
    (lambda (#!optional (_g240737_ '#!missing-argument))
      (cond ((##eq? _g240737_ '#!missing-argument) (gx#core-context-root__0))
            (else (gx#core-context-root__% _g240737_)))))
  (define gx#core-context-rebind?__%
    (lambda (_%ctx236373%_ . _%ignore236374%_)
      (let ((_%$e236376%_ (gx#current-expander-allow-rebind?)))
        (if _%$e236376%_
            _%$e236376%_
            (if (##structure-instance-of? _%ctx236373%_ 'gx#top-context::t)
                (if (##structure-instance-of?
                     _%ctx236373%_
                     'gx#module-context::t)
                    '#f
                    (not (##structure-instance-of?
                          _%ctx236373%_
                          'gx#prelude-context::t)))
                '#f)))))
  (define gx#core-context-rebind?__0
    (lambda ()
      (let ((_%ctx236383%_ (gx#current-expander-context)))
        (gx#core-context-rebind?__% _%ctx236383%_))))
  (define gx#core-context-rebind?
    (lambda (#!optional (_g240738_ '#!missing-argument) #!rest _g240739_)
      (cond ((##eq? _g240738_ '#!missing-argument)
             (gx#core-context-rebind?__0))
            ((##null? _g240739_) (gx#core-context-rebind?__% _g240738_))
            (else
             ((lambda (_%ctx236387%_ _%ignore236388%_)
                (##apply gx#core-context-rebind?__%
                         _%ctx236387%_
                         _%ignore236388%_))
              _g240738_
              _g240739_)))))
  (define gx#core-context-namespace__%
    (lambda (_%ctx236356%_)
      (let ((_%$e236358%_ (gx#core-context-top__1 _%ctx236356%_)))
        (if _%$e236358%_
            (let ((_%ctx236361%_ _%$e236358%_))
              (if (##structure-instance-of?
                   _%ctx236361%_
                   'gx#module-context::t)
                  (##unchecked-structure-ref _%ctx236361%_ '6 '#f '#f)
                  '#f))
            '#f))))
  (define gx#core-context-namespace__0
    (lambda ()
      (let ((_%ctx236368%_ (gx#current-expander-context)))
        (gx#core-context-namespace__% _%ctx236368%_))))
  (define gx#core-context-namespace
    (lambda (#!optional (_g240740_ '#!missing-argument))
      (cond ((##eq? _g240740_ '#!missing-argument)
             (gx#core-context-namespace__0))
            (else (gx#core-context-namespace__% _g240740_)))))
  (define gx#expander-binding?__%
    (lambda (_%bind236342%_ _%is?236343%_)
      (if (##structure-direct-instance-of?
           _%bind236342%_
           'gx#syntax-binding::t)
          (_%is?236343%_ (##unchecked-structure-ref _%bind236342%_ '5 '#f '#f))
          '#f)))
  (define gx#expander-binding?__0
    (lambda (_%bind236348%_)
      (let ((_%is?236350%_ gx#expander?))
        (gx#expander-binding?__% _%bind236348%_ _%is?236350%_))))
  (define gx#expander-binding?
    (lambda (_g240741_ #!optional (_g240742_ '#!missing-argument))
      (cond ((##eq? _g240742_ '#!missing-argument)
             (gx#expander-binding?__0 _g240741_))
            (else (gx#expander-binding?__% _g240741_ _g240742_)))))
  (define gx#core-expander-binding?
    (lambda (_%bind236339%_)
      (gx#expander-binding?__% _%bind236339%_ gx#core-expander?)))
  (define gx#expression-form-binding?
    (lambda (_%bind236337%_)
      (gx#expander-binding?__% _%bind236337%_ gx#expression-form?)))
  (define gx#direct-special-form-binding?
    (lambda (_%bind236331%_)
      (letrec ((_%direct-special-form?236333%_
                (lambda (_%obj236335%_)
                  (##structure-direct-instance-of?
                   _%obj236335%_
                   (##type-id gx#special-form::t)))))
        (gx#expander-binding?__%
         _%bind236331%_
         _%direct-special-form?236333%_))))
  (define gx#special-form-binding?
    (lambda (_%bind236329%_)
      (gx#expander-binding?__% _%bind236329%_ gx#special-form?)))
  (define gx#feature-binding?
    (lambda (_%bind236320%_)
      (letrec ((_%feature?236322%_
                (lambda (_%e236324%_)
                  (let ((_%$e236326%_
                         (##structure-instance-of?
                          _%e236324%_
                          'gx#feature-expander::t)))
                    (if _%$e236326%_
                        _%$e236326%_
                        (##structure-instance-of?
                         _%e236324%_
                         'gx#module-context::t))))))
        (gx#expander-binding?__% _%bind236320%_ _%feature?236322%_))))
  (define gx#private-feature-binding?
    (lambda (_%bind236318%_)
      (gx#expander-binding?__% _%bind236318%_ gx#private-feature-expander?)))
  (define gx#core-bound-identifier?__%
    (lambda (_%id236305%_ _%bound?236306%_)
      (if (##fast-call gx#identifier? _%id236305%_)
          (_%bound?236306%_ (gx#resolve-identifier__0 _%id236305%_))
          '#f)))
  (define gx#core-bound-identifier?__0
    (lambda (_%id236311%_)
      (let ((_%bound?236313%_ gx#core-expander-binding?))
        (gx#core-bound-identifier?__% _%id236311%_ _%bound?236313%_))))
  (define gx#core-bound-identifier?
    (lambda (_g240743_ #!optional (_g240744_ '#!missing-argument))
      (cond ((##eq? _g240744_ '#!missing-argument)
             (gx#core-bound-identifier?__0 _g240743_))
            (else (gx#core-bound-identifier?__% _g240743_ _g240744_)))))
  (define gx#core-identifier=?
    (lambda (_%x236295%_ _%y236296%_)
      (letrec ((_%y=?236298%_
                (lambda (_%xid236302%_)
                  ((if (list? _%y236296%_) memq eq?)
                   _%xid236302%_
                   _%y236296%_))))
        (let ((_%bind236300%_ (gx#resolve-identifier__0 _%x236295%_)))
          (if (##structure-instance-of? _%bind236300%_ 'gx#binding::t)
              (_%y=?236298%_
               (##unchecked-structure-ref _%bind236300%_ '1 '#f '#f))
              (_%y=?236298%_ (##fast-call gx#stx-e _%x236295%_)))))))
  (define gx#core-extern-symbol?
    (lambda (_%e236293%_)
      (if (##fast-call interned-symbol? _%e236293%_)
          (##fast-call string-index__0 (symbol->string _%e236293%_) '#\#)
          '#f)))
  (define gx#core-quote-syntax__%
    (lambda (_%stx236246%_ _%src236247%_ _%ctx236248%_ _%marks236249%_)
      (if (##structure? _%stx236246%_)
          (let ((_%$e236251%_
                 (##fast-call gx#sealed-syntax-unwrap _%stx236246%_)))
            (if _%$e236251%_
                _%$e236251%_
                (if (##fast-call gx#identifier? _%stx236246%_)
                    (let ((_%id236255%_
                           (##fast-call
                            gx#stx-unwrap__%
                            _%stx236246%_
                            _%marks236249%_)))
                      (##structure
                       gx#syntax-quote::t
                       (##unchecked-structure-ref _%id236255%_ '1 '#f '#f)
                       (let ((_%$e236257%_
                              (##unchecked-structure-ref
                               _%id236255%_
                               '2
                               '#f
                               '#f)))
                         (if _%$e236257%_ _%$e236257%_ _%src236247%_))
                       _%ctx236248%_
                       (##unchecked-structure-ref _%id236255%_ '3 '#f '#f)
                       '#f))
                    (##structure
                     gx#syntax-quote::t
                     (##fast-call gx#stx-e _%stx236246%_)
                     (let ((_%$e236261%_
                            (##fast-call gx#stx-source _%stx236246%_)))
                       (if _%$e236261%_ _%$e236261%_ _%src236247%_))
                     _%ctx236248%_
                     (reverse _%marks236249%_)
                     '#f))))
          (##structure
           gx#syntax-quote::t
           _%stx236246%_
           _%src236247%_
           _%ctx236248%_
           (reverse _%marks236249%_)
           '#f))))
  (define gx#core-quote-syntax__0
    (lambda (_%stx236267%_)
      (let* ((_%src236269%_ '#f)
             (_%ctx236271%_ (gx#current-expander-context))
             (_%marks236273%_ (gx#current-expander-marks)))
        (gx#core-quote-syntax__%
         _%stx236267%_
         _%src236269%_
         _%ctx236271%_
         _%marks236273%_))))
  (define gx#core-quote-syntax__1
    (lambda (_%stx236275%_ _%src236276%_)
      (let* ((_%ctx236278%_ (gx#current-expander-context))
             (_%marks236280%_ (gx#current-expander-marks)))
        (gx#core-quote-syntax__%
         _%stx236275%_
         _%src236276%_
         _%ctx236278%_
         _%marks236280%_))))
  (define gx#core-quote-syntax__2
    (lambda (_%stx236282%_ _%src236283%_ _%ctx236284%_)
      (let ((_%marks236286%_ (gx#current-expander-marks)))
        (gx#core-quote-syntax__%
         _%stx236282%_
         _%src236283%_
         _%ctx236284%_
         _%marks236286%_))))
  (define gx#core-quote-syntax
    (lambda (_g240745_
             #!optional
             (_g240746_ '#!missing-argument)
             (_g240747_ '#!missing-argument)
             (_g240748_ '#!missing-argument))
      (cond ((##eq? _g240746_ '#!missing-argument)
             (gx#core-quote-syntax__0 _g240745_))
            ((##eq? _g240747_ '#!missing-argument)
             (gx#core-quote-syntax__1 _g240745_ _g240746_))
            ((##eq? _g240748_ '#!missing-argument)
             (gx#core-quote-syntax__2 _g240745_ _g240746_ _g240747_))
            (else
             (gx#core-quote-syntax__%
              _g240745_
              _g240746_
              _g240747_
              _g240748_)))))
  (define gx#core-cons
    (lambda (_%hd236242%_ _%tl236243%_)
      (cons (gx#core-quote-syntax__0 _%hd236242%_) _%tl236243%_)))
  (define gx#core-list
    (lambda (_%hd236239%_ . _%rest236240%_)
      (cons (gx#core-quote-syntax__0 _%hd236239%_) _%rest236240%_)))
  (define gx#core-cons*
    (lambda (_%hd236236%_ . _%rest236237%_)
      (##apply cons* (gx#core-quote-syntax__0 _%hd236236%_) _%rest236237%_)))
  (define gx#core-resolve-path__%
    (lambda (_%stx-path236205%_ _%rel236206%_)
      (let ((_%path236223%_ (##fast-call gx#stx-e _%stx-path236205%_))
            (_%reldir236224%_
             (let _%lp236208%_ ((_%relsrc236210%_
                                 (let ((_%$e236220%_
                                        (##fast-call
                                         gx#stx-source
                                         _%stx-path236205%_)))
                                   (if _%$e236220%_
                                       _%$e236220%_
                                       _%rel236206%_))))
               (if (##structure-instance-of? _%relsrc236210%_ 'AST::t)
                   (_%lp236208%_
                    (let ((_%$e236213%_
                           (##fast-call gx#stx-source _%relsrc236210%_)))
                      (if _%$e236213%_
                          _%$e236213%_
                          (##fast-call gx#stx-e _%relsrc236210%_))))
                   (if (##fast-call source-location-path? _%relsrc236210%_)
                       (path-directory
                        (##fast-call source-location-path _%relsrc236210%_))
                       (if (string? _%relsrc236210%_)
                           (path-directory _%relsrc236210%_)
                           (if (null? (gx#current-expander-path))
                               (current-directory)
                               (path-directory
                                (car (gx#current-expander-path))))))))))
        (path-expand _%path236223%_ (path-normalize _%reldir236224%_)))))
  (define gx#core-resolve-path__0
    (lambda (_%stx-path236229%_)
      (let ((_%rel236231%_ '#f))
        (gx#core-resolve-path__% _%stx-path236229%_ _%rel236231%_))))
  (define gx#core-resolve-path
    (lambda (_g240749_ #!optional (_g240750_ '#!missing-argument))
      (cond ((##eq? _g240750_ '#!missing-argument)
             (gx#core-resolve-path__0 _g240749_))
            (else (gx#core-resolve-path__% _g240749_ _g240750_)))))
  (define gx#core-deserialize-mark__%
    (lambda (_%repr236161%_ _%ctx236162%_)
      (let* ((_%$%repr236163236170%_ _%repr236161%_)
             (_%$%E236165236174%_
              (lambda ()
                (error '"No clause matching"
                       _%$%repr236163236170%_
                       '([phi . subs]))
                '#!void))
             (_%$%K236166236182%_
              (lambda (_%subs236177%_ _%phi236178%_)
                (let ((_%subst236180%_
                       (if (null? _%subs236177%_)
                           '#f
                           (list->hash-table-eq _%subs236177%_ 'seed: '0))))
                  (##structure
                   gx#expander-mark::t
                   _%subst236180%_
                   _%ctx236162%_
                   _%phi236178%_
                   '#f)))))
        (if (pair? _%$%repr236163236170%_)
            (let ((_%$%hd236167236185%_ (##car _%$%repr236163236170%_))
                  (_%$%tl236168236187%_ (##cdr _%$%repr236163236170%_)))
              (let* ((_%phi236190%_ _%$%hd236167236185%_)
                     (_%subs236192%_ _%$%tl236168236187%_))
                (_%$%K236166236182%_ _%subs236192%_ _%phi236190%_)))
            (_%$%E236165236174%_)))))
  (define gx#core-deserialize-mark__0
    (lambda (_%repr236197%_)
      (let ((_%ctx236199%_ (gx#current-expander-context)))
        (gx#core-deserialize-mark__% _%repr236197%_ _%ctx236199%_))))
  (define gx#core-deserialize-mark
    (lambda (_g240751_ #!optional (_g240752_ '#!missing-argument))
      (cond ((##eq? _g240752_ '#!missing-argument)
             (gx#core-deserialize-mark__0 _g240751_))
            (else (gx#core-deserialize-mark__% _g240751_ _g240752_)))))
  (define gx#syntax-local-rewrap
    (lambda (_%stx236158%_)
      (##fast-call gx#stx-rewrap _%stx236158%_ (gx#current-expander-marks))))
  (define gx#syntax-local-unwrap
    (lambda (_%stx236156%_)
      (##fast-call
       gx#stx-unwrap__%
       _%stx236156%_
       (gx#current-expander-marks))))
  (define gx#syntax-local-introduce
    (lambda (_%stx236126%_)
      (let* ((_%$%g236127236135%_ (gx#current-expander-marks))
             (_%$%else236129236143%_ (lambda () _%stx236126%_))
             (_%$%K236131236148%_
              (lambda (_%hd236146%_)
                (##fast-call gx#stx-apply-mark _%stx236126%_ _%hd236146%_))))
        (if (pair? _%$%g236127236135%_)
            (let* ((_%$%hd236132236151%_ (##car _%$%g236127236135%_))
                   (_%hd236154%_ _%$%hd236132236151%_))
              (_%$%K236131236148%_ _%hd236154%_))
            (_%$%else236129236143%_)))))
  (define gx#syntax-local-temp
    (lambda (_%sym236124%_)
      (gx#syntax-local-introduce
       (##fast-call gx#make-generated-name _%sym236124%_))))
  (define gx#syntax-local-e__%
    (lambda (_%stx236111%_ _%E236112%_)
      (gx#compile-resolved-syntax-e
       _%stx236111%_
       _%E236112%_
       (gx#resolve-identifier__0 _%stx236111%_))))
  (define gx#syntax-local-e__0
    (lambda (_%stx236117%_)
      (let ((_%E236119%_ gx#raise-syntax-ref-error))
        (gx#syntax-local-e__% _%stx236117%_ _%E236119%_))))
  (define gx#syntax-local-e
    (lambda (_g240753_ #!optional (_g240754_ '#!missing-argument))
      (cond ((##eq? _g240754_ '#!missing-argument)
             (gx#syntax-local-e__0 _g240753_))
            (else (gx#syntax-local-e__% _g240753_ _g240754_)))))
  (define gx#compile-resolved-syntax-e
    (lambda (_%stx236106%_ _%E236107%_ _%bind236108%_)
      (if (##structure-direct-instance-of?
           _%bind236108%_
           'gx#syntax-binding::t)
          (##unchecked-structure-ref _%bind236108%_ '5 '#f '#f)
          (_%E236107%_ _%stx236106%_))))
  (define gx#syntax-local-value__%
    (lambda (_%stx236093%_ _%E236094%_)
      (gx#compile-unwrap-expander-value
       (gx#syntax-local-e__% _%stx236093%_ _%E236094%_))))
  (define gx#syntax-local-value__0
    (lambda (_%stx236099%_)
      (let ((_%E236101%_ gx#raise-syntax-ref-error))
        (gx#syntax-local-value__% _%stx236099%_ _%E236101%_))))
  (define gx#syntax-local-value
    (lambda (_g240755_ #!optional (_g240756_ '#!missing-argument))
      (cond ((##eq? _g240756_ '#!missing-argument)
             (gx#syntax-local-value__0 _g240755_))
            (else (gx#syntax-local-value__% _g240755_ _g240756_)))))
  (define gx#compile-unwrap-expander-value
    (lambda (_%e236090%_)
      (if (##structure-instance-of? _%e236090%_ 'gx#expander::t)
          (##unchecked-structure-ref _%e236090%_ '1 '#f '#f)
          _%e236090%_)))
  (define gx#raise-syntax-ref-error
    (lambda (_%stx236088%_)
      (gx#raise-syntax-error
       '#f
       '"Bad syntax; not a syntax binding"
       _%stx236088%_))))
