(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |[1]#_g231879_|
    (##structure
     gx#syntax-quote::t
     'List
     #f
     (gx#import-module '(:gerbil/core/contract TypeReference))
     '()
     #f))
  (define |[1]#_g231880_|
    (##structure
     gx#syntax-quote::t
     ':t
     #f
     (gx#import-module '(:gerbil/core/mop MOP-system-classes))
     '()
     #f))
  (define |[1]#_g231881_|
    (##structure
     gx#syntax-quote::t
     ':string
     #f
     (gx#import-module '(:gerbil/core/mop MOP-system-classes))
     '()
     #f))
  (begin
    (define gerbil/runtime/loader~0~types#__load-path
      (gerbil/core/contract~TypeInfo#make-type-application-info
       '|gerbil/core/contract~TypeReference[:0:]#List|
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g231879_|)
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g231880_|)
       (list (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g231881_|))))
    (define gerbil/runtime/loader~0~types#load-path
      (gerbil/core/contract~TypeInfo#restore-signature
       '((() (List :string)))
       '#t
       'lambda))
    (define gerbil/runtime/loader~0~types#add-load-path!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((paths rest #f ())) #f))
       '#t
       'lambda))
    (define gerbil/runtime/loader~0~types#set-load-path!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((paths required #f (: (List :string)))) #f))
       '#t
       'lambda))
    (define gerbil/runtime/loader~0~types#load-module
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((modpath required #f (: :string))) #f))
       '#t
       'lambda))
    (define gerbil/runtime/loader~0~types#load-module-from-file
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((modpath required #f (: :string))
           (path required #f (: :string))
           (linker optional linker: (:? :string)))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/loader~0~types#reload-module-from-file
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((modpath required #f (: :string))
           (path required #f (: :string))
           (linker optional linker: (:? :string)))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/loader~0~types#__load-module-from-path
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((modpath required #f ())
           (path required #f ())
           (linker required #f ())
           (reload? optional #f ())
           (fetch? optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/loader~0~types#reload-module!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((modpath required #f (: :string))) #f))
       '#t
       'lambda))
    (define gerbil/runtime/loader~0~types#list-modules
      (gerbil/core/contract~TypeInfo#restore-signature
       '((() (AList :string :t)))
       '#t
       'lambda))
    (define gerbil/runtime/loader~0~types#module-load-order
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((modpath required #f (: :string))) :integer))
       '#t
       'lambda))))
