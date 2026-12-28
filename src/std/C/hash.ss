;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; a hash of text, for the names in the cache of :std/C/import
;;;
;;; It finds what has changed, and isn't for security. A digest would need libcrypto, and then the modules of the crypto library
;;; couldn't use a header themselves.
(export text-hash)

;; Four polynomials over the bytes, modulo primes below 2^31 and with bases below 2^29, so that
;; every product is a fixnum: 124 bits, as 32 hex digits
(def (text-hash (str : :string))
  => :string
  (let (bytes (string->utf8 str))
    (string-append (polynomial bytes 2147483647 442345631) (polynomial bytes 2147483629 390116891)
                   (polynomial bytes 2147483587 508873427) (polynomial bytes 2147483579 276903253))))

(def (polynomial (bytes : :u8vector) (prime : :fixnum) (base : :fixnum))
  => :string
  (let (size (u8vector-length bytes))
    (let loop ((i 0) (r 1))
      (declare (fixnum))
      (if (fx< i size)
        ;; + 1, or zeros at the start would be nothing
        (loop (fx1+ i) (fxmodulo (fx+ (fx* r base) (u8vector-ref bytes i) 1) prime))
        (let (hex (number->string r 16))
          (string-append (make-string (fx- 8 (string-length hex)) #\0) hex))))))
