;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; :c unit-tests
;;;
;;; The programs are in c/test. They print, and the text has to be the same as in the file next to it, which is what the program
;;; prints when GCC compiles it (c/test/expect.sh).
(export c-program-test
        c-compiled-test
        c-interop-test
        c-error-test)
(import :std/test
        :std/error
        (only-in :std/source this-source-file)
        (only-in :std/io/tempfile make-temporary-file-name)
        (only-in :gerbil/compiler compile-module)
        (only-in :c pointer->string string->pointer pointer->bytes)
        "./c/test/library.c")

(def directory
  (path-expand "c/test" (path-directory (this-source-file))))

(def (file->string name)
  (call-with-input-file (path-expand name directory)
    (lambda (port) (read-line port #f))))

;; what `main` of a module prints. With `path`, that's its name for `import`
(def (output-of path)
  (call-with-output-string ""
    (lambda (port)
      (parameterize ((current-output-port port))
        ;; each program has a `main`, so it gets a prefix
        (set! programs (1+ programs))
        (let (prefix (string->symbol (string-append "program" (number->string programs) "-")))
          (eval `(import (prefix-in (only-in ,path main) ,prefix)))
          (eval [(string->symbol (string-append (symbol->string prefix) "main"))]))))))
(def programs 0)

(def (call-with-temporary-directory proc)
  (let (directory (make-temporary-file-name "lang-c"))
    (dynamic-wind
      (cut create-directory* directory)
      (cut proc directory)
      (cut delete-file-or-directory directory #t))))

(def (output-of-compiled name)
  (call-with-temporary-directory
   (lambda (source)
     (let ((output (path-expand "lib" source)) (file (path-expand (string-append name ".c") source)))
       (create-directory* output)
       (call-with-output-file (path-expand "gerbil.pkg" source) (cut write '(package: c-compiled) <>))
       (copy-file (path-expand (string-append name ".c") directory) file)
       (copy-file (path-expand "layout.h" directory) (path-expand "layout.h" source))
       (compile-module file [output-dir: output invoke-gsc: #t optimize: #t])
       (add-load-path! output)
       (output-of (string->symbol (string-append ":c-compiled/" name)))))))

(defrule (check-program name)
  (test-case name
    (check (output-of (path-expand (string-append name ".c") directory)) => (file->string (string-append name ".txt")))))
(defrule (check-compiled name)
  (test-case name
    (check (output-of-compiled name) => (file->string (string-append name ".txt")))))

(def c-program-test
  (test-suite ":c programs"
    (check-program "control")
    (check-program "integers")
    (check-program "floats")
    (check-program "sort")
    (check-program "structs")
    (check-program "layout")
    (check-program "strings")
    (check-program "sha256")
    (check-program "gnu")))

(def c-compiled-test
  (test-suite ":c compiled programs"
    (check-compiled "control")
    (check-compiled "integers")
    (check-compiled "floats")
    (check-compiled "sort")
    (check-compiled "structs")
    (check-compiled "layout")
    (check-compiled "strings")
    (check-compiled "sha256")
    (check-compiled "gnu")))

(def (message-of thunk)
  (try (thunk) (catch (Error? e) (Error-message e))))

(def c-interop-test
  (test-suite ":c and Gerbil"
    (test-case "numbers"
      (check (twice 21) => 42)
      (check (twice 2147483647) => -2)
      (check (low 300) => 44)
      (check (scaled 2) => 3.)
      (check-exception (twice "21") true)
      (check-exception (scaled 'x) true))
    (test-case "strings and bytes"
      (check (count "banana" (char->integer #\a)) => 3)
      (check (total (u8vector 1 2 3 4) 3) => 6)
      (check (pointer->string (greet "you")) => "hello, you")
      (let (p (string->pointer "abc"))
        (upper p)
        (check (pointer->string p) => "ABC"))
      (let (bytes (string->utf8 "abc\x0;"))
        (upper bytes)
        (check bytes => (string->utf8 "ABC\x0;"))))
    (test-case "procedures"
      (check (apply_to (lambda (n) (* n n)) 7) => 50)
      (check (apply_to twice 7) => 15)
      (check (through 2) => 205)
      (check (through 2) => 206)
      (check (pointer->bytes counter 4) => (u8vector 7 0 0 0)))
    (test-case "memory is checked"
      (check (read_at (u8vector 1 0 0 0 2 0 0 0) 1) => 2)
      (check (message-of (cut read_at (u8vector 1 0 0 0) 1)) => "out of bounds")
      (check (message-of (cut read_at (u8vector 1 0 0 0) -1)) => "out of bounds")
      (check (message-of (cut read_at #f 0)) => "a NULL pointer is used")
      (check (message-of after_free) => "this memory was freed")
      (check (message-of (cut read_at (escaped 5) 0)) => "this memory was freed")
      (check (message-of (cut read_at (direct 5) 0)) => "this memory was freed"))
    (test-case "the variables of a function are freed when it returns, or is left by an exception"
      (let (kept #f)
        (check (visit 5 (lambda (p) (set! kept p) (read_at p 0))) => 10)
        (check (message-of (cut read_at kept 0)) => "this memory was freed")
        (check (message-of (cut visit 6 (lambda (p) (set! kept p) (error "stop")))) => "stop")
        (check (message-of (cut read_at kept 0)) => "this memory was freed")))))

;; the message, and the line in the file, for a program that isn't right
(def (error-of . lines)
  (call-with-temporary-directory
   (lambda (directory)
     (let (file (path-expand "wrong.c" directory))
       (call-with-output-file file
         (lambda (port) (for-each (lambda (line) (write-string line port) (newline port)) ["#lang :c" lines ...])))
       (try (eval `(import ,file)) "none"
            (catch (e) (call-with-output-string (cut display-exception e <>))))))))
(def (error-has? text . lines)
  (let (message (apply error-of lines))
    (or (and (string-contains message text) #t) message)))

(def c-error-test
  (test-suite ":c errors"
    (test-case "syntax"
      (check (error-has? "wrong.c\"@3.13" "int f(void) {" "  return 1 +; }") => #t))
    (test-case "names and types"
      (check (error-has? "wrong.c\"@2.22" "int f(void) { return a; }") => #t)
      (check (error-has? "isn't declared" "int f(void) { return a; }") => #t)
      (check (error-has? "no such member" "struct s { int a; }; int f(struct s *p) { return p->b; }") => #t)
      (check (error-has? "too few arguments" "int g(int a, int b) { return a; } int f(void) { return g(1); }") => #t)
      (check (error-has? "only declared" "int g(int); int f(void) { return g(1); }") => #t)
      (check (error-has? "static assertion failed: no" "_Static_assert(1 > 2, \"no\");") => #t))
    (test-case "#pragma gerbil"
      (check (error-has? "cannot find library module" "#pragma gerbil (import :not/there)") => #t)
      (check (error-has? "cannot find library module" "#ifdef __GERBIL__" "  #  pragma  gerbil  (import :not/there)" "#endif") => #t)
      (check (error-has? "only (import ...)" "#pragma gerbil (export f)") => #t)
      (check (error-has? "none" "#if 0" "#pragma gerbil (import :not/there)" "#endif" "int ok(void) { return 1; }") => #t)
      (check (error-has? "none" "/*" "#pragma gerbil (import :not/there)" "*/" "// #pragma gerbil (import :not/there)") => #t))
    (test-case "inline functions of a header"
      ;; one that isn't used can call what isn't there
      (check (error-has? "none" "#line 7 \"other.h\"" "int gone(int); inline int uses(int c) { return gone(c); }") => #t)
      (check (error-has? "only declared" "#line 7 \"other.h\"" "int gone(int); inline int uses(int c) { return gone(c); }"
                         "int f(void) { return uses(1); }") => #t)
      ;; the one of the library is used
      (check (error-has? "none" "#line 7 \"other.h\"" "int gone(int); inline int toupper(int c) { return gone(c); }"
                         "int f(void) { return toupper(1); }") => #t)
      ;; but a static one is what the program means
      (check (error-has? "only declared" "#line 7 \"other.h\"" "int gone(int); static inline int toupper(int c) { return gone(c); }"
                         "int f(void) { return toupper(1); }") => #t))
    (test-case "what isn't supported"
      (check (error-has? "goto" "int f(int n) { goto in; while (n) { in: n--; } return n; }") => #t)
      (check (error-has? "asm" "int f(void) { __asm__(\"nop\"); return 0; }") => #t)
      (check (error-has? "case" "int f(int n) { switch (n) { while (n) { case 1: n--; } } return n; }") => #t)
      (check (error-has? "only declared" "#include <setjmp.h>" "jmp_buf b; int f(void) { longjmp(b, 1); }") => #t)
      (check (error-has? "complex" "double _Complex f(void) { return 0; }") => #t))
    (test-case "attributes that can't be done"
      ;; the place is that of the attribute
      (check (error-has? "wrong.c\"@3.28" "" "int f(int a __attribute__((aligned(8)))) { return a; }") => #t)
      (check (error-has? "`aligned` isn't supported here" "int f(int a __attribute__((aligned(8)))) { return a; }") => #t)
      (check (error-has? "`aligned` isn't supported here" "int f(void *p) { return *(int __attribute__((aligned(1))) *)p; }") => #t)
      (check (error-has? "`aligned` isn't supported here" "struct s { char a; int *__attribute__((aligned(1))) p; };") => #t)
      (check (error-has? "`packed` isn't supported here" "__attribute__((packed)) struct s { char a; int b; };") => #t)
      (check (error-has? "`packed` isn't supported here" "struct s { char a; int b; } [[gnu::packed]] x;") => #t)
      (check (error-has? "`_Alignas` isn't supported here" "_Alignas(16) struct s { char a; };") => #t)
      (check (error-has? "`_Alignas` isn't supported here" "int f(_Alignas(16) int a) { return a; }") => #t)
      (check (error-has? "`aligned` for an enum" "enum __attribute__((aligned(8))) e { A };") => #t)
      ;; also from a macro, and in a header
      (check (error-has? "wrong.c\"@4." "#define P(x) __attribute__((x))" "" "struct s { char a; } x P(vector_size(16));") => #t)
      (check (error-has? "other.h\"@7." "#line 7 \"other.h\"" "int f(int a __attribute__((__aligned__(8))));") => #t)
      (check (error-has? "none" "#line 7 \"other.h\"" "typedef int word __attribute__((__mode__(__word__)));") => #t)
      (check (error-has? "`mode` isn't supported" "typedef int word __attribute__((__mode__(__word__)));") => #t)
      (check (error-has? "`constructor` isn't supported" "__attribute__((constructor)) static void f(void) {}") => #t))
    (test-case "wrong alignments"
      (check (error-has? "power of 2" "int a __attribute__((aligned(3)));") => #t)
      (check (error-has? "constant integer" "int n; int a __attribute__((aligned(n)));") => #t)
      (check (error-has? "can't be less" "struct s { _Alignas(2) int a; };") => #t)
      (check (error-has? "`_Alignas` can't be in a typedef" "typedef _Alignas(16) int a;") => #t)
      (check (error-has? "`_Alignas` for a bit-field" "struct s { _Alignas(16) int a : 3; };") => #t)
      (check (error-has? "more than 65536" "int a __attribute__((aligned(1 << 17)));") => #t)
      (check (error-has? "1, 2, 4, 8 or 16" "#pragma pack(3)" "struct s { char a; int b; };") => #t)
      (check (error-has? "`#pragma pack` with `N`" "#define N 1" "#pragma pack(N)" "struct s { char a; int b; };") => #t))))
