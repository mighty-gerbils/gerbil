;;; -*- Gerbil -*-
;;; © vyzo
;;; HTTP chunked reader and writer
(export open-chunked-reader
        open-chunked-writer)
(import :std/error
        :std/interface
        :std/io
        :std/io/bio/buffer
        :std/iter
        :std/sync/atomic
        ./ioutil)
(declare (mostly-fixnum))

(defstruct chunked-reader
  ((reader    :- BufferedReader) ; underlying reader
   (remaining :- :integer)       ; bytes remaining in current chunk
   (first     :- :boolean)       ; if its the first chunk, no leading \r\n
   (last      :- :boolean))      ; if its the last chunk
  transparent: #f)

(defstruct chunked-writer
  ((writer :- BufferedWriter)
   (last   :- :boolean))
  transparent: #f)

(def (open-chunked-reader (reader : BufferedReader))
  => Reader
  (Reader (make-chunked-reader reader 0 #t #f)))

(def (open-chunked-writer (writer : BufferedWriter))
  => Writer
  (Writer (make-chunked-writer writer #f)))

(def (chunked-reader-read (self   : chunked-reader)
                          (buffer : :u8vector)
                          (start  : :fixnum)
                          (end    : :fixnum)
                          (need   : :fixnum))
  (let ((reader (struct-atomic-ref chunked-reader self reader acquire)))
    (unless reader
      (if (and self.last (fx= need 0))
        (set! end start)
        (raise-io-closed chunked-reader-read "chunked reader is closed")))
    (let loop ((start start :- :fixnum)
               (need  need  :- :fixnum)
               (read  0     :- :fixnum))
      => :fixnum
      (let (want (fx- end start))
        (cond
         ((fx= want 0)
          read)
         (self.last
          (if (fx> need 0)
            (raise-premature-end-of-input chunked-reader-read)
            read))
         ((>= self.remaining want)
          (let (rd (BufferedReader-read reader buffer start end need))
            (cond
             ((fx> rd 0)
              (set! self.remaining
                (- self.remaining rd))
              (fx+ read rd))
             ((fx> need 0)
              (raise-premature-end-of-input chunked-reader-read))
             (else read))))
         ((> self.remaining 0)
          (let (rd (BufferedReader-read reader buffer start (fx+ start self.remaining) need))
            (cond
             ((fx> rd 0)
              (set! self.remaining
                (- self.remaining rd))
              (loop (fx+ start rd)
                    (fxmax (fx- need rd) 0)
                    (fx+ read rd)))
             ((fx> need 0)
              (raise-premature-end-of-input chunked-reader-read))
             (else read))))
         (else
          (read-next-chunk! self reader)
          (loop start need read)))))))

(def (chunked-reader-close (self : chunked-reader))
  => :void
  (let ((reader (struct-atomic-swap! chunked-reader self reader #f acquire-release)))
    (set! self.last #t)
    (when reader
      (BufferedReader-close reader)))
  #!void)

(def (chunked-reader-detach! (self : chunked-reader))
  => :void
  (let ((reader (struct-atomic-swap! chunked-reader self reader #f acquire-release)))
    (when reader
      (unwind-protect
        (let loop ()
          (unless self.last
            (when (> self.remaining 0)
              (BufferedReader-skip reader self.remaining)
              (set! self.remaining 0))
            (read-next-chunk! self reader)
            (loop)))
        (set! self.last #t))))
  #!void)

(def (chunked-writer-write (self   : chunked-writer)
                           (buffer : :u8vector)
                           (start  : :fixnum)
                           (end    : :fixnum))
  (let ((w (struct-atomic-ref chunked-writer self writer acquire)))
    (when (or self.last (not w))
      (raise-io-closed chunked-writer-write "last chunk has been written"))
    (using (writer w :- BufferedWriter)
      (if (fx< start end)
        (begin
          (write-chunk-length! writer (fx- end start))
          (writer.write buffer start end)
          (write-newline! writer)
          (writer.flush)
          (fx- end start))
        0))))

(def (chunked-writer-close (self : chunked-writer))
  => :void
  (let ((w (struct-atomic-swap! chunked-writer self writer #f acquire-release)))
    (set! self.last #t)
    (when w
      (using (writer w :- BufferedWriter)
        (unwind-protect
          (begin
            (write-chunk-length! writer 0)
            (write-newline! writer)
            (writer.flush))
          (ignore-errors (writer.close))))))
  #!void)

(def (chunked-writer-detach! (self : chunked-writer))
  => :void
  (let ((w (struct-atomic-swap! chunked-writer self writer #f acquire-release)))
    (set! self.last #t)
    (when w
      (using (writer w :- BufferedWriter)
        (write-chunk-length! writer 0)
        (write-newline! writer)
        (writer.flush))))
  #!void)

(implement
  (Closer
   (chunked-reader
    (close __chunked-reader-close))
   (chunked-writer
    (close __chunked-writer-close)))
  (Reader
   (chunked-reader
    (read __chunked-reader-read)))
  (Writer
   (chunked-writer
    (write __chunked-writer-write)))
  (DetachableBuffer
   (chunked-reader
    (detach! __chunked-reader-detach!))
   (chunked-writer
    (detach! __chunked-writer-detach!))))

(def (read-next-chunk! (self : chunked-reader) (reader : BufferedReader))
  (when self.last
    (raise-io-error read-next-chunk! "last chunk consumed"))
  (if self.first
    (set! self.first #f)
    (read-newline! reader))
  (let (len (read-chunk-length! reader))
    (set! self.remaining len)
    (when (= len 0)
      (set! self.last #t))))

(def (read-newline! (reader : BufferedReader))
  (consume-newline! reader))

(def (read-next! (reader : BufferedReader) (token : :fixnum))
  (consume-next-token! reader token))

(def (read-chunk-length! (reader : BufferedReader))
  => :integer
  (let loop ((result 0 :- :integer) (gits 0 :- :fixnum))
    => :integer
    (let (next (reader.read-u8))
      (cond
       ((fx> gits max-chunk-size-digits)
        (raise-io-error read-next-chunk! "chunk size too large"
                        digits: gits))
       ((eof-object? next)
        (raise-premature-end-of-input read-next-chunk!))
       ((##vector-ref __chunk-digits->int next)
        => (lambda (int)
             (loop (bitwise-ior (arithmetic-shift result 4) int)
                   (fx+ gits 1))))
       ((eq? next (@int #\return))
        (read-next! reader (@int #\newline))
        result)
       (else
        (raise-io-error read-next-chunk! "unexpected token"
                        token: next))))))

(def (write-chunk-length! (writer : BufferedWriter) (len : :fixnum))
  => :void
  (writer.write-string-utf8 (number->string len 16))
  (write-newline! writer))

(def max-chunk-size-digits 16) ; 64 bits

(def __chunk-digits->int
  (let (vec (make-vector 256 #f))
    (for (i (in-range 0 10))
      (vector-set! vec (fx+ #x30 i) i))
    (for (i (in-range 10 16))
      (vector-set! vec (fx+ #x41 i -10) i)
      (vector-set! vec (fx+ #x61 i -10) i))
    vec))
