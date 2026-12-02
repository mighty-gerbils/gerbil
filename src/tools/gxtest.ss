;;; -*- Gerbil -*-
;;; © vyzo
;;; tool to run tests without the need of glue code
(import :gerbil/expander
        (only-in :gerbil/compiler/base available-build-cores)
        (only-in :gerbil/runtime/init gerbil-load-expander!)
        :std/actor/nursery
        (only-in :std/actor/interaction <- -->)
        :std/cli/getopt
        :std/crypto/digest
        :std/encoding/hex
        :std/error
        :std/iter
        :std/hash/misc
        :std/io
        :std/os/pid
        :std/os/process
        :std/sync/completion
        :std/sync/nursery
        :std/text/pregexp
        :std/test/base
        ./env)
(export main order-parallel-files test-file-heavy? compute-test-cache-key)

(extern namespace: #f ##cvmr)

(def +gxtest-worker-max-jobs+ 32)
(def +gxtest-dispatcher-proto+ "gxtest/dispatcher")

;; Scale Gambit SMP VPs up to the requested core budget using native ##cvmr
;; so parallel-map hashing and ActorNursery workers utilize all cores without GAMBOPT.
(def (ensure-smp-test-runtime! (cores : :fixnum))
  (when (and (gerbil-runtime-smp?) (fx> cores 1))
    (let* ((hw (max 1 (##core-count)))
           (target (min cores hw)))
      (when (fx> target (##current-vm-processor-count))
        (##cvmr target)))))

(def (features->list features)
  (map string->symbol (string-split features #\,)))

(def (main . args)
  (call-with-getopt gxtest-main args
    program: "gxtest"
    help: "run Gerbil tests"
    global-env-flag
    (flag 'quiet "-q" "--quiet"
          help: "run tests at quiet verbosity")
    (option 'verbosity "-v" "--verbosity"
            value: string->number
            default: 3
            help: "set the test verobisyt mode")
    (option 'run "-r" "--run"
            help: "only run test suites whose name matches a given regex")
    (flag 'isolate "--isolate"
          help: "run each test module in a fresh subprocess")
    (option 'cgroup "--cgroup"
            help: "run isolated modules in a delegated Linux cgroup v2 directory")
    (option 'parallel "--parallel"
            value: parse-parallelism
            help: "run up to N test worker subprocesses concurrently (defaults to available build cores for multi-file runs; combine with --isolate for a fresh process per module)")
    (option 'worker-token "--worker-token"
            help: "internal persistent worker token for parallel execution")
    (flag 'no-cache "--no-cache"
          help: "disable content-addressed incremental test caching and run all matching tests")
    (option 'cache-dir "--cache-dir"
            help: "directory for incremental test cache receipts (defaults to <gerbil-path>/cache/gxtest)")
    ;; TODO this should be a multi-option for multiple feature when getopt supports it
    (option 'features "-D"
            value: features->list
            default: []
            help: "define one or more conditional expansion feature (comma separated) for enabling tests that require external services")
    (rest-arguments 'args
                    help: "test files or directories to execute tests in; appending /... to a directory will recursively execute or tests in it. If no arguments are passed, all tests in the current directory are executed.")))

(def (gxtest-main opt)
  (setup-local-env! opt)
  (let-hash opt
    (let* ((args (if (null? .args) ["."] .args))
           (verbosity (if .?quiet VERBOSITY-QUIET .verbosity))
           (incremental? (not .?no-cache))
           (cache-dir (or .?cache-dir (default-gxtest-cache-dir)))
           (default-cores (available-build-cores)))
      (exit
       (cond
        (.?worker-token
         (run-worker .worker-token .?run .features verbosity))
        ((or .?isolate .?parallel .?cgroup)
         (run-isolated-tests args .?run .features verbosity .?global-env
                             (or .?parallel 1) .?cgroup (and .?isolate #t)
                             incremental? cache-dir))
        ((and (fx> default-cores 1)
              (fx> (length (collect-files args)) 1))
         (run-isolated-tests args .?run .features verbosity .?global-env
                             default-cores #f #f
                             incremental? cache-dir))
        (else
         (run-tests args .?run .features verbosity .?global-env
                    incremental? cache-dir)))))))

(def (parse-parallelism (value : :string))
  => :fixnum
  (let (cores (string->number value))
    (if (and (fixnum? cores) (fxpositive? cores))
      cores
      (raise-bad-argument gxtest "positive integer for --parallel" value))))

(def +heavy-test-indicators+
  '(:gerbil/compiler :std/make :std/misc/process
    open-process start-process! run-process
    compile-module compile-exe))

(def (datum-has-heavy-indicator? x)
  (cond
   ((symbol? x) (and (memq x +heavy-test-indicators+) #t))
   ((pair? x)
    (or (datum-has-heavy-indicator? (car x))
        (datum-has-heavy-indicator? (cdr x))))
   ((vector? x)
    (let ((len (vector-length x)))
      (let lp ((i 0))
        (and (fx< i len)
             (or (datum-has-heavy-indicator? (vector-ref x i))
                 (lp (fx1+ i)))))))
   (else #f)))

;; Structurally classify tests that invoke the compiler, build system, or child
;; processes so small integration suites start early rather than forming a tail.
(def (test-file-heavy? (file : :string))
  => :boolean
  (with-catch
   (lambda (_) #f)
   (lambda ()
     (call-with-input-file file
       (lambda (port)
         (let lp ()
           (let (form (read port))
             (cond
              ((eof-object? form) #f)
              ((datum-has-heavy-indicator? form) #t)
              (else (lp))))))))))

(def (interleave-lists xs ys)
  (let lp ((a xs) (b ys) (acc []))
    (cond
     ((null? a) (append (reverse acc) b))
     ((null? b) (append (reverse acc) a))
     (else (lp (cdr a) (cdr b) (cons (car b) (cons (car a) acc)))))))

(def (order-parallel-files (files : :list))
  => :list
  ;; Two-tier interleaved LPT scheduling: partition compilation/subprocess
  ;; integration tests from pure unit tests, sort each tier by file size
  ;; descending (alphabetical tie-break), and interleave 1:1 so both heavy
  ;; integration suites and large protocol suites launch in the opening wave.
  (def (sort-tier entries)
    (map car
         (list-sort (lambda (a b)
                      (let ((sa (cdr a)) (sb (cdr b)))
                        (if (fx= sa sb)
                          (string<? (car a) (car b))
                          (fx> sa sb))))
                    entries)))
  (def (classify-file file)
    (let ((sz (with-catch (lambda (_) 0)
                (lambda () (file-info-size (file-info file))))))
      (vector file sz (test-file-heavy? file))))
  (let* ((cores (available-build-cores))
         (classified
          (if (and (fx> cores 1) (pair? files) (pair? (cdr files)))
            (begin
              (ensure-smp-test-runtime! cores)
              (parallel-map classify-file files workers: (min cores (length files))))
            (map classify-file files))))
    (let lp ((rest classified) (heavy []) (normal []))
      (match rest
        ([item . tail]
         (let ((entry (cons (vector-ref item 0) (vector-ref item 1))))
           (if (vector-ref item 2)
             (lp tail (cons entry heavy) normal)
             (lp tail heavy (cons entry normal)))))
        (else
         (interleave-lists (sort-tier heavy) (sort-tier normal)))))))

(def (u8vector-find-sub (hay : :u8vector) (needle : :u8vector))
  (let ((hlen (u8vector-length hay))
        (nlen (u8vector-length needle)))
    (if (fx> nlen hlen)
      #f
      (let ((limit (fx- hlen nlen)))
        (let outer ((i 0))
          (cond
           ((fx> i limit) #f)
           ((let inner ((j 0))
              (cond
               ((fx= j nlen) #t)
               ((fx= (u8vector-ref hay (fx+ i j)) (u8vector-ref needle j))
                (inner (fx1+ j)))
               (else #f)))
            i)
           (else (outer (fx1+ i)))))))))

(defstruct gxtest-worker (child reader token seq jobs)
  final: #t)

(def (close-gxtest-worker! (w : gxtest-worker) (graceful? : :boolean))
  (using (child w.child : Process)
    (when graceful?
      (with-catch void
        (lambda ()
          (let (in (child.stdin))
            (when in
              (using (writer in : Writer)
                (writer.close))))))
      (with-catch void (lambda () (child.wait))))
    (with-catch void (lambda () (child.close)))))

(def +gxtest-cache-version+ "gxtest-cache-v2")
(def +gxtest-digest-db-version+ 'gxtest-digest-db-v1)
(def +gxtest-digest-db-file+ "digest-db.v1")

(def (default-gxtest-cache-dir)
  (path-expand "cache/gxtest" (gerbil-path)))

;; OCaml Dune-style persistent stat-keyed digest & dependency DB (Model 31):
;; persists `(size, mtime, inode) -> (sha256 | deps)` in `<cache-dir>/digest-db.v1`
;; via atomic `tmp.<pid>.<seq>` + `rename`. Enforces Dune's mtime race-window guard
;; (`mtime <= now - 1.0`): never trusts OR persists entries modified within the
;; current second, guaranteeing zero false hits on rapid same-second overwrites.
(defstruct cache-digest-db (now disk-sha disk-deps new-sha new-deps mx dirty?)
  final: #t)

(def (cache-stat-key (npath : :string))
  (let (fi (file-info npath))
    (vector (file-info-size fi)
            (time->seconds (file-info-last-modification-time fi))
            (file-info-inode fi))))

(def (cache-stat-stable? (st : :vector) now)
  (<= (vector-ref st 1) (- now 1.0)))

(def (cache-stat-match? (st : :vector) (entry : :vector))
  (and (= (vector-ref st 0) (vector-ref entry 0))
       (= (vector-ref st 1) (vector-ref entry 1))
       (= (vector-ref st 2) (vector-ref entry 2))))

(def (load-cache-digest-db (cache-dir :? :string))
  (let ((now (time->seconds (current-time)))
        (disk-sha (make-hash-table))
        (disk-deps (make-hash-table)))
    (when cache-dir
      (let (db-path (path-expand +gxtest-digest-db-file+ cache-dir))
        (when (file-exists? db-path)
          (let (data (with-catch (lambda (_) #f)
                       (lambda () (call-with-input-file db-path read))))
            (when (and (pair? data)
                       (eq? (car data) +gxtest-digest-db-version+)
                       (pair? (cdr data))
                       (pair? (cddr data)))
              (for-each
                (lambda (rec)
                  (when (and (pair? rec) (string? (car rec)) (vector? (cdr rec))
                             (fx= (vector-length (cdr rec)) 4))
                    (hash-put! disk-sha (car rec) (cdr rec))))
                (cadr data))
              (for-each
                (lambda (rec)
                  (when (and (pair? rec) (string? (car rec)) (vector? (cdr rec))
                             (fx= (vector-length (cdr rec)) 4))
                    (hash-put! disk-deps (car rec) (cdr rec))))
                (caddr data)))))))
    (make-cache-digest-db now disk-sha disk-deps
                          (make-hash-table) (make-hash-table)
                          (make-mutex 'gxtest-digest-db) #f)))

(def (cache-digest-db-lookup-sha (db :? cache-digest-db) (npath : :string) (st : :vector))
  (and db
       (cache-stat-stable? st (cache-digest-db-now db))
       (let (hit (hash-get (cache-digest-db-disk-sha db) npath))
         (and hit (cache-stat-match? st hit) (vector-ref hit 3)))))

(def (cache-digest-db-record-sha! (db :? cache-digest-db) (npath : :string) (st : :vector) (sha : :string))
  (when (and db (cache-stat-stable? st (cache-digest-db-now db)))
    (let (entry (vector (vector-ref st 0) (vector-ref st 1) (vector-ref st 2) sha))
      (with-lock (cache-digest-db-mx db)
        (lambda ()
          (hash-put! (cache-digest-db-new-sha db) npath entry)
          (set! (cache-digest-db-dirty? db) #t))))))

(def (cache-digest-db-lookup-deps (db :? cache-digest-db) (npath : :string) (st : :vector))
  (and db
       (cache-stat-stable? st (cache-digest-db-now db))
       (let (hit (hash-get (cache-digest-db-disk-deps db) npath))
         (and hit (cache-stat-match? st hit) (cons 'hit (vector-ref hit 3))))))

(def (cache-digest-db-record-deps! (db :? cache-digest-db) (npath : :string) (st : :vector) val)
  (when (and db (cache-stat-stable? st (cache-digest-db-now db)))
    (let (entry (vector (vector-ref st 0) (vector-ref st 1) (vector-ref st 2) val))
      (with-lock (cache-digest-db-mx db)
        (lambda ()
          (hash-put! (cache-digest-db-new-deps db) npath entry)
          (set! (cache-digest-db-dirty? db) #t))))))

(def (save-cache-context-db! (ctx : :vector) (cache-dir :? :string))
  (let (db (vector-ref ctx 12))
    (when (and cache-dir db (cache-digest-db-dirty? db))
      (create-directory* cache-dir)
      (with-lock (cache-digest-db-mx db)
        (lambda ()
          (hash-for-each (lambda (k v) (hash-put! (cache-digest-db-disk-sha db) k v))
                         (cache-digest-db-new-sha db))
          (hash-for-each (lambda (k v) (hash-put! (cache-digest-db-disk-deps db) k v))
                         (cache-digest-db-new-deps db))
          (set! (cache-digest-db-dirty? db) #f)))
      (let* ((seq-box (vector-ref ctx 3))
             (seq (begin (set-box! seq-box (fx1+ (unbox seq-box))) (unbox seq-box)))
             (dst (path-expand +gxtest-digest-db-file+ cache-dir))
             (tmp (string-append dst ".tmp." (number->string (getpid)) "." (number->string seq)))
             (moved? #f))
        (unwind-protect
          (begin
            (call-with-output-file tmp
              (lambda (port)
                (write (list +gxtest-digest-db-version+
                             (hash->list (cache-digest-db-disk-sha db))
                             (hash->list (cache-digest-db-disk-deps db)))
                       port)
                (newline port)
                (force-output port)))
            (rename-file tmp dst #t)
            (set! moved? #t))
          (when (and (not moved?) (file-exists? tmp))
            (with-catch void (lambda () (delete-file tmp)))))))))

;; Single-flight Completion-backed memoization cell `(cons mutex hash-table)` for
;; SMP `parallel-map` cache-key evaluation (Model 29 `inv_SingleFlightAtMostOnce`,
;; `inv_SingleFlightNoDeadlockOnError`): the first VP claims a key by installing a
;; `Completion` and computes unlocked while peer VPs await the same `Completion`,
;; eliminating thundering-herd duplicate SHA-256 / file reads across SMP cores.
(def (make-cache-memo name (eq-key? #f))
  (cons (make-mutex name)
        (if eq-key? (make-hash-table-eq) (make-hash-table))))

(def (cache-memo-ref-or-compute! cell key thunk)
  (let* ((mx (car cell))
         (tbl (cdr cell))
         (entry
          (with-lock mx
            (lambda ()
              (let (hit (hash-ref tbl key #!void))
                (if (not (eq? hit #!void))
                  hit
                  (let (c (make-completion 'gxtest-sf))
                    (hash-put! tbl key c)
                    (cons 'winner c))))))))
    (cond
     ((and (pair? entry) (eq? (car entry) 'winner))
      (let (c (cdr entry))
        (with-catch
         (lambda (e)
           (with-lock mx
             (lambda ()
               (when (eq? (hash-ref tbl key #!void) c)
                 (hash-remove! tbl key))))
           (completion-try-error! c e)
           (raise e))
         (lambda ()
           (let (val (thunk))
             (with-lock mx
               (lambda ()
                 (hash-put! tbl key (cons 'done val))))
             (completion-post! c val)
             val)))))
     ((Completion? entry)
      (completion-wait! entry))
     (else
      (cdr entry)))))

(def (make-cache-context (cache-dir :? :string := #f))
  ;; Memoization tables shared across all test files in one gxtest invocation:
  ;;   0: file-sha256 cache (norm-path -> hex-string)
  ;;   1: dir-pkg cache     (dir -> package-prefix or #f)
  ;;   2: file-deps cache   (norm-path -> (cons imports includes) or #f)
  ;;   3: receipt write seq (box fixnum)
  ;;   4: search-dirs list  (load-path + GERBIL_HOME/lib)
  ;;   5: runtime-digest    (hex string of ~~bin/gerbil + version)
  ;;   6: mod-artifacts     (norm-ssi -> list-of (cons path digest-entry))
  ;;   7: dir-files cache   (dir -> sorted list of directory entries)
  ;;   8: lib-resolve cache (lib-sym -> (cons norm-path norm-dir) or #f)
  ;;   9: norm-path cache   (path -> normalized-path)
  ;;  10: rel-resolve cache ((cons cur-dir rel-str) -> norm-path or #f)
  ;;  11: ssi-merkle cache  (norm-ssi -> Merkle DAG closure hex digest or #f)
  ;;  12: digest-db         (persistent Dune stat-keyed digest & dep DB)
  (let* ((dirs (let* ((lp (load-path))
                      (hlib (path-expand "lib" (gerbil-home)))
                      (all (if (member hlib lp) lp (append lp [hlib]))))
                 (filter (lambda (d) (and (string? d) (file-exists? d))) all)))
         (db (and cache-dir (load-cache-digest-db cache-dir)))
         (file-cache (make-cache-memo 'gxtest-sha256))
         (norm-cache (make-cache-memo 'gxtest-norm))
         (gerbil-bin (path-expand "~~bin/gerbil"))
         (rt-digest
          (let (d (Digest::sha256))
            (digest-update! d (string->utf8 (gerbil-version-string)))
            (digest-update! d #u8(0))
            (when (and (file-exists? gerbil-bin) (eq? (file-type gerbil-bin) 'regular))
              (digest-update! d (string->utf8 (cache-sha256-file file-cache gerbil-bin db norm-cache))))
            (hex-encode (digest-final! d)))))
    (vector file-cache
            (make-cache-memo 'gxtest-pkg)
            (make-cache-memo 'gxtest-deps)
            (box 0)
            dirs
            rt-digest
            (make-cache-memo 'gxtest-art)
            (make-cache-memo 'gxtest-dir)
            (make-cache-memo 'gxtest-lib-res #t)
            norm-cache
            (make-cache-memo 'gxtest-rel-res)
            (make-cache-memo 'gxtest-merkle)
            db)))

(def (cache-normalize-path norm-cell (path : :string))
  (cache-memo-ref-or-compute! norm-cell path
    (lambda () (path-normalize path))))

(def (cache-sha256-file file-cell (path : :string) (db :? cache-digest-db := #f) (norm-cell #f))
  (let (npath (if norm-cell (cache-normalize-path norm-cell path) (path-normalize path)))
    (cache-memo-ref-or-compute! file-cell npath
      (lambda ()
        (if db
          (let (st (cache-stat-key npath))
            (or (cache-digest-db-lookup-sha db npath st)
                (let (sha (using (reader (open-file-reader npath) : Reader)
                            (unwind-protect
                              (hex-encode (digest-from-reader! (Digest::sha256) reader))
                              (reader.close))))
                  (cache-digest-db-record-sha! db npath st sha)
                  sha)))
          (using (reader (open-file-reader npath) : Reader)
            (unwind-protect
              (hex-encode (digest-from-reader! (Digest::sha256) reader))
              (reader.close))))))))

(def (cache-file-stat-sig (path : :string))
  (let (fi (file-info path))
    (string-append (number->string (file-info-size fi)) ":"
                   (number->string (time->seconds (file-info-last-modification-time fi))))))

(def (cache-dir-package pkg-cell (dir : :string))
  (let (ndir (path-normalize dir))
    (cache-memo-ref-or-compute! pkg-cell ndir
      (lambda ()
        (let loop ((cur ndir) (rel []))
          (let (pkg-file (path-expand "gerbil.pkg" cur))
            (if (file-exists? pkg-file)
              (let* ((plist (with-catch (lambda (_) #f)
                              (lambda () (call-with-input-file pkg-file read))))
                     (pkg (and (pair? plist) (pgetq package: plist))))
                (if pkg
                  (let ((base (if (symbol? pkg) (symbol->string pkg) pkg)))
                    (if (null? rel)
                      base
                      (string-append base "/" (string-join rel "/"))))
                  #f))
              (let (parent (path-normalize (path-expand ".." cur)))
                (if (or (string=? parent cur) (string=? cur "/"))
                  #f
                  (let (leaf (path-strip-directory (path-strip-trailing-directory-separator cur)))
                    (loop parent (cons leaf rel))))))))))))

(def (cache-resolve-library (dirs : :list) (lib-sym : :symbol))
  (let* ((s (symbol->string lib-sym))
         (rel (if (and (fx> (string-length s) 0) (eqv? (string-ref s 0) #\:))
                (substring s 1 (string-length s))
                s)))
    (let lp ((rest dirs))
      (match rest
        ([dir . tail]
         (let ((ssi (path-expand (string-append rel ".ssi") dir))
               (ss (path-expand (string-append rel ".ss") dir)))
           (cond
            ((file-exists? ssi) (cons ssi dir))
            ((file-exists? ss) (cons ss dir))
            (else (lp tail)))))
        (else #f)))))

(def (cache-resolve-relative (cur-dir : :string) (rel-str : :string))
  (let ((base (path-expand rel-str cur-dir)))
    (cond
     ((and (file-exists? base) (eq? (file-type base) 'regular)) base)
     ((file-exists? (string-append base ".ss")) (string-append base ".ss"))
     ((file-exists? (string-append base ".ssi")) (string-append base ".ssi"))
     (else #f))))

(def (cache-extract-import-specs spec acc)
  (cond
   ((symbol? spec)
    (let (s (symbol->string spec))
      (if (and (fx> (string-length s) 0)
               (or (eqv? (string-ref s 0) #\:)
                   (eqv? (string-ref s 0) #\.)))
        (cons spec acc)
        acc)))
   ((string? spec)
    (cons spec acc))
   ((pair? spec)
    (case (car spec)
      ((only-in except-in rename-in prefix-in for-syntax for-template)
       (if (pair? (cdr spec))
         (cache-extract-import-specs (cadr spec) acc)
         acc))
      ((phi:)
       (if (and (pair? (cdr spec)) (pair? (cddr spec)))
         (foldl (lambda (s a) (cache-extract-import-specs s a)) acc (cddr spec))
         acc))
      ((spec:)
       (if (and (pair? (cdr spec)) (pair? (cadr spec)))
         (cache-extract-import-specs (caadr spec) acc)
         acc))
      ((in: runtime:)
       (if (pair? (cdr spec))
         (cache-extract-import-specs (cadr spec) acc)
         acc))
      ((group-in)
       (if (and (pair? (cdr spec)) (symbol? (cadr spec)))
         (let ((pfx (symbol->string (cadr spec))))
           (foldl
            (lambda (sub a)
              (if (symbol? sub)
                (cons (string->symbol (string-append pfx "/" (symbol->string sub))) a)
                a))
            acc (cddr spec)))
         acc))
      (else acc)))
   (else acc)))

;; Parse header prelude:, (import ...), (%#import ...), and (include ...) from a
;; Scheme source or compiled .ssi file without evaluating user code.
;; Returns (values imports includes) or (values #f #f) if syntax is non-standard.
(def (cache-read-file-deps (path : :string))
  (with-catch
   (lambda (_) (values #f #f))
   (lambda ()
     (call-with-input-file path
       (lambda (port)
         (let ((imports [])
               (includes []))
           (def (walk form)
             (when (pair? form)
               (case (car form)
                 ((import %#import)
                  (for-each
                    (lambda (sp)
                      (set! imports (cache-extract-import-specs sp imports)))
                    (cdr form)))
                 ((include %#include)
                  (when (and (pair? (cdr form)) (string? (cadr form)))
                    (set! includes (cons (cadr form) includes))))
                 ((begin %#begin begin-syntax %#begin-syntax)
                  (for-each walk (cdr form)))
                 ((module %#module)
                  (when (pair? (cdr form))
                    (for-each walk (cddr form))))
                 ((cond-expand %#cond-expand)
                  (for-each
                    (lambda (clause)
                      (when (pair? clause)
                        (for-each walk (cdr clause))))
                    (cdr form))))))
           (let loop ()
             (let (form (read port))
               (cond
                ((eof-object? form)
                 (values (reverse imports) (reverse includes)))
                ((eq? form prelude:)
                 (let (pre (read port))
                   (unless (eof-object? pre)
                     (set! imports (cache-extract-import-specs pre imports)))
                   (loop)))
                ((or (eq? form package:) (eq? form namespace:))
                 (read port)
                 (loop))
                (else
                 (walk form)
                 (loop)))))))))))

(def (cache-collect-regular-files (root : :string) acc)
  (cond
   ((not (file-exists? root)) acc)
   ((eq? (file-type root) 'regular) (cons (path-normalize root) acc))
   ((eq? (file-type root) 'directory)
    (foldl
     (lambda (name a)
       (if (member name '("." ".."))
         a
         (cache-collect-regular-files (path-expand name root) a)))
     acc
     (get-directory-files root)))
   (else acc)))

;; Collect sibling test support fixtures (e.g. <stem>-test/, <stem>-test-support*,
;; <stem>-support*, test-data/, testdata/, fixtures/) so fixture edits invalidate cache.
(def (cache-collect-support-fixtures (test-file : :string))
  (let* ((ntest (path-normalize test-file))
         (dir (path-directory ntest))
         (fname (path-strip-directory ntest))
         (base (path-strip-extension fname))
         (stem (if (string-suffix? "-test" base)
                 (substring base 0 (fx- (string-length base) 5))
                 base))
         (support-pfx1 (string-append base "-support"))
         (support-pfx2 (string-append stem "-support")))
    (let (files
          (foldl
           (lambda (entry acc)
             (if (or (member entry '("." ".."))
                     (string=? entry fname))
               acc
               (let (full (path-expand entry dir))
                 (cond
                  ((and (string=? entry base) (eq? (file-type full) 'directory))
                   (cache-collect-regular-files full acc))
                  ((or (string-prefix? support-pfx1 entry)
                       (string-prefix? support-pfx2 entry)
                       (member entry '("test-data" "testdata" "fixtures")))
                   (cache-collect-regular-files full acc))
                  (else acc)))))
           []
           (get-directory-files dir)))
      (list-sort string<? files))))

(def (cache-get-directory-files dir-cell (dir : :string))
  (cache-memo-ref-or-compute! dir-cell dir
    (lambda () (get-directory-files dir))))

;; Collect implementation artifacts for a compiled library module (.ssi, .ssxi.ss,
;; .scm, ~0.scm, ~1.scm..., static/<mangled>.scm, and compiled object stat sigs)
;; so body-only Early Cutoff edits ALWAYS invalidate affected tests (Model 25).
(def (cache-module-artifacts file-cache art-cell dir-cell (ssi-path : :string) (root-dir : :string)
                             (db :? cache-digest-db := #f) (norm-cell #f))
  (let (nssi (if norm-cell (cache-normalize-path norm-cell ssi-path) (path-normalize ssi-path)))
    (cache-memo-ref-or-compute! art-cell nssi
      (lambda ()
        (let* ((nroot (path-expand "" (if norm-cell (cache-normalize-path norm-cell root-dir) (path-normalize root-dir))))
               (base (path-strip-extension nssi))
               (dir (path-directory nssi))
               (stem (path-strip-directory base))
               (phase-pfx (string-append stem "~"))
               (entries (list (cons nssi (cache-sha256-file file-cache nssi db norm-cell)))))
          (let (ssxi (string-append base ".ssxi.ss"))
            (when (file-exists? ssxi)
              (set! entries (cons (cons ssxi (cache-sha256-file file-cache ssxi db norm-cell)) entries))))
          (when (file-exists? dir)
            (for-each
              (lambda (name)
                (cond
                 ((or (string=? name (string-append stem ".scm"))
                      (and (string-prefix? phase-pfx name) (string-suffix? ".scm" name)))
                  (let (full (path-expand name dir))
                    (set! entries (cons (cons full (cache-sha256-file file-cache full db norm-cell)) entries))))
                 ((or (string-prefix? (string-append stem ".o") name)
                      (and (string-prefix? phase-pfx name)
                           (let (ix (string-index name #\.))
                             (and ix (string-prefix? ".o" (substring name ix (string-length name)))))))
                  (let (full (path-expand name dir))
                    (when (and (not (string-suffix? ".dSYM" full))
                               (eq? (file-type full) 'regular))
                      (set! entries (cons (cons full (cache-file-stat-sig full)) entries)))))))
              (cache-get-directory-files dir-cell dir)))
          (when (string-prefix? nroot base)
            (let* ((rel (substring base (string-length nroot) (string-length base)))
                   (mangled (string-join (string-split rel #\/) "__"))
                   (static-dir (path-expand "static" nroot))
                   (static-scm (path-expand (string-append mangled ".scm") static-dir))
                   (static-o (path-expand (string-append mangled ".o") static-dir)))
              (when (file-exists? static-scm)
                (set! entries (cons (cons static-scm (cache-sha256-file file-cache static-scm db norm-cell)) entries)))
              (when (file-exists? static-o)
                (set! entries (cons (cons static-o (cache-file-stat-sig static-o)) entries)))))
          entries)))))

(def (cache-read-file-deps/memo deps-cell (nf : :string) (db :? cache-digest-db := #f))
  (let (hit (cache-memo-ref-or-compute! deps-cell nf
              (lambda ()
                (if db
                  (let* ((st (cache-stat-key nf))
                         (db-hit (cache-digest-db-lookup-deps db nf st)))
                    (if db-hit
                      (cdr db-hit)
                      (let-values (((imports includes) (cache-read-file-deps nf)))
                        (let (val (and imports (cons imports includes)))
                          (cache-digest-db-record-deps! db nf st val)
                          val))))
                  (let-values (((imports includes) (cache-read-file-deps nf)))
                    (and imports (cons imports includes)))))))
    (if hit (values (car hit) (cdr hit)) (values #f #f))))

(def (cache-resolve-library/memo res-cell norm-cell (dirs : :list) (lib-sym : :symbol))
  (cache-memo-ref-or-compute! res-cell lib-sym
    (lambda ()
      (let (raw (cache-resolve-library dirs lib-sym))
        (and raw (cons (cache-normalize-path norm-cell (car raw))
                       (cache-normalize-path norm-cell (cdr raw))))))))

(def (cache-resolve-relative/memo rel-cell norm-cell (cur-dir : :string) (rel-str : :string))
  (let (key (string-append cur-dir "\x0;" rel-str))
    (cache-memo-ref-or-compute! rel-cell key
      (lambda ()
        (let (raw (cache-resolve-relative cur-dir rel-str))
          (and raw (cache-normalize-path norm-cell raw)))))))

;; Compute deterministic SHA-256 over sorted, deduplicated `(tag . val)` records.
(def (cache-hash-records (records : :list) (header : :list := []))
  (let* ((d (Digest::sha256))
         (sorted (list-sort (lambda (a b) (string<? (car a) (car b))) records))
         (feed! (lambda (s)
                  (digest-update! d (string->utf8 s))
                  (digest-update! d #u8(0)))))
    (for-each feed! header)
    (let lp ((rest sorted) (prev-k #f))
      (match rest
        ([kv . tail]
         (let ((k (car kv)))
           (unless (and prev-k (string=? prev-k k))
             (feed! k)
             (feed! (cdr kv)))
           (lp tail k)))
        (else (hex-encode (digest-final! d)))))))

;; Single-flight Merkle DAG transitive closure digest for compiled `.ssi` library
;; modules (Model 29): each compiled module's transitive closure (own `.ssi`,
;; `.ssxi.ss`, `.scm`, `~N.scm`, `static/<mod>.scm`, `.o` stat sigs, includes,
;; and recursive import Merkle digests) is computed ONCE across all SMP VPs,
;; reducing multi-test hashing complexity from O(T * M log M) to O(T + M).
(def (cache-ssi-merkle-digest (ctx : :vector) (nssi : :string) (root-dir : :string) (active-stack : :list))
  (if (member nssi active-stack)
    "cycle"
    (let* ((file-cache (vector-ref ctx 0))
           (pkg-tbl (vector-ref ctx 1))
           (deps-tbl (vector-ref ctx 2))
           (dirs (vector-ref ctx 4))
           (art-tbl (vector-ref ctx 6))
           (dir-tbl (vector-ref ctx 7))
           (res-tbl (vector-ref ctx 8))
           (norm-tbl (vector-ref ctx 9))
           (rel-tbl (vector-ref ctx 10))
           (merkle-tbl (vector-ref ctx 11))
           (db (vector-ref ctx 12))
           (next-stack (cons nssi active-stack)))
      (cache-memo-ref-or-compute! merkle-tbl nssi
        (lambda ()
          (let-values (((imports includes) (cache-read-file-deps/memo deps-tbl nssi db)))
            (if (not imports)
              #f
              (let ((records (cache-module-artifacts file-cache art-tbl dir-tbl nssi root-dir db norm-tbl))
                    (invalid? #f)
                    (cur-dir (path-directory nssi)))
                (def (add-rec! tag val)
                  (set! records (cons (cons tag val) records)))
                (for-each
                  (lambda (inc)
                    (unless invalid?
                      (let (inc-path (path-expand inc cur-dir))
                        (if (and (file-exists? inc-path) (eq? (file-type inc-path) 'regular))
                          (let (ninc (cache-normalize-path norm-tbl inc-path))
                            (add-rec! (string-append "inc:" ninc) (cache-sha256-file file-cache ninc db norm-tbl)))
                          (set! invalid? #t)))))
                  includes)
                (for-each
                  (lambda (sp)
                    (unless invalid?
                      (cond
                       ((and (symbol? sp)
                             (fx> (string-length (symbol->string sp)) 0)
                             (eqv? (string-ref (symbol->string sp) 0) #\:))
                        (let (hit (cache-resolve-library/memo res-tbl norm-tbl dirs sp))
                          (if hit
                            (let ((dep-path (car hit)) (dep-root (cdr hit)))
                              (if (string-suffix? ".ssi" dep-path)
                                (let (md (cache-ssi-merkle-digest ctx dep-path dep-root next-stack))
                                  (if md
                                    (add-rec! (string-append "merkle:" dep-path) md)
                                    (set! invalid? #t)))
                                (add-rec! (string-append "src:" dep-path)
                                          (cache-sha256-file file-cache dep-path db norm-tbl))))
                            (add-rec! (string-append "unresolved:" (symbol->string sp)) "missing"))))
                       (else
                        (let* ((rstr (if (symbol? sp) (symbol->string sp) sp))
                               (src (cache-resolve-relative/memo rel-tbl norm-tbl cur-dir rstr)))
                          (if src
                            (begin
                              (add-rec! (string-append "rel:" src) (cache-sha256-file file-cache src db norm-tbl))
                              (alet (pkg (cache-dir-package pkg-tbl (path-directory src)))
                                (let* ((stem (path-strip-extension (path-strip-directory src)))
                                       (lib-sym (string->symbol (string-append ":" pkg "/" stem)))
                                       (hit (cache-resolve-library/memo res-tbl norm-tbl dirs lib-sym)))
                                  (when (and hit (string-suffix? ".ssi" (car hit)))
                                    (let (md (cache-ssi-merkle-digest ctx (car hit) (cdr hit) next-stack))
                                      (if md
                                        (add-rec! (string-append "merkle:" (car hit)) md)
                                        (set! invalid? #t)))))))
                            (add-rec! (string-append "unresolved-rel:" rstr) "missing")))))))
                  imports)
                (if invalid?
                  #f
                  (cache-hash-records records [nssi]))))))))))

(def (compute-test-cache-key (file : :string) (filter :? :string)
                             (features : :list) (global? : :boolean)
                             (isolate? : :boolean) (ctx :? :vector := #f))
  (let* ((ctx (or ctx (make-cache-context)))
         (file-cache (vector-ref ctx 0))
         (pkg-tbl (vector-ref ctx 1))
         (deps-tbl (vector-ref ctx 2))
         (dirs (vector-ref ctx 4))
         (rt-digest (vector-ref ctx 5))
         (res-tbl (vector-ref ctx 8))
         (norm-tbl (vector-ref ctx 9))
         (rel-tbl (vector-ref ctx 10))
         (db (vector-ref ctx 12))
         (nfile (and (file-exists? file) (cache-normalize-path norm-tbl file))))
    (if (not nfile)
      #f
      (let ((visited (make-hash-table))
            (records [])
            (invalid? #f))
        (def (add-record! tag val)
          (set! records (cons (cons tag val) records)))
        (def (walk-file! fpath root-dir)
          (unless invalid?
            (unless (hash-get visited fpath)
              (let (nf (cache-normalize-path norm-tbl fpath))
                (unless (hash-get visited nf)
                  (hash-put! visited fpath #t)
                  (hash-put! visited nf #t)
                  (if (and root-dir (string-suffix? ".ssi" nf))
                    ;; O(1) Merkle DAG closure lookup (single-flight computed once across all VPs)
                    (let (md (cache-ssi-merkle-digest ctx nf root-dir []))
                      (if md
                        (add-record! (string-append "merkle:" nf) md)
                        (set! invalid? #t)))
                    (begin
                      (add-record! nf (cache-sha256-file file-cache nf db norm-tbl))
                      (let-values (((imports includes) (cache-read-file-deps/memo deps-tbl nf db)))
                        (if (not imports)
                          (set! invalid? #t)
                          (let (cur-dir (path-directory nf))
                            (for-each
                              (lambda (inc)
                                (let (inc-path (path-expand inc cur-dir))
                                  (if (and (file-exists? inc-path) (eq? (file-type inc-path) 'regular))
                                    (walk-file! inc-path #f)
                                    (set! invalid? #t))))
                              includes)
                            (for-each
                              (lambda (sp)
                                (cond
                                 ((and (symbol? sp)
                                       (fx> (string-length (symbol->string sp)) 0)
                                       (eqv? (string-ref (symbol->string sp) 0) #\:))
                                  (let (hit (cache-resolve-library/memo res-tbl norm-tbl dirs sp))
                                    (if hit
                                      (walk-file! (car hit) (cdr hit))
                                      (add-record! (string-append "unresolved:" (symbol->string sp)) "missing"))))
                                 (else
                                  (let* ((rstr (if (symbol? sp) (symbol->string sp) sp))
                                         (src (cache-resolve-relative/memo rel-tbl norm-tbl cur-dir rstr)))
                                    (when src
                                      (walk-file! src #f)
                                      ;; Also link compiled library artifacts if this relative
                                      ;; source belongs to a gerbil.pkg package (e.g. ./make -> :std/make).
                                      (alet (pkg (cache-dir-package pkg-tbl (path-directory src)))
                                        (let* ((stem (path-strip-extension (path-strip-directory src)))
                                               (lib-sym (string->symbol (string-append ":" pkg "/" stem)))
                                               (hit (cache-resolve-library/memo res-tbl norm-tbl dirs lib-sym)))
                                          (when hit
                                            (walk-file! (car hit) (cdr hit))))))
                                    (unless src
                                      (add-record! (string-append "unresolved-rel:" rstr) "missing"))))))
                              imports)))))))))))
        (walk-file! nfile #f)
        (if invalid?
          #f
          (begin
            (for-each
              (lambda (fix)
                (add-record! (string-append "fixture:" fix)
                             (cache-sha256-file file-cache fix db norm-tbl)))
              (cache-collect-support-fixtures nfile))
            (let ((sorted-feats (list-sort string<? (map symbol->string features))))
              (cache-hash-records
               records
               [+gxtest-cache-version+
                nfile
                rt-digest
                (or filter "")
                (string-join sorted-feats ",")
                (if global? "g1" "g0")
                (if isolate? "i1" "i0")
                (or (getenv "GAMBOPT" #f) "")
                (or (getenv "GERBIL_LOADPATH" #f) "")]))))))))

(def (cache-receipt-path (cache-dir : :string) (key : :string))
  (path-expand (string-append key ".pass") cache-dir))

(def (cache-receipt-hit? (cache-dir : :string) (key :? :string))
  (and key (file-exists? (cache-receipt-path cache-dir key))))

(def (cache-receipt-write! (cache-dir : :string) (key :? :string) (file : :string) (ctx : :vector))
  (when key
    (create-directory* cache-dir)
    (let* ((seq-box (vector-ref ctx 3))
           (seq (begin (set-box! seq-box (fx1+ (unbox seq-box))) (unbox seq-box)))
           (dst (cache-receipt-path cache-dir key))
           (tmp (string-append dst ".tmp." (number->string (getpid)) "." (number->string seq)))
           (moved? #f))
      (unwind-protect
        (begin
          (call-with-output-file tmp
            (lambda (port)
              (display "ok " port)
              (display file port)
              (newline port)
              (force-output port)))
          (rename-file tmp dst #t)
          (set! moved? #t))
        (when (and (not moved?) (file-exists? tmp))
          (with-catch void (lambda () (delete-file tmp))))))))

(def (run-isolated-tests (args : :list) (filter :? :string)
                        (features : :list) (verbosity : :fixnum)
                        (global? : :boolean) (cores : :fixnum) (cgroup :? :string)
                        (isolate? : :boolean := #t)
                        (incremental? : :boolean := #f)
                        (cache-dir : :string := (default-gxtest-cache-dir)))
  => :fixnum
  (ensure-smp-test-runtime! cores)
  (def all-files (collect-files args))
  (def cache-ctx (and incremental? (make-cache-context cache-dir)))
  (def file-keys (make-hash-table))
  (def cached-count 0)
  (def ran-count 0)
  ;; Phase 1 (Model 28): evaluate content-addressed test cache keys in parallel
  ;; across all SMP VPs using native `:std/sync/nursery` `parallel-map`.
  (def files
    (let (uncached
          (if (not incremental?)
            all-files
            (let ((evaluated
                   (if (and (fx> cores 1) (pair? all-files) (pair? (cdr all-files)))
                     (parallel-map
                       (lambda (file)
                         (let ((key (compute-test-cache-key file filter features global? isolate? cache-ctx)))
                           (vector file key (cache-receipt-hit? cache-dir key))))
                       all-files
                       workers: (min cores (length all-files)))
                     (map
                       (lambda (file)
                         (let ((key (compute-test-cache-key file filter features global? isolate? cache-ctx)))
                           (vector file key (cache-receipt-hit? cache-dir key))))
                       all-files))))
              (save-cache-context-db! cache-ctx cache-dir)
              (let lp ((rest evaluated) (run []))
                (match rest
                  ([entry . tail]
                   (let ((file (vector-ref entry 0))
                         (key (vector-ref entry 1))
                         (hit? (vector-ref entry 2)))
                     (when key
                       (hash-put! file-keys file key))
                     (if hit?
                       (begin
                         (set! cached-count (fx1+ cached-count))
                         (when (fx> verbosity VERBOSITY-QUIET)
                           (displayln "[" file "] [cached] OK")
                           (force-output))
                         (lp tail run))
                       (lp tail (cons file run)))))
                  (else (reverse run)))))))
      (if (fx> cores 1) (order-parallel-files uncached) uncached)))
  (def program (path-expand "~~bin/gxtest"))
  (def options
    [program "--no-cache" "-v" (number->string verbosity)
     (if global? ["-g"] []) ...
     (if filter ["-r" filter] []) ...
     (if (pair? features)
       ["-D" (string-join (map symbol->string features) ",")]
       [])
     ...])
  (def failures [])
  ;; Prevent N x N CPU oversubscription when outer parallel workers spawn child
  ;; processes whose tests invoke gxc/std/make (matching gxtags parallel workers).
  (def worker-env
    (let (env (for/fold (acc []) (entry (get-environment-variables))
                (if (and (fx> cores 1) (string=? (car entry) "GERBIL_BUILD_CORES"))
                  acc
                  (cons (string-append (car entry) "=" (cdr entry)) acc))))
      (if (fx> cores 1)
        (cons "GERBIL_BUILD_CORES=1" env)
        env)))
  (def use-pool? (and (fx> cores 1) (not isolate?) (not cgroup) (pair? files)))
  ;; Phase 2 (Model 28): nested `:std/actor/nursery` structured supervision.
  ;; Outer ActorNursery owns the single `dispatcher` actor (sole owner of the
  ;; LPT work queue, token generator, stdout serialization, `.pass` receipt
  ;; writes, and ran/failure counters — zero shared queue/output mutexes).
  ;; Inner ActorNursery owns `slot-count` worker actors communicating with
  ;; `dispatcher` via zero-hop `actor-call`, guaranteeing all worker actors and
  ;; child subprocesses exit cleanly before `dispatcher` is stopped.
  (when (pair? files)
    (let ((slot-count (min (max 1 cores) (length files))))
      (def (call-dispatcher dispatcher msg)
        (actor-call dispatcher msg +gxtest-dispatcher-proto+ timeout: 300))
      (def (relay-output dispatcher (child : Process) (file : :string))
        (with-buffered-reader (reader (child.stdout))
          (let (line (open-output-u8vector))
            (let loop ()
              (let (byte (reader.read-u8))
                (cond
                 ((eof-object? byte)
                  (let (tail (get-output-u8vector line))
                    (unless (fxzero? (u8vector-length tail))
                      (call-dispatcher dispatcher ['emit-line file tail]))))
                 ((eqv? byte 10)
                  (call-dispatcher dispatcher ['emit-line file (get-output-u8vector line)])
                  (loop))
                 (else
                  (write-u8 byte line)
                  (loop))))))))
      (def (run-single-isolated! dispatcher (file : :string))
        (try
         (using (child (start-process! program [options ... "--" file]
                         environment: worker-env
                         gxexec: #t cgroup: cgroup
                         stdin-redirection: #f stderr-to-stdout: #t) : Process)
           (unwind-protect!
             (begin
               (relay-output dispatcher child file)
               (using (result (child.wait) : ProcessExit)
                 (cond
                  (result.signal
                   (call-dispatcher dispatcher ['failed file (string-append "signal " (number->string result.signal))]))
                  ((not (eqv? result.code 0))
                   (call-dispatcher dispatcher ['failed file (string-append "exit status " (number->string result.code))]))
                  (else
                   (call-dispatcher dispatcher ['passed file])))))
             (child.close)))
         (catch (e)
           (call-dispatcher dispatcher ['failed file (exception->string e)]))))
      (def (spawn-worker dispatcher (slot-id : :fixnum))
        (let* ((tok (call-dispatcher dispatcher ['next-token slot-id]))
               (child (: (start-process! program [options ... "--worker-token" tok]
                           environment: worker-env
                           gxexec: #t cgroup: #f
                           stdin-redirection: #t stderr-to-stdout: #t)
                         Process))
               (reader (open-buffered-reader (using (c child : Process) (c.stdout)))))
          (make-gxtest-worker child reader tok 0 0)))
      (def (run-on-worker! dispatcher (w : gxtest-worker) (file : :string) (buffer? : :boolean))
        (let* ((seq (fx1+ w.seq))
               (marker-prefix (u8vector-append #u8(0)
                                (string->utf8
                                 (string-append "GXTEST-DONE:" w.token ":" (number->string seq) ":"))))
               (req (string->utf8 (string-append (object->string (list seq file)) "\n")))
               (buffered []))
          (set! w.seq seq)
          (set! w.jobs (fx1+ w.jobs))
          (def (record! (bytes : :u8vector))
            (if buffer?
              (set! buffered (cons bytes buffered))
              (call-dispatcher dispatcher ['emit-line file bytes])))
          (using ((child w.child : Process)
                  (reader w.reader : BufferedReader))
            (using (in (child.stdin) : Writer)
              (in.write req))
            (let (line (open-output-u8vector))
              (let loop ()
                (let (byte (reader.read-u8))
                  (cond
                   ((eof-object? byte)
                    (let (tail (get-output-u8vector line))
                      (unless (fxzero? (u8vector-length tail)) (record! tail)))
                    (using (result (child.wait) : ProcessExit)
                      (cond
                       (result.signal
                        (values 'eof-signal result.signal (reverse! buffered)))
                       ((eqv? result.code 0)
                        (values 'eof-ok 0 (reverse! buffered)))
                       (else
                        (values 'eof-exit result.code (reverse! buffered))))))
                   ((eqv? byte 10)
                    (let* ((raw (get-output-u8vector line))
                           (pos (u8vector-find-sub raw marker-prefix)))
                      (if pos
                        (begin
                          (when (fx> pos 0)
                            (record! (subu8vector raw 0 pos)))
                          (let* ((code-start (fx+ pos (u8vector-length marker-prefix)))
                                 (code-str (utf8->string (subu8vector raw code-start (u8vector-length raw))))
                                 (code (or (string->number code-str) 42)))
                            (values 'done code (reverse! buffered))))
                        (begin
                          (record! raw)
                          (loop)))))
                   (else
                    (write-u8 byte line)
                    (loop)))))))))
      (def (run-pool-worker-actor! dispatcher (slot-id : :fixnum))
        (let (w #f)
          (unwind-protect
            (let loop ()
              (let (file (call-dispatcher dispatcher 'next-job))
                (when file
                  (when (and w (fx>= (gxtest-worker-jobs w) +gxtest-worker-max-jobs+))
                    (close-gxtest-worker! w #t)
                    (set! w #f))
                  (unless w
                    (set! w (with-catch (lambda (_) #f)
                              (lambda () (spawn-worker dispatcher slot-id)))))
                  (if (not w)
                    (run-single-isolated! dispatcher file)
                    (let ((reused? (fx> (gxtest-worker-jobs w) 0)))
                      (try
                       (let-values (((kind val lines) (run-on-worker! dispatcher w file reused?)))
                         (case kind
                           ((done)
                            (if (eqv? val 0)
                              (begin
                                (when reused? (call-dispatcher dispatcher ['emit-lines file lines]))
                                (call-dispatcher dispatcher ['passed file]))
                              (begin
                                (close-gxtest-worker! w #t)
                                (set! w #f)
                                (if reused?
                                  (run-single-isolated! dispatcher file)
                                  (call-dispatcher dispatcher ['failed file (string-append "exit status " (number->string val))])))))
                           ((eof-ok)
                            (when reused? (call-dispatcher dispatcher ['emit-lines file lines]))
                            (call-dispatcher dispatcher ['passed file])
                            (close-gxtest-worker! w #f)
                            (set! w #f))
                           ((eof-signal)
                            (close-gxtest-worker! w #f)
                            (set! w #f)
                            (if reused?
                              (run-single-isolated! dispatcher file)
                              (call-dispatcher dispatcher ['failed file (string-append "signal " (number->string val))])))
                           (else
                            (close-gxtest-worker! w #f)
                            (set! w #f)
                            (if reused?
                              (run-single-isolated! dispatcher file)
                              (call-dispatcher dispatcher ['failed file (string-append "exit status " (number->string val))])))))
                       (catch (e)
                         (close-gxtest-worker! w #f)
                         (set! w #f)
                         (if reused?
                           (run-single-isolated! dispatcher file)
                           (call-dispatcher dispatcher ['failed file (exception->string e)]))))))
                  (loop))))
            (when w
              (close-gxtest-worker! w #t)
              (set! w #f)))))
      (def (run-isolated-worker-actor! dispatcher)
        (let loop ()
          (let (file (call-dispatcher dispatcher 'next-job))
            (when file
              (run-single-isolated! dispatcher file)
              (loop)))))
      (def (dispatcher-loop)
        (let ((pending files)
              (token-seq 0)
              (d-ran 0)
              (d-failures []))
          (let loop ()
            (<- protocol: +gxtest-dispatcher-proto+
              ('next-job
               (if (null? pending)
                 (begin (--> #f) (loop))
                 (let (f (car pending))
                   (set! pending (cdr pending))
                   (--> f)
                   (loop))))
              (['next-token slot-id]
               (set! token-seq (fx1+ token-seq))
               (--> (string-append (number->string (getpid)) "-"
                                   (number->string slot-id) "-"
                                   (number->string token-seq) "-"
                                   (number->string (##flonum->exact-int
                                                    (fl* (time->seconds (current-time)) 1000000.0)))))
               (loop))
              (['emit-line file bytes]
               (display (string-append "[" file "] "))
               (write-u8vector bytes (current-output-port))
               (write-u8 10)
               (force-output)
               (--> 'ok)
               (loop))
              (['emit-lines file lines]
               (unless (null? lines)
                 (let (prefix (string-append "[" file "] "))
                   (for-each
                     (lambda (bytes)
                       (display prefix)
                       (write-u8vector bytes (current-output-port))
                       (write-u8 10))
                     lines)
                   (force-output)))
               (--> 'ok)
               (loop))
              (['passed file]
               (set! d-ran (fx1+ d-ran))
               (when incremental?
                 (cache-receipt-write! cache-dir (hash-get file-keys file) file cache-ctx))
               (--> 'ok)
               (loop))
              (['failed file detail]
               (set! d-ran (fx1+ d-ran))
               (set! d-failures (cons (cons file detail) d-failures))
               (displayln "ERROR MODULE " file " " detail)
               (force-output)
               (--> 'ok)
               (loop))
              ('summary
               (--> (cons d-ran d-failures))
               (loop))
              ('stop
               (--> 'stopped))))))
      (with-actor-nursery
       (lambda (outer)
         (let ((dispatcher (nursery-spawn-actor/name outer 'gxtest-dispatcher dispatcher-loop)))
           (unwind-protect
             (begin
               (with-actor-nursery
                (lambda (workers)
                  (for (slot-id (in-range slot-count))
                    (nursery-spawn-actor/name workers 'gxtest-worker
                      (lambda ()
                        (if use-pool?
                          (run-pool-worker-actor! dispatcher slot-id)
                          (run-isolated-worker-actor! dispatcher)))))))
               (let ((summary (call-dispatcher dispatcher 'summary)))
                 (set! ran-count (car summary))
                 (set! failures (cdr summary))))
             (with-catch void (lambda () (call-dispatcher dispatcher 'stop)))))))))
  (when (and incremental? (fx> cached-count 0))
    (displayln "gxtest cached: " cached-count " cached, " ran-count " executed")
    (force-output))
  (if (null? failures)
    0
    (begin
      (displayln "FAILED MODULES (" (length failures) "):")
      (for-each
        (lambda (failure)
          (displayln "  " (car failure) ": " (cdr failure)))
        (reverse! failures))
      (force-output)
      42)))

(def (snapshot-env)
  (let (tbl (make-hash-table))
    (for-each (lambda (entry) (hash-put! tbl (car entry) (cdr entry)))
              (get-environment-variables))
    tbl))

(def (restore-env! saved)
  (for-each
    (lambda (entry)
      (let ((k (car entry)) (v (cdr entry)))
        (if (hash-key? saved k)
          (let (orig (hash-ref saved k))
            (unless (equal? orig v) (setenv k orig)))
          (setenv k))))
    (get-environment-variables))
  (hash-for-each
    (lambda (k v)
      (unless (equal? (getenv k #f) v)
        (setenv k v)))
    saved))

(def (kill-thread-group! tg)
  (for-each kill-thread-group! (thread-group->thread-group-list tg))
  (for-each (lambda (t)
              (with-catch void (lambda () (thread-terminate! t))))
            (thread-group->thread-list tg)))

(def (run-worker (token : :string) (filter :? :string) (features : :list) (verbosity : :fixnum))
  => :fixnum
  (gerbil-load-expander!)
  (when features
    (let (root (core-context-root))
      (for (feature features)
        (core-bind-feature! feature #f 0 root))))
  ;; Pre-warm :std/test once per persistent worker.
  (with-catch void (lambda () (import-module ':std/test #f #t)))
  (let* ((allow (if filter
                  (let (rx (pregexp filter))
                    (lambda (sym) (pregexp-match rx (if (symbol? sym) (symbol->string sym) sym))))
                  (lambda (sym) #t)))
         (orig-in (current-input-port))
         (orig-out (current-output-port))
         (orig-err (current-error-port)))
    (def (display-test-result file result)
      (if (test-result-ok? result)
        (begin
          (displayln 'OK)
          (force-output))
        (notice-error `(HARNESS (,file)) result)))
    (let loop ()
      (let (req (with-catch (lambda (_) #!eof) (lambda () (read orig-in))))
        (if (eof-object? req)
          0
          (match req
            ([seq file]
             (let ((saved-dir (current-directory))
                   (saved-lp (load-path))
                   (saved-ctx (current-expander-context))
                   (saved-env (snapshot-env))
                   (tg (make-thread-group 'gxtest-job))
                   (code 42))
               (unwind-protect
                 (try
                  (let (job-thread
                        (thread-start!
                         (make-thread
                          (lambda ()
                            (let* ((mod (prepare-module file allow #t))
                                   (harness (TestHarness (object->string [file])
                                                         (TestConfig verbosity: verbosity capture-output?: #f)
                                                         [mod]))
                                   (result (test-run! harness)))
                              (display-test-result file result)
                              (if (test-result-ok? result) 0 42)))
                          'gxtest-job tg)))
                    (set! code (thread-join! job-thread)))
                  (catch (e)
                    (display-exception e orig-err)
                    (set! code 42)))
                 (begin
                   (with-catch void (lambda () (kill-thread-group! tg)))
                   (with-catch void (lambda () (current-directory saved-dir)))
                   (with-catch void (lambda () (set-load-path! saved-lp)))
                   (with-catch void (lambda () (current-expander-context saved-ctx)))
                   (with-catch void (lambda () (restore-env! saved-env)))
                   (with-catch void (lambda () (force-output orig-out)))
                   (with-catch void (lambda () (force-output orig-err)))))
               (write-char #\nul orig-out)
               (display (string-append "GXTEST-DONE:" token ":"
                                       (number->string seq) ":"
                                       (number->string code) "\n")
                        orig-out)
               (force-output orig-out)
               (loop)))
            (else 0)))))))

(def (run-tests args filter features verbosity
                (global? #f) (incremental? #f) (cache-dir (default-gxtest-cache-dir)))
  (def all-files (collect-files args))
  (def cache-ctx (and incremental? (make-cache-context cache-dir)))
  (def file-keys (make-hash-table))
  (def cached-count 0)
  (def files
    (if (not incremental?)
      all-files
      (let (run
            (let lp ((rest all-files) (run []))
              (match rest
                ([file . tail]
                 (let (key (compute-test-cache-key file filter features global? #f cache-ctx))
                   (when key
                     (hash-put! file-keys file key))
                   (if (cache-receipt-hit? cache-dir key)
                     (begin
                       (set! cached-count (fx1+ cached-count))
                       (when (fx> verbosity VERBOSITY-QUIET)
                         (displayln "[" file "] [cached] OK")
                         (force-output))
                       (lp tail run))
                     (lp tail (cons file run)))))
                (else (reverse run)))))
        (save-cache-context-db! cache-ctx cache-dir)
        run)))
  (def (display-test-result result)
    (if (test-result-ok? result)
      (begin
        (displayln 'OK)
        (force-output))
      (notice-error `(HARNESS ,args) result)))
  (if (and incremental? (null? files))
    (begin
      (when (fx> cached-count 0)
        (displayln "gxtest cached: " cached-count " cached, 0 executed")
        (force-output))
      0)
    (begin
      (gerbil-load-expander!)
      (when features
        (let (root (core-context-root))
          (for (feature features)
            (core-bind-feature! feature #f 0 root))))
      (let ((allow (if filter
                     (let (rx (pregexp filter))
                       (lambda (sym) (pregexp-match rx (if (symbol? sym) (symbol->string sym) sym))))
                     (lambda (sym) #t))))
        (if (not incremental?)
          (let* ((harness (prepare-harness files allow verbosity))
                 (result  (test-run! harness)))
            (display-test-result result)
            (if (test-result-ok? result) 0 42))
          (let ((all-ok? #t)
                (ran-count 0))
            (for (file files)
              (let* ((mod (prepare-module file allow))
                     (harness (TestHarness (object->string [file])
                                           (TestConfig verbosity: verbosity capture-output?: #f)
                                           [mod]))
                     (result (test-run! harness)))
                (set! ran-count (fx1+ ran-count))
                (if (test-result-ok? result)
                  (begin
                    (cache-receipt-write! cache-dir (hash-get file-keys file) file cache-ctx)
                    (displayln 'OK)
                    (force-output))
                  (begin
                    (set! all-ok? #f)
                    (notice-error `(HARNESS (,file)) result)))))
            (when (fx> cached-count 0)
              (displayln "gxtest cached: " cached-count " cached, " ran-count " executed")
              (force-output))
            (if all-ok? 0 42)))))))

(def (collect-files args)
  (reverse!
   (for/fold (result []) (arg args)
     (cond
      ((string-suffix? "/..." arg)
       (collect-files-r (substring arg 0 (- (string-length arg) 4)) result))
      ((eq? (file-type arg) 'directory)
       (for/fold (result result) (file (get-directory-files arg))
         (if (string-suffix? "-test.ss" file)
           (cons (string-append arg "/" file) result)
           result)))
      (else
       (cons arg result))))))

(def (collect-files-r dir result)
  (for/fold (result result) (arg (get-directory-files dir))
    (cond
     ((member arg '("." ".."))
      result)
     ((eq? (file-type (string-append dir "/" arg)) 'directory)
      (collect-files-r (string-append dir "/" arg) result))
     ((string-suffix? "-test.ss" arg)
      (cons (string-append dir "/" arg) result))
     (else result))))

(def (get-directory-files dir)
  (list-sort string<? (directory-files dir)))

(def (prepare-harness (files : :list) (allow? : :procedure) (verbosity : :fixnum))
  => TestHarness
  (let* ((modules
          (for/fold (r []) (file files : :string)
            (cons (prepare-module file allow?) r)))
         (desc
          (object->string files))
         (config
          (TestConfig verbosity: verbosity capture-output?: #f)))
    (TestHarness desc config modules)))

(def (prepare-module (file : :string) (accept? : :procedure) (reload? : :boolean := #f))
  => TestModule
  (try
   (let* ((ctx     (import-module file reload? #t))
          (exports (module-context-export ctx)))
     (let loop ((rest exports) (init #f) (finish #f) (suites []))
       (match rest
         ([export . rest]
          (if (runtime-export? export)
            (let (name (module-export-name export))
              (cond
               ((eq? name 'test-setup!)
                (loop rest
                      (: (eval-export export) :procedure)
                      finish
                      suites))
               ((eq? name 'test-cleanup!)
                (loop rest
                      init
                      (: (eval-export export) :procedure)
                      suites))
               (else
                (let (name-str (symbol->string name))
                  (if (and (string-suffix? "-test" name-str)
                           (accept? name-str))
                    (loop rest init finish
                          (cons (: (eval-export export) TestSuite) suites))
                    (loop rest init finish suites))))))
            (loop rest init finish suites)))
         (else
          (TestModule file
                      (reverse! suites)
                      []
                      (or init void)
                      (or finish void))))))
   (catch (e)
      ;; import failed
      (TestModule file
                  []
                  []
                  (lambda () (raise e))
                  void))))

(def (runtime-export? exported)
  (fx= (module-export-phi exported) 0))

(def (eval-export exported)
  (let (bind (core-resolve-module-export exported))
    (eval (binding-id bind))))
