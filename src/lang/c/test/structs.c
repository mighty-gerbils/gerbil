#lang :c
#include <stdio.h>
#include <stdlib.h>
#include <stddef.h>
#include <string.h>
typedef struct node { int value; struct node *next; } node;
static node *push(node *list, int value) { node *n = malloc(sizeof *n); n->value = value; n->next = list; return n; }
static node *reverse(node *list) { node *r = NULL; while (list) { node *next = list->next; list->next = r; r = list; list = next; } return r; }
static void remove_value(node **p, int v) { while (*p) { if ((*p)->value == v) { node *dead = *p; *p = dead->next; free(dead); } else p = &(*p)->next; } }
struct point { double x, y; };
struct rect { struct point a, b; char tag; };
static struct point middle(struct rect r) { struct point m = {(r.a.x + r.b.x) / 2, (r.a.y + r.b.y) / 2}; r.a.x = 99; return m; }
union number { unsigned u; float f; unsigned char b[4]; };
struct flags { unsigned a : 3, b : 5; signed c : 4; unsigned : 0; unsigned d : 1; };
struct tree { struct tree *left, *right; int key; };
static struct tree *insert(struct tree *t, int key) {
  if (!t) { t = calloc(1, sizeof *t); t->key = key; }
  else if (key < t->key) t->left = insert(t->left, key);
  else t->right = insert(t->right, key);
  return t;
}
static void walk(const struct tree *t, void (*f)(int, void *), void *data) { if (t) { walk(t->left, f, data); f(t->key, data); walk(t->right, f, data); } }
static void add(int key, void *data) { *(long *)data += key; printf("%d ", key); }
struct config { const char *name; int values[3]; struct { int deep; } inner; struct point *at; };
static struct point origin = {1, 2};
static struct config config = {.name = "cfg", .values = {[1] = 5}, .inner.deep = 9, .at = &origin};
struct variant { int kind; union { int i; double d; }; };
struct flex { int n; int data[]; };
int main(void) {
  node *list = NULL;
  for (int i = 0; i < 6; i++) list = push(list, i);
  list = reverse(list); remove_value(&list, 0); remove_value(&list, 3); remove_value(&list, 5);
  for (node *n = list; n; n = n->next) printf("%d ", n->value);
  printf("\n");
  struct rect r = {{0, 0}, {4, 6}, 'r'}, copy = r; copy.b.x = 10;
  struct point m = middle(r), m2 = middle(copy);
  printf("%g %g %g %g %c\n", m.x, m.y, m2.x, r.a.x, copy.tag);
  printf("%g\n", middle(r).y);
  printf("%zu %zu %zu %zu\n", sizeof(struct rect), offsetof(struct rect, tag), sizeof(struct flags), sizeof(struct config));
  union number n; n.f = 1.5f; printf("%x %d\n", n.u, n.b[3]);
  struct flags fl = {5, 17, -3}; fl.a += 4; fl.d = 3; printf("%u %u %d %u\n", fl.a, fl.b, fl.c, fl.d);
  struct tree *t = NULL; int keys[] = {5, 2, 8, 1, 9, 3}; for (int i = 0; i < 6; i++) t = insert(t, keys[i]);
  long sum = 0; walk(t, add, &sum); printf("= %ld\n", sum);
  printf("%s %d %d %d %g\n", config.name, config.values[0], config.values[1], config.inner.deep, config.at->y);
  struct variant v = {.kind = 2, .d = 2.5}; printf("%d %g\n", v.kind, v.d);
  struct flex *fx = malloc(sizeof *fx + 3 * sizeof(int)); fx->n = 3; for (int i = 0; i < 3; i++) fx->data[i] = i * i; printf("%d %zu\n", fx->data[2], sizeof *fx); free(fx);
  struct point pts[3] = {{1, 2}, {3, 4}}, *p = pts; p++; p->x *= 2; (*p).y--; printf("%g %g %td\n", pts[1].x, pts[1].y, p - pts);
  struct point line[2]; memcpy(line, pts, sizeof line); struct point tmp = line[0]; line[0] = line[1]; line[1] = tmp; printf("%g %g\n", line[0].x, line[1].x);
  int grid[2][3] = {1, 2, 3, 4, 5}; printf("%d %d %d\n", grid[1][1], grid[1][2], (*(grid + 1))[0]);
  return 0;
}
