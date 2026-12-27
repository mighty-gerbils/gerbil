#lang :c
#include <stdio.h>
#include <math.h>
#include <float.h>
static float third(float x) { return x / 3; }
static double newton(double x) { double g = x; for (int i = 0; i < 20; i++) g = (g + x / g) / 2; return g; }
int main(void) {
  printf("%f %.3f %10.2f|%-10.1f|%+.0f\n", 3.14159, 2.0005, 1234.567, 9.96, 2.5);
  printf("%e %.2e %g %g %g %g\n", 12345.678, 0.00012345, 0.0001, 1e10, 100000.0, 1000000.0);
  printf("%.9g %.17g\n", third(1), 0.1);
  printf("%.15f\n", newton(2));
  printf("%f %f %f\n", sqrt(2), pow(2, 0.5), sin(1) * sin(1) + cos(1) * cos(1));
  printf("%f %f %f %f\n", floor(-2.5), ceil(-2.5), round(-2.5), trunc(-2.5));
  printf("%f %f\n", fmod(10, 3), fmod(-7.5, 2));
  printf("%d %d %d\n", (int)3.99, (int)-3.99, (unsigned char)200.7);
  float f = 16777217; printf("%f\n", f); f = 0.1f; printf("%.10f %d\n", f, f == 0.1);
  f += 0.2; printf("%.10f\n", f);
  double d = 1 / 3; printf("%f %f\n", d, 1 / 3.0);
  printf("%f %f %f\n", INFINITY, -INFINITY, NAN > 1 ? 1.0 : 0.0);
  printf("%d %d\n", isnan(NAN), isinf(1.0 / 0.0));
  printf("%g %g\n", DBL_MAX, FLT_EPSILON);
  printf("%08.3f|%+d|% d|%#x|%#o\n", -3.14159, 5, 5, 255, 8);
  int e; double m = frexp(10, &e); printf("%f %d %f\n", m, e, ldexp(m, 3));
  printf("%.0f %.1f %.20f\n", 1e22, 0.05, 0.1);
  printf("%s\n", 0.1 + 0.2 == 0.3 ? "equal" : "different");
  long double ld = 1.5L; printf("%.2Lf\n", ld);
  printf("%G %E\n", 1e-10, 1.5);
  printf("%g %#g\n", 0.0, 1.0);
  unsigned long big = 18446744073709551615UL; printf("%f\n", (double)big);
  return 0;
}
