#lang :c
#include <stdio.h>
#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#include "layout.h"
#define SHOW(t) printf(#t " %zu %zu\n", sizeof(t), _Alignof(t))
#define AT(t, m) printf(#t " " #m " %zu\n", offsetof(t, m))
struct plain { char a; int b; };
struct __attribute__((packed)) before { char a; int b; };
struct after { char a; int b; } PACKED;
struct [[gnu::packed]] standard { char a; int b; };
struct both { char a; int b; char c; } __attribute__((packed, aligned(4)));
struct last ALIGNED(16) *unrelated;
struct ALIGNED(16) lower { char a; } ALIGNED(4);
struct ALIGNED(sizeof(double) * 4) wide { char a; };
struct members { char a; int b PACKED; char c; int d ALIGNED(16); short e, f ALIGNED(8); char g; ALIGNED(4) char h, i; };
struct standard_members { char a; _Alignas(8) int b, c; _Alignas(double) char d; _Alignas(0) char e; char f ALIGNED(8) ALIGNED(2); };
struct nested { char a; struct plain b; struct wide c; struct { char d; long e; } PACKED f; };
struct packed_nested { char a; struct plain b; struct plain c ALIGNED(2); struct wide d; } PACKED;
struct bits { unsigned a : 3; int b : 30; unsigned long c : 45; char d; short e : 9; } PACKED;
struct more_bits { char a; int b : 5 ALIGNED(4); int c : 9; int d : 30 PACKED; int : 0; char e; };
struct ends { char a; int : 0; }; struct packed_ends { char a; long : 0; } PACKED;
struct tiny { unsigned a : 3, b : 4; } PACKED;
union overlay { char a[5]; int b; } PACKED;
struct flexible { char n; int data[]; } PACKED;
typedef int aligned_int ALIGNED(16);
typedef aligned_int again;
typedef again half ALIGNED(8);
struct uses { char a; again b; char c; half d; unaligned_uint e; };
enum PACKED small { ONE = 1, MANY = 200 }; enum PACKED middle { MINUS = -1, HUNDREDS = 300 };
struct enums { enum small a; enum middle b; char c; };
struct wide global = {'g'};
static int shifted ALIGNED(64) = 7;
extern int later ALIGNED(32);
int later = 1;
static struct after table[3] = {{'x', 1}, {.b = -2}, {'z', 0x01020304}};
static struct bits known = {5, -123456789, 0x123456789abc, 'd', -200};
static void dump(const char *name, const void *p, size_t n) {
  const unsigned char *b = p;
  printf("%s", name);
  for (size_t i = 0; i < n; i++) printf(" %02x", b[i]);
  printf("\n");
}
static int by_value(struct after s) { s.b++; return s.b; }
#define ALIGNED_AT(x) printf(#x " %zu %d\n", _Alignof(x), (int)((uintptr_t)&x % _Alignof(x)))
int main(void) {
  SHOW(struct plain); SHOW(struct before); SHOW(struct after); SHOW(struct standard); SHOW(struct both); SHOW(struct lower); SHOW(struct wide);
  SHOW(struct members); AT(struct members, b); AT(struct members, c); AT(struct members, d); AT(struct members, e); AT(struct members, f);
  AT(struct members, g); AT(struct members, h); AT(struct members, i);
  SHOW(struct standard_members); AT(struct standard_members, b); AT(struct standard_members, c); AT(struct standard_members, d);
  AT(struct standard_members, e); AT(struct standard_members, f);
  SHOW(struct nested); AT(struct nested, b); AT(struct nested, c); AT(struct nested, f.e);
  SHOW(struct packed_nested); AT(struct packed_nested, b); AT(struct packed_nested, c); AT(struct packed_nested, d);
  SHOW(struct bits); SHOW(struct more_bits); SHOW(struct ends); SHOW(struct packed_ends); SHOW(struct tiny); SHOW(union overlay); SHOW(struct flexible); AT(struct flexible, data);
  SHOW(aligned_int); SHOW(again); SHOW(half); SHOW(struct uses); AT(struct uses, b); AT(struct uses, d); AT(struct uses, e);
  SHOW(enum small); SHOW(enum middle); SHOW(struct enums); SHOW(__typeof__(global)); SHOW(__typeof__(((struct uses *)0)->b));
  SHOW(struct header); AT(struct header, length); AT(struct header, address); SHOW(loose); AT(loose, value);
  SHOW(struct entry); AT(struct entry, offset); AT(struct entry, value);

  char c, local ALIGNED(128) = 1; _Alignas(32) char standard; static char kept ALIGNED(256); again typed;
  ALIGNED_AT(c); ALIGNED_AT(local); ALIGNED_AT(standard); ALIGNED_AT(kept); ALIGNED_AT(typed);
  ALIGNED_AT(global); ALIGNED_AT(shifted); ALIGNED_AT(later);

  printf("%d %d %x\n", table[0].b, table[1].b, table[2].b); dump("table", table, sizeof table);
  struct after *p = table + 1; p->b = 0x7fffffff; p->b++; int *inside = &p->b; *inside += 2;
  printf("%d %td %d\n", p->b, (char *)(p + 1) - (char *)p, by_value(*p)); dump("table", table, sizeof table);
  printf("%u %d %lx %c %d\n", known.a, known.b, (unsigned long)known.c, known.d, known.e); dump("known", &known, sizeof known);
  known.b = 1 << 28; known.b -= 3; known.c++; known.e ^= 255; known.a--;
  printf("%u %d %lx %c %d\n", known.a, known.b, (unsigned long)known.c, known.d, known.e); dump("known", &known, sizeof known);
  /* nothing after the last byte is touched */
  struct tiny *t = malloc(sizeof *t); memset(t, 0, sizeof *t); t->a = 5; t->b = 9; t->b += t->a++; printf("%u %u\n", t->a, t->b); dump("tiny", t, sizeof *t); free(t);
  struct flexible *f = malloc(sizeof *f + 2 * sizeof(int)); f->n = 2; f->data[0] = 1; f->data[1] = -1; dump("flexible", f, 9); free(f);
  unsigned char packet[] = {1, 0x34, 0x12, 0xef, 0xbe, 0xad, 0xde}; struct header *h = (struct header *)packet;
  printf("%d %x %x\n", h->kind, h->length, h->address);
  printf("%x\n", *(unaligned_uint *)(packet + 1));
  struct entry entry = {1, 2, 1.5}; dump("entry", (char *)&entry + 2, sizeof entry - 2);
  return 0;
}
