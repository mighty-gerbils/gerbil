;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Compiled native support for pointer-test: bindings for some C code.
(import :std/ffi :std/ffi/pointer)
(export #t)

(C-include "<string.h>" "<limits.h>")
(C-declare #<<END-C
struct point { int x, y; };
enum { AN_ENUM = 7 };
#define BIG 0xffffffffffffffffULL
#define RATIO 1.5
#define GREETING "h\xc3\xa9llo"
#define NOWHERE ((struct point *)0)
static int counter = 3;
static int evaluations = 0;
static unsigned long long evaluated(unsigned long long n) { evaluations++; return n; }
static short below(void) { evaluations++; return -5; }
static int add(int a, int b) { return a + b; }
static double half(double x) { return x / 2; }
static int code(char c) { return c; }
static struct point *shared(void) { static struct point p = {3, 4}; return &p; }
static int point_x(const struct point *p) { return p ? p->x : -1; }
static void fill(int *out, double *d) { *out = -7; *d = 0.25; }
static int sum(const unsigned char *bytes, size_t n) { int s = 0; while (n--) s += *bytes++; return s; }
static const char *name(int i) { return i ? "caf\xe9" : 0; }
static void bump(void) { counter++; }
END-C
)

(def-C-fun add (int int) int)
(def-C-fun (half (x : double)) => double)
(def-C-fun code (char) int)
(def-C-fun shared () (pointer point*))
(def-C-fun (point-x (p : (pointer point*))) => int "point_x")
(def-C-fun fill ((memory int*) (memory double*)) void)
(def-C-fun sum ((bytes |unsigned char*|) size_t) int)
(def-C-fun name (int) string)
(def-C-fun bump () void)
(def-C-fun string-size (string) size_t "strlen")
(def-C-fun find-text (string string) (pointer char*) "strstr")
;; code instead of a name
(def-C-fun (point-y (p : (pointer point*))) => int
  "struct point *p = GERBIL_POINTER(___arg1); ___return(p->y);")

(def-C-variable counter int)
(def-C-variable next-counter int "counter + 1")

(def-C-value AN_ENUM integer)
(def-C-value RATIO double)
(def-C-value GREETING string)
(def-C-value NOWHERE (pointer point*))
(def-C-values integer BIG INT_MIN (minus-one "-1") (point-size "sizeof(struct point)"))
;; each expression is evaluated once
(def-C-variable evaluations int)
(def-C-value once integer "++evaluations")
(def-C-values integer (big-once "evaluated(BIG)") (below-once "below()") (byte-once "(unsigned char)evaluated(255)"))
