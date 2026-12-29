(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (not safe))
  (define gx#__module-registry
    (##fast-call
     make-hash-table__%
     '#f
     absent-value
     absent-value
     absent-value
     absent-value
     absent-value
     absent-value
     absent-value))
  (define gx#__module-pkg-cache
    (##fast-call
     make-hash-table__%
     '#f
     absent-value
     absent-value
     absent-value
     absent-value
     absent-value
     absent-value
     absent-value))
  (define gx#module-import::t
    (##fast-call
     make-class-type
     'gx#module-import::t
     'module-import
     (list)
     '(source name phi weak?)
     (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '((print: name))))
     '#f))
  (define gx#module-import?
    (##fast-call __make-class-predicate gx#module-import::t))
  (define gx#make-module-import
    (lambda _%$args249555%_
      (##apply make-instance gx#module-import::t _%$args249555%_)))
  (define gx#module-import-source
    (##fast-call __make-class-slot-accessor gx#module-import::t 'source))
  (define gx#module-import-name
    (##fast-call __make-class-slot-accessor gx#module-import::t 'name))
  (define gx#module-import-phi
    (##fast-call __make-class-slot-accessor gx#module-import::t 'phi))
  (define gx#module-import-weak?
    (##fast-call __make-class-slot-accessor gx#module-import::t 'weak?))
  (define gx#module-import-source-set!
    (##fast-call __make-class-slot-mutator gx#module-import::t 'source))
  (define gx#module-import-name-set!
    (##fast-call __make-class-slot-mutator gx#module-import::t 'name))
  (define gx#module-import-phi-set!
    (##fast-call __make-class-slot-mutator gx#module-import::t 'phi))
  (define gx#module-import-weak?-set!
    (##fast-call __make-class-slot-mutator gx#module-import::t 'weak?))
  (define gx#&module-import-source
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-import::t
     'source))
  (define gx#&module-import-name
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-import::t
     'name))
  (define gx#&module-import-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-import::t
     'phi))
  (define gx#&module-import-weak?
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-import::t
     'weak?))
  (define gx#&module-import-source-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-import::t
     'source))
  (define gx#&module-import-name-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-import::t
     'name))
  (define gx#&module-import-phi-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#module-import::t 'phi))
  (define gx#&module-import-weak?-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-import::t
     'weak?))
  (define gx#module-export::t
    (##fast-call
     make-class-type
     'gx#module-export::t
     'module-export
     (list)
     '(context key phi name weak?)
     (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '((print: name))))
     '#f))
  (define gx#module-export?
    (##fast-call __make-class-predicate gx#module-export::t))
  (define gx#make-module-export
    (lambda _%$args249552%_
      (##apply make-instance gx#module-export::t _%$args249552%_)))
  (define gx#module-export-context
    (##fast-call __make-class-slot-accessor gx#module-export::t 'context))
  (define gx#module-export-key
    (##fast-call __make-class-slot-accessor gx#module-export::t 'key))
  (define gx#module-export-phi
    (##fast-call __make-class-slot-accessor gx#module-export::t 'phi))
  (define gx#module-export-name
    (##fast-call __make-class-slot-accessor gx#module-export::t 'name))
  (define gx#module-export-weak?
    (##fast-call __make-class-slot-accessor gx#module-export::t 'weak?))
  (define gx#module-export-context-set!
    (##fast-call __make-class-slot-mutator gx#module-export::t 'context))
  (define gx#module-export-key-set!
    (##fast-call __make-class-slot-mutator gx#module-export::t 'key))
  (define gx#module-export-phi-set!
    (##fast-call __make-class-slot-mutator gx#module-export::t 'phi))
  (define gx#module-export-name-set!
    (##fast-call __make-class-slot-mutator gx#module-export::t 'name))
  (define gx#module-export-weak?-set!
    (##fast-call __make-class-slot-mutator gx#module-export::t 'weak?))
  (define gx#&module-export-context
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-export::t
     'context))
  (define gx#&module-export-key
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-export::t
     'key))
  (define gx#&module-export-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-export::t
     'phi))
  (define gx#&module-export-name
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-export::t
     'name))
  (define gx#&module-export-weak?
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-export::t
     'weak?))
  (define gx#&module-export-context-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-export::t
     'context))
  (define gx#&module-export-key-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#module-export::t 'key))
  (define gx#&module-export-phi-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#module-export::t 'phi))
  (define gx#&module-export-name-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-export::t
     'name))
  (define gx#&module-export-weak?-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-export::t
     'weak?))
  (define gx#import-set::t
    (##fast-call
     make-class-type
     'gx#import-set::t
     'import-set
     (list)
     '(source phi imports)
     (cons (cons 'struct: '#t)
           (cons (cons 'final: '#t) '((print: source phi))))
     '#f))
  (define gx#import-set? (##fast-call __make-class-predicate gx#import-set::t))
  (define gx#make-import-set
    (lambda _%$args249549%_
      (##apply make-instance gx#import-set::t _%$args249549%_)))
  (define gx#import-set-source
    (##fast-call __make-class-slot-accessor gx#import-set::t 'source))
  (define gx#import-set-phi
    (##fast-call __make-class-slot-accessor gx#import-set::t 'phi))
  (define gx#import-set-imports
    (##fast-call __make-class-slot-accessor gx#import-set::t 'imports))
  (define gx#import-set-source-set!
    (##fast-call __make-class-slot-mutator gx#import-set::t 'source))
  (define gx#import-set-phi-set!
    (##fast-call __make-class-slot-mutator gx#import-set::t 'phi))
  (define gx#import-set-imports-set!
    (##fast-call __make-class-slot-mutator gx#import-set::t 'imports))
  (define gx#&import-set-source
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-set::t
     'source))
  (define gx#&import-set-phi
    (##fast-call __make-class-slot-unchecked-accessor gx#import-set::t 'phi))
  (define gx#&import-set-imports
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-set::t
     'imports))
  (define gx#&import-set-source-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#import-set::t 'source))
  (define gx#&import-set-phi-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#import-set::t 'phi))
  (define gx#&import-set-imports-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#import-set::t
     'imports))
  (define gx#export-set::t
    (##fast-call
     make-class-type
     'gx#export-set::t
     'export-set
     (list)
     '(source phi exports)
     (cons (cons 'struct: '#t)
           (cons (cons 'final: '#t) '((print: source phi))))
     '#f))
  (define gx#export-set? (##fast-call __make-class-predicate gx#export-set::t))
  (define gx#make-export-set
    (lambda _%$args249546%_
      (##apply make-instance gx#export-set::t _%$args249546%_)))
  (define gx#export-set-source
    (##fast-call __make-class-slot-accessor gx#export-set::t 'source))
  (define gx#export-set-phi
    (##fast-call __make-class-slot-accessor gx#export-set::t 'phi))
  (define gx#export-set-exports
    (##fast-call __make-class-slot-accessor gx#export-set::t 'exports))
  (define gx#export-set-source-set!
    (##fast-call __make-class-slot-mutator gx#export-set::t 'source))
  (define gx#export-set-phi-set!
    (##fast-call __make-class-slot-mutator gx#export-set::t 'phi))
  (define gx#export-set-exports-set!
    (##fast-call __make-class-slot-mutator gx#export-set::t 'exports))
  (define gx#&export-set-source
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#export-set::t
     'source))
  (define gx#&export-set-phi
    (##fast-call __make-class-slot-unchecked-accessor gx#export-set::t 'phi))
  (define gx#&export-set-exports
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#export-set::t
     'exports))
  (define gx#&export-set-source-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#export-set::t 'source))
  (define gx#&export-set-phi-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#export-set::t 'phi))
  (define gx#&export-set-exports-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#export-set::t
     'exports))
  (define gx#import-expander::t
    (##fast-call
     make-class-type
     'gx#import-expander::t
     'import-expander
     (list gx#user-expander::t)
     '()
     '()
     ':init!))
  (define gx#import-expander?
    (##fast-call __make-class-predicate gx#import-expander::t))
  (define gx#make-import-expander
    (lambda _%$args249543%_
      (##apply make-instance gx#import-expander::t _%$args249543%_)))
  (define gx#import-expander-e
    (##fast-call __make-class-slot-accessor gx#import-expander::t 'e))
  (define gx#import-expander-context
    (##fast-call __make-class-slot-accessor gx#import-expander::t 'context))
  (define gx#import-expander-phi
    (##fast-call __make-class-slot-accessor gx#import-expander::t 'phi))
  (define gx#import-expander-e-set!
    (##fast-call __make-class-slot-mutator gx#import-expander::t 'e))
  (define gx#import-expander-context-set!
    (##fast-call __make-class-slot-mutator gx#import-expander::t 'context))
  (define gx#import-expander-phi-set!
    (##fast-call __make-class-slot-mutator gx#import-expander::t 'phi))
  (define gx#&import-expander-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-expander::t
     'e))
  (define gx#&import-expander-context
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-expander::t
     'context))
  (define gx#&import-expander-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-expander::t
     'phi))
  (define gx#&import-expander-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#import-expander::t 'e))
  (define gx#&import-expander-context-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#import-expander::t
     'context))
  (define gx#&import-expander-phi-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#import-expander::t
     'phi))
  (define gx#export-expander::t
    (##fast-call
     make-class-type
     'gx#export-expander::t
     'export-expander
     (list gx#user-expander::t)
     '()
     '()
     ':init!))
  (define gx#export-expander?
    (##fast-call __make-class-predicate gx#export-expander::t))
  (define gx#make-export-expander
    (lambda _%$args249540%_
      (##apply make-instance gx#export-expander::t _%$args249540%_)))
  (define gx#export-expander-e
    (##fast-call __make-class-slot-accessor gx#export-expander::t 'e))
  (define gx#export-expander-context
    (##fast-call __make-class-slot-accessor gx#export-expander::t 'context))
  (define gx#export-expander-phi
    (##fast-call __make-class-slot-accessor gx#export-expander::t 'phi))
  (define gx#export-expander-e-set!
    (##fast-call __make-class-slot-mutator gx#export-expander::t 'e))
  (define gx#export-expander-context-set!
    (##fast-call __make-class-slot-mutator gx#export-expander::t 'context))
  (define gx#export-expander-phi-set!
    (##fast-call __make-class-slot-mutator gx#export-expander::t 'phi))
  (define gx#&export-expander-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#export-expander::t
     'e))
  (define gx#&export-expander-context
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#export-expander::t
     'context))
  (define gx#&export-expander-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#export-expander::t
     'phi))
  (define gx#&export-expander-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#export-expander::t 'e))
  (define gx#&export-expander-context-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#export-expander::t
     'context))
  (define gx#&export-expander-phi-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#export-expander::t
     'phi))
  (define gx#import-export-expander::t
    (##fast-call
     make-class-type
     'gx#import-export-expander::t
     'import-export-expander
     (list gx#import-expander::t gx#export-expander::t)
     '()
     '()
     ':init!))
  (define gx#import-export-expander?
    (##fast-call __make-class-predicate gx#import-export-expander::t))
  (define gx#make-import-export-expander
    (lambda _%$args249537%_
      (##apply make-instance gx#import-export-expander::t _%$args249537%_)))
  (define gx#import-export-expander-e
    (##fast-call __make-class-slot-accessor gx#import-export-expander::t 'e))
  (define gx#import-export-expander-context
    (##fast-call
     __make-class-slot-accessor
     gx#import-export-expander::t
     'context))
  (define gx#import-export-expander-phi
    (##fast-call __make-class-slot-accessor gx#import-export-expander::t 'phi))
  (define gx#import-export-expander-e-set!
    (##fast-call __make-class-slot-mutator gx#import-export-expander::t 'e))
  (define gx#import-export-expander-context-set!
    (##fast-call
     __make-class-slot-mutator
     gx#import-export-expander::t
     'context))
  (define gx#import-export-expander-phi-set!
    (##fast-call __make-class-slot-mutator gx#import-export-expander::t 'phi))
  (define gx#&import-export-expander-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-export-expander::t
     'e))
  (define gx#&import-export-expander-context
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-export-expander::t
     'context))
  (define gx#&import-export-expander-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-export-expander::t
     'phi))
  (define gx#&import-export-expander-e-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#import-export-expander::t
     'e))
  (define gx#&import-export-expander-context-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#import-export-expander::t
     'context))
  (define gx#&import-export-expander-phi-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#import-export-expander::t
     'phi))
  (define gx#current-import-expander-phi (make-parameter '#f))
  (define gx#current-export-expander-phi (make-parameter '#f))
  (define gx#current-module-reader-path (make-parameter '#f))
  (define gx#current-module-reader-args (make-parameter '#f))
  (define gx#source-file-settings '(char-encoding: UTF-8 eol-encoding: lf))
  (define gx#call-with-input-source-file
    (lambda (_%path249534%_ _%fun249535%_)
      (call-with-input-file
       (cons 'path: (cons _%path249534%_ gx#source-file-settings))
       _%fun249535%_)))
  (define gx#module-context:::init!
    (lambda (_%self249507%_
             _%id249508%_
             _%super249509%_
             _%ns249510%_
             _%path249511%_)
      (let ((_%self249521%_ _%self249507%_))
        (##unchecked-structure-set! _%self249521%_ _%id249508%_ '1 '#f '#f)
        (##unchecked-structure-set!
         _%self249521%_
         (##fast-call make-symbolic-table__% '#f '0)
         '2
         '#f
         '#f)
        (##unchecked-structure-set! _%self249521%_ _%super249509%_ '3 '#f '#f)
        (##unchecked-structure-set! _%self249521%_ '#f '4 '#f '#f)
        (##unchecked-structure-set! _%self249521%_ '#f '5 '#f '#f)
        (##unchecked-structure-set! _%self249521%_ _%ns249510%_ '6 '#f '#f)
        (##unchecked-structure-set! _%self249521%_ _%path249511%_ '7 '#f '#f)
        (##unchecked-structure-set! _%self249521%_ '() '8 '#f '#f)
        (##unchecked-structure-set! _%self249521%_ '() '9 '#f '#f)
        (##unchecked-structure-set! _%self249521%_ '#f '10 '#f '#f)
        (##unchecked-structure-set! _%self249521%_ '#f '11 '#f '#f)
        (##unchecked-structure-set! _%self249521%_ '() '12 '#f '#f))))
  (##fast-call
   bind-method!__%
   gx#module-context::t
   ':init!
   gx#module-context:::init!
   '#f)
  (define gx#prelude-context:::init!__%
    (lambda (_%self249331%_ _%ctx249332%_ _%root249333%_)
      (let* ((_%self249343%_ _%self249331%_)
             (_%super249361%_
              (let ((_%$e249355%_ _%root249333%_))
                (if _%$e249355%_
                    _%$e249355%_
                    (let ((_%$e249358%_ (##fast-call gx#core-context-root__0)))
                      (if _%$e249358%_
                          _%$e249358%_
                          (let ((__obj249617
                                 (##structure gx#root-context::t '#f '#f)))
                            (let ((__constructor249618
                                   (let ((__initializer249619
                                          (##unchecked-structure-ref
                                           gx#root-context::t
                                           '14
                                           '#f
                                           '#f)))
                                     (if __initializer249619
                                         __initializer249619
                                         (##fast-call
                                          __resolve-class-initializer
                                          gx#root-context::t
                                          __obj249617)))))
                              (if __constructor249618
                                  (__constructor249618 __obj249617)
                                  (error '"missing constructor method implementation"
                                         'class:
                                         gx#root-context::t
                                         'method:
                                         ':init!)))
                            __obj249617)))))))
        (##unchecked-structure-set! _%self249343%_ _%super249361%_ '3 '#f '#f)
        (##unchecked-structure-set! _%self249343%_ '#f '4 '#f '#f)
        (##unchecked-structure-set! _%self249343%_ '#f '5 '#f '#f)
        (if _%ctx249332%_
            (let ((_%id249364%_
                   (##structure-ref
                    _%ctx249332%_
                    '1
                    gx#expander-context::t
                    '#f))
                  (_%path249365%_
                   (##structure-ref _%ctx249332%_ '7 gx#module-context::t '#f))
                  (_%in249366%_
                   (map gx#core-module-export->import
                        (##structure-ref
                         _%ctx249332%_
                         '9
                         gx#module-context::t
                         '#f)))
                  (_%e249367%_
                   (##fast-call
                    make-atomic-promise
                    (lambda () (gx#eval-module _%ctx249332%_)))))
              (##unchecked-structure-set!
               _%self249343%_
               _%id249364%_
               '1
               '#f
               '#f)
              (##unchecked-structure-set!
               _%self249343%_
               (##fast-call make-symbolic-table__% (##length _%in249366%_) '0)
               '2
               '#f
               '#f)
              (##unchecked-structure-set!
               _%self249343%_
               _%path249365%_
               '6
               '#f
               '#f)
              (##unchecked-structure-set!
               _%self249343%_
               _%in249366%_
               '7
               '#f
               '#f)
              (##unchecked-structure-set!
               _%self249343%_
               _%e249367%_
               '8
               '#f
               '#f)
              (for-each
               (lambda (_%$%g249368249370%_)
                 (gx#core-bind-weak-import!__%
                  _%$%g249368249370%_
                  _%self249343%_))
               _%in249366%_))
            (begin
              (##unchecked-structure-set! _%self249343%_ '#f '1 '#f '#f)
              (##unchecked-structure-set!
               _%self249343%_
               (##fast-call make-symbolic-table__% '#f '0)
               '2
               '#f
               '#f)
              (##unchecked-structure-set! _%self249343%_ '#f '6 '#f '#f)
              (##unchecked-structure-set! _%self249343%_ '() '7 '#f '#f)
              (##unchecked-structure-set! _%self249343%_ '#f '8 '#f '#f))))))
  (define gx#prelude-context:::init!__0
    (lambda (_%self249376%_ _%ctx249377%_)
      (let ((_%root249379%_ '#f))
        (gx#prelude-context:::init!__%
         _%self249376%_
         _%ctx249377%_
         _%root249379%_))))
  (define gx#prelude-context:::init!
    (lambda (_g249626_ _g249627_ #!optional (_g249628_ '#!missing-argument))
      (cond ((##eq? _g249628_ '#!missing-argument)
             (gx#prelude-context:::init!__0 _g249626_ _g249627_))
            (else
             (gx#prelude-context:::init!__% _g249626_ _g249627_ _g249628_)))))
  (##fast-call
   bind-method!__%
   gx#prelude-context::t
   ':init!
   gx#prelude-context:::init!
   '#f)
  (define gx#__import-export-expander-init!
    (lambda (_%self249186%_ _%e249187%_)
      (let ((_%self249196%_ _%self249186%_))
        (##unchecked-structure-set! _%self249196%_ _%e249187%_ '1 '#f '#f)
        (##unchecked-structure-set!
         _%self249196%_
         (gx#current-expander-context)
         '2
         '#f
         '#f)
        (##unchecked-structure-set!
         _%self249196%_
         (fx- (gx#current-expander-phi) '1)
         '3
         '#f
         '#f))))
  (define gx#import-export-expander-init!
    (lambda (_%self249164%_ _%e249165%_)
      (let ((_%self249174%_ _%self249164%_))
        (gx#__import-export-expander-init! _%self249174%_ _%e249165%_))))
  (define gx#import-expander:::init! gx#import-export-expander-init!)
  (##fast-call
   bind-method!__%
   gx#import-expander::t
   ':init!
   gx#import-expander:::init!
   '#f)
  (define gx#export-expander:::init! gx#import-export-expander-init!)
  (##fast-call
   bind-method!__%
   gx#export-expander::t
   ':init!
   gx#export-expander:::init!
   '#f)
  (define gx#import-export-expander:::init! gx#import-export-expander-init!)
  (##fast-call
   bind-method!__%
   gx#import-export-expander::t
   ':init!
   gx#import-export-expander:::init!
   '#f)
  (define gx#import-expander::apply-import-expander
    (lambda (_%$%g248790248793%_ _%$%g248791248795%_)
      (##fast-call
       gx#core-apply-user-expander__%
       _%$%g248790248793%_
       _%$%g248791248795%_
       'apply-import-expander)))
  (##fast-call
   bind-method!__%
   gx#import-expander::t
   'apply-import-expander
   gx#import-expander::apply-import-expander
   '#f)
  (define gx#export-expander::apply-export-expander
    (lambda (_%$%g248661248664%_ _%$%g248662248666%_)
      (##fast-call
       gx#core-apply-user-expander__%
       _%$%g248661248664%_
       _%$%g248662248666%_
       'apply-export-expander)))
  (##fast-call
   bind-method!__%
   gx#export-expander::t
   'apply-export-expander
   gx#export-expander::apply-export-expander
   '#f)
  (define gx#module-source-path
    (lambda (_%ctx248532%_)
      (let* ((_%path248534%_
              (##structure-ref _%ctx248532%_ '7 gx#module-context::t '#f))
             (_%path248536%_
              (if (pair? _%path248534%_)
                  (##last _%path248534%_)
                  _%path248534%_)))
        (if (string? _%path248536%_) _%path248536%_ '#f))))
  (define gx#import-module__%
    (lambda (_%path248508%_ _%reload?248509%_ _%eval?248510%_)
      (let ((_%ctx248512%_
             ((gx#current-expander-module-import)
              _%path248508%_
              _%reload?248509%_)))
        (if (and _%ctx248512%_ _%eval?248510%_)
            (gx#eval-module _%ctx248512%_)
            '#!void)
        _%ctx248512%_)))
  (define gx#import-module__0
    (lambda (_%path248517%_)
      (let* ((_%reload?248519%_ '#f) (_%eval?248521%_ '#f))
        (gx#import-module__%
         _%path248517%_
         _%reload?248519%_
         _%eval?248521%_))))
  (define gx#import-module__1
    (lambda (_%path248523%_ _%reload?248524%_)
      (let ((_%eval?248526%_ '#f))
        (gx#import-module__%
         _%path248523%_
         _%reload?248524%_
         _%eval?248526%_))))
  (define gx#import-module
    (lambda (_g249629_
             #!optional
             (_g249630_ '#!missing-argument)
             (_g249631_ '#!missing-argument))
      (cond ((##eq? _g249630_ '#!missing-argument)
             (gx#import-module__0 _g249629_))
            ((##eq? _g249631_ '#!missing-argument)
             (gx#import-module__1 _g249629_ _g249630_))
            (else (gx#import-module__% _g249629_ _g249630_ _g249631_)))))
  (define gx#eval-module
    (lambda (_%mod248505%_) ((gx#current-expander-module-eval) _%mod248505%_)))
  (define gx#core-eval-module
    (lambda (_%obj248484%_)
      (letrec ((_%force-e248486%_
                (lambda (_%getf248500%_ _%e248501%_)
                  (##fast-call
                   call-with-parameters__1
                   (lambda ()
                     (##fast-call
                      call-with-parameters__1
                      (lambda () (force (_%getf248500%_ _%e248501%_)))
                      gx#current-expander-phi
                      '0))
                   gx#current-expander-context
                   _%e248501%_))))
        (let _%recur248488%_ ((_%e248490%_ _%obj248484%_))
          (if (##structure-instance-of? _%e248490%_ 'gx#module-context::t)
              (let ()
                (let ((_%$e248493%_ (gx#core-context-prelude__% _%e248490%_)))
                  (if _%$e248493%_ (_%recur248488%_ _%$e248493%_) '#!void))
                (_%force-e248486%_ gx#module-context-e _%e248490%_))
              (if (##structure-instance-of? _%e248490%_ 'gx#prelude-context::t)
                  (_%force-e248486%_ gx#prelude-context-e _%e248490%_)
                  (if (##fast-call gx#stx-string? _%e248490%_)
                      (_%recur248488%_
                       (gx#import-module__0
                        (gx#core-resolve-module-path__0 _%e248490%_)))
                      (if (gx#core-library-module-path? _%e248490%_)
                          (_%recur248488%_
                           (gx#import-module__0
                            (gx#core-resolve-library-module-path__0
                             _%e248490%_)))
                          (error '"cannot eval module" _%obj248484%_)))))))))
  (define gx#core-context-prelude__%
    (lambda (_%ctx248464%_)
      (let _%lp248466%_ ((_%e248468%_ _%ctx248464%_))
        (if (or (##structure-instance-of? _%e248468%_ 'gx#module-context::t)
                (##structure-instance-of? _%e248468%_ 'gx#local-context::t))
            (_%lp248466%_ (##unchecked-structure-ref _%e248468%_ '3 '#f '#f))
            (if (##structure-instance-of? _%e248468%_ 'gx#prelude-context::t)
                _%e248468%_
                '#f)))))
  (define gx#core-context-prelude__0
    (lambda ()
      (let ((_%ctx248480%_ (gx#current-expander-context)))
        (gx#core-context-prelude__% _%ctx248480%_))))
  (define gx#core-context-prelude
    (lambda (#!optional (_g249632_ '#!missing-argument))
      (cond ((##eq? _g249632_ '#!missing-argument)
             (gx#core-context-prelude__0))
            (else (gx#core-context-prelude__% _g249632_)))))
  (define gx#make-import-visitor
    (lambda ()
      (letrec* ((_%seen248445%_ '())
                (_%phase-table248448%_
                 (lambda (_%phi248455%_)
                   (let ((_%$e248457%_ (assq _%phi248455%_ _%seen248445%_)))
                     (if _%$e248457%_
                         (##cdr _%$e248457%_)
                         (let ((_%ht248461%_ (make-hash-table-eq)))
                           (set! _%seen248445%_
                                 (cons (cons _%phi248455%_ _%ht248461%_)
                                       _%seen248445%_))
                           _%ht248461%_))))))
        (lambda (_%ctx248450%_ _%phi248451%_)
          (let ((_%ht248453%_ (_%phase-table248448%_ _%phi248451%_)))
            (if (##fast-call hash-get _%ht248453%_ _%ctx248450%_)
                '#f
                (begin
                  (##fast-call hash-put! _%ht248453%_ _%ctx248450%_ '#t)
                  '#t)))))))
  (define gx#fold-runtime-imports
    (lambda (_%proc248371%_ _%init248372%_ _%source248373%_)
      (letrec* ((_%first-visit?248375%_ (gx#make-import-visitor))
                (_%walk248378%_
                 (lambda (_%imports248385%_
                          _%phi248386%_
                          _%backwards?248387%_
                          _%r248388%_)
                   (let _%lp248390%_ ((_%rest248392%_ _%imports248385%_)
                                      (_%r248393%_ _%r248388%_))
                     (let* ((_%$%rest248394248402%_ _%rest248392%_)
                            (_%$%else248396248410%_ (lambda () _%r248393%_))
                            (_%$%K248398248432%_
                             (lambda (_%rest248413%_ _%in248414%_)
                               (if (##structure-direct-instance-of?
                                    _%in248414%_
                                    'gx#module-import::t)
                                   (if (##fxzero?
                                        (fx+ _%phi248386%_
                                             (##unchecked-structure-ref
                                              _%in248414%_
                                              '3
                                              '#f
                                              '#f)))
                                       (_%lp248390%_
                                        _%rest248413%_
                                        (_%proc248371%_
                                         (##direct-structure-ref
                                          (##unchecked-structure-ref
                                           _%in248414%_
                                           '1
                                           '#f
                                           '#f)
                                          '1
                                          gx#module-export::t
                                          '#f)
                                         _%r248393%_))
                                       (_%lp248390%_
                                        _%rest248413%_
                                        _%r248393%_))
                                   (if (##structure-direct-instance-of?
                                        _%in248414%_
                                        'gx#import-set::t)
                                       (let ((_%ctx248418%_
                                              (##unchecked-structure-ref
                                               _%in248414%_
                                               '1
                                               '#f
                                               '#f))
                                             (_%iphi248419%_
                                              (fx+ _%phi248386%_
                                                   (##unchecked-structure-ref
                                                    _%in248414%_
                                                    '2
                                                    '#f
                                                    '#f))))
                                         (if (##fxzero? _%iphi248419%_)
                                             (_%lp248390%_
                                              _%rest248413%_
                                              (_%proc248371%_
                                               _%ctx248418%_
                                               _%r248393%_))
                                             (if (and (##fxpositive?
                                                       _%iphi248419%_)
                                                      (_%first-visit?248375%_
                                                       _%ctx248418%_
                                                       _%iphi248419%_))
                                                 (let ((_%nested248423%_
                                                        (##structure-ref
                                                         _%ctx248418%_
                                                         '8
                                                         gx#module-context::t
                                                         '#f)))
                                                   (_%lp248390%_
                                                    _%rest248413%_
                                                    (_%walk248378%_
                                                     (if _%backwards?248387%_
                                                         (reverse _%nested248423%_)
                                                         _%nested248423%_)
                                                     _%iphi248419%_
                                                     (not _%backwards?248387%_)
                                                     _%r248393%_)))
                                                 (_%lp248390%_
                                                  _%rest248413%_
                                                  _%r248393%_))))
                                       (if (or (##structure-instance-of?
                                                _%in248414%_
                                                'gx#module-context::t)
                                               (##structure-instance-of?
                                                _%in248414%_
                                                'gx#prelude-context::t))
                                           (_%lp248390%_
                                            _%rest248413%_
                                            (if (fxzero? _%phi248386%_)
                                                (_%proc248371%_
                                                 _%in248414%_
                                                 _%r248393%_)
                                                _%r248393%_))
                                           (if (##structure-direct-instance-of?
                                                _%in248414%_
                                                'gx#module-export::t)
                                               (_%lp248390%_
                                                _%rest248413%_
                                                (if (fxzero? _%phi248386%_)
                                                    (_%proc248371%_
                                                     (##unchecked-structure-ref
                                                      _%in248414%_
                                                      '1
                                                      '#f
                                                      '#f)
                                                     _%r248393%_)
                                                    _%r248393%_))
                                               (error '"Unexpected module import"
                                                      _%in248414%_))))))))
                       (if (pair? _%$%rest248394248402%_)
                           (let ((_%$%hd248399248435%_
                                  (##car _%$%rest248394248402%_))
                                 (_%$%tl248400248437%_
                                  (##cdr _%$%rest248394248402%_)))
                             (let* ((_%in248440%_ _%$%hd248399248435%_)
                                    (_%rest248442%_ _%$%tl248400248437%_))
                               (_%$%K248398248432%_
                                _%rest248442%_
                                _%in248440%_)))
                           (_%$%else248396248410%_)))))))
        (if (##structure-instance-of? _%source248373%_ 'gx#prelude-context::t)
            (_%walk248378%_
             (##unchecked-structure-ref _%source248373%_ '7 '#f '#f)
             '0
             '#f
             _%init248372%_)
            (if (##structure-instance-of?
                 _%source248373%_
                 'gx#module-context::t)
                (let ((_%prelude248382%_
                       (gx#core-context-prelude__% _%source248373%_)))
                  (_%walk248378%_
                   (##unchecked-structure-ref _%source248373%_ '8 '#f '#f)
                   '0
                   '#f
                   (if _%prelude248382%_
                       (_%proc248371%_ _%prelude248382%_ _%init248372%_)
                       _%init248372%_)))
                (_%walk248378%_ _%source248373%_ '0 '#f _%init248372%_))))))
  (define gx#core-runtime-module-deps
    (lambda (_%ctx248357%_)
      (letrec* ((_%seen248359%_ (make-hash-table-eq))
                (_%visit248362%_
                 (lambda (_%dep248364%_ _%deps248365%_)
                   (let ((_%id248367%_
                          (##structure-ref
                           _%dep248364%_
                           '1
                           gx#expander-context::t
                           '#f)))
                     (if (##fast-call hash-get _%seen248359%_ _%id248367%_)
                         _%deps248365%_
                         (let ((_%deps248369%_
                                (gx#fold-runtime-imports
                                 _%visit248362%_
                                 _%deps248365%_
                                 _%dep248364%_)))
                           (if (and (##structure-instance-of?
                                     _%dep248364%_
                                     'gx#prelude-context::t)
                                    (##fast-call
                                     hash-get
                                     _%seen248359%_
                                     _%id248367%_))
                               _%deps248369%_
                               (begin
                                 (##fast-call
                                  hash-put!
                                  _%seen248359%_
                                  _%id248367%_
                                  _%dep248364%_)
                                 (cons _%dep248364%_ _%deps248369%_)))))))))
        (reverse (filter gx#expander-context-id
                         (gx#fold-runtime-imports
                          _%visit248362%_
                          '()
                          _%ctx248357%_))))))
  (define gx#runtime-dependency-index
    (lambda (_%ctx248331%_)
      (letrec* ((_%distances248333%_ (make-hash-table-eq))
                (_%roots248336%_
                 (lambda (_%ctx248353%_)
                   (##fast-call hash-put! _%distances248333%_ _%ctx248353%_ '0)
                   (let ((_%parent248355%_
                          (##structure-ref
                           _%ctx248353%_
                           '3
                           gx#phi-context::t
                           '#f)))
                     (if (##structure-instance-of?
                          _%parent248355%_
                          'gx#module-context::t)
                         (cons _%ctx248353%_
                               (_%roots248336%_ _%parent248355%_))
                         (cons _%ctx248353%_ '()))))))
        (let _%loop248338%_ ((_%level248340%_ (_%roots248336%_ _%ctx248331%_))
                             (_%depth248341%_ '1))
          (letrec ((_%enqueue248343%_
                    (lambda (_%dep248350%_ _%next248351%_)
                      (if (##fast-call
                           hash-get
                           _%distances248333%_
                           _%dep248350%_)
                          _%next248351%_
                          (begin
                            (##fast-call
                             hash-put!
                             _%distances248333%_
                             _%dep248350%_
                             _%depth248341%_)
                            (cons _%dep248350%_ _%next248351%_))))))
            (let ((_%next248348%_
                   (##fast-call
                    foldl__0
                    (lambda (_%ctx248345%_ _%next248346%_)
                      (gx#fold-runtime-imports
                       _%enqueue248343%_
                       _%next248346%_
                       _%ctx248345%_))
                    '()
                    _%level248340%_)))
              (if (null? _%next248348%_)
                  _%distances248333%_
                  (_%loop248338%_
                   _%next248348%_
                   (fx+ _%depth248341%_ '1)))))))))
  (define gx#last-runtime-deps (make-parameter '#f))
  (define gx#core-runtime-module-distance
    (lambda (_%ctx248319%_ _%provider248320%_)
      (let* ((_%imports248322%_
              (##structure-ref _%ctx248319%_ '8 gx#module-context::t '#f))
             (_%last248324%_ (gx#last-runtime-deps))
             (_%deps248328%_
              (if (and _%last248324%_
                       (eq? _%ctx248319%_ (car _%last248324%_))
                       (eq? _%imports248322%_ (cadr _%last248324%_)))
                  (cddr _%last248324%_)
                  (let ((_%ht248326%_
                         (if (gx#core-context-prelude__% _%ctx248319%_)
                             (gx#runtime-dependency-index _%ctx248319%_)
                             '#f)))
                    (gx#last-runtime-deps
                     (cons _%ctx248319%_
                           (cons _%imports248322%_ _%ht248326%_)))
                    _%ht248326%_))))
        (if _%deps248328%_
            (##fast-call hash-get _%deps248328%_ _%provider248320%_)
            '1))))
  (define gx#core-runtime-module-dependency?
    (lambda (_%ctx248316%_ _%provider248317%_)
      (if (gx#core-runtime-module-distance _%ctx248316%_ _%provider248317%_)
          '#t
          '#f)))
  (define gx#__module-prelude-registry (make-hash-table-eq))
  (define gx#core-module->prelude-context
    (lambda (_%ctx248304%_)
      (let ((_%$e248306%_
             (##fast-call
              hash-get
              gx#__module-prelude-registry
              _%ctx248304%_)))
        (if _%$e248306%_
            _%$e248306%_
            (let ((_%pre248310%_
                   (let ((__obj249620
                          (##structure
                           gx#prelude-context::t
                           '#f
                           '#f
                           '#f
                           '#f
                           '#f
                           '#f
                           '#f
                           '#f)))
                     (gx#prelude-context:::init!__0 __obj249620 _%ctx248304%_)
                     __obj249620)))
              (##fast-call
               hash-put!
               gx#__module-prelude-registry
               _%ctx248304%_
               _%pre248310%_)
              _%pre248310%_)))))
  (define gx#core-import-module__%
    (lambda (_%rpath248136%_ _%reload?248137%_)
      (letrec ((_%import-source248139%_
                (lambda (_%path248227%_)
                  (if (member _%path248227%_ (gx#current-expander-path))
                      (gx#raise-syntax-error
                       '#f
                       '"Cyclic expansion"
                       (append (member _%path248227%_
                                       (reverse (gx#current-expander-path)))
                               (cons _%path248227%_ '())))
                      '#!void)
                  (##fast-call
                   call-with-parameters__1
                   (lambda ()
                     (##fast-call
                      call-with-parameters__1
                      (lambda ()
                        (##fast-call
                         call-with-parameters__1
                         (lambda ()
                           (##fast-call
                            call-with-parameters__1
                            (lambda ()
                              (##fast-call
                               call-with-parameters__1
                               (lambda ()
                                 (##fast-call
                                  call-with-parameters__1
                                  (lambda ()
                                    (let ((_g249633_
                                           (gx#core-read-module
                                            _%path248227%_)))
                                      (begin
                                        (let ((_g249634_
                                               (if (##values? _g249633_)
                                                   (##values-length _g249633_)
                                                   1)))
                                          (if (not (##fx= _g249634_ 4))
                                              (error "Context expects 4 values"
                                                     _g249634_)))
                                        (let ((_%pre248235%_
                                               (##values-ref _g249633_ 0))
                                              (_%id248236%_
                                               (##values-ref _g249633_ 1))
                                              (_%ns248237%_
                                               (##values-ref _g249633_ 2))
                                              (_%body248238%_
                                               (##values-ref _g249633_ 3)))
                                          (let* ((_%prelude248248%_
                                                  (if (##structure-instance-of?
                                                       _%pre248235%_
                                                       'gx#prelude-context::t)
                                                      _%pre248235%_
                                                      (if (##structure-instance-of?
                                                           _%pre248235%_
                                                           'gx#module-context::t)
                                                          (gx#core-module->prelude-context
                                                           _%pre248235%_)
                                                          (if (string? _%pre248235%_)
                                                              (gx#core-module->prelude-context
                                                               (gx#core-import-module__0
                                                                _%pre248235%_))
                                                              (if _%pre248235%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (error '"cannot import module; unknown prelude"
                                 _%rpath248136%_
                                 _%pre248235%_)
                          (let ((_%$e248244%_
                                 (gx#current-expander-module-prelude)))
                            (if _%$e248244%_
                                _%$e248244%_
                                (let ((__obj249621
                                       (##structure
                                        gx#prelude-context::t
                                        '#f
                                        '#f
                                        '#f
                                        '#f
                                        '#f
                                        '#f
                                        '#f
                                        '#f)))
                                  (gx#prelude-context:::init!__0
                                   __obj249621
                                   '#f)
                                  __obj249621))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%body248262%_
                                                  (if (and (string? _%pre248235%_)
                                                           (not (equal? (path-extension
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%path248227%_)
                                '".ssi")))
              (let ((_%$e248250%_
                     (gx#core-prelude-readtable _%prelude248248%_)))
                (if _%$e248250%_
                    (let ((_%rt248253%_ _%$e248250%_))
                      (##fast-call
                       call-with-parameters__1
                       (lambda ()
                         (let ((_g249635_
                                (gx#core-read-module/sexp _%path248227%_)))
                           (begin
                             #!void
                             (let ((_%pre248256%_ (##values-ref _g249635_ 0))
                                   (_%id248257%_ (##values-ref _g249635_ 1))
                                   (_%ns248258%_ (##values-ref _g249635_ 2))
                                   (_%forms248259%_
                                    (##values-ref _g249635_ 3)))
                               _%forms248259%_))))
                       current-readtable
                       _%rt248253%_))
                    _%body248238%_))
              _%body248238%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%ctx248264%_
                                                  (let ((__obj249622
                                                         (##structure
                                                          gx#module-context::t
                                                          '#f
                                                          '#f
                                                          '#f
                                                          '#f
                                                          '#f
                                                          '#f
                                                          '#f
                                                          '#f
                                                          '#f
                                                          '#f
                                                          '#f
                                                          '#f)))
                                                    (gx#module-context:::init!
                                                     __obj249622
                                                     _%id248236%_
                                                     _%prelude248248%_
                                                     _%ns248237%_
                                                     _%path248227%_)
                                                    __obj249622))
                                                 (_%body248279%_
                                                  (gx#core-expand-module-begin__%
                                                   _%body248262%_
                                                   _%ctx248264%_
                                                   (gx#current-expander-postpone-bodies?))))
                                            (letrec ((_%quote-body248282%_
                                                      (lambda (_%body248292%_)
                                                        (##fast-call
                                                         gx#core-quote-syntax__%
                                                         (##fast-call
                                                          gx#core-cons
                                                          '%#begin
                                                          _%body248292%_)
                                                         _%path248227%_
                                                         _%ctx248264%_
                                                         '()))))
                                              (if (procedure? _%body248279%_)
                                                  (begin
                                                    (##unchecked-structure-set!
                                                     _%ctx248264%_
                                                     (##fast-call
                                                      make-atomic-promise
                                                      (lambda ()
                                                        (let ((_%$r248285%_
                                                               (##fast-call
                                                                gx#eval-syntax*
                                                                (gx#core-finish-module-body!
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%ctx248264%_))))
                  (##unchecked-structure-set! _%ctx248264%_ '#f '11 '#f '#f)
                  _%$r248285%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '10
                                                     '#f
                                                     '#f)
                                                    (##unchecked-structure-set!
                                                     _%ctx248264%_
                                                     (##fast-call
                                                      make-atomic-promise
                                                      (lambda ()
                                                        (_%quote-body248282%_
                                                         (_%body248279%_))))
                                                     '11
                                                     '#f
                                                     '#f))
                                                  (let ((_%body248289%_
                                                         (_%quote-body248282%_
                                                          _%body248279%_)))
                                                    (##unchecked-structure-set!
                                                     _%ctx248264%_
                                                     (##fast-call
                                                      make-atomic-promise
                                                      (lambda ()
                                                        (##fast-call
                                                         gx#eval-syntax*
                                                         _%body248289%_)))
                                                     '10
                                                     '#f
                                                     '#f)
                                                    (##unchecked-structure-set!
                                                     _%ctx248264%_
                                                     _%body248289%_
                                                     '11
                                                     '#f
                                                     '#f)))
                                              (##fast-call
                                               hash-put!
                                               gx#__module-registry
                                               _%path248227%_
                                               _%ctx248264%_)
                                              (##fast-call
                                               hash-put!
                                               gx#__module-registry
                                               _%id248236%_
                                               _%ctx248264%_)
                                              _%ctx248264%_))))))
                                  gx#current-export-expander-phi
                                  '#f))
                               gx#current-import-expander-phi
                               '#f))
                            gx#current-expander-path
                            (cons _%path248227%_ (gx#current-expander-path))))
                         gx#current-expander-phi
                         '0))
                      gx#current-expander-marks
                      '()))
                   gx#current-expander-context
                   (##fast-call gx#core-context-root__0))))
               (_%import-submodule248140%_
                (lambda (_%rpath248156%_)
                  (let* ((_%$%rpath248157248164%_ _%rpath248156%_)
                         (_%$%E248159248167%_
                          (lambda ()
                            (error '"No clause matching"
                                   _%$%rpath248157248164%_
                                   '([origin . refs]))
                            '#!void))
                         (_%$%K248160248215%_
                          (lambda (_%refs248170%_ _%origin248171%_)
                            (let ((_%ctx248173%_
                                   (if _%origin248171%_
                                       (gx#core-import-module__%
                                        _%origin248171%_
                                        _%reload?248137%_)
                                       (gx#current-expander-context))))
                              (let _%lp248175%_ ((_%rest248177%_
                                                  _%refs248170%_)
                                                 (_%ctx248178%_ _%ctx248173%_))
                                (let* ((_%$%rest248179248187%_ _%rest248177%_)
                                       (_%$%else248181248195%_
                                        (lambda () _%ctx248178%_))
                                       (_%$%K248183248203%_
                                        (lambda (_%rest248198%_ _%id248199%_)
                                          (let ((_%bind248201%_
                                                 (##fast-call
                                                  gx#resolve-identifier__%
                                                  _%id248199%_
                                                  '0
                                                  _%ctx248178%_)))
                                            (if (and (##structure-direct-instance-of?
                                                      _%bind248201%_
                                                      'gx#syntax-binding::t)
                                                     (##structure-instance-of?
                                                      (##unchecked-structure-ref
                                                       _%bind248201%_
                                                       '5
                                                       '#f
                                                       '#f)
                                                      'gx#module-context::t))
                                                (_%lp248175%_
                                                 _%rest248198%_
                                                 (##unchecked-structure-ref
                                                  _%bind248201%_
                                                  '5
                                                  '#f
                                                  '#f))
                                                (error '"cannot import submodule; not bound as a module"
                                                       _%rpath248156%_
                                                       _%id248199%_
                                                       _%bind248201%_))))))
                                  (if (pair? _%$%rest248179248187%_)
                                      (let ((_%$%hd248184248206%_
                                             (##car _%$%rest248179248187%_))
                                            (_%$%tl248185248208%_
                                             (##cdr _%$%rest248179248187%_)))
                                        (let* ((_%id248211%_
                                                _%$%hd248184248206%_)
                                               (_%rest248213%_
                                                _%$%tl248185248208%_))
                                          (_%$%K248183248203%_
                                           _%rest248213%_
                                           _%id248211%_)))
                                      (_%$%else248181248195%_))))))))
                    (if (pair? _%$%rpath248157248164%_)
                        (let ((_%$%hd248161248218%_
                               (##car _%$%rpath248157248164%_))
                              (_%$%tl248162248220%_
                               (##cdr _%$%rpath248157248164%_)))
                          (let* ((_%origin248223%_ _%$%hd248161248218%_)
                                 (_%refs248225%_ _%$%tl248162248220%_))
                            (_%$%K248160248215%_
                             _%refs248225%_
                             _%origin248223%_)))
                        (_%$%E248159248167%_))))))
        (let ((_%$e248142%_
               (if _%reload?248137%_
                   '#f
                   (##fast-call
                    hash-get
                    gx#__module-registry
                    _%rpath248136%_))))
          (if _%$e248142%_
              _%$e248142%_
              (if (list? _%rpath248136%_)
                  (_%import-submodule248140%_ _%rpath248136%_)
                  (if (gx#core-library-module-path? _%rpath248136%_)
                      (let ((_%ctx248147%_
                             (gx#core-import-module__%
                              (gx#core-resolve-library-module-path__0
                               _%rpath248136%_)
                              _%reload?248137%_)))
                        (##fast-call
                         hash-put!
                         gx#__module-registry
                         _%rpath248136%_
                         _%ctx248147%_)
                        _%ctx248147%_)
                      (let* ((_%npath248150%_ (path-normalize _%rpath248136%_))
                             (_%$e248152%_
                              (if _%reload?248137%_
                                  '#f
                                  (##fast-call
                                   hash-get
                                   gx#__module-registry
                                   _%npath248150%_))))
                        (if _%$e248152%_
                            _%$e248152%_
                            (_%import-source248139%_ _%npath248150%_))))))))))
  (define gx#core-import-module__0
    (lambda (_%rpath248297%_)
      (let ((_%reload?248299%_ '#f))
        (gx#core-import-module__% _%rpath248297%_ _%reload?248299%_))))
  (define gx#core-import-module
    (lambda (_g249636_ #!optional (_g249637_ '#!missing-argument))
      (cond ((##eq? _g249637_ '#!missing-argument)
             (gx#core-import-module__0 _g249636_))
            (else (gx#core-import-module__% _g249636_ _g249637_)))))
  (define gx#core-prelude-readtable
    (lambda (_%prelude248126%_)
      (let ((_%$%binding248127248129%_
             (##fast-call
              gx#resolve-identifier__%
              'lang-readtable
              '1
              _%prelude248126%_)))
        (if _%$%binding248127248129%_
            (let* ((_%binding248131%_ _%$%binding248127248129%_)
                   (_%make-rt248133%_
                    (##fast-call
                     gx#eval-syntax__0
                     (##structure-ref
                      _%binding248131%_
                      '1
                      gx#binding::t
                      '#f))))
              (if (procedure? _%make-rt248133%_)
                  '#!void
                  (error '"expected procedure" _%make-rt248133%_))
              (_%make-rt248133%_))
            '#f))))
  (define gx#core-read-module
    (lambda (_%path248109%_)
      (##fast-call
       with-catch
       (lambda (_%exn248111%_)
         (if (##fast-call datum-parsing-exception? _%exn248111%_)
             (let ((_%pos248113%_
                    (##fast-call
                     datum-parsing-exception-filepos
                     _%exn248111%_)))
               (if (= _%pos248113%_ '0)
                   (gx#core-read-module/lang _%path248109%_)
                   (gx#raise-syntax-error
                    'read-module
                    '"error reading module"
                    _%path248109%_
                    (##fast-call
                     call-with-parameters__1
                     (lambda ()
                       (call-with-output-string
                        '""
                        (lambda (_%$%g248115248117%_)
                          (##fast-call
                           display-exception__%
                           _%exn248111%_
                           _%$%g248115248117%_))))
                     dump-stack-trace?
                     '#f)
                    (cons 'line:
                          (cons (##filepos-line _%pos248113%_)
                                (cons 'col:
                                      (cons (##filepos-col _%pos248113%_)
                                            '())))))))
             (gx#raise-syntax-error
              'read-module
              '"error reading module"
              _%path248109%_
              (##fast-call
               call-with-parameters__1
               (lambda ()
                 (call-with-output-string
                  '""
                  (lambda (_%$%g248120248122%_)
                    (##fast-call
                     display-exception__%
                     _%exn248111%_
                     _%$%g248120248122%_))))
               dump-stack-trace?
               '#f))))
       (lambda () (gx#core-read-module/sexp _%path248109%_)))))
  (define gx#core-read-module/sexp
    (lambda (_%path247961%_)
      (let _%lp247963%_ ((_%body247965%_
                          (##fast-call read-syntax-from-file _%path247961%_))
                         (_%pre247966%_ '#f)
                         (_%ns247967%_ '#f)
                         (_%pkg247968%_ '#f))
        (let* ((_%$%e247969247993%_ _%body247965%_)
               (_%$%E247985248019%_
                (lambda ()
                  (let ((_g249638_
                         (if _%pkg247968%_
                             (values _%pre247966%_ _%ns247967%_ _%pkg247968%_)
                             (gx#core-read-module-package
                              _%path247961%_
                              _%pre247966%_
                              _%ns247967%_))))
                    (begin
                      #!void
                      (let ((_%pre247997%_ (##values-ref _g249638_ 0))
                            (_%ns247998%_ (##values-ref _g249638_ 1))
                            (_%pkg247999%_ (##values-ref _g249638_ 2)))
                        (let* ((_%prelude248005%_
                                (if (gx#core-bound-module-prelude?
                                     _%pre247997%_)
                                    (##fast-call
                                     gx#syntax-local-e__0
                                     _%pre247997%_)
                                    (if (gx#core-library-module-path?
                                         _%pre247997%_)
                                        (gx#core-resolve-library-module-path__0
                                         _%pre247997%_)
                                        (if (##fast-call
                                             gx#stx-string?
                                             _%pre247997%_)
                                            (gx#core-resolve-module-path__%
                                             _%pre247997%_
                                             _%path247961%_)
                                            (##fast-call
                                             gx#stx-e
                                             _%pre247997%_)))))
                               (_%path-id248007%_
                                (gx#core-module-path->namespace
                                 _%path247961%_))
                               (_%pkg-id248009%_
                                (if _%pkg247999%_
                                    (string-append
                                     _%pkg247999%_
                                     '"/"
                                     _%path-id248007%_)
                                    _%path-id248007%_))
                               (_%module-id248011%_
                                (##string->symbol _%pkg-id248009%_))
                               (_%module-ns248016%_
                                (if (eq? _%ns247998%_ '#!void)
                                    '#f
                                    (let ((_%$e248013%_ _%ns247998%_))
                                      (if _%$e248013%_
                                          _%$e248013%_
                                          _%pkg-id248009%_)))))
                          (values _%prelude248005%_
                                  _%module-id248011%_
                                  _%module-ns248016%_
                                  _%body247965%_)))))))
               (_%$%E247978248051%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e247969247993%_)
                      (let ((_%$%e247986248023%_
                             (##fast-call gx#syntax-e _%$%e247969247993%_)))
                        (let ((_%$%hd247987248026%_
                               (##car _%$%e247986248023%_))
                              (_%$%tl247988248028%_
                               (##cdr _%$%e247986248023%_)))
                          (if (eq? (##fast-call gx#stx-e _%$%hd247987248026%_)
                                   'package:)
                              (if (##fast-call
                                   gx#stx-pair?
                                   _%$%tl247988248028%_)
                                  (let ((_%$%e247989248031%_
                                         (##fast-call
                                          gx#syntax-e
                                          _%$%tl247988248028%_)))
                                    (let ((_%$%hd247990248034%_
                                           (##car _%$%e247989248031%_))
                                          (_%$%tl247991248036%_
                                           (##cdr _%$%e247989248031%_)))
                                      (let* ((_%pkg248039%_
                                              _%$%hd247990248034%_)
                                             (_%rest248041%_
                                              _%$%tl247991248036%_)
                                             (_%pkg248049%_
                                              (if (##fast-call
                                                   gx#identifier?
                                                   _%pkg248039%_)
                                                  (symbol->string
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%pkg248039%_))
                                                  (if (or (##fast-call
                                                           gx#stx-string?
                                                           _%pkg248039%_)
                                                          (##fast-call
                                                           gx#stx-false?
                                                           _%pkg248039%_))
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%pkg248039%_)
                                                      (gx#raise-syntax-error
                                                       'import
                                                       '"Bad syntax; Illegal package name"
                                                       _%pkg248039%_)))))
                                        (_%lp247963%_
                                         _%rest248041%_
                                         _%pre247966%_
                                         _%ns247967%_
                                         _%pkg248049%_))))
                                  (_%$%E247985248019%_))
                              (_%$%E247985248019%_))))
                      (_%$%E247985248019%_))))
               (_%$%E247971248081%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e247969247993%_)
                      (let ((_%$%e247979248055%_
                             (##fast-call gx#syntax-e _%$%e247969247993%_)))
                        (let ((_%$%hd247980248058%_
                               (##car _%$%e247979248055%_))
                              (_%$%tl247981248060%_
                               (##cdr _%$%e247979248055%_)))
                          (if (eq? (##fast-call gx#stx-e _%$%hd247980248058%_)
                                   'namespace:)
                              (if (##fast-call
                                   gx#stx-pair?
                                   _%$%tl247981248060%_)
                                  (let ((_%$%e247982248063%_
                                         (##fast-call
                                          gx#syntax-e
                                          _%$%tl247981248060%_)))
                                    (let ((_%$%hd247983248066%_
                                           (##car _%$%e247982248063%_))
                                          (_%$%tl247984248068%_
                                           (##cdr _%$%e247982248063%_)))
                                      (let* ((_%ns248071%_
                                              _%$%hd247983248066%_)
                                             (_%rest248073%_
                                              _%$%tl247984248068%_)
                                             (_%ns248079%_
                                              (if (##fast-call
                                                   gx#identifier?
                                                   _%ns248071%_)
                                                  (symbol->string
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%ns248071%_))
                                                  (if (##fast-call
                                                       gx#stx-string?
                                                       _%ns248071%_)
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%ns248071%_)
                                                      (if (##fast-call
                                                           gx#stx-false?
                                                           _%ns248071%_)
                                                          '#!void
                                                          (gx#raise-syntax-error
                                                           'import
                                                           '"Bad syntax; illegal namespace"
                                                           _%ns248071%_))))))
                                        (_%lp247963%_
                                         _%rest248073%_
                                         _%pre247966%_
                                         _%ns248079%_
                                         _%pkg247968%_))))
                                  (_%$%E247978248051%_))
                              (_%$%E247978248051%_))))
                      (_%$%E247978248051%_))))
               (_%$%E247970248105%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e247969247993%_)
                      (let ((_%$%e247972248085%_
                             (##fast-call gx#syntax-e _%$%e247969247993%_)))
                        (let ((_%$%hd247973248088%_
                               (##car _%$%e247972248085%_))
                              (_%$%tl247974248090%_
                               (##cdr _%$%e247972248085%_)))
                          (if (eq? (##fast-call gx#stx-e _%$%hd247973248088%_)
                                   'prelude:)
                              (if (##fast-call
                                   gx#stx-pair?
                                   _%$%tl247974248090%_)
                                  (let ((_%$%e247975248093%_
                                         (##fast-call
                                          gx#syntax-e
                                          _%$%tl247974248090%_)))
                                    (let ((_%$%hd247976248096%_
                                           (##car _%$%e247975248093%_))
                                          (_%$%tl247977248098%_
                                           (##cdr _%$%e247975248093%_)))
                                      (let* ((_%prelude248101%_
                                              _%$%hd247976248096%_)
                                             (_%rest248103%_
                                              _%$%tl247977248098%_))
                                        (_%lp247963%_
                                         _%rest248103%_
                                         _%prelude248101%_
                                         _%ns247967%_
                                         _%pkg247968%_))))
                                  (_%$%E247971248081%_))
                              (_%$%E247971248081%_))))
                      (_%$%E247971248081%_)))))
          (_%$%E247970248105%_)))))
  (define gx#core-read-module/lang
    (lambda (_%path247782%_)
      (letrec ((_%default-read-module-body247784%_
                (lambda (_%inp247953%_)
                  (let _%lp247955%_ ((_%body247957%_ '()))
                    (let ((_%next247959%_
                           (##fast-call read-syntax__% _%inp247953%_)))
                      (if (eof-object? _%next247959%_)
                          (reverse _%body247957%_)
                          (_%lp247955%_
                           (cons _%next247959%_ _%body247957%_)))))))
               (_%read-body247785%_
                (lambda (_%inp247870%_
                         _%pre247871%_
                         _%ns247872%_
                         _%pkg247873%_
                         _%args247874%_)
                  (let ((_g249639_
                         (if _%pkg247873%_
                             (values _%pre247871%_ _%ns247872%_ _%pkg247873%_)
                             (gx#core-read-module-package
                              _%path247782%_
                              _%pre247871%_
                              _%ns247872%_))))
                    (begin
                      #!void
                      (let ((_%pre247876%_ (##values-ref _g249639_ 0))
                            (_%ns247877%_ (##values-ref _g249639_ 1))
                            (_%pkg247878%_ (##values-ref _g249639_ 2)))
                        (let* ((_%prelude247880%_
                                (gx#import-module__0 _%pre247876%_))
                               (_%read-module-body247935%_
                                (let ((_%$e247926%_
                                       (##fast-call
                                        find
                                        (lambda (_%$%e247881247883%_)
                                          (let* ((_%$%$%e247881247885247895%_
                                                  _%$%e247881247883%_)
                                                 (_%$%else247887247903%_
                                                  (lambda () '#f))
                                                 (_%$%K247889247907%_
                                                  (lambda () '#t)))
                                            (if (##structure-direct-instance-of?
                                                 _%$%$%e247881247885247895%_
                                                 'gx#module-export::t)
                                                (let* ((_%$%e247890247910%_
                                                        (##unchecked-structure-ref
                                                         _%$%$%e247881247885247895%_
                                                         '1
                                                         '#f
                                                         '#f))
                                                       (_%$%e247891247913%_
                                                        (##unchecked-structure-ref
                                                         _%$%$%e247881247885247895%_
                                                         '2
                                                         '#f
                                                         '#f))
                                                       (_%$%e247892247916%_
                                                        (##unchecked-structure-ref
                                                         _%$%$%e247881247885247895%_
                                                         '3
                                                         '#f
                                                         '#f)))
                                                  (if (##eq? _%$%e247892247916%_
                                                             '1)
                                                      (let ((_%$%e247893247919%_
                                                             (##unchecked-structure-ref
                                                              _%$%$%e247881247885247895%_
                                                              '4
                                                              '#f
                                                              '#f)))
                                                        (if (eq? _%$%e247893247919%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         'read-module-body)
                    (_%$%K247889247907%_)
                    (_%$%else247887247903%_)))
              (_%$%else247887247903%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%else247887247903%_))))
                                        (##unchecked-structure-ref
                                         _%prelude247880%_
                                         '9
                                         '#f
                                         '#f))))
                                  (if _%$e247926%_
                                      (let* ((_%xport247929%_ _%$e247926%_)
                                             (_%proc247932%_
                                              (##fast-call
                                               with-catch
                                               void
                                               (lambda ()
                                                 (##fast-call
                                                  gx#eval-syntax__0
                                                  (##structure-ref
                                                   (gx#core-resolve-module-export
                                                    _%xport247929%_)
                                                   '1
                                                   gx#binding::t
                                                   '#f))))))
                                        (if (procedure? _%proc247932%_)
                                            _%proc247932%_
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Illegal #lang prelude; read-module-body is not a procedure"
                                             _%path247782%_
                                             _%pre247876%_
                                             _%proc247932%_)))
                                      _%default-read-module-body247784%_)))
                               (_%path-id247937%_
                                (gx#core-module-path->namespace
                                 _%path247782%_))
                               (_%pkg-id247939%_
                                (if _%pkg247878%_
                                    (string-append
                                     _%pkg247878%_
                                     '"/"
                                     _%path-id247937%_)
                                    _%path-id247937%_))
                               (_%module-id247941%_
                                (##string->symbol _%pkg-id247939%_))
                               (_%module-ns247946%_
                                (let ((_%$e247943%_ _%ns247877%_))
                                  (if _%$e247943%_
                                      _%$e247943%_
                                      _%pkg-id247939%_)))
                               (_%body247950%_
                                (##fast-call
                                 call-with-parameters__1
                                 (lambda ()
                                   (##fast-call
                                    call-with-parameters__1
                                    (lambda ()
                                      (_%read-module-body247935%_
                                       _%inp247870%_))
                                    gx#current-module-reader-args
                                    _%args247874%_))
                                 gx#current-module-reader-path
                                 _%path247782%_)))
                          (values _%prelude247880%_
                                  _%module-id247941%_
                                  _%module-ns247946%_
                                  _%body247950%_)))))))
               (_%string-e247786%_
                (lambda (_%obj247864%_ _%what247865%_)
                  (if (string? _%obj247864%_)
                      _%obj247864%_
                      (if (symbol? _%obj247864%_)
                          (##symbol->string _%obj247864%_)
                          (gx#raise-syntax-error
                           '#f
                           (string-append '"Illegal module " _%what247865%_)
                           _%path247782%_
                           _%obj247864%_)))))
               (_%read-lang-args247787%_
                (lambda (_%inp247819%_ _%args247820%_)
                  (let* ((_%$%args247821247829%_ _%args247820%_)
                         (_%$%else247823247837%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Illegal #lang arguments; missing prelude"
                             _%path247782%_)))
                         (_%$%K247825247852%_
                          (lambda (_%args247840%_ _%prelude247841%_)
                            (let* ((_%pkg247843%_
                                    (##fast-call
                                     pgetq__0
                                     'package:
                                     _%args247840%_))
                                   (_%pkg247845%_
                                    (if _%pkg247843%_
                                        (_%string-e247786%_
                                         _%pkg247843%_
                                         '"package")
                                        '#f))
                                   (_%ns247847%_
                                    (##fast-call
                                     pgetq__0
                                     'namespace:
                                     _%args247840%_))
                                   (_%ns247849%_
                                    (if _%ns247847%_
                                        (_%string-e247786%_
                                         _%ns247847%_
                                         '"namespace")
                                        '#f)))
                              (_%read-body247785%_
                               _%inp247819%_
                               _%prelude247841%_
                               _%ns247849%_
                               _%pkg247845%_
                               _%args247840%_)))))
                    (if (pair? _%$%args247821247829%_)
                        (let ((_%$%hd247826247855%_
                               (##car _%$%args247821247829%_))
                              (_%$%tl247827247857%_
                               (##cdr _%$%args247821247829%_)))
                          (let* ((_%prelude247860%_ _%$%hd247826247855%_)
                                 (_%args247862%_ _%$%tl247827247857%_))
                            (_%$%K247825247852%_
                             _%args247862%_
                             _%prelude247860%_)))
                        (_%$%else247823247837%_)))))
               (_%read-lang247788%_
                (lambda (_%inp247793%_)
                  (let* ((_%head247795%_ (read-line _%inp247793%_))
                         (_%$e247797%_
                          (##fast-call
                           string-index__0
                           _%head247795%_
                           '#\space)))
                    (if _%$e247797%_
                        (let* ((_%ix247800%_ _%$e247797%_)
                               (_%lang247802%_
                                (substring _%head247795%_ '0 _%ix247800%_)))
                          (if (equal? _%lang247802%_ '"#lang")
                              (let* ((_%rest247804%_
                                      (substring
                                       _%head247795%_
                                       (fx+ _%ix247800%_ '1)
                                       (string-length _%head247795%_)))
                                     (_%args247815%_
                                      (##fast-call
                                       with-catch
                                       (lambda (_%$%g247805247807%_)
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Illegal #lang arguments"
                                          _%path247782%_
                                          _%$%g247805247807%_))
                                       (lambda ()
                                         (call-with-input-string
                                          _%rest247804%_
                                          (lambda (_%$%g247810247812%_)
                                            (read-all
                                             _%$%g247810247812%_
                                             read)))))))
                                (_%read-lang-args247787%_
                                 _%inp247793%_
                                 _%args247815%_))
                              (gx#raise-syntax-error
                               '#f
                               '"Illegal module syntax"
                               _%path247782%_)))
                        (gx#raise-syntax-error
                         '#f
                         '"Illegal module syntax"
                         _%path247782%_)))))
               (_%read-e247789%_
                (lambda (_%inp247791%_)
                  (if (eq? (peek-char _%inp247791%_) '#\#)
                      (_%read-lang247788%_ _%inp247791%_)
                      (gx#raise-syntax-error
                       '#f
                       '"Illegal module syntax"
                       _%path247782%_)))))
        (gx#call-with-input-source-file _%path247782%_ _%read-e247789%_))))
  (define gx#core-read-module-package
    (lambda (_%path247730%_ _%pre247731%_ _%ns247732%_)
      (letrec ((_%string-e247734%_
                (lambda (_%e247777%_)
                  (if (symbol? _%e247777%_)
                      (##symbol->string _%e247777%_)
                      (if (string? _%e247777%_)
                          _%e247777%_
                          (gx#raise-syntax-error
                           '#f
                           '"Malformed package info; unexpected datum"
                           _%e247777%_))))))
        (let _%lp247736%_ ((_%dir247738%_ (path-directory _%path247730%_))
                           (_%pkg-path247739%_ '()))
          (let ((_%gerbil.pkg247741%_
                 (path-expand '"gerbil.pkg" _%dir247738%_)))
            (if (##file-exists? _%gerbil.pkg247741%_)
                (let ((_%plist247743%_
                       (gx#core-library-package-plist__% _%dir247738%_ '#t)))
                  (if (null? _%plist247743%_)
                      (let ((_%pkg247746%_
                             (if (null? _%pkg-path247739%_)
                                 '#f
                                 (##fast-call
                                  __string-join
                                  _%pkg-path247739%_
                                  '"/"))))
                        (values _%pre247731%_ _%ns247732%_ _%pkg247746%_))
                      (if (list? _%plist247743%_)
                          (let* ((_%root247749%_
                                  (##fast-call
                                   pgetq__0
                                   'package:
                                   _%plist247743%_))
                                 (_%pkg247753%_
                                  (let ((_%pkg-path247751%_
                                         (if _%root247749%_
                                             (cons (_%string-e247734%_
                                                    _%root247749%_)
                                                   _%pkg-path247739%_)
                                             _%pkg-path247739%_)))
                                    (if (null? _%pkg-path247751%_)
                                        '#f
                                        (##fast-call
                                         __string-join
                                         _%pkg-path247751%_
                                         '"/"))))
                                 (_%ns247760%_
                                  (let ((_%ns247758%_
                                         (let ((_%$e247755%_ _%ns247732%_))
                                           (if _%$e247755%_
                                               _%$e247755%_
                                               (##fast-call
                                                pgetq__0
                                                'namespace:
                                                _%plist247743%_)))))
                                    (if _%ns247758%_
                                        (_%string-e247734%_ _%ns247758%_)
                                        '#f)))
                                 (_%pre247765%_
                                  (let ((_%$e247762%_ _%pre247731%_))
                                    (if _%$e247762%_
                                        _%$e247762%_
                                        (##fast-call
                                         pgetq__0
                                         'prelude:
                                         _%plist247743%_)))))
                            (values _%pre247765%_ _%ns247760%_ _%pkg247753%_))
                          (gx#raise-syntax-error
                           '#f
                           '"Malformed package info; unexpected datum"
                           _%plist247743%_))))
                (let ((_%dir*247769%_
                       (path-strip-trailing-directory-separator
                        _%dir247738%_)))
                  (if (or (##fast-call __string-empty? _%dir*247769%_)
                          (equal? _%dir247738%_ _%dir*247769%_))
                      (values _%pre247731%_ _%ns247732%_ '#f)
                      (let ((_%xpath247774%_
                             (path-strip-directory _%dir*247769%_))
                            (_%xdir247775%_ (path-directory _%dir*247769%_)))
                        (_%lp247736%_
                         _%xdir247775%_
                         (cons _%xpath247774%_ _%pkg-path247739%_)))))))))))
  (define gx#core-module-path->namespace
    (lambda (_%path247728%_)
      (path-strip-extension (path-strip-directory _%path247728%_))))
  (define gx#core-module-path->id
    (lambda (_%path247726%_)
      (##string->symbol (gx#core-module-path->namespace _%path247726%_))))
  (define gx#core-resolve-module-path__%
    (lambda (_%stx-path247664%_ _%rel247665%_)
      (let ((_%path247670%_ (##fast-call gx#stx-e _%stx-path247664%_))
            (_%rel247671%_
             (let ((_%$e247667%_
                    (##fast-call gx#stx-source _%stx-path247664%_)))
               (if _%$e247667%_ _%$e247667%_ _%rel247665%_))))
        (if (##fast-call __string-empty? (path-extension _%path247670%_))
            (let _%lp247673%_ ((_%exts247675%_ '(".ss" ".sld" ".scm"))
                               (_%default247676%_ '#f))
              (let* ((_%$%exts247677247685%_ _%exts247675%_)
                     (_%$%else247679247693%_ (lambda () _%default247676%_))
                     (_%$%K247681247704%_
                      (lambda (_%rest247696%_ _%ext247697%_)
                        (let ((_%resolved247699%_
                               (##fast-call
                                gx#core-resolve-path__%
                                (string-append _%path247670%_ _%ext247697%_)
                                _%rel247671%_)))
                          (if (##file-exists? _%resolved247699%_)
                              _%resolved247699%_
                              (_%lp247673%_
                               _%rest247696%_
                               (let ((_%$e247701%_ _%default247676%_))
                                 (if _%$e247701%_
                                     _%$e247701%_
                                     _%resolved247699%_))))))))
                (if (pair? _%$%exts247677247685%_)
                    (let ((_%$%hd247682247707%_ (##car _%$%exts247677247685%_))
                          (_%$%tl247683247709%_
                           (##cdr _%$%exts247677247685%_)))
                      (let* ((_%ext247712%_ _%$%hd247682247707%_)
                             (_%rest247714%_ _%$%tl247683247709%_))
                        (_%$%K247681247704%_ _%rest247714%_ _%ext247712%_)))
                    (_%$%else247679247693%_))))
            (##fast-call
             gx#core-resolve-path__%
             _%path247670%_
             _%rel247671%_)))))
  (define gx#core-resolve-module-path__0
    (lambda (_%stx-path247719%_)
      (let ((_%rel247721%_ '#f))
        (gx#core-resolve-module-path__% _%stx-path247719%_ _%rel247721%_))))
  (define gx#core-resolve-module-path
    (lambda (_g249640_ #!optional (_g249641_ '#!missing-argument))
      (cond ((##eq? _g249641_ '#!missing-argument)
             (gx#core-resolve-module-path__0 _g249640_))
            (else (gx#core-resolve-module-path__% _g249640_ _g249641_)))))
  (define gx#core-resolve-library-module-path__%
    (lambda (_%libpath247538%_ _%fetch?247539%_)
      (let* ((_%spath247541%_
              (symbol->string (##fast-call gx#stx-e _%libpath247538%_)))
             (_%spath247543%_
              (substring _%spath247541%_ '1 (##string-length _%spath247541%_)))
             (_%ext247545%_ (path-extension _%spath247543%_))
             (_%ssi247547%_
              (if (##fast-call __string-empty? _%ext247545%_)
                  (##string-append _%spath247543%_ '".ssi")
                  (##string-append
                   (path-strip-extension _%spath247543%_)
                   '".ssi")))
             (_%srcs247551%_
              (if (##fast-call __string-empty? _%ext247545%_)
                  (map (lambda (_%ext247549%_)
                         (string-append _%spath247543%_ _%ext247549%_))
                       '(".ss" ".sld" ".scm"))
                  (cons _%spath247543%_ '()))))
        (let _%lp247554%_ ((_%rest247556%_ (##fast-call load-path)))
          (let* ((_%$%rest247557247566%_ _%rest247556%_)
                 (_%$%E247560247570%_
                  (lambda ()
                    (error '"No clause matching"
                           _%$%rest247557247566%_
                           '([dir . rest])
                           '([]))
                    '#!void)))
            (let ((_%$%K247562247641%_
                   (lambda (_%rest247581%_ _%dir247582%_)
                     (letrec ((_%resolve247584%_
                               (lambda (_%ssi247597%_ _%srcs247598%_)
                                 (let ((_%compiled-path247600%_
                                        (path-expand
                                         _%ssi247597%_
                                         _%dir247582%_)))
                                   (if (##file-exists? _%compiled-path247600%_)
                                       (path-normalize _%compiled-path247600%_)
                                       (let _%lpr247602%_ ((_%rest-src247604%_
                                                            _%srcs247598%_))
                                         (let* ((_%$%rest-src247605247613%_
                                                 _%rest-src247604%_)
                                                (_%$%else247607247621%_
                                                 (lambda ()
                                                   (_%lp247554%_
                                                    _%rest247581%_)))
                                                (_%$%K247609247629%_
                                                 (lambda (_%rest-src247624%_
                                                          _%src247625%_)
                                                   (let ((_%src-path247627%_
                                                          (path-expand
                                                           _%src247625%_
                                                           _%dir247582%_)))
                                                     (if (##file-exists?
                                                          _%src-path247627%_)
                                                         (path-normalize
                                                          _%src-path247627%_)
                                                         (_%lpr247602%_
                                                          _%rest-src247624%_))))))
                                           (if (pair? _%$%rest-src247605247613%_)
                                               (let ((_%$%hd247610247632%_
                                                      (##car _%$%rest-src247605247613%_))
                                                     (_%$%tl247611247634%_
                                                      (##cdr _%$%rest-src247605247613%_)))
                                                 (let* ((_%src247637%_
                                                         _%$%hd247610247632%_)
                                                        (_%rest-src247639%_
                                                         _%$%tl247611247634%_))
                                                   (_%$%K247609247629%_
                                                    _%rest-src247639%_
                                                    _%src247637%_)))
                                               (_%$%else247607247621%_)))))))))
                       (let ((_%$e247586%_
                              (gx#core-library-package-path-prefix
                               _%dir247582%_)))
                         (if _%$e247586%_
                             (let ((_%prefix247589%_ _%$e247586%_))
                               (if (##string-prefix?
                                    _%prefix247589%_
                                    _%spath247543%_)
                                   (let ((_%ssi247593%_
                                          (substring
                                           _%ssi247547%_
                                           (##string-length _%prefix247589%_)
                                           (##string-length _%ssi247547%_)))
                                         (_%srcs247594%_
                                          (map (lambda (_%src247591%_)
                                                 (substring
                                                  _%src247591%_
                                                  (##string-length
                                                   _%prefix247589%_)
                                                  (string-length
                                                   _%src247591%_)))
                                               _%srcs247551%_)))
                                     (_%resolve247584%_
                                      _%ssi247593%_
                                      _%srcs247594%_))
                                   (_%lp247554%_ _%rest247581%_)))
                             (_%resolve247584%_
                              _%ssi247547%_
                              _%srcs247551%_))))))
                  (_%$%K247561247575%_
                   (lambda ()
                     (if (and _%fetch?247539%_
                              (##fast-call
                               fetch-library-module
                               (path-strip-extension _%ssi247547%_)
                               '#t))
                         (gx#core-resolve-library-module-path__%
                          _%libpath247538%_
                          '#f)
                         (gx#raise-syntax-error
                          '#f
                          '"cannot find library module"
                          _%libpath247538%_)))))
              (let ((_%$%try-match247559247578%_
                     (lambda ()
                       (if (null? _%$%rest247557247566%_)
                           (_%$%K247561247575%_)
                           (_%$%E247560247570%_)))))
                (if (pair? _%$%rest247557247566%_)
                    (let ((_%$%tl247564247646%_ (##cdr _%$%rest247557247566%_))
                          (_%$%hd247563247644%_
                           (##car _%$%rest247557247566%_)))
                      (let ((_%dir247649%_ _%$%hd247563247644%_)
                            (_%rest247651%_ _%$%tl247564247646%_))
                        (_%$%K247562247641%_ _%rest247651%_ _%dir247649%_)))
                    (_%$%try-match247559247578%_)))))))))
  (define gx#core-resolve-library-module-path__0
    (lambda (_%libpath247656%_)
      (let ((_%fetch?247658%_ '#t))
        (gx#core-resolve-library-module-path__%
         _%libpath247656%_
         _%fetch?247658%_))))
  (define gx#core-resolve-library-module-path
    (lambda (_g249642_ #!optional (_g249643_ '#!missing-argument))
      (cond ((##eq? _g249643_ '#!missing-argument)
             (gx#core-resolve-library-module-path__0 _g249642_))
            (else
             (gx#core-resolve-library-module-path__% _g249642_ _g249643_)))))
  (define gx#core-resolve-library-relative-module-path
    (lambda (_%modpath247505%_)
      (letrec ((_%resolve247507%_
                (lambda (_%path247528%_ _%base247529%_)
                  (let ((_%$e247531%_
                         (##fast-call string-rindex__0 _%base247529%_ '#\/)))
                    (if _%$e247531%_
                        (let ((_%idx247534%_ _%$e247531%_))
                          (gx#core-resolve-library-module-path__0
                           (##string->symbol
                            (string-append
                             '":"
                             (substring _%base247529%_ '0 _%idx247534%_)
                             '"/"
                             _%path247528%_))))
                        (gx#core-resolve-library-module-path__0
                         (##string->symbol
                          (string-append '":" _%path247528%_))))))))
        (let ((_%spath247509%_
               (symbol->string (##fast-call gx#stx-e _%modpath247505%_)))
              (_%mod247510%_
               (##fast-call
                gx#core-context-top__%
                (gx#current-expander-context)
                gx#module-context?)))
          (if _%mod247510%_
              '#!void
              (gx#raise-syntax-error
               '#f
               '"cannot resolve relative module path; not in module context"
               _%modpath247505%_))
          (let ((_%mpath247512%_
                 (symbol->string
                  (##structure-ref
                   _%mod247510%_
                   '1
                   gx#expander-context::t
                   '#f))))
            (let _%lp247514%_ ((_%spath247516%_ _%spath247509%_)
                               (_%mpath247517%_ _%mpath247512%_))
              (if (string-prefix? '"../" _%spath247516%_)
                  (let ((_%$e247520%_
                         (##fast-call string-rindex__0 _%mpath247517%_ '#\/)))
                    (if _%$e247520%_
                        (let ((_%idx247523%_ _%$e247520%_))
                          (_%lp247514%_
                           (substring
                            _%spath247516%_
                            '3
                            (string-length _%spath247516%_))
                           (substring _%mpath247517%_ '0 _%idx247523%_)))
                        (gx#raise-syntax-error
                         '#f
                         '"cannot resolve relative module path; illegal traversal"
                         _%modpath247505%_)))
                  (if (string-prefix? '"./" _%spath247516%_)
                      (_%lp247514%_
                       (substring
                        _%spath247516%_
                        '2
                        (string-length _%spath247516%_))
                       _%mpath247517%_)
                      (_%resolve247507%_
                       _%spath247516%_
                       _%mpath247517%_)))))))))
  (define gx#core-library-package-path-prefix
    (lambda (_%dir247497%_)
      (let ((_%$e247499%_
             (##fast-call
              pgetq__0
              'package:
              (gx#core-library-package-plist__0 _%dir247497%_))))
        (if _%$e247499%_
            (let ((_%pkg247502%_ _%$e247499%_))
              (##string-append (symbol->string _%pkg247502%_) '"/"))
            '#f))))
  (define gx#core-library-package-plist__%
    (lambda (_%dir247467%_ _%exists?247468%_)
      (let ((_%$e247470%_
             (##fast-call hash-get gx#__module-pkg-cache _%dir247467%_)))
        (if _%$e247470%_
            _%$e247470%_
            (let* ((_%gerbil.pkg247474%_
                    (path-expand '"gerbil.pkg" _%dir247467%_))
                   (_%plist247484%_
                    (if (or _%exists?247468%_
                            (##file-exists? _%gerbil.pkg247474%_))
                        (let ((_%e247479%_
                               (gx#call-with-input-source-file
                                _%gerbil.pkg247474%_
                                read)))
                          (if (eof-object? _%e247479%_)
                              '()
                              (if (list? _%e247479%_)
                                  _%e247479%_
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Malformed package info; unexpected datum"
                                   _%gerbil.pkg247474%_
                                   _%e247479%_))))
                        '())))
              (##fast-call
               hash-put!
               gx#__module-pkg-cache
               _%dir247467%_
               _%plist247484%_)
              _%plist247484%_)))))
  (define gx#core-library-package-plist__0
    (lambda (_%dir247490%_)
      (let ((_%exists?247492%_ '#f))
        (gx#core-library-package-plist__% _%dir247490%_ _%exists?247492%_))))
  (define gx#core-library-package-plist
    (lambda (_g249644_ #!optional (_g249645_ '#!missing-argument))
      (cond ((##eq? _g249645_ '#!missing-argument)
             (gx#core-library-package-plist__0 _g249644_))
            (else (gx#core-library-package-plist__% _g249644_ _g249645_)))))
  (define gx#core-library-module-path?
    (lambda (_%stx247464%_) (gx#core-special-module-path? _%stx247464%_ '#\:)))
  (define gx#core-library-relative-module-path?
    (lambda (_%stx247462%_) (gx#core-special-module-path? _%stx247462%_ '#\.)))
  (define gx#core-special-module-path?
    (lambda (_%stx247457%_ _%char247458%_)
      (if (##fast-call gx#identifier? _%stx247457%_)
          (if (##fast-call
               interned-symbol?
               (##fast-call gx#stx-e _%stx247457%_))
              (let ((_%str247460%_
                     (symbol->string (##fast-call gx#stx-e _%stx247457%_))))
                (if (##fx> (##string-length _%str247460%_) '1)
                    (eq? (if (##fx< '0 (##string-length _%str247460%_))
                             (##string-ref _%str247460%_ '0)
                             (string-ref _%str247460%_ '0))
                         _%char247458%_)
                    '#f))
              '#f)
          '#f)))
  (define gx#core-bound-prelude?
    (lambda (_%stx247451%_)
      (##fast-call
       gx#core-bound-identifier?__%
       _%stx247451%_
       (lambda (_%$%g247452247454%_)
         (##fast-call
          gx#expander-binding?__%
          _%$%g247452247454%_
          gx#prelude-context?)))))
  (define gx#core-bound-module?
    (lambda (_%stx247445%_)
      (##fast-call
       gx#core-bound-identifier?__%
       _%stx247445%_
       (lambda (_%$%g247446247448%_)
         (##fast-call
          gx#expander-binding?__%
          _%$%g247446247448%_
          gx#module-context?)))))
  (define gx#core-bound-module-prelude?
    (lambda (_%stx247432%_)
      (letrec ((_%module-prelude?247434%_
                (lambda (_%e247440%_)
                  (let ((_%$e247442%_
                         (##structure-instance-of?
                          _%e247440%_
                          'gx#module-context::t)))
                    (if _%$e247442%_
                        _%$e247442%_
                        (##structure-instance-of?
                         _%e247440%_
                         'gx#prelude-context::t))))))
        (##fast-call
         gx#core-bound-identifier?__%
         _%stx247432%_
         (lambda (_%$%g247435247437%_)
           (##fast-call
            gx#expander-binding?__%
            _%$%g247435247437%_
            _%module-prelude?247434%_))))))
  (define gx#core-bind-import!__%
    (lambda (_%in247363%_ _%ctx247364%_ _%force-weak?247365%_)
      (let* ((_%$%in247366247375%_ _%in247363%_)
             (_%$%E247368247378%_
              (lambda ()
                (error '"No clause matching"
                       _%$%in247366247375%_
                       '((module-import source key phi weak?)))
                '#!void))
             (_%$%K247369247391%_
              (lambda (_%weak?247381%_
                       _%phi247382%_
                       _%key247383%_
                       _%source247384%_)
                (##fast-call
                 gx#core-bind!__%
                 _%key247383%_
                 (let* ((_%e247386%_
                         (gx#core-resolve-module-export _%source247384%_))
                        (__obj249623
                         (##structure
                          gx#import-binding::t
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f)))
                   (##fast-call
                    gx#import-binding:::init!
                    __obj249623
                    (##unchecked-structure-ref _%e247386%_ '1 '#f '#f)
                    _%key247383%_
                    _%phi247382%_
                    _%e247386%_
                    (##unchecked-structure-ref _%source247384%_ '1 '#f '#f)
                    (let ((_%$e247388%_ _%force-weak?247365%_))
                      (if _%$e247388%_ _%$e247388%_ _%weak?247381%_)))
                   __obj249623)
                 gx#core-context-rebind?
                 _%phi247382%_
                 _%ctx247364%_))))
        (if (##structure-direct-instance-of?
             _%$%in247366247375%_
             'gx#module-import::t)
            (let* ((_%$%e247370247394%_
                    (##unchecked-structure-ref
                     _%$%in247366247375%_
                     '1
                     '#f
                     '#f))
                   (_%source247397%_ _%$%e247370247394%_)
                   (_%$%e247371247399%_
                    (##unchecked-structure-ref
                     _%$%in247366247375%_
                     '2
                     '#f
                     '#f))
                   (_%key247402%_ _%$%e247371247399%_)
                   (_%$%e247372247404%_
                    (##unchecked-structure-ref
                     _%$%in247366247375%_
                     '3
                     '#f
                     '#f))
                   (_%phi247407%_ _%$%e247372247404%_)
                   (_%$%e247373247409%_
                    (##unchecked-structure-ref
                     _%$%in247366247375%_
                     '4
                     '#f
                     '#f))
                   (_%weak?247412%_ _%$%e247373247409%_))
              (_%$%K247369247391%_
               _%weak?247412%_
               _%phi247407%_
               _%key247402%_
               _%source247397%_))
            (_%$%E247368247378%_)))))
  (define gx#core-bind-import!__0
    (lambda (_%in247417%_)
      (let* ((_%ctx247419%_ (gx#current-expander-context))
             (_%force-weak?247421%_ '#f))
        (gx#core-bind-import!__%
         _%in247417%_
         _%ctx247419%_
         _%force-weak?247421%_))))
  (define gx#core-bind-import!__1
    (lambda (_%in247423%_ _%ctx247424%_)
      (let ((_%force-weak?247426%_ '#f))
        (gx#core-bind-import!__%
         _%in247423%_
         _%ctx247424%_
         _%force-weak?247426%_))))
  (define gx#core-bind-import!
    (lambda (_g249646_
             #!optional
             (_g249647_ '#!missing-argument)
             (_g249648_ '#!missing-argument))
      (cond ((##eq? _g249647_ '#!missing-argument)
             (gx#core-bind-import!__0 _g249646_))
            ((##eq? _g249648_ '#!missing-argument)
             (gx#core-bind-import!__1 _g249646_ _g249647_))
            (else (gx#core-bind-import!__% _g249646_ _g249647_ _g249648_)))))
  (define gx#core-bind-weak-import!__%
    (lambda (_%in247349%_ _%ctx247350%_)
      (gx#core-bind-import!__% _%in247349%_ _%ctx247350%_ '#t)))
  (define gx#core-bind-weak-import!__0
    (lambda (_%in247355%_)
      (let ((_%ctx247357%_ (gx#current-expander-context)))
        (gx#core-bind-weak-import!__% _%in247355%_ _%ctx247357%_))))
  (define gx#core-bind-weak-import!
    (lambda (_g249649_ #!optional (_g249650_ '#!missing-argument))
      (cond ((##eq? _g249650_ '#!missing-argument)
             (gx#core-bind-weak-import!__0 _g249649_))
            (else (gx#core-bind-weak-import!__% _g249649_ _g249650_)))))
  (define gx#core-resolve-module-export
    (lambda (_%out247242%_)
      (letrec ((_%subst247244%_
                (lambda (_%key247289%_)
                  (let* ((_%$%key247290247298%_ _%key247289%_)
                         (_%$%else247292247306%_ (lambda () _%key247289%_))
                         (_%$%K247294247336%_
                          (lambda (_%mark247309%_ _%id247310%_)
                            (let* ((_%$%mark247311247317%_ _%mark247309%_)
                                   (_%$%E247313247320%_
                                    (lambda ()
                                      (error '"No clause matching"
                                             _%$%mark247311247317%_
                                             '((expander-mark subst)))
                                      '#!void))
                                   (_%$%K247314247328%_
                                    (lambda (_%subst247323%_)
                                      (let ((_%$e247325%_
                                             (if _%subst247323%_
                                                 (##fast-call
                                                  hash-get
                                                  _%subst247323%_
                                                  _%id247310%_)
                                                 '#f)))
                                        (if _%$e247325%_
                                            _%$e247325%_
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Illegal key; missing substitution"
                                             _%key247289%_))))))
                              (if (##structure-instance-of?
                                   _%$%mark247311247317%_
                                   'gx#expander-mark::t)
                                  (let* ((_%$%e247315247331%_
                                          (##unchecked-structure-ref
                                           _%$%mark247311247317%_
                                           '1
                                           '#f
                                           '#f))
                                         (_%subst247334%_ _%$%e247315247331%_))
                                    (_%$%K247314247328%_ _%subst247334%_))
                                  (_%$%E247313247320%_))))))
                    (if (pair? _%$%key247290247298%_)
                        (let ((_%$%hd247295247339%_
                               (##car _%$%key247290247298%_))
                              (_%$%tl247296247341%_
                               (##cdr _%$%key247290247298%_)))
                          (let* ((_%id247344%_ _%$%hd247295247339%_)
                                 (_%mark247346%_ _%$%tl247296247341%_))
                            (_%$%K247294247336%_ _%mark247346%_ _%id247344%_)))
                        (_%$%else247292247306%_))))))
        (let* ((_%$%out247245247255%_ _%out247242%_)
               (_%$%E247247247258%_
                (lambda ()
                  (error '"No clause matching"
                         _%$%out247245247255%_
                         '((module-export ctx key phi _ _)))
                  '#!void))
               (_%$%K247248247265%_
                (lambda (_%phi247261%_ _%key247262%_ _%ctx247263%_)
                  (##fast-call
                   gx#core-context-resolve
                   (##fast-call
                    gx#core-context-shift
                    _%ctx247263%_
                    _%phi247261%_)
                   (_%subst247244%_ _%key247262%_)))))
          (if (##structure-direct-instance-of?
               _%$%out247245247255%_
               'gx#module-export::t)
              (let* ((_%$%e247249247268%_
                      (##unchecked-structure-ref
                       _%$%out247245247255%_
                       '1
                       '#f
                       '#f))
                     (_%ctx247271%_ _%$%e247249247268%_)
                     (_%$%e247250247273%_
                      (##unchecked-structure-ref
                       _%$%out247245247255%_
                       '2
                       '#f
                       '#f))
                     (_%key247276%_ _%$%e247250247273%_)
                     (_%$%e247251247278%_
                      (##unchecked-structure-ref
                       _%$%out247245247255%_
                       '3
                       '#f
                       '#f))
                     (_%phi247281%_ _%$%e247251247278%_)
                     (_%$%e247252247283%_
                      (##unchecked-structure-ref
                       _%$%out247245247255%_
                       '4
                       '#f
                       '#f))
                     (_%$%e247253247286%_
                      (##unchecked-structure-ref
                       _%$%out247245247255%_
                       '5
                       '#f
                       '#f)))
                (_%$%K247248247265%_
                 _%phi247281%_
                 _%key247276%_
                 _%ctx247271%_))
              (_%$%E247247247258%_))))))
  (define gx#core-module-export->import__%
    (lambda (_%out247168%_ _%rename247169%_ _%dphi247170%_)
      (let* ((_%$%out247171247181%_ _%out247168%_)
             (_%$%E247173247184%_
              (lambda ()
                (error '"No clause matching"
                       _%$%out247171247181%_
                       '((module-export ctx key phi name weak?)))
                '#!void))
             (_%$%K247174247196%_
              (lambda (_%weak?247187%_
                       _%name247188%_
                       _%phi247189%_
                       _%key247190%_
                       _%ctx247191%_)
                (##structure
                 gx#module-import::t
                 _%out247168%_
                 (let ((_%$e247193%_ _%rename247169%_))
                   (if _%$e247193%_ _%$e247193%_ _%name247188%_))
                 (fx+ _%phi247189%_ _%dphi247170%_)
                 _%weak?247187%_))))
        (if (##structure-direct-instance-of?
             _%$%out247171247181%_
             'gx#module-export::t)
            (let* ((_%$%e247175247199%_
                    (##unchecked-structure-ref
                     _%$%out247171247181%_
                     '1
                     '#f
                     '#f))
                   (_%ctx247202%_ _%$%e247175247199%_)
                   (_%$%e247176247204%_
                    (##unchecked-structure-ref
                     _%$%out247171247181%_
                     '2
                     '#f
                     '#f))
                   (_%key247207%_ _%$%e247176247204%_)
                   (_%$%e247177247209%_
                    (##unchecked-structure-ref
                     _%$%out247171247181%_
                     '3
                     '#f
                     '#f))
                   (_%phi247212%_ _%$%e247177247209%_)
                   (_%$%e247178247214%_
                    (##unchecked-structure-ref
                     _%$%out247171247181%_
                     '4
                     '#f
                     '#f))
                   (_%name247217%_ _%$%e247178247214%_)
                   (_%$%e247179247219%_
                    (##unchecked-structure-ref
                     _%$%out247171247181%_
                     '5
                     '#f
                     '#f))
                   (_%weak?247222%_ _%$%e247179247219%_))
              (_%$%K247174247196%_
               _%weak?247222%_
               _%name247217%_
               _%phi247212%_
               _%key247207%_
               _%ctx247202%_))
            (_%$%E247173247184%_)))))
  (define gx#core-module-export->import__0
    (lambda (_%out247227%_)
      (let* ((_%rename247229%_ '#f) (_%dphi247231%_ '0))
        (gx#core-module-export->import__%
         _%out247227%_
         _%rename247229%_
         _%dphi247231%_))))
  (define gx#core-module-export->import__1
    (lambda (_%out247233%_ _%rename247234%_)
      (let ((_%dphi247236%_ '0))
        (gx#core-module-export->import__%
         _%out247233%_
         _%rename247234%_
         _%dphi247236%_))))
  (define gx#core-module-export->import
    (lambda (_g249651_
             #!optional
             (_g249652_ '#!missing-argument)
             (_g249653_ '#!missing-argument))
      (cond ((##eq? _g249652_ '#!missing-argument)
             (gx#core-module-export->import__0 _g249651_))
            ((##eq? _g249653_ '#!missing-argument)
             (gx#core-module-export->import__1 _g249651_ _g249652_))
            (else
             (gx#core-module-export->import__%
              _g249651_
              _g249652_
              _g249653_)))))
  (define gx#core-expand-module%
    (lambda (_%stx247065%_)
      (letrec ((_%make-context247067%_
                (lambda (_%id247146%_)
                  (let* ((_%super247148%_ (gx#current-expander-context))
                         (_%bind-id247150%_
                          (##fast-call gx#stx-e _%id247146%_))
                         (_%mod-id247152%_
                          (if (##structure-instance-of?
                               _%super247148%_
                               'gx#module-context::t)
                              (make-symbol__1
                               (##unchecked-structure-ref
                                _%super247148%_
                                '1
                                '#f
                                '#f)
                               '"~"
                               _%bind-id247150%_)
                              _%bind-id247150%_))
                         (_%ns247154%_ (symbol->string _%mod-id247152%_))
                         (_%path247164%_
                          (if (##structure-instance-of?
                               _%super247148%_
                               'gx#module-context::t)
                              (let ((_%path247156%_
                                     (##unchecked-structure-ref
                                      _%super247148%_
                                      '7
                                      '#f
                                      '#f)))
                                (if (or (pair? _%path247156%_)
                                        (null? _%path247156%_))
                                    (cons _%bind-id247150%_ _%path247156%_)
                                    (if _%path247156%_
                                        (cons _%bind-id247150%_
                                              (cons _%path247156%_ '()))
                                        _%bind-id247150%_)))
                              _%bind-id247150%_))
                         (__obj249624
                          (##structure
                           gx#module-context::t
                           '#f
                           '#f
                           '#f
                           '#f
                           '#f
                           '#f
                           '#f
                           '#f
                           '#f
                           '#f
                           '#f
                           '#f)))
                    (gx#module-context:::init!
                     __obj249624
                     _%mod-id247152%_
                     _%super247148%_
                     _%ns247154%_
                     _%path247164%_)
                    __obj249624)))
               (_%valid-module-id?247068%_
                (lambda (_%id247121%_)
                  (let* ((_%str247123%_ (symbol->string _%id247121%_))
                         (_%len247125%_ (##string-length _%str247123%_)))
                    (if (##fx>= _%len247125%_ '1)
                        (let _%loop247128%_ ((_%index247130%_
                                              (let ((_g249567_
                                                     (##string-length
                                                      _%str247123%_))
                                                    (_g249568_ '1))
                                                (let ((_g249569_
                                                       (##fx-? _g249567_
                                                               _g249568_)))
                                                  (if _g249569_
                                                      _g249569_
                                                      (fx- _g249567_
                                                           _g249568_))))))
                          (if (fx>= _%index247130%_ '0)
                              (let ((_%c247132%_
                                     (string-ref
                                      _%str247123%_
                                      _%index247130%_)))
                                (if (or (and (##char>=? _%c247132%_ '#\a)
                                             (##char<=? _%c247132%_ '#\z))
                                        (and (##char>=? _%c247132%_ '#\A)
                                             (##char<=? _%c247132%_ '#\Z))
                                        (and (##char>=? _%c247132%_ '#\0)
                                             (##char<=? _%c247132%_ '#\9))
                                        (##char=? _%c247132%_ '#\_)
                                        (##char=? _%c247132%_ '#\-))
                                    (_%loop247128%_ (fx- _%index247130%_ '1))
                                    '#f))
                              '#t))
                        '#f)))))
        (let* ((_%$%e247069247079%_ _%stx247065%_)
               (_%$%E247071247083%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e247069247079%_)))
               (_%$%E247070247117%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e247069247079%_)
                      (let ((_%$%e247072247087%_
                             (##fast-call gx#syntax-e _%$%e247069247079%_)))
                        (let ((_%$%hd247073247090%_
                               (##car _%$%e247072247087%_))
                              (_%$%tl247074247092%_
                               (##cdr _%$%e247072247087%_)))
                          (if (##fast-call gx#stx-pair? _%$%tl247074247092%_)
                              (let ((_%$%e247075247095%_
                                     (##fast-call
                                      gx#syntax-e
                                      _%$%tl247074247092%_)))
                                (let ((_%$%hd247076247098%_
                                       (##car _%$%e247075247095%_))
                                      (_%$%tl247077247100%_
                                       (##cdr _%$%e247075247095%_)))
                                  (let* ((_%id247103%_ _%$%hd247076247098%_)
                                         (_%body247105%_ _%$%tl247077247100%_))
                                    (if (and (##fast-call
                                              gx#identifier?
                                              _%id247103%_)
                                             (##fast-call
                                              gx#stx-list?
                                              _%body247105%_))
                                        (if (_%valid-module-id?247068%_
                                             (##fast-call
                                              gx#stx-e
                                              (##fast-call
                                               gx#datum->syntax__0
                                               '#f
                                               'id)))
                                            (let* ((_%ctx247107%_
                                                    (_%make-context247067%_
                                                     _%id247103%_))
                                                   (_%body247109%_
                                                    (gx#core-expand-module-begin__0
                                                     _%body247105%_
                                                     _%ctx247107%_))
                                                   (_%body247111%_
                                                    (##fast-call
                                                     gx#core-quote-syntax__1
                                                     (##fast-call
                                                      gx#core-cons
                                                      '%#begin
                                                      _%body247109%_)
                                                     (##fast-call
                                                      gx#stx-source
                                                      _%stx247065%_))))
                                              (##unchecked-structure-set!
                                               _%ctx247107%_
                                               (##fast-call
                                                make-atomic-promise
                                                (lambda ()
                                                  (##fast-call
                                                   gx#eval-syntax*
                                                   _%body247111%_)))
                                               '10
                                               '#f
                                               '#f)
                                              (##unchecked-structure-set!
                                               _%ctx247107%_
                                               _%body247111%_
                                               '11
                                               '#f
                                               '#f)
                                              (##fast-call
                                               gx#core-bind-syntax!__0
                                               _%id247103%_
                                               _%ctx247107%_)
                                              (let ((_%super247115%_
                                                     (##unchecked-structure-ref
                                                      _%ctx247107%_
                                                      '3
                                                      '#f
                                                      '#f)))
                                                (if (##structure-instance-of?
                                                     _%super247115%_
                                                     'gx#module-context::t)
                                                    (##unchecked-structure-set!
                                                     _%super247115%_
                                                     (cons _%ctx247107%_
                                                           (##unchecked-structure-ref
                                                            _%super247115%_
                                                            '12
                                                            '#f
                                                            '#f))
                                                     '12
                                                     '#f
                                                     '#f)
                                                    '#!void))
                                              (##fast-call
                                               gx#core-quote-syntax__1
                                               (gx#core-list
                                                '%#module
                                                (##fast-call
                                                 gx#core-quote-syntax__0
                                                 _%id247103%_)
                                                _%body247111%_)
                                               (##fast-call
                                                gx#stx-source
                                                _%stx247065%_)))
                                            (gx#raise-syntax-error
                                             '#f
                                             '"invalid module id; allowed characters are A-Z,a-z,0-9,_,-"
                                             _%stx247065%_
                                             (##fast-call
                                              gx#datum->syntax__0
                                              '#f
                                              'id)))
                                        (_%$%E247071247083%_)))))
                              (_%$%E247071247083%_))))
                      (_%$%E247071247083%_)))))
          (_%$%E247070247117%_)))))
  (define gx#module-input-files-table (make-hash-table-eq 'weak-keys: '#t))
  (define gx#core-add-input-file!
    (lambda (_%path247055%_)
      (let ((_%$%ctx247056247058%_
             (##fast-call
              gx#core-context-top__%
              (gx#current-expander-context)
              gx#module-context?)))
        (if _%$%ctx247056247058%_
            (let ((_%ctx247060%_ _%$%ctx247056247058%_))
              (let ((_%path247062%_ (path-expand _%path247055%_))
                    (_%files247063%_
                     (##fast-call
                      hash-ref__1
                      gx#module-input-files-table
                      _%ctx247060%_
                      '())))
                (if (assoc _%path247062%_ _%files247063%_)
                    '#!void
                    (##fast-call
                     hash-put!
                     gx#module-input-files-table
                     _%ctx247060%_
                     (cons (cons _%path247062%_
                                 (gx#input-file-time _%path247062%_))
                           _%files247063%_)))))
            '#f))))
  (define gx#input-file-time
    (lambda (_%path247053%_)
      (if (file-exists? _%path247053%_)
          (##time->seconds
           (##file-info-last-modification-time (file-info _%path247053%_)))
          '#f)))
  (define gx#module-input-files
    (lambda (_%ctx247048%_)
      (##fast-call
       foldl__0
       (lambda (_%mod247050%_ _%files247051%_)
         (append (gx#module-input-files _%mod247050%_) _%files247051%_))
       (##fast-call hash-ref__1 gx#module-input-files-table _%ctx247048%_ '())
       (##structure-ref _%ctx247048%_ '12 gx#module-context::t '#f))))
  (define gx#expanded-export::t
    (##fast-call
     make-class-type
     'gx#expanded-export::t
     'expanded-export
     (list)
     '(e)
     (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))
     '#f))
  (define gx#expanded-export?
    (##fast-call __make-class-predicate gx#expanded-export::t))
  (define gx#make-expanded-export
    (lambda _%$args247045%_
      (##apply make-instance gx#expanded-export::t _%$args247045%_)))
  (define gx#expanded-export-e
    (##fast-call __make-class-slot-accessor gx#expanded-export::t 'e))
  (define gx#expanded-export-e-set!
    (##fast-call __make-class-slot-mutator gx#expanded-export::t 'e))
  (define gx#&expanded-export-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#expanded-export::t
     'e))
  (define gx#&expanded-export-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#expanded-export::t 'e))
  (define gx#core-finish-module-body!
    (lambda (_%ctx247039%_)
      (let ((_%code247041%_
             (##unchecked-structure-ref _%ctx247039%_ '11 '#f '#f)))
        (if (promise? _%code247041%_)
            (let ((_%body247043%_ (force _%code247041%_)))
              (##unchecked-structure-set!
               _%ctx247039%_
               _%body247043%_
               '11
               '#f
               '#f)
              _%body247043%_)
            _%code247041%_))))
  (define gx#core-finish-imports!
    (lambda (_%ctx247023%_)
      (letrec ((_%finish!247025%_
                (lambda (_%in247033%_)
                  (if (##structure-instance-of?
                       _%in247033%_
                       'gx#module-context::t)
                      (gx#core-finish-module-body! _%in247033%_)
                      (if (##structure-direct-instance-of?
                           _%in247033%_
                           'gx#module-import::t)
                          (_%finish!247025%_
                           (##unchecked-structure-ref _%in247033%_ '1 '#f '#f))
                          (if (##structure-direct-instance-of?
                               _%in247033%_
                               'gx#module-export::t)
                              (_%finish!247025%_
                               (##unchecked-structure-ref
                                _%in247033%_
                                '1
                                '#f
                                '#f))
                              (if (##structure-direct-instance-of?
                                   _%in247033%_
                                   'gx#import-set::t)
                                  (_%finish!247025%_
                                   (##unchecked-structure-ref
                                    _%in247033%_
                                    '1
                                    '#f
                                    '#f))
                                  '#!void)))))))
        (let _%loop247027%_ ((_%ctx247029%_ _%ctx247023%_))
          (if (##structure-instance-of? _%ctx247029%_ 'gx#module-context::t)
              (let ()
                (for-each
                 _%finish!247025%_
                 (##unchecked-structure-ref _%ctx247029%_ '8 '#f '#f))
                (_%loop247027%_
                 (##unchecked-structure-ref _%ctx247029%_ '3 '#f '#f)))
              (if (##structure-instance-of?
                   _%ctx247029%_
                   'gx#prelude-context::t)
                  (for-each
                   _%finish!247025%_
                   (##unchecked-structure-ref _%ctx247029%_ '7 '#f '#f))
                  '#!void))))))
  (define gx#core-expand-module-begin__%
    (lambda (_%body246974%_ _%ctx246975%_ _%postpone?246976%_)
      (##fast-call
       call-with-parameters__1
       (lambda ()
         (##fast-call
          call-with-parameters__1
          (lambda ()
            (##fast-call
             call-with-parameters__1
             (lambda ()
               (gx#core-bind-feature!__1 'gerbil-module '#t)
               (let* ((_%stx246981%_
                       (##fast-call
                        gx#core-expand-head
                        (cons '%%begin-module _%body246974%_)))
                      (_%$%e246982246989%_ _%stx246981%_)
                      (_%$%E246984246993%_
                       (lambda ()
                         (gx#raise-syntax-error
                          '#f
                          '"Illegal module body expansion"
                          _%stx246981%_)))
                      (_%$%E246983247007%_
                       (lambda ()
                         (if (##fast-call gx#stx-pair? _%$%e246982246989%_)
                             (let ((_%$%e246985246997%_
                                    (##fast-call
                                     gx#syntax-e
                                     _%$%e246982246989%_)))
                               (let ((_%$%hd246986247000%_
                                      (##car _%$%e246985246997%_))
                                     (_%$%tl246987247002%_
                                      (##cdr _%$%e246985246997%_)))
                                 (if (and (##fast-call
                                           gx#identifier?
                                           _%$%hd246986247000%_)
                                          (##fast-call
                                           gx#core-identifier=?
                                           _%$%hd246986247000%_
                                           '%#begin-module))
                                     (let ((_%body247005%_
                                            _%$%tl246987247002%_))
                                       (if (##fast-call
                                            gx#sealed-syntax?
                                            _%stx246981%_)
                                           _%body247005%_
                                           (gx#core-expand-module-body__%
                                            _%body247005%_
                                            _%postpone?246976%_)))
                                     (_%$%E246984246993%_))))
                             (_%$%E246984246993%_)))))
                 (_%$%E246983247007%_)))
             gx#current-expander-phi
             '0))
          gx#current-expander-context
          _%ctx246975%_))
       gx#current-local-index
       (##fast-call gx#make-local-index))))
  (define gx#core-expand-module-begin__0
    (lambda (_%body247014%_ _%ctx247015%_)
      (let ((_%postpone?247017%_ '#f))
        (gx#core-expand-module-begin__%
         _%body247014%_
         _%ctx247015%_
         _%postpone?247017%_))))
  (define gx#core-expand-module-begin
    (lambda (_g249654_ _g249655_ #!optional (_g249656_ '#!missing-argument))
      (cond ((##eq? _g249656_ '#!missing-argument)
             (gx#core-expand-module-begin__0 _g249654_ _g249655_))
            (else
             (gx#core-expand-module-begin__% _g249654_ _g249655_ _g249656_)))))
  (define gx#core-expand-module-body__%
    (lambda (_%body246503%_ _%postpone?246504%_)
      (letrec* ((_%pending-types246506%_ '())
                (_%expand-special246509%_
                 (lambda (_%hd246745%_ _%K246746%_ _%rest246747%_ _%r246748%_)
                   (let* ((_%$%e246749246799%_ _%hd246745%_)
                          (_%$%E246794246803%_
                           (lambda ()
                             (_%K246746%_
                              _%rest246747%_
                              (cons (##fast-call
                                     gx#core-expand-top
                                     _%hd246745%_)
                                    _%r246748%_))))
                          (_%$%E246784246815%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e246749246799%_)
                                 (let ((_%$%e246795246807%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e246749246799%_)))
                                   (let ((_%$%hd246796246810%_
                                          (##car _%$%e246795246807%_))
                                         (_%$%tl246797246812%_
                                          (##cdr _%$%e246795246807%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd246796246810%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd246796246810%_
                                               '%#export))
                                         (_%K246746%_
                                          _%rest246747%_
                                          (cons _%hd246745%_ _%r246748%_))
                                         (_%$%E246794246803%_))))
                                 (_%$%E246794246803%_))))
                          (_%$%E246771246851%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e246749246799%_)
                                 (let ((_%$%e246785246819%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e246749246799%_)))
                                   (let ((_%$%hd246786246822%_
                                          (##car _%$%e246785246819%_))
                                         (_%$%tl246787246824%_
                                          (##cdr _%$%e246785246819%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd246786246822%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd246786246822%_
                                               '%#define-runtime))
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl246787246824%_)
                                             (let ((_%$%e246788246827%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl246787246824%_)))
                                               (let ((_%$%hd246789246830%_
                                                      (##car _%$%e246788246827%_))
                                                     (_%$%tl246790246832%_
                                                      (##cdr _%$%e246788246827%_)))
                                                 (let ((_%id246835%_
                                                        _%$%hd246789246830%_))
                                                   (if (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl246790246832%_)
                                                       (let ((_%$%e246791246837%_
                                                              (##fast-call
                                                               gx#syntax-e
                                                               _%$%tl246790246832%_)))
                                                         (let ((_%$%hd246792246840%_
                                                                (##car _%$%e246791246837%_))
                                                               (_%$%tl246793246842%_
                                                                (##cdr _%$%e246791246837%_)))
                                                           (let* ((_%eid246845%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%hd246792246840%_)
                          (_%props246847%_ _%$%tl246793246842%_))
                     (if (and (##fast-call gx#identifier? _%id246835%_)
                              (##fast-call gx#identifier? _%eid246845%_)
                              (##fast-call gx#stx-list? _%props246847%_)
                              (not (##fast-call gx#stx-null? _%props246847%_)))
                         (let ((_%head246849%_
                                (##fast-call
                                 gx#core-expand-top
                                 (##fast-call
                                  gx#core-cons
                                  '%#define-runtime
                                  (cons _%id246835%_
                                        (cons _%eid246845%_ '()))))))
                           (set! _%pending-types246506%_
                                 (##fast-call
                                  gx#core-bind-head-properties!__%
                                  (##fast-call
                                   gx#resolve-identifier__0
                                   _%id246835%_)
                                  _%props246847%_
                                  _%pending-types246506%_
                                  '#t))
                           (_%K246746%_
                            _%rest246747%_
                            (cons _%head246849%_ _%r246748%_)))
                         (_%$%E246784246815%_)))))
               (_%$%E246784246815%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (_%$%E246784246815%_))
                                         (_%$%E246784246815%_))))
                                 (_%$%E246784246815%_))))
                          (_%$%E246761246893%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e246749246799%_)
                                 (let ((_%$%e246772246855%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e246749246799%_)))
                                   (let ((_%$%hd246773246858%_
                                          (##car _%$%e246772246855%_))
                                         (_%$%tl246774246860%_
                                          (##cdr _%$%e246772246855%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd246773246858%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd246773246858%_
                                               '%#bind-runtime-properties!))
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl246774246860%_)
                                             (let ((_%$%e246775246863%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl246774246860%_)))
                                               (let ((_%$%hd246776246866%_
                                                      (##car _%$%e246775246863%_))
                                                     (_%$%tl246777246868%_
                                                      (##cdr _%$%e246775246863%_)))
                                                 (if (##fast-call
                                                      gx#stx-pair?
                                                      _%$%hd246776246866%_)
                                                     (let ((_%$%e246781246871%_
                                                            (##fast-call
                                                             gx#syntax-e
                                                             _%$%hd246776246866%_)))
                                                       (let ((_%$%hd246782246874%_
                                                              (##car _%$%e246781246871%_))
                                                             (_%$%tl246783246876%_
                                                              (##cdr _%$%e246781246871%_)))
                                                         (let ((_%id246879%_
                                                                _%$%hd246782246874%_))
                                                           (if (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl246783246876%_)
                                                               (if (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            gx#stx-pair?
                            _%$%tl246777246868%_)
                           (let ((_%$%e246778246881%_
                                  (##fast-call
                                   gx#syntax-e
                                   _%$%tl246777246868%_)))
                             (let ((_%$%hd246779246884%_
                                    (##car _%$%e246778246881%_))
                                   (_%$%tl246780246886%_
                                    (##cdr _%$%e246778246881%_)))
                               (let ((_%props246889%_ _%$%hd246779246884%_))
                                 (if (##fast-call
                                      gx#stx-null?
                                      _%$%tl246780246886%_)
                                     (let ((_%bind246891%_
                                            (##fast-call
                                             gx#resolve-identifier__0
                                             _%id246879%_)))
                                       (set! _%pending-types246506%_
                                             (##fast-call
                                              gx#core-bind-head-properties!__0
                                              _%bind246891%_
                                              _%props246889%_
                                              _%pending-types246506%_))
                                       (_%K246746%_
                                        _%rest246747%_
                                        _%r246748%_))
                                     (_%$%E246771246851%_)))))
                           (_%$%E246771246851%_))
                       (_%$%E246771246851%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%E246771246851%_))))
                                             (_%$%E246771246851%_))
                                         (_%$%E246771246851%_))))
                                 (_%$%E246771246851%_))))
                          (_%$%E246751246925%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e246749246799%_)
                                 (let ((_%$%e246762246897%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e246749246799%_)))
                                   (let ((_%$%hd246763246900%_
                                          (##car _%$%e246762246897%_))
                                         (_%$%tl246764246902%_
                                          (##cdr _%$%e246762246897%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd246763246900%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd246763246900%_
                                               '%#define-values))
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl246764246902%_)
                                             (let ((_%$%e246765246905%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl246764246902%_)))
                                               (let ((_%$%hd246766246908%_
                                                      (##car _%$%e246765246905%_))
                                                     (_%$%tl246767246910%_
                                                      (##cdr _%$%e246765246905%_)))
                                                 (let ((_%hd-bind246913%_
                                                        _%$%hd246766246908%_))
                                                   (if (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl246767246910%_)
                                                       (let ((_%$%e246768246915%_
                                                              (##fast-call
                                                               gx#syntax-e
                                                               _%$%tl246767246910%_)))
                                                         (let ((_%$%hd246769246918%_
                                                                (##car _%$%e246768246915%_))
                                                               (_%$%tl246770246920%_
                                                                (##cdr _%$%e246768246915%_)))
                                                           (let ((_%expr246923%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd246769246918%_))
                     (if (##fast-call gx#stx-null? _%$%tl246770246920%_)
                         (if (##fast-call
                              gx#core-bind-values?
                              _%hd-bind246913%_)
                             (begin
                               (##fast-call
                                gx#core-bind-values!__0
                                _%hd-bind246913%_)
                               (_%K246746%_
                                _%rest246747%_
                                (cons _%hd246745%_ _%r246748%_)))
                             (_%$%E246761246893%_))
                         (_%$%E246761246893%_)))))
               (_%$%E246761246893%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (_%$%E246761246893%_))
                                         (_%$%E246761246893%_))))
                                 (_%$%E246761246893%_))))
                          (_%$%E246750246959%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e246749246799%_)
                                 (let ((_%$%e246752246929%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e246749246799%_)))
                                   (let ((_%$%hd246753246932%_
                                          (##car _%$%e246752246929%_))
                                         (_%$%tl246754246934%_
                                          (##cdr _%$%e246752246929%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd246753246932%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd246753246932%_
                                               '%#define-values))
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl246754246934%_)
                                             (let ((_%$%e246755246937%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl246754246934%_)))
                                               (let ((_%$%hd246756246940%_
                                                      (##car _%$%e246755246937%_))
                                                     (_%$%tl246757246942%_
                                                      (##cdr _%$%e246755246937%_)))
                                                 (let ((_%hd-bind246945%_
                                                        _%$%hd246756246940%_))
                                                   (if (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl246757246942%_)
                                                       (let ((_%$%e246758246947%_
                                                              (##fast-call
                                                               gx#syntax-e
                                                               _%$%tl246757246942%_)))
                                                         (let ((_%$%hd246759246950%_
                                                                (##car _%$%e246758246947%_))
                                                               (_%$%tl246760246952%_
                                                                (##cdr _%$%e246758246947%_)))
                                                           (let* ((_%expr246955%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%hd246759246950%_)
                          (_%props246957%_ _%$%tl246760246952%_))
                     (if (and (##fast-call
                               gx#core-bind-values?
                               _%hd-bind246945%_)
                              (##fast-call gx#stx-list? _%props246957%_)
                              (not (##fast-call gx#stx-null? _%props246957%_)))
                         (begin
                           (##fast-call
                            gx#core-bind-values!__0
                            _%hd-bind246945%_)
                           (_%K246746%_
                            (cons (##fast-call
                                   gx#core-cons
                                   '%#bind-runtime-properties!
                                   (cons _%hd-bind246945%_
                                         (cons _%props246957%_ '())))
                                  _%rest246747%_)
                            (cons (##fast-call
                                   gx#core-cons
                                   '%#define-values
                                   (cons _%hd-bind246945%_
                                         (cons _%expr246955%_ '())))
                                  _%r246748%_)))
                         (_%$%E246751246925%_)))))
               (_%$%E246751246925%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (_%$%E246751246925%_))
                                         (_%$%E246751246925%_))))
                                 (_%$%E246751246925%_)))))
                     (_%$%E246750246959%_))))
                (_%expand-body246510%_
                 (lambda (_%rbody246596%_)
                   (let _%lp246598%_ ((_%rest246600%_ _%rbody246596%_)
                                      (_%body246601%_ '()))
                     (let* ((_%$%rest246602246614%_ _%rest246600%_)
                            (_%$%else246605246622%_
                             (lambda () _%body246601%_)))
                       (let ((_%$%K246610246733%_
                              (lambda (_%rest246730%_ _%hd246731%_)
                                (_%lp246598%_
                                 _%rest246730%_
                                 (cons (##unchecked-structure-ref
                                        _%hd246731%_
                                        '1
                                        '#f
                                        '#f)
                                       _%body246601%_))))
                             (_%$%K246607246715%_
                              (lambda (_%rest246626%_ _%hd246627%_)
                                (let* ((_%$%e246628246649%_ _%hd246627%_)
                                       (_%$%E246644246653%_
                                        (lambda ()
                                          (_%lp246598%_
                                           _%rest246626%_
                                           (cons (##fast-call
                                                  gx#core-expand-expression
                                                  _%hd246627%_)
                                                 _%body246601%_))))
                                       (_%$%E246640246667%_
                                        (lambda ()
                                          (if (##fast-call
                                               gx#stx-pair?
                                               _%$%e246628246649%_)
                                              (let ((_%$%e246645246657%_
                                                     (##fast-call
                                                      gx#syntax-e
                                                      _%$%e246628246649%_)))
                                                (let ((_%$%hd246646246660%_
                                                       (##car _%$%e246645246657%_))
                                                      (_%$%tl246647246662%_
                                                       (##cdr _%$%e246645246657%_)))
                                                  (let ((_%form246665%_
                                                         _%$%hd246646246660%_))
                                                    (if (##fast-call
                                                         gx#core-bound-identifier?__%
                                                         _%form246665%_
                                                         gx#special-form-binding?)
                                                        (_%lp246598%_
                                                         _%rest246626%_
                                                         (cons _%hd246627%_
                                                               _%body246601%_))
                                                        (_%$%E246644246653%_)))))
                                              (_%$%E246644246653%_))))
                                       (_%$%E246630246679%_
                                        (lambda ()
                                          (if (##fast-call
                                               gx#stx-pair?
                                               _%$%e246628246649%_)
                                              (let ((_%$%e246641246671%_
                                                     (##fast-call
                                                      gx#syntax-e
                                                      _%$%e246628246649%_)))
                                                (let ((_%$%hd246642246674%_
                                                       (##car _%$%e246641246671%_))
                                                      (_%$%tl246643246676%_
                                                       (##cdr _%$%e246641246671%_)))
                                                  (if (and (##fast-call
                                                            gx#identifier?
                                                            _%$%hd246642246674%_)
                                                           (##fast-call
                                                            gx#core-identifier=?
                                                            _%$%hd246642246674%_
                                                            '%#export))
                                                      (_%lp246598%_
                                                       _%rest246626%_
                                                       (cons (gx#core-expand-export%__0
                                                              _%hd246627%_)
                                                             _%body246601%_))
                                                      (_%$%E246640246667%_))))
                                              (_%$%E246640246667%_))))
                                       (_%$%E246629246711%_
                                        (lambda ()
                                          (if (##fast-call
                                               gx#stx-pair?
                                               _%$%e246628246649%_)
                                              (let ((_%$%e246631246683%_
                                                     (##fast-call
                                                      gx#syntax-e
                                                      _%$%e246628246649%_)))
                                                (let ((_%$%hd246632246686%_
                                                       (##car _%$%e246631246683%_))
                                                      (_%$%tl246633246688%_
                                                       (##cdr _%$%e246631246683%_)))
                                                  (if (and (##fast-call
                                                            gx#identifier?
                                                            _%$%hd246632246686%_)
                                                           (##fast-call
                                                            gx#core-identifier=?
                                                            _%$%hd246632246686%_
                                                            '%#define-values))
                                                      (if (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl246633246688%_)
                                                          (let ((_%$%e246634246691%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#syntax-e _%$%tl246633246688%_)))
                    (let ((_%$%hd246635246694%_ (##car _%$%e246634246691%_))
                          (_%$%tl246636246696%_ (##cdr _%$%e246634246691%_)))
                      (let ((_%hd-bind246699%_ _%$%hd246635246694%_))
                        (if (##fast-call gx#stx-pair? _%$%tl246636246696%_)
                            (let ((_%$%e246637246701%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl246636246696%_)))
                              (let ((_%$%hd246638246704%_
                                     (##car _%$%e246637246701%_))
                                    (_%$%tl246639246706%_
                                     (##cdr _%$%e246637246701%_)))
                                (let ((_%expr246709%_ _%$%hd246638246704%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl246639246706%_)
                                      (_%lp246598%_
                                       _%rest246626%_
                                       (cons (##fast-call
                                              gx#core-quote-syntax__1
                                              (gx#core-list
                                               '%#define-values
                                               (##fast-call
                                                gx#core-quote-bind-values
                                                _%hd-bind246699%_)
                                               (##fast-call
                                                gx#core-expand-expression
                                                _%expr246709%_))
                                              (##fast-call
                                               gx#stx-source
                                               _%hd246627%_))
                                             _%body246601%_))
                                      (_%$%E246630246679%_)))))
                            (_%$%E246630246679%_)))))
                  (_%$%E246630246679%_))
              (_%$%E246630246679%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%$%E246630246679%_)))))
                                  (_%$%E246629246711%_)))))
                         (if (pair? _%$%rest246602246614%_)
                             (let ((_%$%tl246612246738%_
                                    (##cdr _%$%rest246602246614%_))
                                   (_%$%hd246611246736%_
                                    (##car _%$%rest246602246614%_)))
                               (if (##structure-direct-instance-of?
                                    _%$%hd246611246736%_
                                    'gx#expanded-export::t)
                                   (let ((_%hd246741%_ _%$%hd246611246736%_)
                                         (_%rest246743%_ _%$%tl246612246738%_))
                                     (_%$%K246610246733%_
                                      _%rest246743%_
                                      _%hd246741%_))
                                   (let ((_%hd246723%_ _%$%hd246611246736%_)
                                         (_%rest246725%_ _%$%tl246612246738%_))
                                     (_%$%K246607246715%_
                                      _%rest246725%_
                                      _%hd246723%_))))
                             (_%$%else246605246622%_)))))))
                (_%expand-exports246511%_
                 (lambda (_%rbody246530%_)
                   (let _%lp246532%_ ((_%rest246534%_ _%rbody246530%_)
                                      (_%r246535%_ '()))
                     (let* ((_%$%rest246536246544%_ _%rest246534%_)
                            (_%$%else246538246552%_
                             (lambda () (reverse _%r246535%_)))
                            (_%$%K246540246584%_
                             (lambda (_%rest246555%_ _%hd246556%_)
                               (let* ((_%$%e246557246564%_ _%hd246556%_)
                                      (_%$%E246559246568%_
                                       (lambda ()
                                         (_%lp246532%_
                                          _%rest246555%_
                                          (cons _%hd246556%_ _%r246535%_))))
                                      (_%$%E246558246580%_
                                       (lambda ()
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%e246557246564%_)
                                             (let ((_%$%e246560246572%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%e246557246564%_)))
                                               (let ((_%$%hd246561246575%_
                                                      (##car _%$%e246560246572%_))
                                                     (_%$%tl246562246577%_
                                                      (##cdr _%$%e246560246572%_)))
                                                 (if (and (##fast-call
                                                           gx#identifier?
                                                           _%$%hd246561246575%_)
                                                          (##fast-call
                                                           gx#core-identifier=?
                                                           _%$%hd246561246575%_
                                                           '%#export))
                                                     (_%lp246532%_
                                                      _%rest246555%_
                                                      (cons (##structure
                                                             gx#expanded-export::t
                                                             (gx#core-expand-export%__0
                                                              _%hd246556%_))
                                                            _%r246535%_))
                                                     (_%$%E246559246568%_))))
                                             (_%$%E246559246568%_)))))
                                 (_%$%E246558246580%_)))))
                       (if (pair? _%$%rest246536246544%_)
                           (let ((_%$%hd246541246587%_
                                  (##car _%$%rest246536246544%_))
                                 (_%$%tl246542246589%_
                                  (##cdr _%$%rest246536246544%_)))
                             (let* ((_%hd246592%_ _%$%hd246541246587%_)
                                    (_%rest246594%_ _%$%tl246542246589%_))
                               (_%$%K246540246584%_
                                _%rest246594%_
                                _%hd246592%_)))
                           (_%$%else246538246552%_))))))
                (_%postpone-body246512%_
                 (lambda (_%heads246516%_)
                   (let ((_%ctx246518%_ (gx#current-expander-context))
                         (_%path246519%_ (gx#current-expander-path))
                         (_%local-index246520%_ (gx#current-local-index)))
                     (lambda ()
                       (##fast-call
                        call-with-parameters__1
                        (lambda ()
                          (##fast-call
                           call-with-parameters__1
                           (lambda ()
                             (##fast-call
                              call-with-parameters__1
                              (lambda ()
                                (##fast-call
                                 call-with-parameters__1
                                 (lambda ()
                                   (##fast-call
                                    call-with-parameters__1
                                    (lambda ()
                                      (##fast-call
                                       call-with-parameters__1
                                       (lambda ()
                                         (##fast-call
                                          call-with-parameters__1
                                          (lambda ()
                                            (gx#core-finish-imports!
                                             _%ctx246518%_)
                                            (_%expand-body246510%_
                                             _%heads246516%_))
                                          gx#current-local-index
                                          _%local-index246520%_))
                                       gx#current-export-expander-phi
                                       '#f))
                                    gx#current-import-expander-phi
                                    '#f))
                                 gx#current-expander-phi
                                 '0))
                              gx#current-expander-marks
                              '()))
                           gx#current-expander-path
                           _%path246519%_))
                        gx#current-expander-context
                        _%ctx246518%_))))))
        (let ((_%heads246514%_
               (##fast-call
                gx#core-expand-block__%
                (cons '%#begin-module _%body246503%_)
                _%expand-special246509%_
                '#f
                values)))
          (##fast-call gx#core-bind-pending-types! _%pending-types246506%_)
          (if _%postpone?246504%_
              (_%postpone-body246512%_
               (_%expand-exports246511%_ _%heads246514%_))
              (begin
                (if (gx#current-expander-postpone-bodies?)
                    (gx#core-finish-imports! (gx#current-expander-context))
                    '#!void)
                (_%expand-body246510%_ _%heads246514%_)))))))
  (define gx#core-expand-module-body__0
    (lambda (_%body246966%_)
      (let ((_%postpone?246968%_ '#f))
        (gx#core-expand-module-body__% _%body246966%_ _%postpone?246968%_))))
  (define gx#core-expand-module-body
    (lambda (_g249657_ #!optional (_g249658_ '#!missing-argument))
      (cond ((##eq? _g249658_ '#!missing-argument)
             (gx#core-expand-module-body__0 _g249657_))
            (else (gx#core-expand-module-body__% _g249657_ _g249658_)))))
  (define gx#core-expand-import/export
    (lambda (_%stx246343%_
             _%expanded?246344%_
             _%method246345%_
             _%current-phi246346%_
             _%expand1246347%_)
      (letrec ((_%K246349%_
                (lambda (_%rest246469%_ _%r246470%_)
                  (let* ((_%$%e246471246478%_ _%rest246469%_)
                         (_%$%E246473246482%_ (lambda () _%r246470%_))
                         (_%$%E246472246498%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e246471246478%_)
                                (let ((_%$%e246474246486%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e246471246478%_)))
                                  (let ((_%$%hd246475246489%_
                                         (##car _%$%e246474246486%_))
                                        (_%$%tl246476246491%_
                                         (##cdr _%$%e246474246486%_)))
                                    (let* ((_%hd246494%_ _%$%hd246475246489%_)
                                           (_%rest246496%_
                                            _%$%tl246476246491%_))
                                      (_%step246350%_
                                       _%hd246494%_
                                       _%rest246496%_
                                       _%r246470%_))))
                                (_%$%E246473246482%_)))))
                    (_%$%E246472246498%_))))
               (_%step246350%_
                (lambda (_%hd246383%_ _%rest246384%_ _%r246385%_)
                  (let* ((_%$%e246386246404%_ _%hd246383%_)
                         (_%$%E246399246408%_
                          (lambda ()
                            (if (_%expanded?246344%_
                                 (##fast-call gx#stx-e _%hd246383%_))
                                (_%K246349%_
                                 _%rest246384%_
                                 (cons (##fast-call gx#stx-e _%hd246383%_)
                                       _%r246385%_))
                                (_%expand1246347%_
                                 _%hd246383%_
                                 _%K246349%_
                                 _%rest246384%_
                                 _%r246385%_))))
                         (_%$%E246395246424%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e246386246404%_)
                                (let ((_%$%e246400246412%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e246386246404%_)))
                                  (let ((_%$%hd246401246415%_
                                         (##car _%$%e246400246412%_))
                                        (_%$%tl246402246417%_
                                         (##cdr _%$%e246400246412%_)))
                                    (let* ((_%macro246420%_
                                            _%$%hd246401246415%_)
                                           (_%body246422%_
                                            _%$%tl246402246417%_))
                                      (if (##fast-call
                                           gx#core-bound-identifier?__%
                                           _%macro246420%_
                                           gx#syntax-binding?)
                                          (_%K246349%_
                                           (cons (##fast-call
                                                  gx#core-apply-expander__%
                                                  (##fast-call
                                                   gx#syntax-local-e__0
                                                   _%macro246420%_)
                                                  _%hd246383%_
                                                  _%method246345%_)
                                                 _%rest246384%_)
                                           _%r246385%_)
                                          (_%$%E246399246408%_)))))
                                (_%$%E246399246408%_))))
                         (_%$%E246388246438%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e246386246404%_)
                                (let ((_%$%e246396246428%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e246386246404%_)))
                                  (let ((_%$%hd246397246431%_
                                         (##car _%$%e246396246428%_))
                                        (_%$%tl246398246433%_
                                         (##cdr _%$%e246396246428%_)))
                                    (if (eq? (##fast-call
                                              gx#stx-e
                                              _%$%hd246397246431%_)
                                             'begin:)
                                        (let ((_%body246436%_
                                               _%$%tl246398246433%_))
                                          (_%K246349%_
                                           (##fast-call
                                            gx#stx-foldr
                                            cons
                                            _%rest246384%_
                                            _%body246436%_)
                                           _%r246385%_))
                                        (_%$%E246395246424%_))))
                                (_%$%E246395246424%_))))
                         (_%$%E246387246465%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e246386246404%_)
                                (let ((_%$%e246389246442%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e246386246404%_)))
                                  (let ((_%$%hd246390246445%_
                                         (##car _%$%e246389246442%_))
                                        (_%$%tl246391246447%_
                                         (##cdr _%$%e246389246442%_)))
                                    (if (eq? (##fast-call
                                              gx#stx-e
                                              _%$%hd246390246445%_)
                                             'phi:)
                                        (if (##fast-call
                                             gx#stx-pair?
                                             _%$%tl246391246447%_)
                                            (let ((_%$%e246392246450%_
                                                   (##fast-call
                                                    gx#syntax-e
                                                    _%$%tl246391246447%_)))
                                              (let ((_%$%hd246393246453%_
                                                     (##car _%$%e246392246450%_))
                                                    (_%$%tl246394246455%_
                                                     (##cdr _%$%e246392246450%_)))
                                                (let* ((_%dphi246458%_
                                                        _%$%hd246393246453%_)
                                                       (_%body246460%_
                                                        _%$%tl246394246455%_))
                                                  (if (##fast-call
                                                       gx#stx-fixnum?
                                                       _%dphi246458%_)
                                                      (let ((_%rbody246463%_
                                                             (##fast-call
                                                              call-with-parameters__1
                                                              (lambda ()
                                                                (_%K246349%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%body246460%_
                         '()))
                      _%current-phi246346%_
                      (fx+ (##fast-call gx#stx-e _%dphi246458%_)
                           (_%current-phi246346%_)))))
                (_%K246349%_
                 _%rest246384%_
                 (append _%rbody246463%_ _%r246385%_)))
              (_%$%E246388246438%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (_%$%E246388246438%_))
                                        (_%$%E246388246438%_))))
                                (_%$%E246388246438%_)))))
                    (_%$%E246387246465%_)))))
        (let* ((_%$%e246351246358%_ _%stx246343%_)
               (_%$%E246353246362%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e246351246358%_)))
               (_%$%E246352246379%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e246351246358%_)
                      (let ((_%$%e246354246366%_
                             (##fast-call gx#syntax-e _%$%e246351246358%_)))
                        (let ((_%$%hd246355246369%_
                               (##car _%$%e246354246366%_))
                              (_%$%tl246356246371%_
                               (##cdr _%$%e246354246366%_)))
                          (let ((_%body246374%_ _%$%tl246356246371%_))
                            (if (_%current-phi246346%_)
                                (_%K246349%_ _%body246374%_ '())
                                (##fast-call
                                 call-with-parameters__1
                                 (lambda () (_%K246349%_ _%body246374%_ '()))
                                 _%current-phi246346%_
                                 (gx#current-expander-phi))))))
                      (_%$%E246353246362%_)))))
          (_%$%E246352246379%_)))))
  (define gx#core-expand-import%__%
    (lambda (_%stx245993%_ _%internal-expand?245994%_)
      (letrec ((_%expand1245996%_
                (lambda (_%hd246315%_ _%K246316%_ _%rest246317%_ _%r246318%_)
                  (if (gx#core-bound-module? _%hd246315%_)
                      (_%import1245997%_
                       (##fast-call gx#syntax-local-e__0 _%hd246315%_)
                       _%K246316%_
                       _%rest246317%_
                       _%r246318%_)
                      (if (gx#core-library-module-path? _%hd246315%_)
                          (_%import1245997%_
                           (gx#import-module__0
                            (gx#core-resolve-library-module-path__0
                             _%hd246315%_))
                           _%K246316%_
                           _%rest246317%_
                           _%r246318%_)
                          (if (gx#core-library-relative-module-path?
                               _%hd246315%_)
                              (_%import1245997%_
                               (gx#import-module__0
                                (gx#core-resolve-library-relative-module-path
                                 _%hd246315%_))
                               _%K246316%_
                               _%rest246317%_
                               _%r246318%_)
                              (let ((_%e246324%_
                                     (##fast-call gx#stx-e _%hd246315%_)))
                                (if (pair? _%e246324%_)
                                    (let ((_%$e246327%_
                                           (##fast-call
                                            gx#stx-e
                                            (##car _%e246324%_))))
                                      (if (eq? 'spec: _%$e246327%_)
                                          (_%import-spec246000%_
                                           _%hd246315%_
                                           _%K246316%_
                                           _%rest246317%_
                                           _%r246318%_)
                                          (if (eq? 'in: _%$e246327%_)
                                              (_%import-submodule245998%_
                                               _%hd246315%_
                                               _%K246316%_
                                               _%rest246317%_
                                               _%r246318%_)
                                              (if (eq? 'runtime: _%$e246327%_)
                                                  (_%import-runtime245999%_
                                                   _%hd246315%_
                                                   _%K246316%_
                                                   _%rest246317%_
                                                   _%r246318%_)
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Bad syntax; illegal import"
                                                   _%stx245993%_
                                                   _%hd246315%_)))))
                                    (if (string? _%e246324%_)
                                        (_%import1245997%_
                                         (gx#import-module__0
                                          (gx#core-resolve-module-path__%
                                           _%hd246315%_
                                           (##fast-call
                                            gx#stx-source
                                            _%stx245993%_)))
                                         _%K246316%_
                                         _%rest246317%_
                                         _%r246318%_)
                                        (if (##structure-instance-of?
                                             _%e246324%_
                                             'gx#module-context::t)
                                            (_%K246316%_
                                             _%rest246317%_
                                             (cons _%e246324%_ _%r246318%_))
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; illegal import"
                                             _%stx245993%_
                                             _%hd246315%_))))))))))
               (_%import1245997%_
                (lambda (_%ctx246304%_ _%K246305%_ _%rest246306%_ _%r246307%_)
                  (let ((_%dphi246309%_
                         (fx- (gx#current-import-expander-phi)
                              (gx#current-expander-phi))))
                    (_%K246305%_
                     _%rest246306%_
                     (cons (##structure
                            gx#import-set::t
                            _%ctx246304%_
                            _%dphi246309%_
                            (map (lambda (_%$%g246310246312%_)
                                   (gx#core-module-export->import__%
                                    _%$%g246310246312%_
                                    '#f
                                    _%dphi246309%_))
                                 (##unchecked-structure-ref
                                  _%ctx246304%_
                                  '9
                                  '#f
                                  '#f)))
                           _%r246307%_)))))
               (_%import-submodule245998%_
                (lambda (_%hd246271%_ _%K246272%_ _%rest246273%_ _%r246274%_)
                  (let* ((_%$%e246275246282%_ _%hd246271%_)
                         (_%$%E246277246286%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid syntax-case clause"
                             _%$%e246275246282%_)))
                         (_%$%E246276246300%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e246275246282%_)
                                (let ((_%$%e246278246290%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e246275246282%_)))
                                  (let ((_%$%hd246279246293%_
                                         (##car _%$%e246278246290%_))
                                        (_%$%tl246280246295%_
                                         (##cdr _%$%e246278246290%_)))
                                    (let ((_%spath246298%_
                                           _%$%tl246280246295%_))
                                      (_%import1245997%_
                                       (_%import-spec-source246001%_
                                        _%spath246298%_)
                                       _%K246272%_
                                       _%rest246273%_
                                       _%r246274%_))))
                                (_%$%E246277246286%_)))))
                    (_%$%E246276246300%_))))
               (_%import-runtime245999%_
                (lambda (_%hd246238%_ _%K246239%_ _%rest246240%_ _%r246241%_)
                  (let* ((_%$%e246242246249%_ _%hd246238%_)
                         (_%$%E246244246253%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid syntax-case clause"
                             _%$%e246242246249%_)))
                         (_%$%E246243246267%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e246242246249%_)
                                (let ((_%$%e246245246257%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e246242246249%_)))
                                  (let ((_%$%hd246246246260%_
                                         (##car _%$%e246245246257%_))
                                        (_%$%tl246247246262%_
                                         (##cdr _%$%e246245246257%_)))
                                    (let ((_%spath246265%_
                                           _%$%tl246247246262%_))
                                      (_%K246239%_
                                       _%rest246240%_
                                       (cons (_%import-spec-source246001%_
                                              _%spath246265%_)
                                             _%r246241%_)))))
                                (_%$%E246244246253%_)))))
                    (_%$%E246243246267%_))))
               (_%import-spec246000%_
                (lambda (_%hd246076%_ _%K246077%_ _%rest246078%_ _%r246079%_)
                  (let* ((_%$%e246080246097%_ _%hd246076%_)
                         (_%$%E246089246101%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid syntax-case clause"
                             _%$%e246080246097%_)))
                         (_%$%E246082246212%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e246080246097%_)
                                (let ((_%$%e246090246105%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e246080246097%_)))
                                  (let ((_%$%hd246091246108%_
                                         (##car _%$%e246090246105%_))
                                        (_%$%tl246092246110%_
                                         (##cdr _%$%e246090246105%_)))
                                    (if (##fast-call
                                         gx#stx-pair?
                                         _%$%tl246092246110%_)
                                        (let ((_%$%e246093246113%_
                                               (##fast-call
                                                gx#syntax-e
                                                _%$%tl246092246110%_)))
                                          (let ((_%$%hd246094246116%_
                                                 (##car _%$%e246093246113%_))
                                                (_%$%tl246095246118%_
                                                 (##cdr _%$%e246093246113%_)))
                                            (let* ((_%path246121%_
                                                    _%$%hd246094246116%_)
                                                   (_%specs246123%_
                                                    _%$%tl246095246118%_))
                                              (let ((_%src-ctx246125%_
                                                     (_%import-spec-source246001%_
                                                      _%path246121%_))
                                                    (_%exports246126%_
                                                     (##fast-call
                                                      make-hash-table__%
                                                      '#f
                                                      absent-value
                                                      absent-value
                                                      absent-value
                                                      absent-value
                                                      absent-value
                                                      absent-value
                                                      absent-value))
                                                    (_%specs246127%_
                                                     (##fast-call
                                                      gx#syntax->list
                                                      _%specs246123%_)))
                                                (for-each
                                                 (lambda (_%out246129%_)
                                                   (##fast-call
                                                    hash-put!
                                                    _%exports246126%_
                                                    (cons (##unchecked-structure-ref
                                                           _%out246129%_
                                                           '3
                                                           '#f
                                                           '#f)
                                                          (##unchecked-structure-ref
                                                           _%out246129%_
                                                           '4
                                                           '#f
                                                           '#f))
                                                    _%out246129%_))
                                                 (##unchecked-structure-ref
                                                  _%src-ctx246125%_
                                                  '9
                                                  '#f
                                                  '#f))
                                                (_%K246077%_
                                                 _%rest246078%_
                                                 (##fast-call
                                                  foldl__0
                                                  (lambda (_%spec246131%_
                                                           _%r246132%_)
                                                    (let* ((_%$%e246133246149%_
                                                            _%spec246131%_)
                                                           (_%$%E246135246153%_
                                                            (lambda ()
                                                              (gx#raise-syntax-error
                                                               '#f
                                                               '"Bad syntax; invalid syntax-case clause"
                                                               _%$%e246133246149%_)))
                                                           (_%$%E246134246208%_
                                                            (lambda ()
                                                              (if (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           gx#stx-pair?
                           _%$%e246133246149%_)
                          (let ((_%$%e246136246157%_
                                 (##fast-call
                                  gx#syntax-e
                                  _%$%e246133246149%_)))
                            (let ((_%$%hd246137246160%_
                                   (##car _%$%e246136246157%_))
                                  (_%$%tl246138246162%_
                                   (##cdr _%$%e246136246157%_)))
                              (let ((_%phi246165%_ _%$%hd246137246160%_))
                                (if (##fast-call
                                     gx#stx-pair?
                                     _%$%tl246138246162%_)
                                    (let ((_%$%e246139246167%_
                                           (##fast-call
                                            gx#syntax-e
                                            _%$%tl246138246162%_)))
                                      (let ((_%$%hd246140246170%_
                                             (##car _%$%e246139246167%_))
                                            (_%$%tl246141246172%_
                                             (##cdr _%$%e246139246167%_)))
                                        (let ((_%name246175%_
                                               _%$%hd246140246170%_))
                                          (if (##fast-call
                                               gx#stx-pair?
                                               _%$%tl246141246172%_)
                                              (let ((_%$%e246142246177%_
                                                     (##fast-call
                                                      gx#syntax-e
                                                      _%$%tl246141246172%_)))
                                                (let ((_%$%hd246143246180%_
                                                       (##car _%$%e246142246177%_))
                                                      (_%$%tl246144246182%_
                                                       (##cdr _%$%e246142246177%_)))
                                                  (let ((_%src-phi246185%_
                                                         _%$%hd246143246180%_))
                                                    (if (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl246144246182%_)
                                                        (let ((_%$%e246145246187%_
                                                               (##fast-call
                                                                gx#syntax-e
                                                                _%$%tl246144246182%_)))
                                                          (let ((_%$%hd246146246190%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e246145246187%_))
                        (_%$%tl246147246192%_ (##cdr _%$%e246145246187%_)))
                    (let ((_%src-name246195%_ _%$%hd246146246190%_))
                      (if (##fast-call gx#stx-null? _%$%tl246147246192%_)
                          (if (and (##fast-call
                                    gx#stx-fixnum?
                                    _%src-phi246185%_)
                                   (##fast-call
                                    gx#identifier?
                                    _%src-name246195%_)
                                   (##fast-call gx#stx-fixnum? _%phi246165%_)
                                   (##fast-call gx#identifier? _%name246175%_))
                              (let ((_%src-phi246197%_
                                     (##fast-call gx#stx-e _%src-phi246185%_))
                                    (_%src-name246198%_
                                     (##fast-call
                                      gx#core-identifier-key
                                      _%src-name246195%_))
                                    (_%phi246199%_
                                     (##fast-call gx#stx-e _%phi246165%_))
                                    (_%name246200%_
                                     (##fast-call
                                      gx#core-identifier-key
                                      _%name246175%_)))
                                (let ((_%$e246202%_
                                       (##fast-call
                                        hash-get
                                        _%exports246126%_
                                        (cons _%src-phi246197%_
                                              _%src-name246198%_))))
                                  (if _%$e246202%_
                                      (let ((_%out246205%_ _%$e246202%_))
                                        (cons (gx#core-module-export->import__%
                                               _%out246205%_
                                               _%name246200%_
                                               (fx- _%phi246199%_
                                                    _%src-phi246197%_))
                                              _%r246132%_))
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; no matching export"
                                       _%stx245993%_
                                       _%hd246076%_))))
                              (_%$%E246135246153%_))
                          (_%$%E246135246153%_)))))
                (_%$%E246135246153%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%$%E246135246153%_)))))
                                    (_%$%E246135246153%_)))))
                          (_%$%E246135246153%_)))))
              (_%$%E246134246208%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  _%r246079%_
                                                  _%specs246127%_))))))
                                        (_%$%E246089246101%_))))
                                (_%$%E246089246101%_))))
                         (_%$%E246081246234%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e246080246097%_)
                                (let ((_%$%e246083246216%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e246080246097%_)))
                                  (let ((_%$%hd246084246219%_
                                         (##car _%$%e246083246216%_))
                                        (_%$%tl246085246221%_
                                         (##cdr _%$%e246083246216%_)))
                                    (if (##fast-call
                                         gx#stx-pair?
                                         _%$%tl246085246221%_)
                                        (let ((_%$%e246086246224%_
                                               (##fast-call
                                                gx#syntax-e
                                                _%$%tl246085246221%_)))
                                          (let ((_%$%hd246087246227%_
                                                 (##car _%$%e246086246224%_))
                                                (_%$%tl246088246229%_
                                                 (##cdr _%$%e246086246224%_)))
                                            (let ((_%path246232%_
                                                   _%$%hd246087246227%_))
                                              (if (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl246088246229%_)
                                                  (_%K246077%_
                                                   _%rest246078%_
                                                   (cons (_%import-spec-source246001%_
                                                          _%path246232%_)
                                                         _%r246079%_))
                                                  (_%$%E246082246212%_)))))
                                        (_%$%E246082246212%_))))
                                (_%$%E246082246212%_)))))
                    (_%$%E246081246234%_))))
               (_%import-spec-source246001%_
                (lambda (_%spath246074%_)
                  (gx#core-import-nested-module
                   _%spath246074%_
                   _%stx245993%_)))
               (_%import!246002%_
                (lambda (_%rbody246015%_)
                  (letrec* ((_%current-ctx246017%_
                             (gx#current-expander-context))
                            (_%deps246022%_ (make-hash-table-eq))
                            (_%bind!246023%_
                             (lambda (_%hd246072%_)
                               (gx#core-bind-import!__1
                                _%hd246072%_
                                _%current-ctx246017%_))))
                    (let _%lp246025%_ ((_%rest246027%_ _%rbody246015%_)
                                       (_%body246028%_ '()))
                      (let* ((_%$%rest246029246037%_ _%rest246027%_)
                             (_%$%else246031246048%_
                              (lambda ()
                                (if (##structure-instance-of?
                                     _%current-ctx246017%_
                                     'gx#module-context::t)
                                    (##unchecked-structure-set!
                                     _%current-ctx246017%_
                                     (##fast-call
                                      foldl__0
                                      cons
                                      (##unchecked-structure-ref
                                       _%current-ctx246017%_
                                       '8
                                       '#f
                                       '#f)
                                      _%body246028%_)
                                     '8
                                     '#f
                                     '#f)
                                    '#!void)
                                (##fast-call
                                 hash-for-each
                                 (lambda (_%ctx246045%_ _%_246046%_)
                                   (gx#eval-module _%ctx246045%_))
                                 _%deps246022%_)
                                _%body246028%_))
                             (_%$%K246033246060%_
                              (lambda (_%rest246051%_ _%hd246052%_)
                                (if (##structure-direct-instance-of?
                                     _%hd246052%_
                                     'gx#module-import::t)
                                    (let ()
                                      (_%bind!246023%_ _%hd246052%_)
                                      (if (and (fxpositive?
                                                (##unchecked-structure-ref
                                                 _%hd246052%_
                                                 '3
                                                 '#f
                                                 '#f))
                                               (fxzero? (##unchecked-structure-ref
                                                         (##unchecked-structure-ref
                                                          _%hd246052%_
                                                          '1
                                                          '#f
                                                          '#f)
                                                         '3
                                                         '#f
                                                         '#f)))
                                          (##fast-call
                                           hash-put!
                                           _%deps246022%_
                                           (##unchecked-structure-ref
                                            (##unchecked-structure-ref
                                             _%hd246052%_
                                             '1
                                             '#f
                                             '#f)
                                            '1
                                            '#f
                                            '#f)
                                           '#t)
                                          '#!void))
                                    (if (##structure-direct-instance-of?
                                         _%hd246052%_
                                         'gx#import-set::t)
                                        (let ()
                                          (for-each
                                           _%bind!246023%_
                                           (##unchecked-structure-ref
                                            _%hd246052%_
                                            '3
                                            '#f
                                            '#f))
                                          (if (fxpositive?
                                               (##unchecked-structure-ref
                                                _%hd246052%_
                                                '2
                                                '#f
                                                '#f))
                                              (##fast-call
                                               hash-put!
                                               _%deps246022%_
                                               (##unchecked-structure-ref
                                                _%hd246052%_
                                                '1
                                                '#f
                                                '#f)
                                               '#t)
                                              '#!void))
                                        (let ((_%$e246056%_
                                               (##structure-instance-of?
                                                _%hd246052%_
                                                'gx#module-context::t)))
                                          (if _%$e246056%_
                                              _%$e246056%_
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Unexpected import"
                                               _%stx245993%_
                                               _%hd246052%_)))))
                                (_%lp246025%_
                                 _%rest246051%_
                                 (cons _%hd246052%_ _%body246028%_)))))
                        (if (pair? _%$%rest246029246037%_)
                            (let ((_%$%hd246034246063%_
                                   (##car _%$%rest246029246037%_))
                                  (_%$%tl246035246065%_
                                   (##cdr _%$%rest246029246037%_)))
                              (let* ((_%hd246068%_ _%$%hd246034246063%_)
                                     (_%rest246070%_ _%$%tl246035246065%_))
                                (_%$%K246033246060%_
                                 _%rest246070%_
                                 _%hd246068%_)))
                            (_%$%else246031246048%_)))))))
               (_%expanded-import?246003%_
                (lambda (_%e246007%_)
                  (let ((_%$e246009%_
                         (##structure-direct-instance-of?
                          _%e246007%_
                          'gx#import-set::t)))
                    (if _%$e246009%_
                        _%$e246009%_
                        (let ((_%$e246012%_
                               (##structure-direct-instance-of?
                                _%e246007%_
                                'gx#module-import::t)))
                          (if _%$e246012%_
                              _%$e246012%_
                              (##structure-instance-of?
                               _%e246007%_
                               'gx#module-context::t))))))))
        (let ((_%rbody246005%_
               (gx#core-expand-import/export
                _%stx245993%_
                _%expanded-import?246003%_
                'apply-import-expander
                gx#current-import-expander-phi
                _%expand1245996%_)))
          (if _%internal-expand?245994%_
              (reverse _%rbody246005%_)
              (##fast-call
               gx#core-quote-syntax__1
               (##fast-call
                gx#core-cons
                '%#import
                (_%import!246002%_ _%rbody246005%_))
               (##fast-call gx#stx-source _%stx245993%_)))))))
  (define gx#core-expand-import%__0
    (lambda (_%stx246336%_)
      (let ((_%internal-expand?246338%_ '#f))
        (gx#core-expand-import%__% _%stx246336%_ _%internal-expand?246338%_))))
  (define gx#core-expand-import%
    (lambda (_g249659_ #!optional (_g249660_ '#!missing-argument))
      (cond ((##eq? _g249660_ '#!missing-argument)
             (gx#core-expand-import%__0 _g249659_))
            (else (gx#core-expand-import%__% _g249659_ _g249660_)))))
  (define gx#core-import-nested-module
    (lambda (_%spath245920%_ _%where245921%_)
      (let* ((_%$%e245922245929%_ _%spath245920%_)
             (_%$%E245924245933%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e245922245929%_)))
             (_%$%E245923245988%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e245922245929%_)
                    (let ((_%$%e245925245937%_
                           (##fast-call gx#syntax-e _%$%e245922245929%_)))
                      (let ((_%$%hd245926245940%_ (##car _%$%e245925245937%_))
                            (_%$%tl245927245942%_ (##cdr _%$%e245925245937%_)))
                        (let* ((_%origin245945%_ _%$%hd245926245940%_)
                               (_%sub245947%_ _%$%tl245927245942%_)
                               (_%origin-ctx245949%_
                                (if (##fast-call
                                     gx#stx-false?
                                     _%origin245945%_)
                                    (gx#current-expander-context)
                                    (gx#import-module__0 _%origin245945%_))))
                          (let _%lp245951%_ ((_%rest245953%_ _%sub245947%_)
                                             (_%ctx245954%_
                                              _%origin-ctx245949%_))
                            (let* ((_%$%e245955245962%_ _%rest245953%_)
                                   (_%$%E245957245966%_
                                    (lambda () _%ctx245954%_))
                                   (_%$%E245956245984%_
                                    (lambda ()
                                      (if (##fast-call
                                           gx#stx-pair?
                                           _%$%e245955245962%_)
                                          (let ((_%$%e245958245970%_
                                                 (##fast-call
                                                  gx#syntax-e
                                                  _%$%e245955245962%_)))
                                            (let ((_%$%hd245959245973%_
                                                   (##car _%$%e245958245970%_))
                                                  (_%$%tl245960245975%_
                                                   (##cdr _%$%e245958245970%_)))
                                              (let* ((_%id245978%_
                                                      _%$%hd245959245973%_)
                                                     (_%rest245980%_
                                                      _%$%tl245960245975%_)
                                                     (_%bind245982%_
                                                      (##fast-call
                                                       gx#resolve-identifier__%
                                                       _%id245978%_
                                                       '0
                                                       _%ctx245954%_)))
                                                (if (and (##structure-direct-instance-of?
                                                          _%bind245982%_
                                                          'gx#syntax-binding::t)
                                                         (##structure-instance-of?
                                                          (##unchecked-structure-ref
                                                           _%bind245982%_
                                                           '5
                                                           '#f
                                                           '#f)
                                                          'gx#module-context::t))
                                                    '#!void
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; not bound as module"
                                                     _%where245921%_
                                                     _%spath245920%_
                                                     _%id245978%_))
                                                (_%lp245951%_
                                                 _%rest245980%_
                                                 (##unchecked-structure-ref
                                                  _%bind245982%_
                                                  '5
                                                  '#f
                                                  '#f)))))
                                          (_%$%E245957245966%_)))))
                              (_%$%E245956245984%_))))))
                    (_%$%E245924245933%_)))))
        (_%$%E245923245988%_))))
  (define gx#core-expand-import-source
    (lambda (_%hd245918%_)
      (gx#core-expand-import%__%
       (cons 'import-internal% (cons _%hd245918%_ '()))
       '#t)))
  (define gx#core-expand-export%__%
    (lambda (_%stx245407%_ _%internal-expand?245408%_)
      (letrec* ((_%make-export__249558249559%_
                 (lambda (_%bind245866%_
                          _%phi245867%_
                          _%ctx245868%_
                          _%name245869%_)
                   (let* ((_%key245871%_
                           (##unchecked-structure-ref
                            _%bind245866%_
                            '2
                            '#f
                            '#f))
                          (_%export-key245873%_
                           (if _%name245869%_
                               (##fast-call
                                gx#core-identifier-key
                                _%name245869%_)
                               _%key245871%_)))
                     (##structure
                      gx#module-export::t
                      _%ctx245868%_
                      _%key245871%_
                      _%phi245867%_
                      _%export-key245873%_
                      (let ((_%$e245876%_
                             (##structure-instance-of?
                              _%bind245866%_
                              'gx#extern-binding::t)))
                        (if _%$e245876%_
                            _%$e245876%_
                            (##structure-direct-instance-of?
                             _%bind245866%_
                             'gx#import-binding::t)))))))
                (_%make-export__0__249560249563%_
                 (lambda (_%bind245882%_)
                   (let* ((_%phi245884%_ (gx#current-export-expander-phi))
                          (_%ctx245886%_ (gx#current-expander-context))
                          (_%name245888%_ '#f))
                     (_%make-export__249558249559%_
                      _%bind245882%_
                      _%phi245884%_
                      _%ctx245886%_
                      _%name245888%_))))
                (_%make-export__1__249561249564%_
                 (lambda (_%bind245890%_ _%phi245891%_)
                   (let* ((_%ctx245893%_ (gx#current-expander-context))
                          (_%name245895%_ '#f))
                     (_%make-export__249558249559%_
                      _%bind245890%_
                      _%phi245891%_
                      _%ctx245893%_
                      _%name245895%_))))
                (_%make-export__2__249562249565%_
                 (lambda (_%bind245897%_ _%phi245898%_ _%ctx245899%_)
                   (let ((_%name245901%_ '#f))
                     (_%make-export__249558249559%_
                      _%bind245897%_
                      _%phi245898%_
                      _%ctx245899%_
                      _%name245901%_))))
                (_%make-export245410%_
                 (lambda (_g249661_
                          #!optional
                          (_g249662_ '#!missing-argument)
                          (_g249663_ '#!missing-argument)
                          (_g249664_ '#!missing-argument))
                   (cond ((##eq? _g249662_ '#!missing-argument)
                          ((lambda (_%bind245882%_)
                             (_%make-export__0__249560249563%_ _%bind245882%_))
                           _g249661_))
                         ((##eq? _g249663_ '#!missing-argument)
                          ((lambda (_%bind245890%_ _%phi245891%_)
                             (_%make-export__1__249561249564%_
                              _%bind245890%_
                              _%phi245891%_))
                           _g249661_
                           _g249662_))
                         ((##eq? _g249664_ '#!missing-argument)
                          ((lambda (_%bind245897%_ _%phi245898%_ _%ctx245899%_)
                             (_%make-export__2__249562249565%_
                              _%bind245897%_
                              _%phi245898%_
                              _%ctx245899%_))
                           _g249661_
                           _g249662_
                           _g249663_))
                         (else
                          ((lambda (_%bind245903%_
                                    _%phi245904%_
                                    _%ctx245905%_
                                    _%name245906%_)
                             (_%make-export__249558249559%_
                              _%bind245903%_
                              _%phi245904%_
                              _%ctx245905%_
                              _%name245906%_))
                           _g249661_
                           _g249662_
                           _g249663_
                           _g249664_)))))
                (_%expand1245413%_
                 (lambda (_%hd245571%_ _%K245572%_ _%rest245573%_ _%r245574%_)
                   (let* ((_%$%e245575245607%_ _%hd245571%_)
                          (_%$%E245602245611%_
                           (lambda ()
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; illegal export"
                              _%stx245407%_
                              _%hd245571%_)))
                          (_%$%E245592245695%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e245575245607%_)
                                 (let ((_%$%e245603245615%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e245575245607%_)))
                                   (let ((_%$%hd245604245618%_
                                          (##car _%$%e245603245615%_))
                                         (_%$%tl245605245620%_
                                          (##cdr _%$%e245603245615%_)))
                                     (if (eq? (##fast-call
                                               gx#stx-e
                                               _%$%hd245604245618%_)
                                              'import:)
                                         (let ((_%in245623%_
                                                _%$%tl245605245620%_))
                                           (if (##fast-call
                                                gx#stx-list?
                                                _%in245623%_)
                                               (let _%lp245625%_ ((_%in-rest245627%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%in245623%_)
                          (_%r245628%_ _%r245574%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let* ((_%$%e245629245636%_
                                                         _%in-rest245627%_)
                                                        (_%$%E245631245640%_
                                                         (lambda ()
                                                           (_%K245572%_
                                                            _%rest245573%_
                                                            _%r245628%_)))
                                                        (_%$%E245630245691%_
                                                         (lambda ()
                                                           (if (##fast-call
                                                                gx#stx-pair?
                                                                _%$%e245629245636%_)
                                                               (let ((_%$%e245632245644%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (##fast-call gx#syntax-e _%$%e245629245636%_)))
                         (let ((_%$%hd245633245647%_
                                (##car _%$%e245632245644%_))
                               (_%$%tl245634245649%_
                                (##cdr _%$%e245632245644%_)))
                           (let* ((_%hd245652%_ _%$%hd245633245647%_)
                                  (_%in-rest245654%_ _%$%tl245634245649%_)
                                  (_%src245689%_
                                   (if (gx#core-bound-module? _%hd245652%_)
                                       (##fast-call
                                        gx#syntax-local-e__0
                                        _%hd245652%_)
                                       (if (gx#core-library-module-path?
                                            _%hd245652%_)
                                           (gx#import-module__0
                                            (gx#core-resolve-library-module-path__0
                                             _%hd245652%_))
                                           (if (gx#core-library-relative-module-path?
                                                _%hd245652%_)
                                               (gx#import-module__0
                                                (gx#core-resolve-library-relative-module-path
                                                 _%hd245652%_))
                                               (if (##fast-call
                                                    gx#stx-string?
                                                    _%hd245652%_)
                                                   (gx#import-module__0
                                                    (gx#core-resolve-module-path__%
                                                     _%hd245652%_
                                                     (##fast-call
                                                      gx#stx-source
                                                      _%stx245407%_)))
                                                   (let* ((_%$%e245660245667%_
                                                           _%hd245652%_)
                                                          (_%$%E245662245671%_
                                                           (lambda ()
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; illegal re-export"
                                                              _%stx245407%_
                                                              _%hd245652%_)))
                                                          (_%$%E245661245685%_
                                                           (lambda ()
                                                             (if (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          gx#stx-pair?
                          _%$%e245660245667%_)
                         (let ((_%$%e245663245675%_
                                (##fast-call gx#syntax-e _%$%e245660245667%_)))
                           (let ((_%$%hd245664245678%_
                                  (##car _%$%e245663245675%_))
                                 (_%$%tl245665245680%_
                                  (##cdr _%$%e245663245675%_)))
                             (if (eq? (##fast-call
                                       gx#stx-e
                                       _%$%hd245664245678%_)
                                      'in:)
                                 (let ((_%spath245683%_ _%$%tl245665245680%_))
                                   (gx#core-import-nested-module
                                    _%spath245683%_
                                    _%stx245407%_))
                                 (_%$%E245662245671%_))))
                         (_%$%E245662245671%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%E245661245685%_))))))))
                             (_%lp245625%_
                              _%in-rest245654%_
                              (_%export-imports245414%_
                               _%src245689%_
                               _%r245628%_)))))
                       (_%$%E245631245640%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%$%E245630245691%_)))
                                               (_%$%E245602245611%_)))
                                         (_%$%E245602245611%_))))
                                 (_%$%E245602245611%_))))
                          (_%$%E245579245735%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e245575245607%_)
                                 (let ((_%$%e245593245699%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e245575245607%_)))
                                   (let ((_%$%hd245594245702%_
                                          (##car _%$%e245593245699%_))
                                         (_%$%tl245595245704%_
                                          (##cdr _%$%e245593245699%_)))
                                     (if (eq? (##fast-call
                                               gx#stx-e
                                               _%$%hd245594245702%_)
                                              'rename:)
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl245595245704%_)
                                             (let ((_%$%e245596245707%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl245595245704%_)))
                                               (let ((_%$%hd245597245710%_
                                                      (##car _%$%e245596245707%_))
                                                     (_%$%tl245598245712%_
                                                      (##cdr _%$%e245596245707%_)))
                                                 (let ((_%id245715%_
                                                        _%$%hd245597245710%_))
                                                   (if (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl245598245712%_)
                                                       (let ((_%$%e245599245717%_
                                                              (##fast-call
                                                               gx#syntax-e
                                                               _%$%tl245598245712%_)))
                                                         (let ((_%$%hd245600245720%_
                                                                (##car _%$%e245599245717%_))
                                                               (_%$%tl245601245722%_
                                                                (##cdr _%$%e245599245717%_)))
                                                           (let ((_%name245725%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd245600245720%_))
                     (if (##fast-call gx#stx-null? _%$%tl245601245722%_)
                         (let* ((_%phi245727%_
                                 (gx#current-export-expander-phi))
                                (_%$e245729%_
                                 (##fast-call
                                  gx#core-resolve-identifier__1
                                  _%id245715%_
                                  _%phi245727%_)))
                           (if _%$e245729%_
                               (let ((_%bind245732%_ _%$e245729%_))
                                 (_%K245572%_
                                  _%rest245573%_
                                  (cons (_%make-export__249558249559%_
                                         _%bind245732%_
                                         _%phi245727%_
                                         (gx#current-expander-context)
                                         _%name245725%_)
                                        _%r245574%_)))
                               (gx#raise-syntax-error
                                '#f
                                '"Reference to unbound identifier"
                                _%stx245407%_
                                _%hd245571%_
                                _%id245715%_)))
                         (_%$%E245592245695%_)))))
               (_%$%E245592245695%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (_%$%E245592245695%_))
                                         (_%$%E245592245695%_))))
                                 (_%$%E245592245695%_))))
                          (_%$%E245578245785%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e245575245607%_)
                                 (let ((_%$%e245580245739%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e245575245607%_)))
                                   (let ((_%$%hd245581245742%_
                                          (##car _%$%e245580245739%_))
                                         (_%$%tl245582245744%_
                                          (##cdr _%$%e245580245739%_)))
                                     (if (eq? (##fast-call
                                               gx#stx-e
                                               _%$%hd245581245742%_)
                                              'spec:)
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl245582245744%_)
                                             (let ((_%$%e245583245747%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl245582245744%_)))
                                               (let ((_%$%hd245584245750%_
                                                      (##car _%$%e245583245747%_))
                                                     (_%$%tl245585245752%_
                                                      (##cdr _%$%e245583245747%_)))
                                                 (let ((_%phi245755%_
                                                        _%$%hd245584245750%_))
                                                   (if (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl245585245752%_)
                                                       (let ((_%$%e245586245757%_
                                                              (##fast-call
                                                               gx#syntax-e
                                                               _%$%tl245585245752%_)))
                                                         (let ((_%$%hd245587245760%_
                                                                (##car _%$%e245586245757%_))
                                                               (_%$%tl245588245762%_
                                                                (##cdr _%$%e245586245757%_)))
                                                           (let ((_%id245765%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd245587245760%_))
                     (if (##fast-call gx#stx-pair? _%$%tl245588245762%_)
                         (let ((_%$%e245589245767%_
                                (##fast-call
                                 gx#syntax-e
                                 _%$%tl245588245762%_)))
                           (let ((_%$%hd245590245770%_
                                  (##car _%$%e245589245767%_))
                                 (_%$%tl245591245772%_
                                  (##cdr _%$%e245589245767%_)))
                             (let ((_%name245775%_ _%$%hd245590245770%_))
                               (if (##fast-call
                                    gx#stx-null?
                                    _%$%tl245591245772%_)
                                   (if (and (##fast-call
                                             gx#stx-fixnum?
                                             _%phi245755%_)
                                            (##fast-call
                                             gx#identifier?
                                             _%id245765%_)
                                            (##fast-call
                                             gx#identifier?
                                             _%name245775%_))
                                       (let* ((_%phi245777%_
                                               (##fast-call
                                                gx#stx-e
                                                _%phi245755%_))
                                              (_%$e245779%_
                                               (##fast-call
                                                gx#core-resolve-identifier__1
                                                _%id245765%_
                                                _%phi245777%_)))
                                         (if _%$e245779%_
                                             (let ((_%bind245782%_
                                                    _%$e245779%_))
                                               (_%K245572%_
                                                _%rest245573%_
                                                (cons (_%make-export__249558249559%_
                                                       _%bind245782%_
                                                       _%phi245777%_
                                                       (gx#current-expander-context)
                                                       _%name245775%_)
                                                      _%r245574%_)))
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Reference to unbound identifier"
                                              _%stx245407%_
                                              _%hd245571%_
                                              _%id245765%_)))
                                       (_%$%E245579245735%_))
                                   (_%$%E245579245735%_)))))
                         (_%$%E245579245735%_)))))
               (_%$%E245579245735%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (_%$%E245579245735%_))
                                         (_%$%E245579245735%_))))
                                 (_%$%E245579245735%_))))
                          (_%$%E245577245797%_
                           (lambda ()
                             (let ((_%id245789%_ _%$%e245575245607%_))
                               (if (##fast-call gx#identifier? _%id245789%_)
                                   (let ((_%$e245791%_
                                          (##fast-call
                                           gx#core-resolve-identifier__1
                                           _%id245789%_
                                           (gx#current-export-expander-phi))))
                                     (if _%$e245791%_
                                         (let ((_%bind245794%_ _%$e245791%_))
                                           (_%K245572%_
                                            _%rest245573%_
                                            (cons (_%make-export__0__249560249563%_
                                                   _%bind245794%_)
                                                  _%r245574%_)))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Reference to unbound identifier"
                                          _%stx245407%_
                                          _%hd245571%_)))
                                   (_%$%E245578245785%_)))))
                          (_%$%E245576245861%_
                           (lambda ()
                             (if (eq? (##fast-call
                                       gx#stx-e
                                       _%$%e245575245607%_)
                                      '#t)
                                 (let* ((_%current-ctx245801%_
                                         (gx#current-expander-context))
                                        (_%current-phi245803%_
                                         (gx#current-export-expander-phi))
                                        (_%phi-ctx245805%_
                                         (##fast-call
                                          gx#core-context-shift
                                          _%current-ctx245801%_
                                          _%current-phi245803%_))
                                        (_%phi-bind245807%_
                                         (##fast-call
                                          gx#context-table->list
                                          (##unchecked-structure-ref
                                           _%phi-ctx245805%_
                                           '2
                                           '#f
                                           '#f))))
                                   (let _%lp245810%_ ((_%bind-rest245812%_
                                                       _%phi-bind245807%_)
                                                      (_%set245813%_ '()))
                                     (let* ((_%$%bind-rest245814245824%_
                                             _%bind-rest245812%_)
                                            (_%$%else245816245832%_
                                             (lambda ()
                                               (_%K245572%_
                                                _%rest245573%_
                                                (cons (##structure
                                                       gx#export-set::t
                                                       '#f
                                                       _%current-phi245803%_
                                                       _%set245813%_)
                                                      _%r245574%_))))
                                            (_%$%K245818245842%_
                                             (lambda (_%bind-rest245835%_
                                                      _%bind245836%_
                                                      _%key245837%_)
                                               (if (or (##structure-direct-instance-of?
                                                        _%bind245836%_
                                                        'gx#import-binding::t)
                                                       (##fast-call
                                                        gx#private-feature-binding?
                                                        _%bind245836%_))
                                                   (_%lp245810%_
                                                    _%bind-rest245835%_
                                                    _%set245813%_)
                                                   (_%lp245810%_
                                                    _%bind-rest245835%_
                                                    (cons (_%make-export__2__249562249565%_
                                                           _%bind245836%_
                                                           _%current-phi245803%_
                                                           _%current-ctx245801%_)
                                                          _%set245813%_))))))
                                       (if (pair? _%$%bind-rest245814245824%_)
                                           (let ((_%$%hd245819245845%_
                                                  (##car _%$%bind-rest245814245824%_))
                                                 (_%$%tl245820245847%_
                                                  (##cdr _%$%bind-rest245814245824%_)))
                                             (if (pair? _%$%hd245819245845%_)
                                                 (let ((_%$%hd245821245850%_
                                                        (##car _%$%hd245819245845%_))
                                                       (_%$%tl245822245852%_
                                                        (##cdr _%$%hd245819245845%_)))
                                                   (let* ((_%key245855%_
                                                           _%$%hd245821245850%_)
                                                          (_%bind245857%_
                                                           _%$%tl245822245852%_)
                                                          (_%bind-rest245859%_
                                                           _%$%tl245820245847%_))
                                                     (_%$%K245818245842%_
                                                      _%bind-rest245859%_
                                                      _%bind245857%_
                                                      _%key245855%_)))
                                                 (_%$%else245816245832%_)))
                                           (_%$%else245816245832%_)))))
                                 (_%$%E245577245797%_)))))
                     (_%$%E245576245861%_))))
                (_%export-imports245414%_
                 (lambda (_%src245446%_ _%r245447%_)
                   (letrec* ((_%current-ctx245449%_
                              (gx#current-expander-context))
                             (_%current-phi245452%_
                              (gx#current-export-expander-phi))
                             (_%import->export245453%_
                              (lambda (_%in245534%_)
                                (let* ((_%$%in245535245543%_ _%in245534%_)
                                       (_%$%E245537245546%_
                                        (lambda ()
                                          (error '"No clause matching"
                                                 _%$%in245535245543%_
                                                 '((module-import
                                                    out
                                                    key
                                                    phi)))
                                          '#!void))
                                       (_%$%K245538245553%_
                                        (lambda (_%phi245549%_
                                                 _%key245550%_
                                                 _%out245551%_)
                                          (##structure
                                           gx#module-export::t
                                           _%current-ctx245449%_
                                           _%key245550%_
                                           _%phi245549%_
                                           _%key245550%_
                                           '#t))))
                                  (if (##structure-direct-instance-of?
                                       _%$%in245535245543%_
                                       'gx#module-import::t)
                                      (let* ((_%$%e245539245556%_
                                              (##unchecked-structure-ref
                                               _%$%in245535245543%_
                                               '1
                                               '#f
                                               '#f))
                                             (_%out245559%_
                                              _%$%e245539245556%_)
                                             (_%$%e245540245561%_
                                              (##unchecked-structure-ref
                                               _%$%in245535245543%_
                                               '2
                                               '#f
                                               '#f))
                                             (_%key245564%_
                                              _%$%e245540245561%_)
                                             (_%$%e245541245566%_
                                              (##unchecked-structure-ref
                                               _%$%in245535245543%_
                                               '3
                                               '#f
                                               '#f))
                                             (_%phi245569%_
                                              _%$%e245541245566%_))
                                        (_%$%K245538245553%_
                                         _%phi245569%_
                                         _%key245564%_
                                         _%out245559%_))
                                      (_%$%E245537245546%_)))))
                             (_%fold-e245454%_
                              (lambda (_%in245456%_ _%r245457%_)
                                (let* ((_%$%in245458245472%_ _%in245456%_)
                                       (_%$%else245461245480%_
                                        (lambda () _%r245457%_)))
                                  (let ((_%$%K245467245516%_
                                         (lambda (_%phi245512%_
                                                  _%key245513%_
                                                  _%out245514%_)
                                           (if (and (fx= _%phi245512%_
                                                         _%current-phi245452%_)
                                                    (eq? _%src245446%_
                                                         (##unchecked-structure-ref
                                                          _%out245514%_
                                                          '1
                                                          '#f
                                                          '#f)))
                                               (cons (_%import->export245453%_
                                                      _%in245456%_)
                                                     _%r245457%_)
                                               _%r245457%_)))
                                        (_%$%K245463245491%_
                                         (lambda (_%imports245484%_
                                                  _%phi245485%_
                                                  _%ctx245486%_)
                                           (if (and (fx= _%phi245485%_
                                                         _%current-phi245452%_)
                                                    (eq? _%src245446%_
                                                         _%ctx245486%_))
                                               (##fast-call
                                                foldl__0
                                                (lambda (_%in245488%_
                                                         _%r245489%_)
                                                  (cons (_%import->export245453%_
                                                         _%in245488%_)
                                                        _%r245489%_))
                                                _%r245457%_
                                                _%imports245484%_)
                                               _%r245457%_))))
                                    (let ((_%$%try-match245460245509%_
                                           (lambda ()
                                             (if (##structure-direct-instance-of?
                                                  _%$%in245458245472%_
                                                  'gx#import-set::t)
                                                 (let* ((_%$%e245464245494%_
                                                         (##unchecked-structure-ref
                                                          _%$%in245458245472%_
                                                          '1
                                                          '#f
                                                          '#f))
                                                        (_%$%e245465245499%_
                                                         (##unchecked-structure-ref
                                                          _%$%in245458245472%_
                                                          '2
                                                          '#f
                                                          '#f))
                                                        (_%$%e245466245504%_
                                                         (##unchecked-structure-ref
                                                          _%$%in245458245472%_
                                                          '3
                                                          '#f
                                                          '#f)))
                                                   (let ((_%ctx245497%_
                                                          _%$%e245464245494%_)
                                                         (_%phi245502%_
                                                          _%$%e245465245499%_)
                                                         (_%imports245507%_
                                                          _%$%e245466245504%_))
                                                     (_%$%K245463245491%_
                                                      _%imports245507%_
                                                      _%phi245502%_
                                                      _%ctx245497%_)))
                                                 (_%$%else245461245480%_)))))
                                      (if (##structure-direct-instance-of?
                                           _%$%in245458245472%_
                                           'gx#module-import::t)
                                          (let* ((_%$%e245468245519%_
                                                  (##unchecked-structure-ref
                                                   _%$%in245458245472%_
                                                   '1
                                                   '#f
                                                   '#f))
                                                 (_%$%e245469245524%_
                                                  (##unchecked-structure-ref
                                                   _%$%in245458245472%_
                                                   '2
                                                   '#f
                                                   '#f))
                                                 (_%$%e245470245529%_
                                                  (##unchecked-structure-ref
                                                   _%$%in245458245472%_
                                                   '3
                                                   '#f
                                                   '#f)))
                                            (let ((_%out245522%_
                                                   _%$%e245468245519%_)
                                                  (_%key245527%_
                                                   _%$%e245469245524%_)
                                                  (_%phi245532%_
                                                   _%$%e245470245529%_))
                                              (_%$%K245467245516%_
                                               _%phi245532%_
                                               _%key245527%_
                                               _%out245522%_)))
                                          (_%$%try-match245460245509%_))))))))
                     (cons (##structure
                            gx#export-set::t
                            _%src245446%_
                            _%current-phi245452%_
                            (##fast-call
                             foldl__0
                             _%fold-e245454%_
                             '()
                             (##unchecked-structure-ref
                              _%current-ctx245449%_
                              '8
                              '#f
                              '#f)))
                           _%r245447%_))))
                (_%export!245415%_
                 (lambda (_%rbody245431%_)
                   (letrec* ((_%current-ctx245433%_
                              (gx#current-expander-context))
                             (_%fold-e245436%_
                              (lambda (_%out245440%_ _%r245441%_)
                                (if (##structure-direct-instance-of?
                                     _%out245440%_
                                     'gx#module-export::t)
                                    (cons _%out245440%_ _%r245441%_)
                                    (if (##structure-direct-instance-of?
                                         _%out245440%_
                                         'gx#export-set::t)
                                        (##fast-call
                                         foldl__0
                                         cons
                                         _%r245441%_
                                         (##unchecked-structure-ref
                                          _%out245440%_
                                          '3
                                          '#f
                                          '#f))
                                        _%r245441%_)))))
                     (let ((_%body245438%_ (reverse _%rbody245431%_)))
                       (##unchecked-structure-set!
                        _%current-ctx245433%_
                        (##fast-call
                         foldl__0
                         _%fold-e245436%_
                         (##unchecked-structure-ref
                          _%current-ctx245433%_
                          '9
                          '#f
                          '#f)
                         _%body245438%_)
                        '9
                        '#f
                        '#f)
                       _%body245438%_))))
                (_%expanded-export?245416%_
                 (lambda (_%e245426%_)
                   (let ((_%$e245428%_
                          (##structure-direct-instance-of?
                           _%e245426%_
                           'gx#module-export::t)))
                     (if _%$e245428%_
                         _%$e245428%_
                         (##structure-direct-instance-of?
                          _%e245426%_
                          'gx#export-set::t))))))
        (if (or (##structure-instance-of?
                 (gx#current-expander-context)
                 'gx#module-context::t)
                _%internal-expand?245408%_)
            (let ((_%rbody245422%_
                   (gx#core-expand-import/export
                    _%stx245407%_
                    _%expanded-export?245416%_
                    'apply-export-expander
                    gx#current-export-expander-phi
                    _%expand1245413%_)))
              (if _%internal-expand?245408%_
                  (reverse _%rbody245422%_)
                  (##fast-call
                   gx#core-quote-syntax__1
                   (##fast-call
                    gx#core-cons
                    '%#export
                    (_%export!245415%_ _%rbody245422%_))
                   (##fast-call gx#stx-source _%stx245407%_))))
            (if (##structure-instance-of?
                 (gx#current-expander-context)
                 'gx#top-context::t)
                (##fast-call
                 gx#core-quote-syntax__1
                 (##fast-call gx#core-cons '%#begin '())
                 (##fast-call gx#stx-source _%stx245407%_))
                (gx#raise-syntax-error
                 '#f
                 '"Illegal context"
                 _%stx245407%_))))))
  (define gx#core-expand-export%__0
    (lambda (_%stx245911%_)
      (let ((_%internal-expand?245913%_ '#f))
        (gx#core-expand-export%__% _%stx245911%_ _%internal-expand?245913%_))))
  (define gx#core-expand-export%
    (lambda (_g249665_ #!optional (_g249666_ '#!missing-argument))
      (cond ((##eq? _g249666_ '#!missing-argument)
             (gx#core-expand-export%__0 _g249665_))
            (else (gx#core-expand-export%__% _g249665_ _g249666_)))))
  (define gx#core-expand-export-source
    (lambda (_%hd245404%_)
      (gx#core-expand-export%__%
       (cons 'export-macro% (cons _%hd245404%_ '()))
       '#t)))
  (define gx#core-expand-provide%
    (lambda (_%stx245374%_)
      (let* ((_%$%e245375245382%_ _%stx245374%_)
             (_%$%E245377245386%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e245375245382%_)))
             (_%$%E245376245400%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e245375245382%_)
                    (let ((_%$%e245378245390%_
                           (##fast-call gx#syntax-e _%$%e245375245382%_)))
                      (let ((_%$%hd245379245393%_ (##car _%$%e245378245390%_))
                            (_%$%tl245380245395%_ (##cdr _%$%e245378245390%_)))
                        (let ((_%body245398%_ _%$%tl245380245395%_))
                          (if (##fast-call gx#identifier-list? _%body245398%_)
                              (begin
                                (##fast-call
                                 gx#stx-for-each1
                                 gx#core-bind-feature!
                                 _%body245398%_)
                                (##fast-call
                                 gx#core-quote-syntax__1
                                 (##fast-call
                                  gx#core-cons
                                  '%#provide
                                  (##fast-call
                                   gx#stx-map1
                                   gx#core-quote-syntax
                                   _%body245398%_))
                                 (##fast-call gx#stx-source _%stx245374%_)))
                              (_%$%E245377245386%_)))))
                    (_%$%E245377245386%_)))))
        (_%$%E245376245400%_))))
  (define gx#core-bind-feature!__%
    (lambda (_%id245340%_ _%private?245341%_ _%phi245342%_ _%ctx245343%_)
      (##fast-call
       gx#core-bind-syntax!__%
       _%id245340%_
       ((if _%private?245341%_
            gx#make-private-feature-expander
            gx#make-feature-expander)
        (##fast-call gx#stx-e _%id245340%_))
       _%private?245341%_
       _%phi245342%_
       _%ctx245343%_)))
  (define gx#core-bind-feature!__0
    (lambda (_%id245348%_)
      (let* ((_%private?245350%_ '#f)
             (_%phi245352%_ (gx#current-expander-phi))
             (_%ctx245354%_ (gx#current-expander-context)))
        (gx#core-bind-feature!__%
         _%id245348%_
         _%private?245350%_
         _%phi245352%_
         _%ctx245354%_))))
  (define gx#core-bind-feature!__1
    (lambda (_%id245356%_ _%private?245357%_)
      (let* ((_%phi245359%_ (gx#current-expander-phi))
             (_%ctx245361%_ (gx#current-expander-context)))
        (gx#core-bind-feature!__%
         _%id245356%_
         _%private?245357%_
         _%phi245359%_
         _%ctx245361%_))))
  (define gx#core-bind-feature!__2
    (lambda (_%id245363%_ _%private?245364%_ _%phi245365%_)
      (let ((_%ctx245367%_ (gx#current-expander-context)))
        (gx#core-bind-feature!__%
         _%id245363%_
         _%private?245364%_
         _%phi245365%_
         _%ctx245367%_))))
  (define gx#core-bind-feature!
    (lambda (_g249667_
             #!optional
             (_g249668_ '#!missing-argument)
             (_g249669_ '#!missing-argument)
             (_g249670_ '#!missing-argument))
      (cond ((##eq? _g249668_ '#!missing-argument)
             (gx#core-bind-feature!__0 _g249667_))
            ((##eq? _g249669_ '#!missing-argument)
             (gx#core-bind-feature!__1 _g249667_ _g249668_))
            ((##eq? _g249670_ '#!missing-argument)
             (gx#core-bind-feature!__2 _g249667_ _g249668_ _g249669_))
            (else
             (gx#core-bind-feature!__%
              _g249667_
              _g249668_
              _g249669_
              _g249670_)))))
  (define gx#phase-quotes
    (lambda (_%entries245279%_)
      (let ((_%quotes245281%_
             (##make-vector (vector-length _%entries245279%_) '#f))
            (_%current245282%_ (gx#current-expander-context)))
        (letrec ((_%context245284%_
                  (lambda (_%ref245337%_)
                    (if _%ref245337%_
                        (gx#import-module__0 _%ref245337%_)
                        _%current245282%_)))
                 (_%make245285%_
                  (lambda (_%entry245291%_)
                    (if (symbol? _%entry245291%_)
                        (##structure
                         gx#syntax-quote::t
                         _%entry245291%_
                         '#f
                         _%current245282%_
                         '()
                         '#f)
                        (if (vector? _%entry245291%_)
                            (##fast-call
                             gx#core-deserialize-mark__%
                             (if (##fx< '0 (##vector-length _%entry245291%_))
                                 (##vector-ref _%entry245291%_ '0)
                                 (vector-ref _%entry245291%_ '0))
                             (_%context245284%_
                              (if (##fx< '1 (##vector-length _%entry245291%_))
                                  (##vector-ref _%entry245291%_ '1)
                                  (vector-ref _%entry245291%_ '1))))
                            (let* ((_%$%entry245295245304%_ _%entry245291%_)
                                   (_%$%E245297245307%_
                                    (lambda ()
                                      (error '"No clause matching"
                                             _%$%entry245295245304%_
                                             '([id ref . marks]))
                                      '#!void))
                                   (_%$%K245298245318%_
                                    (lambda (_%marks245310%_
                                             _%ref245311%_
                                             _%id245312%_)
                                      (##structure
                                       gx#syntax-quote::t
                                       _%id245312%_
                                       '#f
                                       (_%context245284%_ _%ref245311%_)
                                       (map (lambda (_%$%g245313245315%_)
                                              (vector-ref
                                               _%quotes245281%_
                                               _%$%g245313245315%_))
                                            _%marks245310%_)
                                       '#f))))
                              (if (pair? _%$%entry245295245304%_)
                                  (let ((_%$%hd245299245321%_
                                         (##car _%$%entry245295245304%_))
                                        (_%$%tl245300245323%_
                                         (##cdr _%$%entry245295245304%_)))
                                    (let ((_%id245326%_ _%$%hd245299245321%_))
                                      (if (pair? _%$%tl245300245323%_)
                                          (let ((_%$%hd245301245328%_
                                                 (##car _%$%tl245300245323%_))
                                                (_%$%tl245302245330%_
                                                 (##cdr _%$%tl245300245323%_)))
                                            (let* ((_%ref245333%_
                                                    _%$%hd245301245328%_)
                                                   (_%marks245335%_
                                                    _%$%tl245302245330%_))
                                              (_%$%K245298245318%_
                                               _%marks245335%_
                                               _%ref245333%_
                                               _%id245326%_)))
                                          (_%$%E245297245307%_))))
                                  (_%$%E245297245307%_))))))))
          (let _%loop245287%_ ((_%i245289%_ '0))
            (if (##fx< _%i245289%_ (vector-length _%entries245279%_))
                (begin
                  (vector-set!
                   _%quotes245281%_
                   _%i245289%_
                   (_%make245285%_
                    (if (##fx<= '0 _%i245289%_)
                        (##vector-ref _%entries245279%_ _%i245289%_)
                        (vector-ref _%entries245279%_ _%i245289%_))))
                  (_%loop245287%_ (fx+ _%i245289%_ '1)))
                '#!void))
          _%quotes245281%_))))
  (define gx#phase-value
    (lambda (_%code245208%_ _%quotes245209%_ . _%refs245210%_)
      (letrec* ((_%pos245212%_ '0)
                (_%next!245213%_
                 (lambda ()
                   (let ((_%x245277%_
                          (vector-ref _%code245208%_ _%pos245212%_)))
                     (set! _%pos245212%_ (fx+ _%pos245212%_ '1))
                     _%x245277%_)))
                (_%value245214%_
                 (lambda (_%env245248%_)
                   (let ((_%x245250%_ (_%next!245213%_)))
                     (if (symbol? _%x245250%_)
                         (##fast-call gx#datum->syntax__0 '#f _%x245250%_)
                         (if (fixnum? _%x245250%_)
                             (let* ((_%n245254%_
                                     (##fxarithmetic-shift-right
                                      _%x245250%_
                                      '3))
                                    (_%$e245256%_ (##fxand _%x245250%_ '7)))
                               (let ((_%$%default245258245262%_
                                      (lambda ()
                                        (_%body245218%_
                                         (_%bindings245217%_
                                          _%n245254%_
                                          _%env245248%_))))
                                     (_%$%table245259245264%_
                                      '#(0 1 2 3 4 5 6)))
                                 (if (and (##fx>= _%$e245256%_ '0)
                                          (##fx< _%$e245256%_ '7))
                                     (let ((_%x245267%_
                                            (##vector-ref
                                             _%$%table245259245264%_
                                             _%$e245256%_)))
                                       (if (##fx< _%x245267%_ '3)
                                           (if (##fx= _%x245267%_ '0)
                                               (_%next!245213%_)
                                               (if (##fx= _%x245267%_ '1)
                                                   (list-ref
                                                    _%refs245210%_
                                                    _%n245254%_)
                                                   (vector-ref
                                                    _%quotes245209%_
                                                    _%n245254%_)))
                                           (if (##fx< _%x245267%_ '5)
                                               (if (##fx= _%x245267%_ '3)
                                                   (list-ref
                                                    _%env245248%_
                                                    _%n245254%_)
                                                   (_%values-list245215%_
                                                    _%n245254%_
                                                    _%env245248%_
                                                    (lambda () '())))
                                               (if (##fx= _%x245267%_ '5)
                                                   (_%values-list245215%_
                                                    _%n245254%_
                                                    _%env245248%_
                                                    (lambda ()
                                                      (_%value245214%_
                                                       _%env245248%_)))
                                                   (let ((_%proc245272%_
                                                          (_%value245214%_
                                                           _%env245248%_)))
                                                     (_%call245216%_
                                                      _%proc245272%_
                                                      (_%values-list245215%_
                                                       _%n245254%_
                                                       _%env245248%_
                                                       (lambda () '()))))))))
                                     (_%$%default245258245262%_))))
                             _%x245250%_)))))
                (_%values-list245215%_
                 (lambda (_%n245242%_ _%env245243%_ _%tail245244%_)
                   (if (fxzero? _%n245242%_)
                       (_%tail245244%_)
                       (let ((_%hd245246%_ (_%value245214%_ _%env245243%_)))
                         (cons _%hd245246%_
                               (_%values-list245215%_
                                (fx- _%n245242%_ '1)
                                _%env245243%_
                                _%tail245244%_))))))
                (_%call245216%_
                 (lambda (_%proc245238%_ _%args245239%_)
                   (declare (safe))
                   (apply _%proc245238%_ _%args245239%_)))
                (_%bindings245217%_
                 (lambda (_%n245228%_ _%env245229%_)
                   (let _%loop245231%_ ((_%n245233%_ _%n245228%_)
                                        (_%new245234%_ _%env245229%_))
                     (if (fxzero? _%n245233%_)
                         _%new245234%_
                         (let ((_%e245236%_ (_%value245214%_ _%env245229%_)))
                           (_%loop245231%_
                            (fx- _%n245233%_ '1)
                            (cons _%e245236%_ _%new245234%_)))))))
                (_%body245218%_
                 (lambda (_%env245220%_)
                   (let _%loop245222%_ ((_%n245224%_ (_%next!245213%_)))
                     (let ((_%result245226%_ (_%value245214%_ _%env245220%_)))
                       (if (fx= _%n245224%_ '1)
                           _%result245226%_
                           (_%loop245222%_ (fx- _%n245224%_ '1))))))))
        (_%value245214%_ '())))))
