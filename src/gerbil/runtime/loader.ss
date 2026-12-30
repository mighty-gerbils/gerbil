;;; -*- Gerbil -*-
;;; © vyzo
;;; Gerbil module loader
prelude: "../core"
package: gerbil/runtime
namespace: #f

(export #t)
(import "gambit" "system" "util" "hash" "thread")

;; The source hook in expander/init passes generated Scheme through while loading.
(def __scheme-source
  (make-parameter #f))

;; a js program can have library modules linked in that don't run at startup, as they
;; depend on the state of the expander; see js/build.sh. Running the linked code is
;; much faster than interpreting the file.
(cond-expand
  (,(compilation-target? C)
   (defrule (__load-linked-module path) #f))
  (,(compilation-target? js)
   (include "js/loader.ss"))
  (else
   (syntax-error "unsupported compilation target")))

(def (load-scheme path)
  (if (__load-linked-module path)
    path
    (parameterize ((__scheme-source path))
      (load path))))

(def __modules (make-hash-table))
(def __load-mx (make-mutex 'loader))
(def __load-cv (make-condition-variable 'loader))
(def __load-path []
  : (List :string))
;; #f, or a load path to use instead for as long as something runs, and only in its thread
(def __current-load-path (make-parameter #f))
(def __load-order (make-hash-table))
(def __load-order-next 1
  : :integer)

;; #f or a procedure that gets the path of a module that isn't in the load path, and
;; whether it is for the expander. It returns #t if it has put the module there, and only
;; once for each. A program without a library in files can use it to get one; see
;; js/embed.ss.
(def __fetch-library-module #f)

(def (set-fetch-library-module! proc)
  (set! __fetch-library-module proc))

(def (fetch-library-module modpath expander?)
  (and __fetch-library-module
       (__fetch-library-module modpath expander?)))

(def (load-path)
  => (List :string)
  (or (__current-load-path) __load-path))

(def (add-load-path! . paths)
  (set! __load-path (append paths __load-path)))

(def (set-load-path! (paths : (List :string)))
  (set! __load-path paths))

(def (load-module (modpath : :string))
  (__load-module-from-path modpath #f #f #f #t))

;; Load an explicit artifact under its canonical runtime identity. The optional
;; linker names the native entry point when the file has been renamed. This does
;; not change the load path or the resolution of the module's dependencies.
(def (load-module-from-file (modpath : :string)
                            (path    : :string)
                            linker: (linker :? :string := #f))
  (__load-module-from-path modpath (path-expand path) linker))

;; Replace a canonical module with an explicit artifact without changing the
;; process load path. Wait for an in-progress load before claiming its slot.
;; An already-loaded native artifact is retained; source files may be reloaded.
;; Initialization is not transactional; failure remains in the canonical cache.
(def (reload-module-from-file (modpath : :string)
                              (path    : :string)
                              linker: (linker :? :string := #f))
  (__load-module-from-path modpath (path-normalize path) linker #t))

;; All entry points share cache, waiter, failure, and load-order semantics.
;; fetch? is whether the fetch hook can still get a module that isn't in the load path;
;; it runs without the lock, and then everything is checked again.
(def (__load-module-from-path modpath path linker (reload? #f) (fetch? #f))
  (mutex-lock! __load-mx)
  (when reload?
    (let (state (hash-get __modules modpath))
      (cond
       ((eq? state 'builtin)
        (mutex-unlock! __load-mx)
        (error "cannot reload builtin module" modpath))
       ((and (not (eq? state 'loading))
             (or (not (string? state))
                 (equal? (path-extension state) ".scm")
                 (not (equal? state path))))
        (hash-remove! __modules modpath)))))
  (cond
   ((hash-get __modules modpath)
    => (lambda (state)
         (cond
          ((or (eq? 'builtin state) (string? state))
           (mutex-unlock! __load-mx)
           state)
          ((eq? 'loading state)
           (mutex-unlock! __load-mx __load-cv)
           (__load-module-from-path modpath path linker reload? fetch?))
          ((and (pair? state) (eq? (car state) 'error))
           (mutex-unlock! __load-mx)
           (raise (cadr state)))
          (else
           (mutex-unlock! __load-mx)
           (error "inernal error; unexpected loading state" state)))))
   ((or path (__find-library-module modpath))
    => (lambda (path)
         (hash-put! __modules modpath 'loading)
         (mutex-unlock! __load-mx)
         (with-catch
             (lambda (exn)
               (mutex-lock! __load-mx)
               (hash-put! __modules modpath `(error ,exn))
               (condition-variable-broadcast! __load-cv)
               (mutex-unlock! __load-mx)
               (raise exn))
           (lambda ()
             (let (loaded-path (if linker
                                (##load path void #t #t linker #f)
                                (load-scheme path)))
               (mutex-lock! __load-mx)
               (hash-put! __modules modpath loaded-path)
               (unless (hash-get __load-order modpath)
                 (hash-put! __load-order modpath __load-order-next)
                 (set! __load-order-next (1+ __load-order-next)))
               (condition-variable-broadcast! __load-cv)
               (mutex-unlock! __load-mx)
               loaded-path)))))
   (else
    (mutex-unlock! __load-mx)
    (if (and fetch? (fetch-library-module modpath #f))
      (__load-module-from-path modpath path linker reload? #f)
      (error "module not found" modpath)))))

(def (reload-module! (modpath : :string))
  (mutex-lock! __load-mx)
  (cond
   ((hash-get __modules modpath)
    => (lambda (state)
         (cond
          ((eq? state 'builtin)
           (mutex-unlock! __load-mx)
           (error "cannot reload builtin module" modpath))
          ((eq? 'loading state)
           (mutex-unlock! __load-mx __load-cv)
           (error "module is still loading"))
          ((string? state)
           (let (latest-path (__find-library-module modpath))
             (if (or (equal? (path-extension state) ".scm")
                     (not (equal? state latest-path)))
               (begin
                 (hash-remove! __modules modpath)
                 (mutex-unlock! __load-mx)
                 (load-module modpath))
               (mutex-unlock! __load-mx))))
          ((and (pair? state) (eq? (car state) 'error))
           (hash-remove! __modules modpath)
           (mutex-unlock! __load-mx)
           (load-module modpath))
          (else
           (mutex-unlock! __load-mx)
           (error "inernal error; unexpected loading state" state)))))
    (else
     (mutex-unlock! __load-mx)
     (load-module modpath))))

;; On most Windows PCs, C: gives a long name a short one too: module~1.scm and module~1.o2 can be
;; those of other modules. Only names of this form can be short names, so for others these are #f.
(cond-expand
  ((and (or windows mingw64 mingw32) ,(compilation-target? C))
   ;; the names in the directory of npath that start with that of npath
   (def (__section-files npath)
     (let* ((name (path-strip-directory npath))
            (len (string-length name)))
       (and (##fx= len 8)
            (eq? (string-ref name 6) #\~)
            (char-numeric? (string-ref name 7))
            (let (dir (path-directory npath))
              (if (file-exists? dir)
                (filter (lambda (file)
                          (and (##fx> (string-length file) len)
                               (string-ci=? (substring file 0 len) name)))
                        (directory-files dir))
                []))))))
  (else
   (defrule (__section-files npath) #f)))

(def (__find-library-module modpath)
  (def (find-compiled-file npath files)
    (let (basepath (##string-append npath ".o"))
      (if files
        (find-newest-object basepath files)
        (let lp ((n 1 :- :fixnum) (current #f))
          (let (next (string-append basepath (number->string n)))
            (if (file-exists? next)
              (lp (+ n 1) next)
              current))))))

  ;; gsc passes over the numbers that short names have, so there can be gaps
  (def (find-newest-object basepath files)
    (let* ((base (path-strip-directory basepath))
           (start (string-length base)))
      ;; => #f or the number, if the whole name is that of an object
      (def (object-number file)
        (let (n (and (> (string-length file) start)
                     (string->number (substring file start (string-length file)))))
          (and (exact-integer? n) (> n 0)
               (string-ci=? file (string-append base (number->string n)))
               n)))
      (let lp ((rest files) (current #f) (current-n 0))
        (match rest
          ([file . rest]
           (let* ((n (object-number file))
                  (path (and n (string-append basepath (number->string n)))))
             (if (and path
                      (or (not current)
                          (file-newer? path current)
                          (and (not (file-newer? current path)) (> n current-n))))
               (lp rest path n)
               (lp rest current current-n))))
          (else current)))))

  (def (find-source-file npath files)
    (let ((spath (##string-append npath ".scm")))
      (and (if files
             (let (name (path-strip-directory spath))
               (ormap (lambda (file) (string-ci=? file name)) files))
             (##file-exists? spath))
           spath)))

  (let lp ((rest (load-path)))
    (match rest
      ([dir . rest]
       (let* ((npath (path-expand modpath (path-expand dir)))
              (files (__section-files npath))
              (native (find-compiled-file npath files))
              (source (find-source-file npath files)))
         (cond
          ((and source (or (not native) (file-newer? source native)))
           (path-normalize source))
          (native (path-normalize native))
          (else (lp rest)))))
      (else #f))))

(def (list-modules)
  => (:- (AList :string :t))
  (mutex-lock! __load-mx)
  (let (result (hash->list __modules))
    (mutex-unlock! __load-mx)
    result))

(def (module-load-order (modpath : :string))
  => :integer
  (mutex-lock! __load-mx)
  (let (ord
        (cond
         ((eq? (hash-get __modules modpath) 'builtin) 0)
         ((hash-get __load-order modpath))
         (else #f)))
    (mutex-unlock! __load-mx)
    (if (exact-integer? ord)
      ord
      (abort! (error "unknown module load order" module: modpath)))))
