;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; what is in both the compiler and the modules that it makes
;;;
;;; The build expands a module before what it imports was compiled, and then the compiler runs in the interpreter. That can't
;;; have ##c-code, so the compiler can't import ./memory or what uses it.
(import (only-in :std/vector/u8vector little u8vector-float-ref u8vector-float-set! u8vector-double-set!))
(export #t)

;;; integers in a u8vector, with the lowest byte first

(def (load-bytes bytes i size signed?)
  (let loop ((k (fx1- size)) (n 0))
    (if (fx< k 0)
      (if (and signed? (>= n (expt 2 (fx1- (fx* 8 size))))) (- n (expt 2 (fx* 8 size))) n)
      (loop (fx1- k) (+ (* n 256) (##u8vector-ref bytes (fx+ i k)))))))

(def (store-bytes bytes i size x)
  (let loop ((k 0) (n x))
    (when (fx< k size)
      (##u8vector-set! bytes (fx+ i k) (bitwise-and n 255))
      (loop (fx1+ k) (arithmetic-shift n -8))))
  x)

;; bit-fields, in a unit that was loaded
(def (extract n bits shift signed?)
  (let (n (bitwise-and (arithmetic-shift n (- shift)) (- (arithmetic-shift 1 bits) 1)))
    (if (and signed? (bit-set? (fx1- bits) n)) (- n (arithmetic-shift 1 bits)) n)))
(def (insert unit n bits shift)
  (let (mask (- (arithmetic-shift 1 bits) 1))
    (bitwise-ior (bitwise-and unit (bitwise-not (arithmetic-shift mask shift)))
                 (arithmetic-shift (bitwise-and n mask) shift))))

;;; flonums

(def (store-float-bytes! bytes i x) (u8vector-float-set! bytes i x little))
(def (store-double-bytes! bytes i x) (u8vector-double-set! bytes i x little))

;; the nearest one that is a float
(def (nearest-float x)
  (let (bytes (make-u8vector 4 0))
    (store-float-bytes! bytes 0 x)
    (u8vector-float-ref bytes 0 little)))

;;; the names in ./library

;;; For the compiler: the functions, and the name of the procedure where it isn't the same, as :gerbil/core has that one
(def library-functions
  '(__errno_location __error memcpy memmove memset memcmp memchr strlen strnlen stpcpy strcpy strncpy strcat strncat
    strcmp strncmp strcoll strcasecmp strncasecmp strchr strrchr strstr strspn strcspn strpbrk strtok strtok_r strdup
    strndup strerror isdigit isupper islower isalpha isalnum isxdigit isspace isblank iscntrl isprint isgraph ispunct
    toupper tolower malloc calloc alloca realloc (free . free*) atexit (exit . exit*) _Exit (_exit . _Exit) abort __assert_fail __assert_rtn
    (abs . abs*) labs llabs (getenv . getenv*) strtol strtoul strtoll strtoull
    __isoc23_strtol __isoc23_strtoul __isoc23_strtoll __isoc23_strtoull
    atoi atol atoll strtod strtof atof qsort bsearch srand rand (random . random*) srandom
    (time . time*) clock difftime
    (sin . sin*) sinf sinl (cos . cos*) cosf cosl (tan . tan*) tanf tanl (asin . asin*) asinf asinl (acos . acos*) acosf acosl
    (atan . atan*) atanf atanl atan2 atan2f atan2l (sinh . sinh*) sinhf sinhl (cosh . cosh*) coshf coshl (tanh . tanh*) tanhf
    tanhl (exp . exp*) expf expl exp2 exp2f exp2l expm1 expm1f expm1l (log . log*) logf logl log1p log1pf log1pl
    log2 log2f log2l log10 log10f log10l pow powf powl (sqrt . sqrt*) sqrtf sqrtl cbrt cbrtf cbrtl hypot hypotf hypotl
    (floor . floor*) floorf floorl ceil ceilf ceill trunc truncf truncl (round . round*) roundf roundl
    rint rintf rintl nearbyint nearbyintf nearbyintl fabs fabsf fabsl fmod fmodf fmodl fmin fminf fminl
    fmax fmaxf fmaxl fdim fdimf fdiml copysign copysignf copysignl (fma . fma*) fmaf fmal ldexp scalbn frexp modf lround llround
    lrint llrint (printf . printf*) fprintf vprintf vfprintf sprintf vsprintf snprintf vsnprintf puts fputs fputc putc putchar
    fwrite fflush perror fgetc getc getchar ungetc fgets fread feof ferror clearerr))

(def library-variables '(stdin stdout stderr __stdinp __stdoutp __stderrp))

(def (library-name name)
  (let loop ((rest library-functions))
    (match rest
      ([(cons c gerbil) . rest] (if (eq? c name) gerbil (loop rest)))
      ([c . rest] (if (eq? c name) c (loop rest)))
      (else #f))))
