;;; -*- Gerbil -*-
package: test

;; By its library name: a path would import the source, not what was compiled.
(import :std/test
        :test/phase-data-provider)
(export main)

(def (hidden-greeting name) "not this one")
(def (shout (speaker : Speaker))
  (speaker.repeat 2 loud: #t))

(def (main)
  (def person (Person name: "ada"))
  (check (greet "you") => "hello you")
  (check (get-answer) => 42)
  (check (get-other) => 'other)
  (let (state 'client)
    (check (list (get-first) (get-second) (get-module-state) state)
           => '(first second module client)))
  (check (get-settings) => '(((new) (x)) ((new) (changed))))
  (check (note one) => '(word 3 #t))
  (check (note two) => '(word 4 #t))
  (check person.age => 3)
  (check (Speaker-say person "hi") => "ada: hi")
  (check (shout person) => "ada!2")
  (check-exception (Person name: "ada" age: -1) true)
  (check (point-x (origin)) => 0))
