#lang :c
#include <stdio.h>
#include <limits.h>
#include <stdint.h>
int counter = 41;
unsigned char bytes[4] = {250, 251};
int main(void) {
  unsigned u = 0; u--; printf("%u %x\n", u, u);
  unsigned char c = 255; c++; printf("%d\n", c);
  signed char sc = 127; sc++; printf("%d\n", sc);
  unsigned short us = 65535; us += 2; printf("%d\n", us);
  volatile int big = INT_MAX; big = (int)((unsigned)big + 1u); printf("%d %d\n", big, INT_MIN);
  printf("%d\n", -1 < 1u);
  printf("%d\n", -1L < 1u);
  printf("%d %d %d %d\n", -7 / 2, -7 % 2, 7 / -2, 7 % -2);
  printf("%d %d %u\n", -16 >> 2, 1 << 30, 1u << 31);
  int s = 5; printf("%d %d\n", 1 << s, -1000 >> s);
  uint64_t h = 14695981039346656037ULL; for (int i = 0; i < 5; i++) { h ^= i; h *= 1099511628211ULL; } printf("%llu\n", (unsigned long long)h);
  int64_t l = INT64_MIN; printf("%lld %lld\n", (long long)l, (long long)(l + 1));
  uint32_t r = 0x80000001u; r = (r << 3) | (r >> 29); printf("%08x\n", r);
  printf("%d %d\n", (char)200, (short)70000);
  printf("%d %u\n", ~5, ~5u);
  printf("%lu %lu %lu %lu\n", sizeof(int), sizeof(long), sizeof(char *), sizeof bytes);
  counter++; bytes[1] += 10; bytes[3]--; printf("%d %d %d\n", counter, bytes[1], bytes[3]);
  unsigned long long m = 0xffffffffffffffffULL; printf("%llu %lld\n", m, (long long)m);
  printf("%llu\n", m * m + 7);
  printf("%llu %llu\n", m / 10, m % 10);
  printf("%llx\n", (m << 13) ^ (m >> 7));
  uint32_t a = 123456789u, b = 987654321u; printf("%u %u\n", a * b, a - b);
  int32_t x = 123456789, y = 9876; printf("%lld\n", (long long)x * y);
  printf("%d\n", 'a' + 1); printf("%d %d\n", 'ab', '\377');
  printf("%d\n", 0x7f + 010 + 0b11);
  int t = 1; t <<= 4; t |= 3; t ^= 1; t &= ~2; t %= 7; printf("%d\n", t);
  unsigned long ul = 1; ul <<= 40; printf("%lu %d\n", ul, (int)ul);
  printf("%d %d %d\n", __builtin_popcount(255), __builtin_clz(1), __builtin_ctz(8));
  _Bool flag = 42; flag += 5; printf("%d\n", flag);
  __int128 w = (__int128)m * m; printf("%llx\n", (unsigned long long)(w >> 64));
  enum e { A, B = 10, C } e = C; printf("%d %d\n", e, A - B);
  return 0;
}
