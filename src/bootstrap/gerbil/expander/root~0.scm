(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (not safe))
  (define gx#*core-syntax-expanders*
    (list (list '%#begin
                'top:
                gx#core-expand-begin%
                gx#core-compile-top-begin%)
          (list '%#begin-syntax
                'top:
                gx#core-expand-begin-syntax%
                gx#core-compile-top-begin-syntax%)
          (list '%#begin-foreign
                'top:
                gx#core-expand-begin-foreign%
                gx#core-compile-top-begin-foreign%)
          (cons '%#begin-module
                (cons 'top: (cons gx#core-expand-begin-module% '(#f))))
          (list '%#extern
                'top:
                gx#core-expand-extern%
                gx#core-compile-top-extern%)
          (list '%#import
                'top:
                gx#core-expand-import%
                gx#core-compile-top-import%)
          (list '%#module
                'top:
                gx#core-expand-module%
                gx#core-compile-top-module%)
          (list '%#export
                'top:
                gx#core-expand-export%
                gx#core-compile-top-export%)
          (list '%#provide
                'module:
                gx#core-expand-provide%
                gx#core-compile-top-provide%)
          (list '%#declare
                'module:
                gx#core-expand-declare%
                gx#core-compile-top-declare%)
          (cons '%#cond-expand
                (cons 'special: (cons gx#core-expand-cond-expand% '(#f))))
          (cons '%#include
                (cons 'special: (cons gx#core-expand-include% '(#f))))
          (list '%#define-values
                'define:
                gx#core-expand-define-values%
                gx#core-compile-top-define-values%)
          (list '%#define-syntax
                'define:
                gx#core-expand-define-syntax%
                gx#core-compile-top-define-syntax%)
          (list '%#define-alias
                'define:
                gx#core-expand-define-alias%
                gx#core-compile-top-define-alias%)
          (list '%#define-runtime
                'define:
                gx#core-expand-define-runtime%
                gx#core-compile-top-define-runtime%)
          (list '%#begin-annotation
                'expr:
                gx#core-expand-begin-annotation%
                gx#core-compile-top-begin-annotation%)
          (list '%#lambda
                'expr:
                gx#core-expand-lambda%
                gx#core-compile-top-lambda%)
          (list '%#case-lambda
                'expr:
                gx#core-expand-case-lambda%
                gx#core-compile-top-case-lambda%)
          (list '%#let-values
                'expr:
                gx#core-expand-let-values%
                gx#core-compile-top-let-values%)
          (list '%#letrec-values
                'expr:
                gx#core-expand-letrec-values%
                gx#core-compile-top-letrec-values%)
          (list '%#letrec*-values
                'expr:
                gx#core-expand-letrec*-values%
                gx#core-compile-top-letrec*-values%)
          (cons '%#let-syntax
                (cons 'expr: (cons gx#core-expand-let-syntax% '(#f))))
          (cons '%#letrec-syntax
                (cons 'expr: (cons gx#core-expand-letrec-syntax% '(#f))))
          (list '%#quote
                'expr:
                gx#core-expand-quote%
                gx#core-compile-top-quote%)
          (list '%#quote-syntax
                'expr:
                gx#core-expand-quote-syntax%
                gx#core-compile-top-quote-syntax%)
          (list '%#call 'expr: gx#core-expand-call% gx#core-compile-top-call%)
          (list '%#if 'expr: gx#core-expand-if% gx#core-compile-top-if%)
          (list '%#ref 'expr: gx#core-expand-ref% gx#core-compile-top-ref%)
          (list '%#set! 'expr: gx#core-expand-setq% gx#core-compile-top-setq%)
          (cons '%#expression
                (cons 'expr: (cons gx#core-expand-expression% '(#f))))
          (cons '%#bind-runtime-properties!
                (cons 'special:
                      (cons gx#core-expand-bind-runtime-properties% '(#f))))))
  (define gx#*core-macro-expanders*
    (cons '(begin => %#begin)
          (cons '(begin-syntax => %#begin-syntax)
                (cons '(begin-foreign => %#begin-foreign)
                      (cons '(begin-annotation => %#begin-annotation)
                            (cons '(import => %#import)
                                  (cons '(module => %#module)
                                        (cons '(export => %#export)
                                              (cons '(provide => %#provide)
                                                    (cons '(declare
                                                             =>
                                                             %#declare)
                                                          (cons '(include =>
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  %#include)
                        (cons '(cond-expand => %#cond-expand)
                              (cons '(quote => %#quote)
                                    (cons '(quote-syntax => %#quote-syntax)
                                          (cons '(let-syntax => %#let-syntax)
                                                (cons '(letrec-syntax
                                                        =>
                                                        %#letrec-syntax)
                                                      (cons '(define-values =>
                                                               %#define-values)
                                                            (cons '(define-runtime
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            =>
                            %#define-runtime)
                          (cons '(define-syntax => %#define-syntax)
                                (cons '(define-alias => %#define-alias)
                                      (cons (list 'extern
                                                  gx#macro-expand-extern)
                                            (cons (list 'lambda%
                                                        gx#macro-expand-lambda%)
                                                  (cons (list 'case-lambda
                                                              gx#macro-expand-case-lambda)
                                                        (cons (list 'let-values
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            gx#macro-expand-let-values)
                      (cons (list 'letrec-values gx#macro-expand-letrec-values)
                            (cons (list 'letrec*-values
                                        gx#macro-expand-letrec*-values)
                                  (cons (list 'if gx#macro-expand-if)
                                        '((%%app => %#call)
                                          (%%ref => %#ref)
                                          (%%begin-module => %#begin-module)
                                          (_)
                                          (...)
                                          (else)
                                          (=>)
                                          (unquote)
                                          (unquote-splicing)
                                          (unsyntax)
                                          (unsyntax-splicing)))))))))))))))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
  (define gx#root-context:::init!__%
    (lambda (_%self252236%_ _%bind?252237%_)
      (let ((_%self252247%_ _%self252236%_))
        (##unchecked-structure-set! _%self252247%_ 'root '1 '#f '#f)
        (##unchecked-structure-set!
         _%self252247%_
         (##fast-call make-symbolic-table__% '#f '0)
         '2
         '#f
         '#f)
        (if _%bind?252237%_
            (begin
              (let ((__method252313
                     (##fast-call
                      method-ref
                      _%self252247%_
                      'bind-core-syntax-expanders!)))
                (if __method252313
                    (__method252313 _%self252247%_)
                    (begin
                      (error '"Missing method"
                             _%self252247%_
                             'bind-core-syntax-expanders!)
                      '#!void)))
              (let ((__method252314
                     (##fast-call
                      method-ref
                      _%self252247%_
                      'bind-core-macro-expanders!)))
                (if __method252314
                    (__method252314 _%self252247%_)
                    (begin
                      (error '"Missing method"
                             _%self252247%_
                             'bind-core-macro-expanders!)
                      '#!void)))
              (let ((__method252315
                     (##fast-call
                      method-ref
                      _%self252247%_
                      'bind-core-features!)))
                (if __method252315
                    (__method252315 _%self252247%_)
                    (begin
                      (error '"Missing method"
                             _%self252247%_
                             'bind-core-features!)
                      '#!void))))
            '#!void))))
  (define gx#root-context:::init!__0
    (lambda (_%self252263%_)
      (let ((_%bind?252265%_ '#t))
        (gx#root-context:::init!__% _%self252263%_ _%bind?252265%_))))
  (define gx#root-context:::init!
    (lambda (_g252319_ #!optional (_g252320_ '#!missing-argument))
      (cond ((##eq? _g252320_ '#!missing-argument)
             (gx#root-context:::init!__0 _g252319_))
            (else (gx#root-context:::init!__% _g252319_ _g252320_)))))
  (define gx#root-context:::init!::specialize
    (lambda (__klass252269 __method-table252270)
      (let ((__bind-core-syntax-expanders!252271
             (##fast-call
              make-promise
              (lambda ()
                (let ((__method252274
                       (##fast-call
                        symbolic-table-ref
                        __method-table252270
                        'bind-core-syntax-expanders!
                        '#f)))
                  (if __method252274
                      __method252274
                      (error '"Missing method"
                             'bind-core-syntax-expanders!))))))
            (__bind-core-macro-expanders!252272
             (##fast-call
              make-promise
              (lambda ()
                (let ((__method252275
                       (##fast-call
                        symbolic-table-ref
                        __method-table252270
                        'bind-core-macro-expanders!
                        '#f)))
                  (if __method252275
                      __method252275
                      (error '"Missing method"
                             'bind-core-macro-expanders!))))))
            (__bind-core-features!252273
             (##fast-call
              make-promise
              (lambda ()
                (let ((__method252276
                       (##fast-call
                        symbolic-table-ref
                        __method-table252270
                        'bind-core-features!
                        '#f)))
                  (if __method252276
                      __method252276
                      (error '"Missing method" 'bind-core-features!)))))))
        (let ((_%$%opt-lambda252234252260%_
               (lambda (_%self252236%_ _%bind?252237%_)
                 (let ((_%self252247%_ _%self252236%_))
                   (##unchecked-structure-set! _%self252247%_ 'root '1 '#f '#f)
                   (##unchecked-structure-set!
                    _%self252247%_
                    (##fast-call make-symbolic-table__% '#f '0)
                    '2
                    '#f
                    '#f)
                   (if _%bind?252237%_
                       (begin
                         ((force __bind-core-syntax-expanders!252271)
                          _%self252247%_)
                         ((force __bind-core-macro-expanders!252272)
                          _%self252247%_)
                         ((force __bind-core-features!252273) _%self252247%_))
                       '#!void)))))
          (lambda (_g252321_ #!optional (_g252322_ '#!missing-argument))
            (cond ((##eq? _g252322_ '#!missing-argument)
                   ((lambda (_%self252263%_)
                      (let ((_%bind?252265%_ '#t))
                        (_%$%opt-lambda252234252260%_
                         _%self252263%_
                         _%bind?252265%_)))
                    _g252321_))
                  (else
                   ((lambda (_%self252267%_ _%bind?252268%_)
                      (_%$%opt-lambda252234252260%_
                       _%self252267%_
                       _%bind?252268%_))
                    _g252321_
                    _g252322_))))))))
  (##fast-call
   bind-specializer!
   gx#root-context:::init!
   gx#root-context:::init!::specialize)
  (##fast-call
   bind-method!__%
   gx#root-context::t
   ':init!
   gx#root-context:::init!
   '#f)
  (define gx#top-context:::init!__%
    (lambda (_%self252072%_ _%super252073%_)
      (let* ((_%self252083%_ _%self252072%_)
             (_%super252101%_
              (let ((_%$e252095%_ _%super252073%_))
                (if _%$e252095%_
                    _%$e252095%_
                    (let ((_%$e252098%_ (##fast-call gx#core-context-root__0)))
                      (if _%$e252098%_
                          _%$e252098%_
                          (let ((__obj252316
                                 (##structure gx#root-context::t '#f '#f)))
                            (gx#root-context:::init!__0 __obj252316)
                            __obj252316)))))))
        (##unchecked-structure-set! _%self252083%_ 'top '1 '#f '#f)
        (##unchecked-structure-set!
         _%self252083%_
         (##fast-call make-symbolic-table__% '#f '0)
         '2
         '#f
         '#f)
        (##unchecked-structure-set! _%self252083%_ _%super252101%_ '3 '#f '#f)
        (##unchecked-structure-set! _%self252083%_ '#f '4 '#f '#f)
        (##unchecked-structure-set! _%self252083%_ '#f '5 '#f '#f))))
  (define gx#top-context:::init!__0
    (lambda (_%self252106%_)
      (let ((_%super252108%_ '#f))
        (gx#top-context:::init!__% _%self252106%_ _%super252108%_))))
  (define gx#top-context:::init!
    (lambda (_g252323_ #!optional (_g252324_ '#!missing-argument))
      (cond ((##eq? _g252324_ '#!missing-argument)
             (gx#top-context:::init!__0 _g252323_))
            (else (gx#top-context:::init!__% _g252323_ _g252324_)))))
  (##fast-call
   bind-method!__%
   gx#top-context::t
   ':init!
   gx#top-context:::init!
   '#f)
  (define gx#expander-context::bind-core-syntax-expanders!__%
    (lambda (_%self251784%_ _%bindings251785%_)
      (let ((_%self251795%_ _%self251784%_))
        (for-each
         (lambda (_%bind251807%_)
           (let* ((_%$%bind251808251815%_ _%bind251807%_)
                  (_%$%E251810251818%_
                   (lambda ()
                     (error '"No clause matching"
                            _%$%bind251808251815%_
                            '([id . rest]))
                     '#!void))
                  (_%$%K251811251927%_
                   (lambda (_%rest251821%_ _%id251822%_)
                     (##fast-call
                      gx#core-context-put!
                      _%self251795%_
                      _%id251822%_
                      (let ((__obj252317
                             (##structure
                              gx#syntax-binding::t
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f)))
                        (##fast-call
                         gx#syntax-binding:::init!
                         __obj252317
                         _%id251822%_
                         _%id251822%_
                         '#f
                         (let* ((_%$%rest251823251834%_ _%rest251821%_)
                                (_%$%E251825251838%_
                                 (lambda ()
                                   (error '"No clause matching"
                                          _%$%rest251823251834%_
                                          '([key expander compiler]))
                                   '#!void))
                                (_%$%K251826251903%_
                                 (lambda (_%compiler251841%_
                                          _%expander251842%_
                                          _%key251843%_)
                                   ((let* ((_%$%key251844251857%_
                                            _%key251843%_)
                                           (_%$%E251850251861%_
                                            (lambda ()
                                              (error '"No clause matching"
                                                     _%$%key251844251857%_
                                                     '(top:)
                                                     '(module:)
                                                     '(define:)
                                                     '(special:)
                                                     '(expr:))
                                              '#!void)))
                                      (let ((_%$%K251855251897%_
                                             (lambda ()
                                               gx#make-top-special-form))
                                            (_%$%K251854251890%_
                                             (lambda ()
                                               gx#make-module-special-form))
                                            (_%$%K251853251882%_
                                             (lambda ()
                                               gx#make-definition-form))
                                            (_%$%K251852251874%_
                                             (lambda () gx#make-special-form))
                                            (_%$%K251851251866%_
                                             (lambda ()
                                               gx#make-expression-form)))
                                        (let* ((_%$%try-match251849251869%_
                                                (lambda ()
                                                  (if (##eq? _%$%key251844251857%_
                                                             'expr:)
                                                      (_%$%K251851251866%_)
                                                      (_%$%E251850251861%_))))
                                               (_%$%try-match251848251877%_
                                                (lambda ()
                                                  (if (##eq? _%$%key251844251857%_
                                                             'special:)
                                                      (_%$%K251852251874%_)
                                                      (_%$%try-match251849251869%_))))
                                               (_%$%try-match251847251885%_
                                                (lambda ()
                                                  (if (##eq? _%$%key251844251857%_
                                                             'define:)
                                                      (_%$%K251853251882%_)
                                                      (_%$%try-match251848251877%_))))
                                               (_%$%try-match251846251893%_
                                                (lambda ()
                                                  (if (##eq? _%$%key251844251857%_
                                                             'module:)
                                                      (_%$%K251854251890%_)
                                                      (_%$%try-match251847251885%_)))))
                                          (if (##eq? _%$%key251844251857%_
                                                     'top:)
                                              (_%$%K251855251897%_)
                                              (_%$%try-match251846251893%_)))))
                                    _%expander251842%_
                                    _%id251822%_
                                    (let ((_%$e251900%_ _%compiler251841%_))
                                      (if _%$e251900%_
                                          _%$e251900%_
                                          gx#core-compile-top-error))))))
                           (if (pair? _%$%rest251823251834%_)
                               (let ((_%$%hd251827251906%_
                                      (##car _%$%rest251823251834%_))
                                     (_%$%tl251828251908%_
                                      (##cdr _%$%rest251823251834%_)))
                                 (let ((_%key251911%_ _%$%hd251827251906%_))
                                   (if (pair? _%$%tl251828251908%_)
                                       (let ((_%$%hd251829251913%_
                                              (##car _%$%tl251828251908%_))
                                             (_%$%tl251830251915%_
                                              (##cdr _%$%tl251828251908%_)))
                                         (let ((_%expander251918%_
                                                _%$%hd251829251913%_))
                                           (if (pair? _%$%tl251830251915%_)
                                               (let ((_%$%hd251831251920%_
                                                      (##car _%$%tl251830251915%_))
                                                     (_%$%tl251832251922%_
                                                      (##cdr _%$%tl251830251915%_)))
                                                 (let ((_%compiler251925%_
                                                        _%$%hd251831251920%_))
                                                   (if (null? _%$%tl251832251922%_)
                                                       (_%$%K251826251903%_
                                                        _%compiler251925%_
                                                        _%expander251918%_
                                                        _%key251911%_)
                                                       (_%$%E251825251838%_))))
                                               (_%$%E251825251838%_))))
                                       (_%$%E251825251838%_))))
                               (_%$%E251825251838%_))))
                        __obj252317)))))
             (if (pair? _%$%bind251808251815%_)
                 (let ((_%$%hd251812251930%_ (##car _%$%bind251808251815%_))
                       (_%$%tl251813251932%_ (##cdr _%$%bind251808251815%_)))
                   (let* ((_%id251935%_ _%$%hd251812251930%_)
                          (_%rest251937%_ _%$%tl251813251932%_))
                     (_%$%K251811251927%_ _%rest251937%_ _%id251935%_)))
                 (_%$%E251810251818%_))))
         _%bindings251785%_))))
  (define gx#expander-context::bind-core-syntax-expanders!__0
    (lambda (_%self251942%_)
      (let ((_%bindings251944%_ gx#*core-syntax-expanders*))
        (gx#expander-context::bind-core-syntax-expanders!__%
         _%self251942%_
         _%bindings251944%_))))
  (define gx#expander-context::bind-core-syntax-expanders!
    (lambda (_g252325_ #!optional (_g252326_ '#!missing-argument))
      (cond ((##eq? _g252326_ '#!missing-argument)
             (gx#expander-context::bind-core-syntax-expanders!__0 _g252325_))
            (else
             (gx#expander-context::bind-core-syntax-expanders!__%
              _g252325_
              _g252326_)))))
  (##fast-call
   bind-method!__%
   gx#expander-context::t
   'bind-core-syntax-expanders!
   gx#expander-context::bind-core-syntax-expanders!
   '#f)
  (define gx#expander-context::bind-core-macro-expanders!__%
    (lambda (_%self251537%_ _%bindings251538%_)
      (let ((_%self251548%_ _%self251537%_))
        (for-each
         (lambda (_%bind251560%_)
           (let* ((_%$%bind251561251568%_ _%bind251560%_)
                  (_%$%E251563251571%_
                   (lambda ()
                     (error '"No clause matching"
                            _%$%bind251561251568%_
                            '([id . rest]))
                     '#!void))
                  (_%$%K251564251639%_
                   (lambda (_%rest251574%_ _%id251575%_)
                     (##fast-call
                      gx#core-context-put!
                      _%self251548%_
                      _%id251575%_
                      (let ((__obj252318
                             (##structure
                              gx#syntax-binding::t
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f)))
                        (##fast-call
                         gx#syntax-binding:::init!
                         __obj252318
                         _%id251575%_
                         _%id251575%_
                         '#f
                         (let* ((_%$%rest251576251591%_ _%rest251574%_)
                                (_%$%E251580251595%_
                                 (lambda ()
                                   (error '"No clause matching"
                                          _%$%rest251576251591%_
                                          '(['=> core-id])
                                          '([proc])
                                          '([]))
                                   '#!void)))
                           (let ((_%$%K251585251624%_
                                  (lambda (_%core-id251622%_)
                                    (##structure
                                     gx#rename-macro-expander::t
                                     _%core-id251622%_)))
                                 (_%$%K251582251609%_
                                  (lambda (_%proc251607%_)
                                    (##structure
                                     gx#macro-expander::t
                                     _%proc251607%_)))
                                 (_%$%K251581251600%_
                                  (lambda ()
                                    (##structure
                                     gx#reserved-expander::t
                                     _%id251575%_))))
                             (let ((_%$%try-match251579251603%_
                                    (lambda ()
                                      (if (null? _%$%rest251576251591%_)
                                          (_%$%K251581251600%_)
                                          (_%$%E251580251595%_)))))
                               (if (pair? _%$%rest251576251591%_)
                                   (let ((_%$%tl251587251629%_
                                          (##cdr _%$%rest251576251591%_))
                                         (_%$%hd251586251627%_
                                          (##car _%$%rest251576251591%_)))
                                     (if (##eq? _%$%hd251586251627%_ '=>)
                                         (if (pair? _%$%tl251587251629%_)
                                             (let ((_%$%tl251589251634%_
                                                    (##cdr _%$%tl251587251629%_))
                                                   (_%$%hd251588251632%_
                                                    (##car _%$%tl251587251629%_)))
                                               (if (null? _%$%tl251589251634%_)
                                                   (let ((_%core-id251637%_
                                                          _%$%hd251588251632%_))
                                                     (##structure
                                                      gx#rename-macro-expander::t
                                                      _%core-id251637%_))
                                                   (_%$%E251580251595%_)))
                                             (if (null? _%$%tl251587251629%_)
                                                 (let ((_%proc251617%_
                                                        _%$%hd251586251627%_))
                                                   (##structure
                                                    gx#macro-expander::t
                                                    _%proc251617%_))
                                                 (_%$%E251580251595%_)))
                                         (if (null? _%$%tl251587251629%_)
                                             (let ((_%proc251617%_
                                                    _%$%hd251586251627%_))
                                               (##structure
                                                gx#macro-expander::t
                                                _%proc251617%_))
                                             (_%$%E251580251595%_))))
                                   (_%$%try-match251579251603%_))))))
                        __obj252318)))))
             (if (pair? _%$%bind251561251568%_)
                 (let ((_%$%hd251565251642%_ (##car _%$%bind251561251568%_))
                       (_%$%tl251566251644%_ (##cdr _%$%bind251561251568%_)))
                   (let* ((_%id251647%_ _%$%hd251565251642%_)
                          (_%rest251649%_ _%$%tl251566251644%_))
                     (_%$%K251564251639%_ _%rest251649%_ _%id251647%_)))
                 (_%$%E251563251571%_))))
         _%bindings251538%_))))
  (define gx#expander-context::bind-core-macro-expanders!__0
    (lambda (_%self251654%_)
      (let ((_%bindings251656%_ gx#*core-macro-expanders*))
        (gx#expander-context::bind-core-macro-expanders!__%
         _%self251654%_
         _%bindings251656%_))))
  (define gx#expander-context::bind-core-macro-expanders!
    (lambda (_g252327_ #!optional (_g252328_ '#!missing-argument))
      (cond ((##eq? _g252328_ '#!missing-argument)
             (gx#expander-context::bind-core-macro-expanders!__0 _g252327_))
            (else
             (gx#expander-context::bind-core-macro-expanders!__%
              _g252327_
              _g252328_)))))
  (##fast-call
   bind-method!__%
   gx#expander-context::t
   'bind-core-macro-expanders!
   gx#expander-context::bind-core-macro-expanders!
   '#f)
  (define gx#expander-context::bind-core-features!
    (lambda (_%self251259%_)
      (let ((_%self251269%_ _%self251259%_))
        (letrec ((_%linux-variant?251282%_
                  (lambda (_%sys-type251382%_)
                    (let* ((_%$%g251383251391%_
                            (##fast-call
                             __string-split
                             (symbol->string _%sys-type251382%_)
                             '#\-))
                           (_%$%else251385251399%_ (lambda () '#f))
                           (_%$%K251387251404%_
                            (lambda (_%rest251402%_)
                              (not (null? _%rest251402%_)))))
                      (if (pair? _%$%g251383251391%_)
                          (let ((_%$%hd251388251407%_
                                 (##car _%$%g251383251391%_))
                                (_%$%tl251389251409%_
                                 (##cdr _%$%g251383251391%_)))
                            (if (equal? _%$%hd251388251407%_ '"linux")
                                (let ((_%rest251412%_ _%$%tl251389251409%_))
                                  (_%$%K251387251404%_ _%rest251412%_))
                                (_%$%else251385251399%_)))
                          (_%$%else251385251399%_)))))
                 (_%bsd-variant251283%_
                  (lambda (_%sys-type251341%_)
                    (let ((_%sys-type-str251343%_
                           (symbol->string _%sys-type251341%_)))
                      (let _%lp251345%_ ((_%rest251347%_
                                          '("openbsd"
                                            "netbsd"
                                            "freebsd"
                                            "darwin")))
                        (let* ((_%$%rest251348251356%_ _%rest251347%_)
                               (_%$%else251350251364%_ (lambda () '#f))
                               (_%$%K251352251370%_
                                (lambda (_%rest251367%_ _%sys251368%_)
                                  (if (string-prefix?
                                       _%sys251368%_
                                       _%sys-type-str251343%_)
                                      _%sys251368%_
                                      (_%lp251345%_ _%rest251367%_)))))
                          (if (pair? _%$%rest251348251356%_)
                              (let ((_%$%hd251353251373%_
                                     (##car _%$%rest251348251356%_))
                                    (_%$%tl251354251375%_
                                     (##cdr _%$%rest251348251356%_)))
                                (let* ((_%sys251378%_ _%$%hd251353251373%_)
                                       (_%rest251380%_ _%$%tl251354251375%_))
                                  (_%$%K251352251370%_
                                   _%rest251380%_
                                   _%sys251378%_)))
                              (_%$%else251350251364%_))))))))
          (##fast-call gx#core-bind-feature!__% 'gerbil '#f '0 _%self251269%_)
          (##fast-call
           gx#core-bind-feature!__%
           (##fast-call gerbil-system)
           '#f
           '0
           _%self251269%_)
          (let* ((_%$%g251284251296%_ (system-type))
                 (_%$%else251286251304%_ (lambda () '#!void))
                 (_%$%K251288251317%_
                  (lambda (_%sys-type251307%_
                           _%sys-vendor251308%_
                           _%sys-cpu251309%_)
                    (##fast-call
                     gx#core-bind-feature!__%
                     _%sys-cpu251309%_
                     '#f
                     '0
                     _%self251269%_)
                    (##fast-call
                     gx#core-bind-feature!__%
                     _%sys-type251307%_
                     '#f
                     '0
                     _%self251269%_)
                    (if (_%linux-variant?251282%_ _%sys-type251307%_)
                        (##fast-call
                         gx#core-bind-feature!__%
                         (##string->symbol '"linux")
                         '#f
                         '0
                         _%self251269%_)
                        (let ((_%$e251312%_
                               (_%bsd-variant251283%_ _%sys-type251307%_)))
                          (if _%$e251312%_
                              (let ((_%sys-prefix251315%_ _%$e251312%_))
                                (##fast-call
                                 gx#core-bind-feature!__%
                                 (##string->symbol '"bsd")
                                 '#f
                                 '0
                                 _%self251269%_)
                                (##fast-call
                                 gx#core-bind-feature!__%
                                 (string->symbol _%sys-prefix251315%_)
                                 '#f
                                 '0
                                 _%self251269%_))
                              '#!void))))))
            (if (pair? _%$%g251284251296%_)
                (let ((_%$%hd251289251320%_ (##car _%$%g251284251296%_))
                      (_%$%tl251290251322%_ (##cdr _%$%g251284251296%_)))
                  (let ((_%sys-cpu251325%_ _%$%hd251289251320%_))
                    (if (pair? _%$%tl251290251322%_)
                        (let ((_%$%hd251291251327%_
                               (##car _%$%tl251290251322%_))
                              (_%$%tl251292251329%_
                               (##cdr _%$%tl251290251322%_)))
                          (let ((_%sys-vendor251332%_ _%$%hd251291251327%_))
                            (if (pair? _%$%tl251292251329%_)
                                (let ((_%$%hd251293251334%_
                                       (##car _%$%tl251292251329%_))
                                      (_%$%tl251294251336%_
                                       (##cdr _%$%tl251292251329%_)))
                                  (let ((_%sys-type251339%_
                                         _%$%hd251293251334%_))
                                    (if (null? _%$%tl251294251336%_)
                                        (_%$%K251288251317%_
                                         _%sys-type251339%_
                                         _%sys-vendor251332%_
                                         _%sys-cpu251325%_)
                                        '#!void)))
                                '#!void)))
                        '#!void)))
                '#!void))
          (if (##fast-call gerbil-runtime-smp?)
              (##fast-call
               gx#core-bind-feature!__%
               'gerbil-smp
               '#f
               '0
               _%self251269%_)
              '#!void)))))
  (##fast-call
   bind-method!__%
   gx#expander-context::t
   'bind-core-features!
   gx#expander-context::bind-core-features!
   '#f))
