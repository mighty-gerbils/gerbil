#lang :c
#include <stdio.h>
#include <stdbool.h>

static int calls;
static bool noisy(int n) { calls++; return n > 2; }

static const char *name(int n) {
  switch (n) {
  case 0: return "zero";
  case 1: case 2: return "few";
  case 3 ... 9: return "some";
  default: return "many";
  }
}

static int fall(int n) {
  int r = 0;
  switch (n) {
  case 1: r += 1;
  case 2: r += 10;
    break;
  case 3: { int k = 5; r += k * 100; }
  default: r += 1000;
  }
  return r;
}

static int find(int m[3][4], int x) {
  int i, j;
  for (i = 0; i < 3; i++)
    for (j = 0; j < 4; j++)
      if (m[i][j] == x) goto found;
  return -1;
found:
  return i * 10 + j;
}

static int collatz(long n) {
  int steps = 0;
again:
  if (n == 1) return steps;
  n = n % 2 ? 3 * n + 1 : n / 2;
  steps++;
  goto again;
}

static int state(const char *s) {
  int words = 0;
start:
  while (*s == ' ') s++;
  if (!*s) goto end;
  words++;
  while (*s && *s != ' ') s++;
  goto start;
end:
  return words;
}

static int cleanup(int fail) {
  int r = 0;
  if (fail == 1) goto one;
  r += 1;
  if (fail == 2) goto two;
  r += 10;
  return r;
two:
  r += 100;
one:
  r += 1000;
  return r;
}

int main(void) {
  for (int i = 0; i < 12; i += 3) printf("%s ", name(i));
  putchar('\n');
  for (int i = 0; i < 5; i++) printf("%d ", fall(i));
  putchar('\n');
  int m[3][4] = {{1, 2, 3, 4}, {5, 6, 7, 8}, {9, 10, 11, 12}};
  printf("%d %d\n", find(m, 7), find(m, 99));
  printf("%d %d\n", collatz(27), state("  a bc  def "));
  printf("%d %d %d\n", cleanup(0), cleanup(1), cleanup(2));
  int i = 0, j = 10;
  do { if (i == 3) { i += 2; continue; } if (i > 8) break; i++, j--; } while (j > 0);
  printf("%d %d\n", i, j);
  if (noisy(1) && noisy(5)) puts("no");
  if (noisy(1) || noisy(5)) puts("yes");
  printf("calls %d\n", calls);
  int x = 5, y = x++ + 2, z = 9 - --x;
  printf("%d %d %d\n", x, y, z);
  int a, b, c;
  a = b = c = 7;
  a += b -= c *= 2;
  printf("%d %d %d %d\n", a, b, c, (a, b, c));
  int n = 0;
  while (n++ < 5) { int x = n * n; if (x == 9) continue; printf("%d,", x); }
  printf("%d\n", n);
  int k = 10; { int k = 3; k++; printf("%d ", k); } printf("%d\n", k);
  for (;;) { if (--k < 5) break; }
  printf("%d %d\n", k, k > 3 ? k < 10 ? 1 : 2 : 3);
  int total = 0;
  for (int p = 0; p < 4; p++) for (int q = 0; q < 4; q++) { if (q > p) break; total += p * q; switch (q) { case 1: continue; case 2: total++; } total += 100; }
  printf("%d\n", total);
  return 0;
}
