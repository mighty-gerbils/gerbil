;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Available memory from Linux accounting or native Darwin/BSD VM statistics
(import :std/error
        :std/string/misc)
(export available-memory)

(cond-expand
  (linux (begin))
  (else (import ./memory-native)))

;; A snapshot, not a reservation. Unsupported platforms and layouts raise errors;
;; no total-RAM fallback. Cgroup namespaces may conceal tighter ancestor limits.
;; Cgroups charge the page cache; reclaimable? doesn't count it as used.
(def (available-memory (reclaimable? : :boolean := #f))
  => :integer
  (cond-expand
    (linux (linux-available-memory memory-read-file reclaimable?))
    (else (native-available-memory))))

;; Only ENOENT is optional; permission and other IO failures propagate.
(def (memory-read-file (path      : :string)
                      (optional? : :boolean := #f))
  => (Maybe :string)
  (with-catch
   (lambda (e)
     (if (and optional? (no-such-file-or-directory-exception? e)) #f (raise e)))
   (lambda ()
     (call-with-input-file path
       (lambda (port)
         (let (text (read-line port #f))
           (if (eof-object? text) "" text)))))))

;; Kernel counters are decimal bytes (or KiB in meminfo), not Scheme numbers.
(def (memory-natural (text : :string))
  => :integer
  (let* ((text (string-trim text))
         (n (string->number text)))
    (unless (and (exact-integer? n) (>= n 0)
                 (positive? (string-length text))
                 (string-every (lambda (c) (char<=? #\0 c #\9)) text))
      (raise-io-error available-memory "Invalid memory counter" text))
    n))

(def (memory-words (line : :string))
  => List
  (filter (lambda (word) (not (equal? word "")))
          (string-split (string-substitute-char line #\space #\tab) #\space)))

;; Reject escaped and noncanonical paths rather than misresolve kernel metadata.
(def (memory-path! (path : :string))
  => :void
  (unless (and (string-prefix? "/" path)
               (not (string-index path #\\))
               (not (member ".." (string-split path #\/)))
               (not (member "." (string-split path #\/)))
               (not (string-contains path "//"))
               (or (equal? path "/") (not (string-suffix? "/" path))))
    (raise-io-error available-memory "Unsupported cgroup path" path)))

;; Bytes of files in the page cache, from the hierarchical counters of memory.stat.
(def (memory-file-cache (text : :string) (v2? : :boolean))
  => :integer
  (let (names (if v2?
                '("inactive_file" "active_file")
                '("total_inactive_file" "total_active_file")))
    (def total 0)
    (for-each
     (lambda (line)
       (let (words (memory-words line))
         (when (and (= (length words) 2) (member (car words) names))
           (set! total (+ total (memory-natural (cadr words)))))))
     (string-split text #\newline))
    (:- total :integer)))

;; File-reader injection is private: fixtures exercise the real parser and walk.
;; v1 memory membership takes precedence over v2 on hybrid systems.
(def (linux-available-memory (read-file : :procedure)
                             (reclaimable? : :boolean := #f))
  => :integer
  (def (fail)
    (raise-io-error available-memory "Unsupported or malformed memory accounting layout"))
  (def available #f)
  (for-each
   (lambda (line)
     (when (string-prefix? "MemAvailable:" line)
       (let (words (memory-words line))
         (unless (and (not available) (= (length words) 3) (equal? (caddr words) "kB"))
           (fail))
         (set! available (* 1024 (memory-natural (cadr words)))))))
   (string-split (read-file "/proc/meminfo") #\newline))
  (unless available (fail))
  (let* ((memberships
          (map (lambda (line)
                 (let (fields (string-split line #\:))
                   (unless (= (length fields) 3) (fail))
                   fields))
               (filter (lambda (line) (not (equal? line "")))
                       (string-split (read-file "/proc/self/cgroup") #\newline))))
         (v1 (find (lambda (fields)
                     (member "memory" (string-split (cadr fields) #\,)))
                   memberships))
         (membership (or v1 (find (lambda (fields)
                                   (and (equal? (car fields) "0")
                                        (equal? (cadr fields) "")))
                                 memberships)))
         (v2? (not v1))
         (mounts (map memory-words
                      (string-split (read-file "/proc/self/mountinfo") #\newline))))
    (unless membership (fail))
    (let* ((path (caddr membership))
           (mount
            (find
             (lambda (fields)
               (let (suffix (member "-" fields))
                 (and (>= (length fields) 10) suffix (= (length suffix) 4)
                      (equal? (list-ref fields 3) "/")
                      (if v2?
                        (equal? (cadr suffix) "cgroup2")
                        (and (equal? (cadr suffix) "cgroup")
                             (member "memory" (string-split (cadddr suffix) #\,)))))))
             mounts)))
      (memory-path! path)
      ;; Subtree mounts can conceal tighter ancestor limits.
      (unless mount (fail))
      (let (base (list-ref mount 4))
        (memory-path! base)
        (let loop ((path path))
          ;; The actual v2 root has no limit file, but a namespace root can.
          (let* ((dir (string-append (if (equal? base "/") "" base)
                                     (if (equal? path "/") "" path)))
                 (limit-path (string-append dir
                               (if v2? "/memory.max" "/memory.limit_in_bytes")))
                 (text (if (and v2? (equal? path "/"))
                         (read-file limit-path #t)
                         (read-file limit-path))))
            (when text
              (let (limit (string-trim text))
                (unless v2?
                  (unless (= (memory-natural
                              (read-file (string-append dir "/memory.use_hierarchy"))) 1)
                    (fail)))
                (unless (and v2? (equal? limit "max"))
                  (let ((limit (memory-natural limit))
                        (used (memory-natural
                               (read-file (string-append dir
                                            (if v2? "/memory.current" "/memory.usage_in_bytes")))))
                        (cache (if reclaimable?
                                 (memory-file-cache
                                  (read-file (string-append dir "/memory.stat")) v2?)
                                 0)))
                    (set! available
                      (min available (max 0 (- limit (max 0 (- used cache)))))))))))
          (unless (equal? path "/")
            (let (slash (string-index-right path #\/))
              (loop (if (fxzero? slash) "/" (substring path 0 slash)))))))))
  (:- available :integer))
