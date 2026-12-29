(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (not safe))
  (define gx#core-compile-top-syntax
    (lambda (_%stx251101%_)
      (let* ((_%$%e251102251109%_ _%stx251101%_)
             (_%$%E251104251113%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e251102251109%_)))
             (_%$%E251103251127%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e251102251109%_)
                    (let ((_%$%e251105251117%_
                           (##fast-call gx#syntax-e _%$%e251102251109%_)))
                      (let ((_%$%hd251106251120%_ (##car _%$%e251105251117%_))
                            (_%$%tl251107251122%_ (##cdr _%$%e251105251117%_)))
                        (let* ((_%form251125%_ _%$%hd251106251120%_)
                               (__self251130
                                (##fast-call
                                 gx#syntax-local-e__0
                                 _%form251125%_))
                               (__method251131
                                (##fast-call
                                 method-ref
                                 __self251130
                                 'compile-top-syntax)))
                          (if __method251131
                              (__method251131 __self251130 _%stx251101%_)
                              (begin
                                (error '"Missing method"
                                       __self251130
                                       'compile-top-syntax)
                                '#!void)))))
                    (_%$%E251104251113%_)))))
        (_%$%E251103251127%_))))
  (define gx#core-expander::compile-top-syntax
    (lambda (_%self251041%_ _%stx251042%_)
      (let* ((_%self251052%_ _%self251041%_)
             (_%$%self251063251071%_ _%self251052%_)
             (_%$%E251065251074%_
              (lambda ()
                (error '"No clause matching"
                       _%$%self251063251071%_
                       '((core-expander _ _ K)))
                '#!void))
             (_%$%K251066251087%_
              (lambda (_%K251077%_)
                (let ((_%$e251079%_ (##fast-call gx#stx-source _%stx251042%_)))
                  (if _%$e251079%_
                      (##fast-call
                       gx#stx-wrap-source
                       (_%K251077%_ _%stx251042%_)
                       _%$e251079%_)
                      (_%K251077%_ _%stx251042%_)))))
             (_%$%e251067251090%_
              (##unchecked-structure-ref _%$%self251063251071%_ '1 '#f '#f))
             (_%$%e251068251093%_
              (##unchecked-structure-ref _%$%self251063251071%_ '2 '#f '#f))
             (_%$%e251069251096%_
              (##unchecked-structure-ref _%$%self251063251071%_ '3 '#f '#f))
             (_%K251099%_ _%$%e251069251096%_))
        (_%$%K251066251087%_ _%K251099%_))))
  (##fast-call
   bind-method!__%
   gx#core-expander::t
   'compile-top-syntax
   gx#core-expander::compile-top-syntax
   '#f)
  (define gx#core-compile-top-error
    (lambda (_%stx250916%_)
      (gx#raise-syntax-error 'compile '"Cannot compile form" _%stx250916%_)))
  (define gx#core-compile-top-begin%
    (lambda (_%stx250886%_)
      (let* ((_%$%e250887250894%_ _%stx250886%_)
             (_%$%E250889250898%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e250887250894%_)))
             (_%$%E250888250912%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e250887250894%_)
                    (let ((_%$%e250890250902%_
                           (##fast-call gx#syntax-e _%$%e250887250894%_)))
                      (let ((_%$%hd250891250905%_ (##car _%$%e250890250902%_))
                            (_%$%tl250892250907%_ (##cdr _%$%e250890250902%_)))
                        (let ((_%body250910%_ _%$%tl250892250907%_))
                          (cons '%#begin
                                (##fast-call
                                 gx#stx-map1
                                 gx#core-compile-top-syntax
                                 _%body250910%_)))))
                    (_%$%E250889250898%_)))))
        (_%$%E250888250912%_))))
  (define gx#core-compile-top-begin-syntax%
    (lambda (_%stx250855%_)
      (let* ((_%$%e250856250863%_ _%stx250855%_)
             (_%$%E250858250867%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e250856250863%_)))
             (_%$%E250857250882%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e250856250863%_)
                    (let ((_%$%e250859250871%_
                           (##fast-call gx#syntax-e _%$%e250856250863%_)))
                      (let ((_%$%hd250860250874%_ (##car _%$%e250859250871%_))
                            (_%$%tl250861250876%_ (##cdr _%$%e250859250871%_)))
                        (let ((_%body250879%_ _%$%tl250861250876%_))
                          (cons '%#begin-syntax
                                (##fast-call
                                 call-with-parameters__1
                                 (lambda ()
                                   (##fast-call
                                    gx#stx-map1
                                    gx#core-compile-top-syntax
                                    _%body250879%_))
                                 gx#current-expander-phi
                                 (fx+ (gx#current-expander-phi) '1))))))
                    (_%$%E250858250867%_)))))
        (_%$%E250857250882%_))))
  (define gx#core-compile-top-begin-foreign%
    (lambda (_%stx250825%_)
      (let* ((_%$%e250826250833%_ _%stx250825%_)
             (_%$%E250828250837%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e250826250833%_)))
             (_%$%E250827250851%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e250826250833%_)
                    (let ((_%$%e250829250841%_
                           (##fast-call gx#syntax-e _%$%e250826250833%_)))
                      (let ((_%$%hd250830250844%_ (##car _%$%e250829250841%_))
                            (_%$%tl250831250846%_ (##cdr _%$%e250829250841%_)))
                        (let ((_%body250849%_ _%$%tl250831250846%_))
                          (cons '%#begin-foreign _%body250849%_))))
                    (_%$%E250828250837%_)))))
        (_%$%E250827250851%_))))
  (define gx#core-compile-top-begin-annotation%
    (lambda (_%stx250647%_)
      (let* ((_%$%e250648250693%_ _%stx250647%_)
             (_%$%E250682250697%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e250648250693%_)))
             (_%$%E250666250729%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e250648250693%_)
                    (let ((_%$%e250683250701%_
                           (##fast-call gx#syntax-e _%$%e250648250693%_)))
                      (let ((_%$%hd250684250704%_ (##car _%$%e250683250701%_))
                            (_%$%tl250685250706%_ (##cdr _%$%e250683250701%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl250685250706%_)
                            (let ((_%$%e250686250709%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl250685250706%_)))
                              (let ((_%$%hd250687250712%_
                                     (##car _%$%e250686250709%_))
                                    (_%$%tl250688250714%_
                                     (##cdr _%$%e250686250709%_)))
                                (let ((_%ann250717%_ _%$%hd250687250712%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl250688250714%_)
                                      (let ((_%$%e250689250719%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl250688250714%_)))
                                        (let ((_%$%hd250690250722%_
                                               (##car _%$%e250689250719%_))
                                              (_%$%tl250691250724%_
                                               (##cdr _%$%e250689250719%_)))
                                          (let ((_%expr250727%_
                                                 _%$%hd250690250722%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl250691250724%_)
                                                (gx#core-compile-top-syntax
                                                 _%expr250727%_)
                                                (_%$%E250682250697%_)))))
                                      (_%$%E250682250697%_)))))
                            (_%$%E250682250697%_))))
                    (_%$%E250682250697%_))))
             (_%$%E250650250775%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e250648250693%_)
                    (let ((_%$%e250667250733%_
                           (##fast-call gx#syntax-e _%$%e250648250693%_)))
                      (let ((_%$%hd250668250736%_ (##car _%$%e250667250733%_))
                            (_%$%tl250669250738%_ (##cdr _%$%e250667250733%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl250669250738%_)
                            (let ((_%$%e250670250741%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl250669250738%_)))
                              (let ((_%$%hd250671250744%_
                                     (##car _%$%e250670250741%_))
                                    (_%$%tl250672250746%_
                                     (##cdr _%$%e250670250741%_)))
                                (if (##fast-call
                                     gx#stx-pair?
                                     _%$%hd250671250744%_)
                                    (let ((_%$%e250676250749%_
                                           (##fast-call
                                            gx#syntax-e
                                            _%$%hd250671250744%_)))
                                      (let ((_%$%hd250677250752%_
                                             (##car _%$%e250676250749%_))
                                            (_%$%tl250678250754%_
                                             (##cdr _%$%e250676250749%_)))
                                        (if (and (##fast-call
                                                  gx#identifier?
                                                  _%$%hd250677250752%_)
                                                 (##fast-call
                                                  gx#core-identifier=?
                                                  _%$%hd250677250752%_
                                                  '@fn-union-proof))
                                            (if (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl250678250754%_)
                                                (let ((_%$%e250679250757%_
                                                       (##fast-call
                                                        gx#syntax-e
                                                        _%$%tl250678250754%_)))
                                                  (let ((_%$%hd250680250760%_
                                                         (##car _%$%e250679250757%_))
                                                        (_%$%tl250681250762%_
                                                         (##cdr _%$%e250679250757%_)))
                                                    (if (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl250681250762%_)
                                                        (if (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl250672250746%_)
                                                            (let ((_%$%e250673250765%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#syntax-e _%$%tl250672250746%_)))
                      (let ((_%$%hd250674250768%_ (##car _%$%e250673250765%_))
                            (_%$%tl250675250770%_ (##cdr _%$%e250673250765%_)))
                        (let ((_%expr250773%_ _%$%hd250674250768%_))
                          (if (##fast-call gx#stx-null? _%$%tl250675250770%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Erased union member needs a statically verified procedure signature"
                               _%stx250647%_
                               _%expr250773%_)
                              (_%$%E250666250729%_)))))
                    (_%$%E250666250729%_))
                (_%$%E250666250729%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E250666250729%_))
                                            (_%$%E250666250729%_))))
                                    (_%$%E250666250729%_))))
                            (_%$%E250666250729%_))))
                    (_%$%E250666250729%_))))
             (_%$%E250649250821%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e250648250693%_)
                    (let ((_%$%e250651250779%_
                           (##fast-call gx#syntax-e _%$%e250648250693%_)))
                      (let ((_%$%hd250652250782%_ (##car _%$%e250651250779%_))
                            (_%$%tl250653250784%_ (##cdr _%$%e250651250779%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl250653250784%_)
                            (let ((_%$%e250654250787%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl250653250784%_)))
                              (let ((_%$%hd250655250790%_
                                     (##car _%$%e250654250787%_))
                                    (_%$%tl250656250792%_
                                     (##cdr _%$%e250654250787%_)))
                                (if (##fast-call
                                     gx#stx-pair?
                                     _%$%hd250655250790%_)
                                    (let ((_%$%e250660250795%_
                                           (##fast-call
                                            gx#syntax-e
                                            _%$%hd250655250790%_)))
                                      (let ((_%$%hd250661250798%_
                                             (##car _%$%e250660250795%_))
                                            (_%$%tl250662250800%_
                                             (##cdr _%$%e250660250795%_)))
                                        (if (and (##fast-call
                                                  gx#identifier?
                                                  _%$%hd250661250798%_)
                                                 (##fast-call
                                                  gx#core-identifier=?
                                                  _%$%hd250661250798%_
                                                  '@quantified-cast))
                                            (if (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl250662250800%_)
                                                (let ((_%$%e250663250803%_
                                                       (##fast-call
                                                        gx#syntax-e
                                                        _%$%tl250662250800%_)))
                                                  (let ((_%$%hd250664250806%_
                                                         (##car _%$%e250663250803%_))
                                                        (_%$%tl250665250808%_
                                                         (##cdr _%$%e250663250803%_)))
                                                    (if (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl250665250808%_)
                                                        (if (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl250656250792%_)
                                                            (let ((_%$%e250657250811%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#syntax-e _%$%tl250656250792%_)))
                      (let ((_%$%hd250658250814%_ (##car _%$%e250657250811%_))
                            (_%$%tl250659250816%_ (##cdr _%$%e250657250811%_)))
                        (let ((_%expr250819%_ _%$%hd250658250814%_))
                          (if (##fast-call gx#stx-null? _%$%tl250659250816%_)
                              (gx#raise-syntax-error
                               '#f
                               '"This erased type requires compiler verification or an explicit :-"
                               _%stx250647%_
                               _%expr250819%_)
                              (_%$%E250650250775%_)))))
                    (_%$%E250650250775%_))
                (_%$%E250650250775%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E250650250775%_))
                                            (_%$%E250650250775%_))))
                                    (_%$%E250650250775%_))))
                            (_%$%E250650250775%_))))
                    (_%$%E250650250775%_)))))
        (_%$%E250649250821%_))))
  (define gx#core-compile-top-import%
    (lambda (_%stx250617%_)
      (let* ((_%$%e250618250625%_ _%stx250617%_)
             (_%$%E250620250629%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e250618250625%_)))
             (_%$%E250619250643%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e250618250625%_)
                    (let ((_%$%e250621250633%_
                           (##fast-call gx#syntax-e _%$%e250618250625%_)))
                      (let ((_%$%hd250622250636%_ (##car _%$%e250621250633%_))
                            (_%$%tl250623250638%_ (##cdr _%$%e250621250633%_)))
                        (let ((_%body250641%_ _%$%tl250623250638%_))
                          (cons '%#import _%body250641%_))))
                    (_%$%E250620250629%_)))))
        (_%$%E250619250643%_))))
  (define gx#core-compile-top-module%
    (lambda (_%stx250574%_)
      (let* ((_%$%e250575250585%_ _%stx250574%_)
             (_%$%E250577250589%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e250575250585%_)))
             (_%$%E250576250613%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e250575250585%_)
                    (let ((_%$%e250578250593%_
                           (##fast-call gx#syntax-e _%$%e250575250585%_)))
                      (let ((_%$%hd250579250596%_ (##car _%$%e250578250593%_))
                            (_%$%tl250580250598%_ (##cdr _%$%e250578250593%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl250580250598%_)
                            (let ((_%$%e250581250601%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl250580250598%_)))
                              (let ((_%$%hd250582250604%_
                                     (##car _%$%e250581250601%_))
                                    (_%$%tl250583250606%_
                                     (##cdr _%$%e250581250601%_)))
                                (let* ((_%hd250609%_ _%$%hd250582250604%_)
                                       (_%body250611%_ _%$%tl250583250606%_))
                                  (cons '%#module
                                        (cons (##structure-ref
                                               (##fast-call
                                                gx#syntax-local-e__0
                                                _%hd250609%_)
                                               '1
                                               gx#expander-context::t
                                               '#f)
                                              (##fast-call
                                               gx#stx-map1
                                               gx#core-compile-top-syntax
                                               _%body250611%_))))))
                            (_%$%E250577250589%_))))
                    (_%$%E250577250589%_)))))
        (_%$%E250576250613%_))))
  (define gx#core-compile-top-export%
    (lambda (_%stx250544%_)
      (let* ((_%$%e250545250552%_ _%stx250544%_)
             (_%$%E250547250556%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e250545250552%_)))
             (_%$%E250546250570%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e250545250552%_)
                    (let ((_%$%e250548250560%_
                           (##fast-call gx#syntax-e _%$%e250545250552%_)))
                      (let ((_%$%hd250549250563%_ (##car _%$%e250548250560%_))
                            (_%$%tl250550250565%_ (##cdr _%$%e250548250560%_)))
                        (let ((_%body250568%_ _%$%tl250550250565%_))
                          (cons '%#export _%body250568%_))))
                    (_%$%E250547250556%_)))))
        (_%$%E250546250570%_))))
  (define gx#core-compile-top-provide%
    (lambda (_%stx250514%_)
      (let* ((_%$%e250515250522%_ _%stx250514%_)
             (_%$%E250517250526%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e250515250522%_)))
             (_%$%E250516250540%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e250515250522%_)
                    (let ((_%$%e250518250530%_
                           (##fast-call gx#syntax-e _%$%e250515250522%_)))
                      (let ((_%$%hd250519250533%_ (##car _%$%e250518250530%_))
                            (_%$%tl250520250535%_ (##cdr _%$%e250518250530%_)))
                        (let ((_%body250538%_ _%$%tl250520250535%_))
                          (cons '%#provide _%body250538%_))))
                    (_%$%E250517250526%_)))))
        (_%$%E250516250540%_))))
  (define gx#core-compile-top-extern%
    (lambda (_%stx250484%_)
      (let* ((_%$%e250485250492%_ _%stx250484%_)
             (_%$%E250487250496%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e250485250492%_)))
             (_%$%E250486250510%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e250485250492%_)
                    (let ((_%$%e250488250500%_
                           (##fast-call gx#syntax-e _%$%e250485250492%_)))
                      (let ((_%$%hd250489250503%_ (##car _%$%e250488250500%_))
                            (_%$%tl250490250505%_ (##cdr _%$%e250488250500%_)))
                        (let ((_%body250508%_ _%$%tl250490250505%_))
                          (cons '%#extern _%body250508%_))))
                    (_%$%E250487250496%_)))))
        (_%$%E250486250510%_))))
  (define gx#core-compile-top-define-values%
    (lambda (_%stx250430%_)
      (let* ((_%$%e250431250444%_ _%stx250430%_)
             (_%$%E250433250448%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e250431250444%_)))
             (_%$%E250432250480%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e250431250444%_)
                    (let ((_%$%e250434250452%_
                           (##fast-call gx#syntax-e _%$%e250431250444%_)))
                      (let ((_%$%hd250435250455%_ (##car _%$%e250434250452%_))
                            (_%$%tl250436250457%_ (##cdr _%$%e250434250452%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl250436250457%_)
                            (let ((_%$%e250437250460%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl250436250457%_)))
                              (let ((_%$%hd250438250463%_
                                     (##car _%$%e250437250460%_))
                                    (_%$%tl250439250465%_
                                     (##cdr _%$%e250437250460%_)))
                                (let ((_%hd250468%_ _%$%hd250438250463%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl250439250465%_)
                                      (let ((_%$%e250440250470%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl250439250465%_)))
                                        (let ((_%$%hd250441250473%_
                                               (##car _%$%e250440250470%_))
                                              (_%$%tl250442250475%_
                                               (##cdr _%$%e250440250470%_)))
                                          (let ((_%expr250478%_
                                                 _%$%hd250441250473%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl250442250475%_)
                                                (cons '%#define-values
                                                      (cons (##fast-call
                                                             gx#stx-map1
                                                             gx#core-compile-top-runtime-bind
                                                             _%hd250468%_)
                                                            (cons (gx#core-compile-top-syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%expr250478%_)
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E250433250448%_)))))
                                      (_%$%E250433250448%_)))))
                            (_%$%E250433250448%_))))
                    (_%$%E250433250448%_)))))
        (_%$%E250432250480%_))))
  (define gx#core-compile-top-define-syntax%
    (lambda (_%stx250375%_)
      (let* ((_%$%e250376250389%_ _%stx250375%_)
             (_%$%E250378250393%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e250376250389%_)))
             (_%$%E250377250426%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e250376250389%_)
                    (let ((_%$%e250379250397%_
                           (##fast-call gx#syntax-e _%$%e250376250389%_)))
                      (let ((_%$%hd250380250400%_ (##car _%$%e250379250397%_))
                            (_%$%tl250381250402%_ (##cdr _%$%e250379250397%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl250381250402%_)
                            (let ((_%$%e250382250405%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl250381250402%_)))
                              (let ((_%$%hd250383250408%_
                                     (##car _%$%e250382250405%_))
                                    (_%$%tl250384250410%_
                                     (##cdr _%$%e250382250405%_)))
                                (let ((_%hd250413%_ _%$%hd250383250408%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl250384250410%_)
                                      (let ((_%$%e250385250415%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl250384250410%_)))
                                        (let ((_%$%hd250386250418%_
                                               (##car _%$%e250385250415%_))
                                              (_%$%tl250387250420%_
                                               (##cdr _%$%e250385250415%_)))
                                          (let ((_%expr250423%_
                                                 _%$%hd250386250418%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl250387250420%_)
                                                (cons '%#define-syntax
                                                      (cons _%hd250413%_
                                                            (cons (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           call-with-parameters__1
                           (lambda ()
                             (gx#core-compile-top-syntax _%expr250423%_))
                           gx#current-expander-phi
                           (fx+ (gx#current-expander-phi) '1))
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E250378250393%_)))))
                                      (_%$%E250378250393%_)))))
                            (_%$%E250378250393%_))))
                    (_%$%E250378250393%_)))))
        (_%$%E250377250426%_))))
  (define gx#core-compile-top-define-alias%
    (lambda (_%stx250345%_)
      (let* ((_%$%e250346250353%_ _%stx250345%_)
             (_%$%E250348250357%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e250346250353%_)))
             (_%$%E250347250371%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e250346250353%_)
                    (let ((_%$%e250349250361%_
                           (##fast-call gx#syntax-e _%$%e250346250353%_)))
                      (let ((_%$%hd250350250364%_ (##car _%$%e250349250361%_))
                            (_%$%tl250351250366%_ (##cdr _%$%e250349250361%_)))
                        (let ((_%body250369%_ _%$%tl250351250366%_))
                          (cons '%#define-alias _%body250369%_))))
                    (_%$%E250348250357%_)))))
        (_%$%E250347250371%_))))
  (define gx#core-compile-top-define-runtime%
    (lambda (_%stx250315%_)
      (let* ((_%$%e250316250323%_ _%stx250315%_)
             (_%$%E250318250327%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e250316250323%_)))
             (_%$%E250317250341%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e250316250323%_)
                    (let ((_%$%e250319250331%_
                           (##fast-call gx#syntax-e _%$%e250316250323%_)))
                      (let ((_%$%hd250320250334%_ (##car _%$%e250319250331%_))
                            (_%$%tl250321250336%_ (##cdr _%$%e250319250331%_)))
                        (let ((_%body250339%_ _%$%tl250321250336%_))
                          (cons '%#define-runtime _%body250339%_))))
                    (_%$%E250318250327%_)))))
        (_%$%E250317250341%_))))
  (define gx#core-compile-top-declare%
    (lambda (_%stx250285%_)
      (let* ((_%$%e250286250293%_ _%stx250285%_)
             (_%$%E250288250297%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e250286250293%_)))
             (_%$%E250287250311%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e250286250293%_)
                    (let ((_%$%e250289250301%_
                           (##fast-call gx#syntax-e _%$%e250286250293%_)))
                      (let ((_%$%hd250290250304%_ (##car _%$%e250289250301%_))
                            (_%$%tl250291250306%_ (##cdr _%$%e250289250301%_)))
                        (let ((_%decls250309%_ _%$%tl250291250306%_))
                          (cons '%#declare _%decls250309%_))))
                    (_%$%E250288250297%_)))))
        (_%$%E250287250311%_))))
  (define gx#core-compile-top-lambda%
    (lambda (_%stx250255%_)
      (let* ((_%$%e250256250263%_ _%stx250255%_)
             (_%$%E250258250267%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e250256250263%_)))
             (_%$%E250257250281%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e250256250263%_)
                    (let ((_%$%e250259250271%_
                           (##fast-call gx#syntax-e _%$%e250256250263%_)))
                      (let ((_%$%hd250260250274%_ (##car _%$%e250259250271%_))
                            (_%$%tl250261250276%_ (##cdr _%$%e250259250271%_)))
                        (let ((_%clause250279%_ _%$%tl250261250276%_))
                          (cons '%#lambda
                                (gx#core-compile-top-lambda-clause
                                 _%clause250279%_)))))
                    (_%$%E250258250267%_)))))
        (_%$%E250257250281%_))))
  (define gx#core-compile-top-lambda-clause
    (lambda (_%stx250212%_)
      (let* ((_%$%e250213250223%_ _%stx250212%_)
             (_%$%E250215250227%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e250213250223%_)))
             (_%$%E250214250251%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e250213250223%_)
                    (let ((_%$%e250216250231%_
                           (##fast-call gx#syntax-e _%$%e250213250223%_)))
                      (let ((_%$%hd250217250234%_ (##car _%$%e250216250231%_))
                            (_%$%tl250218250236%_ (##cdr _%$%e250216250231%_)))
                        (let ((_%hd250239%_ _%$%hd250217250234%_))
                          (if (##fast-call gx#stx-pair? _%$%tl250218250236%_)
                              (let ((_%$%e250219250241%_
                                     (##fast-call
                                      gx#syntax-e
                                      _%$%tl250218250236%_)))
                                (let ((_%$%hd250220250244%_
                                       (##car _%$%e250219250241%_))
                                      (_%$%tl250221250246%_
                                       (##cdr _%$%e250219250241%_)))
                                  (let ((_%body250249%_ _%$%hd250220250244%_))
                                    (if (##fast-call
                                         gx#stx-null?
                                         _%$%tl250221250246%_)
                                        (cons (##fast-call
                                               gx#stx-map1
                                               gx#core-compile-top-runtime-bind
                                               _%hd250239%_)
                                              (cons (gx#core-compile-top-syntax
                                                     _%body250249%_)
                                                    '()))
                                        (_%$%E250215250227%_)))))
                              (_%$%E250215250227%_)))))
                    (_%$%E250215250227%_)))))
        (_%$%E250214250251%_))))
  (define gx#core-compile-top-case-lambda%
    (lambda (_%stx250182%_)
      (let* ((_%$%e250183250190%_ _%stx250182%_)
             (_%$%E250185250194%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e250183250190%_)))
             (_%$%E250184250208%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e250183250190%_)
                    (let ((_%$%e250186250198%_
                           (##fast-call gx#syntax-e _%$%e250183250190%_)))
                      (let ((_%$%hd250187250201%_ (##car _%$%e250186250198%_))
                            (_%$%tl250188250203%_ (##cdr _%$%e250186250198%_)))
                        (let ((_%clauses250206%_ _%$%tl250188250203%_))
                          (cons '%#case-lambda
                                (##fast-call
                                 gx#stx-map1
                                 gx#core-compile-top-lambda-clause
                                 _%clauses250206%_)))))
                    (_%$%E250185250194%_)))))
        (_%$%E250184250208%_))))
  (define gx#core-compile-top-let-values%__%
    (lambda (_%stx250117%_ _%form250118%_)
      (let* ((_%$%e250119250132%_ _%stx250117%_)
             (_%$%E250121250136%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e250119250132%_)))
             (_%$%E250120250168%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e250119250132%_)
                    (let ((_%$%e250122250140%_
                           (##fast-call gx#syntax-e _%$%e250119250132%_)))
                      (let ((_%$%hd250123250143%_ (##car _%$%e250122250140%_))
                            (_%$%tl250124250145%_ (##cdr _%$%e250122250140%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl250124250145%_)
                            (let ((_%$%e250125250148%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl250124250145%_)))
                              (let ((_%$%hd250126250151%_
                                     (##car _%$%e250125250148%_))
                                    (_%$%tl250127250153%_
                                     (##cdr _%$%e250125250148%_)))
                                (let ((_%hd250156%_ _%$%hd250126250151%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl250127250153%_)
                                      (let ((_%$%e250128250158%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl250127250153%_)))
                                        (let ((_%$%hd250129250161%_
                                               (##car _%$%e250128250158%_))
                                              (_%$%tl250130250163%_
                                               (##cdr _%$%e250128250158%_)))
                                          (let ((_%body250166%_
                                                 _%$%hd250129250161%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl250130250163%_)
                                                (cons _%form250118%_
                                                      (cons (##fast-call
                                                             gx#stx-map1
                                                             gx#core-compile-top-lambda-clause
                                                             _%hd250156%_)
                                                            (cons (gx#core-compile-top-syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%body250166%_)
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E250121250136%_)))))
                                      (_%$%E250121250136%_)))))
                            (_%$%E250121250136%_))))
                    (_%$%E250121250136%_)))))
        (_%$%E250120250168%_))))
  (define gx#core-compile-top-let-values%__0
    (lambda (_%stx250175%_)
      (let ((_%form250177%_ '%#let-values))
        (gx#core-compile-top-let-values%__% _%stx250175%_ _%form250177%_))))
  (define gx#core-compile-top-let-values%
    (lambda (_g251132_ #!optional (_g251133_ '#!missing-argument))
      (cond ((##eq? _g251133_ '#!missing-argument)
             (gx#core-compile-top-let-values%__0 _g251132_))
            (else (gx#core-compile-top-let-values%__% _g251132_ _g251133_)))))
  (define gx#core-compile-top-letrec-values%
    (lambda (_%stx250114%_)
      (gx#core-compile-top-let-values%__% _%stx250114%_ '%#letrec-values)))
  (define gx#core-compile-top-letrec*-values%
    (lambda (_%stx250112%_)
      (gx#core-compile-top-let-values%__% _%stx250112%_ '%#letrec*-values)))
  (define gx#core-compile-top-quote%
    (lambda (_%stx250071%_)
      (let* ((_%$%e250072250082%_ _%stx250071%_)
             (_%$%E250074250086%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e250072250082%_)))
             (_%$%E250073250108%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e250072250082%_)
                    (let ((_%$%e250075250090%_
                           (##fast-call gx#syntax-e _%$%e250072250082%_)))
                      (let ((_%$%hd250076250093%_ (##car _%$%e250075250090%_))
                            (_%$%tl250077250095%_ (##cdr _%$%e250075250090%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl250077250095%_)
                            (let ((_%$%e250078250098%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl250077250095%_)))
                              (let ((_%$%hd250079250101%_
                                     (##car _%$%e250078250098%_))
                                    (_%$%tl250080250103%_
                                     (##cdr _%$%e250078250098%_)))
                                (let ((_%e250106%_ _%$%hd250079250101%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl250080250103%_)
                                      (cons '%#quote
                                            (cons (##fast-call
                                                   gx#syntax->datum
                                                   _%e250106%_)
                                                  '()))
                                      (_%$%E250074250086%_)))))
                            (_%$%E250074250086%_))))
                    (_%$%E250074250086%_)))))
        (_%$%E250073250108%_))))
  (define gx#core-compile-top-quote-syntax%
    (lambda (_%stx250030%_)
      (let* ((_%$%e250031250041%_ _%stx250030%_)
             (_%$%E250033250045%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e250031250041%_)))
             (_%$%E250032250067%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e250031250041%_)
                    (let ((_%$%e250034250049%_
                           (##fast-call gx#syntax-e _%$%e250031250041%_)))
                      (let ((_%$%hd250035250052%_ (##car _%$%e250034250049%_))
                            (_%$%tl250036250054%_ (##cdr _%$%e250034250049%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl250036250054%_)
                            (let ((_%$%e250037250057%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl250036250054%_)))
                              (let ((_%$%hd250038250060%_
                                     (##car _%$%e250037250057%_))
                                    (_%$%tl250039250062%_
                                     (##cdr _%$%e250037250057%_)))
                                (let ((_%e250065%_ _%$%hd250038250060%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl250039250062%_)
                                      (cons '%#quote-syntax
                                            (cons (##fast-call
                                                   gx#core-quote-syntax__0
                                                   _%e250065%_)
                                                  '()))
                                      (_%$%E250033250045%_)))))
                            (_%$%E250033250045%_))))
                    (_%$%E250033250045%_)))))
        (_%$%E250032250067%_))))
  (define gx#core-compile-top-call%
    (lambda (_%stx249987%_)
      (let* ((_%$%e249988249998%_ _%stx249987%_)
             (_%$%E249990250002%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e249988249998%_)))
             (_%$%E249989250026%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e249988249998%_)
                    (let ((_%$%e249991250006%_
                           (##fast-call gx#syntax-e _%$%e249988249998%_)))
                      (let ((_%$%hd249992250009%_ (##car _%$%e249991250006%_))
                            (_%$%tl249993250011%_ (##cdr _%$%e249991250006%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl249993250011%_)
                            (let ((_%$%e249994250014%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl249993250011%_)))
                              (let ((_%$%hd249995250017%_
                                     (##car _%$%e249994250014%_))
                                    (_%$%tl249996250019%_
                                     (##cdr _%$%e249994250014%_)))
                                (let* ((_%rator250022%_ _%$%hd249995250017%_)
                                       (_%args250024%_ _%$%tl249996250019%_))
                                  (cons '%#call
                                        (cons (gx#core-compile-top-syntax
                                               _%rator250022%_)
                                              (##fast-call
                                               gx#stx-map1
                                               gx#core-compile-top-syntax
                                               _%args250024%_))))))
                            (_%$%E249990250002%_))))
                    (_%$%E249990250002%_)))))
        (_%$%E249989250026%_))))
  (define gx#core-compile-top-if%
    (lambda (_%stx249920%_)
      (let* ((_%$%e249921249937%_ _%stx249920%_)
             (_%$%E249923249941%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e249921249937%_)))
             (_%$%E249922249983%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e249921249937%_)
                    (let ((_%$%e249924249945%_
                           (##fast-call gx#syntax-e _%$%e249921249937%_)))
                      (let ((_%$%hd249925249948%_ (##car _%$%e249924249945%_))
                            (_%$%tl249926249950%_ (##cdr _%$%e249924249945%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl249926249950%_)
                            (let ((_%$%e249927249953%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl249926249950%_)))
                              (let ((_%$%hd249928249956%_
                                     (##car _%$%e249927249953%_))
                                    (_%$%tl249929249958%_
                                     (##cdr _%$%e249927249953%_)))
                                (let ((_%test249961%_ _%$%hd249928249956%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl249929249958%_)
                                      (let ((_%$%e249930249963%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl249929249958%_)))
                                        (let ((_%$%hd249931249966%_
                                               (##car _%$%e249930249963%_))
                                              (_%$%tl249932249968%_
                                               (##cdr _%$%e249930249963%_)))
                                          (let ((_%K249971%_
                                                 _%$%hd249931249966%_))
                                            (if (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl249932249968%_)
                                                (let ((_%$%e249933249973%_
                                                       (##fast-call
                                                        gx#syntax-e
                                                        _%$%tl249932249968%_)))
                                                  (let ((_%$%hd249934249976%_
                                                         (##car _%$%e249933249973%_))
                                                        (_%$%tl249935249978%_
                                                         (##cdr _%$%e249933249973%_)))
                                                    (let ((_%E249981%_
                                                           _%$%hd249934249976%_))
                                                      (if (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl249935249978%_)
                                                          (cons '%#if
                                                                (cons (gx#core-compile-top-syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%test249961%_)
                              (cons (gx#core-compile-top-syntax _%K249971%_)
                                    (cons (gx#core-compile-top-syntax
                                           _%E249981%_)
                                          '()))))
                  (_%$%E249923249941%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E249923249941%_)))))
                                      (_%$%E249923249941%_)))))
                            (_%$%E249923249941%_))))
                    (_%$%E249923249941%_)))))
        (_%$%E249922249983%_))))
  (define gx#core-compile-top-ref%
    (lambda (_%stx249879%_)
      (let* ((_%$%e249880249890%_ _%stx249879%_)
             (_%$%E249882249894%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e249880249890%_)))
             (_%$%E249881249916%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e249880249890%_)
                    (let ((_%$%e249883249898%_
                           (##fast-call gx#syntax-e _%$%e249880249890%_)))
                      (let ((_%$%hd249884249901%_ (##car _%$%e249883249898%_))
                            (_%$%tl249885249903%_ (##cdr _%$%e249883249898%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl249885249903%_)
                            (let ((_%$%e249886249906%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl249885249903%_)))
                              (let ((_%$%hd249887249909%_
                                     (##car _%$%e249886249906%_))
                                    (_%$%tl249888249911%_
                                     (##cdr _%$%e249886249906%_)))
                                (let ((_%id249914%_ _%$%hd249887249909%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl249888249911%_)
                                      (if (##fast-call
                                           gx#identifier?
                                           _%id249914%_)
                                          (cons '%#ref
                                                (cons (gx#core-compile-top-runtime-ref
                                                       _%id249914%_)
                                                      '()))
                                          (_%$%E249882249894%_))
                                      (_%$%E249882249894%_)))))
                            (_%$%E249882249894%_))))
                    (_%$%E249882249894%_)))))
        (_%$%E249881249916%_))))
  (define gx#core-compile-top-setq%
    (lambda (_%stx249825%_)
      (let* ((_%$%e249826249839%_ _%stx249825%_)
             (_%$%E249828249843%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e249826249839%_)))
             (_%$%E249827249875%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e249826249839%_)
                    (let ((_%$%e249829249847%_
                           (##fast-call gx#syntax-e _%$%e249826249839%_)))
                      (let ((_%$%hd249830249850%_ (##car _%$%e249829249847%_))
                            (_%$%tl249831249852%_ (##cdr _%$%e249829249847%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl249831249852%_)
                            (let ((_%$%e249832249855%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl249831249852%_)))
                              (let ((_%$%hd249833249858%_
                                     (##car _%$%e249832249855%_))
                                    (_%$%tl249834249860%_
                                     (##cdr _%$%e249832249855%_)))
                                (let ((_%id249863%_ _%$%hd249833249858%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl249834249860%_)
                                      (let ((_%$%e249835249865%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl249834249860%_)))
                                        (let ((_%$%hd249836249868%_
                                               (##car _%$%e249835249865%_))
                                              (_%$%tl249837249870%_
                                               (##cdr _%$%e249835249865%_)))
                                          (let ((_%expr249873%_
                                                 _%$%hd249836249868%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl249837249870%_)
                                                (if (##fast-call
                                                     gx#identifier?
                                                     _%id249863%_)
                                                    (cons '%#set!
                                                          (cons (gx#core-compile-top-runtime-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%id249863%_)
                        (cons (gx#core-compile-top-syntax _%expr249873%_)
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E249828249843%_))
                                                (_%$%E249828249843%_)))))
                                      (_%$%E249828249843%_)))))
                            (_%$%E249828249843%_))))
                    (_%$%E249828249843%_)))))
        (_%$%E249827249875%_))))
  (define gx#core-compile-top-runtime-ref
    (lambda (_%id249819%_)
      (let ((_%$e249821%_ (##fast-call gx#resolve-identifier__0 _%id249819%_)))
        (if _%$e249821%_
            (##unchecked-structure-ref _%$e249821%_ '1 '#f '#f)
            _%id249819%_))))
  (define gx#core-compile-top-runtime-bind
    (lambda (_%hd249817%_)
      (if (##fast-call gx#identifier? _%hd249817%_)
          (gx#core-compile-top-runtime-ref _%hd249817%_)
          '#f))))
