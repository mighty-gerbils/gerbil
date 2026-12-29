;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Incremental make freshness and nested dependency ordering

(import :std/io/tempfile
        :std/test
        (only-in :std/error Error-message Error-irritants)
        (only-in :gerbil/expander/ast syntax-error?)
        (only-in :gerbil/compiler/base
          add-compile-job! execute-pending-compile-jobs!)
        (only-in :gerbil/compiler/driver
          ModuleDependencies-id ModuleDependencies-imports ModuleDependencies-files
          module-build-dependencies module-dependencies->datum datum->module-dependencies
          dependency-graph-modules)
        ./build-script
        ./make)
(export make-test)

(def (test-build-lock)
  (call-with-temporary-directory "gerbil-make-lock-"
    (lambda (directory)
      (def libdir (path-expand "lib" directory))
      (def opts [srcdir: directory libdir: libdir bindir: (path-expand "bin" directory)])
      (def (locked? e)
        (and (error? e) (equal? (Error-message e) "Cannot acquire build directory lock")))
      ;; Stay inside interpreted dependency discovery until the owner is killed.
      (write-file-string (path-expand "owner.ss" directory)
        "(begin-syntax (displayln 'holding) (force-output) (read-line))")
      (let (owner (open-process
                   [path: (path-expand "~~bin/gxi") stderr-redirection: #f
                    arguments: ["-e" "(import :std/make)"
                                "-e" (object->string `(make '("owner") ,@opts))]]))
        (unwind-protect
          (begin
            (input-port-timeout-set! owner 15 (lambda () (error "Build lock test timed out")))
            (check (read-line owner) => "holding")
            (check-exception (apply make ["other"] opts) locked?)
            (check-exception (apply make-clean ["owner"] opts) locked?))
          (shell-command (string-append "kill -KILL " (number->string (process-pid owner))))
          (process-status owner)
          (close-port owner)))
      ;; EOF wakes the helper asynchronously after SIGKILL.
      (let retry ((attempts 100))
        (try (apply make-clean [] opts)
             (catch (locked? e)
               (if (zero? attempts) (raise e)
                 (begin (thread-sleep! .01) (retry (1- attempts))))))))))

;; A constituent need not be imported by its parent to contribute build edges.
;; Phase imports also matter even when no phase-zero value uses their exports.
(def (test-dependency-graph (compiler? #f))
  (call-with-temporary-directory
    "gerbil-make-graph-"
    (lambda (directory)
      (def prefix (path-strip-directory directory))
      (def (write-source name forms)
        (call-with-output-file (path-expand name directory)
          (lambda (port)
            (for-each (lambda (form) (write form port) (newline port))
              forms))))
      (write-source "gerbil.pkg"
        `((package: ,(make-symbol prefix) prelude: :gerbil/base)))
      (write-source "left.ss" '((export value) (def value 1)))
      (write-source "right.ss" '((export value) (def value 2)))
      ;; A library manifest has the same module identity and dependency
      ;; edges as an ordinary source module, without the .sld suffix.
      (write-source "manifest.sld" `((import ,(path-expand "left.ss" directory))))
      (let (info (module-build-dependencies (path-expand "manifest.sld" directory)))
        (check (ModuleDependencies-id info) => (make-symbol prefix "/manifest"))
        (check (and (memq (make-symbol prefix "/left") (ModuleDependencies-imports info)) #t)
               => #t))
      (write-source "owner.ss"
        `((export hidden)
          (module hidden
            (import ,(path-expand "left.ss" directory))
            (export answer)
            (def answer value))
          (import (phi: +1 ,(path-expand "right.ss" directory)))))
      (let* ((info (module-build-dependencies (path-expand "owner.ss" directory)))
             (imports (ModuleDependencies-imports info)))
        (check (and (memq (make-symbol prefix "/left") imports) #t) => #t)
        (check (and (memq (make-symbol prefix "/right") imports) #t) => #t)
        (check (memq (ModuleDependencies-id info) imports) => #f)
        (check (module-dependencies->datum
                 (datum->module-dependencies (module-dependencies->datum info)))
               => (module-dependencies->datum info))
        (when compiler?
          (let* ((owner (path-expand "owner.ss" directory))
                 (left (path-expand "left.ss" directory))
                 (output (path-expand "graph" directory))
                 (unused (path-expand "unused-output" directory))
                 (compiler (getenv "GERBIL_GXC" (path-expand "~~bin/gxc"))))
            (def (run arguments)
              (let (process (open-input-process [path: compiler arguments: arguments
                                                stderr-redirection: #f]))
                (try
                 (let (datum (read process))
                   (check (eof-object? (read process)) => #t)
                   (check (process-status process) => 0)
                   datum)
                 (finally (close-port process)))))
            (let (graph (run ["-deps" "-d" unused owner left]))
              (check (map ModuleDependencies-id (dependency-graph-modules graph))
                => [(ModuleDependencies-id info) (make-symbol prefix "/left")])
              (check (module-dependencies->datum (car (dependency-graph-modules graph)))
                => (module-dependencies->datum info))
              (check (eof-object? (run ["-deps" "-o" output owner left])) => #t)
              (check (call-with-input-file output read) => graph))
            ;; Expressions wait: an error in one is for the compiler to report. A module
            ;; that a transformer runs is expanded after all, also from another file.
            (write-source "broken.ss" '((export value) (def value (if))))
            (check (map ModuleDependencies-id
                        (dependency-graph-modules
                         (run ["-deps" (path-expand "broken.ss" directory)])))
              => [(make-symbol prefix "/broken")])
            (write-source "helper.ss"
              `((export helper)
                (import ,left)
                (def (twice x) (+ x x))
                (def (helper) (if (= (twice value) 2) ,(path-expand "right.ss" directory) "none"))))
            (write-source "user.ss"
              `((import (for-syntax ,(path-expand "helper.ss" directory)))
                (defsyntax (import-chosen stx)
                  (datum->syntax (stx-car stx) (list 'import (helper))))
                (import-chosen)))
            (def graph-of-user (run ["-deps" (path-expand "user.ss" directory)]))
            (check (and (memq (make-symbol prefix "/right")
                              (ModuleDependencies-imports
                               (car (dependency-graph-modules graph-of-user)))) #t)
              => #t)
            ;; An importer can assign a binding only if its own module does too, and that
            ;; is known once the module's expressions are expanded.
            (write-source "counter.ss"
              '((export counter bump!)
                (def counter 0 : :fixnum)
                (def (bump!) (set! counter (+ counter 1)))))
            (write-source "helper.ss"
              `((export helper)
                (import ,(path-expand "counter.ss" directory))
                (def (helper)
                  (set! counter 5)
                  (if (= counter 5) ,(path-expand "right.ss" directory) "none"))))
            (check (run ["-deps" (path-expand "user.ss" directory)]) => graph-of-user)
            (check (file-exists? unused) => #f)
            (check (file-exists? (path-expand "owner.ssi" directory)) => #f))))
      ;; Query the same path again after changing its imports in this process.
      (def (select file)
        (write-source "selector.ss"
          `((export select-source)
            (defsyntax (select-source stx)
              (datum->syntax (stx-car stx) '(import ,(path-expand file directory)))))))
      (def (selected? id)
        (and (memq (make-symbol prefix "/" id)
                   (ModuleDependencies-imports
                    (module-build-dependencies (path-expand "owner.ss" directory)))) #t))
      (select "left.ss")
      (write-source "owner.ss"
        `((import ,(path-expand "selector.ss" directory)) (select-source)))
      (check (selected? "left") => #t)
      (select "right.ss")
      (check (selected? "right") => #t)
      (check (selected? "left") => #f)
      (write-source "added.ss" '((export added) (def added 1)))
      (write-source "owner.ss" `((import ,(path-expand "added.ss" directory))))
      (let (info (parameterize ((current-directory directory))
                   (module-build-dependencies (path-expand "owner.ss" directory))))
        (check (and (memq (make-symbol prefix "/added") (ModuleDependencies-imports info)) #t) => #t))
      (check-exception
        (datum->module-dependencies '(module-dependencies 1 owner (provider)))
        error?)
      (check-exception
        (datum->module-dependencies '(module-dependencies 2 owner (bad 17) ()))
        error?)
      (check-exception
        (datum->module-dependencies '(module-dependencies 2 owner (provider) ("part.h" 17)))
        error?)
      directory)))

;; Import the compiled module in a fresh interpreter with the build's load path.
(def (compiled-answer libdir module)
  (let (process
        (open-process
         [path: (path-expand "~~bin/gxi")
          arguments: ["-e" (object->string `(add-load-path! ,libdir))
                      "-e" (object->string `(import ,module))
                      "-e" "(write answer)"]
          stderr-redirection: #f]))
    (try
     (let (result (read process))
       (check (process-status process) => 0)
       result)
     (finally (close-port process)))))

;; The macro reports the file, so the build doesn't need extra-inputs:. A nested module has files too.
(def (test-macro-input)
  (call-with-temporary-directory "gerbil-make-macro-input-"
    (lambda (directory)
      (def prefix (path-strip-directory directory))
      (def libdir (path-expand "lib" directory))
      (def owner (path-expand "owner.ss" directory))
      (def inner (path-expand "inner.txt" directory))
      (def outer (path-expand "outer.txt" directory))
      (def interface (path-expand (string-append prefix "/owner.ssi") libdir))
      (def saved-load-path (load-path))
      (def (build isolated? (workers 0))
        (make ["reader" "owner"] srcdir: directory libdir: libdir bindir: (path-expand "bin" directory)
              dependency-processes: isolated? parallelize: workers)
        (compiled-answer libdir (make-symbol ":" prefix "/owner")))
      ;; an edit has to be later than the build, also where the times of files are in whole seconds
      (def (edit file text)
        (thread-sleep! 1.1)
        (write-file-string file text))
      (def (interface-time)
        (time->seconds (file-info-last-modification-time (file-info interface))))
      (try
       (call-with-output-file (path-expand "gerbil.pkg" directory)
         (cut write [package: (make-symbol prefix)] <>))
       (write-file-string inner "1")
       (write-file-string outer "10")
       (write-file-string (path-expand "reader.ss" directory) #<<END
(import (for-syntax :gerbil/expander))
(export def-from-file)
(defsyntax (def-from-file stx)
  (syntax-case stx ()
    ((_ name file)
     (let (path (core-resolve-path (syntax->datum #'file) (stx-source stx)))
       (core-add-input-file! path)
       (with-syntax ((value (call-with-input-file path read)))
         #'(def name value))))))
END
       )
       (write-file-string owner #<<END
(import ./reader)
(export answer)
(module Inner (import ./reader) (export one) (def-from-file one "inner.txt"))
(import Inner)
(def-from-file ten "outer.txt")
(def answer (+ one ten))
END
       )
       (check (build #f) => 11)
       (check (map path-normalize (ModuleDependencies-files (module-build-dependencies owner)))
              => (map path-normalize [inner outer]))
       (let (before (interface-time))
         (check (build #f) => 11)
         (check (build #t) => 11)
         (check (interface-time) => before))
       ;; this process has the module in memory, and reads it again
       (edit outer "20")
       (check (build #f) => 21)
       (edit inner "2")
       (check (build #f) => 22)
       ;; a process that only looks for dependencies finds them too, but can't refresh what this one has in memory
       (edit outer "30")
       (check-exception (build #t)
         (lambda (e)
           (and (error? e)
                (equal? (Error-message e) "Module source changed since expansion. Restart make in a fresh process."))))
       (check (build #t 2) => 32)
       ;; one that is gone isn't taken from memory
       (delete-file inner)
       (check-exception (build #f) no-such-file-or-directory-exception?)
       (finally (set-load-path! saved-load-path)))
      directory)))

(def (test-changed-include)
  (call-with-temporary-directory
    "gerbil-make-include-"
    (lambda (directory)
      (def libdir (path-expand "lib" directory))
      (def prefix (path-strip-directory directory))
      (def interfaces
        (map (lambda (name) (path-expand (string-append prefix "/" name ".ssi") libdir))
          '("owner" "left" "west")))
      (def owner (path-expand "owner.ss" directory))
      (def edges (path-expand "edges.inc" directory))
      (def saved-load-path (load-path))
      (def (changed-input? exn)
        (and (error? exn)
             (equal? (Error-message exn) "Declared input changed since dependency discovery")
             (equal? (map path-normalize (Error-irritants exn)) (map path-normalize [owner edges]))))
      (def (build isolated? (workers 2) (processes? #t) (foreground? #f))
        (with-output-to-string
          (lambda ()
            (make `((gxc: "owner" (extra-inputs: ("edges.inc") foreground: ,foreground?))
                    "left" "west")
              srcdir: directory libdir: libdir bindir: (path-expand "bin" directory)
              parallelize: workers processes: processes? dependency-processes: isolated?))))
      (try
       (call-with-output-file (path-expand "gerbil.pkg" directory)
         (cut write [package: (make-symbol prefix)] <>))
       (write-file-string (path-expand "left.ss" directory) "(export value) (def value 11)")
       (write-file-string (path-expand "west.ss" directory) "(export value) (def value 22)")
       (write-file-string owner "(include \"edges.inc\") (export answer) (def answer value)")
       (write-file-string edges "(import ./left)")
       (build #f 0)
       (check (compiled-answer libdir (make-symbol ":" prefix "/owner")) => 11)
       (check (build #f) => "")
       (for-each delete-file interfaces)
       (write-file-string edges "(import ./west)")
       (check-exception (build #f) changed-input?)
       (check-exception (build #f) changed-input?)
       (check (filter file-exists? interfaces) => [])
       ;; A fresh discovery worker cannot refresh the parent's compiler.
       (check-exception (build #t 0) changed-input?)
       (check-exception (build #t 2 #f) changed-input?)
       (check-exception (build #t 2 #t #t) changed-input?)
       (check (file-exists? (car interfaces)) => #f)
       (build #t)
       (check (compiled-answer libdir (make-symbol ":" prefix "/owner")) => 22)
       (check (andmap file-exists? interfaces) => #t)
       (finally (set-load-path! saved-load-path)))
      directory)))

;; Discovery runs in a child, but serial compilation uses the same parent
;; expander across builds. The primary source is an input even without includes.
(def (test-module-link-options)
  (call-with-temporary-directory "gerbil-make-ldd-"
    (lambda (directory)
      (def libdir (path-expand "lib" directory))
      (def prefix (path-strip-directory directory))
      (def ldd (path-expand (string-append "static/" prefix "__linked.ldd") libdir))
      (def source (path-expand "linked.ss" directory))
      (def saved-load-path (load-path))
      (def (build spec)
        (make [spec] srcdir: directory libdir: libdir
              bindir: (path-expand "bin" directory) parallelize: 0))
      (try
       (call-with-output-file (path-expand "gerbil.pkg" directory)
         (cut write [package: (make-symbol prefix)] <>))
       (write-file-string source "(export answer) (def answer 1)")
       (build [gxc: "linked" "-ld-options" (string-append "-L" directory " -lm")])
       (check (call-with-input-file ldd read) => [(string-append "-L" directory) "-lm"])
       ;; a rebuild replaces a link and leaves its target unchanged
       (def stored (path-expand "stored.ldd" directory))
       (rename-file ldd stored)
       (create-symbolic-link stored ldd)
       (thread-sleep! 1.1) ; build timestamps can have one-second resolution
       ;; the C flags follow the linker arguments, for whole-program builds
       (write-file-string source "(export answer) (def answer 3)")
       (build [gxc: "linked" "-cc-options" "-DLINKED_FLAG=1"])
       (check (call-with-input-file ldd (lambda (port) (let* ((libs (read port)) (cc (read port))) [libs cc])))
              => [[] "-DLINKED_FLAG=1"])
       (check (call-with-input-file stored read) => [(string-append "-L" directory) "-lm"])
       (thread-sleep! 1.1)
       (write-file-string source "(export answer) (def answer 2)")
       (build "linked")
       (check (file-exists? ldd) => #f)
       (finally (set-load-path! saved-load-path))))))

(def (test-changed-source)
  (call-with-temporary-directory "gerbil-make-source-"
    (lambda (directory)
      (def libdir (path-expand "lib" directory))
      (def prefix (path-strip-directory directory))
      (def owner (path-expand "owner.ss" directory))
      (def left (path-expand "left.ss" directory))
      (def module (make-symbol ":" prefix "/owner"))
      (def saved-load-path (load-path))
      (def (write-owner provider)
        (write-file-string owner
          (string-append "(import ./" provider ") (export answer) (def answer (value))")))
      (def (stale-source? file)
        (lambda (e)
          (and (error? e)
               (equal? (Error-message e) "Module source changed since expansion. Restart make in a fresh process.")
               (equal? (map path-normalize (Error-irritants e)) [(path-normalize file)]))))
      (def (build (isolated? #t))
        (make ["owner" "left" "west"] srcdir: directory libdir: libdir
              bindir: (path-expand "bin" directory) parallelize: 0 dependency-processes: isolated?))
      (try
       (call-with-output-file (path-expand "gerbil.pkg" directory)
         (cut write [package: (make-symbol prefix)] <>))
       (write-file-string left "(export value) (defrule (value) 11)")
       (write-file-string (path-expand "west.ss" directory) "(export value) (defrule (value) 22)")
       (write-owner "left")
       (build)
       (check (compiled-answer libdir module) => 11)
       (thread-sleep! 1.1) ; build timestamps can have one-second resolution
       (write-owner "left")
       (check (string-contains (with-output-to-string build) "... compile owner") ? fixnum?)
       (check (compiled-answer libdir module) => 11)
       (thread-sleep! 1.1)
       ;; Only the provider changes. A separate compiler rebuilds it while both
       ;; make calls use the same coordinator to compile the unchanged consumer.
       (write-file-string left "(export value) (defrule (value) 33)")
       (let (gxc (open-process [path: (path-expand "~~bin/gxc") arguments: ["-O" "-d" libdir left]
                                stdout-redirection: #f stderr-redirection: #f]))
         (try (check (process-status gxc) => 0) (finally (close-port gxc))))
       (check-exception (build) (stale-source? left))
       (check (compiled-answer libdir module) => 11)
       (build #f)
       (check (compiled-answer libdir module) => 33)
       (thread-sleep! 1.1)
       (write-owner "west")
       (check-exception (build) (stale-source? owner))
       ;; In-process discovery can select a fresh expansion for the changed source.
       (build #f)
       (check (compiled-answer libdir module) => 22)
       (finally (set-load-path! saved-load-path))))))

(def (test-incremental-make (cores : :fixnum) (dependency-processes #f))
  => :void
  (call-with-temporary-directory
   "gerbil-make-test-"
   (lambda (directory)
     (def srcdir (path-expand "src" directory))
     (def libdir (path-expand "lib" directory))
     (def prefix (path-strip-directory directory))
     (def saved-load-path (load-path))
     ;; Reverse dependency order ensures scheduling, not the buildspec, orders builds.
     (def modules '("leaf" "middle" "upstream" "unrelated"))
     (def upstream '(prelude: :gerbil/core
                     (import :gerbil/core)
                     (export value (import: :gerbil/core))
                     (def value 1)))
     (def (write-source name forms)
       (call-with-output-file (path-expand name srcdir)
         (lambda (port)
           (for-each (lambda (form) (write form port) (newline port)) forms))))
     (def (build)
       (with-output-to-string
         (lambda ()
           (make modules srcdir: srcdir libdir: libdir
                 bindir: (path-expand "bin" directory)
                 parallelize: cores optimize: #f
                 dependency-processes: dependency-processes))))
     (def (timestamps)
       (map (lambda (name)
              (map (lambda (path)
                     (time->seconds
                      (file-info-last-modification-time (file-info path))))
                   (list (path-expand (string-append prefix "/" name ".ssi") libdir)
                         (path-expand (string-append prefix "/" name ".ssxi") libdir)
                         (path-expand (string-append "static/" prefix "__" name ".scm")
                                      libdir))))
            modules))
     (try
      (create-directory srcdir)
      (write-source "gerbil.pkg" `((package: ,(string->symbol prefix))))
      (write-source "upstream.ss" upstream)
      ;; The prelude is an implicit dependency, absent from explicit imports.
      (write-source "middle.ss"
                    `(prelude: ,(string->symbol (string-append ":" prefix "/upstream"))
                      (export nested)
                      (module nested (export result) (def result value))
                      (import nested)))
      (write-source "leaf.ss"
                    `((import (in: ,(string->symbol (string-append ":" prefix "/middle")) nested))
                      (export answer) (def answer result)))
      ;; Both dependency discovery and source compilation need the base prelude.
      (write-source "unrelated.ss"
                    '((export other lookup) (def other 2)
                      (def (lookup (table : HashTable) key) (table.ref key #f))))
      (build)
      (for-each
       (lambda (name prelude)
         (call-with-input-file
             (path-expand (string-append prefix "/" name ".ssi") libdir)
           (lambda (port)
             (check (read port) => prelude:)
             (check (read port) => prelude))))
       '("unrelated" "upstream") '(:gerbil/base :gerbil/core))
      ;; Warm dependency timestamp lookups before changing anything, in this process.
      (check (build) => "")
      (let (before (timestamps))
        ;; Rewrite identical source only to advance its mtime. Changing exports would
        ;; also exercise the expander's source cache, which is not under test here.
        (thread-sleep! 1.1)
        (write-source "upstream.ss" upstream)
        ;; Parallel builds also report the deferred native compilation jobs.
        (check (filter (cut string-prefix? "... compile " <>)
                       (string-split (build) #\newline))
               => '("... compile upstream" "... compile middle" "... compile leaf"))
        (let (after (timestamps))
          (for-each
           (lambda (old new)
             (for-each (lambda (a b) (check (> b a) => #t)) old new))
           (take before 3) (take after 3))
          (check (list-ref after 3) => (list-ref before 3))
          (check (build) => "")
          (check (timestamps) => after)))
      ;; A new compiler summary alone invalidates users of a nested module.
      (let (path (path-expand (string-append prefix "/middle.ssxi") libdir))
        (thread-sleep! 1.1)
        (write-file-string path (read-file-string path))
        (check (filter (cut string-prefix? "... compile " <>)
                       (string-split (build) #\newline))
               => '("... compile leaf"))
        (check (build) => ""))
      ;; Each half of a compiled interface is an independent build output.
      (for-each
       (lambda (ext)
         (let (before (timestamps))
           (thread-sleep! 1.1)
           (delete-file (path-expand (string-append prefix "/leaf" ext) libdir))
           (check (filter (cut string-prefix? "... compile " <>)
                          (string-split (build) #\newline))
                  => '("... compile leaf"))
           (let (after (timestamps))
             (for-each (lambda (a b) (check (> b a) => #t)) (car before) (car after))
             (check (cdr after) => (cdr before))
             (check (build) => ""))))
       '(".ssi" ".ssxi"))
      (finally
       (set-load-path! saved-load-path)))
     directory))
  (void))

(def (test-process-phased-diamond (dependency-processes #f))
  => :void
  (call-with-temporary-directory
   "gerbil-make-phases-"
   (lambda (directory)
     (def srcdir (path-expand "src" directory))
     (def libdir (path-expand "lib" directory))
     (def prefix (path-strip-directory directory))
     (def saved-load-path (load-path))
     (def (macro-source value)
       `((export number base-node make-cell)
         (defrule (number) ,value)
         ;; The inherited slot type remains private to this module.
         (defstruct hidden-cell ((value :- :fixnum)))
         (defstruct base-node ((cell :- hidden-cell)))
         (def (make-cell) (make-hidden-cell (number)))))
     (def (write-source name forms)
       (call-with-output-file (path-expand name srcdir)
         (lambda (port)
           (for-each (lambda (form) (write form port) (newline port)) forms))))
     (def (build)
       (with-output-to-string
         (lambda ()
           (make '("join" "left" "right" "macros" "extra")
                 srcdir: srcdir libdir: libdir
                 bindir: (path-expand "bin" directory) parallelize: 4
                 dependency-processes: dependency-processes))))
     (try
      (create-directory srcdir)
      (write-source "gerbil.pkg" `((package: ,(string->symbol prefix))))
      (write-source "extra.ss" '((export extra) (defrule (extra) 0)))
      (write-source "macros.ss" (macro-source 7))
      (write-source "left.ss"
                    '((import ./macros)
                      (export left-node make-left-node make-cell)
                      (defstruct (left-node base-node) ())))
      (write-source "right.ss" '((import ./macros) (export right) (def right (number))))
      (write-source "join.ss"
                    '((import ./left ./right) (export answer)
                      (def (cell-value (node : left-node)) node.cell.value)
                      (def answer (+ (cell-value (make-left-node (make-cell))) right))))
      (build)
      (check (compiled-answer libdir (make-symbol ":" prefix "/join")) => 14)
      (thread-sleep! 1.1)
      ;; Both dependent workers must see the rebuilt provider in a fresh process.
      (write-source "macros.ss" (macro-source 42))
      (write-source "extra.ss" '((export extra) (defrule (extra) 10)))
      (write-source "right.ss"
        '((import ./macros ./extra) (export right) (def right (+ (number) (extra)))))
      (build)
      (check (compiled-answer libdir (make-symbol ":" prefix "/join")) => 94)
      (check (build) => "")
      (finally (set-load-path! saved-load-path)))
     directory))
  (void))

;; A discovery failure must not start compilation or cache a broken expansion in
;; the coordinator. A repaired source is visible to the next graph worker.
(def (test-discovery-failure-retry)
  (call-with-temporary-directory
    "gerbil-make-discovery-"
    (lambda (directory)
      (def srcdir (path-expand "src" directory))
      (def libdir (path-expand "lib" directory))
      (def prefix (path-strip-directory directory))
      (def saved-load-path (load-path))
      (def diagnostics (open-output-string))
      (def (write-source name forms)
        (call-with-output-file (path-expand name srcdir)
          (lambda (port)
            (for-each (lambda (form) (write form port) (newline port))
              forms))))
      (def (build)
        (parameterize ((current-error-port diagnostics))
          (with-output-to-string
            (lambda ()
              (make '("leaf" "upstream")
                srcdir: srcdir libdir: libdir
                bindir: (path-expand "bin" directory)
                parallelize: 2 dependency-processes: #t)))))
      (try
       (create-directory srcdir)
       (write-source "gerbil.pkg" `((package: ,(make-symbol prefix))))
       (write-source "upstream.ss"
         '((import :std/ffi) (export value)
           (def-C-lambda (value) => int "___result = 7;")))
       (for-each
         (lambda (source)
           (write-source "leaf.ss"
             `((import (for-syntax ,source))
               (defsyntax (seven stx) (datum->syntax #'seven (value)))
               (export answer) (def answer (seven))))
           (check-exception (build)
             (lambda (exn)
               (and (error? exn)
                    (equal? (Error-message exn) "source compiler process failed"))))
           (check (string-contains (get-output-string diagnostics) "##c-lambda") ? number?)
           (check (file-exists? (path-expand (string-append prefix "/upstream.ssi") libdir)) => #f)
           (check (file-exists? (path-expand (string-append prefix "/leaf.ssi") libdir)) => #f))
         '(./upstream "upstream.ss"))
       (write-source "upstream.ss" '((export value) (def (value) 7)))
       (build)
       (check (file-exists? (path-expand (string-append prefix "/leaf.ssi") libdir)) => #t)
       (check (build) => "")
       (finally (close-port diagnostics) (set-load-path! saved-load-path)))
      directory)))

(def (test-process-failure-retry)
  => :void
  (call-with-temporary-directory
   "gerbil-make-retry-"
   (lambda (directory)
     (def srcdir (path-expand "src" directory))
     (def libdir (path-expand "lib" directory))
     (def prefix (path-strip-directory directory))
     (def saved-load-path (load-path))
     (def saved-gsc (getenv "GERBIL_GSC" #f))
     (def diagnostics (open-output-string))
     (def marker (path-expand (string-append ".make/pending/" prefix "/upstream.pending") libdir))
     (def (write-source name forms)
       (call-with-output-file (path-expand name srcdir)
         (lambda (port)
           (for-each (lambda (form) (write form port) (newline port)) forms))))
     (def (build)
       (parameterize ((current-error-port diagnostics))
         (with-output-to-string
           (lambda ()
             (make '("leaf" "upstream" "independent")
                   srcdir: srcdir libdir: libdir
                   bindir: (path-expand "bin" directory)
                   parallelize: 2)))))
     (try
      (create-directory srcdir)
      (write-source "gerbil.pkg" `((package: ,(string->symbol prefix))))
      ;; Expansion succeeds, but the compiler rejects the return contract.
      (write-source "upstream.ss"
                    '((export value) (def (value) => :fixnum "bad-return")))
      (write-source "leaf.ss"
                    '((import ./upstream) (export answer) (def (answer) (value))))
      (write-source "independent.ss" '((export other) (def other 2)))
      (check-exception (build)
                       (lambda (exn)
                         (and (error? exn)
                              (equal? (Error-message exn) "source compiler process failed"))))
      (check (file-exists? marker) => #t)
      (let (output (get-output-string diagnostics))
        (check (string-contains output "upstream.ss") ? number?)
        (check (string-contains output "return type") ? number?))
      ;; A fresh child sees the repair even though discovery cached the module.
      (write-source "upstream.ss" '((export value) (def (value) => :fixnum 7)))
      ;; Failing native compilation leaves the provider pending. Its dependent
      ;; must not publish any output until the repaired provider is usable.
      (setenv "GERBIL_GSC" "/bin/false")
      (check-exception (build)
                       (lambda (exn)
                         (syntax-error? (if (uncaught-exception? exn)
                                          (uncaught-exception-reason exn)
                                          exn))))
      (check (file-exists? marker) => #t)
      (check (file-exists? (path-expand (string-append prefix "/leaf.ssi") libdir)) => #f)
      (if saved-gsc (setenv "GERBIL_GSC" saved-gsc) (setenv "GERBIL_GSC"))
      (build)
      (check (file-exists? marker) => #f)
      (check (file-exists? (path-expand (string-append prefix "/leaf.ssi") libdir)) => #t)
      (check (build) => "")
      (finally
       (if saved-gsc (setenv "GERBIL_GSC" saved-gsc) (setenv "GERBIL_GSC"))
       (close-port diagnostics)
       (set-load-path! saved-load-path)))
     directory))
  (void))

(def (test-process-cancellation (dependency-processes #f) (native? #f))
  => :void
  (call-with-temporary-directory
   "gerbil-make-cancel-"
   (lambda (directory)
     (def srcdir (path-expand "src" directory))
     (def wrapper (path-expand "worker" directory))
     (def pidfile (path-expand "blocked.pid" directory))
     (def diagnostics (open-output-string))
     (def saved-load-path (load-path))
     (def saved-gxc (getenv "GERBIL_GXC" #f))
     (def saved-gsc (getenv "GERBIL_GSC" #f))
     (def saved-state (getenv "GERBIL_MAKE_TEST_STATE" #f))
     (try
      (create-directory srcdir)
      (for-each
       (lambda (entry)
         (call-with-output-file (path-expand (car entry) srcdir)
           (cut display (cdr entry) <>)))
       [["gerbil.pkg" . "(package: make-cancel-test)\n"]
        ["failure.ss" . "(export value) (def value 1)\n"]
        ["blocked.ss" . "(export other) (def other 2)\n"]
        ["dependent.ss" . "(import ./failure ./blocked) (def result value)\n"]])
      ;; Both children are running before failure. The blocked child ignores TERM
      ;; so cancellation must also exercise its bounded KILL/reap fallback.
      (with-output-to-file [path: wrapper permissions: #o755]
        (lambda ()
          (display "#!/bin/sh\n")
          (when native?
            (display "case \"$*\" in *blocked.ss*) exec ")
            (write (path-expand "~~bin/gxc"))
            (display " \"$@\";; esac\n"))
          (display "case \"$*\" in\n*failure.ss*)\n  while [ ! -f \"$GERBIL_MAKE_TEST_STATE/blocked.pid\" ]; do sleep 0.01; done\n  awk 'BEGIN { for (i=0; i<32768; i++) print \"worker output exceeds pipe capacity\" }'\n  echo 'final worker diagnostic' >&2\n  exit 17;;\n*)\n  trap '' TERM\n  echo $$ > \"$GERBIL_MAKE_TEST_STATE/blocked.pid\"\n  exec sleep 60;;\nesac\n")))
      (setenv "GERBIL_GXC" wrapper)
      (when native? (setenv "GERBIL_GSC" wrapper))
      (setenv "GERBIL_MAKE_TEST_STATE" directory)
      (parameterize ((current-error-port diagnostics))
        (check-exception
         (with-output-to-string
           (lambda ()
             (make '("dependent" "failure" "blocked")
                   srcdir: srcdir libdir: (path-expand "lib" directory)
                   bindir: (path-expand "bin" directory) parallelize: 2
                   memory: #f dependency-processes: dependency-processes)))
         (lambda (exn)
           (and (error? exn)
                (equal? (Error-message exn) "source compiler process failed")))))
      (let (output (get-output-string diagnostics))
        (check (> (string-length output) 1048576) => #t)
        (check (string-contains output "final worker diagnostic") ? number?))
      (check (file-exists? pidfile) => #t)
      ;; Waiting for the child's 60-second sleep to finish would also reap it.
      (check (< (- (time->seconds (current-time))
                   (time->seconds (file-last-modification-time pidfile)))
                45)
             => #t)
      (let (process (open-process
                     [path: "/bin/sh"
                      arguments: ["-c" "kill -0 \"$1\" 2>/dev/null" "worker-probe"
                                  (call-with-input-file pidfile read-line)]]))
        (try
         (check (zero? (process-status process)) => #f)
         (finally (close-port process))))
      (finally
       (if saved-gxc (setenv "GERBIL_GXC" saved-gxc) (setenv "GERBIL_GXC"))
       (if saved-gsc (setenv "GERBIL_GSC" saved-gsc) (setenv "GERBIL_GSC"))
       (if saved-state (setenv "GERBIL_MAKE_TEST_STATE" saved-state) (setenv "GERBIL_MAKE_TEST_STATE"))
       (set-load-path! saved-load-path)
       (close-port diagnostics)))
     directory))
  (void))

(def (test-process-build-options)
  => :void
  (call-with-temporary-directory
   "gerbil-make-options-"
   (lambda (directory)
     (def srcdir (path-expand "src" directory))
     (def libdir (path-expand "lib" directory))
     (def prefix (path-strip-directory directory))
     (def saved-load-path (load-path))
     (def saved-gxc (getenv "GERBIL_GXC" #f))
     (def (write-text name text)
       (call-with-output-file (path-expand name srcdir) (cut display text <>)))
     (try
      (create-directory srcdir)
      (write-text "gerbil.pkg" (string-append "(package: " prefix ")\n"))
      (write-text "payload.txt" "copied input\n")
      (write-text "module.ss"
                  "(export value)\n(begin-foreign (c-declare \"#ifndef MAKE_TEST_OPTION\\n#error missing native option\\n#endif\\n\"))\n(def value 7)\n")
      ;; foreground: must bypass the child executable, and the trailing native
      ;; options must survive normalization of the preceding copy specification.
      (setenv "GERBIL_GXC" "/bin/false")
      (with-output-to-string
        (lambda ()
          (make '((copy: "payload.txt")
                  (gxc: "module" (foreground: #t) "-cc-options" "-DMAKE_TEST_OPTION"))
                srcdir: srcdir libdir: libdir
                bindir: (path-expand "bin" directory) parallelize: 2)))
      (check (call-with-input-file
              (path-expand (string-append prefix "/payload.txt") libdir) read-line)
             => "copied input")
      (check (file-exists? (path-expand (string-append prefix "/module.ssi") libdir)) => #t)
      (check (file-exists? (path-expand (string-append prefix "/module~0.o1") libdir)) => #t)
      (finally
       (if saved-gxc (setenv "GERBIL_GXC" saved-gxc) (setenv "GERBIL_GXC"))
       (set-load-path! saved-load-path)))
     directory))
  (void))

(def (test-process-scheduler)
  => :void
  (call-with-temporary-directory
   "gerbil-make-sched-"
   (lambda (directory)
     (def srcdir (path-expand "src" directory))
     (def libdir (path-expand "lib" directory))
     (def bindir (path-expand "bin" directory))
     (def state (path-expand "state" directory))
     (def gxc-wrap (path-expand "gxc-wrap" directory))
     (def gsc-wrap (path-expand "gsc-wrap" directory))
     (def prefix (path-strip-directory directory))
     (def saved-load-path (load-path))
     (def saved-gxc (getenv "GERBIL_GXC" #f))
     (def saved-gsc (getenv "GERBIL_GSC" #f))
     (def saved-state (getenv "GERBIL_MAKE_SCHED_STATE" #f))
     (def real-gxc (or saved-gxc (path-expand "~~bin/gxc")))
     (def real-gsc (or saved-gsc (path-expand "~~bin/gsc")))
     (def (write-source name forms)
       (call-with-output-file (path-expand name srcdir)
         (lambda (port)
           (for-each (lambda (form) (write form port) (newline port)) forms))))
     (def (list-index pred lst)
       (let loop ((rest lst) (i 0))
         (cond
          ((null? rest) #f)
          ((pred (car rest)) i)
          (else (loop (cdr rest) (fx1+ i))))))
     (def (write-wrapper path target check-parallel?)
       (with-output-to-file [path: path permissions: #o755]
         (lambda ()
           (display "#!/bin/sh\n")
           (display "touch \"$GERBIL_MAKE_SCHED_STATE/active.$$\"\n")
           (display "count=$(ls \"$GERBIL_MAKE_SCHED_STATE\"/active.* 2>/dev/null | wc -l | tr -d ' ')\n")
           (display "echo \"$count\" >> \"$GERBIL_MAKE_SCHED_STATE/counts.log\"\n")
           (when check-parallel?
             (display "case \"$*\" in *root*.scm*)\n")
             (display "  touch \"$GERBIL_MAKE_SCHED_STATE/root-native.$$\"\n")
             (display "  i=0\n")
             (display "  while [ \"$i\" -lt 100 ]; do\n")
             (display "    n=$(ls \"$GERBIL_MAKE_SCHED_STATE\"/root-native.* 2>/dev/null | wc -l | tr -d ' ')\n")
             (display "    if [ \"$n\" -ge 2 ]; then\n")
             (display "      echo parallel > \"$GERBIL_MAKE_SCHED_STATE/root-native-parallel\"\n")
             (display "      break\n")
             (display "    fi\n")
             (display "    sleep 0.05\n")
             (display "    i=$((i + 1))\n")
             (display "  done;;\n")
             (display "esac\n"))
           (write target)
           (display " \"$@\"\n")
           (display "rc=$?\n")
           (display "rm -f \"$GERBIL_MAKE_SCHED_STATE/active.$$\" \"$GERBIL_MAKE_SCHED_STATE/root-native.$$\"\n")
           (display "exit $rc\n"))))
     (try
      (create-directory srcdir)
      (create-directory state)
      (write-source "gerbil.pkg" `((package: ,(string->symbol prefix))))
      ;; root emits multiple native units (~0, ~1, ~0~types, loader).
      (write-source "root.ss"
        '((export root-val root-box make-root-box root-box-v make-root)
          (defrule (root-val) 10)
          (defstruct root-box ((v :- :fixnum)))
          (def (make-root) => root-box (make-root-box (root-val)))))
      (write-source "mid.ss"
        '((import ./root)
          (export mid-val)
          (def (mid-val) => :integer (+ (root-box-v (make-root)) (root-val)))))
      (write-source "top.ss"
        '((import ./mid)
          (export answer)
          (def answer (+ (mid-val) 22))))
      (write-source "leaf1.ss" '((export a) (def a 1)))
      (write-source "leaf2.ss" '((export b) (def b 2)))
      ;; 1. Critical-path ordering: leaves appear first in buildspec, yet root
      ;; and mid must compile ahead of independent leaves when serialized.
      (let* ((output
              (with-output-to-string
                (lambda ()
                  (make '("leaf1" "leaf2" "top" "mid" "root")
                        srcdir: srcdir libdir: libdir bindir: bindir
                        parallelize: 1))))
             (compiled (filter (cut string-prefix? "... compile " <>)
                               (string-split output #\newline)))
             (i-root (list-index (cut equal? <> "... compile root") compiled))
             (i-mid  (list-index (cut equal? <> "... compile mid") compiled))
             (i-l1   (list-index (cut equal? <> "... compile leaf1") compiled))
             (i-l2   (list-index (cut equal? <> "... compile leaf2") compiled)))
        (check (< i-root i-mid) => #t)
        (check (< i-mid i-l1) => #t)
        (check (< i-mid i-l2) => #t)
        (check (compiled-answer libdir (make-symbol ":" prefix "/top")) => 42))
      ;; 2. Parallel provider native fan-out and strict N-slot concurrency bound.
      (delete-file-or-directory libdir #t)
      (write-wrapper gxc-wrap real-gxc #f)
      (write-wrapper gsc-wrap real-gsc #t)
      (setenv "GERBIL_GXC" gxc-wrap)
      (setenv "GERBIL_GSC" gsc-wrap)
      (setenv "GERBIL_MAKE_SCHED_STATE" state)
      (with-output-to-string
        (lambda ()
          (make '("top" "mid" "root")
                srcdir: srcdir libdir: libdir bindir: bindir
                parallelize: 2 memory: #f)))
      (check (file-exists? (path-expand "root-native-parallel" state)) => #t)
      (with-output-to-string
        (lambda ()
          (make '("leaf1" "leaf2" "top" "mid" "root")
                srcdir: srcdir libdir: libdir bindir: bindir
                parallelize: 2 force: #t)))
      (let* ((lines (call-with-input-file (path-expand "counts.log" state)
                      (lambda (p) (read-all p read-line))))
             (peak (foldl max 0 (filter-map string->number lines))))
        (check (> peak 0) => #t)
        (check (<= peak 2) => #t))
      (check (compiled-answer libdir (make-symbol ":" prefix "/top")) => 42)
      ;; 3. Two source jobs of 650 MB fit in 1.5 GB; a job that never fits runs alone.
      (let (peak-within
            (lambda (memory)
              (delete-file (path-expand "counts.log" state))
              (with-output-to-string
                (lambda ()
                  (make '("leaf1" "leaf2")
                        srcdir: srcdir libdir: libdir bindir: bindir
                        parallelize: 2 memory: memory force: #t)))
              (foldl max 0
                     (filter-map string->number
                       (call-with-input-file (path-expand "counts.log" state)
                         (lambda (p) (read-all p read-line)))))))
        (check (peak-within (* 1500 1024 1024)) => 2)
        (check (peak-within 1) => 1))
      ;; 4. Leaf native failure preserves the pending marker and recovers on retry.
      (let ((leaf-marker (path-expand (string-append ".make/pending/" prefix "/leaf1.pending") libdir))
            (diagnostics (open-output-string)))
        (try
         (if saved-gxc (setenv "GERBIL_GXC" saved-gxc) (setenv "GERBIL_GXC"))
         (setenv "GERBIL_GSC" "/bin/false")
         (delete-file (path-expand (string-append prefix "/leaf1.ssi") libdir))
         (parameterize ((current-error-port diagnostics))
           (check-exception
            (with-output-to-string
              (lambda ()
                (make '("leaf1" "leaf2")
                      srcdir: srcdir libdir: libdir bindir: bindir
                      parallelize: 2)))
            (lambda (exn)
              (syntax-error? (if (uncaught-exception? exn)
                               (uncaught-exception-reason exn)
                               exn)))))
         (check (file-exists? leaf-marker) => #t)
         (if saved-gsc (setenv "GERBIL_GSC" saved-gsc) (setenv "GERBIL_GSC"))
         (with-output-to-string
           (lambda ()
             (make '("leaf1" "leaf2")
                   srcdir: srcdir libdir: libdir bindir: bindir
                   parallelize: 2)))
         (check (file-exists? leaf-marker) => #f)
         (check (with-output-to-string
                  (lambda ()
                    (make '("leaf1" "leaf2")
                          srcdir: srcdir libdir: libdir bindir: bindir
                          parallelize: 2)))
                => "")
         (finally (close-port diagnostics))))
      (finally
       (if saved-gxc (setenv "GERBIL_GXC" saved-gxc) (setenv "GERBIL_GXC"))
       (if saved-gsc (setenv "GERBIL_GSC" saved-gsc) (setenv "GERBIL_GSC"))
       (if saved-state (setenv "GERBIL_MAKE_SCHED_STATE" saved-state) (setenv "GERBIL_MAKE_SCHED_STATE"))
       (set-load-path! saved-load-path)))
     directory))
  (void))

(def make-test
  (test-suite "test :std/make"
    (test-case "defbuild-script needs no source import from its caller"
      (defbuild-script '("tally"))
      (check (with-output-to-string (cut main "spec")) => "(\"tally\")\n"))
    (test-case "native compilation honors an explicit concurrency limit"
      (def (peak-jobs cores)
        (let ((active 0) (peak 0))
          (for-each
           (lambda (i)
             (add-compile-job!
              (lambda ()
                (set! active (1+ active))
                (set! peak (max peak active))
                (thread-sleep! 0.05)
                (set! active (1- active)))
              i))
           (iota 8))
          (execute-pending-compile-jobs! cores)
          (check active => 0)
          peak))
      (check (peak-jobs 8) => 8)
      (check (peak-jobs 1) => 1))
    (test-case "native jobs can enqueue another batch"
      (let (finished? #f)
        (add-compile-job! (lambda () (add-compile-job! (lambda () (set! finished? #t)))))
        (execute-pending-compile-jobs! 1)
        (check finished? => #t)))
    (test-case "native failure waits for every started job"
      (let (finished? #f)
        (add-compile-job! (lambda () (error "expected native job failure")) 'expected-failure)
        (add-compile-job! (lambda () (thread-sleep! 0.1) (set! finished? #t)) 'slow-job)
        (check-exception (execute-pending-compile-jobs!)
                         (lambda (exn)
                           (and (error? exn)
                                (equal? (Error-message exn) "expected native job failure"))))
        (check finished? => #t)))
    (test-case "clean runs without a shell locking utility"
      (call-with-temporary-directory "gerbil-make-no-locker-"
        (lambda (directory)
          (let (child (open-process
                       [path: (path-expand "~~bin/gxi") stderr-redirection: #f
                        arguments: ["-e" "(import :std/make)"
                                    "-e" (object->string `(setenv "PATH" ,directory))
                                    "-e" (object->string `(make-clean '() srcdir: ,directory
                                                                      libdir: ,directory))]]))
            (unwind-protect (check (process-status child) => 0) (close-port child)))
          (check (file-exists? (path-expand ".make/lock" directory)) => #f))))
    (when (zero? (shell-command "command -v flock >/dev/null || command -v lockf >/dev/null"))
      (test-case "concurrent make and clean refuse a live build and recover after SIGKILL"
        (test-build-lock)))
    (test-case "incremental chain with in-process compilation"
      (test-incremental-make 0))
    (test-case "changed declared include stops compilation with a cached expansion"
      (test-changed-include))
    (test-case "serial compilation detects changed source after isolated discovery"
      (test-changed-source))
    (test-case "a module's -ld-options are recorded for executables that link it"
      (test-module-link-options))
    (test-case "dependency graph includes unimported constituents and phases"
      (test-dependency-graph))
    (test-case "a file that a macro reads is an input of the module"
      (test-macro-input))
    (test-case "compiler dependency CLI supports batches and output files without compilation"
      (test-dependency-graph #t))
    (test-case "incremental chain with one worker"
      (test-incremental-make 1))
    (test-case "incremental chain with parallel workers"
      (test-incremental-make 4))
    (test-case "incremental chain with isolated dependency discovery"
      (test-incremental-make 4 #t))
    (test-case "incremental chain with per-module discovery workers"
      (test-incremental-make 4 'module))
    (test-case "incremental chain with package discovery batches"
      (test-incremental-make 4 'package))
    (test-case "phased diamond preserves private types and uses fresh source"
      (test-process-phased-diamond))
    (test-case "isolated discovery preserves phased dependency ordering"
      (test-process-phased-diamond #t))
    (test-case "source failure cancels a provider's native compiler"
      (test-process-cancellation #f #t))
    (test-case "discovery failure admits a repaired source on retry"
      (test-discovery-failure-retry))
    (test-case "source process failure releases dependents and permits retry"
      (test-process-failure-retry))
    (test-case "large worker diagnostics and cooperative cancellation"
      (test-process-cancellation))
    (test-case "dependency worker failure cancels and reaps discovery processes"
      (test-process-cancellation 'module))
    (test-case "copied inputs preserve foreground and native compiler options"
      (test-process-build-options))
    (test-case "scheduler prioritizes critical path, fans out provider native jobs, and bounds concurrency"
      (test-process-scheduler))))
