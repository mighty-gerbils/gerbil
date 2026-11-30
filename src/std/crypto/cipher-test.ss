(import :std/test
        :std/error
        :std/io
        :std/sync/barrier
        ./cipher
        ./random)
(export cipher-test)

(def plaintext
  "the quick brown fox jumped over the fence")

(defrule (encrypt-decrypt cipher plaintext)
  (let* ((c (cipher))
         (plain-bytes (string->utf8 plaintext))
         (key (random-bytes (cipher-key-length c)))
         (iv  (random-bytes (cipher-iv-length  c))))
    (check (decrypt (cipher) key iv (encrypt c key iv plain-bytes))
           => plain-bytes)))

(defrule (io-encrypt-decrypt cipher plaintext)
  (let* ((c (cipher))
         (plain-bytes (string->utf8 plaintext))
         (key (random-bytes (cipher-key-length c)))
         (iv  (random-bytes (cipher-iv-length  c))))
    (let ((r (open-buffered-reader plain-bytes))
          (w (open-buffered-writer #f)))
      (io-encrypt! r w c key iv)
      (let* ((b (get-memory-output-u8vector w))
             (r (open-buffered-reader b))
             (w (open-buffered-writer #f)))
        (io-decrypt! r w (cipher) key iv)
        (let (b (get-memory-output-u8vector w))
          (check-equal? b plain-bytes))))))

(def cipher-test
  (test-suite "cipher"
    (test-case "encrypt-decrypt"
      (encrypt-decrypt Cipher::aes-128-cfb plaintext)
      (encrypt-decrypt Cipher::aes-192-cfb plaintext)
      (encrypt-decrypt Cipher::aes-256-cfb plaintext)
      )
    (test-case "io"
      (io-encrypt-decrypt Cipher::aes-128-cfb plaintext)
      (io-encrypt-decrypt Cipher::aes-192-cfb plaintext)
      (io-encrypt-decrypt Cipher::aes-256-cfb plaintext)
      )
    (test-case "SMP concurrent cipher update/copy/final storm (zero double-release/UAF)"
      (let* ((vm-cores (##current-vm-processor-count))
             (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                            (let ((v (and s (string->number s))))
                              (if (and (fixnum? v) (fx> v 0)) v 0))))
             (cores (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
             (nworkers (fx* 2 cores))
             (msg (string->utf8 plaintext)))
        (let loop ((round 0))
          (when (fx< round 8)
            (let* ((c (Cipher::aes-256-cfb))
                   (key (random-bytes (cipher-key-length c)))
                   (iv (random-bytes (cipher-iv-length c)))
                   (_ (encrypt-init! c key iv))
                   (bar (make-barrier (fx+ nworkers 1)))
                   (final-wins (box 0))
                   (mx (make-mutex 'cipher-test))
                   (workers
                    (let mk ((i 0) (acc []))
                      (if (fx< i nworkers)
                        (mk (fx+ i 1)
                            (cons
                             (spawn/name `(smp-cipher-w ,round ,i)
                               (lambda ()
                                 (barrier-post! bar)
                                 (barrier-wait! bar)
                                 (with-catch
                                  (lambda (e)
                                    (unless (ContractViolation? e)
                                      (raise e)))
                                  (lambda ()
                                    (case (fxmodulo i 3)
                                      ((0)
                                       (let ((out (make-u8vector 128)))
                                         (encrypt-update! c out 0 msg)))
                                      ((1)
                                       (let ((cp (cipher-copy c))
                                             (out (make-u8vector 128)))
                                         (encrypt-final! cp out 0)))
                                      (else
                                       (let ((out (make-u8vector 128)))
                                         (encrypt-final! c out 0)
                                         (with-lock mx
                                           (lambda ()
                                             (set-box! final-wins (fx+ (unbox final-wins) 1)))))))))
                                 'ok))
                             acc))
                        acc))))
              (barrier-post! bar)
              (barrier-wait! bar)
              (for-each (lambda (th) (check (thread-join! th 5.0) => 'ok)) workers)
              (check (unbox final-wins) => 1)
              (check-exception (encrypt-final! c (make-u8vector 64) 0) ContractViolation?))
            (loop (fx+ round 1))))))))
