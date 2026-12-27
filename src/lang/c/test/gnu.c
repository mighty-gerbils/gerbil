#lang :c
#include <stdio.h>
#include <stdlib.h>
#include <assert.h>
#include <errno.h>
#define MAX(a, b) ({ typeof(a) _a = (a); typeof(b) _b = (b); _a > _b ? _a : _b; })
#define KIND(x) _Generic((x), int: "int", double: "double", char *: "char*", unsigned: "unsigned", default: "other")
static int counter(void) { static int n = 10; static int history[4]; history[n % 4] = n; n++; return history[(n - 1) % 4]; }
static int old(a, b) int a; char *b; { return a + b[0]; }
int tentative; int tentative; int tentative = 6;
static int even(int n); static int odd(int n) { return n == 0 ? 0 : even(n - 1); }
static int even(int n) { return n == 0 ? 1 : odd(n - 1); }
static int sum(int n, int a[n]) { int s = 0; for (int i = 0; i < n; i++) s += a[i]; return s; }
static void bye(void) { puts("bye"); }
int main(int argc, char **argv) {
  assert(argc >= 1 && argv[0]);
  printf("%d %g\n", MAX(3, 7), MAX(2.5, 1.0));
  printf("%s %s %s %s %s\n", KIND(1), KIND(1.0), KIND("x"), KIND(1u), KIND(1L));
  counter(); counter(); printf("%d\n", counter());
  printf("%d %d %d\n", old(1, "A"), tentative, even(10));
  int n = 5, a[n]; for (int i = 0; i < n; i++) a[i] = i * i; printf("%d %zu\n", sum(n, a), sizeof a);
  int *p = a; int x = *p++ + *++p; printf("%d %td\n", x, p - a); p[-1] = 100; printf("%d\n", a[1]);
  printf("%d\n", 0 ?: 5);
  void *raw = &n; *(int *)raw = 8; printf("%d\n", n);
  char *bytes = (char *)&n; bytes[1] = 1; printf("%d\n", n);
  unsigned long address = (unsigned long)a; int *back = (int *)(address + 4); printf("%d\n", *back);
  int *q[2] = {a, a + 1}; int **qq = q; printf("%d\n", **++qq);
  errno = 0; strtol("99999999999999999999", NULL, 10); printf("%d\n", errno == ERANGE);
  auto_label: ;
  int (*matrix)[3] = malloc(2 * sizeof *matrix); for (int i = 0; i < 6; i++) matrix[i / 3][i % 3] = i; printf("%d %d\n", matrix[1][0], (*matrix)[2]); free(matrix);
  int *grown = realloc(NULL, 4); grown[0] = 3; grown = realloc(grown, 400); grown[99] = 1; printf("%d\n", grown[0]); free(grown);
  _Static_assert(sizeof(int) == 4, "int");
  atexit(bye);
  return 0;
}
