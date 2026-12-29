;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; gxpkg deps why and outdated: what a project depends on, and what is newer
(import :std/error
        :std/misc/process
        :std/string/misc
        ./lock)
(export report-why report-outdated find-packages dependency-paths parse-refs newer-tags)

;; gxpkg.ss imports this file, so what is needed from there comes as arguments:
;;   origins     who asks for packages, a list of (label . direct): the label is the
;;               directory of a package in the workspace, or #f without a workspace,
;;               and direct is a list of (name . ref), where ref can be #f
;;   depend      the same as direct for a package by name, or #f if it isn't installed
;;   managed?    is the package from git, and not linked?
;;   version     the numbers in a version tag, as (1 2 3) for v1.2.3, or #f
;;   clone-url   the URL of a package's repository

(def (displayln/err . args)
  (parameterize ((current-output-port (current-error-port)))
    (apply displayln args)))

(def (warning . args)
  (apply displayln/err "*** WARNING " args))

(def (short-commit commit)
  (substring commit 0 12))

;; ref and commit of a package in gerbil.lock
(def (locked-version entry)
  (match entry
    ([_ ref: ref commit: commit] (string-append ref " " (short-commit commit)))
    ([_ commit: commit] (short-commit commit))
    (else "not locked")))

;; Lists of strings as lines with aligned columns; [] is an empty line.
(def (display-table rows)
  (def (widths row result)
    (match row
      ([cell . rest]
       (cons (max (string-length cell) (if (pair? result) (car result) 0))
             (widths rest (if (pair? result) (cdr result) []))))
      (else result)))
  (def columns (foldl widths [] rows))
  (def (pad cell width)
    (string-append cell (make-string (- width (string-length cell)) #\space)))
  (for-each (lambda (row)
              (displayln (string-trim-right (string-join (map pad row columns) "  "))))
            rows))

(def (string-trim-right str)
  (let loop ((end (string-length str)))
    (if (and (> end 0) (char=? (string-ref str (1- end)) #\space))
      (loop (1- end))
      (substring str 0 end))))

;;; why

;; Print the paths to a package, or say why there are none and return #f.
(def (report-why pkg origins lock depend managed?)
  (def needed (all-dependencies (apply append (map cdr origins)) depend))
  (def locked (if lock (map car (pgetq packages: lock)) []))
  (def absent (filter (lambda (name) (not (depend name))) needed))
  (def matches
    (find-packages pkg (append needed (filter (lambda (name) (not (member name needed))) locked))))
  (def name (and (= (length matches) 1) (car matches)))
  (def (in-use name)
    (cond
     ((not (managed? name)) "linked or not from git")
     ((depend name) (locked-version (lock-entry lock name)))
     (else (string-append (locked-version (lock-entry lock name)) ", not installed"))))
  (def (path-rows path indent)
    (match path
      ([[name . ref] . rest]
       (cons [(string-append indent name) (or ref "any") (in-use name)]
             (path-rows rest (string-append indent "  "))))
      (else [])))
  ;; A label isn't a package, also if one has the same name.
  (def (origin-rows origin)
    (with ([label . direct] origin)
      (map (lambda (path)
             (if label
               (cons [label "" "in the workspace"] (path-rows path "  "))
               (path-rows path "")))
           (dependency-paths name direct depend))))
  (unless (null? absent)
    (warning "not installed, so what they depend on is unknown: " (string-join absent ", ")))
  (cond
   ((and name (member name needed))
    (display-table
     (cons ["PACKAGE" "WANTED" "IN USE"]
           (let loop ((rest (apply append (map origin-rows origins))))
             (match rest
               ([rows] rows)
               ([rows . rest] (append rows [[]] (loop rest)))
               (else [])))))
    #t)
   (else
    (displayln/err
     (cond
      ((> (length matches) 1)
       (string-append pkg " can be any of these; use the full name: " (string-join matches ", ")))
      ((pair? absent)
       (string-append "Found no dependency on " pkg ". Run gxpkg deps install, and try again"))
      (name
       (string-append "Nothing depends on " name ", but it is in gerbil.lock. Run gxpkg deps install"))
      (else
       (string-append pkg " is not a dependency of this project"))))
    #f)))

;; The packages that a full or short name can mean.
(def (find-packages pkg names)
  (if (member pkg names)
    [pkg]
    (filter (cut string-suffix? (string-append "/" pkg) <>) names)))

;; The names of all direct and indirect dependencies.
(def (all-dependencies direct depend)
  (let loop ((rest (map car direct)) (names []))
    (match rest
      ([name . rest]
       (if (member name names)
         (loop rest names)
         (loop (append rest (map car (or (depend name) []))) (cons name names))))
      (else (reverse names)))))

;; Each way from the project to a package, as a list of (name . ref). No
;; package is twice in a path, so a dependency cycle ends.
(def (dependency-paths target direct depend)
  ;; the packages that lead to the target; the others need no visit
  (def leading
    (let (names (all-dependencies direct depend))
      (let loop ((found [target]))
        (let (more (filter (lambda (name)
                             (and (not (member name found))
                                  (ormap (lambda (dep) (member (car dep) found))
                                         (or (depend name) []))))
                           names))
          (if (null? more) found (loop (append more found)))))))
  (def (paths deps visited)
    (def (from dep)
      (let (name (car dep))
        (cond
         ((equal? name target) [[dep]])
         ((or (member name visited) (not (member name leading))) [])
         (else (map (cut cons dep <>) (paths (or (depend name) []) (cons name visited)))))))
    (apply append (map from deps)))
  (paths direct []))

;;; outdated

(def (report-outdated lock managed? version clone-url)
  (def packages (pgetq packages: lock))
  (def linked (filter (lambda (entry) (not (managed? (car entry)))) packages))
  (def current 0)
  (def unknown [])

  ;; The row of a package that has something newer, or #f.
  (def (check entry)
    (let* ((name (car entry))
           (ref (pgetq ref: (cdr entry)))
           (locked (pgetq commit: (cdr entry)))
           (refs (remote-refs (clone-url name) ref))
           (commit (or (ref-commit refs ref locked)
                       (error (string-append "the repository has no " (or ref "default branch")))))
           (tags (newer-tags refs ref locked version)))
      (cond
       ((and (equal? commit locked) (null? tags))
        (set! current (1+ current))
        #f)
       (else
        [name (locked-version entry)
              (if (equal? commit locked) "same" (short-commit commit))
              (string-join tags " ")]))))

  (def rows
    (filter-map
     (lambda (entry)
       (with-catch
        (lambda (e)
          (warning "cannot check " (car entry) ": " (if (Error? e) (error-message e) e))
          (set! unknown (cons (car entry) unknown))
          #f)
        (cut check entry)))
     (filter (lambda (entry) (not (memq entry linked))) packages)))

  (unless (null? rows)
    (display-table (cons ["PACKAGE" "LOCKED" "UPDATE" "NEWER TAGS"] rows))
    (newline))
  (displayln "Up to date: " current
             ", outdated: " (length rows)
             ", not checked: " (+ (length unknown) (length linked)))
  (unless (null? linked)
    (displayln "Linked or not from git, so not checked: " (string-join (map car linked) ", "))))

;; The default branch, the tags and a branch of a repository, without a clone.
(def (remote-refs url ref)
  (def status 0)
  ;; A server asks for a password if the repository doesn't exist.
  (def no-prompt
    (if (getenv "GIT_TERMINAL_PROMPT" #f) [] ["env" "GIT_TERMINAL_PROMPT=0"]))
  (def output
    (run-process [no-prompt ... "git" "ls-remote" "--" url "HEAD" "refs/tags/*"
                  (if ref [(string-append "refs/heads/" ref)] []) ...]
                 stderr-redirection: #t
                 check-status: (lambda (exit-status _) (set! status exit-status))))
  (def lines (string-split (if (string? output) output "") #\newline))
  (unless (zero? status)
    (error (or (find (cut string-prefix? "fatal: " <>) lines) "git ls-remote failed")))
  (parse-refs lines))

;; A table from the name of a ref to its commit. An annotated tag is an object
;; of its own; its commit is in another line, where the name ends in ^{}.
(def (parse-refs lines)
  (def refs (make-hash-table))
  (def peeled (make-hash-table))
  (for-each
   (lambda (line)
     (let (tab (string-index line #\tab))
       (when (and tab (commit-id? (substring line 0 tab)))
         (let ((commit (substring line 0 tab))
               (name (substring line (1+ tab) (string-length line))))
           (if (string-suffix? "^{}" name)
             (hash-put! peeled (string-trim-suffix "^{}" name) commit)
             (hash-put! refs name commit))))))
   lines)
  (hash-for-each (lambda (name commit) (hash-put! refs name commit)) peeled)
  refs)

;; What deps update chooses for a ref: see store-find in store.ss.
(def (ref-commit refs ref locked)
  (cond
   ((not ref) (hash-get refs "HEAD"))
   ((commit-id? ref) ref)
   ((hash-get refs (string-append "refs/tags/" ref)))
   ((hash-get refs (string-append "refs/heads/" ref)))
   ;; an abbreviated commit
   ((and (commit-prefix? ref) (string-prefix? ref locked)) locked)
   (else #f)))

;; The version tags greater than the locked one, the greatest first. A package
;; locked at a branch or a commit has the version of the tags of that commit,
;; if any; without one there is nothing to compare.
(def (newer-tags refs ref locked version)
  (def tags
    (filter-map
     (lambda (name)
       (and (string-prefix? "refs/tags/" name)
            (let (tag (string-trim-prefix "refs/tags/" name))
              (alet (numbers (version tag)) (cons tag numbers)))))
     (hash-keys refs)))
  (def (newer? a b) (version<? (cdr b) (cdr a)))
  (def current
    (or (and ref (version ref))
        (match (list-sort newer?
                          (filter (lambda (tag)
                                    (equal? (hash-get refs (string-append "refs/tags/" (car tag)))
                                            locked))
                                  tags))
          ([[_ . numbers] . _] numbers)
          (else #f))))
  (if current
    (map car (list-sort newer? (filter (lambda (tag) (version<? current (cdr tag))) tags)))
    []))

;; Missing numbers are zero: v1 is v1.0.
(def (version<? a b)
  (and (or (pair? a) (pair? b))
       (let ((x (if (pair? a) (car a) 0))
             (y (if (pair? b) (car b) 0)))
         (or (< x y)
             (and (= x y)
                  (version<? (if (pair? a) (cdr a) []) (if (pair? b) (cdr b) [])))))))
