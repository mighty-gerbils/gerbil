;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; The package store: one git repository for each package, for all projects
(import :std/error
        :std/io/tempfile
        :std/misc/process
        (only-in :std/os/device device-close)
        :std/os/flock
        ./lock)
(export store-tags store-reset! store-offline? store-directory store-repository store-find store-commit
        store-locked-commit store-default-branch
        temporary-path remove-temporary! writable-directory? with-file-lock git-run git-line
        escape-name)

;; What this command knows about the store; see main in gxpkg.ss.
(def current-store #f)
(def updated-repositories (make-hash-table))

;; Is the network not to be used? Then the store has to have what is needed.
(def store-offline? (make-parameter #f))

(def (missing-in-store! pkg path)
  (error "The store lacks what is needed of the package, and with --offline it isn't downloaded"
         pkg path))

(def (store-reset!)
  (set! current-store #f)
  (hash-clear! updated-repositories))

;; A project's checkout is a local clone of the repository in the store. Git
;; hard links the objects, or copies them to another file system, so a checkout
;; doesn't need the store later. Git never writes to an object again, but links
;; share the owner and the mode. The store can be deleted at any time.
;;
;; The path is absolute, as git runs in other directories, and git and open
;; don't know what ~ is. Without a home directory to write to, as in some
;; containers, the store is in GERBIL_PATH.
(def (store-directory)
  (or current-store
      (let (path (cond
                  ((getenv "GERBIL_PKG_STORE" #f)
                   => (lambda (path)
                        (when (string-empty? path)
                          (error "GERBIL_PKG_STORE is empty"))
                        (path-expand path)))
                  (else
                   (let (path (path-expand (path-expand "store" "~/.gerbil")))
                     (if (writable-directory? path)
                       path
                       (path-expand (path-expand "store" (gerbil-path))))))))
        (set! current-store path)
        path)))

(def (writable-directory? path)
  (with-catch
   (lambda (_) #f)
   (lambda ()
     (create-directory* path)
     (run-process ["test" "-w" path] coprocess: void)
     #t)))

(def (git-run dir . args)
  (run-process ["git" args ...] directory: dir coprocess: void stdout-redirection: #f))

;; The first line that a git command writes, or #f if it fails or writes none.
;; What it writes to stderr is dropped: a warning is not a result.
(def (git-line dir . args)
  (with-catch
   (lambda (_) #f)
   (lambda ()
     (let (line (run-process ["sh" "-c" "exec git \"$@\" 2>/dev/null" "git" args ...]
                             directory: dir
                             coprocess: read-line))
       (and (string? line) (not (string-empty? line)) line)))))

;; Git commands on a repository in the store must name it. In a directory that
;; isn't a repository, git would look for one in the directories above, and
;; change that.
(def (in-repository path)
  (string-append "--git-dir=" path))

;; The path of a package's repository in the store. It is cloned from url if it
;; isn't there, and with update? it has the current branches and tags of url.
;; With replace? it is cloned again. Offline, it is only what is there.
(def (store-repository pkg url update? replace?: (replace? #f))
  (let* ((path (repository-path pkg))
         (current? (lambda ()
                     (and (not replace?)
                          (repository? path)
                          (or (not update?) (store-offline?)
                              (hash-get updated-repositories path))))))
    (unless (current?)
      (when (store-offline?) (missing-in-store! pkg path))
      (create-directory* (path-directory path))
      (with-file-lock path
        (lambda ()
          ;; another process can have cloned it while this one waited
          (if (and (not replace?) (repository? path))
            (when update? (update! pkg url path))
            (clone! pkg url path))
          (hash-put! updated-repositories path #t))))
    path))

;; All repositories are in one directory, so that none can be inside another.
;; Names that differ only in case are different files on every file system.
(def (repository-path pkg)
  (path-expand (string-append "git/" (escape-name pkg) ".git") (store-directory)))

(def (escape-name name)
  (def (escape byte)
    (let (char (integer->char byte))
      (if (or (char<=? #\a char #\z) (char<=? #\0 char #\9) (memv char '(#\. #\- #\_)))
        (string char)
        (string-append (if (< byte 16) "%0" "%") (string-upcase (number->string byte 16))))))
  (apply string-append (map escape (u8vector->list (string->utf8 name)))))

(def (repository? path)
  (and (file-exists? path)
       (equal? (git-line #f (in-repository path) "rev-parse" "--is-bare-repository") "true")))

(def (with-file-lock path thunk)
  (let (dev (open-output-file/lock (string-append path ".lock")))
    (unwind-protect (thunk) (device-close dev))))

;; A name of its own for what isn't complete yet. The git of a gxpkg that was
;; killed can still be writing to the last one.
(def (temporary-path path)
  (make-temporary-file-name (string-append path ".tmp-")))

;; Remove what commands that were killed have left of path.
(def (remove-temporary! path)
  (let ((prefix (string-append (path-strip-directory path) ".tmp-"))
        (dir (path-directory path)))
    (for-each (lambda (name)
                ;; The random suffix has no dot. Another package sharing this
                ;; prefix has at least its own .git after it, even in a clone.
                (when (and (string-prefix? prefix name)
                           (not (string-index name #\. (string-length prefix))))
                  (remove! (path-expand name dir))))
              (directory-files [path: dir ignore-hidden: 'dot-and-dot-dot]))))

(def (remove! path)
  (run-process ["rm" "-rf" path] coprocess: void))

;; A clone that fails or is killed must not look like a repository.
(def (clone! pkg url path)
  (remove-temporary! path)
  (let (temporary (temporary-path path))
    (displayln "... cloning " pkg)
    (unwind-protect
      (begin
        (git-run #f "clone" "-q" "--bare" url temporary)
        (for-each (lambda (setting)
                    (git-run #f (in-repository temporary) "config" (car setting) (cdr setting)))
                  ;; A lock file can have a commit that no branch has anymore.
                  '(("gc.auto" . "0") ("gc.pruneExpire" . "never") ("maintenance.auto" . "false")
                    ("uploadpack.allowAnySHA1InWant" . "true")
                    ;; Keep each pack as it is. It is then only there once it is complete.
                    ("fetch.unpackLimit" . "1")))
        (when (file-exists? path) (remove! path))
        (rename-file temporary path))
      (when (file-exists? temporary) (remove! temporary)))))

(def (update! pkg url path)
  (displayln "... fetching " pkg)
  (git-run #f (in-repository path) "fetch" "-q" "--force" "--prune" url
           "+refs/heads/*:refs/heads/*" "+refs/tags/*:refs/tags/*")
  ;; The default branch can have another name now, or be a commit without one.
  (let* ((lines (string-split
                 (run-process ["git" (in-repository path) "ls-remote" "--symref" url "HEAD"])
                 #\newline))
         (line (find (cut string-prefix? "ref: refs/heads/" <>) lines))
         (end (and line (string-index line #\tab))))
    (cond
     (end
      (git-run #f (in-repository path) "symbolic-ref" "HEAD" (substring line 5 end)))
     ((find (lambda (line) (string-index line #\tab)) lines)
      (git-run #f (in-repository path) "fetch" "-q" url "HEAD")
      (git-run #f (in-repository path) "update-ref" "--no-deref" "HEAD" "FETCH_HEAD")))))

;; The name of the default branch, or #f if it is a commit without one.
(def (store-default-branch path)
  (git-line #f (in-repository path) "symbolic-ref" "-q" "--short" "HEAD"))

(def (find-commit path name)
  (git-line #f (in-repository path) "rev-parse" "-q" "--verify" (string-append name "^{commit}")))

;; The commit of a tag, branch or commit in a store repository, or of its
;; default branch if ref is #f. #f if there is none.
(def (store-find path ref)
  (cond
   ((not ref) (find-commit path "HEAD"))
   ;; a branch or tag can have the name of a commit
   ((and (commit-id? ref) (store-commit path ref)))
   ((find-commit path (string-append "refs/tags/" ref)))
   ((find-commit path (string-append "refs/heads/" ref)))
   ((commit-prefix? ref) (find-commit path ref))
   (else #f)))

;; The objects of the tags that a package's repository had when it was last fetched.
;; Unlike the tags of a checkout, none of them can be someone's own.
(def (store-tags pkg)
  (let (path (repository-path pkg))
    (if (repository? path)
      (filter (lambda (line) (not (string-empty? line)))
              (string-split (run-process ["git" (in-repository path) "for-each-ref"
                                          "--format=%(objectname)" "refs/tags"])
                            #\newline))
      [])))

;; This very commit if the repository has it, or else #f.
(def (store-commit path commit)
  (and (equal? (find-commit path commit) commit) commit))

;; Does the repository have all files of a commit?
(def (complete? path commit)
  (with-catch
   (lambda (_) #f)
   (lambda ()
     (run-process ["git" (in-repository path) "rev-list" "--quiet" "--objects" "--no-walk" commit]
                  coprocess: void)
     #t)))

;; A repository that has a commit from gerbil.lock with all of its files, or #f.
;; It needs the network only if the commit isn't in the store yet.
(def (store-locked-commit pkg url commit)
  (def (get path)
    (or (store-commit path commit)
        (begin
          (when (store-offline?) (missing-in-store! pkg path))
          ;; no branch or tag may have it now, but the server can
          (git-line #f (in-repository path) "fetch" "-q" url commit)
          (store-commit path commit))))
  (let* ((path (store-repository pkg url #f))
         (path (if (store-commit path commit) path (store-repository pkg url #t))))
    (cond
     ((not (get path)) #f)
     ((complete? path commit) path)
     (else
      (displayln/err "*** WARNING files of " pkg " are missing in the store")
      (let (path (store-repository pkg url #t replace?: #t))
        (and (get path) (complete? path commit) path))))))

(def (displayln/err . args)
  (parameterize ((current-output-port (current-error-port)))
    (apply displayln args)))
