;;; -*- Gerbil -*-
;;; © vyzo
;;; Base C bindings for the native target.
;; Share the package namespace with the pointer and struct bindings.
namespace: std/ffi

(require ,(compilation-target? C))
(import (for-syntax :gerbil/expander ./struct)
        :std/error ./struct)
(export #t (import: ./struct))

(module FFIMethods
  (import ClassMeta)
  (export #t)

  (defmethod-for-meta :u8vector (expand-ffi-c-prepare self arg)
    arg)

  (defmethod-for-meta :u8vector (expand-ffi-c-unwrap self raw-arg arg)
    (string-append "___U8* " arg " = ___U8VECTOR_AS(___U8*, " raw-arg ")"))

  (defmethod-for-meta :fixnum (expand-ffi-c-prepare self arg)
    arg)

  (defmethod-for-meta :fixnum (expand-ffi-c-unwrap self raw-arg arg)
    (string-append "int " arg " = ___INT(" raw-arg ")"))

  (defmethod-for-meta :flonum (expand-ffi-c-prepare self arg)
    arg)

  (defmethod-for-meta :flonum (expand-ffi-c-unwrap self raw-arg arg)
    (string-append "double " arg " = ___F64UNBOX(" raw-arg ")"))

  (defmethod-for-meta :fixnum (expand-ffi-c-wrap self code)
    (string-append "___FIX(" code ")"))

  (defmethod-for-meta :flonum (expand-ffi-c-wrap self code)
    (string-append "___F64BOX(" code ")"))

  (defmethod-for-meta :void (expand-ffi-c-wrap self code)
    (string-append "({" code "; ___VOID;})"))

  (defmethod-for-meta raw-c-struct (expand-ffi-c-prepare self arg)
    ['raw-c-struct-body arg])

  (defmethod-for-meta raw-c-struct (expand-ffi-c-unwrap self raw-arg arg)
    (let (type (string-append "struct " (symbol->string (!class-type-name self)) "*"))
      (string-append type " " arg " = ___U8VECTOR_AS(" type ", " raw-arg ")"))))

(import (for-syntax FFIMethods))

(deferror-class AllocationError () foreign-allocation-error?)
(defraise/context (raise-allocation-error where irritants ...)
  (AllocationError "foreign memory allocation failure" irritants: [irritants ...]))

(defrule (check-pointer where expr)
  (let (ptr expr)
    (if ptr
      (:- ptr :foreign)
      (raise-allocation-error where 'expr))))

;; Track the declaration in the expanding module and phase. A private
;; feature stays local even under (export #t). A C guard alone would copy
;; the whole preamble into the intermediate Scheme for every binding.
(begin-syntax
  (def ffi-helpers (gensym 'ffi-helpers)))

(defsyntax-case C-ffi-macrology ()
  ((_)
   (let (ctx (core-context-shift (current-expander-context) (current-expander-phi)))
     (if (core-context-get ctx ffi-helpers)
       #'(begin)
       (begin
         (parameterize ((current-expander-marks []))
           (core-bind-feature! ffi-helpers #t))
         #'(begin-foreign
             (c-declare
              #<<END-C
#ifndef ___GERBIL_FFI_MACROLOGY
#define ___GERBIL_FFI_MACROLOGY
#define ___U8VECTOR_AS(t, arg) ___CAST(t, ___BODY_AS (arg, ___tSUBTYPED))
#define ___TRAP_ERRNO(expr) ({int _r = expr; (_r<0) ? (-errno) : _r;})

#define U8_DATA(o) ___U8VECTOR_AS(___U8*, o)
#define U8_LEN(o)  ___U8VECTORSIZE(o)

#include <stdlib.h>
static ___SCMOBJ ffi_free (void *ptr)
{
 free (ptr);
 return ___FIX (___NO_ERR);
}

/* Checked pointers arrive as #f, a foreign object or a borrowed byte vector. */
#define GERBIL_POINTER(o) gerbil_pointer(o)
/* A function, as gcc warns about a literal null for strlen and others, when -Wnonnull is on. */
static inline void *gerbil_pointer (___SCMOBJ o)
{
 if (o == ___FAL) return 0;
 if (___HD_SUBTYPE(___SUBTYPED_HEADER(o)) == ___sFOREIGN) return ___CAST(void*, ___FOREIGN_PTR_FIELD(o));
 return ___CAST(void*, ___BODY_AS(o, ___tSUBTYPED));
}

#endif
END-C
              )))))))

(defsyntax-case C-include ()
  ((_ path rest ...)
   (andmap stx-string? #'(path rest ...))
   (with-syntax ((include-string
                  (string-join (stx-map (lambda (path) (string-append "#include " (stx-e path)))
                                        #'(path rest ...))
                               "\n")))
     #'(begin-foreign (c-declare include-string)))))

;; Embed local files so generated C can compile outside the source tree.
(defsyntax (C-include-file stx)
  (syntax-case stx ()
    ((_ path)
     (stx-string? #'path)
     (let* ((name (stx-e #'path))
            (len (string-length name)))
       (if (and (fx>= len 2)
                (char=? (string-ref name 0) #\<)
                (char=? (string-ref name (fx1- len)) #\>))
         #'(C-include path)
         (with-syntax ((code (read-file-string (core-resolve-path #'path (stx-source stx)))))
           #'(C-declare code)))))))

(defsyntax-case C-declare ()
  ((_ code rest ...)
   (andmap stx-string? #'(code rest ...))
   (with-syntax ((code-string (string-join (stx-map stx-e #'(code rest ...)) "\n")))
     #'(begin-foreign (c-declare code-string)))))

(defsyntax-case C-initialize ()
  ((_ code rest ...)
   (andmap stx-string? #'(code rest ...))
   (with-syntax ((code-string (string-join (stx-map stx-e #'(code rest ...)) "\n")))
     #'(begin-foreign (c-initialize code-string)))))

(defsyntax-case def-C (=>)
  ((_ (proc (arg ~ type) ...) => return code)
   (and (identifier? #'proc)
        (andmap (lambda (sigil)
                  (and (identifier? sigil)
                       (member sigil '(: :-) free-identifier=?)))
                #'(~ ...))
        (andmap identifier? #'(arg ...))
        (andmap (cut syntax-local-runtime-type-info? <> meta-object?) #'(type ...))
        (syntax-local-runtime-type-info? #'return meta-object?)
        (stx-string? #'code))
   (let* ((args         #'(arg ...))
          (arg-iota     (iota (length args) 1))
          (arg-iota-str (map number->string arg-iota))
          (arg-klasses  (map syntax-local-value #'(type ...)))
          (return-klass (syntax-local-value #'return))
          (args-in     (map (lambda (klass arg)
                              (call-meta-object klass 'expand-ffi-c-prepare arg))
                            arg-klasses args))
          (raw-args     (map (lambda (n) (string-append "___ARG" n))
                             arg-iota-str))
          (c-args       (map (lambda (n) (string-append "___arg" n))
                             arg-iota-str))
          (c-unwrap     (map (lambda (klass raw-arg arg)
                               (call-meta-object klass 'expand-ffi-c-unwrap raw-arg arg))
                             arg-klasses raw-args c-args))
          (c-code      (stx-e #'code))
          (return-wrap (call-meta-object return-klass 'expand-ffi-c-wrap c-code)))
     (with-syntax ((code (string-append
                          (foldl (lambda (unwrap r)
                                   (string-append r unwrap ";"))
                                 "" c-unwrap)
                          "___RESULT = " return-wrap ";"
                          ))
                   ((arg-in ...) args-in))
       #'(def (proc (arg ~ type) ...)
           => return
           (:- (##c-code code arg-in ...)
               return))))))

(defsyntax-case def-C-syscall ()
  ((_ head code)
   (stx-string? #'code)
   (with-syntax ((code-string (string-append "___TRAP_ERRNO(" (stx-e #'code) ")")))
     #'(def-C head => :fixnum
         code-string))))

;; Both direct and checked bindings use Gambit's c-lambda. The latter supply a
;; private name and can return compound foreign types such as (pointer ...).
(defsyntax-case %def-C-lambda ()
  ((_ name full-name ((arg arg-type) ...) return-type c-impl)
   (with-syntax* ((result
                   (case (stx-e #'return-type)
                     ((bool) #':boolean)
                     ((float double) #':flonum)
                     ((int8 unsigned-int8 int16 unsigned-int16 int32 unsigned-int32
                       int64 unsigned-int64 short unsigned-short int unsigned-int
                       long unsigned-long long-long unsigned-long-long size_t ssize_t ptrdiff_t)
                      #':integer)
                     (else #f)))
                  (binding
                   (if (stx-e #'result)
                     (with-syntax ((decl (procedure-type-repr #'(arg ...) #'result #f)))
                       #'(define-runtime name full-name type: decl))
                     #'(define-runtime name full-name))))
     #'(begin
         binding
         (begin-foreign
           (define full-name
             (c-lambda (arg-type ...) return-type c-impl)))))))

(defsyntax-case def-C-lambda (: =>)
  ((_ (name (arg : arg-type) ...) => return-type c-impl)
   (and (identifier? #'name)
        (andmap identifier? #'(arg ...))
        (andmap identifier? #'(arg-type ...))
        (identifier? #'return-type)
        (stx-string? #'c-impl))
   (with-syntax ((full-name (stx-identifier #'name (or (core-context-namespace) "__ffi")
                                            "#" #'name)))
     #'(%def-C-lambda name full-name ((arg arg-type) ...) return-type c-impl)))
  ((_ (name (arg : arg-type) ...) => return-type)
   (identifier? #'name)
   (with-syntax ((c-impl (symbol->string (stx-e #'name))))
     #'(def-C-lambda (name (arg : arg-type) ...) => return-type c-impl)))
  ((_ name (arg-type ...) return-type c-impl)
   (and (identifier? #'name)
        (andmap identifier? #'(arg-type ...))
        (identifier? #'return-type)
        (stx-string? #'c-impl))
   (with-syntax (((arg ...) (gentemps #'(arg-type ...))))
     #'(def-C-lambda (name (arg : arg-type) ...) => return-type c-impl)))
  ((_ name (arg-type ...) return-type)
   (and (identifier? #'name)
        (andmap identifier? #'(arg-type ...))
        (identifier? #'return-type))
   (with-syntax ((c-impl (symbol->string (stx-e #'name))))
     #'(def-C-lambda (name (arg : arg-type) ...) => return-type c-impl))))

(defsyntax-case def-C-struct ()
  ((_ name)
   (identifier? #'name)
   (with-syntax ((:init!     (syntax-local-introduce ':init!))
                 (name::size (stx-identifier #'name #'name "::size"))
                 (size-c-code
                  (string-append
                   "___RESULT = ___FIX(sizeof(struct "
                   (symbol->string (stx-e #'name))
                   "));")))
     #'(begin
         (defstruct (name raw-c-struct) ()
           final: #t
           acyclic: #t
           constructor: :init!)
         (defmethod {:init! name}
           (lambda (self (buf #f))
             (set! (raw-c-struct-body self)
               (or buf (make-u8vector name::size 0)))))
         (def name::size
           (##c-code size-c-code))))))

(defsyntax-case def-C-union ()
  ((_ name mixin ...)
   (identifier? #'name)
   (with-syntax ((:init!     (syntax-local-introduce ':init!))
                 (name::size (stx-identifier #'name #'name "::size"))
                 ((mixin-size ...)
                  (map (lambda (mixin)
                         (stx-identifier mixin mixin "::size"))
                       #'(mixin ...)))
                 ((name-as-mixin ...)
                  (map (lambda (mixin)
                         (stx-identifier #'name #'name "::" mixin))
                       #'(mixin ...))))
     #'(begin
         (defstruct (name raw-c-struct) ()
           final: #t
           acyclic: #t
           constructor: :init!)
         (defmethod {:init! name}
           (lambda (self (buf #f))
             (set! (raw-c-struct-body self)
               (or buf (make-u8vector name::size 0)))))
         (def name::size
           (max mixin-size ...))
         (def (name-as-mixin (u : name)) => mixin
           (mixin u.body))
         ...))))

(defrule (def-C-const* const ...)
  (begin (def-C-const const) ...))

(defsyntax-case def-C-const ()
  ((_ const)
   (identifier? #'const)
   (let (const-str (symbol->string (stx-e #'const)))
     (with-syntax ((c-code
                    (string-append
                     "___RESULT = ___FIX(\n"
                     "#ifdef " const-str "\n"
                      const-str "\n"
                     "#else\n"
                     "0\n"
                     "#endif\n"
                     ");")))
       #'(def const (##c-code c-code))))))

(defsyntax-case def-C-type ()
  ((_ name c-type)
   (identifier? #'name)
   #'(begin-foreign (c-define-type name c-type)))
  ((_ name)
   (identifier? #'name)
   (with-syntax ((c-type (symbol->string (stx-e #'name))))
     #'(def-C-type name c-type))))

(defsyntax-case def-C-type/pointer ()
  ((_ name c-type release: c-release)
   (and (identifier? #'name)
        (stx-string? #'c-type)
        (or (stx-string? #'c-release)
            (not (stx-e #'c-release))))
   (with-identifiers ((name* #'name #'name "*")
                      (name? #'name #'name "?")
                      (provide-name #'name "provide-" #'name))
     (with-syntax (((release ...)
                    (if (stx-e #'c-release)
                      #'(c-release)
                      [])))
       #'(begin
           (def (name? o)
             (and (foreign? o)
                  (memq 'name* (foreign-tags o))))
           (begin-foreign
             (cond-expand
               (provide-name)
               (else
                (define-cond-expand-feature provide-name)
                (c-define-type name c-type)
                (c-define-type name* (pointer name (name*) release ...)))))))))
  ((_ name c-type)
   (and (identifier? #'name)
        (stx-string? #'c-type))
   #'(def-C-type/pointer name c-type release: #f))
  ((_ name release: c-release)
   (and (identifier? #'name)
        (or (stx-string? #'c-release)
            (not (stx-e #'c-release))))
   (with-syntax ((c-type (symbol->string (stx-e #'name))))
     #'(def-C-type/pointer name c-type release: c-release)))
  ((_ name)
   (identifier? #'name)
   (with-syntax ((c-type (symbol->string (stx-e #'name))))
     #'(def-C-type/pointer name c-type release: #f))))

(def (string->c-string (str : :string))
  => :u8vector
  (##u8vector-append (##string->utf8 str) '#u8(0)))
