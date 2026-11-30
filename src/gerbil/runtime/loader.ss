;;; -*- Gerbil -*-
;;; © vyzo
;;; Gerbil module loader
prelude: "../core"
package: gerbil/runtime
namespace: #f

(export #t)
(import "gambit" "util" "hash" "thread")

(cond-expand
 (gerbil-smp
  (extern namespace: #f
    ##mutex-signal-and-condvar-wait!
    ##condvar-signal-no-reschedule!))
 (else (void)))

(def (__loader-broadcast-cv! cv)
  (cond-expand
   (gerbil-smp (##condvar-signal-no-reschedule! cv #t))
   (else (condition-variable-broadcast! cv))))

(def (__loader-wait-cv! mx cv)
  (declare (not interrupts-enabled))
  (cond-expand
   (gerbil-smp (##mutex-signal-and-condvar-wait! mx cv #t))
   (else (mutex-unlock! mx cv))))

(def __modules (make-hash-table))
(def __load-mx (make-mutex 'loader))
(def __load-cv (make-condition-variable 'loader))
(def __load-path-mx (make-mutex 'load-path))
(def __load-path [])
(def __load-order (make-hash-table))
(def __load-order-next 1)
(cond-expand
 (darwin
  (def __load-linked-module #f)
  (def (__set-load-linked-module! load-linked)
    (set! __load-linked-module load-linked)))
 (else (void)))

(def (load-path) => :list
  (:- (with-lock __load-path-mx (lambda () __load-path)) :list))

(def (add-load-path! . paths)
  (unless (andmap string? paths)
    (error "bad load path; expected list of paths" paths))
  (with-lock __load-path-mx
    (lambda ()
      (set! __load-path (append paths __load-path)))))

(def (set-load-path! (paths : :list))
  (unless (andmap string? paths)
    (error "bad load path; expected list of paths" paths))
  (with-lock __load-path-mx
    (lambda ()
      (set! __load-path paths))))

(def (load-module (modpath : :string))
  (let loop ()
    ;; Install the outer single-flight handler BEFORE acquiring __load-mx and
    ;; BEFORE publishing 'loading, so neither I/O errors nor async interrupts can
    ;; leak __load-mx or strand peer waiters on 'loading / __load-cv.
    (let ((claimed (##vector #f))
          (eh (##current-exception-handler)))
      (let ((res
             (##with-exception-handler
              (lambda (exn)
                (declare (not interrupts-enabled))
                (when (##vector-ref claimed 0)
                  (__runtime-mx-call-uninterruptible!
                   __load-mx
                   (lambda ()
                     (when (##vector-ref claimed 0)
                       (##vector-set! claimed 0 #f)
                       (when (eq? (hash-get __modules modpath) 'loading)
                         (hash-put! __modules modpath (list 'error exn))
                         (__loader-broadcast-cv! __load-cv))))))
                (eh exn))
              (lambda ()
                (let ((decision
                       (let ((self (##current-thread))
                             (state (##vector 0))
                             (inner-eh (##current-exception-handler)))
                         (##with-exception-handler
                          (lambda (e)
                            (declare (not interrupts-enabled))
                            (__runtime-mx-unlock-if-held! __load-mx self state)
                            (inner-eh e))
                          (lambda ()
                            (__runtime-mx-lock-into! __load-mx self state)
                            (cond
                             ((hash-get __modules modpath)
                              => (lambda (st)
                                   (cond
                                    ((or (eq? 'builtin st) (string? st))
                                     (__runtime-mx-unlock-if-held! __load-mx self state)
                                     (cons 'done st))
                                    ((eq? 'loading st)
                                     (let ()
                                       (declare (not interrupts-enabled))
                                       (##vector-set! state 0 3)
                                       (__loader-wait-cv! __load-mx __load-cv))
                                     '(retry))
                                    ((and (pair? st) (eq? (car st) 'error))
                                     (__runtime-mx-unlock-if-held! __load-mx self state)
                                     (cons 'error (cadr st)))
                                    (else
                                     (__runtime-mx-unlock-if-held! __load-mx self state)
                                     (cons 'unexpected st)))))
                             ((__find-library-module modpath)
                              => (lambda (path)
                                   (let ()
                                     (declare (not interrupts-enabled))
                                     (##vector-set! claimed 0 #t))
                                   (hash-put! __modules modpath 'loading)
                                   (__runtime-mx-unlock-if-held! __load-mx self state)
                                   (cons 'load path)))
                             (else
                              (__runtime-mx-unlock-if-held! __load-mx self state)
                              '(not-found))))))))
                  (if (eq? (car decision) 'load)
                    (let* ((path (cdr decision))
                           (loaded-path
                            (cond-expand
                             (darwin (or (and __load-linked-module (__load-linked-module path))
                                         (load path)))
                             (else (load path)))))
                      (__runtime-mx-call-uninterruptible!
                       __load-mx
                       (lambda ()
                         (hash-put! __modules modpath loaded-path)
                         (unless (hash-get __load-order modpath)
                           (hash-put! __load-order modpath __load-order-next)
                           (set! __load-order-next (1+ __load-order-next)))
                         (##vector-set! claimed 0 #f)
                         (__loader-broadcast-cv! __load-cv)))
                      (cons 'done loaded-path))
                    decision))))))
        (case (car res)
          ((done) (cdr res))
          ((retry) (loop))
          ((error) (raise (cdr res)))
          ((not-found) (error "module not found" modpath))
          ((unexpected) (error "inernal error; unexpected loading state" (cdr res))))))))

(def (reload-module! (modpath : :string))
  (let ((action
         (let ((self (##current-thread))
               (state (##vector 0))
               (eh (##current-exception-handler)))
           (##with-exception-handler
            (lambda (e)
              (declare (not interrupts-enabled))
              (__runtime-mx-unlock-if-held! __load-mx self state)
              (eh e))
            (lambda ()
              (__runtime-mx-lock-into! __load-mx self state)
              (cond
               ((hash-get __modules modpath)
                => (lambda (st)
                     (cond
                      ((eq? st 'builtin)
                       (__runtime-mx-unlock-if-held! __load-mx self state)
                       '(builtin))
                      ((eq? 'loading st)
                       (let ()
                         (declare (not interrupts-enabled))
                         (##vector-set! state 0 3)
                         (__loader-wait-cv! __load-mx __load-cv))
                       '(still-loading))
                      ((string? st)
                       (let (latest-path (__find-library-module modpath))
                         (if (or (equal? (path-extension st) ".scm")
                                 (not (equal? st latest-path)))
                           (begin
                             (hash-remove! __modules modpath)
                             (__runtime-mx-unlock-if-held! __load-mx self state)
                             '(reload))
                           (begin
                             (__runtime-mx-unlock-if-held! __load-mx self state)
                             '(noop)))))
                      ((and (pair? st) (eq? (car st) 'error))
                       (hash-remove! __modules modpath)
                       (__runtime-mx-unlock-if-held! __load-mx self state)
                       '(reload))
                      (else
                       (__runtime-mx-unlock-if-held! __load-mx self state)
                       (cons 'unexpected st)))))
               (else
                (__runtime-mx-unlock-if-held! __load-mx self state)
                '(reload))))))))
    (case (car action)
      ((builtin) (error "cannot reload builtin module" modpath))
      ((still-loading) (error "module is still loading"))
      ((reload) (load-module modpath))
      ((noop) (void))
      ((unexpected) (error "inernal error; unexpected loading state" (cdr action))))))

(def (__find-library-module modpath)
  (def (find-compiled-file npath)
    (let (basepath (##string-append npath ".o"))
      (let lp ((current #f) (n 1))
        (let (next (##string-append basepath (number->string n)))
          (if (##file-exists? next)
            (lp next (##fx+ n 1))
            current)))))

  (def (find-source-file npath)
    (let ((spath (##string-append npath ".scm")))
      (and (##file-exists? spath) spath)))

  (let lp ((rest (load-path)))
    (match rest
      ([dir . rest]
       (let ((npath (path-expand modpath (path-expand dir))))
         (cond
          ((find-compiled-file npath) => path-normalize)
          ((find-source-file npath) => path-normalize)
          (else (lp rest)))))
      (else #f))))

(def (list-modules)
  => :list
  (:- (with-lock __load-mx (lambda () (hash->list __modules))) :list))

(def (module-load-order (modpath : :string))
  => :integer
  (let (ord
        (with-lock __load-mx
          (lambda ()
            (cond
             ((eq? (hash-get __modules modpath) 'builtin) 0)
             ((hash-get __load-order modpath))
             (else #f)))))
    (if (exact-integer? ord)
      ord
      (abort! (error "unknown module load order" module: modpath)))))
