;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Where the manual of Gambit isn't true of Gerbil, or has a mistake: what doc/gambit-doc.ss changes in
;;; the text of a definition. Each entry names the first binding in a definition
;;; or the file for text outside definitions. Each (old new) pair replaces
;;; Markdown that must occur exactly once in that scope. A string
;;; in place of a substitution supplies a description for a bare signature.
(
 ("with-exception-handler"
  ("#<type-exception #2>10"
   "#<RuntimeException #2 continuation: #<continuation #3> exception: #<type-exception #4>>10")
  ;; the last example is an infinite loop
  ("```scheme
> (with-exception-handler"
   "```scheme nocheck
> (with-exception-handler"))
 ("with-exception-catcher"
  ("#<type-exception #2>5"
   "#<RuntimeException #2 continuation: #<continuation #3> exception: #<type-exception #4>>5")
  ("*** ERROR IN (console)@7.1 -- (Argument 2) OUTPUT PORT expected
(write '#<type-exception #3> 9)"
   "*** ERROR IN (console)@7.1 -- (Argument 2) Object OUTPUT PORT expected
(write '#<RuntimeException #5 continuation: #<continuation #6> exception: #<type-exception #7>> 9)"))
 ("raise"
  ("This procedure tail-calls the current exception-handler with *obj*
as the sole argument.  If the exception-handler returns, the
continuation of the call to `raise` is invoked."
   "This procedure calls the current exception-handler with *obj*
as the sole argument.  In Gerbil, unlike in Gambit, it is noncontinuable: the exception-handler
has to escape, as those of `with-catch` and `try` do.  If it returns, the thread ends with *obj* as
its uncaught exception, and in the primordial thread the program exits with status 70.

`raise-continuable` is for an exception-handler that returns. The result is then that of the call to
`raise-continuable`.")
  ("(+ 1 (raise \"hello\"))))
\"hello\"
101"
   "(+ 1 (raise-continuable \"hello\"))))
\"hello\"
101
> (with-catch
    (lambda (exc)
      (pp exc)
      100)
    (lambda ()
      (+ 1 (raise \"hello\"))))
\"hello\"
100"))
 ("abort"
  ("#<noncontinuable-exception #2>"
   "#<RuntimeException #2
   continuation: #<continuation #3>
   exception: #<noncontinuable-exception #4>>"))
 ("deadlock-exception?"
  ("
#<deadlock-exception #2>"
   "
#<RuntimeException #2
   continuation: #<continuation #3>
   exception: #<deadlock-exception #4>>"))
 ("abandoned-mutex-exception?"
  ("
#<abandoned-mutex-exception #2>"
   "
#<RuntimeException #2
   continuation: #<continuation #3>
   exception: #<abandoned-mutex-exception #4>>"))
 ("uncaught-exception?"
  (" #<wrong-number-of-arguments-exception #4>)"
   " #<RuntimeException #4
    continuation: #<continuation #5>
    exception: #<wrong-number-of-arguments-exception #6>>)"))
 ("expression-parsing-exception?"
  ("Expression-parsing-exception objects are raised by the evaluator and
compiler (i.e. the procedures `eval`, `compile-file`, etc)
when the input does not conform to the grammar for expression."
   "Expression-parsing-exception objects are raised by the evaluator and
compiler of the host when the input does not conform to the grammar for
expression.  Gerbil expands the code before they get it, so its `eval` and its compiler find these
mistakes first, and raise a `SyntaxError` instead.")
  ("(eval '(+ do 1))))
(reserved-used-as-variable (do))"
   "(eval '(+ do 1))))
not-expression-parsing-exception
> (with-exception-catcher
    SyntaxError?
    (lambda ()
      (eval '(+ do 1))))
#t"))
 ("type-exception?"
  ("(#(a b c) foo) 2 exact-integer)"
   "(#(a b c) foo) (2 . k) exact-integer)"))
 ("range-exception?"
  ("(\"abcde\" 10) 2)"
   "(\"abcde\" 10) (2 . k))"))
 ("wrong-number-of-values-exception?"
  ("objects are raised by the
`let-values` and `define-values` forms when"
   "objects are raised by the
`let-values` and `define-values` forms of the host when")
  ("to be bound.  The
parameter"
   "to be bound.  The
forms of Gerbil raise an `Error` instead.  The parameter")
  ("(* a b))))
(11 22 33)"
   "(* a b))))
not-wrong-number-of-values-exception
> (with-exception-catcher
    error-message
    (lambda () (let-values (((a b) (values 11 22 33))) (* a b))))
\"Too many values for context\""))
 ("unknown-keyword-argument-exception?"
  ("Unknown-keyword-argument-exception objects are raised when a procedure
accepting"
   "Unknown-keyword-argument-exception objects are raised when a procedure
of the host accepting")
  ("among those that are expected."
   "among those that are expected.  For a procedure of Gerbil, an `Error` is raised instead.")
  ("((lambda (#!key (foo 5)) foo) bar: 11)))
(#<procedure #2> (bar: 11))"
   "((lambda (foo: (foo 5)) foo) bar: 11)))
not-unknown-keyword-argument-exception
> (with-exception-catcher
    error-message
    (lambda () ((lambda (foo: (foo 5)) foo) bar: 11)))
\"Unexpected keyword argument\""))
 ("keyword-expected-exception?"
  ("Keyword-expected-exception objects are raised when a procedure
accepting"
   "Keyword-expected-exception objects are raised when a procedure
of the host accepting")
  ("where a keyword was expected."
   "where a keyword was expected.  For a procedure of Gerbil, a wrong-number-of-arguments-exception is
raised instead.")
  ("((lambda (#!key (foo 5)) foo) 11 22)))
(#<procedure #2> (11 22))"
   "((lambda (foo: (foo 5)) foo) 11 22)))
not-keyword-expected-exception
> (with-exception-catcher
    wrong-number-of-arguments-exception?
    (lambda () ((lambda (foo: (foo 5)) foo) 11 22)))
#t"))
 ("error-exception?"
  ("objects are raised when the `error` procedure is
called."
   "objects are raised when the `error` procedure of the host,
which Gerbil has as `##error`, is called.  The `error` of Gerbil raises an instance of `Error`
instead, which these procedures are not for: use `error?`, `error-message` and `error-irritants`.")
  ("argument of the call to `error` that"
   "argument of the call to `##error` that")
  ("of the call to
`error` that"
   "of the call to
`##error` that")
  ("The `error` procedure raises an error-exception object whose
message field is *message* and parameters field is the list of
values *obj*…"
   "The `error` procedure raises an `Error` whose
message is *message* and whose irritants are the list of
values *obj*…")
  ("(lambda () (error \"unexpected object:\" 123)))
(\"unexpected object:\" (123))"
   "(lambda () (##error \"unexpected object:\" 123)))
(\"unexpected object:\" (123))
> (with-exception-catcher
    handler
    (lambda () (error \"unexpected object:\" 123)))
not-error-exception
> (with-exception-catcher
    error-message
    (lambda () (error \"unexpected object:\" 123)))
\"unexpected object:\""))
 ("fixnum-overflow-exception?"
  ("(fx* 100000 100000)))"
   "(fx* 10000000000 10000000000)))")
  ("(100000 100000))"
   "(10000000000 10000000000))"))

 ;; Numeric operations and homogeneous vectors listed without descriptions.
 ("fixnum?"
  "Test whether the value is an exact integer represented as a fixnum on this target.")
 ("fx*"
  "Multiply the fixnums, returning 1 for no arguments. A product outside the fixnum
range raises an overflow exception.")
 ("fx+"
  "Add the fixnums, returning 0 for no arguments. An out-of-range sum raises an
overflow exception.")
 ("fx-" ("(fx- n1 n2 ...)" "(fx- n1 ...)")
  "Negate a single fixnum or subtract the remaining arguments from the first,
checking for overflow.")
 ("fx<"
  "Test whether successive fixnums are strictly increasing.")
 ("fx<="
  "Test whether successive fixnums are in nondecreasing order.")
 ("fx="
  "Test whether the fixnums have equal values.")
 ("fx>"
  "Test whether successive fixnums are strictly decreasing.")
 ("fx>="
  "Test whether successive fixnums are in nonincreasing order.")
 ("fxabs"
  "Return the absolute value. The least fixnum has no positive fixnum counterpart and
raises an overflow exception.")
 ("fxand"
  "Return the bitwise intersection of the fixnums. With no arguments the result is
-1.")
 ("fxandc1"
  "Return the bits of `n2` that are clear in `n1`.")
 ("fxandc2"
  "Return the bits of `n1` that are clear in `n2`.")
 ("fxarithmetic-shift"
  "Shift `n1` left for positive `n2` and right for negative `n2`, extending the sign
on right shifts.")
 ("fxarithmetic-shift-left"
  "Shift `n1` left by `n2` positions and report overflow if the result cannot fit in
a fixnum.")
 ("fxarithmetic-shift-right"
  "Shift `n1` right by `n2` positions, filling the vacated positions with the sign
bit.")
 ("fxbit-count"
  "Count the one bits in a nonnegative fixnum or the zero bits in the
two's-complement representation of a negative fixnum.")
 ("fxbit-set?"
  "Test bit `n1` of `n2`, numbering from zero at the least significant bit.")
 ("fxeqv"
  "Combine the fixnums by bitwise equivalence. With two arguments a result bit is set
where the input bits agree.")
 ("fxeven?"
  "Test whether the fixnum is divisible by two.")
 ("fxfirst-set-bit"
  "Return the zero-based index of the least significant set bit, or -1 for zero.")
 ("fxif"
  "Select bits from `n2` where the mask `n1` has ones and from `n3` where it has
zeros.")
 ("fxior"
  "Return the bitwise inclusive OR of the fixnums. With no arguments the result is 0.")
 ("fxlength"
  "Return the number of bits needed to represent the fixnum apart from leading copies
of its sign bit.")
 ("fxmax"
  "Return the greatest of the fixnums.")
 ("fxmin"
  "Return the least of the fixnums.")
 ("fxmodulo"
  "Return the remainder with the divisor's sign, or zero when division is exact.")
 ("fxnegative?"
  "Test whether the fixnum is less than zero.")
 ("fxnand"
  "Complement the bitwise AND of the two arguments.")
 ("fxnor"
  "Complement the bitwise OR of the two arguments.")
 ("fxnot"
  "Invert each bit of the fixnum. The result is `-1 - n`.")
 ("fxodd?"
  "Test whether division of the fixnum by two leaves a nonzero remainder.")
 ("fxorc1"
  "Return the bitwise OR of the complement of `n1` with `n2`.")
 ("fxorc2"
  "Return the bitwise OR of `n1` with the complement of `n2`.")
 ("fxpositive?"
  "Test whether the fixnum is greater than zero.")
 ("fxquotient"
  "Divide the fixnums and truncate the quotient toward zero.")
 ("fxremainder"
  "Return the remainder after division with the quotient truncated toward zero. A
nonzero remainder has the dividend's sign.")
 ("fxwrap*"
  "Multiply the arguments, wrapping the result to the target's fixnum width.")
 ("fxwrap+"
  "Add the arguments, wrapping the result to the target's fixnum width.")
 ("fxwrap-" ("(fxwrap- n1 n2 ...)" "(fxwrap- n1 ...)")
  "Negate a single fixnum or subtract the remaining arguments from the first,
wrapping on overflow.")
 ("fxwrapabs"
  "Return the absolute value with wraparound. The least fixnum maps to itself.")
 ("fxwraparithmetic-shift"
  "Shift left or right according to the sign of the count, discarding bits that
overflow the fixnum width.")
 ("fxwraparithmetic-shift-left"
  "Shift left by the given count and discard bits that fall outside the fixnum width.")
 ("fxwraplogical-shift-right"
  "Shift right, filling the vacated positions with zeros even for a negative input.")
 ("fxwrapquotient"
  "Truncate the quotient toward zero and wrap an overflowing result to fixnum width.")
 ("fxxor"
  "Return the bitwise exclusive OR of the arguments. Each result bit records the
parity of that bit across the inputs.")
 ("fxzero?"
  "Test whether the fixnum is zero.")
 ("fxsquare"
  "Multiply the fixnum by itself and report overflow if the square does not fit.")
 ("fxwrapsquare"
  "Square the fixnum and retain the low bits that fit in the target fixnum
representation.")
 ("flonum?"
  "Test whether the object has the floating-point representation used by the `fl`
operations.")
 ("fixnum->flonum"
  "Convert a fixnum to a flonum. Large integers may round to a nearby representable
value.")
 ("fl*"
  "Multiply the flonums. The empty product is `1.0`.")
 ("fl+"
  "Add the flonums. The empty sum is `0.0`.")
 ("fl-" ("(fl- x1 x2 ...)" "(fl- x1 ...)")
  "Negate one flonum or subtract each remaining argument from the first in order.")
 ("fl/" ("(fl/ x1 x2)" "(fl/ x1 ...)")
  "Return the reciprocal of a single flonum or divide the first by each remaining
argument in order.")
 ("fl<"
  "Test whether successive flonums are strictly increasing.")
 ("fl<="
  "Test whether successive flonums are in nondecreasing order.")
 ("fl="
  "Test numerical equality of the flonums. Positive and negative zero compare equal.")
 ("fl>"
  "Test whether successive flonums are strictly decreasing.")
 ("fl>="
  "Test whether successive flonums are in nonincreasing order.")
 ("flabs"
  "Return the magnitude of the flonum, mapping either signed zero to positive zero.")
 ("flacos"
  "Return the inverse cosine in radians.")
 ("flasin"
  "Return the inverse sine in radians.")
 ("flatan"
  "Return the arctangent in radians. The two-argument form uses the signs of both
coordinates to select the quadrant of the point `(x, y)`.")
 ("flceiling"
  "Round toward positive infinity and return the result as a flonum.")
 ("flcos"
  "Return the cosine of an angle in radians.")
 ("fldenominator"
  "Return the denominator of the reduced fraction represented by a finite flonum, as
a flonum.")
 ("fleven?"
  "Test whether the value represents an even integer.")
 ("flexp"
  "Return the exponential of `x` with base e.")
 ("flexpt"
  "Raise `x` to the power `y` using floating-point arithmetic.")
 ("flhypot"
  "Return the length of the vector with components `x` and `y`.")
 ("flfinite?"
  "Test whether the flonum is finite, excluding infinities and NaNs.")
 ("flfloor"
  "Round toward negative infinity and return the result as a flonum.")
 ("flinfinite?"
  "Recognize positive and negative infinity.")
 ("flinteger?"
  "Test whether the flonum is finite and has no fractional part.")
 ("fllog"
  "Return the natural logarithm of `x`.")
 ("flmax"
  "Return the maximum of the supplied flonums.")
 ("flmin"
  "Return the minimum of the supplied flonums.")
 ("flnan?"
  "Test whether the value is a floating-point NaN.")
 ("flnegative?"
  "Test whether the flonum is strictly less than zero. Negative zero also returns
`#f`.")
 ("flnumerator"
  "Return the numerator of the reduced fraction represented by a finite flonum, as a
flonum.")
 ("flodd?"
  "Test whether the value represents an odd integer.")
 ("flpositive?"
  "Test whether the flonum is strictly greater than zero.")
 ("flround"
  "Round to the nearest integral flonum, choosing the even neighbor on a tie.")
 ("flsin"
  "Return the sine of an angle in radians.")
 ("flsqrt"
  "Return the floating-point square root of `x`.")
 ("fltan"
  "Return the tangent of an angle in radians.")
 ("fltruncate"
  "Discard the fractional part by rounding toward zero, returning a flonum.")
 ("flzero?"
  "Recognize either signed floating-point zero.")
 ("fl+*"
  "Compute `x1 * x2 + x3` with a fused multiply and add, avoiding separate rounding
of the intermediate product.")
 ("flacosh"
  "Return the inverse hyperbolic cosine.")
 ("flasinh"
  "Return the inverse hyperbolic sine.")
 ("flatanh"
  "Return the inverse hyperbolic tangent.")
 ("flcosh"
  "Return the hyperbolic cosine.")
 ("flexpm1"
  "Compute the exponential of `x` minus one, retaining precision for arguments close
to zero.")
 ("flilogb"
  "Return the base-two exponent of the magnitude of a finite nonzero flonum as an
integer.")
 ("fllog1p"
  "Compute the natural logarithm of `1 + x`, retaining precision for arguments close
to zero.")
 ("flscalbn" ("(flscalbn x)" "(flscalbn x n)")
  "Scale `x` by two raised to the fixnum exponent `n`.")
 ("flsinh"
  "Return the hyperbolic sine.")
 ("flsquare"
  "Multiply the flonum by itself.")
 ("fltanh"
  "Return the hyperbolic tangent.")
 ("balanced-quotient"
  "Return the quotient that places the remainder in the half-open interval from
negative half to positive half the magnitude of the divisor.")
 ("balanced-remainder"
  "Return the remainder nearest zero, choosing the negative remainder when the two
candidates have equal magnitude.")
 ("balanced/"
  "Return the balanced quotient and remainder as two values. The remainder includes
the negative half-divisor boundary and excludes the positive one.")
 ("ceiling-quotient"
  "Return the quotient rounded toward positive infinity.")
 ("ceiling-remainder"
  "Return the dividend minus the divisor times the ceiling quotient.")
 ("ceiling/"
  "Return the ceiling quotient and its remainder as two values. A nonzero remainder
has the opposite sign to the divisor.")
 ("euclidean-quotient"
  "Return the integer quotient that makes the remainder nonnegative and smaller than
the absolute divisor.")
 ("euclidean-remainder"
  "Return the nonnegative remainder, even when either operand is negative.")
 ("euclidean/"
  "Return the Euclidean quotient and nonnegative remainder as two values.")
 ("round-quotient"
  "Return the quotient rounded to the nearest integer, choosing an even quotient on
ties.")
 ("round-remainder"
  "Return the dividend minus the divisor times the quotient rounded to nearest with
ties to even.")
 ("round/"
  "Return the rounded quotient and corresponding remainder as two values. A tie
selects the even quotient.")
 ("s8vector?"
  "Each element is a signed 8-bit integer from -128 through 127. `make-s8vector`
allocates by length and `s8vector` takes the elements directly. `s8vector-set`
returns an updated copy and `s8vector-set!` changes the original.")
 ("u8vector?"
  "Each element is a unsigned 8-bit integer from 0 through 255. `make-u8vector`
allocates by length and `u8vector` takes the elements directly. `u8vector-set`
returns an updated copy and `u8vector-set!` changes the original.")
 ("s16vector?"
  "Each element is a signed 16-bit integer from -32768 through 32767.
`make-s16vector` allocates by length and `s16vector` takes the elements directly.
`s16vector-set` returns an updated copy and `s16vector-set!` changes the original.")
 ("u16vector?"
  "Each element is a unsigned 16-bit integer from 0 through 65535. `make-u16vector`
allocates by length and `u16vector` takes the elements directly. `u16vector-set`
returns an updated copy and `u16vector-set!` changes the original.")
 ("s32vector?"
  "Each element is a signed 32-bit integer from -2147483648 through 2147483647.
`make-s32vector` allocates by length and `s32vector` takes the elements directly.
`s32vector-set` returns an updated copy and `s32vector-set!` changes the original.")
 ("u32vector?"
  "Each element is a unsigned 32-bit integer from 0 through 4294967295.
`make-u32vector` allocates by length and `u32vector` takes the elements directly.
`u32vector-set` returns an updated copy and `u32vector-set!` changes the original.")
 ("s64vector?"
  "Each element is a signed 64-bit integer from -9223372036854775808 through
9223372036854775807. `make-s64vector` allocates by length and `s64vector` takes
the elements directly. `s64vector-set` returns an updated copy and
`s64vector-set!` changes the original.")
 ("u64vector?"
  "Each element is a unsigned 64-bit integer from 0 through 18446744073709551615.
`make-u64vector` allocates by length and `u64vector` takes the elements directly.
`u64vector-set` returns an updated copy and `u64vector-set!` changes the original.")
 ("f32vector?"
  "Each element occupies 32 bits in floating-point representation. `make-f32vector`
allocates by length and `f32vector` takes the elements directly. `f32vector-set`
returns an updated copy and `f32vector-set!` changes the original.")
 ("f64vector?"
  "Each element occupies 64 bits in floating-point representation. `make-f64vector`
allocates by length and `f64vector` takes the elements directly. `f64vector-set`
returns an updated copy and `f64vector-set!` changes the original.")
 ("vectors.md"
  ("> (v)" "> v"))
 ("char->integer"
  ("> (integer->char (char->integer #\\u1234))
#\\u1234"
   "> (integer->char (char->integer #\\u1234))
#\\ሴ"))
 ("current-exception-handler"
  ("```scheme
> (current-exception-handler)"
   "```scheme nocheck
> (current-exception-handler)"))
 ("random-integer"
  ("```scheme
> (random-integer 100)"
   "```scheme nocheck
> (random-integer 100)"))
 ("random-real"
  ("```scheme
> (random-real)"
   "```scheme nocheck
> (random-real)"))
 ("random-u8vector"
  ("```scheme
> (random-u8vector 10)"
   "```scheme nocheck
> (random-u8vector 10)"))
 ("random-f64vector"
  ("```scheme
> (random-f64vector 3)"
   "```scheme nocheck
> (random-f64vector 3)"))
 ("random-source-state-ref"
  ("```scheme
> (define s (random-source-state-ref default-random-source))"
   "```scheme nocheck
> (define s (random-source-state-ref default-random-source))"))
 ("random-source-randomize!"
  ("```scheme
> (define s (random-source-state-ref default-random-source))"
   "```scheme nocheck
> (define s (random-source-state-ref default-random-source))"))
 ("random-source-make-reals"
  ("
.857402537562821
"
   "
.8574025375628211
"))
 ("string->uninterned-symbol"
  ("> (string->uninterned-symbol \"foo\")
#:foo:"
   "> (string->uninterned-symbol \"foo\")
#:foo"))
 ("display-continuation-backtrace"
  ("```scheme
> (define x #f)"
   "```scheme nocheck
> (define x #f)"))
 ("readtable-sharing-allowed?"
  ("```scheme
> (define (wr obj allow?)"
   "```scheme nocheck
> (define (wr obj allow?)")
  ("
4196
"
   "
9772
")
  ("```scheme
> (define (wr obj)"
   "```scheme nocheck
> (define (wr obj)")
  ("
13114
"
   "
18932
"))
 ("readtable-max-unescaped-char"
  ("`#f`.

For example:

```scheme
> (define rt"
   "`#f`.

In Gerbil, the output port of the REPL has the default, `#f`, and writes UTF-8, so it writes `é` as it is.

For example:

```scheme
> (define rt")
  ("> (readtable-max-unescaped-char rt)
#\\delete"
   "> (readtable-max-unescaped-char rt)
#f")
  ("> (string (integer->char 233))
\"\\351\""
   "> (string (integer->char 233))
\"é\"")
  ("> (f #\\delete)
\"\\\"\\\\351\\\"\""
   "> (f #\\delete)
\"\\\"\\\\xe9;\\\"\"")
  ("> (string-length (f #\\delete))
6"
   "> (string-length (f #\\delete))
7")
  ("> (f #\\U0010ffff)
\"\\\"\\351\\\"\""
   "> (f #\\U0010ffff)
\"\\\"é\\\"\""))
 ("readtable-start-syntax"
  ("For example:

```scheme
> (+ 2 3)"
   "In Gerbil, the infix syntax reads, but `2+3;` raises an error: see SIX in [Syntax](syntax.md).

For example:

```scheme nocheck
> (+ 2 3)"))
 ("object->serial-number"
  ("```scheme
> (define z (list (lambda (x) (* x x)) (lambda (y) (/ 1 y))))"
   "```scheme nocheck
> (define z (list (lambda (x) (* x x)) (lambda (y) (/ 1 y))))"))
 ("object->u8vector"
  ("```scheme
> (define (make-adder x) (lambda (y) (+ x y)))"
   "```scheme nocheck
> (define (make-adder x) (lambda (y) (+ x y)))")
  ("
1639
"
   "
4406
")
  ("> (pp b)
(lambda (y) (+ x y))"
   "> (pp b)
(lambda (#0=#:y74) (+ #:x72 #0#))"))
 ("thread-quantum"
  ("```scheme
> (thread-quantum-set! (current-thread) 1.5)"
   "```scheme nocheck
> (thread-quantum-set! (current-thread) 1.5)"))
 ("thread-start!"
  ("```scheme
> (let ((t (thread-start! (make-thread (lambda () (write 'a))))))"
   "```scheme nocheck
> (let ((t (thread-start! (make-thread (lambda () (write 'a))))))"))
 ("runtime-options.md"
  ("The `epoll=yes` option makes the thread scheduler wait for
devices with the epoll system calls of Linux instead of `select`
or `poll`.  With those each wait costs more the more devices
threads are waiting for; with epoll only the devices that are ready
matter.  It is meant for servers with many open connections.  The
default is `epoll=no`.  The option is ignored on other"
   "Gerbil defaults to `epoll=yes` on supported single-processor Linux
builds. Standalone Gambit defaults to `epoll=no`. With epoll, the kernel
tracks registered sockets across waits. This reduces scheduler work
when many connections are idle. Use `-:epoll=no` as the first argument
or set `GAMBOPT=epoll=no` to use the previous scheduler.
The option is ignored on other"))
 ("syntax.md"
  ("Here is an example showing some of the predefined syntax and
semantics of SIX:

```scheme
"
   "Here is an example showing some of the predefined syntax and
semantics of SIX. In Gerbil, the reader reads SIX, but the `six.` forms don't have the meaning that Gambit gives them, so these examples raise an error at the prompt of `gxi`. In Gerbil, SIX is JavaScript: see [JavaScript interoperation](../std/js.md).

```scheme nocheck
"))
 ("force-output"
  ("```scheme
> (define p (open-tcp-client \"www.iro.umontreal.ca:80\"))"
   "```scheme nocheck
> (define p (open-tcp-client \"www.iro.umontreal.ca:80\"))"))
 ("close-input-port"
  ("```scheme
> (define p (open-tcp-client \"www.iro.umontreal.ca:80\"))"
   "```scheme nocheck
> (define p (open-tcp-client \"www.iro.umontreal.ca:80\"))"))
 ("input-port-timeout-set!"
  ("```scheme
> (input-port-timeout-set! (repl-input-port) 60)"
   "```scheme nocheck
> (input-port-timeout-set! (repl-input-port) 60)"))
 ("read-line"
  ("```scheme
> (define (split sep)"
   "```scheme nocheck
> (define (split sep)"))
 ("read-substring"
  ("```scheme
> (define s (make-string 10 #\\x))"
   "```scheme nocheck
> (define s (make-string 10 #\\x))"))
 ("read-subu8vector"
  ("```scheme
> (define v (make-u8vector 10))"
   "```scheme nocheck
> (define v (make-u8vector 10))"))
 ("open-process"
  ("```scheme
> (with-input-from-process \"date\" read-line)"
   "```scheme nocheck
> (with-input-from-process \"date\" read-line)"))
 ("process-pid"
  ("```scheme
> (let ((p (open-process \"sort\")))"
   "```scheme nocheck
> (let ((p (open-process \"sort\")))"))
 ("open-tcp-client"
  ("```scheme
> (define p (open-tcp-client (list port-number: 8080"
   "```scheme nocheck
> (define p (open-tcp-client (list port-number: 8080"))
 ("open-tcp-server"
  ("```scheme
> (define s (open-tcp-server (list local-address: \"*\""
   "```scheme nocheck
> (define s (open-tcp-server (list local-address: \"*\""))
 ("tcp-service-register!"
  ("```scheme
> (tcp-service-register!"
   "```scheme nocheck
> (tcp-service-register!"))
 ("make-tls-context"
  ("```scheme
(define (https-get host document)"
   "```scheme nocheck
(define (https-get host document)"))
 ("thread-priority-boost"
  ("```scheme
> (thread-priority-boost-set! (current-thread) 2.5)"
   "```scheme nocheck
> (thread-priority-boost-set! (current-thread) 2.5)"))
 ("symbol-hash"
  ("
444471047
"
   "
74733793
"))
 ("keyword-hash"
  ("
444471047
"
   "
74733793
"))
 ("string=?-hash"
  ("
444471047
"
   "
74733793
"))
 ("string-ci=?-hash"
  ("
444471047
"
   "
74733793
"))
 ("eqv?-hash"
  ("
496387656
"
   "
362620328
"))
 ("equal?-hash"
  ("
442438567
"
   "
34653708
"))
 ("make-will"
  ("```scheme
> (define a (list 123))"
   "```scheme nocheck
> (define a (list 123))"))
 ("table-for-each"
  ("square)
(2 4)
(3 9)
"
   "square)
(3 9)
(2 4)
"))
 ("table->list"
  ("
((3 . 9) (2 . 4))
"
   "
((2 . 4) (3 . 9))
"))
 ("list->table"
  ("
((a . 1) (b . 2) (c . 3))
"
   "
((c . 3) (b . 2) (a . 1))
"))
 ("table-copy"
  ("
((a . 1) (b . 99) (c . 3))
"
   "
((c . 3) (b . 99) (a . 1))
")
  ("
((a . 1) (b . 2) (c . 3))
"
   "
((c . 3) (b . 2) (a . 1))
"))
 ("table-merge!"
  ("
((a . 1) (b . 2) (c . 3) (z . 6))
"
   "
((a . 1) (z . 6) (b . 2) (c . 3))
")
  ("
((a . 4) (b . 5) (c . 3) (z . 6))
"
   "
((a . 4) (z . 6) (b . 5) (c . 3))
"))
 ("table-merge"
  ("
((a . 1) (b . 2) (c . 3) (z . 6))
"
   "
((a . 1) (z . 6) (b . 2) (c . 3))
")
  ("
((a . 4) (b . 5) (c . 3) (z . 6))
"
   "
((a . 4) (z . 6) (b . 5) (c . 3))
"))
 ("heap-overflow-exception?"
  ("```scheme
> (define (handler exc)
    (if (heap-overflow-exception? exc)"
   "```scheme nocheck
> (define (handler exc)
    (if (heap-overflow-exception? exc)"))
 ("thread-base-priority"
  ("```scheme
> (thread-base-priority-set! (current-thread) 12.3)"
   "```scheme nocheck
> (thread-base-priority-set! (current-thread) 12.3)"))
 ("stack-overflow-exception?"
  ("```scheme
> (define (handler exc)
    (if (stack-overflow-exception? exc)"
   "```scheme nocheck
> (define (handler exc)
    (if (stack-overflow-exception? exc)"))
 ("thread-sleep!"
  ("```scheme
; a clock with a gradual drift:"
   "```scheme nocheck
; a clock with a gradual drift:"))
 ("open-directory"
  ("```scheme
> (let ((p (open-directory (list path: \"../examples\""
   "```scheme nocheck
> (let ((p (open-directory (list path: \"../examples\""))
 ("current-thread"
  ("```scheme
> (current-thread)
#<thread #1 primordial>"
   "```scheme nocheck
> (current-thread)
#<thread #1 primordial>"))
 ("file-exists-exception?"
  ("```scheme
> (define (handler exc)
    (if (file-exists-exception? exc)"
   "```scheme nocheck
> (define (handler exc)
    (if (file-exists-exception? exc)"))
 ("permission-denied-exception?"
  ("```scheme
> (define (handler exc)
    (if (permission-denied-exception? exc)"
   "```scheme nocheck
> (define (handler exc)
    (if (permission-denied-exception? exc)"))
)
