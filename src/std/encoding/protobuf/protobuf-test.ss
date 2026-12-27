;;; -*- Gerbil -*-
;;; © vyzo
;;; :std/protobuf unit-tests

(import :std/test
        :std/hash/misc
        :std/io
        :std/io/tempfile
        :std/misc/process
        ./io
        ./macros)
(export protobuf-test)

(extern (this-source-file this-source-file))

(def (with-equal-hash? a b)
  (if (hash-table? a)
    (equal-hash? a b)
    (equal? a b)))

(def (check-marshal-unmarshal obj bio-read-e bio-write-e (eqf equal?))
  (check (unmarshal-protobuf (marshal-protobuf obj bio-write-e)
                             bio-read-e)
         => obj :: eqf)
  (check-written-length obj bio-write-e))

;; A writer returns the number of bytes it wrote
(def (check-written-length obj bio-write-e)
  (let* ((buf (open-buffered-writer #f))
         (wr (bio-write-e buf obj)))
    (check wr => (u8vector-length (get-memory-output-u8vector buf)))))

(def protobuf-test
  (test-suite "test :std/protobuf"
    (test-case "test basic encodings"
      (defmessage Test1
        optional: (a 1 int32))

      (defmessage Test2
        optional: (b 2 string))

      (defmessage Test3
        optional: (c 3 Test1))

      (defmessage Test4
        packed: (d 4 int32))

      (check (marshal-protobuf (Test1 a: 150) BufferedWriter-write-Test1)
             => '#u8(#x08 #x96 #x01))

      (check (marshal-protobuf (Test2 b: "testing") BufferedWriter-write-Test2)
             => '#u8(#x12 #x07 #x74 #x65 #x73 #x74 #x69 #x6e #x67))

      (check (marshal-protobuf (Test3 c: (Test1 a: 150)) BufferedWriter-write-Test3)
             => '#u8(#x1a #x03 #x08 #x96 #x01))

      (check (marshal-protobuf (Test4 d: [3 270 86942]) BufferedWriter-write-Test4)
             => '#u8(#x22 #x06 #x03 #x8E #x02 #x9E #xA7 #x05)))

    (test-case "test marshal/unmarshal"
      (defmessage Test1
        optional: (a 1 int32))

      (defmessage Test2
        optional: (b 2 string))

      (defmessage Test3
        optional: (c 3 Test1))

      (defmessage Test4
        packed: (d 4 int32))

      (defmessage Test5
        repeated: (e 5 Test1))

      (defmessage Test6
        optional: (a 1 sint32)
        optional: (b 2 sint64)
        optional: (c 3 fixed32)
        optional: (d 4 sfixed32)
        optional: (e 5 fixed64)
        optional: (f 6 sfixed64)
        optional: (g 7 float)
        optional: (h 8 double))

      (defmessage Test7
        required: (a 1 bytes))

      (check-marshal-unmarshal (Test1 a: 150)
                               BufferedReader-read-Test1 BufferedWriter-write-Test1)
      (check-marshal-unmarshal (Test2 b: "testing")
                               BufferedReader-read-Test2 BufferedWriter-write-Test2)
      (check-marshal-unmarshal (Test3 c: (Test1 a: 150))
                               BufferedReader-read-Test3 BufferedWriter-write-Test3)
      (check-marshal-unmarshal (Test4 d: [3 270 86942])
                               BufferedReader-read-Test4 BufferedWriter-write-Test4)
      (check-marshal-unmarshal (Test5 e: [(Test1 a: 150) (Test1 a: 300)])
                               BufferedReader-read-Test5 BufferedWriter-write-Test5)
      (check-marshal-unmarshal (Test6 a: -3 b: -5 c: 10 d: -20 e: 100 f: -100 g: 3.5 h: 7.0)
                               BufferedReader-read-Test6 BufferedWriter-write-Test6)
      (check-marshal-unmarshal (Test7 a: #u8(1 2 3))
                               BufferedReader-read-Test7 BufferedWriter-write-Test7)
      )

    (test-case "writers return the number of bytes that they write"
      (defmessage Test1
        optional: (a 1 int32))

      (defmessage Test5
        repeated: (e 5 Test1))

      (defmessage Test8
        optional: (a 1 string)
        packed: (b 2 int32)
        map: (c 3 string Test1)
        oneof: (d (s 4 string) (i 5 int32)))

      (def (check-written obj write-e)
        (let* ((buf (open-buffered-writer #f))
               (written (write-e buf obj)))
          (check written => (u8vector-length (get-memory-output-u8vector buf)))))

      (check-written (Test1) BufferedWriter-write-Test1)
      (check-written (Test1 a: 150) BufferedWriter-write-Test1)
      (check-written (Test5 e: []) BufferedWriter-write-Test5)
      (check-written (Test5 e: [(Test1 a: 150) (Test1) (Test1 a: 300)]) BufferedWriter-write-Test5)
      (check-written (Test8 b: []) BufferedWriter-write-Test8)
      (check-written (Test8 a: "abc" b: [1 2 300] c: (hash ("x" (Test1 a: 1)) ("y" (Test1)))
                            d: (cons s: "s"))
                     BufferedWriter-write-Test8)
      (check-written (Test8 b: [] d: (cons i: 7)) BufferedWriter-write-Test8))

    (test-case "test enum"
      (defenum E
        (a 1)
        (b 2)
        (c 3))

      (defmessage A
        optional: (a 1 E))

      (check-marshal-unmarshal (A a: 'a)
                               BufferedReader-read-A BufferedWriter-write-A)
      (check-marshal-unmarshal (A a: 'b)
                               BufferedReader-read-A BufferedWriter-write-A)
      (check-marshal-unmarshal (A a: 'c)
                               BufferedReader-read-A BufferedWriter-write-A))

    (test-case "test oneof"
      (defmessage A
        oneof: (a (s 1 string) (i 2 int32)))

      (check-marshal-unmarshal (A a: (cons s: "abc"))
                               BufferedReader-read-A BufferedWriter-write-A)
      (check-marshal-unmarshal (A a: (cons i: 123))
                               BufferedReader-read-A BufferedWriter-write-A))

    (test-case "test map"
      (defmessage A
        optional: (a 1 string)
        optional: (b 2 int32))

      (defmessage B
        map: (c 1 string A))

      (check-marshal-unmarshal (B c: (hash ("a" (A a: "a" b: 1)) ("b" (A a: "b" b: 2))))
                               BufferedReader-read-B BufferedWriter-write-B
                               (lambda (x y)
                                 (andmap with-equal-hash?
                                         (struct->list x)
                                         (struct->list y)))))

    (test-case "test parser"
      (check (gx#import-module (path-expand "potpourri-test.proto"
                                 (path-directory (this-source-file))))
             ? gx#module-context?))

    (test-case "test import"
      (check (gx#import-module (path-expand "potpourri-test2.proto"
                                 (path-directory (this-source-file))))
             ? gx#module-context?))

    (test-case "a protobuf module compiled by gxc can be imported"
      (call-with-temporary-directory "protobuf"
        (lambda (dir)
          ;; Only the compiled module is on the load path: the importer
          ;; must expand its interface, not the source.
          (def src (path-expand "src" dir))
          (def lib (path-expand "lib" dir))
          (def (write-file! name text)
            (call-with-output-file (path-expand name src) (cut display text <>)))
          ;; stderr goes into the result, so that a failed check shows it
          (def (run! . args)
            (run-process ["env" (string-append "GERBIL_LOADPATH=" lib ":" (getenv "GERBIL_LOADPATH" ""))
                          args ...]
                         stderr-redirection: #t check-status: #f))
          (create-directory src)
          (write-file! "gerbil.pkg" "(package: pbtest)\n")
          (write-file! "msgs.ss"
            (string-append "#lang :std/encoding/protobuf/lang\n"
                           "syntax = \"proto3\";\n"
                           "enum E { Z = 0; A = 1; }\n"
                           "message M { int32 a = 1; E e = 2; }\n"))
          (check (run! "gxc" "-d" lib (path-expand "msgs.ss" src)) => "")
          (check (run! "gxi" "-e" "(import :pbtest/msgs :std/encoding/protobuf/io)"
                       "-e" "(write (marshal-protobuf (M a: 150 e: 'A) BufferedWriter-write-M))")
                 => "#u8(8 150 1 16 1)"))))

    ))
