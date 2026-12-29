(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |[1]#_g190600_|
    (##structure
     gx#syntax-quote::t
     'List
     #f
     (gx#import-module '(:gerbil/core/contract TypeReference))
     '()
     #f))
  (define |[1]#_g190601_|
    (##structure
     gx#syntax-quote::t
     ':t
     #f
     (gx#import-module '(:gerbil/core/mop MOP-system-classes))
     '()
     #f))
  (define |[1]#_g190602_|
    (##structure
     gx#syntax-quote::t
     'Pair
     #f
     (gx#import-module '(:gerbil/core/contract TypeReference))
     '()
     #f))
  (define |[1]#_g190603_|
    (##structure
     gx#syntax-quote::t
     ':pair
     #f
     (gx#import-module '(:gerbil/core/mop MOP-system-classes))
     '()
     #f))
  (define |[1]#_g190604_|
    (##structure
     gx#syntax-quote::t
     ':string
     #f
     (gx#import-module '(:gerbil/core/mop MOP-system-classes))
     '()
     #f))
  (define |[1]#_g190605_|
    (gx#core-deserialize-mark
     '(0 (new-value . _%new-value190524%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions))))
  (define |[1]#_g190606_|
    (##structure
     gx#syntax-quote::t
     'new-value
     #f
     (gx#current-expander-context)
     (##list |[1]#_g190605_|)
     #f))
  (define |[1]#_g190607_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |[1]#_g190608_|
    (gx#core-deserialize-mark
     '(0 (new-value . _%new-value190235%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions))))
  (define |[1]#_g190609_|
    (##structure
     gx#syntax-quote::t
     'new-value
     #f
     (gx#current-expander-context)
     (##list |[1]#_g190608_|)
     #f))
  (begin
    (define gerbil/runtime/system~0~types#__build-manifest
      (gerbil/core/contract~TypeInfo#make-type-application-info
       '|gerbil/core/contract~TypeReference[:0:]#List|
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g190600_|)
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g190601_|)
       (list (gerbil/core/contract~TypeInfo#make-type-application-info
              '|gerbil/core/contract~TypeReference[:0:]#Pair|
              (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g190602_|)
              (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g190603_|)
              (list (gerbil/core/mop~MOP-2#declaration-type-value
                     |[1]#_g190604_|)
                    (gerbil/core/mop~MOP-2#declaration-type-value
                     |[1]#_g190604_|))))))
    (define gerbil/runtime/system~0~types#build-manifest-set!
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g190606_| 'new-value)
                               |[1]#_g190607_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: (AList :string :string)))))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/system~0~types#display-build-manifest
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((manifest optional #f (: (AList :string :string)))
           (port optional #f (: :port)))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/system~0~types#build-manifest/layer
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((layer required #f ())) (AList :string :string)))
       '#t
       'lambda))
    (define gerbil/runtime/system~0~types#build-manifest/head
      (gerbil/core/contract~TypeInfo#restore-signature
       '((() (AList :string :string)))
       '#t
       'lambda))
    (define gerbil/runtime/system~0~types#build-manifest-string
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((manifest optional #f (:^ (AList :string :string)))) :string))
       '#t
       'lambda))
    (define gerbil/runtime/system~0~types#gerbil-system-version-string
      (gerbil/core/contract~TypeInfo#restore-signature
       '((() :string))
       '#t
       'lambda))
    (define gerbil/runtime/system~0~types#gerbil-greeting-set!
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g190609_| 'new-value)
                               |[1]#_g190607_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :string))))
                   '#f))
       '#f
       'lambda))))
