;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; tests for :std/C/import. It needs a C compiler and zlib.
(import :std/C/import
        :std/ffi/pointer
        :std/error
        :std/test
        (only-in :gerbil/expander current-compilation-target)
        (only-in :std/misc/process run-process))
(import (c "zlib.h" link: "-lz")
        (only-in (c "string.h") strlen strstr)
        (prefix-in (only-in (c "stdlib.h") atoi strtol getenv RAND_MAX) c-)
        (prefix-in (only-in (c "math.h" link: "-lm") cos pow M_PI HUGE_VAL) c-)
        (prefix-in (only-in (c "stdint.h") INT64_MIN UINT64_MAX) c-)
        (prefix-in (only-in (c "errno.h") ENOENT EDEADLK) c-)
        (prefix-in (only-in (c "limits.h") INT_MAX PATH_MAX) c-))
(export import-test test-setup! test-cleanup!)

(def directory #f)
(def user-path #f)

(def (test-setup!)
  (set! directory (create-temporary-directory (path-expand "gerbil-c-test-" (getenv "TMPDIR" "/tmp"))))
  ;; the modules of these headers don't belong in the cache of the user
  (set! user-path (getenv "GERBIL_PATH" #f))
  (setenv "GERBIL_PATH" directory)
  (write-file "own.h" #<<END
#include "umbrella-part.h"
enum color { RED, GREEN = 5, BLUE };
#define ANSWER 42
#define NEGATIVE (-ANSWER)
#define BIG 0xffffffffffffffffULL
#define MASK (1 << GREEN | RED)
#define RATIO 1.5
#define NAME "own" "er"
#define EMPTY
#define SQUARE(x) ((x) * (x))
#define BIT(n) (1u << (n))
#define FLAG BIT(3)
#define FLAGS (FLAG | BIT(0))
#define SIZED(t) (sizeof(t) * 2)
#define OF_PAIR SIZED(struct pair)
#define OF_NOTHING SIZED(struct nowhere)
#define UNDECLARED SIZED(nowhere_t)
#define CALLED BIT(triple(1))
#define NOT_A_VALUE do { } while (0)
#define LIMIT ((struct thing *)0)
#define thrice triple
typedef struct thing { int n; } thing;
struct pair { int a, b; };
static inline int triple(int x) { return 3 * x; }
static inline thing *new_thing(int n) { static thing t; t.n = n; return &t; }
static inline int thing_n(const thing *t) { return t ? t->n : -1; }
static inline int pair_sum(struct pair p) { return p.a + p.b; }
static inline const char *greeting(_Bool loud) { return loud ? "HELLO" : 0; }
static inline unsigned char low(unsigned long long n) { return (unsigned char)n; }
static inline int apply(int (*f)(int), int x) { return f ? f(x) : x; }
static inline void fill(int *out, double *d) { *out = -7; *d = 0.25; }
static int counter = 3;
int not_there(void);
int printf_like(const char *format, ...);
END
  )
  (write-file "umbrella-part.h" "static inline int part(void) { return 11; }\n")
  (write-file "umbrella.h" "#include \"umbrella-part.h\"\n"))

(def (test-cleanup!)
  (if user-path (setenv "GERBIL_PATH" user-path) (setenv "GERBIL_PATH"))
  (delete-file-or-directory directory #t))

(def (write-file name text)
  (call-with-output-file (path-expand name directory) (cut write-string text <>)))

;; the value of `code` with a header of ours imported
(def (with-header name code . options)
  (eval ['begin '(import :std/C/import :std/ffi/pointer)
                ['import ['c (path-expand name directory) options ...]]])
  (eval code))

(def (message thunk)
  (with-catch (lambda (e) (if (Error? e) (Error-message e) (call-with-output-string "" (cut display-exception e <>))))
              (lambda () (thunk) "no error")))

(def import-test
  (test-suite "C headers"
    (test-case "zlib"
      (check (crc32 0 (string->utf8 "hello") 5) => 907060870)
      (check (string? (zlibVersion)) => #t)
      (check [Z_OK Z_DATA_ERROR Z_BEST_COMPRESSION] => [0 -3 9])
      (let* ((bytes (make-u8vector 10000 65))
             (bound (compressBound 10000))
             (out (make-u8vector bound)) (size (make-cell 'unsigned-long bound))
             (back (make-u8vector 10000)) (back-size (make-cell 'unsigned-long 10000)))
        (check (compress out size bytes 10000) => Z_OK)
        (check (< (cell-ref size) 200) => #t)
        (check (uncompress back back-size out (cell-ref size)) => Z_OK)
        (check back => bytes)))
    (test-case "the C library"
      (check (strlen "héllo") => 6)
      ;; strstr returns a pointer into the first argument.
      (let (text (string->pointer "a needle"))
        (unwind-protect
          (let (match (strstr text "need"))
            (##gc)
            (check (pointer->string match) => "needle"))
          (free-pointer text)))
      (check (strstr "a" "b") => #f)
      (check (c-atoi "42") => 42)
      (check (c-strtol "ff" #f 16) => 255)
      (check (c-getenv "THERE_IS_NO_SUCH_VARIABLE") => #f)
      (check (>= c-RAND_MAX 32767) => #t)
      (check (c-cos 0) => 1.)
      (check (c-pow 2 .5) => (sqrt 2.))
      (check c-M_PI => 3.141592653589793))
    (test-case "arguments"
      (check (message (lambda () (crc32 0 "hello" 5))) ? (cut string-prefix? "argument 2 has to be a u8vector, a pointer (" <>))
      (check (message (lambda () (strlen "a\x0;b"))) => "a string for C can't have a #\\nul in it")
      (check (strlen (string->pointer "abc")) => 3))
    (test-case "pointers and cells"
      (let (p (bytes->pointer #u8(1 2 3 4)))
        (check (pointer->bytes p 2 1) => #u8(2 3))
        (check (pointer-tags (pointer-cast p 'thing*)) => '(thing*))
        (check (cell-ref (make-cell 'void* p)) ? (cut eq? <> p))
        (free-pointer p)
        (check (message (lambda () (pointer->bytes p 1))) ? (cut string-contains <> "this pointer was freed")))
      (check (cell-ref (make-cell 'int -5)) => -5)
      (check (cell-ref (make-cell 'uint64 (1- (expt 2 64)))) => (1- (expt 2 64)))
      (check (cell-ref (make-cell 'double 1/2)) => .5)
      (check (message (lambda () (make-cell 'uint8 256))) ? (cut string-contains <> "contract violation"))
      (check (cell-ref (make-cell 'char*)) => #f))
    (test-case "a header of one's own"
      (check (with-header "own.h" '[RED GREEN BLUE ANSWER NEGATIVE BIG MASK RATIO NAME LIMIT])
             => [0 5 6 42 -42 18446744073709551615 32 1.5 "owner" #f])
      (check (with-header "own.h" '[FLAG FLAGS OF_PAIR]) => [8 9 16])
      (check [c-INT64_MIN c-UINT64_MAX c-HUGE_VAL] => [(- (expt 2 63)) (1- (expt 2 64)) +inf.0])
      (check (with-header "own.h" '[(triple 4) (thrice 5) (greeting #t) (greeting #f) (low 511) counter])
             => [12 15 "HELLO" #f 255 3])
      (check (with-header "own.h" '[(thing_n (new_thing 9)) (thing_n #f) (apply #f 8)]) => [9 -1 8])
      (check (with-header "own.h" '(let ((i (make-cell 'int)) (d (make-cell 'double))) (fill i d) [(cell-ref i) (cell-ref d)]))
             => [-7 .25])
      (check (message (cut with-header "own.h" '(thing_n (pointer-cast (new_thing 1) 'other*))))
             => "argument 1 has to be a pointer (thing*) or #f"))
    (test-case "what can't be used says why"
      (def (why code) (message (cut with-header "own.h" code)))
      (check (why '(not_there)) ? (cut string-contains <> "the linker can't find it"))
      (check (why '(printf_like "a")) ? (cut string-contains <> "number of arguments varies"))
      (check (why '(pair_sum 1)) ? (cut string-contains <> "a struct by value isn't supported"))
      (check (why '(SQUARE 1)) ? (cut string-contains <> "a macro with parameters"))
      (check (why 'OF_NOTHING) ? (cut string-contains <> "the C compiler doesn't take it"))
      (check (why 'UNDECLARED) ? (cut string-contains <> "it needs nowhere_t, which no header here declares"))
      (check (why 'CALLED) ? (cut string-contains <> "a macro that isn't a constant"))
      (check (why 'NOT_A_VALUE) ? (cut string-contains <> "a macro that isn't a constant")))
    (test-case "which names"
      (check (message (cut with-header "own.h" '(part))) ? (lambda (m) (not (equal? m "no error"))))
      (check (with-header "umbrella.h" '(part)) => 11)
      ;; one that the header doesn't include
      (check (with-header "own.h" 'INT_MAX include: "limits.h") => 2147483647))
    (test-case "headers that only include others, or are links"
      (write-file "guarded.h" "#ifndef GUARDED_H\n#define GUARDED_H\n#include \"umbrella-part.h\"\n#endif\n")
      (check (with-header "guarded.h" '(part)) => 11)
      (create-symbolic-link (path-expand "umbrella-part.h" directory) (path-expand "link.h" directory))
      (check (with-header "link.h" '(part)) => 11)
      (check [c-ENOENT c-EDEADLK c-INT_MAX c-PATH_MAX] ? (cut andmap fixnum? <>))
      ;; second.h is there because of first.h already
      (create-directory (path-expand "parts" directory))
      (write-file "all.h" "#include \"parts/first.h\"\n#include \"parts/second.h\"\n")
      (write-file "parts/first.h" "#include \"second.h\"\nstatic inline int first(void) { return 1; }\n")
      (write-file "parts/second.h" "#pragma once\nstatic inline int second(void) { return 2; }\n")
      (check (with-header "all.h" '[(first) (second)]) => [1 2])
      (check (with-header "all.h" '[(second) ANSWER] include: (path-expand "own.h" directory)) => [2 42])
      (write-file "nothing.h" "#ifndef NOTHING_H\n#define NOTHING_H\n#endif\n")
      (check (message (cut with-header "nothing.h" 1)) ? (cut string-contains <> "no names of its own")))
    (test-case "only some names"
      (check (with-header "own.h" '[(thrice 5) ANSWER] only: '(thrice ANSWER)) => [15 42])
      (check (with-header "own.h" '(greeting #t) only: '(greeting)) => "HELLO")
      (check (message (cut with-header "own.h" 1 only: '(ANSWER nowhere))) ? (cut string-contains <> "doesn't have nowhere"))
      (check (message (cut with-header "own.h" 1 only: 'ANSWER)) ? (cut string-contains <> "only: has a list of names")))
    (test-case "one name that can't be used isn't an error for the others"
      (write-file "odd.h" #<<END
#warning "something to know"
#include <sys/types.h>
#define SQUARE(x) ((x) * (x))
#define OPEN SQUARE(
#define FORBIDDEN _Pragma("GCC error \"no\"")
#define DIVIDED (1 / 0)
#define NINE SQUARE(3)
extern int forbidden(void) __attribute__((unavailable("x")));
typedef int wide_t __attribute__((mode(DI)));
typedef long long vector __attribute__((vector_size(16)));
static inline vector pack(long long a) { return (vector){a, a}; }
static inline wide_t wide(void) { return 1; }
static inline int in_parameters(enum { INSIDE = 3 } x) { return x; }
typedef struct { int a; }
#define BETWEEN 7
between_t;
static inline int between(between_t *b) { return b ? b->a : 5; }
static __thread int local = 8;
END
      )
      (def (why code) (message (cut with-header "odd.h" code)))
      (check (with-header "odd.h" '[NINE BETWEEN (between #f) local]) => [9 7 5 8])
      (for-each (lambda (code) (check (why code) ? (cut string-contains <> "can't be used")))
                '(OPEN FORBIDDEN DIVIDED (forbidden) (pack 1) (wide) INSIDE)))
    (test-case "text that isn't UTF-8"
      (call-with-output-file (path-expand "latin.h" directory)
        (lambda (port)
          (write-subu8vector
           (list->u8vector
            (append (map char->integer (string->list "#define MAGIC \"\\x89PNG\"\nstatic inline const char *caf(void) { return \"caf"))
                    [233]
                    (map char->integer (string->list "\"; }\nstatic inline int after(void) { return 2; }\n"))))
           0 (+ (string-length "#define MAGIC \"\\x89PNG\"\nstatic inline const char *caf(void) { return \"caf")
                1 (string-length "\"; }\nstatic inline int after(void) { return 2; }\n"))
           port)))
      (check (with-header "latin.h" '[MAGIC (caf) (after)]) => ["\xfffd;PNG" "caf\xfffd;" 2])
      (check (pointer->string (bytes->pointer (u8vector-append (string->utf8 "é€😀") #u8(237 160 128 0)))) => "é€😀\xfffd;\xfffd;\xfffd;"))
    (test-case "char and enum"
      (write-file "numbers.h" #<<END
enum large { LARGE = 0x80000001u };
static inline enum large same(enum large x) { return x; }
static inline char letter(char c) { return c; }
END
      )
      (check (with-header "numbers.h" '[(eqv? (same LARGE) LARGE) (letter 65)]) => [#t 65])
      (check (message (cut with-header "numbers.h" '(letter 300))) => "argument 1 has to be an integer in the range of char"))
    (test-case "pointers that aren't"
      (for-each (lambda (f) (check (message f) => "expected a pointer"))
                [(cut pointer-address 5) (cut pointer-address "abc") (cut pointer-cast 5 'int*) (cut pointer-cast #u8(1 2) 'int*)])
      (let (p (allocate 8))
        (free-pointer p)
        (check (message (cut pointer-cast p 'int*)) => "this pointer was freed")))
    (test-case "members of structs and unions"
      (write-file "shapes.h" #<<END
#include <time.h>
struct shape;
typedef struct point { double x, y; } point_t;
typedef struct { unsigned char r, g, b; } color;
typedef struct shape shape_type;
struct shape {
  const char *name;
  struct { int width; struct { int deep; }; } size;
  union { long number; void *data; };
  color fill;
  point_t corners[4];
  struct shape *next;
  int (*area)(const struct shape *);
  unsigned visible : 1;
  enum { ROUND, SQUARE } kind;
  const int id;
  long double unsupported;
  int __private;
};
struct timespec;
union either { int i; float f; };
struct point;
struct only_named;
static inline double width(const struct shape *s) { return s->corners[1].x - s->corners[0].x; }
static inline int same_name(void) { return 1; }
struct same_name { int member; };
static inline struct only_named *none(void) { return 0; }
END
      )
      (check (with-header "shapes.h"
                          '(let ((s (make-shape_type)) (p (make-point_t)))
                             (point_t-x-set! p 2)
                             (point_t-x-set! (pointer+ (shape_type-corners s) point_t::size) 5)
                             (shape_type-name-set! s "box")
                             (shape_type-size.width-set! s 3)
                             (shape_type-size.deep-set! s 4)
                             (shape_type-number-set! s -9)
                             (shape_type-next-set! s s)
                             (shape_type-visible-set! s 1)
                             (shape_type-kind-set! s SQUARE)
                             (color-g-set! (shape_type-fill s) 200)
                             [(point_t-x p) (width s) (shape_type-name (shape_type-next s)) (shape_type-size.width s)
                              (shape_type-size.deep s) (shape_type-number s) (shape_type-visible s) (shape_type-kind s)
                              (color-g (shape_type-fill s)) (shape_type-area s) (shape_type-id s)]))
             => [2. 5. "box" 3 4 -9 1 1 200 #f 0])
      (check (with-header "shapes.h" '(let (e (make-either)) (either-f-set! e 1) [(either-i e) (same_name) (same_name-member (make-same_name))]))
             => [1065353216 1 0])
      (for-each (lambda (code) (check (message (cut with-header "shapes.h" code)) ? (cut string-contains <> "Unbound variable")))
                '(shape_type-id-set! shape_type-unsupported shape_type-__private make-only_named make-timespec))
      (check (message (cut with-header "shapes.h" '(point_t-x (make-color)))) => "argument 1 has to be a pointer (point_t*) or #f")
      (check (with-header "shapes.h" '(color-b (make-color)) only: '(color)) => 0))
    (test-case "options"
      (create-directory (path-expand "a dir" directory))
      (write-file "a dir/deep.h" "#define DEEP 1\n")
      (write-file "options.h" "#include \"deep.h\"\nstatic inline const char *name(void) { return NAME; }\n")
      (write-file "user.ss" #<<END
(import :std/C/import)
(import (c "options.h" flags: ("-I" "a dir" "-DNAME=\"it's\"") include: "deep.h"))
(export values-here)
(def values-here [DEEP (name)])
END
      )
      (eval ['import (path-expand "user.ss" directory)])
      (check (eval 'values-here) => [1 "it's"])
      (check (with-header "options.h" '(name) flags: (string-append "'-I" directory "/a dir' -DNAME='\"b c\"'")) => "b c")
      (check (message (cut with-header "options.h" 1 include: 5)) ? (cut string-contains <> "include: has names")))
    (test-case "a library that has changed"
      (def (library! text)
        (write-file "grows.c" text)
        (run-process ["cc" "-shared" "-fPIC" "-o" (path-expand "libgrows.so" directory) (path-expand "grows.c" directory)]))
      ;; each in a process of its own, as one that has loaded a library keeps it
      (def (two)
        (run-process ["env" (string-append "GERBIL_LOADPATH=" (string-join (load-path) ":")) (path-expand "~~bin/gxi")
                      "-e" "(import :std/C/import)"
                      "-e" (object->string ['import ['c (path-expand "grows.h" directory) link:
                                                        (string-append "-L" directory " -lgrows -Wl,-rpath," directory)]])
                      "-e" "(display (two))"]
                     stderr-redirection: #t check-status: void))
      (write-file "grows.h" "int one(void);\nint two(void);\n")
      (library! "int one(void) { return 1; }\n")
      (check (two) ? (cut string-contains <> "don't have it"))
      (library! "int one(void) { return 1; }\nint two(void) { return 2; }\n")
      (check (two) => "2"))
    (cond-expand
     (darwin)
     (else
      (test-case "a library that's older than the one of the linker"
        (def (library! dir text)
          (create-directory (path-expand dir directory))
          (write-file "ages.c" text)
          (run-process ["cc" "-shared" "-fPIC" "-o" (path-expand (string-append dir "/libages.so") directory)
                        (path-expand "ages.c" directory)]))
        (library! "old" "int one(void) { return 1; }\n")
        (library! "new" "int one(void) { return 1; }\nint two(void) { return 2; }\n")
        (write-file "ages.h" "int one(void);\nint two(void);\n")
        (def (old code . options)
          (apply with-header "ages.h" code link: (string-append "-L" directory "/new -lages -Wl,-rpath," directory "/old") options))
        (check (old '(one)) => 1)
        ;; as gcc of Ubuntu does it
        (check (old '(one) flags: "-Wl,--as-needed") => 1)
        (check (message (cut old '(two))) ? (cut string-contains <> "don't have it")))))
    (test-case "errors in the import"
      (check (message (cut eval '(import (c "there-is-no-such.h")))) ? (cut string-contains <> "can't be read"))
      (check (message (cut eval '(import (c zlib)))) ? (cut string-contains <> "expected the name of a header"))
      (check (message (cut eval '(import (c "zlib.h" linkk: "-lz")))) ? (cut string-contains <> "the options are"))
      (check (message (cut eval '(import (c "zlib.h" link: "-lthere-is-no-such")))) ? (cut string-contains <> "can't be linked"))
      (check (message (lambda ()
                        (parameterize ((current-compilation-target 'js))
                          (eval '(import (c "zlib.h" link: "-lz"))))))
             ? (cut string-contains <> "only be imported for the C target")))
    (test-case "an entry of the cache that isn't complete is made again"
      (write-file "cached.h" "static inline int cached(void) { return 6; }\n")
      (write-file "client.ss" (string-append
                               "(import :std/C/import)\n(import (c \"cached.h\" link: \"-lm\"))\n(export main)\n"
                               "(def (main . _) (display (cached)))\n"))
      (def cache (path-expand "lib/c-import" directory))
      (def client (path-expand "client" directory))
      ;; a process of its own, as one that has imported a module keeps it. The value is the output, with errors
      (def (run . command)
        (run-process ["env" (string-append "GERBIL_LOADPATH=" (string-join (load-path) ":")) command ...]
                     stderr-redirection: #t check-status: void))
      (def (interpreted)
        (run (path-expand "~~bin/gxi") "-e" (object->string ['import (string-append client ".ss")]) "-e" "(main)"))
      (def (compiled . options)
        (apply run (getenv "GERBIL_GXC" (path-expand "~~bin/gxc")) "-d" (path-expand "out" directory)
               [options ... (string-append client ".ss")]))
      ;; the names of the files, from the list that the entry has
      (def (entry)
        (let (hash (find (lambda (dir) (file-exists? (path-expand (string-append dir "/cached.files") cache)))
                         (directory-files cache)))
          (map (lambda (file) (path-expand (car file) (path-expand "lib" directory)))
               (call-with-input-file (path-expand (string-append hash "/cached.files") cache) read))))
      (def (file-of files end) (find (cut string-suffix? end <>) files))
      (def (at-once n f) (map thread-join! (map (lambda (_) (spawn f)) (iota n))))

      (check (at-once 4 interpreted) => ["6" "6" "6" "6"])
      (let* ((files (entry))
             (metadata (file-of files "/cached.ssxi"))
             (static (file-of files "__cached.scm"))
             (options (file-of files "__cached.ldd")))
        (check (andmap file-exists? files) => #t)
        (check (andmap string? [metadata static options (file-of files "/cached.ssi") (file-of files "/cached~0.o1")]) => #t)
        ;; what's only needed to compile
        (check (compiled) => "")
        (delete-file metadata)
        (check (compiled) => "")
        (check (file-exists? metadata) => #t)
        ;; what's only needed to link
        (for-each delete-file [static options])
        (check (compiled "-exe" "-o" client) => "")
        (check (map file-exists? [static options]) => [#t #t])
        (check (run client) => "6")
        ;; a file that was cut off, and several processes that repair it
        (call-with-output-file metadata void)
        (delete-file static)
        (check (at-once 4 interpreted) => ["6" "6" "6" "6"])
        (check (> (file-info-size (file-info metadata)) 0) => #t)
        (check (file-exists? static) => #t)
        ;; the lock of a process that was stopped. An entry that is complete doesn't need it. For one that isn't, nobody
        ;; takes the lock, however old it is, and all stop with its name
        (let (lock (path-expand (string-append ".installing-" (path-strip-directory (path-strip-trailing-directory-separator (path-directory metadata))))
                                cache))
          (create-directory lock)
          (run-process ["touch" "-t" "202001010000" lock])
          (check (interpreted) => "6")
          (delete-file static)
          (for-each (lambda (output)
                      (check output ? (cut string-contains <> (string-append "remove this directory: " lock))))
                    (at-once 3 interpreted))
          (check (map file-exists? [static lock]) => [#f #t])
          ;; another header isn't held up
          (write-file "other.h" "static inline int other(void) { return 7; }\n")
          (check (run (path-expand "~~bin/gxi") "-e" "(import :std/C/import)"
                      "-e" (object->string ['import ['c (path-expand "other.h" directory)]]) "-e" "(display (other))")
                 => "7")
          ;; those that wait go on when it's gone
          (let (waiting (map (lambda (_) (spawn interpreted)) (iota 3)))
            (thread-sleep! 3)
            (delete-directory lock)
            (check (map thread-join! waiting) => ["6" "6" "6"]))
          (check (map file-exists? [static lock]) => [#t #f]))
        ;; nothing is left of the builds
        (check (filter (cut string-prefix? ".build-" <>) (directory-files [path: cache ignore-hidden: 'dot-and-dot-dot])) => [])))
    (test-case "def-C-header: the bindings in the module itself"
      (write-file "own.h" #<<END
#define SEVEN 7
static inline int doubled(int x) { return 2 * x; }
struct pair { int a, b; };
int nowhere(void);
int listed(int, ...);
END
      )
      (def (run . command)
        (run-process ["env" (string-append "GERBIL_LOADPATH=" (string-join (load-path) ":")) command ...]
                     stderr-redirection: #t check-status: void))
      ;; the output of a program, or of the compiler if there is none
      (def (program names . body)
        (let ((source (path-expand "own.ss" directory)) (exe (path-expand "own" directory)))
          (when (file-exists? exe) (delete-file exe))
          (write-file "own.ss"
                      (string-append "(import :std/C/import)\n(export main)\n(def-C-header \"own.h\" " names ")\n"
                                     "(def (main . _) (for-each displayln [" (string-join (map object->string body) " ") "]))\n"))
          (let (output (run (getenv "GERBIL_GXC" (path-expand "~~bin/gxc")) "-d" (path-expand "own-lib" directory) "-exe" "-o" exe source))
            (if (file-exists? exe) (run exe) output))))
      (check (program "only: (SEVEN doubled pair)" 'SEVEN '(doubled 21) '(let (p (make-pair)) (pair-b-set! p 5) (pair-b p)))
             => "7\n42\n5\n")
      (check (program "only: (listed)") ? (cut string-contains <> "listed can't be used"))
      (check (program "only: (nowhere)") ? (cut string-contains <> "can't find nowhere"))
      (check (program "only: (absent)") ? (cut string-contains <> "doesn't have absent"))
      (check (program "") ? (cut string-contains <> "only: with the names")))
    (test-case "an executable"
      (write-file "main.ss" (string-append
                             "(import :std/C/import)\n(import (c \"zlib.h\" link: \"-lz\"))\n(export main)\n"
                             "(def (main . _) (display (crc32 0 #u8(104 101 108 108 111) 5)))\n"))
      (let (program (path-expand "main" directory))
        (run-process ["env" (string-append "GERBIL_LOADPATH=" (string-join (load-path) ":"))
                      (getenv "GERBIL_GXC" (path-expand "~~bin/gxc")) "-exe" "-o" program (path-expand "main.ss" directory)])
        (check (run-process [program]) => "907060870")
        ;; the bindings are in the program, so it doesn't need the cache
        (let (lib (path-expand "lib" directory))
          (delete-file-or-directory lib #t)
          (check (run-process [program]) => "907060870")
          (check (file-exists? lib) => #f))))))
