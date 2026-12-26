;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; make doc: crawls the tree for its documentation and writes the site.
;;;
;;;   ./run.sh gxi doc/make-doc.ss [output-directory]
;;;
;;; Run from the root of the checkout. Documentation lives under src/. A page's
;;; id normally follows its module path, e.g. std/format for src/std/format.md.
;;; doc/nav.ss controls exclusions, stable ids and reading order.
;;; The output, by default build/doc:
;;;   <id>.html     the page, a whole HTML document that works without JavaScript
;;;   index.html    the front page, inside the index.html of the app once Vite has built it
;;;   index.json    the pages in order: id, navigation path, title, source and headings
;;;   search.json   the text of each page, for searching
(import "highlight"
        (only-in "doc-index" classify scheme-info? def-info? heading-topic block-names definers)
        (only-in :std/text/rx compile-rx rx-match?)
        :std/text/markup/md
        :std/text/markup/base/text
        :std/encoding/json
        :std/misc/ports

        :std/format)
(export main)

;;; The tree

(def nav (call-with-input-file "doc/nav.ss" read))
(def source-url (cdr (assq 'source-url nav)))
(def excluded-paths (cdr (assq 'exclude nav)))
(def skipped-directories '("node_modules" "gambit" "testdata" "bootstrap"))
(def skipped-files '("AGENTS.md" "CLAUDE.md"))

(def (suffix? suffix string)
  (let ((n (string-length string)) (k (string-length suffix)))
    (and (>= n k) (string=? (substring string (- n k) n) suffix))))

(def (prefix? prefix string)
  (let ((n (string-length string)) (k (string-length prefix)))
    (and (>= n k) (string=? (substring string 0 k) prefix))))

(def (drop-prefix prefix string)
  (substring string (string-length prefix) (string-length string)))

(def (drop-suffix suffix string)
  (substring string 0 (- (string-length string) (string-length suffix))))

;; The .md files under directory, as paths from the root of the checkout.
(def (crawl directory)
  (let walk ((directory directory) (found []))
    (foldl
      (lambda (name found)
        (let (path (string-append directory "/" name))
          (cond
           ((or (member name skipped-directories) (member path excluded-paths)) found)
           ((eq? (file-type path) 'directory) (walk path found))
           ((and (suffix? ".md" name) (not (member name skipped-files)))
            (cons path found))
           (else found))))
      found
      (directory-files directory))))

;;; The navigation: doc/nav.ss

(def id-overrides (cdr (assq 'ids nav)))
(def nav-prefixes (agetq 'paths nav []))
(def sections (cdr (assq 'sections nav)))   ; (id title (page ...))
(def section-names (map car sections))

;; Guide and tutorial ids start with the section name. Reference pages keep
;; their module ids, including those outside the standard library.
(def (section-id id)
  (or (find (lambda (name)
              (or (equal? name id) (prefix? (string-append name "/") id)))
            section-names)
      "reference"))

;; The ids in the order of the site: each section, its pages in the order of nav.ss and
;; then the others by name; then the rest by name. The id of each section is there, also
;; when it has no page.
(def (nav-order ids)
  (let ((sorted (list-sort string<? ids))
        (placed (make-hash-table))
        (result []))
    (def (place! id)
      (unless (hash-get placed id)
        (hash-put! placed id #t)
        (set! result (cons id result))))
    (for-each
      (lambda (section)
        (with ([id _ pages] section)
          (place! id)
          (for-each (lambda (page) (when (member page ids) (place! page))) pages)
          (for-each (lambda (page) (when (prefix? (string-append id "/") page) (place! page)))
                    sorted)))
      sections)
    (for-each place! sorted)
    (reverse result)))

;; Where a section without a page starts: its first page.
(def (section-start section owners)
  (with ([id _ pages] section)
    (or (find (cut hash-get owners <>) pages)
        (find (cut prefix? (string-append id "/") <>) (list-sort string<? (hash-keys owners))))))

;; The id of the page of a source: its path without the root and .md, and a README is
;; the page of its directory, unless nav.ss says otherwise.
(def (page-id source)
  (cond
   ((assoc source id-overrides) => cdr)
   (else (path-id source))))

;; File a source subtree under its navigation prefix independently of its
;; published URLs. For example, std/text/json is the module std/encoding/json.
(def (nav-path id source)
  (let (path (path-id source))
    (let loop ((rest nav-prefixes))
      (match rest
        ([[from . to] . rest]
         (cond
          ((equal? path from) to)
          ((prefix? (string-append from "/") path)
           (string-append to (drop-prefix from path)))
          (else (loop rest))))
        (else id)))))

(def (path-id source)
  (let* ((path (drop-prefix "src/" (drop-suffix ".md" source)))
         (id (if (or (suffix? "/README" path) (suffix? "/readme" path))
               (drop-suffix "/README" path)
               path)))
    ;; The example tree is src/tutorial, the published section is tutorials.
    (cond
     ((equal? id "tutorial") "tutorials")
     ((prefix? "tutorial/" id) (string-append "tutorials/" (drop-prefix "tutorial/" id)))
     (else id))))

;; The relative URL of the page id from the page from.
(def (page-url from id)
  (let loop ((i 0) (up ""))
    (cond
     ((= i (string-length from)) (string-append up id ".html"))
     ((char=? (string-ref from i) #\/) (loop (+ i 1) (string-append up "../")))
     (else (loop (+ i 1) up)))))

;; The relative URL of the file at path, from the root of the site, from the page from.
(def (asset-url from path)
  (let (url (page-url from path))
    (drop-suffix ".html" url)))

;;; Paths

(def (split-path path)
  (let loop ((chars (string->list path)) (part []) (parts []))
    (cond
     ((null? chars) (reverse (cons (list->string (reverse part)) parts)))
     ((char=? (car chars) #\/) (loop (cdr chars) [] (cons (list->string (reverse part)) parts)))
     (else (loop (cdr chars) (cons (car chars) part) parts)))))

(def (join-path parts)
  (if (null? parts) ""
      (foldl (lambda (part path) (string-append path "/" part)) (car parts) (cdr parts))))

;; Resolves . and .. in a relative path; #f when it leaves the root.
(def (normalize-path path)
  (let loop ((parts (split-path path)) (result []))
    (cond
     ((null? parts) (join-path (reverse result)))
     ((member (car parts) '("" ".")) (loop (cdr parts) result))
     ((string=? (car parts) "..")
      (and (pair? result) (loop (cdr parts) (cdr result))))
     (else (loop (cdr parts) (cons (car parts) result))))))

(def (source-directory source)
  (let (parts (split-path source))
    (join-path (reverse (cdr (reverse parts))))))

;;; Links

;; Resolve relative links against the source, before converting to the
;; published id. Examples and supporting files stay in the repository.
(def (linked-page sources base)
  (cond
   ((suffix? ".md" base) (hash-get sources base))
   ((suffix? ".html" base)
    (hash-get sources (string-append (drop-suffix ".html" base) ".md")))
   (else
    (or (hash-get sources (string-append base ".md"))
        (hash-get sources (string-append base "/README.md"))))))

(def broken-links [])

(def (rewrite-links! sources id source document)
  (def (rewrite destination)
    (and destination
         (with ([path . anchor] (split-anchor destination))
           (cond
            ((or (string=? path "") (string-index path #\:) (prefix? "//" path)) destination)
            (else
             (let (base (normalize-path
                         (if (prefix? "/" path)
                           (string-append "src" path)
                           (string-append (source-directory source) "/" path))))
               (cond
                ((and base (linked-page sources base))
                 => (lambda (page) (string-append (page-url id page) anchor)))
                ;; Development records live outside the published reference.
                ;; Keep explicit citations usable without indexing those records.
                ((and base (prefix? "src/notes/" base) (file-exists? base))
                 (string-append source-url base anchor))
                ((suffix? ".md" path)
                 (set! broken-links (cons (cons source destination) broken-links))
                 destination)
                ((and base (prefix? "src/" base) (file-exists? base))
                 (string-append source-url base anchor))
                (else destination))))))))
  (def (visit node)
    (cond
     ((markup-link? node)
      (markup-link-destination-set! node (rewrite (markup-link-destination node))))
     ((markup-reference? node)
      (markup-reference-destination-set! node (rewrite (markup-reference-destination node)))))
    (when (markup-container? node)
      (for-each visit (markup-container-children node))))
  (visit document)
  (for-each (lambda (entry) (visit (cdr entry))) (markup-document-references document))
  (for-each (lambda (entry) (visit (cdr entry))) (markup-document-footnotes document)))

(def (split-anchor destination)
  (let (hash (string-index destination #\#))
    (if hash
      (cons (substring destination 0 hash) (substring destination hash (string-length destination)))
      (cons destination ""))))

;;; Examples

;; Makes the code blocks that highlight.ss knows the HTML of their highlighted code.
;; links maps the text of a signature block to the HTML of its source links.
(def (highlight-examples! document (links (make-hash-table)))
  (def (visit node)
    (when (markup-container? node)
      (markup-container-children-set! node
        (map (lambda (child)
               (let (html (and (markup-code-block? child)
                               (highlight-code (markup-code-block-language child)
                                               (markup-textual-text child))))
                 (if html
                   (make-md-raw-block [] [] (markup-node-source child)
                                      (string-append
                                       html
                                       (hash-ref links (markup-textual-text child) ""))
                                      "html")
                   (begin (visit child) child))))
             (markup-container-children node)))))
  (visit document)
  (for-each (lambda (entry) (visit (cdr entry))) (markup-document-footnotes document)))

;;; Source links

;; The text of each ```scheme def block of a page, as the parser gives it, with the names
;; that it documents. The parser keeps only the language of a fence, so match by text.
(def (signature-blocks source)
  (let* ((lines (split-lines (read-file-string source)))
         (kinds (classify lines)))
    (let loop ((lines lines) (kinds kinds) (topic "") (block #f) (result []))
      (if (null? lines)
        result
        (let ((line (car lines)) (kind (car kinds)))
          (cond
           ((and (pair? kind) (eq? (car kind) 'heading))
            (loop (cdr lines) (cdr kinds) (heading-topic line (cdr kind)) #f result))
           ((and (pair? kind) (eq? (car kind) 'open))
            (loop (cdr lines) (cdr kinds) topic
                  (and (scheme-info? (cdr kind)) (def-info? (cdr kind)) [])
                  result))
           ((eq? kind 'close)
            (loop (cdr lines) (cdr kinds) topic #f
                  (if block
                    (let (text (apply string-append
                                 (map (cut string-append <> "\n") (reverse block))))
                      (cons (cons text (block-names text topic)) result))
                    result)))
           (block (loop (cdr lines) (cdr kinds) topic (cons line block) result))
           (else (loop (cdr lines) (cdr kinds) topic #f result))))))))

;; text matched literally in an rx pattern: each ASCII punctuation character escaped
(def (rx-quote text)
  (call-with-output-string
    (lambda (port)
      (string-for-each
       (lambda (c)
         (when (and (char<? c #\x80) (not (char-alphabetic? c)) (not (char-numeric? c)))
           (write-char #\\ port))
         (write-char c port))
       text))))

;; The line of the form that defines name in the lines of a module, or #f.
(def (definition-line lines name)
  (let (rx (compile-rx
            (string-append "^\\s*\\((?:" (string-join (map rx-quote definers) "|")
                           ")\\s+(?:\\{[^}]*\\}\\s*)?[(\\[]?" (rx-quote name)
                           "(?:[\\s)\\]]|$)")))
    (let loop ((lines lines) (n 1))
      (cond
       ((null? lines) #f)
       ((rx-match? rx (car lines)) n)
       (else (loop (cdr lines) (fx+ n 1)))))))

;; The HTML of the source links of each signature block of a page whose module sits
;; beside it, src/std/format.md with src/std/format.ss, keyed by the text of the block.
(def (source-links source)
  (let ((links (make-hash-table))
        (module (string-append (drop-suffix ".md" source) ".ss")))
    (when (file-exists? module)
      (let (lines (split-lines (read-file-string module)))
        (for-each
          (lambda (block)
            (let (found (filter-map (lambda (name)
                                      (let (n (definition-line lines name))
                                        (and n (cons name n))))
                                    (cdr block)))
              (when (pair? found)
                (hash-put! links (car block)
                  (call-with-output-string
                    (lambda (out)
                      (write-string "<p class=\"source-link\">Source: " out)
                      (for-each
                        (lambda (entry first?)
                          (unless first? (write-string ", " out))
                          (fprintf out "<a href=\"%a%a#L%a\">%a</a>"
                                   source-url module (cdr entry)
                                   (escape-html
                                    (if (null? (cdr found))
                                      (format "%a:%a" (drop-prefix "src/" module) (cdr entry))
                                      (car entry)))))
                        found
                        (cons #t (map (lambda (_) #f) (cdr found))))
                      (write-string "</p>\n" out)))))))
          (signature-blocks source))))
    links))

;;; Pages

(def (attribute-value attributes name)
  (let loop ((attributes attributes))
    (cond
     ((null? attributes) #f)
     ((string=? (markup-attribute-name (car attributes)) name)
      (markup-attribute-value (car attributes)))
     (else (loop (cdr attributes))))))

(def (node-id node)
  (or (attribute-value (markup-node-attributes node) "id")
      (attribute-value (markup-node-auto-attributes node) "id")))

;; The headings of a document in order, as (level id text). A heading in a section
;; has the id of the section.
(def (document-headings document)
  (let (headings [])
    (let visit ((node document) (section-id #f))
      (if (markup-heading? node)
        (set! headings
          (cons [(markup-heading-level node)
                 (or (node-id node) section-id)
                 (inline-string-content (markup-container-children node))]
                headings))
        (when (markup-container? node)
          (let (id (and (markup-section? node) (node-id node)))
            (for-each (lambda (child) (visit child id))
                      (markup-container-children node))))))
    (reverse headings)))

(def (front-matter-title document)
  (let (yaml (md-document-front-matter document))
    (and yaml
         (let loop ((lines (split-lines yaml)))
           (cond
            ((null? lines) #f)
            ((prefix? "title:" (car lines))
             (unquote-yaml (string-trim (drop-prefix "title:" (car lines)))))
            (else (loop (cdr lines))))))))

(def (split-lines string)
  (let loop ((chars (string->list string)) (line []) (lines []))
    (cond
     ((null? chars) (reverse (cons (list->string (reverse line)) lines)))
     ((char=? (car chars) #\newline) (loop (cdr chars) [] (cons (list->string (reverse line)) lines)))
     (else (loop (cdr chars) (cons (car chars) line) lines)))))

(def (string-trim string)
  (let* ((n (string-length string))
         (start (let loop ((i 0)) (if (and (< i n) (char-whitespace? (string-ref string i))) (loop (+ i 1)) i)))
         (end (let loop ((i n)) (if (and (> i start) (char-whitespace? (string-ref string (- i 1)))) (loop (- i 1)) i))))
    (substring string start end)))

(def (unquote-yaml string)
  (let (n (string-length string))
    (if (and (>= n 2)
             (memv (string-ref string 0) '(#\" #\'))
             (char=? (string-ref string 0) (string-ref string (- n 1))))
      (substring string 1 (- n 1))
      string)))

(def (page-title id document headings)
  (or (front-matter-title document)
      (let (first (find (lambda (heading) (= (car heading) 1)) headings))
        (and first (caddr first)))
      (and (pair? headings) (caddr (car headings)))
      id))

;; Reference pages open with a description under the title. Link to it in
;; both tables of contents unless the author supplied a longer Overview.
(def (navigation-headings id headings)
  (match headings
    ([[1 _ _] [2 _ "Overview"] . _] headings)
    ([[1 anchor _] . rest]
     (if (equal? (section-id id) "reference")
       (cons [2 anchor "Overview"] rest)
       headings))
    (else headings)))

;;; HTML

(def (escape-html string)
  (call-with-output-string
    (lambda (out)
      (string-for-each
       (lambda (c)
         (case c
           ((#\<) (write-string "&lt;" out))
           ((#\>) (write-string "&gt;" out))
           ((#\&) (write-string "&amp;" out))
           ((#\") (write-string "&quot;" out))
           (else (write-char c out))))
       string))))

;; The pages that are the ancestors of id, as (id . title), from the top.
(def (breadcrumbs links id source)
  (let* ((section (section-id id))
         (parts (split-path (nav-path id source)))
         (root (and (not (equal? (car parts) section)) (hash-get links section))))
    (let loop ((parts parts) (prefix #f) (crumbs (if root [root] [])))
      (if (null? (cdr parts)) (reverse crumbs)
          (let* ((path (if prefix (string-append prefix "/" (car parts)) (car parts)))
                 (link (hash-get links path)))
            (loop (cdr parts) path (if link (cons link crumbs) crumbs)))))))

;; The files under doc/ that go to the root of the site as they are.
(def icons '("favicon.svg" "favicon.png" "apple-touch-icon.png"))
(def assets (cons* "highlight.css" "app/src/assets/gerbil.svg" icons))

(def (write-icons out id)
  (fprintf out "<link rel=\"icon\" href=\"%a\" type=\"image/svg+xml\">\n" (asset-url id "favicon.svg"))
  (fprintf out "<link rel=\"icon\" href=\"%a\" type=\"image/png\" sizes=\"32x32\">\n" (asset-url id "favicon.png"))
  (fprintf out "<link rel=\"apple-touch-icon\" href=\"%a\">\n" (asset-url id "apple-touch-icon.png")))

(def (write-page out links id title source headings body)
  (let (root (page-url id "index"))
    (fprintf out "<!doctype html>\n<html lang=\"en\">\n<head>\n<meta charset=\"utf-8\">\n")
    (fprintf out "<meta name=\"viewport\" content=\"width=device-width, initial-scale=1\">\n")
    (fprintf out "<title>%a · Gerbil Scheme</title>\n" (escape-html title))
    (write-icons out id)
    (fprintf out "<link rel=\"stylesheet\" href=\"%a\">\n" (asset-url id "highlight.css"))
    (fprintf out "<link rel=\"stylesheet\" href=\"%a\">\n</head>\n<body>\n"
             (asset-url id "doc.css"))
    (fprintf out "<nav class=\"crumbs\"><a href=\"%a\">Gerbil Scheme</a>" root)
    (for-each
      (lambda (crumb)
        (fprintf out " / <a href=\"%a\">%a</a>" (page-url id (car crumb)) (escape-html (cdr crumb))))
      (breadcrumbs links id source))
    (fprintf out "</nav>\n")
    (let (toc (filter (lambda (heading) (memv (car heading) '(2 3))) headings))
      (when (pair? toc)
        (fprintf out "<nav class=\"toc\"><ul>\n")
        (for-each
          (lambda (heading)
            (fprintf out "<li class=\"h%a\"><a href=\"#%a\">%a</a></li>\n"
                     (car heading) (escape-html (or (cadr heading) "")) (escape-html (caddr heading))))
          toc)
        (fprintf out "</ul></nav>\n")))
    (fprintf out "<main id=\"content\" data-page=\"%a\" data-source=\"%a\">\n"
             (escape-html id) (escape-html source))
    (write-string body out)
    (fprintf out "</main>\n</body>\n</html>\n")))

(def stylesheet #<<END
body { max-width: 72rem; margin: 0 auto; padding: 1rem 2rem; font: 16px/1.6 system-ui, sans-serif; color: #222; }
nav.crumbs { margin-bottom: 1rem; }
nav.toc { float: right; width: 16rem; margin: 0 0 1rem 2rem; font-size: 0.875rem; }
nav.toc ul { list-style: none; padding: 0; }
nav.toc li.h3 { padding-left: 1rem; }
pre { background: #f6f8fa; padding: 0.75rem 1rem; overflow-x: auto; border-radius: 6px; }
code { font-family: ui-monospace, monospace; font-size: 0.9em; }
table { border-collapse: collapse; }
td, th { border: 1px solid #ddd; padding: 0.25rem 0.5rem; }
a { color: #2a6db0; }
p.source-link { margin-top: -0.5rem; font-size: 0.8rem; text-align: right; }
@media (prefers-color-scheme: dark) {
  html { color-scheme: dark; }
  body { background: #020617; color: #e2e8f0; }
  pre { background: #0f172a; }
  td, th { border-color: #334155; }
  a { color: #fbbf24; }
}
END
)

;; The front page as static HTML. In the app's index.html it is the content of
;; <gerbil-doc>, which shows until the app renders, so it looks like the app's
;; front page (app.ss, home.ss): the same header and text, in the same places.
;; Below those it has what the app has in its navigation, the sections and their pages.
(def features   ; as home.ss has them
  '(("Written in Itself" text: "The Macro is the Compiler.")
    ("Actor Language" text: "Concurrent and Distributed to the core.")
    ("Objective Language"
     items: ("Integrated MetaObject Protocol" "Class-based Object Orientation"
             "Interfaces with Runtime Specialization" "Gradual Typing"))
    ("Systems Language"
     items: ("Integrated FFI" "Optimizing Native Compiler" "Static Binaries"))
    ("Modern Scheme"
     items: ("State of the Art Macro and Module System"
             "Fully exposes itself to the programmer"
             "Supports current R*RS standards and common SRFIs"))
    ("It speaks with a LISP" code: "(with-a 'lisp\n  (speak))")))

(def header-links
  '(("guide" . "Guide") ("tutorials" . "Tutorials") ("reference" . "Reference")
    ("guide/community" . "Community")))

(def community
  '(("Source" . "https://git.cons.io/mighty-gerbils/gerbil")
    ("Chat on Matrix" . "https://matrix.to/#/#gerbil-scheme_community:gitter.im")
    ("Community and contributing" . "guide/community.html")))

(def (write-feature out feature)
  (with ([title kind value] feature)
    (fprintf out "<div><h2>%a</h2>" (escape-html title))
    (case kind
      ((text:) (fprintf out "<p>%a</p>" (escape-html value)))
      ((items:)
       (fprintf out "<ul>%a</ul>"
                (apply string-append
                  (map (lambda (item) (format "<li>%a</li>" (escape-html item))) value))))
      ((code:) (fprintf out "<pre><code>%a</code></pre>" (escape-html value))))
    (fprintf out "</div>\n")))

(def gerbil-image "gerbil.svg")   ; or the app's copy, which the app shows (main)

(def (write-front out pages section-pages repl?)
  (fprintf out "<div class=\"front\">\n<header><a class=\"menu\" href=\"#contents\" aria-label=\"menu\" title=\"Menu\">☰</a><a class=\"brand\" href=\"index.html\"><img src=\"favicon.svg\" alt=\"\"><span>Gerbil Scheme</span></a>\n<nav>")
  (for-each (lambda (link) (fprintf out "<a href=\"%a.html\">%a</a>" (car link) (cdr link)))
            header-links)
  (fprintf out "</nav></header>\n<main id=\"content\" data-page=\"index\">\n<section class=\"hero\">\n")
  (fprintf out "<div class=\"halo\"><div></div><img src=\"%a\" alt=\"The Gerbil Scheme gerbil, in a wizard's hat\"></div>\n" gerbil-image)
  (fprintf out "<h1>Gerbil Scheme</h1>\n<p class=\"tagline\">A LISP for the 21st Century</p>\n")
  (fprintf out "<div class=\"actions\"><a class=\"start\" href=\"guide.html\">Get Started →</a>")
  (when repl?
    (fprintf out "<a class=\"repl\" href=\"repl/index.html\">Try it in the REPL</a>"))
  (fprintf out "</div>\n")
  (fprintf out "<p class=\"loading\" role=\"status\">Loading…</p>\n</section>\n<section class=\"features\">\n")
  (for-each (cut write-feature out <>) features)
  (fprintf out "</section>\n<nav class=\"community\">")
  (for-each (lambda (link) (fprintf out "<a href=\"%a\">%a</a>" (cdr link) (car link)))
            community)
  (fprintf out "</nav>\n<section class=\"contents\" id=\"contents\">\n<p>The search and the REPL need JavaScript; without it, here are the pages.</p>\n")
  (for-each
    (lambda (section)
      (with ([id title _] section)
        (let (members (filter (lambda (page) (equal? (section-id (car page)) id)) pages))
          (when (pair? members)
            (if (member id section-pages)
              (fprintf out "<h2><a href=\"%a.html\">%a</a></h2>\n<ul>\n" id (escape-html title))
              (fprintf out "<h2>%a</h2>\n<ul>\n" (escape-html title)))
            (for-each
              (lambda (page)
                (fprintf out "<li><a href=\"%a.html\">%a</a> <small>%a</small></li>\n"
                         (car page) (escape-html (cadr page)) (car page)))
              members)
            (fprintf out "</ul>\n")))))
    sections)
  (fprintf out "</section>\n</main>\n</div>\n"))

;; The style of the front page, after the app's Tailwind classes, and a class on <html>
;; for a link to a page of the app (#/guide/intro), which shows "Loading…" until the
;; app comes. The theme is the app's: data-theme on <html> (app/index.html), or the
;; system's without JavaScript.
(def front-head #<<END
<!-- the front page (make-doc.ss) -->
<style>
html, body { margin: 0; }
.front { --bg: #fff; --fg: oklch(20.8% .042 265.755); --muted: oklch(44.6% .043 257.281);
  --strong: oklch(27.9% .041 260.031); --line: oklch(92.9% .013 255.508); --brand: oklch(47.3% .137 46.201);
  --link: oklch(44.6% .043 257.281); --start: oklch(55.5% .163 48.998); --halo: oklch(96.2% .059 95.617);
  --button: oklch(86.9% .022 252.894); --button-fg: oklch(37.2% .044 257.287); --code: oklch(96.8% .007 247.896);
  --title: oklch(20.8% .042 265.755);
  min-height: 100vh; background: var(--bg); color: var(--fg); line-height: 1.5;
  font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", "Noto Sans", Arial, sans-serif, "Apple Color Emoji", "Segoe UI Emoji", "Segoe UI Symbol", "Noto Color Emoji"; }
.front * { box-sizing: border-box; margin: 0; }
.front a { color: inherit; text-decoration: none; }
.front header { display: flex; align-items: center; gap: .75rem; height: 49px; padding: .5rem 1rem; border-bottom: 1px solid var(--line); }
.front .menu { border-radius: .375rem; padding: .125rem .5rem; font-size: 1.25rem; line-height: 1; color: var(--button-fg); }
.front .brand { display: flex; align-items: center; gap: .5rem; font-weight: 700; color: var(--brand); }
.front .brand img { display: block; width: 1.75rem; height: 1.75rem; }
.front header nav { display: none; gap: 1rem; margin-left: 1rem; font-size: .875rem; line-height: 1.25rem; }
.front header nav a { color: var(--link); }
.front main { max-width: 64rem; margin: 0 auto; padding: 3rem 1.5rem; }
.front .hero { display: flex; flex-direction: column; align-items: center; text-align: center; }
.front .halo { position: relative; }
.front .halo div { position: absolute; inset: 1rem; border-radius: 9999px; background: var(--halo); filter: blur(40px); }
.front .halo img { position: relative; display: block; height: 16rem; width: auto; }
.front h1 { margin-top: 1.5rem; color: var(--title); font-size: 3rem; line-height: 1; font-weight: 700; letter-spacing: -.025em; }
.front .tagline { margin-top: .75rem; font-size: 1.5rem; line-height: 2rem; color: var(--muted); }
.front .actions { margin-top: 2rem; display: flex; flex-wrap: wrap; justify-content: center; gap: .75rem; }
.front .actions a { border-radius: .375rem; padding: .75rem 1.5rem; font-size: 1.125rem; line-height: 1.75rem; font-weight: 500; }
.front .start { background: var(--start); color: #fff; box-shadow: 0 1px 3px 0 #0000001a, 0 1px 2px -1px #0000001a; }
.front .actions .repl { border: 1px solid var(--button); color: var(--button-fg); }
.front .loading { display: none; margin-top: 1.5rem; color: var(--muted); }
html.front-route .front .loading { display: block; }
.front .features { margin-top: 4rem; display: grid; gap: 2.5rem; border-top: 1px solid var(--line); padding-top: 2.5rem; }
.front .features h2 { margin-bottom: .5rem; border-bottom: 1px solid var(--line); padding-bottom: .25rem; font-size: 1.25rem; line-height: 1.75rem; font-weight: 600; color: var(--strong); }
.front .features p, .front .features ul { color: var(--muted); }
.front .features ul { padding-left: 1.25rem; list-style: disc; }
.front .features li + li { margin-top: .125rem; }
.front pre { border-radius: .375rem; background: var(--code); padding: .75rem 1rem; font-size: .875rem; line-height: 1.25rem; color: var(--strong);
  font-family: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, "Liberation Mono", "Courier New", monospace; }
.front .community { margin-top: 4rem; display: flex; flex-wrap: wrap; justify-content: center; gap: .5rem 2rem; border-top: 1px solid var(--line); padding-top: 1.5rem; font-size: .875rem; line-height: 1.25rem; color: var(--muted); }
.front .contents { margin-top: 4rem; border-top: 1px solid var(--line); padding-top: 1.5rem; color: var(--muted); }
.front .contents h2 { margin: 1.5rem 0 .5rem; font-size: 1.25rem; color: var(--strong); }
.front .contents a { color: var(--brand); }
.front .contents a:hover, .front .community a:hover, .front header nav a:hover { color: var(--brand); text-decoration: underline; }
.front .contents ul { padding-left: 1.25rem; }
@media (max-width: 639px) { .front .brand span { position: absolute; width: 1px; height: 1px; overflow: hidden; clip-path: inset(50%); white-space: nowrap; } }
@media (min-width: 640px) { .front .features { grid-template-columns: repeat(2, minmax(0, 1fr)); } }
@media (min-width: 768px) { .front header nav { display: flex; } .front .menu { display: none; } }
@media (min-width: 1024px) { .front .features { grid-template-columns: repeat(3, minmax(0, 1fr)); } }
html[data-theme=dark] .front { --bg: oklch(12.9% .042 264.695); --fg: oklch(96.8% .007 247.896); --muted: oklch(70.4% .04 256.788);
  --strong: oklch(96.8% .007 247.896); --line: oklch(27.9% .041 260.031); --brand: oklch(82.8% .189 84.429);
  --link: oklch(86.9% .022 252.894); --start: oklch(66.6% .179 58.318); --halo: oklch(92.4% .12 95.746 / .2);
  --button: oklch(37.2% .044 257.287); --button-fg: oklch(92.9% .013 255.508); --code: oklch(20.8% .042 265.755);
  --title: oklch(98.4% .003 247.858); }
@media (prefers-color-scheme: dark) {
  html:not([data-theme]) { color-scheme: dark; background: oklch(12.9% .042 264.695); }
  html:not([data-theme]) .front { --bg: oklch(12.9% .042 264.695); --fg: oklch(96.8% .007 247.896); --muted: oklch(70.4% .04 256.788);
    --strong: oklch(96.8% .007 247.896); --line: oklch(27.9% .041 260.031); --brand: oklch(82.8% .189 84.429);
    --link: oklch(86.9% .022 252.894); --start: oklch(66.6% .179 58.318); --halo: oklch(92.4% .12 95.746 / .2);
    --button: oklch(37.2% .044 257.287); --button-fg: oklch(92.9% .013 255.508); --code: oklch(20.8% .042 265.755); --title: oklch(98.4% .003 247.858); }
}
</style>
<script>if (/^#\/./.test(location.hash)) document.documentElement.classList.add('front-route');</script>
<!-- end of the front page -->

END
)

(def (write-index out pages section-pages repl?)
  (fprintf out "<!doctype html>\n<html lang=\"en\">\n<head>\n<meta charset=\"utf-8\">\n")
  (fprintf out "<meta name=\"viewport\" content=\"width=device-width, initial-scale=1\">\n")
  (fprintf out "<title>Gerbil Scheme</title>\n")
  (write-icons out "index")
  (write-string front-head out)
  (fprintf out "</head>\n<body>\n")
  (write-front out pages section-pages repl?)
  (fprintf out "</body>\n</html>\n"))

;; Replaces what is between the first open after from and the next close in html
;; with insert, or #f when there is none.
(def (splice-between html from open close insert)
  (let* ((from (string-contains html from))
         (start (and from (string-contains html open from)))
         (end (and start (string-contains html close (+ start (string-length open))))))
    (and end
         (string-append (substring html 0 (+ start (string-length open)))
                        insert
                        (substring html end (string-length html))))))

;; html without the first part from open to close, if it has one.
(def (cut-out html open close)
  (let* ((start (string-contains html open))
         (end (and start (string-contains html close start))))
    (if end
      (string-append (substring html 0 start)
                     (substring html (+ end (string-length close)) (string-length html)))
      html)))

;; The index.html of the app, if Vite has built it, with the front page in its
;; <gerbil-doc> and its style at the end of the <head>; again, when it has them.
(def (app-index html pages section-pages repl?)
  (let* ((html (cut-out html "<!-- the front page (make-doc.ss) -->"
                        "<!-- end of the front page -->\n"))
         (html (splice-between html "<body" "<gerbil-doc>" "</gerbil-doc>"
                               (call-with-output-string
                                 (lambda (out) (newline out) (write-front out pages section-pages repl?)))))
         (head (and html (string-contains html "</head>"))))
    (and head
         (string-append (substring html 0 head) front-head
                        (substring html head (string-length html))))))

;;; The site

(def (write-file path string)
  (create-directory* (path-directory path))
  (write-file-string path string))

(def (main . args)
  (let* ((output (if (pair? args) (car args) "build/doc"))
         (files (list-sort string<? (crawl "src")))
         (sources (make-hash-table))   ; source -> id
         (owners (make-hash-table))    ; id -> source
         (shadowed []))
    (for-each
      (lambda (source)
        (let (id (page-id source))
          (cond
           ((hash-get owners id)
            => (lambda (owner) (set! shadowed (cons (cons source owner) shadowed))))
           (else (hash-put! owners id source)))
          (hash-put! sources source id)))
      files)
    (let* ((order (nav-order (hash-keys owners)))
           ;; the sections without a page: (id title start)
           (bare (filter-map
                  (lambda (section)
                    (with ([id title _] section)
                      (and (not (hash-get owners id))
                           (let (start (section-start section owners))
                             (and start [id title start])))))
                  sections))
           (parsed
            (map (lambda (id)
                   (let* ((source (hash-ref owners id))
                          (document (string->md (read-file-string source))))
                     (rewrite-links! sources id source document)
                     [id source document]))
                 (filter (cut hash-get owners <>) order)))
           (links (make-hash-table))    ; navigation path -> (published id . title)
           (pages
            (map (lambda (entry)
                   (with ([id source document] entry)
                     ;; the text for search.json, before the examples become HTML
                     (let* ((headings (document-headings document))
                            (title (page-title id document headings))
                            (text (inline-string-content (markup-container-children document))))
                       (hash-put! links (nav-path id source) (cons id title))
                       (highlight-examples! document (source-links source))
                       [id title source document (navigation-headings id headings) text])))
                 parsed)))
      (for-each (lambda (section)
                  (with ([id title _] section)
                    (hash-put! links id (cons id title))))
                bare)
      ;; a section without a page is a redirect to where it starts
      (for-each
        (lambda (section)
          (with ([id title start] section)
            (write-file (string-append output "/" id ".html")
                        (format "<!doctype html>\n<meta charset=\"utf-8\">\n<title>%a · Gerbil Scheme</title>\n<meta http-equiv=\"refresh\" content=\"0; url=%a\">\n<a href=\"%a\">%a</a>\n"
                                (escape-html title) (page-url id start) (page-url id start) (escape-html title)))))
        bare)
      (for-each
        (lambda (page)
          (with ([id title source document headings _] page)
            (write-file (string-append output "/" id ".html")
                        (call-with-output-string
                          (lambda (out)
                            (write-page out links id title source headings (md->html document)))))))
        pages)
      ;; The front page: in the app's index.html once Vite has built it (make doc
      ;; runs this after the app), else a page of its own.
      ;; the gerbil that the app built, so that it is loaded once and shows at once in the app
      (let (app (string-append output "/app"))
        (when (file-exists? app)
          (cond
           ((find (lambda (name) (and (prefix? "gerbil-" name) (suffix? ".svg" name)))
                  (directory-files app))
            => (lambda (name) (set! gerbil-image (string-append "app/" name)))))))
      (let* ((index (string-append output "/index.html"))
             (section-pages (map car (append bare pages)))
             (repl? (file-exists? (string-append output "/repl/index.html")))
             (app (and (file-exists? index)
                       (app-index (read-file-string index) pages section-pages repl?))))
        (write-file index
                    (or app (call-with-output-string
                              (cut write-index <> pages section-pages repl?)))))
      (write-file (string-append output "/doc.css") stylesheet)
      (for-each
        (lambda (icon)
          (let (target (string-append output "/" (path-strip-directory icon)))
            (when (file-exists? target) (delete-file target))
            (copy-file (string-append "doc/" icon) target)))
        assets)
      (write-file (string-append output "/index.json")
                  (json->string
                   (filter-map
                    (lambda (id)
                      (cond
                       ((find (lambda (page) (equal? (car page) id)) pages)
                        => (lambda (page)
                             (with ([id title source _ headings _] page)
                               (hash ("id" id) ("title" title) ("source" source) ("section" (section-id id))
                                     ("path" (nav-path id source))
                                     ("headings"
                                      (map (lambda (heading)
                                             (hash ("level" (car heading))
                                                   ("id" (or (cadr heading) ""))
                                                   ("text" (caddr heading))))
                                           headings))))))
                       ((assoc id bare)
                        => (lambda (section)
                             (with ([id title start] section)
                               (hash ("id" id) ("title" title) ("start" start)))))
                       (else #f)))
                    order)))
      (write-file (string-append output "/search.json")
                  (json->string
                   (map (lambda (page)
                          (with ([id title _ _ _ text] page)
                            (hash ("id" id) ("title" title) ("text" text))))
                        pages)))
      (printf "%a pages in %a\n" (length pages) output)
      (for-each
        (lambda (entry) (printf "shadowed: %a by %a\n" (car entry) (cdr entry)))
        (reverse shadowed))
      (unless (null? broken-links)
        (printf "%a broken links:\n" (length broken-links))
        (for-each
          (lambda (entry) (printf "  %a: %a\n" (car entry) (cdr entry)))
          (reverse broken-links))))))
