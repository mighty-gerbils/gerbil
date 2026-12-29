(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |[1]#_g190611_|
    (gx#core-deserialize-mark
     '(0 (new-value . _%new-value190524%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions))))
  (define |[1]#_g190612_|
    (##structure
     gx#syntax-quote::t
     'new-value
     #f
     (gx#current-expander-context)
     (##list |[1]#_g190611_|)
     #f))
  (define |[1]#_g190622_|
    (gx#core-deserialize-mark
     '(0 (new-value . _%new-value190235%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions))))
  (define |[1]#_g190623_|
    (##structure
     gx#syntax-quote::t
     'new-value
     #f
     (gx#current-expander-context)
     (##list |[1]#_g190622_|)
     #f))
  (begin
    (define |[:0:]#@build-manifest-set!|
      (let ((__tmp190614 (gx#datum->syntax '#f 'build-manifest-set!))
            (__tmp190613 (gx#datum->syntax '#f '__build-manifest-set!))
            (__tmp190610
             (cons (cons (gx#datum->syntax |[1]#_g190612_| 'new-value '#f '#f)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (cons (gx#datum->syntax '#f 'AList)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':string)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        ':string)
                                                       '())))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp190614
         __tmp190613
         __tmp190610)))
    (define |[:0:]#@display-build-manifest|
      (let ((__tmp190617 (gx#datum->syntax '#f 'display-build-manifest))
            (__tmp190616 (gx#datum->syntax '#f '__display-build-manifest))
            (__tmp190615
             (cons (cons (gx#datum->syntax '#f 'manifest)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (cons (gx#datum->syntax '#f 'AList)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':string)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        ':string)
                                                       '())))
                                     (cons (gx#datum->syntax '#f ':=)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  '__build-manifest)
                                                 '())))))
                   (cons (cons (gx#datum->syntax '#f 'port)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':port)
                                           (cons (gx#datum->syntax '#f ':=)
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'current-output-port)
                                                             '())
                                                       '())))))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp190617
         __tmp190616
         __tmp190615)))
    (define |[:0:]#@build-manifest-string|
      (let ((__tmp190620 (gx#datum->syntax '#f 'build-manifest-string))
            (__tmp190619 (gx#datum->syntax '#f '__build-manifest-string))
            (__tmp190618
             (cons (cons (gx#datum->syntax '#f 'manifest)
                         (cons (gx#datum->syntax '#f ':^)
                               (cons (cons (gx#datum->syntax '#f 'AList)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':string)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        ':string)
                                                       '())))
                                     (cons (gx#datum->syntax '#f ':=)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  '__build-manifest)
                                                 '())))))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp190620
         __tmp190619
         __tmp190618)))
    (define |[:0:]#@gerbil-greeting-set!|
      (let ((__tmp190625 (gx#datum->syntax '#f 'gerbil-greeting-set!))
            (__tmp190624 (gx#datum->syntax '#f '__gerbil-greeting-set!))
            (__tmp190621
             (cons (cons (gx#datum->syntax |[1]#_g190623_| 'new-value '#f '#f)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':string) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp190625
         __tmp190624
         __tmp190621)))))
