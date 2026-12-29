(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |gxc[1]#_g482251_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/compiler/driver~0~types#remove-output-file
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((path required #f (: :string))) :void))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#replace-output-file
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((path required #f (: :string))
           (write-file required #f (: :procedure)))
          :void))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#ModuleDependencies?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g482251_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/driver~0~types#ModuleDependencies-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g482251_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/driver~0~types#ModuleDependencies-imports
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g482251_|)
       'imports
       '#t
       '#f))
    (define gerbil/compiler/driver~0~types#ModuleDependencies-files
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g482251_|)
       'files
       '#t
       '#f))
    (define gerbil/compiler/driver~0~types#ModuleDependencies-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g482251_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/driver~0~types#ModuleDependencies-imports-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g482251_|)
       'imports
       '#t
       '#f))
    (define gerbil/compiler/driver~0~types#ModuleDependencies-files-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g482251_|)
       'files
       '#t
       '#f))
    (define gerbil/compiler/driver~0~types#&ModuleDependencies-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g482251_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/driver~0~types#&ModuleDependencies-imports
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g482251_|)
       'imports
       '#f
       '#f))
    (define gerbil/compiler/driver~0~types#&ModuleDependencies-files
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g482251_|)
       'files
       '#f
       '#f))
    (define gerbil/compiler/driver~0~types#&ModuleDependencies-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g482251_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/driver~0~types#&ModuleDependencies-imports-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g482251_|)
       'imports
       '#f
       '#f))
    (define gerbil/compiler/driver~0~types#&ModuleDependencies-files-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g482251_|)
       'files
       '#f
       '#f))
    (define gerbil/compiler/driver~0~types#module-file-id
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((id required #f (: :symbol))) :symbol))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#module-source-file?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((path required #f (: :string))) :boolean))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#module-source-changed?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((ctx required #f ()) (file required #f (: :string))) :boolean))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#input-files-changed?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((ctx required #f ())) :boolean))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#module-stale-source
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((ctx required #f ())
           (path required #f (: :string))
           (checked required #f ())
           (import-source required #f ()))
          (Maybe :string)))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#module-build-dependencies
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((path required #f (: :string)) (checked optional #f (: HashTable)))
          ModuleDependencies))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#module-dependencies->datum
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((dependencies required #f (: ModuleDependencies))) List))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#compile-dependency-graph
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((paths required #f (: List)) (opts optional #f ())) List))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#compile-module-source
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((srcpath required #f (: :string)) (opts optional #f ())) List))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#gambit-c-compiler
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((gsc optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#gerbil-configured-ld-options
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((command optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#compile-module
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((srcpath required #f ()) (opts optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#compile-exe
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((srcpath required #f ()) (opts optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#module-build-options
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((modules required #f (: List))) #f))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#order-link-options
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((options required #f (: List))) #f))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#delete-exe-stub-files
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((output-scm required #f (: :string))
           (keep-scm? required #f ())
           (files required #f (: List)))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#compile-ssxi-code
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((ctx required #f (:- module-context)) (records required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#compile-scm-file
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((path required #f ())
           (code required #f ())
           (phi? optional #f ())
           (inline? optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#gsc-link-options
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((phi? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#gsc-cc-options
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((phi? optional #f ()) (static? optional static: ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#gsc-ld-options
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((phi? optional #f ()) (static? optional static: ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#shell-quote
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((str required #f (: :string))) :string))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#execute-native-compile-job!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((job required #f ()) (run optional #f ())) :void))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#queue-native-compile-job!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((job required #f ())) :void))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#invoke
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((program required #f ())
           (args required #f ())
           (stdout-redirection optional stdout-redirection: ())
           (stderr-redirection optional stderr-redirection: ()))
          #f))
       '#t
       'lambda))))
