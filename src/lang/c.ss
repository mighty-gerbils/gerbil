;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; #lang :c, the prelude for modules in C
(import :gerbil/core
        (only-in ./c/common extract insert)
        ./c/memory
        ./c/runtime
        ./c/library
        (phi: +1
              :gerbil/core
              ./c/reader))
(export %%app %%ref %%begin-module
        (phi: +1 read-module-body)
        ;; the names in the code from compiler.ss
        (rename: begin c%begin) (rename: def c%def) (rename: export c%export) (rename: if c%if) (rename: import c%import)
        (rename: lambda c%lambda) (rename: let c%let) (rename: let* c%let*) (rename: letrec c%letrec) (rename: quote c%quote)
        (rename: quote quote) (rename: set! c%set!) (rename: void c%void) (rename: not c%not) (rename: and c%and) (rename: or c%or)
        (rename: case c%case) (rename: else c%else)
        (rename: + c%+) (rename: - c%-) (rename: * c%*) (rename: < c%<) (rename: <= c%<=) (rename: > c%>) (rename: >= c%>=)
        (rename: = c%=) (rename: quotient c%quotient) (rename: fxquotient c%fxquotient) (rename: fxremainder c%fxremainder)
        (rename: bitwise-and c%bitwise-and) (rename: bitwise-ior c%bitwise-ior) (rename: bitwise-xor c%bitwise-xor)
        (rename: fl+ c%fl+) (rename: fl- c%fl-) (rename: fl* c%fl*) (rename: fl/ c%fl/) (rename: fl< c%fl<) (rename: fl<= c%fl<=)
        (rename: fl= c%fl=)
        (rename: extract c%extract) (rename: insert c%insert)
        (prefix-out (import: ./c/memory) c%)
        (prefix-out (import: ./c/runtime) c%)
        (prefix-out (import: ./c/library) c%lib-)
        ;; for code in Gerbil that uses a module in C
        pointer? string->pointer pointer->string bytes->pointer pointer->bytes
        ;; what the .ssi of a compiled module calls
        load-module)
