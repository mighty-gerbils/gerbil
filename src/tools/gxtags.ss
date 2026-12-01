;;; -*- Gerbil -*-
;;; © vyzo
;;; Generate emacs/vim TAGS from gerbil sources
;;; only exported symbols are tagged.
;;; Usage: gxtags [-a] [-o tags-file] file-or-directory ...

(import :gerbil/expander
        (only-in :gerbil/runtime/init gerbil-load-expander!)
        (only-in :gerbil/compiler/base ast-case available-build-cores)
        (only-in :gerbil/core/expander syntax)
        :std/cli/getopt
        :std/io/tempfile
        (only-in :std/misc/process run-process/batch)
        (only-in :std/list/list delete-duplicates/hash take drop)
        :std/string/utf8
        :std/sync/wg
        ./env)
(export main make-tags)

(def (main . args)
  => :void
  (call-with-getopt gxtags-main args
    program: "gxtags"
    help: "generate emacs/vim tags for Gerbil code"
    global-env-flag
    (flag 'append "-a"
      help: "append to existing tag file")
    (option 'output "-o" default: "TAGS"
      help: "explicit name of file for tag table")
    (option 'format "-t" "--tag-format"
      help: "TAGS index format; emacs or vim; uses the GERBIL_TAGS_FORMAT environment variable, with default value of emacs if it is not set"
      value: string->symbol
      default: (string->symbol (getenv "GERBIL_TAGS_FORMAT" "emacs")))
    (rest-arguments 'input
      help: "source file or directory")))

(def (gxtags-main (opt : HashTable))
  => :void
  (setup-local-env! opt)
  (let ((inputs (let (xs (hash-ref opt 'input []))
                  (if (null? xs) ["."] xs)))
        (output (hash-get opt 'output))
        (append? (hash-get opt 'append))
        (format (hash-get opt 'format))
        (jobs (max 1 (available-build-cores))))
    (if (= jobs 1)
      (make-tags inputs output append? format)
      (make-tags/parallel inputs output append? format jobs))))

(def current-tags-path
  (make-parameter #f))
(def current-tags-format
  (make-parameter #f))

(def (make-tags (inputs : :list) (tagfile : :string)
                (append? : :boolean := #f) (format : :symbol := 'emacs))
  => :void
  (gerbil-load-expander!)
  (let* ((registry __module-registry)
         (saved (hash-copy registry)))
    (unwind-protect
      (make-tags/context inputs tagfile append? format)
      (restore-tag-registry! registry saved))))

(def (restore-tag-registry! (registry : HashTable) (saved : HashTable))
  => :void
  (hash-clear! registry)
  (hash-for-each
    (lambda (key value)
      (hash-put! registry key value))
    saved))

(def (make-tags/context (inputs : :list) (tagfile : :string)
                        (append? : :boolean) (format : :symbol))
  => :void
  ;; Validate before opening the destination so a bad format cannot truncate it.
  (unless (memq format '(emacs vim))
    (error "unknown TAGS index format" format))
  (parameterize ((current-tags-format format))
    (call-with-output-file [path: tagfile append: append?]
      (lambda (output)
        (parameterize ((current-tags-path (path-normalize tagfile)))
          (for-each (cut tag-input <> output) inputs)))))
  (when (eq? format 'vim)
    (sort-tags! tagfile)))

(def (file-directory? (path : :string))
  => :boolean
  (eq? (file-type path) 'directory))

(def (tag-input (input : :string) (output : :character-port))
  => :void
  (walk-tag-input input (cut tag-source-file <> output)))

(def (walk-tag-input (input : :string) (visit : :procedure))
  => :void
  (cond
   ((not (file-exists? input)) (error "No such file or directory" input))
   ((not (file-directory? input)) (visit input))
   (else
    (for-each
      (lambda (file)
        (let (path (path-expand file input))
          (when (or (file-directory? path)
                    (member (path-extension path) '(".ss" ".ssi")))
            (walk-tag-input path visit))))
      (list-sort string<? (directory-files input))))))

(def (make-tags/parallel (inputs : :list) (tagfile : :string)
                         (append? : :boolean) (format : :symbol) (jobs : :integer))
  => :void
  ;; Because module expansion mutates a process-wide registry, run bounded
  ;; worker subprocesses on small file chunks and concatenate their outputs in
  ;; deterministic source order.
  (unless (memq format '(emacs vim))
    (error "unknown TAGS index format" format))
  (def sources [])
  (for-each (cut walk-tag-input <> (lambda (path) (set! sources (cons path sources)))) inputs)
  (set! sources (reverse sources))
  (def worker (path-expand "~~bin/gxtags"))
  (if (or (< (length sources) 2) (not (file-exists? worker)))
    (make-tags sources tagfile append? format)
    (let* ((count (length sources))
           (workers (min jobs count))
           (width (min 64 (quotient (+ count workers -1) workers)))
           (root (create-temporary-directory
                  [path: (path-expand "gxtags-workers" (current-temporary-directory))
                   permissions: #o700])))
      (unwind-protect
        (let ()
          (def chunks
            (let loop ((remaining sources) (index 0) (acc []))
              (if (null? remaining)
                (reverse acc)
                (let* ((size (min width (length remaining)))
                       (out (path-expand (string-append (number->string index) ".tags") root)))
                  (loop (drop remaining size) (fx1+ index)
                        (cons (cons (take remaining size) out) acc))))))
          (def worker-env
            (cons "GERBIL_BUILD_CORES=1"
                  (map (lambda (entry) (string-append (car entry) "=" (cdr entry)))
                       (filter (lambda (entry) (not (string=? (car entry) "GERBIL_BUILD_CORES")))
                               (get-environment-variables)))))
          (def mx (make-mutex 'gxtags-parallel))
          (def first-error? #f)
          (def first-error #f)
          (def wg (make-wg (min workers (length chunks))))
          (for-each
            (lambda (chunk)
              (wg-add! wg
                (lambda ()
                  (with-catch
                    (lambda (exn)
                      (with-lock mx
                        (lambda ()
                          (unless first-error?
                            (set! first-error? #t)
                            (set! first-error exn)))))
                    (lambda ()
                      (unless (with-lock mx (lambda () first-error?))
                        (run-process/batch
                          [worker "--global-env"
                           "-o" (cdr chunk) "-t" (symbol->string format)
                           "--" (car chunk) ...]
                          environment: worker-env)))))))
            chunks)
          (wg-wait! wg)
          (when first-error? (raise first-error))
          (call-with-output-file [path: tagfile append: append?]
            (lambda (output)
              (for-each
                (lambda (chunk) (display (read-file-string (cdr chunk)) output))
                chunks)))
          (when (eq? format 'vim) (sort-tags! tagfile)))
        (delete-file-or-directory root #t)))))

(def (tag-source-file (filename : :string) (output : :character-port))
  => :void
  ;; Release expanded source ASTs after each file while keeping compiled .ssi
  ;; interfaces cached for the remainder of the scan.
  (let* ((registry __module-registry)
         (saved (hash-copy registry)))
    (unwind-protect
      (tag-source-file/context filename output)
      (begin
        (hash-for-each
          (lambda (key value)
            (when (and (module-context? value)
                       (string? (module-context-path value))
                       (equal? (path-extension (module-context-path value)) ".ssi"))
              (hash-put! saved key value)))
          registry)
        (restore-tag-registry! registry saved)))))

(def (tag-source-file/context (filename : :string) (output : :character-port))
  => :void
  (cond
   ((try-import-module filename)
    => (lambda (ctx)
         (displayln "TAG " filename)
         (force-output)
         (let (xtab (make-hash-table-eq)) ; binding-id -> [export-name ...]
          (for-each
            (lambda (xport)
              (let (bind (core-resolve-module-export xport))
                (hash-update! xtab (binding-id bind)
                              (cut cons (module-export-name xport) <>)
                              [])))
            (module-context-export ctx))
          (write-tags (module-tags ctx xtab) filename output))))
   (else
    (displayln "SKIP " filename))))

(def (module-tags (ctx : module-context) (xtab : HashTable))
  => :list
  (def tags [])

  (def loc #f)

  (defrules with-loc ()
    ((_ stx body rest ...)
     (let (K (lambda () body rest ...))
       (let (new-loc (stx-source stx))
         (if new-loc
           (let (save-loc loc)
             (set! loc new-loc)
             (K)
             (set! loc save-loc))
           (K))))))

  (def (tag! (eid : :symbol) (name : :symbol))
    => :void
    (set! tags
      (cons [eid name loc] tags)))

  (def (tag-e (stx : :t))
    => :void
    (with-loc stx
      (ast-case stx (%#begin
                     %#begin-syntax
                     %#define-values
                     %#define-syntax
                     %#extern
                     %#module)
        ((%#begin expr ...)
         (for-each tag-e #'(expr ...)))
        ((%#begin-syntax expr ...)
         (parameterize ((current-expander-phi (fx1+ (current-expander-phi))))
           (for-each tag-e #'(expr ...))))
        ((%#define-values (id ...) _)
         (for-each tag-def (filter values #'(id ...))))
        ((%#define-syntax id _)
         (tag-def #'id))
        ((%#extern decl ...)
         (for-each tag-decl #'(decl ...)))
        ((%#module id expr ...)
         (let ((eid (binding-id (resolve-identifier #'id)))
               (ctx (syntax-local-e #'id)))
           ;; this only tags bindings if they are exported by the parent
           ;; module; this works well for prelude-style module structures
           ;; but doesn't tag bindings reachable because the module itself
           ;; is exported
           ;; TODO if the module is exported, add module's exports to the
           ;;      tag table
           (parameterize ((current-expander-context ctx))
             (tag-name! eid)
             (for-each tag-e #'(expr ...)))))
        (_ (void)))))

  (def (tag-def (id : :t))
    => :void
    (with-loc id
      (tag-name! (binding-id (resolve-identifier id)))))

  (def (tag-decl (decl : :t))
    => :void
    (ast-case decl ()
      ((id eid)
       (with-loc #'id
         (tag-name! (stx-e #'eid))))))

  (def (tag-name! (eid : :symbol))
    => :void
    (alet (names (hash-get xtab eid))
      (for-each
        (lambda (name)
          (tag! eid name))
        (delete-duplicates/hash names
                                table: (make-hash-table-eq)
                                from-end?: #t))))

  (let (stx (module-context-code ctx))
    ;; also tag the module id itself with library prefix
    (let* ((id (expander-context-id ctx))
           (gid (make-symbol ":" id)))
      (with-loc stx
        (tag! 'module gid)))
    (parameterize ((current-expander-context ctx)
                   (current-expander-phi 0))
      (tag-e stx))
    (reverse! tags)))

(def (write-tags (tags : :list) (filename : :string) (output : :character-port))
  => :void
  (case (current-tags-format)
    ((emacs) (write-tags/emacs tags filename output))
    ((vim)   (write-tags/vim tags filename output))
    (else    (error "unexpected TAGS index format" (current-tags-format)))))

(def (write-tags/emacs (tags : :list) (filename : :string) (output : :character-port))
  => :void
  (let* ((lines (read-file-string-list filename))
         (lines (if (null? lines)
                  '#("") ; empty module, need an anchor
                  (list->vector lines)))
         (offsets (file-line-offsets filename))
         (tmp (open-output-string))
         (filepath (path-normalize filename))
         (out-of-file-tags []))
    (for-each
      (lambda (tag)
        (with ([_ name loc] tag)
          (let (path (source-location-path loc))
            (cond
             ((or (equal? path filepath) (not path))
              (let* ((line (source-location-line loc))
                     (anchor (vector-ref lines (fx1- line)))
                     (offset (vector-ref offsets (fx1- line))))
                (write-string anchor tmp)
                (write-char #\x7f tmp)
                (display name tmp)
                (write-char #\x01 tmp)
                (display line tmp)
                (write-char #\, tmp)
                (display offset tmp)
                (newline tmp)))
             (else
              (set! out-of-file-tags
                (cons tag out-of-file-tags)))))))
      tags)
    (let* ((str (get-output-string tmp))
           (len (string-utf8-length str)))
      (write-char #\x0c output)
      (newline output)
      (write-string filepath output)
      (write-char #\, output)
      (display len output)
      (newline output)
      (write-string str output)
      (unless (null? out-of-file-tags)
        (let* ((tags (reverse! out-of-file-tags))
               (path (source-location-path (caddar tags)))
               (filename (path-normalize path #t)))
          (write-tags/emacs tags filename output))))))

(def (write-tags/vim (tags : :list) (filename : :string) (output : :character-port))
  => :void
  (let (filename (path-normalize filename))
    (for-each
      (lambda (tag)
        (with ([_ name loc] tag)
          (display name output)
          (display #\tab output)
          (display filename output)
          (display #\tab output)
          (display (source-location-line loc) output)
          (newline output)))
      tags)))

(def +nl+
  (char->integer #\newline))

(def (file-line-offsets (filename : :string))
  => :vector
  (call-with-input-file filename
    (lambda (inp)
      (let lp ((i 0) (offs [0]))
        (let (next (read-u8 inp))
          (cond
           ((eof-object? next)
            (list->vector (reverse! offs)))
           ((eq? next +nl+)
            (let (i+1 (fx1+ i))
              (lp i+1 (cons i+1 offs))))
           (else
            (lp (fx1+ i) offs))))))))

(def (source-location-line (locat : :t))
  => :fixnum
  (if (##locat? locat)
    (let (filepos (##position->filepos (##locat-start-position locat)))
      (fx1+ (##filepos-line filepos)))
    1))

(def (try-import-module (filename : :string))
  => :t
  (try
   (import-module filename)
   (catch (e) #f)))

(def (sort-tags! (tagfile : :string))
  => :void
  (let* ((tmp (make-temporary-file-name "TAGS"))
         (lines (read-file-string-list tagfile))
         (sorted (list-sort string<? lines)))
    (unwind-protect
      (begin
        (write-file-string-list tmp sorted)
        (move-file tmp tagfile))
      (clear-temporary-file! tmp))))
