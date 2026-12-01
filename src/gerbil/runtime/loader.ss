;;; -*- Gerbil -*-
;;; © vyzo
;;; Gerbil module loader
prelude: "../core"
package: gerbil/runtime
namespace: #f

(export #t)
(import "gambit" "util" "hash" "thread" "system")

(def __modules (make-hash-table))
(def __load-mx (make-mutex 'loader))
(def __load-cv (make-condition-variable 'loader))
(def __load-path [])
(def __load-order (make-hash-table))
(def __load-order-next 1)
(def __shared-bundle-mx (make-mutex 'shared-bundle))
(def __shared-bundles (make-hash-table)) ; normalized-dir -> #(bundle-path has-mod? load-bundle! load-disk! bundle-mtime) | 'absent
(def __shared-bundle-state 'uninitialized) ; reflects <home>/lib bundle for introspection
(def __pending-shared-bundle #f)
(def __bundle-file-matches? #f)
(def __load-scheme load)
(def __norm-dir-mx (make-mutex 'norm-dir))
(def __norm-dir-cache (make-hash-table)) ; absolute dir -> normalized dir with trailing sep

(def (__file-mtime path)
  (time->seconds
   (file-info-last-modification-time
    (file-info path #t))))

(def (__normalize-dir-path expanded)
  (with-catch
   (lambda (_) (path-expand "" expanded))
   (lambda () (path-expand "" (path-normalize expanded)))))

(def (__normalize-load-dir dir)
  (let (expanded (path-expand dir))
    (if (equal? dir expanded)
      ;; Absolute load-path entry: safe to cache across cwd changes (cleared on load-path mutation).
      (begin
        (mutex-lock! __norm-dir-mx)
        (let (cached (hash-get __norm-dir-cache dir))
          (if cached
            (begin
              (mutex-unlock! __norm-dir-mx)
              cached)
            (begin
              (mutex-unlock! __norm-dir-mx)
              (let (norm (__normalize-dir-path expanded))
                (mutex-lock! __norm-dir-mx)
                (hash-put! __norm-dir-cache dir norm)
                (mutex-unlock! __norm-dir-mx)
                norm)))))
      ;; Relative load-path entry: always resolve against the current working directory.
      (__normalize-dir-path expanded))))

(def (__clear-norm-dir-cache!)
  (mutex-lock! __norm-dir-mx)
  (hash-clear! __norm-dir-cache)
  (mutex-unlock! __norm-dir-mx))

(def (__set-bundle-file-matches?! fn)
  (set! __bundle-file-matches? fn))

(def (__set-load-scheme! fn)
  (set! __load-scheme fn))

(def (__shared-bundle-file-matches? path hex)
  (unless __bundle-file-matches?
    (let (libdir (__shared-bundle-libdir))
      (when libdir (__get-dir-bundle libdir))))
  (and __bundle-file-matches?
       (__bundle-file-matches? path hex)))

(def (__register-shared-bundle! has-mod? load-bundle! load-disk!)
  (set! __pending-shared-bundle (vector #f has-mod? load-bundle! load-disk! 0.0)))

(def (__shared-bundle-libdir)
  (with-catch
   false
   (lambda ()
     (let (home (or (getenv "GERBIL_HOME" #f)
                    (getenv "GERBIL_BUILD_PREFIX" #f)
                    (gerbil-home)))
       (path-expand "" (path-normalize (path-expand "lib" home)))))))

(def (__find-dir-bundle-file dir)
  (let (std-bundle (path-expand "libgerbil-std.o1" dir))
    (if (##file-exists? std-bundle)
      std-bundle
      (let (pkg-bundle (path-expand "libgerbil-bundle.o1" dir))
        (and (##file-exists? pkg-bundle) pkg-bundle)))))

;; Register only bundle module descriptors not already registered in Gambit
;; (for example by libgerbil.{dylib,so} or static executable linkage), avoiding
;; descriptor replacement, double initialization, and broken type identity.
(def (__register-unregistered-module-descrs! descrs)
  (let (n (##vector-length descrs))
    (let loop1 ((i 0))
      (when (##fx< i n)
        (let* ((descr (##vector-ref descrs i))
               (refs (##vector-ref descr 0))
               (m (##vector-length refs)))
          (let loop2 ((j 0))
            (when (##fx< j m)
              (let (ref (##vector-ref refs j))
                (unless (##lookup-registered-module ref)
                  (##register-module-descr! ref descr)))
              (loop2 (##fx+ j 1)))))
        (loop1 (##fx+ i 1))))))

;; Lazily map a directory's shared multi-module Gambit bundle (libgerbil-std.o1
;; or libgerbil-bundle.o1) once on first demand, registering all bundled modules
;; without initializing them until individually requested via ##load-module.
(def (__get-dir-bundle dir)
  (mutex-lock! __shared-bundle-mx)
  (let (cached (hash-get __shared-bundles dir))
    (if cached
      (begin
        (mutex-unlock! __shared-bundle-mx)
        (and (vector? cached) cached))
      (let (entry
            (with-catch
             (lambda (_) 'absent)
             (lambda ()
               (let (bundle (__find-dir-bundle-file dir))
                 (if bundle
                   (begin
                     (set! __pending-shared-bundle #f)
                     (let (res (##load-object-file bundle (path-strip-directory bundle) #t))
                       (if (and (vector? res) (fx= (vector-length res) 3))
                         (let* ((descrs (##vector-ref res 0))
                                (n (and (vector? descrs) (##vector-length descrs)))
                                (last-d (and n (fx> n 0) (##vector-ref descrs (fx1- n))))
                                (refs (and (vector? last-d) (fx> (##vector-length last-d) 0)
                                           (##vector-ref last-d 0)))
                                (manifest-sym (and (vector? refs) (fx> (##vector-length refs) 0)
                                                   (##vector-ref refs 0))))
                           (if manifest-sym
                             (begin
                               (__register-unregistered-module-descrs! descrs)
                               (##load-module manifest-sym)
                               (let (reg __pending-shared-bundle)
                                 (set! __pending-shared-bundle #f)
                                 (if (vector? reg)
                                   (begin
                                     (##vector-set! reg 0 bundle)
                                     (##vector-set! reg 4 (__file-mtime bundle))
                                     reg)
                                   'absent)))
                             'absent))
                         'absent)))
                   'absent)))))
        (hash-put! __shared-bundles dir entry)
        (when (equal? dir (__shared-bundle-libdir))
          (set! __shared-bundle-state (if (vector? entry) 'ready 'absent)))
        (mutex-unlock! __shared-bundle-mx)
        (and (vector? entry) entry)))))

(def (__load-resolved-module resolved)
  (match resolved
    (['disk dir path modpath]
     (let (bundle (__get-dir-bundle dir))
       (or (and bundle ((##vector-ref bundle 3) modpath path))
           (load path))))
    (['bundle dir entry modpath]
     ((##vector-ref entry 2) modpath)
     (##string-append dir modpath ".bundle"))
    (['source path]
     (__load-scheme path))))

(def (load-path) => :list
  __load-path)

(def (add-load-path! . paths)
  (unless (andmap string? paths)
    (error "bad load path; expected list of paths" paths))
  (__clear-norm-dir-cache!)
  (for-each (lambda (p) (set! __load-path (cons p __load-path)))
            (reverse! paths)))

(def (set-load-path! (paths : :list))
  (unless (andmap string? paths)
    (error "bad load path; expected list of paths" paths))
  (__clear-norm-dir-cache!)
  (set! __load-path paths))

(def (load-module (modpath : :string))
  (mutex-lock! __load-mx)
  (cond
   ((hash-get __modules modpath)
    => (lambda (state)
         (cond
          ((or (eq? 'builtin state) (string? state))
           (mutex-unlock! __load-mx)
           state)
          ((eq? 'loading state)
           (mutex-unlock! __load-mx __load-cv)
           (load-module modpath))
          ((and (pair? state) (eq? (car state) 'error))
           (mutex-unlock! __load-mx)
           (raise (cadr state)))
          (else
           (mutex-unlock! __load-mx)
           (error "inernal error; unexpected loading state" state)))))
   (else
    (hash-put! __modules modpath 'loading)
    (mutex-unlock! __load-mx)
    (let (resolved
          (with-catch
              (lambda (exn)
                (mutex-lock! __load-mx)
                (hash-remove! __modules modpath)
                (condition-variable-broadcast! __load-cv)
                (mutex-unlock! __load-mx)
                (raise exn))
            (lambda () (__resolve-library-module modpath))))
      (if resolved
        (with-catch
            (lambda (exn)
              (mutex-lock! __load-mx)
              (hash-put! __modules modpath `(error ,exn))
              (condition-variable-broadcast! __load-cv)
              (mutex-unlock! __load-mx)
              (raise exn))
          (lambda ()
            (let (loaded-path (__load-resolved-module resolved))
              (mutex-lock! __load-mx)
              (hash-put! __modules modpath loaded-path)
              (unless (hash-get __load-order modpath)
                (hash-put! __load-order modpath __load-order-next)
                (set! __load-order-next (1+ __load-order-next)))
              (condition-variable-broadcast! __load-cv)
              (mutex-unlock! __load-mx)
              loaded-path)))
        (begin
          (mutex-lock! __load-mx)
          (hash-remove! __modules modpath)
          (condition-variable-broadcast! __load-cv)
          (mutex-unlock! __load-mx)
          (error "module not found" modpath)))))))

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

(def (__resolve-library-module modpath)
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
       (let* ((dir-norm (__normalize-load-dir dir))
              (npath (path-expand modpath dir-norm)))
         (cond
          ((find-compiled-file npath)
           => (lambda (path) ['disk dir-norm (path-normalize path) modpath]))
          ((let ((entry (__get-dir-bundle dir-norm)))
             (and entry
                  ((##vector-ref entry 1) modpath)
                  (let (spath (find-source-file npath))
                    (or (not spath)
                        (not (fl> (__file-mtime spath) (##vector-ref entry 4)))))
                  entry))
           => (lambda (entry) ['bundle dir-norm entry modpath]))
          ((find-source-file npath)
           => (lambda (path) ['source (path-normalize path)]))
          (else (lp rest)))))
      (else #f))))

(def (__find-library-module modpath)
  (match (__resolve-library-module modpath)
    (['disk _ path _] path)
    (['bundle dir _ mod] (##string-append dir mod ".bundle"))
    (['source path] path)
    (else #f)))

(def (list-modules)
  => :list
  (mutex-lock! __load-mx)
  (let (result (hash->list __modules))
    (mutex-unlock! __load-mx)
    (:- result :list)))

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
