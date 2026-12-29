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
        :std/error
        :std/format
        :std/hash/misc
        :std/iter
        (only-in :std/io/tempfile call-with-temporary-directory)
        :std/list/list-builder
        :std/misc/process
        :std/net/request
        :std/string/misc
        :std/text/rx
        :std/text/template
        ./env
        ./workspace
        ./gxpkg/lock
        ./gxpkg/store
        ./gxpkg/cache
        ./gxpkg/report
        ./gxpkg/dlx)
(export main run-command error-report
        ;; script api
        pkg-root-dir
        pkg-install pkg-uninstall pkg-update
        pkg-link pkg-unlink
        with-pkg-build-env pkg-build pkg-clean
        pkg-list
        pkg-retag
        pkg-plist pkg-dependents pkg-dependents*
        pkg-compatible? pkg-search-results pkg-directory-urls
        pkg-tag-incompatible? pkg-tag-choose pkg-ref-choose
        valid-pkg-name?
        deps-why deps-outdated)

;; TODO: have a generic version command, and a DSL to describe the API
;; with all of both CLI, REPL, JSON-RPC and Gerbil actor variants.

;; What fails here is a package, a repository or the network, so say what it is.
;; A backtrace of gxpkg helps only if it is gxpkg itself that is wrong.
(def (main . args)
  (with-catch
   (lambda (e)
     (cond
      ((error-report e)
       => (lambda (report)
            (force-output (current-output-port))
            (displayln/err "*** ERROR " report)
            (exit 1)))
      (else (raise e))))
   (cut apply run-command args)))

;; A line about an error that a user can do something about, or #f.
(def (error-report e)
  (cond
   ((process-error? e)
    (match (error-irritants e)
      ([path status settings . _]
       (string-append (string-join (cons path (pgetq arguments: settings [])) " ")
                      ": " (how-it-ended status)))
      (else #f)))
   ((and (Error? e) (not (ContractViolation? e)) (string? (error-message e)))
    (call-with-output-string
     (lambda (port)
       (display (error-message e) port)
       (for-each (lambda (irritant) (display " " port) (display irritant port))
                 (error-irritants e)))))
   (else #f)))

;; Of the status that process-status returns, the low 7 bits are the signal.
(def (killed-by status)
  (let (signal (bitwise-and status 127))
    (and (not (zero? signal)) signal)))

(def (how-it-ended status)
  (cond
   ((killed-by status) => (lambda (signal) (string-append "killed by signal " (number->string signal))))
   (else (string-append "exit status " (number->string (quotient status 256))))))

;; The environment before gxpkg changes it, for a program that dlx runs.
(def caller-environment [])

(def (run-command . args)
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
  (def packages (rest-arguments 'deps help: "Package dependencies"))
  (def strict-flag
    (flag 'strict "--strict"
      help: "fail if packages want different versions of a dependency, instead of a warning"))
  (def deps-cmd
    (command 'deps help: "manage dependencies for the current project"
      (command 'list help: "list dependencies")
      (command 'add help: "add dependencies"
        (flag 'install "-i" "--install" help: "also install the project's dependencies")
        strict-flag packages)
      (command 'install help: "install project dependencies at the commits in gerbil.lock"
        (flag 'frozen "--frozen"
          help: "fail if gerbil.lock is missing or doesn't match gerbil.pkg, and don't change it")
        (flag 'offline "--offline"
          help: "don't download packages; fail if the package store lacks one")
        strict-flag packages)
      (command 'update help: "update dependencies and gerbil.lock" strict-flag packages)
      (command 'remove help: "remove dependencies" packages)
      (command 'why help: "show why a package is a dependency"
        (argument 'pkg help: "package name; the last part is enough if only one package has it"))
      (command 'outdated help: "show the packages in gerbil.lock that have something newer")))
  (def add-cmd
    (command 'add help: "add dependencies to the current project and install them"
      strict-flag packages))
  (def remove-cmd
    (command 'remove help: "remove dependencies from the current project, and uninstall what only they need"
      packages))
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
      (flag 'contrib "--contrib"
        help: "Include the Gerbil community directory in this search")
      (flag 'all-versions "--all"
        help: "Include all listed versions, even those for other Gerbil releases")
      (flag 'as-list "--list"
        help: "Print the results as a list, do not format it")
      (rest-arguments 'keywords help: "keywords to search for, as a boolean and")))

  (def directories (rest-arguments 'directories help: "Package directory URLs or repository names"))
  (def dir-cmd
    (command 'dir help: "manage the directory list" global-env-flag
      (command 'list help: "list directories or show their packages" directories)
      (command 'add help: "add directories" directories)
      (command 'remove help: "remove directories" directories)))

  (def dlx-cmd
    (command 'dlx help: "run a program of a package without installing it in a project"
      (option 'program "-c" "--command"
        help: "the program to run, if the package has several")
      (flag 'update "-u" "--update"
        help: "look for a newer version now; without this, once a day")
      (argument 'pkg help: "package with the program; use @tag for a specific tag")
      (rest-arguments 'args help: "the arguments of the program")))

  (def env-cmd
    (command 'env help: "execute a command within the local package context"
      (argument 'command help: "the command to execute")
      (rest-arguments 'command-args help: "the command arguments")))

  (store-reset!)
  (set! caller-environment (get-environment-variables))
  ;; A git hook has these for its own repository. Git would use that one for
  ;; every package.
  (for-each (lambda (name) (setenv name))
            '("GIT_DIR" "GIT_WORK_TREE" "GIT_INDEX_FILE" "GIT_OBJECT_DIRECTORY" "GIT_PREFIX"))
  (call-with-getopt-dispatch commands (package-command-args args)
    program: "gxpkg"
    help: "The Gerbil Package Manager"
    new-cmd
    build-cmd
    clean-cmd
    add-cmd
    remove-cmd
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
    dlx-cmd
    env-cmd
    version-cmd))

;; Keep the original flag spellings usable by existing projects and scripts.
;; Only translate the leading options of the two former flag-based commands.
(def (package-command-args args)
  (match args
    ([(and group (or "deps" "dir")) . rest]
     (let loop ((rest rest) (global []) (actions []))
       (match rest
         ([(and flag (or "-g" "--global-env")) . tail]
          (if (equal? group "dir")
            (loop tail [flag] actions)
            args))
         ([(or "-a" "--add") . tail] (loop tail global (cons "add" actions)))
         ([(or "-r" "--remove") . tail] (loop tail global (cons "remove" actions)))
         ([(or "-i" "--install") . tail]
          (if (equal? group "deps") (loop tail global (cons "install" actions)) args))
         ([(or "-u" "--update") . tail]
          (if (equal? group "deps") (loop tail global (cons "update" actions)) args))
         (else
          (let (actions (remove-duplicates actions))
            (cond
             ((null? actions)
              (if (or (null? rest)
                      (and (equal? group "dir")
                           (not (member (car rest) '("list" "add" "remove" "help" "-h" "--help")))))
                [group global ... "list" rest ...]
                args))
             ((null? (cdr actions)) [group global ... (car actions) rest ...])
             ((and (= (length actions) 2) (member "add" actions) (member "install" actions))
              [group global ... "add" "--install" rest ...])
             (else (raise-bad-argument gxpkg "incompatible action flags" actions))))))))
    (else args)))

(defsyntax-case action ()
  ((form expr)
   (with-syntax ((bind (stx-identifier #'form 'let-hash)))
     #'(lambda (opt) (bind opt expr)))))

(defgetopt-dispatch commands
  (version => (lambda (_) (displayln "gxpkg " (gerbil-version-string))))
  (new => (action (pkg-new .?package .?name .?link)))
  (build => (action (build-pkgs .pkg .?build-dependencies .?build-dependents .?build-release
                                .?build-optimized .?build-debug .?global-env)))
  (clean => (action (clean-pkgs .pkg .?global-env)))
  (deps (list => (action (manage-deps [] #f #f #f #f #f)))
        (add => (action (manage-deps .deps #t .?install #f #f #f strict?: .?strict)))
        (install => (action (manage-deps .deps #f #t #f #f #f
                                         frozen?: .?frozen strict?: .?strict
                                         offline?: .?offline)))
        (update => (action (manage-deps .deps #f #f #t #f #f strict?: .?strict)))
        (remove => (action (manage-deps .deps #f #f #f #t #f)))
        (why => (action (unless (deps-why .pkg) (exit 1))))
        (outdated => (lambda (_) (deps-outdated))))
  (add => (action (add-deps .deps .?strict)))
  (remove => (action (remove-deps .deps)))
  (link => (action (link-pkg .pkg .src .?global-env)))
  (unlink => (action (unlink-pkgs .pkg .?force .?global-env)))
  (install => (action (install-pkgs .pkg .?global-env)))
  (uninstall => (action (uninstall-pkgs .pkg .?force .?global-env)))
  (update => (action (update-pkgs .pkg .?global-env)))
  (list => (action (list-pkgs .?global-env)))
  (retag => (action (retag-pkgs .?global-env)))
  (search => (action (pkg-search .keywords .?directory .?as-list .?all-versions .?contrib)))
  (dir (list => (action (manage-dirs .directories #f #f .?global-env)))
       (add => (action (manage-dirs .directories #t #f .?global-env)))
       (remove => (action (manage-dirs .directories #f #t .?global-env))))
  (dlx => (action (dlx .pkg .args .?program .?update)))
  (env => (action (env-exec .command .command-args #f))))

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
    (setup-local-pkg-env! #t)
    (link-workspace!))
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
     (setup-local-pkg-env! #t)
     (link-workspace!))
   (when (fold-pkgs pkgs pkg-update)
     ;; A tag selects the checkout. The package directory has no @tag suffix.
     (let (names (map pkg-name pkgs))
       (for-each pkg-install-deps (if (member "all" names) (pkg-list) names))
       (pkg-build-selected names #f #f reuse?: #t))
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
     (setup-local-pkg-env! #t)
     (link-workspace!))
   (when release?
     (setenv "GERBIL_BUILD_RELEASE" "t"))
   (when optimized?
     (setenv "GERBIL_BUILD_OPTIMIZED" "t"))
   (when debug?
     (setenv "GERBIL_BUILD_DEBUG" "t"))
   (cond
    ((pair? pkgs) (pkg-build-selected pkgs dependencies? dependents?))
    ((project-members) => (cut build-workspace <> dependencies?))
    (else (pkg-build-selected ["."] dependencies? dependents?)))))

(def (clean-pkgs pkgs global?)
  (with-pkg-build-env
   (unless global?
     (setup-local-pkg-env! #t))
   (if (null? pkgs)
     ;; do local clean
     (for-each (cut in-directory <> pkg-clean ".")
               (if (at-workspace-root?)
                 (filter has-build-script? (append (map member-directory (project-members)) ["."]))
                 ["."]))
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

(def (manage-dirs dirs add? remove? global?)
  (with-pkg-build-env
   (pkg-directory-manage dirs add? remove? global?)))

(def (manage-deps deps add? install? update? remove? global?
                  frozen?: (frozen? #f) strict?: (strict? #f) offline?: (offline? #f))
  (with-pkg-build-env
   (unless global?
     (setup-local-pkg-env! #t))
   (parameterize ((store-offline? offline?))
     (pkg-deps-manage deps add? install? update? remove? frozen?: frozen? strict?: strict?))))

(def (dlx spec args program update?)
  (let ((values name _) (pkg+tag spec))
    (unless (valid-pkg-name? name)
      (error "Invalid package name" name))
    (exit (run-package-program spec name args program update? caller-environment))))

;; gxpkg add and remove are for the current project, also what is installed. The
;; deps commands of these names only change gerbil.pkg and gerbil.lock.
(def (add-deps deps strict?)
  (check-project!)
  (manage-deps deps #t #t #f #f #f strict?: strict?))

(def (remove-deps deps)
  (check-project!)
  (with-pkg-build-env
   (setup-local-pkg-env! #t)
   (project-remove deps)))

(def (check-project!)
  (unless (file-exists? "gerbil.pkg")
    (error "There is no gerbil.pkg here. Create a project with gxpkg new" (current-directory))))

(def (setup-local-path!)
  (let* (($GERBIL_PATH (gerbil-path))
         ($PATH (getenv "PATH"))
         ($PATH (string-append $GERBIL_PATH "/bin" ":" $PATH)))
    (setenv "PATH" $PATH)))

;;; action implementation -- script api
;; It makes the directories the first time, and when GERBIL_PATH has changed.
(def pkg-root-dir
  (let ((root #f) (dir #f))
    (lambda ()
      (let (path (gerbil-path))
        (unless (equal? path root)
          (set! dir (path-expand "pkg" path))
          (for-each create-directory*
                    [path dir (path-expand "lib" path) (path-expand "lib/static" path)
                          (path-expand "bin" path)])
          (set! root path))
        dir))))

;; The directory of a package in the package root. A package is a relative path, as
;; github.com/user/repo, so that uninstall's rm -rf and the others stay in the root:
;; ".", "" and "x/../.." would name the root itself or a directory above it.
(def (pkg-dir pkg)
  (unless (valid-pkg-name? pkg)
    (error "Invalid package name" pkg))
  ;; pkg-root-dir would create it
  (path-expand pkg (path-expand "pkg" (gerbil-path))))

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

(def (pkg-name spec)
  (let ((values name _) (pkg+tag spec)) name))

(def (pkg-spec-tag spec)
  (let ((values _ tag) (pkg+tag spec)) tag))

(def +gerbil-release+
  (compile-rx "^v?([0-9]+)[.]([0-9]+)([.]([0-9]+))?([-+].*)?$"))

;; Compare numeric releases, ignoring git describe suffixes on the running
;; Gerbil. Package tags have their own version scheme.
(def (release-numbers version (build? #f))
  (match (and (string? version) (rx-search +gerbil-release+ version))
    ([_ major minor _ patch suffix]
     (and (or build? (not suffix))
          [(string->number major) (string->number minor)
           (if patch (string->number patch) 0)]))
    (else #f)))

(def (release<? left right)
  (and (pair? left)
       (or (< (car left) (car right))
           (and (= (car left) (car right))
                (release<? (cdr left) (cdr right))))))

;; gerbil: (from: "0.19" before: "1.0") includes the lower bound only.
;; Check the whole range so a misspelled bound never silently widens it.
(def (pkg-compatible? range (version (gerbil-version-string)))
  (def (invalid) (error "Invalid Gerbil version range" range))
  (let loop ((rest range) (from #f) (before #f))
    (match rest
      ([from: v . rest]
       (when from (invalid))
       (loop rest (or (release-numbers v) (invalid)) before))
      ([before: v . rest]
       (when before (invalid))
       (loop rest from (or (release-numbers v) (invalid))))
      ([]
       (when (and from before (not (release<? from before))) (invalid))
       (or (null? range)
           (let (current (or (release-numbers version #t)
                             (error "Cannot determine Gerbil release" version)))
             (and (or (not from) (not (release<? current from)))
                  (or (not before) (release<? current before))))))
      (else (invalid)))))

(def (check-pkg-version! pkg)
  (let (range (pgetq gerbil: (pkg-plist pkg) []))
    (unless (pkg-compatible? range)
      (error "Package incompatible with this Gerbil release"
             package: pkg requires: range running: (gerbil-version-string)))))

(def (pkg-install pkg (dependency? #f))
  (with-pkg-build-env
   (let* (((values pkg tag) (pkg+tag pkg))
          ;; a linked package is used as it is, on any branch
          (current-tag (and (not (symbolic-link-here? (pkg-dir pkg)))
                            (pkg-tag-get pkg))))
     (def (install-it tag)
        (pkg-fetch pkg tag)
        (pkg-install-deps pkg)
        (pkg-build pkg #f #f reuse?: #t))

     ;; A direct request for a tag wins. Resolve competing transitive requests as before.
     (if (and current-tag (or dependency? (not tag)))
       (cond
        ((pkg-tag-incompatible? current-tag tag)
         (error "Package already installed with an incompatible tag" pkg tag current-tag))
        ((pkg-tag-choose current-tag tag)
         => install-it)
        (else
         (install-it tag)))
       (install-it tag)))))

(def (pkg-install-deps pkg)
  (with-pkg-build-env
   (check-pkg-version! pkg)
   (let* ((plist (pkg-plist pkg))
          (deps  (pgetq depend: plist [])))
     (for-each (cut pkg-install <> #t) deps))))

(def (pkg-uninstall pkg (force? #f))
  (with-pkg-build-env
   (let* ((root (pkg-root-dir))
          (dest (pkg-dir pkg)))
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
            (forget-build! (pkg-build-record pkg) (gerbil-path))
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
         (dest (pkg-dir pkg)))
    (unless (file-exists? dest)
      (error "Cannot update unknown package" pkg))
    (and (not (file-symbolic-link? dest))
         (pkg-fetch-git pkg tag))))

(def (pkg-fetch pkg tag)
  ;; TODO: Insert any package name validation or support for "all"
  (def (commit)
    (and (file-exists? (pkg-dir pkg)) (git-line (pkg-dir pkg) "rev-parse" "HEAD")))
  (if (symbolic-link-here? (pkg-dir pkg))
    ;; the source of someone who works on it, so leave it alone
    (displayln "... using " pkg " as it is")
    (let (before (commit))
      (pkg-fetch-git pkg tag)
      ;; what this command built before is another version
      (when (and (pkg-build-env)
                 (eq? (pkg-build-env-status pkg) 'built)
                 (not (equal? (commit) before)))
        (hash-remove! (pkg-build-env) pkg)))))

(def (pkg-fetch-git pkg tag)
  (let* ((root (pkg-root-dir))
         (dest (pkg-dir pkg)))
    (if (file-exists? dest)
      (begin
        (check-repository! pkg dest)
        (displayln "... fetching " pkg)
        (run-process ["git" "fetch" "-q"]
                     directory: dest
                     coprocess: void
                     stdout-redirection: #f))
      (checkout-from-store! pkg dest (store-repository pkg (git-clone-url pkg) #t)))
    ;; Checkout and pull can both replace gerbil.pkg.
    (hash-remove! +pkg-plist+ pkg)
    (when tag
      (displayln "... checking out " tag)
      (run-process ["git" "checkout" "-q" tag]
                   directory: dest
                   coprocess: void
                   stdout-redirection: #f)
      (call-with-output-file (pkg-tag-file pkg)
        (cut write tag <>)))
    ;; An install from gerbil.lock leaves no branch checked out. Go back to the
    ;; branch that was asked for, or else to the default branch.
    (unless (or tag (pkg-current-branch dest))
      (alet (branch (let (ref (pkg-tag-get pkg))
                      (cond
                       ((not ref) (pkg-default-branch dest))
                       ((and (not (git-line dest "rev-parse" "-q" "--verify"
                                            (string-append "refs/tags/" ref)))
                             (git-line dest "rev-parse" "-q" "--verify"
                                       (string-append "refs/remotes/origin/" ref)))
                        ref)
                       (else #f))))
        (restore-manifest! dest)
        (run-process ["git" "checkout" "-q" branch]
                     directory: dest
                     coprocess: void
                     stdout-redirection: #f)))
    ;; Pull only on a branch. A detached tag need not look like a version.
    (let (tag (pkg-current-branch dest))
      (when tag
        (displayln "... pulling")
        (run-process ["git" "pull" "-q" "origin" tag]
                     directory: dest
                     coprocess: void
                     stdout-redirection: #f)))))

(def (pkg-default-branch dir)
  (alet (branch (git-line dir "symbolic-ref" "-q" "--short" "refs/remotes/origin/HEAD"))
    (string-trim-prefix "origin/" branch)))

;; Building writes manifest.ss. Some packages have it in git, where the change
;; would stop a checkout of another commit.
(def (restore-manifest! dir)
  (let (manifest (path-expand "manifest.ss" dir))
    (cond
     ((git-line dir "ls-files" "--" "manifest.ss")
      (run-process ["git" "checkout" "-q" "--" "manifest.ss"]
                   directory: dir coprocess: void stdout-redirection: #f))
     ;; the other commit can have the file
     ((file-exists? manifest) (delete-file manifest)))))

(def (pkg-tag-file pkg)
  (let* ((root (pkg-root-dir))
         (dest (pkg-dir pkg)))
    (string-append dest ".tag")))

(def (pkg-current-branch path)
  ;; a linked package need not be in a git repository
  (git-line path "branch" "--show-current"))

(def (pkg-tag-get pkg)
  (let ((tagf (pkg-tag-file pkg))
        (top (pkg-dir pkg)))
    (cond
     ((file-exists? tagf)
      (call-with-input-file tagf read))
     ((file-exists? top)
      (pkg-current-branch top))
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
  (compile-rx "^v(\\d+\\.)*\\d+$"))

(def (pkg-tag-semver? tag)
  (rx-match? +rx-semver+ tag))

(def (pkg-tag-semver tag)
  (map string->number
       (string-split (substring tag 1 (string-length tag)) ; drop the v
                     #\.)))

;; The version to use of two that packages ask for; #f is any version. It is the
;; greater of two version tags. Of others, it is the first that was asked for.
(def (pkg-ref-choose current other)
  (cond
   ((not other) current)
   ((not current) other)
   ((pkg-tag-incompatible? current other) current)
   (else (pkg-tag-choose current other))))

(def (pkg-link pkg src)
  (let* ((root (pkg-root-dir))
         (dest (pkg-dir pkg)))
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
         (dest (pkg-dir pkg)))
    (when (file-exists? dest)
      (unless (file-symbolic-link? dest)
        (error "Cannot unlink package; not a symbolic link" dest))
      (unless force?
        (let (deps (pkg-dependents pkg))
          (unless (null? deps)
            (error "Refuse to unlink package; orphaned dependencies" deps))))
      (pkg-clean pkg)
      (delete-file dest))))

(def (pkg-build pkg (dependencies? #f) (dependents? #f) reuse?: (reuse? #f))
  (pkg-build-selected [pkg] dependencies? dependents? reuse?: reuse?))

;; Select all roots before sorting. A dependency can occur later on the
;; command line, or be selected by a different root's -d or -r traversal.
;; With reuse?, as for an install, take what is in the build cache or is still in
;; place. Without it the build script always runs.
(def (pkg-build-selected pkgs dependencies? dependents? reuse?: (reuse? #f))
  (def (select pkg rest)
    (cond
     ((equal? pkg "all") (append (pkg-list) rest))
     (else
      (append (if dependencies? (pkg-installed-dependencies* pkg) [])
              [pkg]
              (if (and dependents? (not (equal? pkg "."))) (pkg-dependents* pkg) [])
              rest))))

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

  ;; build one installed package, without its dependencies or dependents
  (def (build1 pkg)
    (case (pkg-build-env-status pkg)
      ((built) (void)) ;; already built, do not rebuild.
      ((installing-dependencies building) (error "Circular dependency building" pkg))
      ((#f dependencies-installed)
       (pkg-build-env-status-set! pkg 'building)
       (let* ((path (pkg-dir pkg))
              (_ (unless (file-exists? path)
                   (error "Cannot build unknown package" pkg)))
              ;; check that it has one
              (_ (pkg-build-script pkg)))
         (def target (path-normalize* (gerbil-path)))
         ;; Run the build script that is in this copy of the source.
         (def (run-build source home)
           (displayln "... build " pkg)
           (with-catch
            (lambda (e)
              (cond
               ((not (process-error? e)) (raise e))
               ;; as when there is no memory left, so there may be no output
               ((killed-by (cadr (error-irritants e)))
                (error "The build of the package was killed:" pkg
                  (how-it-ended (cadr (error-irritants e)))))
               (else (error "The package failed to build; see its output above:" pkg))))
            (lambda ()
              (run-process [(if (equal? home target)
                              []
                              ["env" "-u" "GERBIL_LOADPATH" (string-append "GERBIL_PATH=" home)]) ...
                            (build-script-command
                             (path-normalize* (path-expand (or (pgetq build: (pkg-plist pkg)) "build.ss")
                                                           source))) ...
                            "compile" build-options ...]
                           directory: source
                           coprocess: void
                           stdout-redirection: #f))))
         (pkg-manifest! pkg)
         (if reuse?
           (case (build-with-cache! key: (and (build-cache?) (pkg-build-key pkg)) name: pkg
                                    source: (path-normalize* path) target: target
                                    record: (pkg-build-record pkg)
                                    dependencies:
                                    (map (lambda (dep)
                                           [dep (path-normalize* (pkg-dir dep))
                                                (pkg-build-record dep)])
                                         (pkg-installed-dependencies* pkg))
                                    build: run-build)
             ((current) (displayln "... up to date " pkg))
             ((cached) (displayln "... using cached build of " pkg)))
           (run-build path target))
         (pkg-build-env-status-set! pkg 'built)))))

  (with-pkg-build-env
   (def selected (pkg-build-order (foldr select [] pkgs)))
   (for-each check-pkg-version! selected)
   (for (pkg selected)
     (if (equal? pkg ".")
       (begin
         (displayln "... build in current directory")
         (pkg-manifest! pkg)
         (let (build.ss (current-build-script))
           (run-process [(build-script-command build.ss) ... "compile" build-options ...]
                        stdout-redirection: #f)))
       (build1 pkg)))))

;; build.ss in the current directory, or else what gerbil.pkg says.
(def (current-build-script)
  (let ((default (path-expand "build.ss" (current-directory)))
        (other (pgetq build: (pkg-plist "."))))
    (if (and other (not (file-exists? default)))
      (path-expand other (current-directory))
      default)))

(def (has-build-script? dir)
  (in-directory dir (lambda () (file-exists? (current-build-script)))))

;; What an install last took from the build cache for a package; see gxpkg/cache.ss.
(def (pkg-build-record pkg)
  (string-append (pkg-dir pkg) ".built"))

;; The key in the build cache, or #f for a package that is linked, has local
;; changes, isn't from git, or says cache: #f in its gerbil.pkg. cache: can also be
;; a list of the environment variables that its build reads. What it is
;; compiled against is what is installed, so all dependencies must be from the
;; cache too.
(def (pkg-build-key pkg)
  (let* ((dir (pkg-dir pkg))
         (ours? (and (file-exists? dir) (pkg-managed? pkg)))
         (plist (if ours? (pkg-plist pkg) []))
         (deps (if ours? (pkg-installed-dependencies* pkg) []))
         (cache (pgetq cache: plist #t)))
    (unless (or (boolean? cache) (and (list? cache) (andmap string? cache)))
      (error "cache: in gerbil.pkg is #t, #f or a list of environment variables" pkg cache))
    (and ours?
         cache
         (source-clean? dir)
         (andmap (lambda (pkg)
                   (andmap (cut member <> deps) (pkg-direct-dependencies pkg)))
                 (cons pkg deps))
         (build-key pkg (git-line dir "rev-parse" "HEAD") (pkg-installed-version pkg)
                    (map (lambda (dep)
                           (cons dep (installed-key (pkg-build-record dep)
                                                    (path-normalize* (gerbil-path)))))
                         deps)
                    dir
                    variables: (and (list? cache) cache)))))

;; The packages named in a package's depend: list, without their tags.
(def (pkg-direct-dependencies pkg)
  (map pkg-name (pgetq depend: (pkg-plist pkg) [])))

;; The installed packages that a package depends on, transitively.
(def (pkg-installed-dependencies* pkg)
  (let lp ((rest (pkg-direct-dependencies pkg)) (r []))
    (match rest
      ([dep . rest]
       (cond
        ((member dep r) (lp rest r))
        ((file-exists? (pkg-plist-path dep))
         (lp (append (pkg-direct-dependencies dep) rest) (cons dep r)))
        (else (lp rest r))))
      (else (reverse r)))))

;; Order packages so that each comes after the packages it depends on among them.
(def (pkg-build-order pkgs)
  (let ((visiting (make-hash-table))
        (done (make-hash-table))
        (order []))
    (def (visit pkg)
      (cond
       ((hash-get done pkg) (void))
       ((hash-get visiting pkg)
        (error "Circular package dependency" pkg))
       (else
        (hash-put! visiting pkg #t)
        (for-each (lambda (dep) (when (member dep pkgs) (visit dep)))
                  (pkg-direct-dependencies pkg))
        (hash-remove! visiting pkg)
        (hash-put! done pkg #t)
        (set! order (cons pkg order)))))
    (for-each visit pkgs)
    (reverse order)))

;; A linked or unpacked package need not be in a git checkout.
(def (pkg-source-version dir)
  (with-catch
   (lambda (_) "unknown")
   (lambda ()
     (let (version (run-process ["git" "describe" "--tags" "--always"]
                                directory: dir
                                stderr-redirection: #t
                                coprocess: read-line))
       (if (string? version) version "unknown")))))

;; The version of an installed package. If it is what the project has locked, that
;; is the commit, so that the same lock always gives the same manifests: what git
;; describe says depends on the tags that the checkout happens to have.
(def (pkg-installed-version pkg)
  (let (commit (and (pkg-managed? pkg) (pkg-locked-commit pkg)))
    (if (and commit (equal? (git-line (pkg-dir pkg) "rev-parse" "HEAD") commit))
      commit
      (pkg-source-version (pkg-dir pkg)))))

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
                     (check-pkg-version! dep)
                     (recur rest (recur deps (cons dep result))))
                   ;; just record the dep, we don't have the pkg contents
                   ;; for transitive
                   (recur rest (cons dep result)))))
              (else
               (remove-duplicates result)))))
         (manifests
          (let lp ((rest deps) (result gerbil-system-manifest))
            (match rest
              ([dep . rest]
               (let* ((path (path-expand (string-append dep ".manifest")
                                         (pkg-root-dir)))
                      (manifest
                       (if (file-exists? path)
                         (call-with-input-file path read)
                         (error "Missing dependency manifest. Install or build the dependency first"
                                dep))))
                 (lp rest (append result manifest))))
              (else
               (remove-duplicates result)))))
         (write-version-manifest
          (lambda (manifest1 output)
            (pretty-print
             `(def version-manifest
                (quote ,(remove-duplicates (cons manifest1 manifests))))
             output)))
         (write-pkg-manifest
          (lambda (manifest1 output)
            (pretty-print
             (remove-duplicates (cons manifest1 manifests))
             output))))

    (if (equal? pkg ".")
      (let* ((version (pkg-source-version (current-directory)))
             (manifest1
              (cons (path-strip-directory
                     (path-strip-trailing-directory-separator
                      (path-normalize (current-directory))))
                    version)))
        (call-with-output-file [path: "manifest.ss" create: 'maybe truncate: #t]
          (cut write-version-manifest manifest1 <>)))
      (let (pkg-path (pkg-dir pkg))
        (when (file-exists? pkg-path)
          (let* ((version (pkg-installed-version pkg))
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
    (let (build.ss (current-build-script))
      (run-process [(build-script-command build.ss) ... "clean"]
                   stdout-redirection: #f)))
   (else
     (let* ((root (pkg-root-dir))
            (path (pkg-dir pkg))
            (_ (unless (file-exists? path)
                 (error "Cannot build unknown package" pkg)))
            (build.ss (pkg-build-script pkg)))
       (displayln "... clean " pkg)
       (run-process [(build-script-command build.ss) ... "clean"]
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
           ;; not a link to something that is gone
           ((and (file-exists? path) (file-directory? path))
            (walk yield path pkgpath)))))
    (directory-files dir)))

  (for/collect (pkg (cut walk <> root "")) pkg))

(def (pkg-retag)
  (let* ((root (pkg-root-dir))
         (dirs (filter (lambda (file) (file-directory? (path-expand file root)))
                       (directory-files root))))
    (displayln "... tagging packages")
    (run-process ["gxtags" dirs ...]
                 directory: root)))

;; Directory order expresses the maintainer's preference. Git tags are
;; opaque names, not a second spelling of the Gerbil release number.
(def (pkg-search-results entries keywords (all? #f) (version (gerbil-version-string)))
  (search-entries entries (search-patterns keywords) all? version))

(def (search-patterns keywords)
  (map (cut compile-rx <> caseless: #t) keywords))

(def (search-entries entries patterns all? version)
  (def (matches? name desc)
    (andmap (lambda (rx) (or (rx-match? rx name) (rx-match? rx desc))) patterns))
  (with-list-builder (collect!)
    (for ([pkg . plist] entries)
      (let ((desc (pgetq description: plist))
            (versions (pgetq versions: plist)))
        (cond
         (versions
          (let loop ((rest versions))
            (match rest
              ([[tag . range] . rest]
               (cond
                ((or all? (pkg-compatible? range version))
                 (let (name (string-append pkg "@" tag))
                   (when (matches? name desc)
                     (collect! (cons name desc))))
                 (when all? (loop rest)))
                (else (loop rest))))
              ([] (void)))))
         ((and (or all? (pkg-compatible? (pgetq gerbil: plist []) version))
               (matches? pkg desc))
          (collect! (cons pkg desc))))))))

(def (pkg-search keywords dir as-list? all? contrib?)
  (def patterns (search-patterns keywords))
  (def (search entries) (search-entries entries patterns all? (gerbil-version-string)))
  (when (and dir contrib?)
    (error "Use either --directory or --contrib"))
  (let (matches (if dir
                 (search (pkg-directory-list dir))
                 (pkg-directory-search-all contrib? search)))
    (if as-list?
      (pretty-print matches)
      (for ([pkg . desc] matches)
        (displayln pkg ": " desc)))))

(def +mighty-gerbils-pkg-directory+
  "git.cons.io/mighty-gerbils/gerbil-directory")

(def +contrib-pkg-directory+
  "git.cons.io/gerbil-contrib/gerbil-directory")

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

(def (pkg-directory-urls (contrib? #f) (configured (pkg-directory-dirs)))
  (let (defaults (if contrib?
                   [+mighty-gerbils-pkg-directory+ +contrib-pkg-directory+]
                   [+mighty-gerbils-pkg-directory+]))
    (remove-duplicates
     (map pkg-directory-url (append defaults configured)))))

(def (pkg-directory-search-all contrib? search)
  (remove-duplicates
   (for/fold (result []) (url (pkg-directory-urls contrib?))
     (with-catch
      (lambda (exn)
        (displayln/err "*** WARNING error retrieving packages from " url
                       ": " (or (error-message exn) "(unknown error)"))
        result)
      (lambda () (append result (search (pkg-directory-list url))))))))

(def (pkg-directory-list dir)
  (let* ((url (pkg-directory-url dir))
         (req (http-get url)))
    (if (fx= (request-status req) 200)
      (let (entries (call-with-input-string (request-text req) read))
        (unless (list? entries) (error "Invalid package directory" url))
        entries)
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
(def (pkg-deps-manage deps add? install? update? remove?
                      frozen?: (frozen? #f) strict?: (strict? #f))
  (when (or install? update?)
    (check-pkg-version! ".")
    (for (member (or (project-members) []))
      (in-directory (path-expand (member-directory member) (project-root)) check-pkg-version! ".")))
  (when (and frozen? (pair? deps))
    (error "--frozen installs all dependencies; it takes no packages" deps))
  (when (and (store-offline?) (pair? deps))
    (error "--offline installs all dependencies; it takes no packages" deps))
  (let (current-deps (pkg-depend "."))

    (def (add-dep! dep)
      (let (name (pkg-name dep))
        (set! current-deps
          (if (member name (map pkg-name current-deps))
            (map (lambda (old) (if (equal? (pkg-name old) name) dep old)) current-deps)
            (append current-deps [dep])))))

    (def (remove-dep! dep)
      (let ((values xpkg _) (pkg+tag dep))
        (set! current-deps
          (filter (lambda (hd)
                    (let ((values dpkg _) (pkg+tag hd))
                      (not (equal? dpkg xpkg))))
                  current-deps))))

    (def (write-deps!)
      (write-depend! current-deps))

    (with-pkg-build-env
     (if (null? deps)
       (cond
        (add? (error "nothing to add"))
        (remove? (error "nothing to remove"))
        (install?
         (project-install current-deps frozen?: frozen? strict?: strict?))
        (update?
         (project-install current-deps update: 'all strict?: strict?))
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
         (if install?
           (project-install current-deps update: (map pkg-name deps) strict?: strict?
                            settled: write-deps!)
           (write-deps!)))
        ((and update? (member "all" deps))
         (project-install current-deps update: 'all strict?: strict?))
        (update?
         (let (known (append (map pkg-name current-deps) (locked-packages)))
           ;; update pkg@tag selects another version, as add does
           (for (dep deps)
             (let ((values name tag) (pkg+tag dep))
               (unless (member name known)
                 (error "Not a dependency of this project" dep))
               (when tag
                 (unless (member name (map pkg-name current-deps))
                   (error "Not a dependency in gerbil.pkg; add it to select its version" dep))
                 (add-dep! dep)))))
         (project-install current-deps update: (map pkg-name deps) strict?: strict?
                          settled: (if (ormap pkg-spec-tag deps) write-deps! void)))
        (install?
         (install-pkgs deps #t))
        (remove?
         (let (old-deps current-deps)
           (for (dep deps)
             (remove-dep! dep))
           (write-deps!)
           (project-prune-lock! old-deps current-deps)))
        (else
         (error "unspecified action; use --add, --update or --remove")))))))

;; Set the depend: of the gerbil.pkg in the current directory.
(def (write-depend! deps)
  (let* ((plist (pkg-plist "."))
         (hd (member depend: plist)))
    (when hd
      (set! (car (cdr hd)) deps))
    (call-with-output-file (path-expand "gerbil.pkg" (current-directory))
      (cut pretty-print (if hd plist (append plist [depend: deps])) <>))))

;;; the locked dependencies of the project in the current directory

;; The directory with gerbil.lock and .gerbil: the current one, or the root of
;; its workspace.
(def (project-root)
  (or (find-workspace (current-directory)) (path-normalize* (current-directory))))

(def (project-lock-path)
  (path-expand lock-file (project-root)))

(def (in-directory dir proc . args)
  (parameterize ((current-directory (path-expand dir)))
    (apply proc args)))

;; The members of the workspace that the current directory is in, or #f.
(def (project-members)
  (alet (root (find-workspace (current-directory)))
    (workspace-members root)))

(def (at-workspace-root?)
  (alet (root (find-workspace (current-directory)))
    (equal? root (path-normalize* (current-directory)))))

;; Who asks for what: [from level specs], where the level is 0 for the project
;; or the root of the workspace, and 1 for a member. Dependencies on
;; members are left out here and in pkg-needs, as they are in the workspace.
(def current-origins (make-parameter []))
(def current-member-names (make-parameter []))

(def (outside-specs specs)
  (filter (lambda (spec) (not (member (pkg-name spec) (current-member-names)))) specs))

(def (pkg-needs pkg)
  (outside-specs (pkg-depend pkg)))

(def (project-specs)
  (remove-duplicates (apply append (map caddr (current-origins)))))

;; Call proc with the specs of the whole project, if this package has these. The
;; members of the workspace are linked first, as they are now.
(def (call-with-project-specs here-specs proc)
  (call-with-project-origins here-specs
    (lambda (specs)
      (link-workspace!)
      (proc specs))))

;; The same without a change on disk.
(def (call-with-project-origins here-specs proc)
  (let (members (project-members))
    (if members
      (let ((root (project-root)) (here (path-normalize* (current-directory))))
        (parameterize ((current-member-names (filter identity (map member-name members))))
          (parameterize ((current-origins
                          (cons ["the workspace" 0
                                 (outside-specs (if (equal? here root)
                                                  here-specs
                                                  (in-directory root pkg-depend ".")))]
                                (map (lambda (member)
                                       (let (dir (path-normalize* (path-expand (member-directory member) root)))
                                         [(member-directory member) 1
                                          (outside-specs (if (equal? dir here) here-specs (member-depend member)))]))
                                     members))))
            (proc (project-specs)))))
      (parameterize ((current-origins [["this project" 0 here-specs]]))
        (proc here-specs)))))

;; A member with a name is in .gerbil/pkg like any package. The link is relative,
;; so that the workspace can be moved, or mounted in a container. A file has the
;; links made here, as [root name target]: only those are replaced, or removed when
;; the package has left the workspace. Several projects can use the same GERBIL_PATH.
(def (link-workspace!)
  (let* ((root (project-root))
         (members (filter member-name (or (project-members) [])))
         (names (map member-name members))
         (own? (equal? (path-normalize* (gerbil-path)) (path-expand ".gerbil" root)))
         (record (path-expand ".workspace" (path-expand "pkg" (gerbil-path))))
         (recorded (if (file-exists? record)
                     (with-catch (lambda (_) []) (cut call-with-input-file record read))
                     []))
         (links (filter (match <>
                          ([(? string?) (? valid-pkg-name? name) (? string? target)]
                           (equal? (link-target (pkg-dir name)) target))
                          (else #f))
                        (if (list? recorded) recorded []))))
    ;; before anything changes
    (for-each (cut check-member-link <> root links) members)
    (let* ((others (filter (match <> ([_ name _] (not (member name names)))) links))
           (gone (filter (match <> ([its-root _ _] (or own? (equal? its-root root)))) others)))
      (for ([_ name _] gone)
        (delete-file (pkg-dir name))
        (hash-remove! +pkg-plist+ name))
      (let (links (append (filter (lambda (link) (not (member link gone))) others)
                          (filter-map (cut link-member! <> root own? links) members)))
        (unless (equal? recorded links)
          (call-with-output-file [path: record create: 'maybe truncate: #t]
            (cut write links <>)))))))

(def (member-linked? this root)
  (let (dest (pkg-dir (member-name this)))
    (and (file-exists? dest)
         (equal? (path-normalize* dest) (path-normalize* (path-expand (member-directory this) root))))))

(def (check-member-link this root links)
  (let* ((name (member-name this))
         (dest (pkg-dir name)))
    (cond
     ((or (member-linked? this root)
          (recorded-link name links))
      (void))
     ((symbolic-link-here? dest)
      (error "A package of the workspace is also linked to another directory; remove that link first"
        name dest))
     ((file-exists? dest)
      (error "A package of the workspace is also installed; uninstall it first" name)))))

(def (recorded-link name links)
  (find (match <> ([_ its-name _] (equal? its-name name))) links))

;; Returns what to record, or #f if the user made this link, also if it is the same
;; as the one that would be made here.
(def (link-member! this root own? links)
  (let* ((name (member-name this))
         (dir (member-directory this))
         (dest (pkg-dir name))
         ;; from the directory of the link to the root
         (up (string-join (map (lambda (_) "..") (cons #f (string-split name #\/))) "/"))
         (target (if own? (string-append up "/" dir) (path-expand dir root))))
    (if (member-linked? this root)
      (match (recorded-link name links)
        ([_ _ its-target] [root name its-target])
        (else #f))
      (begin
        (when (symbolic-link-here? dest) (delete-file dest))
        (create-directory* (path-directory dest))
        ;; create-symbolic-link makes the target absolute
        (run-process ["ln" "-s" target dest] coprocess: void)
        [root name target]))))

;; What a symbolic link says, or #f if it isn't one.
(def (link-target path)
  (and (symbolic-link-here? path)
       (run-process ["readlink" path] coprocess: read-line)))

(def (symbolic-link-here? path)
  (with-catch (lambda (_) #f) (cut file-symbolic-link? path)))

;; Members in the order to build them: each after the members that it depends on.
(def (order-members members)
  (def order [])
  (def (visit this path)
    (when (memq this path)
      (error "Circular dependency in the workspace"
        (map member-directory (reverse (cons this path)))))
    (unless (memq this order)
      (for-each (cut visit <> (cons this path)) (members-needed-by this members))
      (set! order (cons this order))))
  (for-each (cut visit <> []) members)
  (reverse order))

(def (members-needed-by this members)
  (let ((values needed _) (needed-for (member-depend this) members))
    needed))

;; The members that these dependencies are or need, and the installed packages
;; among those that need them. A package from elsewhere can depend on a member.
(def (needed-for specs members)
  (let loop ((rest (map pkg-name specs)) (seen []) (needed []) (others []))
    (match rest
      ([name . rest]
       (cond
        ((member name seen) (loop rest seen needed others))
        ((find (lambda (other) (equal? (member-name other) name)) members)
         => (lambda (other) (loop rest (cons name seen) (cons other needed) others)))
        ((file-exists? (pkg-plist-path name))
         (loop (append (map pkg-name (pkg-depend name)) rest) (cons name seen) needed (cons name others)))
        (else (loop rest (cons name seen) needed others))))
      (else (values needed others)))))

;; At the root build all members, and else this one and those that it needs.
(def (build-workspace members dependencies?)
  (let* ((root (project-root))
         (here (path-normalize* (current-directory)))
         (at-root? (equal? here root))
         (ordered (order-members members))
         (this (find (lambda (member) (equal? (path-normalize* (path-expand (member-directory member) root)) here))
                     members)))
    (def (with-needed this)
      (cons this (apply append (map with-needed (members-needed-by this members)))))
    ;; Packages from elsewhere that use a member are compiled against it.
    (def (build-users! this)
      (let* (((values _ others) (needed-for (member-depend this) members))
             (users (filter (lambda (name)
                              (let ((values needed _) (needed-for (pkg-depend name) members))
                                (pair? needed)))
                            others)))
        (pkg-build-selected users #f #f)))
    (def (build-member! this)
      (let ((dir (path-expand (member-directory this) root))
            (name (member-name this)))
        (cond
         ((not (has-build-script? dir))
          (displayln "... nothing to build in " (member-directory this))
          (when name (pkg-manifest! name)))
         (else
          (displayln "... building " (member-directory this))
          (if name
            (pkg-build-selected [name] dependencies? #f)
            (in-directory dir pkg-build-selected ["."] dependencies? #f))))))
    (let (wanted (if this (with-needed this) members))
      (for (member ordered)
        (when (memq member wanted)
          (build-users! member)
          (build-member! member))))
    (when (and at-root? (has-build-script? root))
      (pkg-build-selected ["."] dependencies? #f))))

;; Members that these packages need, as when a package from elsewhere uses one.
(def (needed-members names)
  (let loop ((rest names) (seen []) (needed []))
    (match rest
      ([name . rest]
       (if (member name seen)
         (loop rest seen needed)
         (loop (append (map pkg-name (pkg-depend name)) rest)
               (cons name seen)
               (if (member name (current-member-names)) (cons name needed) needed))))
      (else needed))))

;; The depend: list of an installed package. Other forms would be ignored
;; or fail later without naming the package.
(def (pkg-depend pkg)
  (let (deps (pgetq depend: (pkg-plist pkg) []))
    (unless (and (list? deps) (andmap string? deps))
      (error "Invalid depend: in gerbil.pkg; expected a list of strings" pkg deps))
    deps))

;; A linked package, or one that was not installed with git, is used as it is.
(def (pkg-managed? pkg)
  (let (dir (pkg-dir pkg))
    (or (not (file-exists? dir))
        (and (not (file-symbolic-link? dir))
             (file-exists? (path-expand ".git" dir))))))

;; Install the project's dependencies: settle the version of every package
;; first, then build each one once, after the packages that it depends on.
;; update is a list of packages whose locked commit to disregard, or 'all.
;; settled is called when the versions are known, before anything is built.
(def (project-install here-specs
                      update: (update [])
                      frozen?: (frozen? #f)
                      strict?: (strict? #f)
                      settled: (settled void))
  (call-with-project-specs here-specs
    (cut project-install* <> update frozen? strict? settled)))

(def (project-install* direct update frozen? strict? settled)
  (let* ((path (project-lock-path))
         (lock (read-lock path valid-pkg-name?))
         (current? (and (lock-current? lock direct) (locked-as-asked? lock))))
    (when (and frozen? (not current?))
      (error (if lock
               "gerbil.lock doesn't match gerbil.pkg. Run gxpkg deps install, and commit gerbil.lock"
               "There is no gerbil.lock. Run gxpkg deps install, and commit gerbil.lock")
             path))
    (let* ((locked (and current? lock (null? update) (install-locked lock direct frozen?)))
           (chosen (or locked (resolve-packages direct lock update)))
           (names (installed-closure direct)))
      (report-mismatches! direct names chosen strict?)
      ;; a cycle is an error, and then nothing should have changed
      (pkg-build-order names)
      (unless locked
        (unless (and (not lock) (null? names))
          (write-project-lock! path direct names chosen)))
      (settled)
      (unless (null? names)
        (pkg-build-selected (append names (needed-members names)) #f #f reuse?: #t)
        (pkg-retag)))))

;; Does the lock have the versions that win among those that the project and the
;; members of its workspace ask for? Who asks can change, with the same list for all.
(def (locked-as-asked? lock)
  (let (requests (pkg-requests []))
    (andmap (lambda (name)
              (let (ref (settle-requests (hash-ref requests name)))
                (or (not ref) (lock-commit lock name ref))))
            (hash-keys requests))))

(def (locked-packages)
  (alet (lock (read-lock (project-lock-path) valid-pkg-name?))
    (map car (pgetq packages: lock))))

;; The commit that the project has locked for a package, or #f.
(def (pkg-locked-commit pkg)
  (let (entry (lock-entry (read-lock (project-lock-path) valid-pkg-name?) pkg))
    (and entry (pgetq commit: (cdr entry)))))

;; A lock describes what others get, so one can't be made from a package that is
;; only on this machine.
(def (write-project-lock! path direct names chosen)
  (let (unmanaged (filter (lambda (name) (not (cadr (hash-ref chosen name)))) names))
    (if (null? unmanaged)
      (write-lock path direct (map (cut chosen->entry <> chosen) names))
      (displayln/err "*** WARNING gerbil.lock is not updated, as these are linked or not from git: "
                     (string-join unmanaged " ")))))

(def (chosen->entry name chosen)
  (with ([ref commit] (hash-ref chosen name))
    (if ref [name ref: ref commit: commit] [name commit: commit])))

;; What the project and these packages, which are installed, ask for: for each
;; package a list of [ref from level], with the project first; see current-origins.
(def (pkg-requests names)
  (let (requests (make-hash-table))
    (def (add! specs from level)
      (for (spec specs)
        (let ((values name ref) (pkg+tag spec))
          (hash-update! requests name (cut cons [ref from level] <>) []))))
    (for ([from level specs] (current-origins)) (add! specs from level))
    (for (name names) (add! (pkg-needs name) name 2))
    (for (name (hash-keys requests))
      (hash-update! requests name reverse []))
    requests))

;; The one version to use for a list of requests. All packages share the module
;; namespace. What the project asks for wins, then what a member of the workspace
;; asks for, and otherwise see pkg-ref-choose.
(def (settle-requests requests)
  (def (choose requests)
    (foldl (lambda (request current) (pkg-ref-choose current (car request))) #f requests))
  (def (at-level level)
    (choose (filter (lambda (request) (= (caddr request) level)) requests)))
  (or (at-level 0) (at-level 1) (choose requests)))

;; The packages that these need, all of which are installed.
(def (installed-closure direct)
  (let loop ((rest (map pkg-name direct)) (names []))
    (match rest
      ([name . rest]
       (if (member name names)
         (loop rest names)
         (loop (append rest (map pkg-name (pkg-needs name))) (cons name names))))
      (else (reverse names)))))

;; Say which packages don't get the version that they ask for.
(def (report-mismatches! direct names chosen strict?)
  (let (requests (pkg-requests names))
    (for (name names)
      (let* ((wants (hash-ref requests name []))
             (used (car (hash-ref chosen name)))
             (others (filter (lambda (want) (and (car want) (not (equal? (car want) used)))) wants)))
        (when (and used (pair? others))
          (let* ((for-whom (find (lambda (want) (equal? (car want) used)) wants))
                 (message
                  (string-append
                   name ": using " used
                   (if for-whom (string-append " for " (cadr for-whom)) "") ", but "
                   (string-join (map (lambda (want) (string-append (cadr want) " wants " (car want)))
                                     others)
                                ", "))))
            (if strict?
              (error "Packages want different versions" message)
              (displayln/err "*** WARNING " message))))))))

;; Check out exactly what is locked. Return the choices, or #f if the lock lacks
;; a package that is needed: a linked package can have got a new dependency.
(def (install-locked lock direct frozen?)
  (let (chosen (make-hash-table))
    ;; go by what is needed: an entry that nothing needs must not change anything
    (let loop ((rest (map pkg-name direct)) (missing []))
      (match rest
        ([name . rest]
         (cond
          ((or (hash-key? chosen name) (member name missing))
           (loop rest missing))
          ((lock-entry lock name)
           => (lambda (entry)
                (let (ref (pgetq ref: (cdr entry)))
                  (hash-put! chosen name
                             [ref (pkg-checkout name ref (pgetq commit: (cdr entry)) frozen?)])
                  (loop (append (map pkg-name (pkg-needs name)) rest) missing))))
          (else (loop rest (cons name missing)))))
        (else
         (cond
          ((null? missing) chosen)
          (frozen? (error "gerbil.lock lacks needed packages. Run gxpkg deps install, and commit it"
                          missing))
          (else #f)))))))

;; Choose the versions, as name -> [ref commit], and check them out. What a
;; package depends on is only known once its version is, which can change the
;; choice for others. So start again with the new choices until none changes.
;; If that goes in circles, requests of versions that were dropped count too.
(def (resolve-packages direct lock update)
  (def (locked-commit name ref)
    (and (not (eq? update 'all))
         (not (member name update))
         (lock-commit lock name ref)))

  ;; Check out all that is needed, with the refs in choices, or else what is
  ;; asked for first.
  (def (walk choices)
    (let (used (make-hash-table))
      (let loop ((queue direct))
        (match queue
          ([spec . rest]
           (let ((values name asked) (pkg+tag spec))
             (if (hash-key? used name)
               (loop rest)
               (let (ref (hash-ref choices name asked))
                 (hash-put! used name [ref (pkg-checkout name ref (locked-commit name ref) #f)])
                 (loop (append rest (pkg-needs name)))))))
          (else used)))))

  (let loop ((round 1) (choices (make-hash-table)) (dropped (make-hash-table)))
    (let* ((used (walk choices))
           (requests (pkg-requests (installed-closure direct)))
           (next (make-hash-table)))
      (when (> round 10)
        (for (name (hash-keys requests))
          (let (all (remove-duplicates (append (hash-ref requests name) (hash-ref dropped name []))))
            (hash-put! dropped name all)
            (hash-put! requests name all))))
      (for (name (hash-keys requests))
        (hash-put! next name (settle-requests (hash-ref requests name))))
      (if (andmap (lambda (name) (equal? (car (hash-ref used name)) (hash-ref next name)))
                  (hash-keys used))
        used
        (loop (+ round 1) next dropped)))))

;; After a dependency is removed, drop what only it needed from the lock. If its
;; removal can change other versions, the lock stays out of date, and the next
;; install resolves them.
(def (project-prune-lock! old-specs specs)
  (let (old-direct (call-with-project-specs old-specs identity))
    (call-with-project-specs specs (cut project-prune-lock* old-direct <>))))

(def (project-prune-lock* old-direct direct)
  (let* ((path (project-lock-path))
         (lock (read-lock path valid-pkg-name?)))
    (when (and lock (lock-current? lock old-direct))
      (let (names (with-catch (lambda (_) #f) (cut installed-closure direct)))
        (when (and names (andmap pkg-managed? names))
          (let (requests (pkg-requests names))
            (when (andmap (lambda (name)
                            (let (commit (lock-commit lock name (settle-requests (hash-ref requests name))))
                              (and commit (equal? commit (git-line (pkg-dir name) "rev-parse" "HEAD")))))
                          names)
              (write-lock path direct (map (cut lock-entry lock <>) names)))))))))

;; Remove dependencies of the package in the current directory, by name or by the
;; last part of it, and uninstall what the project no longer needs.
(def (project-remove deps)
  (def specs (pkg-depend "."))
  (def (dependency-name dep)
    (match (find-packages (pkg-name dep) (map pkg-name specs))
      ([name] name)
      ([] (error "Not a dependency in gerbil.pkg" dep))
      (names (error "More than one dependency has this name" dep names))))
  (when (null? deps)
    (error "nothing to remove"))
  (let* ((removed (map dependency-name deps))
         (rest (filter (lambda (spec) (not (member (pkg-name spec) removed))) specs))
         (lock (read-lock (project-lock-path) valid-pkg-name?))
         (before (call-with-project-specs specs needed-packages)))
    (project-prune-lock! specs rest)
    (call-with-project-specs rest
      (lambda (direct)
        (let (pruned (read-lock (project-lock-path) valid-pkg-name?))
          (if (or (not pruned) (and (lock-current? pruned direct) (locked-as-asked? pruned)))
            (write-depend! rest)
            ;; without the package, others can get another version
            (project-install* direct [] #f #f (cut write-depend! rest))))
        (uninstall-unneeded! before direct lock)))))

;; These packages and what they need, as far as it is installed.
(def (needed-packages specs)
  (let loop ((rest (map pkg-name specs)) (names []))
    (match rest
      ([name . rest]
       (if (member name names)
         (loop rest names)
         (loop (if (file-exists? (pkg-plist-path name))
                 (append (map pkg-name (pkg-needs name)) rest)
                 rest)
               (cons name names))))
      (else names))))

;; Uninstall those of the packages in before that neither the project nor another
;; installed package needs. Someone's own work stays, with what it needs.
(def (uninstall-unneeded! before direct lock)
  (def own-directory (path-expand ".gerbil" (project-root)))
  ;; Returns the names of the packages that stay if this fails: it can still be used,
  ;; so also those that it needs.
  (def (uninstall! name)
    (let (needed (needed-packages [name]))
      (with-catch
       (lambda (e)
         (displayln/err "*** WARNING " name " and what it needs stay installed: "
                        (or (error-report e) e))
         needed)
       (lambda ()
         (pkg-uninstall name #t)
         []))))
  (if (or (symbolic-link-here? own-directory)
          (ormap (lambda (dir) (symbolic-link-here? (path-expand dir own-directory)))
                 ["pkg" "lib" "lib/static" "bin"])
          (not (equal? (path-normalize* (pkg-root-dir))
                       (path-normalize* (path-expand "pkg" own-directory)))))
    (displayln "... nothing is uninstalled from " (gerbil-path) ", as other projects can use it")
    (let* ((installed (filter (lambda (name) (not (member name (current-member-names)))) (pkg-list)))
           (candidates (filter (cut member <> before) installed))
           (others (filter (lambda (name) (not (member name before))) installed)))
      (let loop ((roots (append direct others)))
        (let* ((needed (needed-packages roots))
               (unneeded (filter (lambda (name) (not (member name needed))) candidates))
               (kept (filter (lambda (name)
                               (alet (reason (reason-to-keep name (lock-entry lock name)))
                                 (displayln/err "*** WARNING " name " stays installed: " reason)
                                 #t))
                             unneeded)))
          (cond
           ((pair? kept) (loop (append kept roots)))
           ((pair? unneeded)
            ;; a clean can load what the package needs, so that is last
            (foldl (lambda (name stay)
                     (if (member name stay) stay (append (uninstall! name) stay)))
                   [] (reverse (pkg-build-order unneeded)))
            (pkg-retag))))))))

;; The first directory above a package that is a link, below the package root. What is
;; there isn't only the project's.
(def (linked-parent name)
  (let loop ((parts (string-split name #\/)) (dir (path-expand "pkg" (gerbil-path))))
    (match parts
      ([part next . rest]
       (let (dir (path-expand part dir))
         (if (symbolic-link-here? dir) dir (loop (cons next rest) dir))))
      (else #f))))

;; What would be lost with a package that is uninstalled, or #f. If git can't
;; tell, the package stays too.
(def (reason-to-keep name entry)
  (let ((dir (pkg-dir name))
        (commit (and entry (pgetq commit: (cdr entry)))))
    (def (output . args)
      (let (text (run-process ["git" args ...] directory: dir))
        (and (string? text) (not (string-empty? text)))))
    (cond
     ((linked-parent name)
      => (cut string-append "other projects can use it, as this is a link: " <>))
     ((symbolic-link-here? dir)
      "it is linked; use gxpkg unlink")
     ((not (equal? (git-line dir "rev-parse" "--git-dir") ".git"))
      (string-append "it is not from git, in " dir))
     (else
      (with-catch
       (lambda (_) (string-append "git can't read it, in " dir))
       (lambda ()
         (cond
          ((output "status" "--porcelain" "--untracked-files=normal" "--" "." ":!manifest.ss")
           (string-append "it has local changes in " dir))
          ;; A tag of the checkout can be someone's own, so tags count as published
          ;; only if the store has them.
          ((or (output "for-each-ref" "refs/stash")
               (apply output "rev-list" "-1" "--ignore-missing" "HEAD" "--branches" "--tags"
                      "--not" "--remotes" (append (if commit [commit] []) (store-tags name))))
           (string-append "it has commits that may only be in " dir))
          (else #f))))))))

;; See gxpkg/report for these two. deps-why returns #f if there is no answer.
(def (deps-why pkg)
  (setup-local-pkg-env! #f)
  (def (split specs)
    (map (lambda (spec) (let ((values name ref) (pkg+tag spec)) (cons name ref))) specs))
  (call-with-project-origins (pkg-depend ".")
    (lambda (_)
      (def workspace? (project-members))
      (report-why (pkg-name pkg)
                  ;; each package of a workspace is the start of a path
                  (map (match <> ([from _ specs] (cons (and workspace? from) (split specs))))
                       (current-origins))
                  (read-lock (project-lock-path) valid-pkg-name?)
                  (lambda (name)
                    (and (file-exists? (pkg-plist-path name)) (split (pkg-needs name))))
                  pkg-managed?))))

(def (deps-outdated)
  (setup-local-pkg-env! #f)
  (let (lock (read-lock (project-lock-path) valid-pkg-name?))
    (unless lock
      (error "There is no gerbil.lock. Run gxpkg deps install" (project-lock-path)))
    (unless (call-with-project-origins (pkg-depend ".")
              (lambda (direct) (and (lock-current? lock direct) (locked-as-asked? lock))))
      (displayln/err "*** WARNING gerbil.lock doesn't match gerbil.pkg. Run gxpkg deps install"))
    (report-outdated lock pkg-managed?
                     (lambda (tag) (and (pkg-tag-semver? tag) (pkg-tag-semver tag)))
                     git-clone-url)))

;; Check a package out at a commit, or at what ref (by default the default
;; branch) is now. Return the commit, or #f if the package isn't managed.
(def (pkg-checkout pkg ref locked frozen?)
  (let* ((dest (pkg-dir pkg))
         (managed? (pkg-managed? pkg))
         (here? (and managed? (file-exists? dest))))
    ;; it would be in the source of that one
    (for (name (current-member-names))
      (when (string-prefix? (string-append name "/") pkg)
        (error "The name of a dependency is below that of a package in the workspace" pkg name)))
    (when here?
      (check-repository! pkg dest)
      (check-local-changes! pkg dest frozen?))
    (cond
     ((not managed?)
      (displayln "... using " pkg " as it is")
      #f)
     ;; nothing to do, even without a store
     ((and locked here? (detached-at? dest locked))
      (pkg-tag-set! pkg ref)
      locked)
     (else
      (let* ((url (git-clone-url pkg))
             (store (if locked
                      (or (store-locked-commit pkg url locked)
                          (error "The commit in gerbil.lock is no longer in the repository"
                                 pkg locked))
                      (store-repository pkg url #t)))
             (commit (if locked
                       locked
                       (or (store-find store ref)
                           (error "Cannot find the version of the package"
                                  pkg (or ref "default branch"))))))
        (if here?
          (fetch-from-store! dest store commit)
          (checkout-from-store! pkg dest store commit))
        (unless (detached-at? dest commit)
          (displayln "... checking out " pkg " " (or ref "") (if ref " " "") (substring commit 0 12))
          (let (branch (pkg-current-branch dest))
            (when (and branch (git-line dest "rev-list" "-1" "HEAD" "--not" "--remotes" "--tags"))
              (displayln/err "*** WARNING " pkg ": your own commits stay on its branch " branch)))
          (with-checkout-marker dest
            (lambda ()
              (restore-manifest! dest)
              (git-run dest "checkout" "-q" "--detach" commit)
              (check-checkout! pkg dest commit))))
        ;; the checkout can have replaced gerbil.pkg
        (hash-remove! +pkg-plist+ pkg)
        (pkg-tag-set! pkg ref)
        commit)))))

;; Not on a branch, even at this commit: a later update would follow it.
(def (detached-at? dir commit)
  (and (equal? (git-line dir "rev-parse" "HEAD") commit)
       (not (pkg-current-branch dir))))

;; This file in .git means that gxpkg has begun to check out another commit and
;; was interrupted. Only then can files that are missing be its own doing.
(def (checkout-marker dest)
  (path-expand ".git/gxpkg-checkout" dest))

(def (with-checkout-marker dest checkout)
  (let (marker (checkout-marker dest))
    (def (unmark!)
      (when (file-exists? marker) (delete-file marker)))
    (call-with-output-file [path: marker create: 'maybe truncate: #t] void)
    (with-catch
     (lambda (e)
       ;; git also fails before it changes anything
       (unless (git-line dest "ls-files" "--deleted") (unmark!))
       (raise e))
     checkout)
    (unmark!)))

;; Files that are changed aren't what is locked. What someone else has changed or
;; deleted, in the files or in the index, stays as it is. After a checkout by
;; gxpkg that was interrupted, get the files back that are only missing.
(def (check-local-changes! pkg dest frozen?)
  (let* ((status (run-process ["git" "status" "--porcelain" "--untracked-files=no"] directory: dest))
         (states (filter-map (lambda (line)
                               (and (not (string-empty? line))
                                    (not (equal? (substring line 3 (string-length line)) "manifest.ss"))
                                    (substring line 0 2)))
                             (string-split status #\newline)))
         (interrupted? (file-exists? (checkout-marker dest))))
    (cond
     ((null? states) (void))
     ((and interrupted? (andmap (cut equal? <> " D") states))
      (displayln "... restoring missing files of " pkg)
      ;; from the index, and never over a file that is there
      (run-process ["sh" "-c" "git ls-files -z --deleted -- . ':(exclude)manifest.ss' | git checkout-index -z --stdin"]
                   directory: dest coprocess: void stdout-redirection: #f))
     (interrupted?
      (error "A checkout of the package was interrupted, and it has other changes; save them, delete it and install again"
             pkg dest))
     (frozen? (error "The package has local changes" pkg dest))
     ((find (cut string-index <> #\D) states)
      (error "The package has deleted files; restore them, or delete the package and install again"
             pkg dest))
     (else (displayln/err "*** WARNING " pkg " has local changes in " dest)))
    (when interrupted? (delete-file (checkout-marker dest)))))

(def (pkg-tag-set! pkg ref)
  (let (tag-file (pkg-tag-file pkg))
    (cond
     (ref (call-with-output-file [path: tag-file create: 'maybe truncate: #t]
            (cut write ref <>)))
     ((file-exists? tag-file) (delete-file tag-file)))))

;; If a package isn't a repository of its own anymore, git takes the one that the
;; project is in, and would check out and fetch there.
(def (check-repository! pkg dest)
  (unless (equal? (git-line dest "rev-parse" "--git-dir") ".git")
    (error "The package is not a git repository; delete it and install again" pkg dest)))

;; Git only prints an error if the repository doesn't have some of the files.
(def (check-checkout! pkg dest commit)
  (when (or (and commit (not (equal? (git-line dest "rev-parse" "HEAD") commit)))
            (git-line dest "ls-files" "--deleted"))
    (error "Some files of the package are missing; delete it and the store"
           pkg dest (store-directory))))

;; Clone from the store, at a commit or at the default branch. A clone that
;; fails or is killed must not look like an installed package. Its origin is
;; the package's own repository, as for any clone.
(def (checkout-from-store! pkg dest store (commit #f))
  (let (dir (path-directory dest))
    (create-directory* dir)
    ;; pkg-list skips hidden files
    (call-with-temporary-directory (path-expand ".gxpkg-" dir)
      (lambda (temporary)
        (git-run #f "clone" "-q" "--origin" "origin" "--no-checkout" store temporary)
        (git-run temporary "remote" "set-url" "origin" (git-clone-url pkg))
        (if commit
          (begin
            (unless (git-line temporary "rev-parse" "-q" "--verify" (string-append commit "^{commit}"))
              (git-run temporary "fetch" "-q" store commit))
            (git-run temporary "checkout" "-q" "--detach" commit))
          (git-run temporary "checkout" "-q"))
        (check-checkout! pkg temporary commit)
        (rename-file temporary dest #f)))))

;; Bring the branches and tags of a checkout up to date with the store, as the
;; version of the package is made from them, and make sure that it has a commit.
(def (fetch-from-store! dest store commit)
  ;; Without pruning, an old branch d is in the way of a new one d/x.
  (git-run dest "fetch" "-q" "--force" "--prune" "--no-tags" store
           "+refs/heads/*:refs/remotes/origin/*")
  (git-run dest "fetch" "-q" "--force" "--no-prune" store "+refs/tags/*:refs/tags/*")
  (unless (git-line dest "rev-parse" "-q" "--verify" (string-append commit "^{commit}"))
    (git-run dest "fetch" "-q" store commit))
  (cond
   ((store-default-branch store)
    => (lambda (head)
         (git-run dest "symbolic-ref" "refs/remotes/origin/HEAD"
                  (string-append "refs/remotes/origin/" head))))
   (else
    (git-line dest "symbolic-ref" "--delete" "refs/remotes/origin/HEAD"))))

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
  (path-expand "gerbil.pkg" (pkg-dir pkg)))

(def (pkg-build-script pkg)
  (let* ((root (pkg-root-dir))
         (path (pkg-dir pkg))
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
(import :std/error)
(export #t)

;;; Your library support code
;;; ...

END
)

(def Makefile-template #<<END
docker ?= docker
default: linux-static

build-release:
	/opt/gerbil/bin/gxpkg deps install
	/opt/gerbil/bin/gxpkg build --release

linux-static:
	@set -e; image="\$(DOCKER_IMAGE)"; \\
	if [ -z "\$\$image" ]; then \\
		dir=\$\$(gxi -e '(display (path-expand "share/images/alpine" (gerbil-home)))'); \\
		if [ ! -r "\$\$dir/gerbil.id" ]; then \\
			echo "Missing Gerbil build image in \$\$dir. Install the alpine-image build or set DOCKER_IMAGE." >&2; exit 1; \\
		fi; \\
		image=\$\$(cat "\$\$dir/gerbil.id"); \\
		\$(docker) image inspect "\$\$image" >/dev/null 2>&1 || \$(docker) load -i "\$\$dir/gerbil.tar"; \\
	fi; \\
	\$(docker) run --rm \\
	-e USER="\$(USER)" \\
	-e GERBIL_PATH=/src/.gerbil \\
	-v "\$(CURDIR):/src:z" \\
	"\$\$image" \\
	make -C /src/ build-release

install:
	mv .gerbil/bin/${name} /usr/local/bin/${name}

clean:
	gerbil clean
	gerbil clean all

END
)

;; A build script that lost its executable bit, as in an archive or a
;; checkout without file modes, runs through gxi like its #! line would.
(def (build-script-command build.ss)
  (if (zero? (bitwise-and (file-info-mode (file-info build.ss #t)) #o100))
    ["gxi" build.ss]
    [build.ss]))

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
