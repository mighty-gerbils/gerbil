#lang :c
// used from Gerbil, in c-test.ss
#include <string.h>
#include <stdlib.h>
#include "library.h"

int counter = 5;
double scale = 1.5;

int twice(int n) { return 2 * n; }
unsigned char low(unsigned char c) { return c; }
double scaled(double x) { return x * scale; }
int count(const char *s, char c) { int n = 0; for (; *s; s++) n += *s == c; return n; }
void upper(char *s) { for (; *s; s++) if (*s >= 'a' && *s <= 'z') *s -= 32; }
int total(const unsigned char *bytes, size_t n) { int t = 0; while (n--) t += *bytes++; return t; }
char *greet(const char *name) { char *s = malloc(strlen(name) + 8); strcpy(s, "hello, "); return strcat(s, name); }
int apply_to(int (*f)(int), int n) { return f(n) + 1; }
int through(int n) { return from_gerbil(n) + counter++; }
int read_at(const int *p, int i) { return p[i]; }
int after_free(void) { int *p = malloc(4); free(p); return *p; }
int *escaped(int n) { int *q[1] = {&n}; return q[0]; }
int *direct(int n) { return &n; }
int visit(int n, int (*f)(int *)) { return f(&n) + n; }
static int hidden(void) { return 1; }
