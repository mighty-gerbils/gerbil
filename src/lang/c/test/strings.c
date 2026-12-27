#lang :c
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include <ctype.h>
#include <stdarg.h>
static char *join(char *out, const char *sep, int n, ...) {
  va_list ap; va_start(ap, n); *out = 0;
  for (int i = 0; i < n; i++) { if (i) strcat(out, sep); strcat(out, va_arg(ap, const char *)); }
  va_end(ap); return out;
}
static int logf_(const char *fmt, ...) { va_list ap; va_start(ap, fmt); char b[64]; int n = vsnprintf(b, sizeof b, fmt, ap); va_end(ap); printf("[%s]", b); return n; }
static size_t length(const char *s) { const char *p = s; while (*p) p++; return p - s; }
static void copy(char *d, const char *s) { while ((*d++ = *s++)) ; }
static void reverse(char *s) { for (char *e = s + strlen(s) - 1; s < e; s++, e--) { char c = *s; *s = *e; *e = c; } }
static int number(const char *s) { int n = 0, c; while (isdigit(c = *s++)) n = n * 10 + (c - '0'); return n; }
typedef int (*op)(int, int);
static int plus(int a, int b) { return a + b; }
static int times(int a, int b) { return a * b; }
static op ops[] = {plus, times};
static int apply(op f, int a, int b) { return f(a, b); }
static op choose(int i) { return i ? &times : plus; }
static const char *const days[] = {"mon", "tue", "wed"};
int main(void) {
  char b[100]; puts(join(b, ", ", 3, "one", "two", "three"));
  printf("%zu %d\n", length(b), logf_("%d-%s-%c", 42, "x", 'y'));
  char d[20]; copy(d, "hello"); reverse(d); printf("%s %d\n", d, number("1234x"));
  printf("%d %d %d %d\n", ops[0](2, 3), (*ops[1])(2, 3), apply(plus, 4, 5), choose(1)(6, 7));
  printf("%s %s %s\n", strchr("a=b", '='), strrchr("a/b/c", '/'), strstr("haystack", "st"));
  printf("%d %d %d\n", strcmp("a", "b") < 0, strncmp("abc", "abd", 2), strcmp("b", "a") > 0);
  char line[] = "a,b;;c"; for (char *t = strtok(line, ",;"); t; t = strtok(NULL, ",;")) printf("<%s>", t);
  printf("\n%s|%5s|%-5s|%.2s|%c%%\n", days[1], "ab", "ab", "abcdef", 'z');
  char *end; long v = strtol("0x1fz", &end, 0); printf("%ld %s %ld\n", v, end, strtol("-077", NULL, 8));
  printf("%g %d\n", strtod("3.25e2abc", &end), atoi("  -17"));
  char s[] = {'h', 'i', 0}, t[5] = "abc"; printf("%s %zu %d\n", s, sizeof t, t[4]);
  printf("%d\n", snprintf(b, 5, "%s", "truncated")); puts(b);
  char *dup = strdup("caf\u00e9 \x41\102\t|"); printf("%s %zu\n", dup, strlen(dup)); free(dup);
  for (char *p = "Hello, World"; *p; p++) putchar(isupper(*p) ? tolower(*p) : toupper(*p));
  printf("\n%*d|%-*d|%05d|%.3d\n", 6, 42, 6, 42, -42, 7);
  printf("%hhd %hd %ld %x %X %o\n", 300, 70000, 1L << 40, 0xbeef, 0xBEEF, 64);
  const char *multi = "ab" "cd"
    "ef"; printf("%s %c %c\n", multi, multi[2], 3[multi]);
  sprintf(b + 2, "%d", 5); printf("%.3s %s\n", b, "é");
  printf("%s\n", __func__);
  return 0;
}
