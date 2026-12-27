;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/test
        ./defs)
(export defs-test)

(def page #<<END
# The format module

## format

```scheme def
(def (format (fmt : :string) . args)
  => :string)
printf
```

```scheme
> (format "%a" 1)
"1"
```

### defrule

````scheme def
(defrule (name pattern) body)
````

~~~ js
(def (not-scheme))
~~~
END
)

(def defs-test
  (test-suite "signature blocks"
    (test-case "lines and fences"
      (check (md-fence "```scheme def") => [#\` 3 "scheme def"])
      (check (md-fence "  ~~~~ js ") => [#\~ 4 "js"])
      (check (md-fence "``") => #f)
      (check (md-line-kinds ["# T" "````md" "```" "````" "####### no" "text"])
             => '((heading . 1) (open . "md") text close text text))
      (check (md-scheme-info? "scheme def") => #t)
      (check (md-scheme-info? "gerbil") => #f)
      (check (md-def-info? "scheme  def") => #t)
      (check (md-def-info? "scheme") => #f)
      (check (md-heading-topic "### point-x (accessor)" 3) => "point-x"))
    (test-case "the names of a block"
      (check (md-signature-names "(def {T} (f (x : T)))\n(defstruct point (x y))\nbare-name\n" "f")
             => ["f" "point" "bare-name"])
      (check (md-signature-names "(def {T}\n  (id (x : T)) => T)\n" "id") => ["id"])
      (check (md-signature-names "(defrule (name pattern) body)\n" "defrule") => ["defrule"])
      (check (md-signature-names "(import :std/format)\n(f x)\n(f y)\n" "f") => ["f"])
      (check (md-signature-names "> (f 1)\n2\n" "f") => []))
    (test-case "the blocks of a page"
      (check (md-signature-blocks page)
             => [["(defrule (name pattern) body)\n" "defrule"]
                 ["(def (format (fmt : :string) . args)\n  => :string)\nprintf\n" "format" "printf"]]))
    (test-case "definitions in a module"
      (let (lines ["(import :std/format)" "(def (format-x) 1)" "(defrules format ()"
                   "(def {T} (f (x : T)) x)" "  (def g 2)"])
        (check (scheme-definition-line lines "format") => 3)
        (check (scheme-definition-line lines "f") => 4)
        (check (scheme-definition-line lines "g") => 5)
        (check (scheme-definition-line lines "h") => #f)))))
