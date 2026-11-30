;;; -*- Gerbil -*-
;;; © vyzo
;;; utility macros
(import :std/error
        :gerbil/runtime/util
        ../interface
        ./types)
(export #t)

;; Lock-free single-winner close claim for basic-buffer & basic-port-buffer
;; (both store `closed?` at structure slot 2). Prevents concurrent close/detach
;; from double-returning cached u8vectors into the global lock-free buffer-cache.
(def (%bio-try-claim-close! obj)
  => :boolean
  (eq? (__atomic-struct-cas! obj 2 #f #t 3) #f))

;; Atomically extract and clear slot 1 (`buf` on basic-buffer, `port` on basic-port-buffer).
(def (%bio-take-slot1! obj)
  (__atomic-struct-set! obj 1 #f 3))

;; Atomically extract and clear slot 3 (`putback` on port-input-buffer).
(def (%bio-take-putback! obj)
  (__atomic-struct-set! obj 3 #f 3))

(defrule (__zero arg ...) 0)
(defrule (__fail-output! where arg ...)
  (raise-io-error where "unable to perform output operation" args: [arg ...]))

(defrule (__check-buffer-open! where buffer)
  (using (bio buffer :- basic-buffer)
    (when bio.closed?
      (raise-io-closed where "buffer closed"))))

(defrule (is-input-buffer-instance? reader)
  (basic-input-buffer? (&interface-instance-object reader)))
(defrule (is-output-buffer-instance? writer)
  (basic-output-buffer? (&interface-instance-object writer)))

(defsyntax-case defreader-ext ()
  ((_ (method reader . args) body ...)
   (identifier? #'method)
   (with-identifiers
       ((checked-macro    #'method "BufferedReader-"  #'method)
        (unchecked-macro  #'method "&" #'checked-macro)
        (checked-method   #'method "::" #'checked-macro)
        (unchecked-method #'method "__" #'checked-macro))
     #'(begin
         (definterface-extension-method BufferedReader (method reader . args)
           body ...)
         (export checked-macro unchecked-macro checked-method unchecked-method)))))

(defrules defreader-ext* ()
  ((_ (method reader . args) body ...)
   (identifier? #'method)
   (definterface-extension-method BufferedReader (method reader . args)
     body ...)))

(defsyntax-case defwriter-ext ()
  ((_ (method writer . args) body ...)
   (identifier? #'method)
   (with-identifiers
       ((checked-macro    #'method "BufferedWriter-"  #'method)
        (unchecked-macro  #'method "&" #'checked-macro)
        (checked-method   #'method "::" #'checked-macro)
        (unchecked-method #'method "__" #'checked-macro))
     #'(begin
         (definterface-extension-method BufferedWriter (method writer . args)
           => :fixnum
           body ...)
         (export checked-macro unchecked-macro checked-method unchecked-method)))))

(defrules defwriter-ext* ()
  ((_ (method writer . args) body ...)
   (identifier? #'method)
   (definterface-extension-method BufferedWriter (method writer . args)
           => :fixnum
           body ...)))
