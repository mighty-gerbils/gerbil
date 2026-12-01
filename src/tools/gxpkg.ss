;;; -*- Gerbil -*-
;;; © vyzo
;;; The Gerbil Package Manager
;;;
;;; Usage:
;;;   gxpkg action arg ....
;;; Actions:
;;;   install pkg[@tag] ...
;;;   update pkg[@tag] ...
;;;   uninstall pkg ...
;;;   link pkg src
;;;   unlink pkg ...
;;;   build pkg ...
;;;   clean pkg ...
;;;   list
;;;   retag
;;;   search kw ...
;;; Packages:
;;;   git.cons.io/user/package   -- cons.io gitea based packages
;;;   github.com/user/package    -- github based packages
;;;   gitlab.com/user/package    -- gitlab based packages
;;;   bitbucket.org/user/package -- bitbucket based packages
;;;   all                        -- action applies to all packages where sensible to do so
;;; TODO: add private repos support

(import :std/cli/getopt
        :std/format
        :std/hash/misc
        :std/iter
        :std/misc/process
        (only-in :gerbil/expander current-expander-context make-top-context eval-syntax)
        :std/string/misc
        :std/text/pregexp
        :std/text/template
        ./env)
(export main
        ;; script api
        pkg-root-dir
        pkg-install pkg-uninstall pkg-update
        pkg-link pkg-unlink
        with-pkg-build-env pkg-build pkg-clean
        pkg-list
        pkg-retag
        pkg-plist pkg-dependents pkg-dependents*)

;; TODO: have a generic version command, and a DSL to describe the API
;; with all of both CLI, REPL, JSON-RPC and Gerbil actor variants.

(def (main . args)
  (def force-flag
    (flag 'force "-f" "--force"
      help: "force the action"))
  (def version-cmd
    (command 'version help: "print version"))
  (def install-cmd
    (command 'install help: "install one or more packages"
      global-env-flag
      (rest-arguments 'pkg help: "package to install; use @tag to checkout a specific tag")))
  (def uninstall-cmd
    (command 'uninstall help: "uninstall one or more packages"
      global-env-flag force-flag
      (rest-arguments 'pkg help: "package to uninstall")))
  (def update-cmd
    (command 'update help: "update one or more packages"
      global-env-flag
      (rest-arguments 'pkg help: "package to update; use @tag to checkout a specific tag; all for all packages")))
  (def link-cmd
    (command 'link help: "link a local development package"
      global-env-flag
      (argument 'pkg help: "package to link")
      (argument 'src help: "path to package source directory")))
  (def unlink-cmd
    (command 'unlink help: "unlink one or more local development packages"
      global-env-flag force-flag
      (rest-arguments 'pkg help: "package to unlink")))
  (def build-cmd
    (command 'build help: "rebuild one or more packages and their dependents"
      global-env-flag
      (flag 'build-dependencies "-d" "--dependencies" help: "build package dependencies")
      (flag 'build-dependents "-r" "--dependents" ;; "--reverse-dependencies" "--rebuild-dependents"
            help: "rebuild installed package dependents")
      (flag 'build-release "-R" "--release" help: "build released (static) executables")
      (flag 'build-optimized "-O" "--optimized" help: "build full program optimized executables")
      (flag 'build-debug "--debug" help: "build with debug symbols")
      (rest-arguments 'pkg help: "package to build; all for all packages, omit to build in current directory")))
  (def clean-cmd
    (command 'clean help: "clean compilation artefacts from one or more packages"
      global-env-flag
      (rest-arguments 'pkg help: "package to clean; all for all packages, omit to clean in current directory")))
  (def new-cmd
    (command 'new help: "create a new package template in the current directory"
      (option 'package "-p" "--package"
        help: "the package prefix for your project; defaults to the current username")
      (option 'name "-n" "--name"
        help: "the package name; defaults to the current directory name")
      (option 'link "-l" "--link"
        help: "link this package with a public package name; for example: git.cons.io/your-user/your-package")))
  (def deps-cmd
    (command 'deps help: "manage dependencies for the current project"
      (flag 'add "-a" "--add"
        help: "add dependencies")
      (flag 'install "-i" "--install"
        help: "install dependencies")
      (flag 'update "-u" "--update"
        help: "update dependencies")
      (flag 'remove "-r" "--remove"
        help: "remove dependencies")
      (rest-arguments 'deps
        help: "the list of dependencies to add, update or remove; empty for all; if no flags are specified it displays current deps")))
  (def list-cmd
    (command 'list
      global-env-flag
      help: "list installed packages"))
  (def retag-cmd
    (command 'retag
      global-env-flag
      help: "retag installed packages"))
  (def search-cmd
    (command 'search help: "search the package directory"
      global-env-flag
      (option 'directory "-d" "--directory"
        help: "A specific directory to use; by default the mighty-gerbils directory and all user configured directories are searched")
      (flag 'as-list "--list"
        help: "Print the results as a list, do not format it")
      (rest-arguments 'keywords help: "keywords to search for, as a boolean and")))

  (def dir-cmd
    (command 'dir help: "manage the directory list"
      global-env-flag
      (flag 'add "-a" "--add"
        help: "add a directory to the list of searched directories")
      (flag 'remove "-r" "--remove"
        help: "remove a directory from the list")
      (rest-arguments 'directories
        help: "the directory to add or remove; the directory can be a fully qualified https url to the package-list or a git.cons.io, github.com or gitlab.com repo of the form git.cons.io/some-org/some-repo")))

  (def env-cmd
    (command 'env help: "execute a command within the local package context"
      (argument 'command help: "the command to execute")
      (rest-arguments 'command-args help: "the command arguments")))

  (call-with-getopt gxpkg-main args
    program: "gxpkg"
    help: "The Gerbil Package Manager"
    new-cmd
    build-cmd
    clean-cmd
    deps-cmd
    link-cmd
    unlink-cmd
    install-cmd
    uninstall-cmd
    update-cmd
    list-cmd
    retag-cmd
    search-cmd
    dir-cmd
    env-cmd
    version-cmd))

(def (gxpkg-main cmd opt)
  (let-hash opt
    (case cmd
      ((version)
       (displayln "gxpkg " (gerbil-version-string)))
      ((new)
       (pkg-new .?package .?name .?link))
      ((build)
       (build-pkgs .pkg .?build-dependencies .?build-dependents .?build-release
                   .?build-optimized .?build-debug .?global))
      ((clean)
       (clean-pkgs .pkg .?global))
      ((deps)
       (manage-deps .deps .?add .?install .?update .?remove .?global))
      ((link)
       (link-pkg .pkg .src .?global))
      ((unlink)
       (unlink-pkgs .pkg .?force .?global))
      ((install)
       (install-pkgs .pkg .?global))
      ((uninstall)
       (uninstall-pkgs .pkg .?force .?global))
      ((update)
       (update-pkgs .pkg .?global))
      ((list)
       (list-pkgs .?global))
      ((retag)
       (retag-pkgs .?global))
      ((search)
       (search-pkgs .keywords .?directory .?as-list))
      ((dir)
       (manage-dirs .directories .?add .?remove .?global))
      ((env)
       (env-exec .command .command-args .?global)))))

;;; commands
(def (env-exec command args global?)
  (unless global?
    (setup-local-pkg-env! #t))
  (setup-local-path!)
  (invoke command args
          stdin-redirection: #f
          stdout-redirection: #f
          stderr-redirection: #f))

(defrules fold-pkgs ()
  ((_ pkgs action action-arg ...)
   (let lp ((rest pkgs) (result #f))
     (match rest
       ([pkg . rest]
        (if (action pkg action-arg ...)
          (lp rest #t)
          (lp rest result)))
       (else
        result)))))

(defrules fold-pkgs-retag ()
  ((_ pkgs action action-arg ...)
   (when (fold-pkgs pkgs action action-arg ...)
     (pkg-retag))))

(def (install-pkgs pkgs global?)
  (unless global?
    (setup-local-pkg-env! #t))
  (fold-pkgs-retag pkgs pkg-install))

(def (uninstall-pkgs pkgs force? global?)
  (unless global?
    (setup-local-pkg-env! #t))
  (fold-pkgs-retag pkgs pkg-uninstall force?))

;; parameter for hash-table from pkg to status:
;; #f (untouched), 'installing-dependencies, 'dependencies-installed, 'building, 'built
;; TODO: add some lock to the pkg-build-env to allow for parallel building.
;; TODO: add timestamp or hash-based status for build caching (see ASDF3.3?)
;; TODO: for hash-based status, let users explicitly declare their dependencies;
;; TODO: in absence of explicit declaration, intercept all relevant system calls (open, fstat, etc.),
;; and make sure they return the same (like vestasys)? or in presence of explicit declaration, enforce them (like bazel)?
;; TODO: add completions for each stage for the build???
(def pkg-build-env (make-parameter #f))
(def (pkg-build-env-status pkg)
  (hash-get (pkg-build-env) pkg))
(def (pkg-build-env-status-set! pkg val) ;; TODO: with-lock
  (hash-put! (pkg-build-env) pkg val))
(def (call-with-pkg-build-env thunk)
  (if (pkg-build-env)
    (thunk)
    (parameterize ((pkg-build-env (make-hash-table))) (thunk))))
(defrule (with-pkg-build-env body ...) (call-with-pkg-build-env (lambda () body ...)))

(def (update-pkgs pkgs global?)
  (with-pkg-build-env
   (unless global?
     (setup-local-pkg-env! #t))
   (when (fold-pkgs pkgs pkg-update)
     ;; the package dependencies might have changed, so install them
     (for-each
       (lambda (pkg)
         (if (equal? pkg "all")
           (for-each pkg-install-deps (pkg-list))
           (pkg-install-deps pkg)))
       pkgs)
     ;; rebuild packages
     (for-each pkg-build pkgs)
     (pkg-retag))))

(def (link-pkg pkg src global?)
  (with-pkg-build-env
   (unless global?
     (setup-local-pkg-env! #t))
   (pkg-link pkg src)))

(def (unlink-pkgs pkgs force? global?)
  (with-pkg-build-env
   (unless global?
     (setup-local-pkg-env! #t))
   (for-each (cut pkg-unlink <> force?) pkgs)))

(def (build-pkgs pkgs dependencies? dependents? release? optimized? debug? global?)
  (with-pkg-build-env
   (unless global?
     (setup-local-pkg-env! #t))
   (when release?
     (setenv "GERBIL_BUILD_RELEASE" "t"))
   (when optimized?
     (setenv "GERBIL_BUILD_OPTIMIZED" "t"))
   (when debug?
     (setenv "GERBIL_BUILD_DEBUG" "t"))
   (if (null? pkgs)
     ;; do local build
     (pkg-build "." dependencies? dependents?)
     (for-each pkg-build pkgs))))

(def (clean-pkgs pkgs global?)
  (with-pkg-build-env
   (unless global?
     (setup-local-pkg-env! #t))
   (if (null? pkgs)
     ;; do local clean
     (pkg-clean ".")
     (for-each pkg-clean pkgs))))

(def (list-pkgs global?)
  (with-pkg-build-env
   (unless global?
     (setup-local-pkg-env! #t))
   (for (pkg (pkg-list))
     (let (tag (pkg-tag-get pkg))
       (display pkg)
       (when tag
         (display* "@" tag))
       (newline)))))

(def (retag-pkgs global?)
  (with-pkg-build-env
   (unless global?
     (setup-local-pkg-env! #t))
   (pkg-retag)))

(def (search-pkgs keywords dir as-list?)
  (pkg-search keywords dir as-list?))

(def (manage-dirs dirs add? remove? global?)
  (with-pkg-build-env
   (pkg-directory-manage dirs add? remove? global?)))

(def (manage-deps deps add? install? update? remove? global?)
  (with-pkg-build-env
   (unless global?
     (setup-local-pkg-env! #t))
   (pkg-deps-manage deps add? install? update? remove?)))

(def (setup-local-path!)
  (let* (($GERBIL_PATH (gerbil-path))
         ($PATH (getenv "PATH"))
         ($PATH (string-append $GERBIL_PATH "/bin" ":" $PATH)))
    (setenv "PATH" $PATH)))

;;; action implementation -- script api
(def +root-dir+
  (delay-atomic (gerbil-path)))
(def +pkg-root-dir+
  (delay-atomic (path-expand "pkg" (force +root-dir+))))
(def +pkg-lib-dir+
  (delay-atomic (path-expand "lib" (force +root-dir+))))
(def +pkg-lib-static-dir+
  (delay-atomic (path-expand "static" (force +pkg-lib-dir+))))
(def +pkg-bin-dir+
  (delay-atomic (path-expand "bin" (force +root-dir+))))

(def pkg-root-dir
  (let (once
        (delay-atomic
          (begin
            (create-directory* (force +root-dir+))
            (create-directory* (force +pkg-root-dir+))
            (create-directory* (force +pkg-lib-dir+))
            (create-directory* (force +pkg-lib-static-dir+))
            (create-directory* (force +pkg-bin-dir+)))))
    (lambda ()
      (force once)
      (force +pkg-root-dir+))))

(def (pkg-new package-prefix package-name maybe-link)
  (with-pkg-build-env
   (def prefix (or package-prefix
                   (getenv "USER" #f)
                   (error "Package prefix not specified with -p or --package, and USER not defined")))
   (def name (or package-name
                 (path-strip-directory (path-normalize* (current-directory)))))

   (write-template "gerbil.pkg" gerbil.pkg-template
                   package: prefix)
   (create-directory name)
   (write-template (path-expand "main.ss" name) main.ss-template
                   name: name)
   (write-template (path-expand "lib.ss" name) lib.ss-template)
   (write-template [path: "build.ss" permissions: #o755] build.ss-template
                   name: name)
   (write-template ".gitignore" gitignore-template)

   (write-template "Makefile" Makefile-template name: name)

   ;; TODO: mark the pkg unbuilt... except that we don't know the name for it yet,
   ;; just the package name(!)

   (when maybe-link
     (pkg-link maybe-link (current-directory)))))

(def (pkg+tag pkg)
  (let* ((pt (string-split pkg #\@))
         (pkg (car pt))
         (tag (let (kdr (cdr pt))
                (and (not (null? kdr))
                     (car kdr)))))
    (values pkg tag)))

(def (pkg-install pkg)
  (with-pkg-build-env
   (let* (((values pkg tag) (pkg+tag pkg))
          (current-tag (pkg-tag-get pkg)))
     (def (install-it tag)
        (pkg-fetch pkg tag)
        (pkg-install-deps pkg)
        (pkg-build pkg #f #f))

     (if current-tag
       (cond
        ((pkg-tag-incompatible?  current-tag tag)
         (error "Package already installed with an incompatible tag" pkg tag current-tag))
        ((pkg-tag-choose current-tag tag)
         =>  install-it)
        (else
         (install-it tag)))
       (install-it tag)))))

(def (pkg-install-deps pkg)
  (with-pkg-build-env
   (let* ((plist (pkg-plist pkg))
          (deps  (pgetq depend: plist [])))
     (for-each pkg-install deps))))

(def (pkg-uninstall pkg (force? #f))
  (with-pkg-build-env
   (let* ((root (pkg-root-dir))
          (dest (path-expand pkg root)))
     (and (file-exists? dest)
          (not (file-symbolic-link? dest))
          (begin
            (unless force?
              (let (deps (pkg-dependents pkg))
                (unless (null? deps)
                  (error "Refuse to uninstall package; orphaned dependencies" deps))))
            (pkg-clean pkg)
            (displayln "... uninstall " pkg)
            (run-process ["rm" "-rf" (path-normalize* dest)]
                         coprocess: void)
            (let (tagf (pkg-tag-file pkg))
              (when (file-exists? tagf)
                (delete-file tagf)))
            #t)))))

(def (valid-package-provider? pkg)
  ;; Before: a whitelist of hosts. What should we do now?
  #;(ormap (cut string-prefix? <> pkg)
           '("git.cons.io/" "github.com/" "gitlab.com/" "bitbucket.org/"))
  #t)

(def (pkg-update pkg)
  (cond
   ((equal? pkg "all")
    (fold-pkgs (pkg-list) pkg-update))
   (else
    (pkg-update-git pkg))))

(def (pkg-update-git pkg)
  (let* ((root (pkg-root-dir))
         ((values pkg tag) (pkg+tag pkg))
         (dest (path-expand pkg root)))
    (unless (file-exists? dest)
      (error "Cannot update unknown package" pkg))
    (and (not (file-symbolic-link? dest))
         (pkg-fetch-git pkg tag))))

(def (pkg-fetch pkg tag)
  ;; TODO: Insert any package name validation or support for "all"
  (pkg-fetch-git pkg tag))

(def (pkg-fetch-git pkg tag)
  (let* ((root (pkg-root-dir))
         (dest (path-expand pkg root)))
    (if (file-exists? dest)
      (begin
        (displayln "... fetching " pkg)
        (run-process ["git" "fetch" "-q"]
                     directory: dest
                     coprocess: void
                     stdout-redirection: #f))
      (let ((path (path-directory dest))
            (clone-url (git-clone-url pkg)))
        (displayln "... cloning " pkg)
        (create-directory* path)
        (run-process ["git" "clone" "-q" clone-url]
                     directory: path
                     coprocess: void
                     stdout-redirection: #f)))
    (when tag
      (displayln "... checking out " tag)
      (run-process ["git" "checkout" "-q" tag]
                   directory: dest
                   coprocess: void
                   stdout-redirection: #f)
      (call-with-output-file (pkg-tag-file pkg)
        (cut write tag <>)))
    (let (tag (pkg-tag-get pkg))
      (when (not (pkg-tag-semver? tag))
        (displayln "... pulling")
        (run-process ["git" "pull" "-q" "origin" tag]
                     directory: dest
                     coprocess: void
                     stdout-redirection: #f)))))

(def (pkg-tag-file pkg)
  (let* ((root (pkg-root-dir))
         (dest (path-expand pkg root)))
    (string-append dest ".tag")))

(def (pkg-tag-get pkg)
  (let ((tagf (pkg-tag-file pkg))
        (top (path-expand pkg (pkg-root-dir))))
    (cond
     ((file-exists? tagf)
      (call-with-input-file tagf read))
     ((file-exists? top)
      (run-process ["git" "branch" "--show-current"]
                   directory: top
                   coprocess: read-line))
     (else #f))))

(def (pkg-tag-incompatible? current other)
  (cond
   ((or (not current) (not other)) #f)
   ((and (pkg-tag-semver? current)
         (pkg-tag-semver? other))
    #f)
   ((or (member current '("master" "main"))
        (member other '("master" "main")))
    #f)
   (else
    (not (equal? current other)))))

;; Note: in this implementation of semver, we always keep the greatest version.
;; We don't pay attention to majors and we consider master/main to be the frontier.
(def (pkg-tag-choose current other)
  (cond
   ((equal? current other)
    current)
   ((not other)
    current)
   ((member current '("master" "main"))
    current)
   ((member other '("master" "main"))
    other)
   (else
    (let ((current-version (pkg-tag-semver current))
          (other-version (pkg-tag-semver other)))
      (let lp ((current-rest current-version)
               (other-rest other-version))
        (match current-rest
          ([current-hd . current-rest]
           (match other-rest
             ([other-hd . other-rest]
              (cond
               ((= current-hd other-hd)
                (lp current-rest other-rest))
               ((> current-hd other-hd)
                current)
               (else other)))
             (else current)))
          (else other)))))))

(def +rx-semver+
  (pregexp "v(\\d+\\.)*\\d+"))

(def (pkg-tag-semver? tag)
  (pregexp-match +rx-semver+ tag))

(def (pkg-tag-semver tag)
  (map string->number
       (string-split (substring tag 1 (string-length tag)) ; drop the v
                     #\.)))

(def (pkg-link pkg src)
  (let* ((root (pkg-root-dir))
         (dest (path-expand pkg root)))
    (when (file-exists? dest)
      (error "Cannot link package; destination already exists" pkg dest))
    ;; We could do some sanity checks about the source package:
    ;; - make sure the source exists, and is a directory
    ;; - make sure it's a valid pkg with a build.ss
    ;; - install dependencies of the package (as listed in gerbil.pkg)
    ;; - etc ...
    ;; ... but where to stop, so just trust the user and link!
    (create-directory* (path-directory dest))
    (create-symbolic-link src dest)))

(def (pkg-unlink pkg (force? #f))
  (let* ((root (pkg-root-dir))
         (dest (path-expand pkg root)))
    (when (file-exists? dest)
      (unless (file-symbolic-link? dest)
        (error "Cannot unlink package; not a symbolic link" dest))
      (unless force?
        (let (deps (pkg-dependents pkg))
          (unless (null? deps)
            (error "Refuse to unlink package; orphaned dependencies" deps))))
      (pkg-clean pkg)
      (delete-file dest))))

(def (pkg-build pkg (dependencies? #f) (dependents? #f))
  (def build-options
    (let* ((options [])
           (options (if (getenv "GERBIL_BUILD_RELEASE" #f)
                      (cons "--release" options)
                      options))
           (options (if (getenv "GERBIL_BUILD_OPTIMIZED" #f)
                      (cons "--optimized" options)
                      options))
           (options (if (getenv "GERBIL_BUILD_DEBUG" #f)
                      (cons "--debug" options)
                      options)))
      options))
  (with-pkg-build-env
   (cond
    ((equal? pkg "all")
     (let* ((pkgs (pkg-list))
            (deps (map (cut pkg-dependents* <> pkgs) pkgs))
            (pkgs+deps (map cons pkgs deps))
            (sorted (list-sort (lambda (pa pb) (member (car pb) (cdr pa))) pkgs+deps)))
       (for-each (cut pkg-build <> #f) (map car sorted))))
    ((equal? pkg ".")
     (displayln "... build in current directory")
     (pkg-manifest! pkg)
     (let (build.ss (path-expand "build.ss" (current-directory)))
       (run-process [build.ss "compile" build-options ...]
                    stdout-redirection: #f)))
    (else
     (case (pkg-build-env-status pkg)
       ((built) (void)) ;; already built, do not rebuild.
       ((installing-dependencies building) (error "Circular dependency building" pkg))
       ((#f dependencies-installed)
        (pkg-build-env-status-set! pkg 'building)
        (let* ((root (pkg-root-dir))
               (path (path-expand pkg root))
               (_ (unless (file-exists? path)
                    (error "Cannot build unknown package" pkg)))
               (build.ss (pkg-build-script pkg)))
          (displayln "... build " pkg)
          (pkg-manifest! pkg)
          (run-process [build.ss "compile" build-options ...]
                       directory: path
                       coprocess: void
                       stdout-redirection: #f)
          (pkg-build-env-status-set! pkg 'built)
          (when dependents?
            (for-each
              (lambda (p)
                (unless (pkg-build-env-status p)
                  (pkg-build p #t #t)))
              (pkg-dependents pkg))))))))))

(def (pkg-manifest! pkg)
  (let* (((values pkg _) (pkg+tag pkg))
         (plist (pkg-plist pkg))
         (deps (pgetq depend: plist []))
         (deps
          (let recur ((rest deps) (result []))
            (match rest
              ([dep . rest]
               (let ((values dep _) (pkg+tag dep))
                 ;; check for external package manager installed deps (eg NiX)
                 (if (file-exists? (pkg-plist-path dep))
                   (let* ((plist (pkg-plist dep))
                          (deps (pgetq depend: plist [])))
                     (recur rest (recur deps (cons dep result))))
                   ;; just record the dep, we don't have the pkg contents
                   ;; for transitive
                   (recur rest (cons dep result)))))
              (else
               (remove-duplicates result)))))
         (manifests
          (let lp ((rest deps) (result []))
            (match rest
              ([dep . rest]
               (let (manifest
                     (call-with-input-file
                         (path-expand (string-append dep ".manifest")
                           (pkg-root-dir))
                       read))
                 (lp rest (append result manifest))))
              (else
               (remove-duplicates result)))))
         (gerbil-version
          (cons "Gerbil" (gerbil-version-string)))
         (gambit-version
          (cons "Gambit" (system-version-string)))
         (write-version-manifest
          (lambda (manifest1 output)
            (pretty-print
             `(def version-manifest
                (quote
                 ,(remove-duplicates
                   (cons* manifest1 gerbil-version gambit-version manifests))))
             output)))
         (write-pkg-manifest
          (lambda (manifest1 output)
            (pretty-print
             (remove-duplicates (cons* manifest1 gerbil-version gambit-version manifests))
             output))))

    (if (equal? pkg ".")
      (let* ((version
              (if (file-exists? ".git")
                (run-process ["git" "describe" "--tags" "--always"]
                             coprocess: read-line)
                "unknown"))
             (manifest1
              (cons (path-strip-directory
                     (path-normalize (current-directory)))
                    version)))
        (call-with-output-file [path: "manifest.ss" create: 'maybe truncate: #t]
          (cut write-version-manifest manifest1 <>)))
      (let (pkg-path (path-expand pkg (pkg-root-dir)))
        (when (file-exists? pkg-path)
          (let* ((version
                  (run-process ["git" "describe" "--tags" "--always"]
                               directory: pkg-path
                               coprocess: read-line))
                 (manifest1
                  (cons pkg version)))
            (call-with-output-file [path: (path-expand "manifest.ss" pkg-path)
                                          create: 'maybe truncate: #t]
              (cut write-version-manifest manifest1 <>))
            (call-with-output-file [path: (string-append pkg-path ".manifest")
                                          create: 'maybe truncate: #t]
              (cut write-pkg-manifest manifest1 <>))))))))

(def (pkg-clean pkg)
  (cond
   ((equal? pkg "all")
    (let* ((pkgs (pkg-list))
           (deps (map (cut pkg-dependents* <> pkgs) pkgs))
           (pkgs+deps (map cons pkgs deps))
           (sorted (list-sort (lambda (pa pb) (member (car pb) (cdr pa))) pkgs+deps)))
      (for-each (cut pkg-clean <>) (map car sorted))))
   ((equal? pkg ".")
    (displayln "... clean current package")
    (let (build.ss (path-expand "build.ss" (current-directory)))
      (run-process [build.ss "clean"]
                   stdout-redirection: #f)))
   (else
     (let* ((root (pkg-root-dir))
            (path (path-expand pkg root))
            (_ (unless (file-exists? path)
                 (error "Cannot build unknown package" pkg)))
            (build.ss (pkg-build-script pkg)))
       (displayln "... clean " pkg)
       (run-process [build.ss "clean"]
                    directory: path
                    coprocess: void
                    stdout-redirection: #f)))))

(def (pkg-list)
  (def root (pkg-root-dir))

  (def (walk yield dir pkgpath)
    (for-each
      (lambda (file)
        (let* ((path (path-expand file dir))
               (gerbil.pkg (path-expand "gerbil.pkg" path))
               (pkgpath
                (if (string-empty? pkgpath)
                  file
                  (string-append pkgpath "/" file))))
          (cond
           ((file-exists? gerbil.pkg)
            (yield pkgpath))
           ((file-directory? path)
            (walk yield path pkgpath)))))
    (directory-files dir)))

  (for/collect (pkg (cut walk <> root "")) pkg))

(def (pkg-retag)
  (let* ((root (pkg-root-dir))
         (dirs (filter (lambda (file) (file-directory? (path-expand file root)))
                       (directory-files root))))
    (displayln "... tagging packages")
    (force-output)
    (run-process/batch
      [(path-expand "~~bin/gxtags") dirs ...]
      directory: root)))

;; package directory search
(def (pkg-search keywords dir as-list?)
  (def (search lst)
    (def (try-match kw)
      (let (rx (pregexp (string-append "(?i:" kw ")")))
        (lambda (pkg desc)
          (or (pregexp-match rx pkg) (pregexp-match rx desc)))))

    (def matching
      (map try-match keywords))

    (let lp ((rest lst) (result []))
      (match rest
        ([hd . rest]
         (match hd
           ([pkg . plist]
            (let (description (pgetq description: plist))
              (if (andmap (lambda (matches?) (matches? pkg description))
                          matching)
                (lp rest (cons (cons pkg description) result))
                (lp rest result))))
           (else
            (lp rest result))))
        (else
         (reverse result)))))

  (def (display-pkgs alst)
    (if as-list?
      (pretty-print alst)
      (for ([pkg . desc] alst)
        (displayln pkg ": " desc))))

  (let (alst (if dir (pkg-directory-list dir) (pkg-directory-list-all)))
    (let (matches (search alst))
      (display-pkgs matches))))

(def +mighty-gerbils-pkg-directory+
  "git.cons.io/mighty-gerbils/gerbil-directory")

(def (pkg-directory-url dir)
  (cond
   ((string-prefix? "https://" dir)
    dir)
   ((string-prefix? "git.cons.io/" dir)
    (string-append "https://" dir "/raw/branch/main/package-list"))
   ((string-prefix? "github.com/" dir)
    (let (repo (substring dir (string-index dir #\/) (string-length dir)))
      (string-append "https://raw.githubusercontent.com" repo "/main/package-list")))
   (else
    (error "bad directory" dir))))

(def (pkg-directory-user-dirs-path)
  (path-expand "pkg/directory-list" (path-expand "~/.gerbil")))

(def (pkg-directory-local-dirs-path)
  (path-expand "pkg/directory-list" (gerbil-path)))

(def (pkg-directory-dirs)
  (let* ((user-dir (pkg-directory-user-dirs-path))
         (local-dir (pkg-directory-local-dirs-path))
         (user-dirs
          (if (file-exists? user-dir)
            (call-with-input-file user-dir read)
            [])))
    (remove-duplicates
     (cond
      ((equal? user-dir local-dir)
       user-dirs)
      ((file-exists? local-dir)
       (append (call-with-input-file local-dir read)
               user-dirs))
      (else
       user-dirs)))))

(def (pkg-directory-user-dirs (get-path pkg-directory-user-dirs-path))
  (let (dir (get-path))
    (if (file-exists? dir)
      (call-with-input-file dir read)
      [])))

(def (pkg-directory-local-dirs)
  (pkg-directory-user-dirs pkg-directory-local-dirs-path))

(def (pkg-directory-dirs-add add-dirs global?)
  (let* ((current
          (if global?
            (pkg-directory-user-dirs)
            (pkg-directory-local-dirs)))
         (new
          (let lp ((rest add-dirs) (new []))
            (match rest
              ([dir . rest]
               (if (or (member dir current)
                       (member dir new))
                 (lp rest new)
                 (lp rest (cons dir new))))
              (else
               (remove-duplicates
                (append current (reverse new))))))))
    (call-with-output-file
        (if global?
          (pkg-directory-user-dirs-path)
          (pkg-directory-local-dirs-path))
      (cut write new <>))))

(def (pkg-directory-dirs-remove remove-dirs global?)
  (let* ((current
          (if global?
            (pkg-directory-user-dirs)
            (pkg-directory-local-dirs)))
         (new
          (let lp ((rest current) (new []))
            (match rest
              ([dir . rest]
               (if (member dir remove-dirs)
                 (lp rest new)
                 (lp rest (cons dir new))))
              (else
               (reverse new))))))
    (call-with-output-file
        (if global?
          (pkg-directory-user-dirs-path)
          (pkg-directory-local-dirs-path))
      (cut write new <>))))

(def (pkg-directory-urls)
  (let* ((default-dirs [+mighty-gerbils-pkg-directory+])
         (other-dirs (pkg-directory-dirs))
         (all-dirs (remove-duplicates (append default-dirs other-dirs))))
    (map pkg-directory-url all-dirs)))

;; HTTP is needed only for directory search. Use the ordinary Gerbil
;; importer so build, clean, and dependency installation do not initialize it.
(def (pkg-directory-http)
  (parameterize ((current-expander-context (make-top-context)))
    (eval-syntax '(import :std/net/request))
    (apply values
      (map eval-syntax '(http-get request-status request-status-text request-url request-text)))))

(def (pkg-directory-list-all)
  (defvalues (http-get request-status request-status-text request-url request-text)
    (pkg-directory-http))
  (remove-duplicates
   (for/fold (result []) (url (pkg-directory-urls))
     (let (req (with-catch
                (lambda (exn)
                  (displayln/err "*** WARNING error retrieving packages from " url
                                 ": " (or (error-message exn) "(unknown error)"))
                  #f)
                (cut http-get url)))
       (if (and req (fx= (request-status req) 200))
         (let (pkgs (with-catch
                     (lambda (exn)
                       (displayln/err "*** WARNING error retrieving packages from "
                                      (request-url req)
                                      ": " (or (error-message exn) "(unknown error)"))
                       [])
                     (lambda () (call-with-input-string (request-text req) read))))
           (append result pkgs))
         (begin
           (displayln/err "error retrieving packages from " url
                          ": " (request-status-text req))
           result))))))

(def (pkg-directory-list dir)
  (defvalues (http-get request-status request-status-text _request-url request-text)
    (pkg-directory-http))
  (let* ((url (pkg-directory-url dir))
         (req (http-get url)))
    (if (fx= (request-status req) 200)
      (call-with-input-string (request-text req) read)
      (error "error retrieving packages" url (request-status-text req)))))

;; package directory management
(def (pkg-directory-manage dirs add? remove? global?)
  (cond
   ((null? dirs)
    (if (or add? remove?)
      (error "no directory specified")
      (let (user-dirs (pkg-directory-dirs))
        (for (dir user-dirs)
          (let (url (pkg-directory-url dir))
            (if (equal? dir url)
              (displayln dir)
              (displayln dir " -> " url)))))))
   ((and add? remove?)
    (error "do you want to add or remove"))
   (add?
    (pkg-directory-dirs-add dirs global?))
   (remove?
    (pkg-directory-dirs-remove dirs global?))
   (else
    (for (dir dirs)
      (pretty-print (pkg-directory-list dir))))))

;; package dependency management
(def (pkg-deps-manage deps add? install? update? remove?)
  (let* ((plist (pkg-plist "."))
         (current-deps (pgetq depend: plist [])))

    (def (add-dep! dep)
      (let ((values xpkg _) (pkg+tag dep))
        (let lp ((rest current-deps))
          (match rest
            ([hd . rest]
             (let ((values dpkg _) (pkg+tag hd))
               (if (equal? xpkg dpkg)
                  (set! (car rest) dep)
                  (lp rest))))
            (else
             (set! current-deps (append current-deps [dep])))))))

    (def (remove-dep! dep)
      (let ((values xpkg _) (pkg+tag dep))
        (set! current-deps
          (filter (lambda (hd)
                    (let ((values dpkg _) (pkg+tag hd))
                      (not (equal? dpkg xpkg))))
                  current-deps))))

    (def (write-deps!)
      (let (hd (member depend: plist))
        (if hd
          (set! (car (cdr hd)) current-deps)
          (set! plist (append plist [depend: current-deps]))))
      (call-with-output-file (path-expand "gerbil.pkg" (current-directory))
        (cut pretty-print plist <>)))

    (with-pkg-build-env
     (if (null? deps)
       (cond
        (add? (error "nothing to add"))
        (remove? (error "nothing to remove"))
        (install?
         (install-pkgs current-deps #t))
        (update?
         (update-pkgs current-deps #t))
        (else
         (for-each displayln current-deps)))
       (cond
        ((and add? remove?)
         (error "cannot both add and remove"))
        ((and remove? install?)
         (error "cannot both remove and install"))
        ((and add? update?)
         (error "cannot both add and update"))
        (add?
         (for (dep deps)
           (add-dep! dep))
         (write-deps!)
         (when install?
           (install-pkgs deps #t)))
        (update?
         (update-pkgs deps #t))
        (remove?
         (for (dep deps)
           (remove-dep! dep))
         (write-deps!))
        (else
         (error "unspecified action; use --add, --update or --remove")))))))

;;; internal
(def +pkg-plist+
  (make-hash-table))

(def (pkg-plist pkg)
  (cond
   ((equal? pkg ".")
    (let* ((gerbil.pkg (path-expand "gerbil.pkg" (current-directory)))
           (plist (call-with-input-file gerbil.pkg read)))
      (if (eof-object? plist) [] plist)))
   ((hash-get +pkg-plist+ pkg))
   (else
    (let* ((gerbil.pkg (pkg-plist-path pkg))
           (_ (unless (file-exists? gerbil.pkg)
                (error "bad package; missing gerbil.pkg" pkg)))
           (plist (call-with-input-file gerbil.pkg read))
           (plist (if (eof-object? plist) [] plist)))
      (hash-put! +pkg-plist+ pkg plist)
      plist))))

(def (pkg-plist-path pkg)
  (let* ((root (pkg-root-dir))
         (path (path-expand pkg root)))
    (path-expand "gerbil.pkg" path)))

(def (pkg-build-script pkg)
  (let* ((root (pkg-root-dir))
         (path (path-expand pkg root))
        (plist (pkg-plist pkg))
         (build (pgetq build: plist))
         (build.ss (path-expand (or build "build.ss") path)))
    (unless (file-exists? build.ss)
      (error "bad package; missing build script" pkg build.ss))
    (path-normalize build.ss)))

(def (pkg-dependents pkg (pkgs (pkg-list)))
  (let ((values pkg _) (pkg+tag pkg))
    (def (dependent xpkg)
      (let* ((plist (pkg-plist xpkg))
             (deps (pgetq depend: plist [])))
        (let lp ((rest deps) (dpkgs []))
          (match rest
            ([hd . rest]
             (let ((values dpkg _) (pkg+tag hd))
               (lp rest (cons dpkg dpkgs))))
            (else
             (and (member pkg dpkgs)
                  (let ((values xpkg _) (pkg+tag xpkg))
                    xpkg)))))))
    (filter-map dependent pkgs)))

(def (pkg-dependents* pkg (pkgs (pkg-list)))
  (let (deps (pkg-dependents pkg pkgs))
    (let lp ((rest deps) (r []))
      (match rest
        ([pkg . rest]
         (if (member pkg r)
           (lp rest r)
           (let (deps (pkg-dependents pkg pkgs))
             (lp (foldl cons rest deps)
                 (cons pkg r)))))
        (else r)))))

(def (file-directory? path)
  (eq? (file-type path) 'directory))

(def (file-symbolic-link? path)
  (eq? (file-info-type (file-info path #f))
       'symbolic-link))

(def (displayln/err . args)
  (parameterize ((current-output-port (current-error-port)))
    (apply displayln args)))


(def (remove-duplicates lst)
  (def seen (make-hash-table))
  (let lp ((rest lst) (result []))
    (match rest
      ([hd . rest]
       (if (hash-get seen hd)
         (lp rest result)
         (begin
           (hash-put! seen hd #t)
           (lp rest (cons hd result)))))
      (else
       (reverse! result)))))

(def (git-clone-url pkg)
  (if (getenv "GERBIL_PKG_GIT_USER" #f)
    (let* ((split-at (string-index pkg #\/))
           (base (substring pkg 0 split-at))
           (repo  (substring pkg (1+ split-at) (string-length pkg))))
      (string-append "git@" base ":" repo ".git"))
    (string-append "https://" pkg ".git")))

(def (path-normalize* (path : :string)) => :string
  (let* ((path (path-normalize path))
         (last (fx1- (string-length path))))
    (if (eqv? (string-ref path last) #\/)
      (substring path 0 last)
      path)))

;;; templates
(def gerbil.pkg-template #<<END
(package: ${package})

END
)

(def main.ss-template #<<END
;;; -*- Gerbil -*-
(import :std/error
        :std/sugar
        :std/cli/getopt
        ./lib)
(export main)

;; build manifest; generated during the build
;; defines version-manifest which you can use for exact versioning
(include "../manifest.ss")

(def (main . args)
  (call-with-getopt ${name}-main args
    program: "${name}"
    help: "A one line description of your program"
    ;; commands/options/flags for your program; see :std/cli/getopt
    ;; ...
    ))

(def* ${name}-main
  ((opt)
   (${name}-main/options opt))
  ((cmd opt)
   (${name}-main/command cmd opt)))

;;; Implement this if your CLI doesn't have commands
(def (${name}-main/options opt)
  (error "Implement me!"))

;;; Implement this if your CLI has commands
(def (${name}-main/command cmd opt)
  (error "Implement me!"))

END
)

(def lib.ss-template #<<END
;;; -*- Gerbil -*-
(import :std/error
        :std/sugar)
(export #t)

;;; Your library support code
;;; ...

END
)

(def Makefile-template #<<END
ARCH := \$(shell uname -m)
DOCKER_IMAGE := "gerbil/gerbilxx:\$(ARCH)"
default: linux-static

build-release:
	/opt/gerbil/bin/gxpkg deps -i
	/opt/gerbil/bin/gxpkg build --release

linux-static:
	docker run -it \\
	-e USER=\$(USER) \\
	-e GERBIL_PATH=/src/.gerbil \\
	-v \$(PWD):/src:z \\
	\$(DOCKER_IMAGE) \\
	make -C /src/ build-release

install:
	mv .gerbil/bin/${name} /usr/local/bin/${name}

clean:
	gerbil clean
	gerbil clean all

END
)

(def build.ss-template #<<END
#!/usr/bin/env gxi
;;; -*- Gerbil -*-
(import :std/build-script)

(defbuild-script
  '("${name}/lib"
    (exe: "${name}/main" bin: "${name}")))

END
)

(def gitignore-template #<<END
*~
build-deps
/manifest.ss
.gerbil

END
)
