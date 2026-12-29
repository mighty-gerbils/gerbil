;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Workspaces: several packages that are developed together
(import :std/error)
(export find-workspace workspace-members read-manifest valid-pkg-name?
        member-directory member-name member-depend)

;; The gerbil.pkg at the root has workspace: with the directories of the members,
;; relative to it. "libs/*" is each directory in libs that has a gerbil.pkg.
;; All members use the .gerbil and the gerbil.lock of the root.

(def (read-manifest dir)
  (let (plist (call-with-input-file (path-expand "gerbil.pkg" dir) read))
    (cond
     ((eof-object? plist) [])
     ((list? plist) plist)
     (else (error "Invalid gerbil.pkg; expected a property list" dir)))))

;; Package names are paths below the package directory.
(def (valid-pkg-name? pkg)
  (and (string? pkg)
       (not (string-empty? pkg))
       (not (memv (string-ref pkg 0) '(#\/ #\~)))
       (not (char=? (string-ref pkg (fx1- (string-length pkg))) #\/))
       (not (string-index pkg #\\))
       (andmap (lambda (part) (not (member part '("" "." ".."))))
               (string-split pkg #\/))))

(def (manifest? dir)
  (file-exists? (path-expand "gerbil.pkg" dir)))

;; Absolute, without a / at the end, except for the root of the file system. On Windows
;; C: isn't the root of the drive, but its current directory.
(def (directory-path dir)
  (let* ((path (path-normalize dir))
         (stripped (path-strip-trailing-directory-separator path)))
    (if (equal? stripped (path-volume path)) path stripped)))

;; What path-normalize puts between the directories.
(def directory-separator
  (cond-expand
    (windows "\\")
    (else "/")))

(def (parent-directory path)
  (directory-path (path-directory path)))

;; A member is [directory name depend], where the directory is relative to the root
;; and the name is #f, or what other packages have in their depend:.
(def (member-directory member) (car member))
(def (member-name member) (cadr member))
(def (member-depend member) (caddr member))

(def (workspace-members root)
  (def (read-member dir)
    (let* ((plist (read-manifest (path-expand dir root)))
           (name (pgetq name: plist))
           (depend (pgetq depend: plist [])))
      ;; what follows an @ in depend: is a version
      (unless (or (not name) (and (valid-pkg-name? name) (not (string-index name #\@))))
        (error "Invalid name: in gerbil.pkg" dir name))
      (unless (and (list? depend) (andmap string? depend))
        (error "Invalid depend: in gerbil.pkg; expected a list of strings" dir depend))
      [dir name depend]))
  (let* ((dirs (workspace-directories root))
         (members (map read-member dirs)))
    (let loop ((rest members) (names []))
      (match rest
        ([[dir name _] . rest]
         (when (and name (member name names))
           (error "Two packages of the workspace have the same name" name))
         ;; a package is a link, so the other one would be in its source
         (for-each (lambda (other)
                     (when (and name other
                                (or (string-prefix? (string-append name "/") other)
                                    (string-prefix? (string-append other "/") name)))
                       (error "The name of a package in the workspace is below that of another"
                         name other)))
                   names)
         (loop rest (cons name names)))
        (else members)))))

;; The directories of the members. This decides who is one, for workspace-members and
;; for find-workspace: a member is really below the root, also if there are links in
;; its path, and its gerbil.pkg has the owner of the one of the root. Unless strict?,
;; mistakes are left out.
(def (workspace-directories root (strict? #t))
  (def real-root (directory-path root))
  (def owner (file-owner (path-expand "gerbil.pkg" root)))
  (def (real-path dir) (directory-path (path-expand dir root)))
  (def (reject message dir)
    (and strict? (error message root dir)))
  (def (inside? dir)
    (let (path (real-path dir))
      (or (and (not (equal? path real-root))
               (string-prefix? (if (string-suffix? directory-separator real-root)
                                 real-root
                                 (string-append real-root directory-separator))
                               path))
          (reject "A directory in workspace: is outside of the workspace" dir))))
  (def (trusted? dir)
    (and (inside? dir)
         (or (= owner (file-owner (path-expand "gerbil.pkg" (path-expand dir root))))
             (reject "The gerbil.pkg of a package in the workspace has another owner" dir))))
  (def (expand pattern)
    (cond
     ((not (valid-pattern? pattern))
      (if strict?
        (error "Invalid directory in workspace:" root pattern)
        []))
     ((string-suffix? "/*" pattern)
      (let* ((parent (substring pattern 0 (- (string-length pattern) 2)))
             (path (path-expand parent root)))
        (if (and (file-exists? path) (inside? parent))
          (filter (lambda (dir) (and (manifest? (path-expand dir root)) (trusted? dir)))
                  (map (lambda (name) (string-append parent "/" name))
                       (list-sort string<? (directory-files path))))
          [])))
     ((manifest? (path-expand pattern root)) (if (trusted? pattern) [pattern] []))
     (strict? (error "No gerbil.pkg in a directory of the workspace" root pattern))
     (else [])))
  (let (patterns (pgetq workspace: (read-manifest root) []))
    (unless (list? patterns)
      (error "Invalid workspace: in gerbil.pkg; expected a list of directories" root))
    ;; each once, also if a link has it too
    (let loop ((rest (apply append (map expand patterns))) (dirs []) (paths []))
      (match rest
        ([dir . rest]
         (let (path (real-path dir))
           (if (member path paths)
             (loop rest dirs paths)
             (loop rest (cons dir dirs) (cons path paths)))))
        (else (reverse dirs))))))

(def (valid-pattern? pattern)
  (and (string? pattern)
       (not (string-empty? pattern))
       (andmap (lambda (part) (not (member part '("" "." ".." "~"))))
               (string-split pattern #\/))))

;; The root of the workspace that a package directory is in, or #f. It can be the
;; root itself. A gerbil.pkg of another user further up, as in /tmp, is not
;; trusted to say where libraries come from.
(def (find-workspace dir)
  (let* ((here (directory-path dir))
         (owner (and (manifest? here) (file-owner (path-expand "gerbil.pkg" here)))))
    (and owner
         (let loop ((root here))
           (cond
            ((and (manifest? root)
                  (= owner (file-owner (path-expand "gerbil.pkg" root)))
                  (workspace-of? root here))
             root)
            (else
             (let (parent (parent-directory root))
               (and (not (equal? parent root)) (loop parent)))))))))

(def (file-owner path)
  (file-info-owner (file-info path)))

;; Mistakes in a gerbil.pkg further up must not get in the way of a package that
;; isn't in that workspace. Those that are get the error from workspace-members.
(def (workspace-of? root here)
  (with-catch
   (lambda (_) #f)
   (lambda ()
     (and (pgetq workspace: (read-manifest root))
          (or (equal? root here)
              (ormap (lambda (dir) (equal? (directory-path (path-expand dir root)) here))
                     (workspace-directories root #f)))
          #t))))
