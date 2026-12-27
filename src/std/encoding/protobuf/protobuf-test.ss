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

    ;; Expected bytes in the following cases are protoc 36.1's, from
    ;;   protoc --deterministic_output --encode=p3.MESSAGE p3.proto
    ;; with p3.proto as in the comments, in the proto3 syntax.
    ;;   enum Color { RED = 0; GREEN = 1; BLUE = 2; }
    (test-case "repeated enums can be packed"
      (defenum Color (RED 0) (GREEN 1) (BLUE 2))
      ;; message Packed { repeated Color c = 1; repeated int32 i = 2;
      ;;                  repeated Color u = 3 [packed = false]; }
      (defmessage Packed
        packed: (c 1 Color)
        packed: (i 2 int32)
        repeated: (u 3 Color))
      ;; c: [GREEN, RED, BLUE] i: [1, 300] u: [GREEN, BLUE]
      (check (marshal-protobuf (Packed c: '(GREEN RED BLUE) i: [1 300] u: '(GREEN BLUE))
                               BufferedWriter-write-Packed)
             => '#u8(#x0a #x03 #x01 #x00 #x02 #x12 #x03 #x01 #xac #x02 #x18 #x01 #x18 #x02))
      (check-marshal-unmarshal (Packed c: '(GREEN RED BLUE) i: [1 300] u: '(GREEN BLUE))
                               BufferedReader-read-Packed BufferedWriter-write-Packed)
      ;; an empty packed field is omitted
      (check (marshal-protobuf (Packed) BufferedWriter-write-Packed) => '#u8())
      (check-marshal-unmarshal (Packed) BufferedReader-read-Packed BufferedWriter-write-Packed)
      ;; readers accept either encoding
      (check (Packed-c (unmarshal-protobuf '#u8(#x08 #x01 #x0a #x02 #x02 #x00 #x08 #x01)
                                           BufferedReader-read-Packed))
             => '(GREEN BLUE RED GREEN))
      ;; packable: packs the types that can be packed
      (defmessage Packable
        packable: (c 1 Color)
        packable: (s 2 string)
        packable: (m 3 Packed))
      (check (marshal-protobuf (Packable c: '(GREEN BLUE) s: ["a" "b"] m: [(Packed)])
                               BufferedWriter-write-Packable)
             => '#u8(#x0a #x02 #x01 #x02 #x12 #x01 #x61 #x12 #x01 #x62 #x1a #x00)))

    (test-case "proto3 implicit presence"
      (defenum Color (RED 0) (GREEN 1) (BLUE 2))
      (defmessage Packed
        packed: (c 1 Color))
      ;; message Implicit { int32 a = 1; string s = 2; bool b = 3; Color c = 4;
      ;;                    bytes y = 5; double d = 6; optional int32 o = 7;
      ;;                    Packed m = 8; }
      (defmessage Implicit
        implicit: (a 1 int32)
        implicit: (s 2 string)
        implicit: (b 3 bool)
        implicit: (c 4 Color)
        implicit: (y 5 bytes)
        implicit: (d 6 double)
        optional: (o 7 int32)
        implicit: (m 8 Packed))
      (def (fields x)
        [(Implicit-a x) (Implicit-s x) (Implicit-b x) (Implicit-c x)
         (Implicit-y x) (Implicit-d x) (Implicit-o x) (Implicit-m x)])
      (def (encode x)
        (marshal-protobuf x BufferedWriter-write-Implicit))
      (def (decode bytes)
        (unmarshal-protobuf bytes BufferedReader-read-Implicit))
      ;; the defaults of the types; an explicit field and a message are #f
      (check (fields (Implicit)) => ['0 "" #f 'RED (u8vector) 0. #f #f])
      (check (fields (decode (u8vector))) => (fields (Implicit)))
      (check (encode (Implicit)) => (u8vector))
      ;; a: 0 s: "" b: false c: RED y: "" d: 0 o: 0
      (check (encode (Implicit a: 0 s: "" b: #f c: 'RED y: (u8vector) d: 0. o: 0))
             => '#u8(#x38 #x00))
      (check (fields (decode '#u8(#x38 #x00)))
             => ['0 "" #f 'RED (u8vector) 0. 0 #f])
      ;; a: 0 s: "" b: false c: RED y: "" d: 0 m {}
      (check (encode (Implicit m: (Packed))) => '#u8(#x42 #x00))
      ;; a: 7 s: "x" b: true c: BLUE y: "\001" d: 1.5
      (check (encode (Implicit a: 7 s: "x" b: #t c: 'BLUE y: (u8vector 1) d: 1.5))
             => '#u8(#x08 #x07 #x12 #x01 #x78 #x18 #x01 #x20 #x02 #x2a #x01 #x01
                     #x31 #x00 #x00 #x00 #x00 #x00 #x00 #xf8 #x3f))
      (check-marshal-unmarshal (Implicit a: 7 s: "x" b: #t c: 'BLUE y: (u8vector 1) d: 1.5)
                               BufferedReader-read-Implicit BufferedWriter-write-Implicit)
      ;; d: -0.0
      (check (encode (Implicit d: -0.))
             => '#u8(#x31 #x00 #x00 #x00 #x00 #x00 #x00 #x00 #x80))
      ;; #f and the number of an enum's zero are defaults too
      (check (encode (Implicit a: #f s: #f c: 0 d: 0)) => (u8vector)))

    (test-case "fields are written in the order of their numbers"
      ;; message Order { string z = 3; int32 a = 1;
      ;;                 oneof x { int32 p = 4; string q = 2; } }
      (defmessage Order
        implicit: (z 3 string)
        implicit: (a 1 int32)
        oneof: (x (p 4 int32) (q 2 string)))
      ;; z: "z" a: 1 q: "q"
      (check (marshal-protobuf (Order z: "z" a: 1 x: (cons q: "q")) BufferedWriter-write-Order)
             => '#u8(#x08 #x01 #x12 #x01 #x71 #x1a #x01 #x7a))
      ;; z: "z" a: 1 p: 5
      (check (marshal-protobuf (Order z: "z" a: 1 x: (cons p: 5)) BufferedWriter-write-Order)
             => '#u8(#x08 #x01 #x1a #x01 #x7a #x20 #x05))
      (check-marshal-unmarshal (Order z: "z" a: 1 x: (cons q: "q"))
                               BufferedReader-read-Order BufferedWriter-write-Order)
      ;; an unknown oneof member is an error, raised before anything is written
      (let (buf (open-buffered-writer #f))
        (check-exception (BufferedWriter-write-Order buf (Order a: 1 x: (cons r: 1))) true)
        (check (get-memory-output-u8vector buf) => (u8vector))))

    (test-case "enum values from the wire are written back"
      (defenum Color (RED 0) (GREEN 1) (BLUE 2))
      ;; message Open { Color c = 1; repeated Color cs = 2; }
      (defmessage Open
        implicit: (c 1 Color)
        packed: (cs 2 Color))
      (def (encode x)
        (marshal-protobuf x BufferedWriter-write-Open))
      (def (decode bytes)
        (unmarshal-protobuf bytes BufferedReader-read-Open))
      ;; c: 7 cs: [1, 9, 0]
      (let* ((bytes '#u8(#x08 #x07 #x12 #x03 #x01 #x09 #x00))
             (x (decode bytes)))
        (check (Open-c x) => 7)
        (check (Open-cs x) => '(GREEN 9 RED))
        (check (encode x) => bytes))
      ;; c: -1
      (let (bytes '#u8(#x08 #xff #xff #xff #xff #xff #xff #xff #xff #xff #x01))
        (check (Open-c (decode bytes)) => -1)
        (check (encode (decode bytes)) => bytes))
      ;; neither an undeclared key nor a number beyond int32 is a value
      (check-exception (encode (Open c: 'PURPLE)) true)
      (check-exception (encode (Open c: (expt 2 31))) true))

    (test-case "map entries are written in key order"
      ;; message Maps { map<string, int32> m = 1; map<int32, string> n = 2;
      ;;                map<bool, int32> b = 3; }
      (defmessage Maps
        map: (m 1 string int32)
        map: (n 2 int32 string)
        map: (b 3 bool int32))
      ;; m { key: "b" value: 2 } m { key: "a" value: 1 } m { key: "c" value: 0 }
      ;; n { key: 10 value: "x" } n { key: -1 value: "" } n { key: 2 value: "y" }
      ;; b { key: true value: 1 } b { key: false value: 0 }
      (check (marshal-protobuf (Maps m: (hash ("b" 2) ("a" 1) ("c" 0))
                                     n: (hash (10 "x") (-1 "") (2 "y"))
                                     b: (hash (#t 1) (#f 0)))
                               BufferedWriter-write-Maps)
             => '#u8(#x0a #x05 #x0a #x01 #x61 #x10 #x01
                     #x0a #x05 #x0a #x01 #x62 #x10 #x02
                     #x0a #x05 #x0a #x01 #x63 #x10 #x00
                     #x12 #x0d #x08 #xff #xff #xff #xff #xff #xff #xff #xff #xff #x01 #x12 #x00
                     #x12 #x05 #x08 #x02 #x12 #x01 #x79
                     #x12 #x05 #x08 #x0a #x12 #x01 #x78
                     #x1a #x04 #x08 #x00 #x10 #x00
                     #x1a #x04 #x08 #x01 #x10 #x01)))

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

    (test-case "test enum aliases"
      (defenum E allow-alias: #t
        (a 0)
        (b 0)
        (c 1))

      (defmessage A
        optional: (e 1 E))

      ;; a value reads back as the first key declared for it
      (check (unmarshal-protobuf (marshal-protobuf (A e: 'b) BufferedWriter-write-A)
                                 BufferedReader-read-A)
             => (A e: 'a))
      (check-marshal-unmarshal (A e: 'c)
                               BufferedReader-read-A BufferedWriter-write-A))

    (test-case "test recursive messages"
      (defmessage Tree
        repeated: (kids 1 Tree)
        optional: (value 2 int32))

      (check-marshal-unmarshal (Tree kids: [(Tree kids: [] value: 2)] value: 1)
                               BufferedReader-read-Tree BufferedWriter-write-Tree)

      ;; declare both before either refers to the other
      (defmessage-type Ping
        optional: (pong 1 Pong))
      (defmessage-type Pong
        optional: (ping 1 Ping)
        optional: (n 2 int32))
      (defmessage-impl Ping
        optional: (pong 1 Pong))
      (defmessage-impl Pong
        optional: (ping 1 Ping)
        optional: (n 2 int32))

      (check-marshal-unmarshal (Ping pong: (Pong ping: (Ping) n: 1))
                               BufferedReader-read-Ping BufferedWriter-write-Ping))

    (test-case "test parser"
      (check (gx#import-module (path-expand "potpourri-test.proto"
                                 (path-directory (this-source-file))))
             ? gx#module-context?))

    (test-case "test import"
      (check (gx#import-module (path-expand "potpourri-test2.proto"
                                 (path-directory (this-source-file))))
             ? gx#module-context?))

    (test-case "nested imports search ancestors of the importer"
      (call-with-temporary-directory "protobuf"
        (lambda (dir)
          (def (schema! name text)
            (call-with-output-file (path-expand name dir)
              (lambda (port)
                (display "#lang :std/encoding/protobuf/lang\nsyntax = \"proto3\";\n" port)
                (display text port))))
          (for-each (lambda (path) (create-directory (path-expand path dir)))
                    ["types" "sub" "sub/types" "sub/types/types"
                     "google" "google/protobuf" "google/protobuf/compiler"])
          (schema! "types/m.proto" "message T {}")
          ;; Searching from sub/types instead of sub picks up this unrelated file.
          (schema! "sub/types/types/m.proto" "message Other {}")
          ;; Only bundled schemas in google/protobuf are library imports.
          (schema! "google/protobuf/compiler/plugin.proto" "message Plugin {}")
          (schema! "sub/root.proto"
                   (string-append "import \"types/m.proto\"; "
                                  "import \"google/protobuf/compiler/plugin.proto\"; "
                                  "message Root { T t = 1; Plugin p = 2; }"))
          (check (gx#import-module (path-expand "sub/root.proto" dir))
                 ? gx#module-context?))))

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
                           "message M { int32 a = 1; E e = 2; }\n"
                           "message R { repeated E es = 1; repeated int32 is = 2 [packed = false]; }\n"
                           "message P { int32 a = 1; string s = 2; E e = 3; optional int32 o = 4; M m = 5; }\n"))
          (check (run! "gxc" "-d" lib (path-expand "msgs.ss" src)) => "")
          (check (run! "gxi" "-e" "(import :pbtest/msgs :std/encoding/protobuf/io)"
                       "-e" "(write (marshal-protobuf (M a: 150 e: 'A) BufferedWriter-write-M))")
                 => "#u8(8 150 1 16 1)")
          ;; proto3 packs repeated enums, unless [packed = false]
          (check (run! "gxi" "-e" "(import :pbtest/msgs :std/encoding/protobuf/io)"
                       "-e" "(write (marshal-protobuf (R es: '(A Z A) is: [1 2]) BufferedWriter-write-R))")
                 => "#u8(10 3 1 0 1 16 1 16 2)")
          ;; proto3 fields without a label have implicit presence
          (check (run! "gxi" "-e" "(import :pbtest/msgs :std/encoding/protobuf/io)"
                       "-e" "(write (marshal-protobuf (P a: 0 s: \"\" e: 'Z o: 0 m: (M)) BufferedWriter-write-P))"
                       "-e" "(let (p (unmarshal-protobuf (u8vector) BufferedReader-read-P)) (write [(P-a p) (P-s p) (P-e p) (P-o p) (P-m p)]))")
                 => "#u8(32 0 42 0)(0 \"\" Z #f #f)"))))

    ))
