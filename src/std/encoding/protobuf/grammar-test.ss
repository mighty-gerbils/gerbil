;;; © Gerbil contributors
;;; :std/encoding/protobuf/grammar unit-tests

(import :std/test
        :std/text/parser/base
        ./grammar)
(export grammar-test)

(def (parse str)
  (token-e (parse-protobuf str lex-protobuf (lambda (e loc) e))))

(def grammar-test
  (test-suite "test :std/encoding/protobuf/grammar"
    (test-case "custom, identifier, float and aggregate option values"
      (check (parse "option (a.b).c = { x: 1 y { z: [1, 2] } };")
             => '(begin-protobuf #f (option ((a.b) .c) aggregate)))
      (check (parse "option (.a) = .5; option b = inf; option c = -1e3;")
             => '(begin-protobuf #f (option (.a) .5) (option b inf) (option c -1000.)))
      (check (parse "message A { int32 x = 1 [default = -1.5e3, ctype = CORD, (l.n) = \"x\"]; }")
             => '(begin-protobuf #f (message A (field #f int32 x 1 ((default . -1500.)
                                                                    (ctype . CORD)
                                                                    ((l.n) . "x")))))))

    (test-case "options on oneof fields, enum values, extension ranges and rpcs"
      (check (parse "message A { oneof o { option (p) = 1; string s = 1 [deprecated = true]; } }")
             => '(begin-protobuf #f (message A (oneof o (option (p) 1) (field string s 1)))))
      (check (parse "enum E { reserved 2; A = 0 [(v) = { a: 1 }]; }")
             => '(begin-protobuf #f (enum E (reserved 2) (field A 0 (((v) . aggregate))))))
      (check (parse "message A { extensions 10 to max [declaration = { number: 10 }]; }")
             => '(begin-protobuf #f (message A (extensions (10 . max)))))
      (check (parse "service S { rpc M (A) returns (B) { option (h) = { get: \"/\" }; } }")
             => '(begin-protobuf #f (service S (rpc M (#f A) (#f B))))))

    (test-case "fully qualified names and identifiers starting with _"
      (check (parse "message _A { .p.B _b = 1; map<string, .p.C> _c = 2; }")
             => '(begin-protobuf #f (message _A (field #f .p.B _b 1 #f) (map string .p.C _c 2 #f)))))

    (test-case "empty statements"
      (check (parse "syntax = \"proto3\"; ; message A { ; int32 a = 1; ; }; enum E { A = 0; ; }")
             => '(begin-protobuf proto3 |;| (message A |;| (field #f int32 a 1 #f) |;|) |;|
                                 (enum E (field A 0 #f) |;|))))))
