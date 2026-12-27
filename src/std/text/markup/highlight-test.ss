;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/test
        ./highlight)
(export highlight-test)

(def (code language inner)
  (string-append "<pre><code class=\"language-" language "\">" inner "\n</code></pre>\n"))

(def highlight-test
  (test-suite "syntax highlighting"
    (test-case "scheme"
      (check (highlight-code "scheme" "(def (f x) \"s\") ; c\n")
             => (code "scheme"
                      (string-append
                       "<span class=\"hl-paren\">(</span><span class=\"hl-special\">def</span> "
                       "<span class=\"hl-paren\">(</span><span class=\"hl-def\">f</span> x"
                       "<span class=\"hl-paren\">)</span> <span class=\"hl-string\">&quot;s&quot;</span>"
                       "<span class=\"hl-paren\">)</span> <span class=\"hl-comment\">; c</span>")))
      (check (highlight-code "scheme" "(f key: :std/format #t #\\a 'x)")
             => (code "scheme"
                      (string-append
                       "<span class=\"hl-paren\">(</span>f <span class=\"hl-kw\">key:</span> "
                       "<span class=\"hl-type\">:std/format</span> <span class=\"hl-const\">#t</span> "
                       "<span class=\"hl-string\">#\\a</span> <span class=\"hl-quote\">'</span>x"
                       "<span class=\"hl-paren\">)</span>"))))
    (test-case "transcripts and blocks without a language"
      (check (highlight-code #f "> (f 1)\n2")
             => (code "scheme"
                      (string-append
                       "<span class=\"hl-prompt\">&gt; </span><span class=\"hl-paren\">(</span>f "
                       "<span class=\"hl-number\">1</span><span class=\"hl-paren\">)</span>\n"
                       "<span class=\"hl-out\">2</span>")))
      (check (highlight-code #f "plain words") => #f))
    (test-case "shell"
      (check (highlight-code "sh" "$ echo 'hi' # c\nhi")
             => (code "sh"
                      (string-append
                       "<span class=\"hl-prompt\">$ </span>echo <span class=\"hl-string\">'hi'</span> "
                       "<span class=\"hl-comment\"># c</span>\n<span class=\"hl-out\">hi</span>"))))
    (test-case "the other languages"
      (check (highlight-code "json" "{\"a\": [1, true]}")
             => (code "json"
                      (string-append
                       "<span class=\"hl-paren\">{</span><span class=\"hl-kw\">&quot;a&quot;</span>: "
                       "<span class=\"hl-paren\">[</span><span class=\"hl-number\">1</span>, "
                       "<span class=\"hl-const\">true</span><span class=\"hl-paren\">]</span>"
                       "<span class=\"hl-paren\">}</span>")))
      (check (highlight-code "c" "#include <x.h>\nint x; /* c */")
             => (code "c"
                      (string-append
                       "<span class=\"hl-special\">#include &lt;x.h&gt;</span>\n"
                       "<span class=\"hl-special\">int</span> x; <span class=\"hl-comment\">/* c */</span>")))
      (check (highlight-code "mermaid" "graph TD") => #f))))
