(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare
    (not optimize-dead-definitions
         builtin::t
         subtyped::t
         structure::t
         immediate::t
         special::t
         atom::t
         char::t
         boolean::t
         true::t
         false::t
         eof::t
         void::t
         unbound::t
         unbound2::t
         dssl-token::t
         optional::t
         rest::t
         key::t
         number::t
         real::t
         integer::t
         fixnum::t
         bignum::t
         ratnum::t
         flonum::t
         stflonum::t
         haflonum::t
         cpxnum::t
         symbolic::t
         symbol::t
         keyword::t
         pair::t
         null::t
         sequence::t
         vector::t
         string::t
         hvector::t
         u8vector::t
         s8vector::t
         u16vector::t
         s16vector::t
         u32vector::t
         s32vector::t
         u64vector::t
         s64vector::t
         f32vector::t
         f64vector::t
         values::t
         box::t
         frame::t
         continuation::t
         promise::t
         weak::t
         foreign::t
         procedure::t
         return::t))
  (define builtin::t
    (let ((__tmp203605 (cons t::t '())))
      (##fast-call __make-system-class 'builtin __tmp203605 '())))
  (define subtyped::t
    (let ((__tmp203606 (cons builtin::t '())))
      (##fast-call __make-system-class 'subtyped __tmp203606 '())))
  (define structure::t
    (let ((__tmp203607 (cons subtyped::t '())))
      (##fast-call __make-system-class 'structure __tmp203607 '())))
  (define immediate::t
    (let ((__tmp203608 (cons builtin::t '())))
      (##fast-call
       __make-system-class
       'immediate
       __tmp203608
       '((acyclic: . #t)))))
  (define special::t
    (let ((__tmp203609 (cons immediate::t '())))
      (##fast-call
       __make-system-class
       'special
       __tmp203609
       '((acyclic: . #t)))))
  (define atom::t
    (let ((__tmp203610 (cons special::t '())))
      (##fast-call __make-system-class 'atom __tmp203610 '((acyclic: . #t)))))
  (define char::t
    (let ((__tmp203611 (cons special::t '())))
      (##fast-call __make-system-class 'char __tmp203611 '((acyclic: . #t)))))
  (define boolean::t
    (let ((__tmp203612 (cons special::t '())))
      (##fast-call
       __make-system-class
       'boolean
       __tmp203612
       '((acyclic: . #t)))))
  (define true::t
    (let ((__tmp203613 (cons boolean::t (cons atom::t '()))))
      (##fast-call __make-system-class 'true __tmp203613 '((acyclic: . #t)))))
  (define false::t
    (let ((__tmp203614 (cons boolean::t (cons atom::t '()))))
      (##fast-call __make-system-class 'false __tmp203614 '((acyclic: . #t)))))
  (define eof::t
    (let ((__tmp203615 (cons atom::t '())))
      (##fast-call __make-system-class 'eof __tmp203615 '((acyclic: . #t)))))
  (define void::t
    (let ((__tmp203616 (cons atom::t '())))
      (##fast-call __make-system-class 'void __tmp203616 '((acyclic: . #t)))))
  (define unbound::t
    (let ((__tmp203617 (cons atom::t '())))
      (##fast-call
       __make-system-class
       'unbound
       __tmp203617
       '((acyclic: . #t)))))
  (define unbound2::t
    (let ((__tmp203618 (cons atom::t '())))
      (##fast-call
       __make-system-class
       'unbound2
       __tmp203618
       '((acyclic: . #t)))))
  (define unused::t
    (let ((__tmp203619 (cons atom::t '())))
      (##fast-call
       __make-system-class
       'unused
       __tmp203619
       '((acyclic: . #t)))))
  (define deleted::t
    (let ((__tmp203620 (cons atom::t '())))
      (##fast-call
       __make-system-class
       'deleted
       __tmp203620
       '((acyclic: . #t)))))
  (define absent::t
    (let ((__tmp203621 (cons atom::t '())))
      (##fast-call
       __make-system-class
       'absent
       __tmp203621
       '((acyclic: . #t)))))
  (define dssl-token::t
    (let ((__tmp203622 (cons atom::t '())))
      (##fast-call
       __make-system-class
       'dssl-token
       __tmp203622
       '((acyclic: . #t)))))
  (define optional::t
    (let ((__tmp203623 (cons dssl-token::t '())))
      (##fast-call
       __make-system-class
       'optional
       __tmp203623
       '((acyclic: . #t)))))
  (define rest::t
    (let ((__tmp203624 (cons dssl-token::t '())))
      (##fast-call __make-system-class 'rest __tmp203624 '((acyclic: . #t)))))
  (define key::t
    (let ((__tmp203625 (cons dssl-token::t '())))
      (##fast-call __make-system-class 'key __tmp203625 '((acyclic: . #t)))))
  (define unknown::t
    (let ((__tmp203626 (cons atom::t '())))
      (##fast-call
       __make-system-class
       'unknown
       __tmp203626
       '((acyclic: . #t)))))
  (define number::t
    (let ((__tmp203627 (cons builtin::t '())))
      (##fast-call
       __make-system-class
       'number
       __tmp203627
       '((acyclic: . #t)))))
  (define real::t
    (let ((__tmp203628 (cons number::t '())))
      (##fast-call __make-system-class 'real __tmp203628 '((acyclic: . #t)))))
  (define integer::t
    (let ((__tmp203629 (cons real::t '())))
      (##fast-call
       __make-system-class
       'integer
       __tmp203629
       '((acyclic: . #t)))))
  (define fixnum::t
    (let ((__tmp203630 (cons integer::t (cons immediate::t '()))))
      (##fast-call
       __make-system-class
       'fixnum
       __tmp203630
       '((acyclic: . #t)))))
  (define bignum::t
    (let ((__tmp203631 (cons integer::t (cons subtyped::t '()))))
      (##fast-call
       __make-system-class
       'bignum
       __tmp203631
       '((acyclic: . #t)))))
  (define ratnum::t
    (let ((__tmp203632 (cons real::t (cons subtyped::t '()))))
      (##fast-call
       __make-system-class
       'ratnum
       __tmp203632
       '((acyclic: . #t)))))
  (define flonum::t
    (let ((__tmp203633 (cons real::t '())))
      (##fast-call
       __make-system-class
       'flonum
       __tmp203633
       '((acyclic: . #t)))))
  (define stflonum::t
    (let ((__tmp203634 (cons flonum::t (cons immediate::t '()))))
      (##fast-call
       __make-system-class
       'stflonum
       __tmp203634
       '((acyclic: . #t)))))
  (define haflonum::t
    (let ((__tmp203635 (cons flonum::t (cons subtyped::t '()))))
      (##fast-call
       __make-system-class
       'haflonum
       __tmp203635
       '((acyclic: . #t)))))
  (define cpxnum::t
    (let ((__tmp203636 (cons number::t (cons subtyped::t '()))))
      (##fast-call
       __make-system-class
       'cpxnum
       __tmp203636
       '((acyclic: . #t)))))
  (define symbolic::t
    (let ((__tmp203637 (cons subtyped::t '())))
      (##fast-call
       __make-system-class
       'symbolic
       __tmp203637
       '((acyclic: . #t)))))
  (define symbol::t
    (let ((__tmp203638 (cons symbolic::t '())))
      (##fast-call
       __make-system-class
       'symbol
       __tmp203638
       '((acyclic: . #t)))))
  (define keyword::t
    (let ((__tmp203639 (cons symbolic::t '())))
      (##fast-call
       __make-system-class
       'keyword
       __tmp203639
       '((acyclic: . #t)))))
  (define pair::t
    (let ((__tmp203640 (cons subtyped::t '())))
      (##fast-call __make-system-class 'pair __tmp203640 '())))
  (define null::t
    (let ((__tmp203641 (cons atom::t '())))
      (##fast-call __make-system-class 'null __tmp203641 '((acyclic: . #t)))))
  (define sequence::t
    (let ((__tmp203642 (cons subtyped::t '())))
      (##fast-call __make-system-class 'sequence __tmp203642 '())))
  (define vector::t
    (let ((__tmp203643 (cons sequence::t '())))
      (##fast-call __make-system-class 'vector __tmp203643 '())))
  (define string::t
    (let ((__tmp203644 (cons sequence::t '())))
      (##fast-call
       __make-system-class
       'string
       __tmp203644
       '((acyclic: . #t)))))
  (define hvector::t
    (let ((__tmp203645 (cons sequence::t '())))
      (##fast-call
       __make-system-class
       'hvector
       __tmp203645
       '((acyclic: . #t)))))
  (define u8vector::t
    (let ((__tmp203646 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       'u8vector
       __tmp203646
       '((acyclic: . #t)))))
  (define s8vector::t
    (let ((__tmp203647 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       's8vector
       __tmp203647
       '((acyclic: . #t)))))
  (define u16vector::t
    (let ((__tmp203648 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       'u16vector
       __tmp203648
       '((acyclic: . #t)))))
  (define s16vector::t
    (let ((__tmp203649 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       's16vector
       __tmp203649
       '((acyclic: . #t)))))
  (define u32vector::t
    (let ((__tmp203650 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       'u32vector
       __tmp203650
       '((acyclic: . #t)))))
  (define s32vector::t
    (let ((__tmp203651 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       's32vector
       __tmp203651
       '((acyclic: . #t)))))
  (define u64vector::t
    (let ((__tmp203652 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       'u64vector
       __tmp203652
       '((acyclic: . #t)))))
  (define s64vector::t
    (let ((__tmp203653 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       's64vector
       __tmp203653
       '((acyclic: . #t)))))
  (define f32vector::t
    (let ((__tmp203654 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       'f32vector
       __tmp203654
       '((acyclic: . #t)))))
  (define f64vector::t
    (let ((__tmp203655 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       'f64vector
       __tmp203655
       '((acyclic: . #t)))))
  (define hunk::t
    (let ((__tmp203656 (cons subtyped::t '())))
      (##fast-call __make-system-class 'hunk __tmp203656 '())))
  (define values::t
    (let ((__tmp203657 (cons hunk::t (cons sequence::t '()))))
      (##fast-call __make-system-class 'values __tmp203657 '())))
  (define box::t
    (let ((__tmp203658 (cons hunk::t '())))
      (##fast-call __make-system-class 'box __tmp203658 '())))
  (define frame::t
    (let ((__tmp203659 (cons subtyped::t '())))
      (##fast-call __make-system-class 'frame __tmp203659 '())))
  (define continuation::t
    (let ((__tmp203660 (cons subtyped::t '())))
      (##fast-call __make-system-class 'continuation __tmp203660 '())))
  (define promise::t
    (let ((__tmp203661 (cons subtyped::t '())))
      (##fast-call __make-system-class 'promise __tmp203661 '())))
  (define weak::t
    (let ((__tmp203662 (cons subtyped::t '())))
      (##fast-call __make-system-class 'weak __tmp203662 '())))
  (define foreign::t
    (let ((__tmp203663 (cons subtyped::t '())))
      (##fast-call
       __make-system-class
       'foreign
       __tmp203663
       '((acyclic: . #t)))))
  (define procedure::t
    (let ((__tmp203664 (cons subtyped::t '())))
      (##fast-call __make-system-class 'procedure __tmp203664 '())))
  (define return::t
    (let ((__tmp203665 (cons subtyped::t '())))
      (##fast-call __make-system-class 'return __tmp203665 '())))
  (define time::t
    (let ((__tmp203666 (macro-type-time)))
      (##fast-call __shadow-class__% __tmp203666 '((acyclic: . #t)))))
  (define thread::t
    (let ((__tmp203667 (macro-type-thread)))
      (##fast-call __shadow-class__% __tmp203667 '())))
  (define thread-group::t
    (let ((__tmp203668 (macro-type-tgroup)))
      (##fast-call __shadow-class__% __tmp203668 '())))
  (define mutex::t
    (let ((__tmp203669 (macro-type-mutex)))
      (##fast-call __shadow-class__% __tmp203669 '())))
  (define condvar::t
    (let ((__tmp203670 (macro-type-condvar)))
      (##fast-call __shadow-class__% __tmp203670 '())))
  (define port::t
    (let ((__tmp203671 (macro-type-port)))
      (##fast-call __shadow-class__% __tmp203671 '())))
  (define object-port::t
    (let ((__tmp203672 (macro-type-object-port)))
      (##fast-call __shadow-class__% __tmp203672 '())))
  (define character-port::t
    (let ((__tmp203673 (macro-type-character-port)))
      (##fast-call __shadow-class__% __tmp203673 '())))
  (define byte-port::t
    (let ((__tmp203674 (macro-type-byte-port)))
      (##fast-call __shadow-class__% __tmp203674 '())))
  (define device-port::t
    (let ((__tmp203675 (macro-type-device-port)))
      (##fast-call __shadow-class__% __tmp203675 '())))
  (define vector-port::t
    (let ((__tmp203676 (macro-type-vector-port)))
      (##fast-call __shadow-class__% __tmp203676 '())))
  (define string-port::t
    (let ((__tmp203677 (macro-type-string-port)))
      (##fast-call __shadow-class__% __tmp203677 '())))
  (define u8vector-port::t
    (let ((__tmp203678 (macro-type-u8vector-port)))
      (##fast-call __shadow-class__% __tmp203678 '())))
  (define raw-device-port::t
    (let ((__tmp203679 (macro-type-raw-device-port)))
      (##fast-call __shadow-class__% __tmp203679 '())))
  (define tcp-server-port::t
    (let ((__tmp203680 (macro-type-tcp-server-port)))
      (##fast-call __shadow-class__% __tmp203680 '())))
  (define udp-port::t
    (let ((__tmp203681 (macro-type-udp-port)))
      (##fast-call __shadow-class__% __tmp203681 '())))
  (define directory-port::t
    (let ((__tmp203682 (macro-type-directory-port)))
      (##fast-call __shadow-class__% __tmp203682 '())))
  (define event-queue-port::t
    (let ((__tmp203683 (macro-type-event-queue-port)))
      (##fast-call __shadow-class__% __tmp203683 '())))
  (define table::t
    (let ((__tmp203684 (macro-type-table)))
      (##fast-call __shadow-class__% __tmp203684 '())))
  (define readenv::t
    (let ((__tmp203685 (macro-type-readenv)))
      (##fast-call __shadow-class__% __tmp203685 '())))
  (define writeenv::t
    (let ((__tmp203686 (macro-type-writeenv)))
      (##fast-call __shadow-class__% __tmp203686 '())))
  (define readtable::t
    (let ((__tmp203687 (macro-type-readtable)))
      (##fast-call __shadow-class__% __tmp203687 '())))
  (define processor::t
    (let ((__tmp203688 (macro-type-processor)))
      (##fast-call __shadow-class__% __tmp203688 '())))
  (define vm::t
    (let ((__tmp203689 (macro-type-vm)))
      (##fast-call __shadow-class__% __tmp203689 '())))
  (define file-info::t
    (let ((__tmp203690 (macro-type-file-info)))
      (##fast-call __shadow-class__% __tmp203690 '((acyclic: . #t)))))
  (define socket-info::t
    (let ((__tmp203691 (macro-type-socket-info)))
      (##fast-call __shadow-class__% __tmp203691 '((acyclic: . #t)))))
  (define address-info::t
    (let ((__tmp203692 (macro-type-address-info)))
      (##fast-call __shadow-class__% __tmp203692 '((acyclic: . #t)))))
  (define builtin-object?
    (lambda (_%obj203601%_)
      (let ((_%$e203603%_ (not (##structure? _%obj203601%_))))
        (if _%$e203603%_
            _%$e203603%_
            (not (##structure-instance-of?
                  (##structure-type _%obj203601%_)
                  'class))))))
  (define builtin-subtyped?
    (lambda (_%obj203598%_)
      (if (##mem-allocated? _%obj203598%_)
          (builtin-object? _%obj203598%_)
          '#f)))
  (define builtin-structure?
    (lambda (_%obj203596%_)
      (if (##structure? _%obj203596%_)
          (not (##structure-instance-of?
                (##structure-type _%obj203596%_)
                'class))
          '#f)))
  (define atom?
    (lambda (_%obj203593%_)
      (if (##special? _%obj203593%_)
          (##fx< (##type-cast _%obj203593%_ '0) '0)
          '#f)))
  (define special-object? (lambda (_%obj203590%_) (##special? _%obj203590%_)))
  (define unbound-object?
    (lambda (_%obj203588%_) (eq? _%obj203588%_ '#!unbound)))
  (define unbound2-object?
    (lambda (_%obj203586%_) (eq? _%obj203586%_ '#!unbound2)))
  (define unused-object?
    (lambda (_%obj203584%_) (eq? _%obj203584%_ (macro-unused-obj))))
  (define deleted-object?
    (lambda (_%obj203582%_) (eq? _%obj203582%_ (macro-deleted-obj))))
  (define absent-object?
    (lambda (_%obj203580%_) (eq? _%obj203580%_ (macro-absent-obj))))
  (define dssl-token?
    (lambda (_%obj203572%_)
      (let ((_%$e203574%_ (eq? _%obj203572%_ '#!key)))
        (if _%$e203574%_
            _%$e203574%_
            (let ((_%$e203577%_ (eq? _%obj203572%_ '#!optional)))
              (if _%$e203577%_ _%$e203577%_ (eq? _%obj203572%_ '#!rest)))))))
  (define dssl-key? (lambda (_%obj203570%_) (eq? _%obj203570%_ '#!key)))
  (define dssl-optional?
    (lambda (_%obj203568%_) (eq? _%obj203568%_ '#!optional)))
  (define dssl-rest? (lambda (_%obj203566%_) (eq? _%obj203566%_ '#!rest)))
  (define stflonum?
    (lambda (_%obj203563%_)
      (if (##mem-allocated? _%obj203563%_) '#f (flonum? _%obj203563%_))))
  (define haflonum?
    (lambda (_%obj203560%_)
      (if (##mem-allocated? _%obj203560%_) (flonum? _%obj203560%_) '#f)))
  (define __subtyped-class-sequence
    (let ((_%vec203557%_ (##make-vector '32 '#f)))
      (vector-set! _%vec203557%_ (macro-subtype-boxvalues) '#t)
      (vector-set! _%vec203557%_ (macro-subtype-vector) '#t)
      (vector-set! _%vec203557%_ (macro-subtype-string) '#t)
      (vector-set! _%vec203557%_ (macro-subtype-s8vector) '#t)
      (vector-set! _%vec203557%_ (macro-subtype-u8vector) '#t)
      (vector-set! _%vec203557%_ (macro-subtype-s16vector) '#t)
      (vector-set! _%vec203557%_ (macro-subtype-u16vector) '#t)
      (vector-set! _%vec203557%_ (macro-subtype-s32vector) '#t)
      (vector-set! _%vec203557%_ (macro-subtype-u32vector) '#t)
      (vector-set! _%vec203557%_ (macro-subtype-f32vector) '#t)
      (vector-set! _%vec203557%_ (macro-subtype-s64vector) '#t)
      (vector-set! _%vec203557%_ (macro-subtype-u64vector) '#t)
      (vector-set! _%vec203557%_ (macro-subtype-f64vector) '#t)
      _%vec203557%_))
  (define sequence?
    (lambda (_%obj203554%_)
      (if (##subtyped? _%obj203554%_)
          (##vector-ref __subtyped-class-sequence (##subtype _%obj203554%_))
          (##vector? _%obj203554%_))))
  (define __subtyped-class-hvector
    (let ((_%vec203551%_ (##make-vector '32 '#f)))
      (vector-set! _%vec203551%_ (macro-subtype-s8vector) '#t)
      (vector-set! _%vec203551%_ (macro-subtype-u8vector) '#t)
      (vector-set! _%vec203551%_ (macro-subtype-s16vector) '#t)
      (vector-set! _%vec203551%_ (macro-subtype-u16vector) '#t)
      (vector-set! _%vec203551%_ (macro-subtype-s32vector) '#t)
      (vector-set! _%vec203551%_ (macro-subtype-u32vector) '#t)
      (vector-set! _%vec203551%_ (macro-subtype-f32vector) '#t)
      (vector-set! _%vec203551%_ (macro-subtype-s64vector) '#t)
      (vector-set! _%vec203551%_ (macro-subtype-u64vector) '#t)
      (vector-set! _%vec203551%_ (macro-subtype-f64vector) '#t)
      _%vec203551%_))
  (define hvector?
    (lambda (_%obj203548%_)
      (if (##subtyped? _%obj203548%_)
          (##vector-ref __subtyped-class-hvector (##subtype _%obj203548%_))
          '#f)))
  (define weak?
    (lambda (_%obj203545%_)
      (if (##subtyped? _%obj203545%_)
          (eq? (##subtype _%obj203545%_) (macro-subtype-weak))
          '#f)))
  (define object-port?
    (lambda (_%obj203543%_)
      (##structure-instance-of?
       _%obj203543%_
       (##type-id (macro-type-object-port)))))
  (define character-port?
    (lambda (_%obj203541%_)
      (##structure-instance-of?
       _%obj203541%_
       (##type-id (macro-type-character-port)))))
  (define byte-port?
    (lambda (_%obj203539%_)
      (##structure-instance-of?
       _%obj203539%_
       (##type-id (macro-type-byte-port)))))
  (define device-port?
    (lambda (_%obj203537%_)
      (##structure-instance-of?
       _%obj203537%_
       (##type-id (macro-type-device-port)))))
  (define vector-port?
    (lambda (_%obj203535%_)
      (##structure-instance-of?
       _%obj203535%_
       (##type-id (macro-type-vector-port)))))
  (define string-port?
    (lambda (_%obj203533%_)
      (##structure-instance-of?
       _%obj203533%_
       (##type-id (macro-type-string-port)))))
  (define u8vector-port?
    (lambda (_%obj203531%_)
      (##structure-instance-of?
       _%obj203531%_
       (##type-id (macro-type-u8vector-port)))))
  (define raw-device-port?
    (lambda (_%obj203529%_)
      (##structure-instance-of?
       _%obj203529%_
       (##type-id (macro-type-raw-device-port)))))
  (define tcp-server-port?
    (lambda (_%obj203527%_)
      (##structure-instance-of?
       _%obj203527%_
       (##type-id (macro-type-tcp-server-port)))))
  (define udp-port?
    (lambda (_%obj203525%_)
      (##structure-instance-of?
       _%obj203525%_
       (##type-id (macro-type-udp-port)))))
  (define directory-port?
    (lambda (_%obj203523%_)
      (##structure-instance-of?
       _%obj203523%_
       (##type-id (macro-type-directory-port)))))
  (define event-queue-port?
    (lambda (_%obj203521%_)
      (##structure-instance-of?
       _%obj203521%_
       (##type-id (macro-type-event-queue-port)))))
  (define readenv?
    (lambda (_%obj203519%_)
      (##structure-instance-of?
       _%obj203519%_
       (##type-id (macro-type-readenv)))))
  (define writeenv?
    (lambda (_%obj203517%_)
      (##structure-instance-of?
       _%obj203517%_
       (##type-id (macro-type-writeenv)))))
  (define vm?
    (lambda (_%obj203515%_)
      (##structure-instance-of? _%obj203515%_ (##type-id (macro-type-vm))))))
