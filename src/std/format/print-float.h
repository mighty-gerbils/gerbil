/* Gambit sets the x87 FPU to double precision. musl printf needs the
   extended precision of long double to round the last digit correctly. */
#ifndef GERBIL_PRINT_FLOAT_H
#define GERBIL_PRINT_FLOAT_H
#include <stdio.h>

static int ffi_print_float (char *buf, size_t len, const char *fmt, double num)
{
 int r;
#if defined (__GNUC__) && (defined (__x86_64__) || defined (__i386__))
 unsigned short cw, default_cw = 0x37f; /* extended precision */
 __asm__ __volatile__ ("fnstcw %0" : "=m" (cw));
 __asm__ __volatile__ ("fldcw %0" : : "m" (default_cw));
#endif
 r = snprintf (buf, len, fmt, num);
#if defined (__GNUC__) && (defined (__x86_64__) || defined (__i386__))
 __asm__ __volatile__ ("fldcw %0" : : "m" (cw));
#endif
 return r;
}
#endif
