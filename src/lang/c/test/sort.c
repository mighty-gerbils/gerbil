#lang :c
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
static void swap(int *a, int *b) { int t = *a; *a = *b; *b = t; }
static void quicksort(int *a, int lo, int hi) {
  if (lo >= hi) return;
  int p = a[(lo + hi) / 2], i = lo, j = hi;
  while (i <= j) {
    while (a[i] < p) i++;
    while (a[j] > p) j--;
    if (i <= j) swap(&a[i++], &a[j--]);
  }
  quicksort(a, lo, j);
  quicksort(a, i, hi);
}
static int by_int(const void *a, const void *b) { int x = *(const int *)a, y = *(const int *)b; return (x > y) - (x < y); }
static int by_string(const void *a, const void *b) { return strcmp(*(char *const *)a, *(char *const *)b); }
struct item { char name[8]; int weight; };
static int by_weight(const void *a, const void *b) { return ((const struct item *)a)->weight - ((const struct item *)b)->weight; }
#define N 200
int main(void) {
  int a[N]; unsigned seed = 42;
  for (int i = 0; i < N; i++) { seed = seed * 1103515245 + 12345; a[i] = (seed >> 16) % 1000; }
  int b[N]; memcpy(b, a, sizeof a);
  quicksort(a, 0, N - 1); qsort(b, N, sizeof *b, by_int);
  printf("%d\n", memcmp(a, b, sizeof a));
  for (int i = 0; i < N; i += 20) printf("%d ", a[i]);
  printf("\n");
  const char *words[] = {"pear", "apple", "fig", "banana"};
  qsort(words, 4, sizeof words[0], by_string);
  for (size_t i = 0; i < sizeof words / sizeof *words; i++) printf("%s ", words[i]);
  printf("\n");
  struct item items[] = {{"iron", 78}, {"wool", 3}, {"stone", 25}};
  qsort(items, 3, sizeof(struct item), by_weight);
  for (int i = 0; i < 3; i++) printf("%s=%d ", items[i].name, items[i].weight);
  int key = a[37], *found = bsearch(&key, a, N, sizeof(int), by_int);
  printf("\n%d %d\n", *found == key, bsearch(&(int){5000}, a, N, sizeof(int), by_int) == NULL);
  char sieve[1000]; memset(sieve, 1, sizeof sieve); int count = 0;
  for (int i = 2; i < 1000; i++) { if (!sieve[i]) continue; count++; for (int j = i * i; j < 1000; j += i) sieve[j] = 0; }
  printf("%d primes\n", count);
  srand(7); int r1 = rand(), r2 = rand(); printf("%d %d\n", r1, r2);
  return 0;
}
