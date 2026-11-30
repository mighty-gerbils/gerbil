;;; -*- Gerbil -*-
;;; © vyzo
;;; IO port adapter tests
(import :std/test
        :std/error
        :std/iter
        :std/sync/barrier
        ../interface
        ./buffer
        ./cache
        ./api)
(export binary-input-port-test
        binary-output-port-test)

(def (make-test-u8vector size)
  (let (u8v (make-u8vector size))
    (for (i (in-range size))
      (u8vector-set! u8v i (modulo i 256)))
    u8v))

(def binary-input-port-test
  (test-suite "binary input port"
    (test-case "u8vector input"
      (let* ((u8v (make-test-u8vector 1024))
             (brd (open-buffered-reader (open-input-u8vector u8v)))
             (buf (make-u8vector 64)))
        (for (i (in-range 16))
          (check (BufferedReader-read brd buf) => 64)
          (for (j (in-range 64))
            (check (u8vector-ref buf j) => (modulo (+ (* i 64) j) 256))))
        (check (BufferedReader-read brd buf) => 0)
        (check-exception (BufferedReader-read brd buf 0 64 1) io-error?)
        (check-exception (BufferedReader-read brd buf 0 64 30) io-error?)
        (check-exception (BufferedReader-read brd buf 0 64 64) io-error?)))

    (test-case "u8 input"
      (let* ((u8v (make-test-u8vector 1024))
             (brd (open-buffered-reader (open-input-u8vector u8v))))
        (for (i (in-range 1024))
          (check (BufferedReader-peek-u8 brd) => (modulo i 256))
          (check (BufferedReader-read-u8 brd) => (modulo i 256)))
        (check (BufferedReader-peek-u8 brd) ? eof-object?)
        (check (BufferedReader-read-u8 brd) ? eof-object?)))

    (test-case "input skipping"
      (let* ((u8v (make-test-u8vector 1024))
             (brd (open-buffered-reader (open-input-u8vector u8v)))
             (buf (make-u8vector 64)))
        (BufferedReader-skip brd 3)
        (check (BufferedReader-read brd buf) => 64)
        (for (i (in-range 64))
          (check (u8vector-ref buf i) => (modulo (+ i 3) 256)))
        (BufferedReader-skip brd 950)
        (u8vector-fill! buf 0)
        (check (BufferedReader-read brd buf) => 7)
        (for (i (in-range 7))
          (check (u8vector-ref buf i) => (modulo (+ 1017 i) 256)))
        (for (i (in-range 7 64))
          (check (u8vector-ref buf i) => 0))))

    (test-case "input delimiting"
      (let* ((u8v (make-test-u8vector 1024))
             (brd (open-buffered-reader (open-input-u8vector u8v)))
             (buf (make-u8vector 64)))
        (BufferedReader-skip brd 7)
        (let (dbrd (BufferedReader-delimit brd 10))
          (check (BufferedReader-read dbrd buf) => 10)
          (for (i (in-range 10))
            (check (u8vector-ref buf i) => (+ 7 i)))
          (for (i (in-range 10 64))
            (check (u8vector-ref buf i) => 0))
          (check (BufferedReader-read dbrd buf) => 0))
        (check (BufferedReader-read brd buf) => 64)
        (for (i (in-range 64))
          (check (u8vector-ref buf i) => (modulo (+ 17 i) 256)))))

    (test-case "integer input"
      (let* ((u8v (u8vector
                   ;; u16
                   #x01 #x02
                   ;; u32
                   #x01 #x02 #x03 #x04
                   ;; u64
                   #x01 #x02 #x03 #x04 #x05 #x06 #x07 #x08
                   ;; s16
                   #x01 #x02
                   #x81 #x02
                   ;; s32
                   #x01 #x02 #x03 #x04
                   #x81 #x02 #x03 #x04
                   ;; s64
                   #x01 #x02 #x03 #x04 #x05 #x06 #x07 #x08
                   #x81 #x02 #x03 #x04 #x05 #x06 #x07 #x08
                   ;; varuint
                   #xaf #x96 #x13
                   ;; varint
                   #xde #xac #x26
                   #xdd #xac #x26
                   ))
             (brd (open-buffered-reader (open-input-u8vector u8v))))
        (check (BufferedReader-read-u16 brd) => #x0102)
        (check (BufferedReader-read-u32 brd) => #x01020304)
        (check (BufferedReader-read-u64 brd) => #x0102030405060708)
        (check (BufferedReader-read-s16 brd) => #x0102)
        (check (BufferedReader-read-s16 brd) => -32510)
        (check (BufferedReader-read-s32 brd) => #x01020304)
        (check (BufferedReader-read-s32 brd) => -2130574588)
        (check (BufferedReader-read-s64 brd) => #x0102030405060708)
        (check (BufferedReader-read-s64 brd) => -9150748177064392952)
        (check (BufferedReader-read-varuint brd) => 314159)
        (check (BufferedReader-read-varint brd) => 314159)
        (check (BufferedReader-read-varint brd) => -314159)))

    (test-case "char input"
      (let* ((input "the quick brown fox jumped over the lazy dog")
             (brd (open-buffered-reader (open-input-u8vector (string->utf8 input)))))
        (for (char (string->list input))
          (check (BufferedReader-read-char-utf8 brd) => char))
        (check (BufferedReader-read-char-utf8 brd) ? eof-object?)))

    (test-case "4-byte char input (generic path)"
      ;; port-input-buffer is not a basic-input-buffer so read-char-utf8 always
      ;; uses bio-read-char-utf8-generic, including the 4-byte emoji branch.
      (let* ((input "café 中文 \U0001F600 résumé")
             (brd (open-buffered-reader (open-input-u8vector (string->utf8 input)))))
        (for (char (string->list input))
          (check (BufferedReader-read-char-utf8 brd) => char))
        (check (BufferedReader-read-char-utf8 brd) ? eof-object?)))

    (test-case "peek char input"
      ;; peek-char-utf8 must not consume the character; subsequent peek/read must return
      ;; the same char.  Tests both ASCII and multi-byte code points via the generic
      ;; port-input-buffer path (not a basic-input-buffer).
      (let* ((input "café \U0001F600")
             (chars (string->list input))
             (brd (open-buffered-reader (open-input-u8vector (string->utf8 input)))))
        (for (char chars)
          (check (BufferedReader-peek-char-utf8 brd) => char) ; peek doesn't consume
          (check (BufferedReader-peek-char-utf8 brd) => char) ; idempotent
          (check (BufferedReader-read-char-utf8 brd) => char)) ; now consume
        (check (BufferedReader-peek-char-utf8 brd) ? eof-object?)))

    (test-case "string input"
      (let* ((input "the quick brown fox jumped over the lazy dog")
             (brd (open-buffered-reader (open-input-u8vector (string->utf8 input))))
             (buf (make-string 16)))
        (for (i (in-range (fx/ (fx+ (string-length input) 15) 16)))
          (let* ((expected-chars (min 16 (fx- (string-length input) (* i 16))))
                 (expected-output (substring input (* i 16) (+ (* i 16) expected-chars))))
            (check (BufferedReader-read-string-utf8 brd buf) => expected-chars)
            (check (substring buf 0 expected-chars) => expected-output)))))

    (test-case "line input"
      (let ((input1 "the quick brown fox jumped over the lazy dog")
            (input2 "the quick brown fox jumped over the lazy dog\n")
            (input3 "the quick brown fox jumped over the lazy dog\r\n"))
        (let (brd (open-buffered-reader (open-input-u8vector (string->utf8 input1))))
          (check (BufferedReader-read-line-utf8 brd) => input1))
        (let (brd (open-buffered-reader (open-input-u8vector (string->utf8 input2))))
          (check (BufferedReader-read-line-utf8 brd) => input1))
        (let (brd (open-buffered-reader (open-input-u8vector (string->utf8 input2))))
          (check (BufferedReader-read-line-utf8 brd #\newline #t) => input2))
        (let (brd (open-buffered-reader (open-input-u8vector (string->utf8 input3))))
          (check (BufferedReader-read-line-utf8 brd '(#\return #\newline)) => input1))
        (let (brd (open-buffered-reader (open-input-u8vector (string->utf8 input3))))
          (check (BufferedReader-read-line-utf8 brd '(#\return #\newline) #t) => input3))))))

(def binary-output-port-test
  (test-suite "buffered writer"
    (test-case "u8vector output"
      (let* ((u8v (make-test-u8vector 1024))
             (port (open-output-u8vector))
             (bwr (open-buffered-writer port 128)))
        (for (i (in-range 16))
          (check (BufferedWriter-write bwr u8v (* i 64) (* (+ i 1) 64)) => 64))
        (check (get-output-u8vector port) => u8v)))

    (test-case "u8 output"
      (let* ((u8v (make-test-u8vector 1024))
             (port (open-output-u8vector))
             (bwr (open-buffered-writer port 128)))
        (for (i (in-range 1024))
          (check (BufferedWriter-write-u8 bwr (u8vector-ref u8v i)) => 1))
        (check (get-output-u8vector port) => u8v)))

    (test-case "integer output"
      (let* ((u8v (u8vector
                   ;; u16
                   #x01 #x02
                   ;; u32
                   #x01 #x02 #x03 #x04
                   ;; u64
                   #x01 #x02 #x03 #x04 #x05 #x06 #x07 #x08
                   ;; s16
                   #x01 #x02
                   #x81 #x02
                   ;; s32
                   #x01 #x02 #x03 #x04
                   #x81 #x02 #x03 #x04
                   ;; s64
                   #x01 #x02 #x03 #x04 #x05 #x06 #x07 #x08
                   #x81 #x02 #x03 #x04 #x05 #x06 #x07 #x08
                   ;; varuint
                   #xaf #x96 #x13
                   ;; varint
                   #xde #xac #x26
                   #xdd #xac #x26
                   ))
             (port (open-output-u8vector))
             (bwr (open-buffered-writer port)))
        (check (BufferedWriter-write-u16 bwr #x0102) => 2)
        (check (BufferedWriter-write-u32 bwr #x01020304) => 4)
        (check (BufferedWriter-write-u64 bwr #x0102030405060708) => 8)
        (check (BufferedWriter-write-s16 bwr #x0102) => 2)
        (check (BufferedWriter-write-s16 bwr -32510) => 2)
        (check (BufferedWriter-write-s32 bwr #x01020304) => 4)
        (check (BufferedWriter-write-s32 bwr -2130574588) => 4)
        (check (BufferedWriter-write-s64 bwr #x0102030405060708) => 8)
        (check (BufferedWriter-write-s64 bwr -9150748177064392952) => 8)
        (check (BufferedWriter-write-varuint bwr 314159) => 3)
        (check (BufferedWriter-write-varint bwr 314159) => 3)
        (check (BufferedWriter-write-varint bwr -314159) => 3)
        (check (get-output-u8vector port) => u8v)))

    (test-case "char output"
      (let* ((input "the quick brown fox jumped over the lazy dog")
             (output (string->utf8 input))
             (port (open-output-u8vector))
             (bwr (open-buffered-writer port)))
        (for (char (string->list input))
          (check (BufferedWriter-write-char-utf8 bwr char) => 1))
        (check (get-output-u8vector port) => output)))

    (test-case "string output"
      (let* ((input "the quick brown fox jumped over the lazy dog")
             (output (string->utf8 input))
             (port (open-output-u8vector))
             (bwr (open-buffered-writer port)))
        (for (i (in-range (fx/ (fx+ (string-length input) 15) 16)))
          (let* ((input-start (* i 16))
                 (input-end (fxmin (* (+ i 1) 16) (string-length input)))
                 (expected-chars (fx- input-end input-start)))
            (check (BufferedWriter-write-string-utf8 bwr input input-start input-end) => expected-chars)))
        (check (get-output-u8vector port) => output)))

    (test-case "line output"
      (let ((input "the quick brown fox jumped over the lazy dog")
            (output1 (string->utf8 "the quick brown fox jumped over the lazy dog\n"))
            (output2 (string->utf8 "the quick brown fox jumped over the lazy dog\r\n")))
        (let* ((port (open-output-u8vector))
               (bwr (open-buffered-writer port)))
          (check (BufferedWriter-write-line-utf8 bwr input) => (fx+ (string-length input) 1))
          (check (get-output-u8vector port) => output1))
        (let* ((port (open-output-u8vector))
               (bwr (open-buffered-writer port)))
          (check (BufferedWriter-write-line-utf8 bwr input '(#\return #\newline)) => (fx+ (string-length input) 2))
          (check (get-output-u8vector port) => output2))))

    (test-case "textual port output"
      ;; open-buffered-writer must accept textual (non-binary) output ports
      (let* ((input "héllo wörld")
             (port  (open-output-string))
             (bwr   (open-buffered-writer port)))
        (BufferedWriter-write-string-utf8 bwr input)
        (BufferedWriter-flush bwr)
        (check (get-output-string port) => input)))

    (test-case "textual port input"
      ;; open-buffered-reader must accept textual (non-binary) input ports symmetrically
      (let* ((input "héllo wörld")
             (port  (open-input-string input))
             (brd   (open-buffered-reader port))
             (buf   (make-string (string-length input))))
        (check (BufferedReader-read-string-utf8 brd buf) => (string-length input))
        (check buf => input)))

    (test-case "SMP concurrent BIO close/detach storm (zero buffer-cache double-put)"
      (let* ((vm-cores (##current-vm-processor-count))
             (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                            (let ((v (and s (string->number s))))
                              (if (and (fixnum? v) (fx> v 0)) v 0))))
             (cores (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
             (nworkers (fx* 2 cores)))
        (let loop ((round 0))
          (when (fx< round 12)
            (let* ((brd (open-buffered-reader (open-input-string "hello smp bio world")))
                   (bwr (open-buffered-writer (open-output-string)))
                   (pbr (open-buffered-reader (open-input-u8vector #u8(1 2 3 4 5 6 7 8))))
                   (_ (BufferedReader-put-back pbr 42))
                   (bar (make-barrier (fx+ nworkers 1)))
                   (workers
                    (let mk ((i 0) (acc []))
                      (if (fx< i nworkers)
                        (mk (fx+ i 1)
                            (cons
                             (spawn/name `(smp-bio-close ,round ,i)
                               (lambda ()
                                 (barrier-post! bar)
                                 (barrier-wait! bar)
                                 (if (fx= (fxmodulo i 2) 0)
                                   (begin
                                     (ignore-errors (Closer-close brd))
                                     (ignore-errors (Closer-close bwr))
                                     (ignore-errors (Closer-close pbr)))
                                   (begin
                                     (ignore-errors (buffer-detach! brd))
                                     (ignore-errors (buffer-detach! bwr))
                                     (ignore-errors (buffer-detach! pbr))))
                                 'ok))
                             acc))
                        acc))))
              (barrier-post! bar)
              (barrier-wait! bar)
              (for-each (lambda (th) (check (thread-join! th 5.0) => 'ok)) workers))
            (loop (fx+ round 1))))
        ;; Verify global buffer-cache contains zero duplicate u8vector references
        (let ((seen (make-hash-table-eq))
              (bufs []))
          (unwind-protect
            (let lp ((i 0))
              (when (fx< i 48)
                (let ((b (buffer-cache.get default-buffer-size)))
                  (check (hash-key? seen b) => #f)
                  (hash-put! seen b #t)
                  (set! bufs (cons b bufs))
                  (lp (fx+ i 1)))))
            (for-each (lambda (b) (buffer-cache.put! b)) bufs)))))))
