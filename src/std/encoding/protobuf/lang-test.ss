;;; © Gerbil contributors
;;; :std/encoding/protobuf/lang unit-tests: schemas as modules

(import :std/test
        :std/io
        ./io
        ;; modules of one package import together
        :std/encoding/protobuf/google/protobuf/duration
        :std/encoding/protobuf/google/protobuf/struct
        :std/encoding/protobuf/google/protobuf/timestamp
        "potpourri-test.proto"
        "parse-test.proto"
        "types-test.proto"
        "lib-import-test.proto"
        "include-test/root-import-test.proto"
        "same-package-a-test.proto"
        "same-package-b-test.proto"
        "same-package-c-test.proto"
        "same-package-d-test.proto")
(export lang-test)

(def (round-trip obj write-e read-e)
  (unmarshal-protobuf (marshal-protobuf obj write-e) read-e))

(def lang-test
  (test-suite "test :std/encoding/protobuf/lang"
    (test-case "a schema module loads and runs"
      (let (a (A a: 1 b: "x"))
        (check (round-trip a BufferedWriter-write-A BufferedReader-read-A)
               => a)))

    (test-case "options, empty statements and names are read"
      (let (obj (Options _under: 7 other: (Other _name: "o") other2: (Other _name: "p")
                         choice: (cons number: 5) values: [1.5 2.5]))
        (check (round-trip obj BufferedWriter-write-Options BufferedReader-read-Options)
               => obj))
      (check (round-trip 'LEVEL_HIGH BufferedWriter-write-Level BufferedReader-read-Level)
             => 'LEVEL_HIGH))

    (test-case "enum aliases"
      ;; An implicit field is absent on the wire for every name of zero.
      (check (marshal-protobuf (Tree mode: 'MODE_NONE) BufferedWriter-write-Tree)
             => (u8vector))
      (check (Tree-mode (round-trip (Tree value: 1 mode: 'MODE_NONE)
                                    BufferedWriter-write-Tree BufferedReader-read-Tree))
             => 'MODE_UNSPECIFIED)
      (check (round-trip 'MODE_ON BufferedWriter-write-Mode BufferedReader-read-Mode)
             => 'MODE_ON))

    (test-case "recursive messages"
      (let (tree (Tree kids: [(Tree kids: [] value: 2 mode: 'MODE_ON)
                              (Tree kids: [(Tree kids: [] value: 4 mode: 'MODE_ON)]
                                    value: 3 mode: 'MODE_ON)]
                       value: 1 mode: 'MODE_ON))
        (check (round-trip tree BufferedWriter-write-Tree BufferedReader-read-Tree)
               => tree))
      (let (ping (Ping pong: (Pong ping: (Ping n: 3) n: 2) n: 1))
        (check (round-trip ping BufferedWriter-write-Ping BufferedReader-read-Ping)
               => ping)))

    (test-case "the well-known types"
      (let (time (Timestamp seconds: 1700000000 nanos: 5))
        (check (round-trip time BufferedWriter-write-Timestamp BufferedReader-read-Timestamp)
               => time)
        (check (Known-time (round-trip (Known time: time) BufferedWriter-write-Known BufferedReader-read-Known))
               => time))
      ;; Value, Struct and ListValue refer to each other
      (let* ((list (ListValue values: [(Value kind: (cons number_value: 1.5))
                                       (Value kind: (cons bool_value: #t))]))
             (data (Struct fields: (hash ("k" (Value kind: (cons list_value: list))))))
             (back (round-trip data BufferedWriter-write-Struct BufferedReader-read-Struct)))
        (check (Value-kind (hash-ref (Struct-fields back) "k"))
               => (cons list_value: list))))

    (test-case "a library module path as an import"
      (let (timeout (Timeout after: (Duration seconds: 2 nanos: 1)))
        (check (round-trip timeout BufferedWriter-write-Timeout BufferedReader-read-Timeout)
               => timeout)))

    (test-case "an import from a directory above"
      (let (wrapper (Wrapper other: (Other _name: "w")))
        (check (round-trip wrapper BufferedWriter-write-Wrapper BufferedReader-read-Wrapper)
               => wrapper)))

    (test-case "types of the same package and of enclosing packages"
      (let (branch (Branch a: (Leaf n: 1) a2: (Leaf n: 2) a3: (Leaf n: 3) a4: (Leaf n: 4)))
        (check (round-trip branch BufferedWriter-write-Branch BufferedReader-read-Branch)
               => branch))
      (let (outer (Outer c: (Inner a: (Leaf n: 5))))
        (check (round-trip outer BufferedWriter-write-Outer BufferedReader-read-Outer)
               => outer)))))
