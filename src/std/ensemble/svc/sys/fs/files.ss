;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; FS roots, path resolution, and atomic upload destinations
(import :std/error
        :std/interface
        :std/io
        :std/os/fcntl
        :std/ensemble/server/config
        :std/ensemble/svc/proto/data
        ./interface)
(export #t)

(def fs-staging-prefix ".fs-upload-")

(defclass fs-root
  ((name      : :string)
   (directory : :string)
   (read-only : :boolean))
  final: #t)

(def (fs-open-roots (config : FSConfig))
  => (List fs-root)
  (let (names [])
    (map
     (lambda ((entry :- FSRootConfig))
       (when (or (string-empty? entry.name) (member entry.name names))
         (raise-bad-argument new-fs-params "distinct nonempty root name" entry.name))
       (set! names (cons entry.name names))
       (let (directory (path-strip-trailing-directory-separator
                        (path-normalize (or entry.directory (server-share-path)))))
         (unless entry.read-only (create-directory* directory))
         (unless (eq? (file-info-type (file-info directory #f)) 'directory)
           (raise-bad-argument new-fs-params "root directory" entry.name))
         (fs-root name: entry.name directory: directory read-only: entry.read-only)))
     config.roots)))

(def (fs-find-root (roots : (List fs-root))
                   (name  : :string))
  => (:- fs-root)
  (or (find (lambda ((root :- fs-root)) (string=? name root.name)) roots)
      (raise-bad-argument FS "configured root name" name)))

;; Names from clients and from directories are literal. path-expand would give
;; a leading ~ a meaning, also with an origin.
(def (fs-join (directory : :string) (name : :string))
  => :string
  (string-append directory "/" name))

;; Local services sharing a root must coordinate directory mutation. These checks
;; reject client traversal/symlinks, not adversarial concurrent OS namespace edits.
(def (fs-path (root : fs-root)
              (path : :string)
              write: (write? : :boolean := #f))
  => :string
  (when (and write? root.read-only)
    (raise-contract-violation FS "read-only root" root.name))
  (when (and write? (string-empty? path))
    (raise-contract-violation FS "cannot modify the configured root" root.name))
  (let (parts (if (string-empty? path) [] (string-split path #\/)))
    (for-each
     (lambda (part)
       (when (or (member part '("" "." ".."))
                 (string-prefix? fs-staging-prefix part))
         (raise-bad-argument FS "relative file path" path)))
     parts)
    (let loop ((base root.directory :- :string) (parts parts)) => :string
      (when (file-exists? base #f)
        (unless (eq? (file-info-type (file-info base #f)) 'directory)
          (raise-contract-violation FS "path parent is not a directory" path)))
      (match parts
        ([] base)
        ([part] (fs-join base part))
        ([part . rest] (loop (fs-join base part) rest))))))

(def (fs-entry (name : :string)
               (path : :string))
  => FSEntry
  (let* ((info (file-info path #f))
         (kind (case (file-info-type info)
                 ((regular) 'file)
                 ((directory) 'directory)
                 ((symbolic-link) 'symlink)
                 (else (raise-bad-argument FS "regular file, directory, or symlink" name)))))
    (FSEntry name: name kind: kind size: (file-info-size info)
             modified: (time->seconds (file-info-last-modification-time info)))))

(def (fs-regular! (path : :string))
  => :void
  (unless (eq? (file-info-type (file-info path #f)) 'regular)
    (raise-bad-argument FS "regular file" path)))

(def (fs-list-files (root  : fs-root)
                    (path  : :string)
                    (limit : :fixnum))
  => List
  (let (directory (fs-path root path))
    (unless (eq? (file-info-type (file-info directory #f)) 'directory)
      (raise-bad-argument FS.list "directory" path))
    (let (port (open-directory [path: directory ignore-hidden: 'dot-and-dot-dot]))
      (unwind-protect!
        (let loop ((entries []) (count 0))
          (let (name (read port))
            (cond
             ((eof-object? name) (reverse! entries))
             ((string-prefix? fs-staging-prefix name) (loop entries count))
             ((and (fxpositive? limit) (fx>= count limit))
              (raise-io-error FS.list "directory entry limit exceeded" limit: limit))
             (else
              (loop (cons (fs-entry name (fs-join directory name)) entries) (fx1+ count))))))
        (close-port port)))))

;; Not delete-file-or-directory, which expands the names of the entries.
(def (fs-delete-path (path      : :string)
                     (recursive : :boolean))
  => :void
  (if (eq? (file-info-type (file-info path #f)) 'directory)
    (begin
      (when recursive
        (for-each
         (lambda ((name :- :string)) (fs-delete-path (fs-join path name) #t))
         (directory-files [path: path ignore-hidden: 'dot-and-dot-dot])))
      (delete-directory path))
    (delete-file path)))

(defclass fs-upload
  ((root        : fs-root)
   (relative    : :string)
   (destination : :string)
   (temporary   : :string)
   (output      : Writer)
   (closed      : :boolean := #f))
  final: #t)

(def (new-fs-upload (root : fs-root)
                    (path : :string))
  => DataReceiver
  (let* ((destination (fs-path root path write: #t))
         (temporary (parameterize ((current-temporary-directory (path-directory destination)))
                      (make-temporary-file-name fs-staging-prefix))))
    (when (file-exists? destination #f) (fs-regular! destination))
    (DataReceiver
     (fs-upload root: root relative: path destination: destination temporary: temporary
                output: (open-file-writer temporary flags: (fxior O_CREAT O_EXCL) mode: #o600)))))

(def (fs-upload-commit! (self : fs-upload))
  => :void
  (fs-path self.root self.relative write: #t)
  (when (file-exists? self.destination #f) (fs-regular! self.destination))
  (rename-file self.temporary self.destination #t))

(def (fs-upload-close (self : fs-upload))
  => :void
  (unless self.closed
    (set! self.closed #t)
    (unwind-protect!
      (self.output.close)
      (when (file-exists? self.temporary #f) (delete-file self.temporary)))))

(implement Closer fs-upload
  (close __fs-upload-close))
(implement DataReceiver fs-upload
  (writer (lambda (self) self.output))
  (commit! __fs-upload-commit!))
