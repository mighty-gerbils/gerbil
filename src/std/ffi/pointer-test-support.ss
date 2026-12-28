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
(def-C-fun (get-x (p : (pointer point*))) => int "point_x")
(def-C-fun fill ((memory int*) (memory double*)) void)
(def-C-fun sum ((bytes |unsigned char*|) size_t) int)
(def-C-fun name (int) string)
(def-C-fun bump () void)
(def-C-fun string-size (string) size_t "strlen")
(def-C-fun find-text (string string) (pointer char*) "strstr")
;; code instead of a name
(def-C-fun (get-y (p : (pointer point*))) => int
  "struct point *p = GERBIL_POINTER(___arg1); ___return(p->y);")

(def-C-variable counter int)
(def-C-variable next-counter int "counter + 1")

(def-C-value AN_ENUM integer)
(def-C-value RATIO double)
(def-C-value GREETING string)
(def-C-value NOWHERE (pointer point*))
(def-C-values integer BIG INT_MIN (minus-one "-1") (size-of-point "sizeof(struct point)"))
;; each expression is evaluated once
(def-C-variable evaluations int)
(def-C-value once integer "++evaluations")
(def-C-values integer (big-once "evaluated(BIG)") (below-once "below()") (byte-once "(unsigned char)evaluated(255)"))

(C-declare #<<END-C
typedef struct person {
  const char *name;
  struct point at;
  int scores[3];
  char initial;
  unsigned flag : 3;
  int below : 4;
  double height;
  struct person *next;
  union { int whole; unsigned char parts[4]; } mixed;
  const int fixed;
  unsigned long long large;
} person;
struct team { person left, right; };
static person *last;
static void remember(person *p) { last = p; }
static const char *remembered_name(void) { return last->name; }
static int sum_x(const person *p) { int n = 0; for (; p; p = p->next) n += p->at.x; return n; }
END-C
)
(def-C-struct/pointer point ((x int) (y int)))
(def-C-struct/pointer person
  ((name string) (at (address point*)) (scores (address int*)) (initial char) (flag unsigned-int) (below int) (height double)
   (next (pointer person*)) (whole int path: "mixed.whole") (parts (address |unsigned char*|) path: "mixed.parts")
   (fixed int read-only: #t) (large unsigned-long-long))
  c-type: "person")
(def-C-struct/pointer team ((left (address person*)) (right (address person*))))
(def-C-fun remember ((pointer person*)) void)
(def-C-fun (remembered-name) => string "remembered_name")
(def-C-fun (sum-x (p : (pointer person*))) => int "sum_x")
