;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; <gerbil-doc>: the documentation app. The pages are those that make-doc.ss writes; the
;;; app loads the <main> of each, and site.ss has the tree, the search and the examples.
;;; A route is #/<id>, and #/<id>#<heading> for a heading in it; #/ is the front page.
(import :std/js "base" "site" "home")
(export)

;;; State: there is one <gerbil-doc>.

(def self #f)
(def pages (make-hash-table))     ; id -> the object of index.json: id title source headings start
(def tree [])                     ; [id label children path] ...
(def page #f)                     ; the page shown: a hash table, see show-page!
(def query "")
(def results [])                  ; [id title snippet] ...
(def repl-available? #f)          ; the docs were built with the REPL in repl/
(def repl? #f)                    ; the REPL is open
(def repl-src #f)                 ; it loads the first time it opens
(def repl-ready? #f)              ; it has a prompt
(def repl-queue [])               ; input for the REPL until then
(def menu? #f)

(def (update!) (when self (element-update! self)))

(def (page-table . keys-and-values)
  (let (table (make-hash-table))
    (let loop ((rest keys-and-values))
      (when (pair? rest)
        (hash-put! table (car rest) (cadr rest))
        (loop (cddr rest))))
    table))

(def (page-ref key (default #f))
  (if page (hash-ref page key default) default))

(def (page-id) (page-ref 'id))
(def (home?) (page-ref 'home?))

;;; JavaScript, in infix syntax (SIX, see :std/js): \x is x of Gerbil

(def (site-url path) \(new URL(\path, new URL("./", location.href)).href))

(def (fetch-json path) \(fetch(\(site-url path)).then(r => r.json())))

;; The <main> of the static page id, as HTML.
(def (fetch-main id)
  \(fetch(\(site-url (string-append id ".html")))
     .then(r => r.text())
     .then(text => new DOMParser().parseFromString(text, "text/html")
                     .querySelector("main")?.innerHTML ?? "")))

(def (char-position char string)
  (let loop ((i 0))
    (cond ((= i (string-length string)) #f)
          ((char=? (string-ref string i) char) i)
          (else (loop (+ i 1))))))

;; [id heading] of the location
(def (route)
  (let* ((hash \(decodeURIComponent(location.hash.replace(/^#\/?/, ""))))
         (mark (char-position #\# hash)))
    (if mark
      [(substring hash 0 mark) (substring hash (+ mark 1) (string-length hash))]
      [hash ""])))

(def (shadow-root) \(\self).shadowRoot)

(def (shadow-query selector) \((\(shadow-root)).querySelector(\selector)))

(def (scroll-to! heading)
  (let (root (shadow-root))
    \((\root).getElementById(\heading)
      ? (\root).getElementById(\heading).scrollIntoView()
      : (\root).querySelector("article")?.scrollTo?.(0, 0))))

(def (theme-preference) \gerbilDoc.themePreference())
(def (effective-theme) \gerbilDoc.effectiveTheme())

;; Sends to the REPL, if it is there.
(def (post-to-repl! message)
  \((\(shadow-root)).querySelector("iframe")?.contentWindow?.postMessage(\message, location.origin)))

(def (set-title! title) \(document.title = \title))

;;; Navigation

(def (nav-path entry)
  (let (path (js-get entry 'path))
    (if (string? path) path (js-get entry 'id))))

(def (show-page! id heading)
  (cond
   ((equal? id "")
    (set! page (page-table 'id "" 'home? #t 'title "Gerbil Scheme" 'headings []))
    (set-title! "Gerbil Scheme")
    (set! menu? #f)
    (update!)
    (scroll-to! ""))
   ((equal? id (page-id)) (scroll-to! heading))
   ((hash-get pages id)
    => (lambda (entry)
         (let (start (js-get entry 'start))
           (if (string? start)
             ;; a section without a page of its own starts at its first page
             \(location.replace(`#/${\start}`))
             (let (body (fetch-main id))
               ;; another page may have been asked for in the meantime
               (when (equal? id (car (route)))
                 (set! page (page-table 'id id 'path (nav-path entry) 'title (js-get entry 'title)
                                        'section (js-get entry 'section)
                                        'source (let (s (js-get entry 'source)) (and (string? s) s))
                                        'headings (js-get entry 'headings)
                                        'body body))
                 (set-title! \(`${(\entry).title} · Gerbil Scheme`))
                 (set! menu? #f)
                 (update!)
                 (decorate-examples!)
                 (scroll-to! heading)))))))
   (else
    (set! page (page-table 'id id 'title "Not found" 'headings []
                           'body (string-append "<h1>No page " id "</h1>")))
    (update!))))

(def (navigate . args)
  (apply show-page! (route)))

;; A link in the page goes to its route in the app: the filter, in JavaScript, gives the
;; route of a link to another page of the docs, or of a heading in this one.
(def follow-filter
  "(event) => {
     const link = event.composedPath().find((node) => node.tagName === 'A');
     if (!link || event.ctrlKey || event.metaKey) return;
     const href = link.getAttribute('href') || '';
     const id = event.currentTarget.dataset.page;
     if (href.startsWith('#/')) return;
     if (href.startsWith('#')) { event.preventDefault(); return `#/${id}${href}`; }
     const root = new URL('./', location.href);
     const url = new URL(href, new URL(`${id}.html`, root));
     if (url.origin !== root.origin || !url.pathname.startsWith(root.pathname)) return;
     const path = url.pathname.slice(root.pathname.length);
     if (!path.endsWith('.html') || path.startsWith('repl/')) return;
     event.preventDefault();
     return `#/${path.slice(0, -'.html'.length)}${url.hash}`;
   }")

(def (go! to) \(location.hash = \to))

;; / goes to the search, Escape out of it
(def keys-filter
  "(event) => {
     const search = document.querySelector('gerbil-doc')?.shadowRoot?.querySelector('input[type=search]');
     if (event.key === '/' && event.composedPath()[0] !== search) { event.preventDefault(); search?.focus(); return; }
     if (event.key === 'Escape') { search?.blur(); return 'escape'; }
   }")

(def (clear-search! . args)
  (unless (equal? query "")
    (set! query "")
    (set! results [])
    (update!)))

;;; Search

(def (find! event)
  (let (text (js-get event 'target 'value))
    (set! query text)
    (let (found (search text))
      (when (equal? text query)
        (set! results found)
        (update!)))))

;;; The REPL

;; Without the REPL in the docs, the panel says so instead.
(def (open-repl! . args)
  (set! repl? #t)
  (when (and repl-available? (not repl-src))
    (set! repl-src (string-append "repl/index.html?embed&theme=" (effective-theme))))
  (update!))

;; Whether the docs have the REPL; a build without GERBIL_JS_REPL=yes has no repl/.
(def (find-repl)
  \(fetch(\(site-url "repl/index.html"), {method: "HEAD"}).then(r => r.ok, () => false)))

(def (toggle-repl! . args)
  (if repl? (begin (set! repl? #f) (update!)) (open-repl!)))

(def (send-to-repl!)
  (when (and repl-ready? (pair? repl-queue))
    (let (inputs (reverse repl-queue))
      (set! repl-queue [])
      (for-each (lambda (input) (post-to-repl! \({gerbil: "run", input: \input}))) inputs))))

(def (run-example! code)
  (set! repl-queue (cons (example-input code) repl-queue))
  (open-repl!)
  (send-to-repl!))

;; the REPL says when it has a prompt; until then the input waits
(def (repl-ready! . args)
  (set! repl-ready? #t)
  (send-to-repl!))

(def ready-filter
  "(event) => event.origin === location.origin && event.data?.gerbil === 'ready' ? true : undefined")

;; The REPL follows the theme; its src keeps the theme it started with, so it doesn't reload.
(def (on-theme! . args)
  (post-to-repl! \({gerbil: "theme", theme: \(effective-theme)}))
  (update!))

;; The bar above the REPL drags its height, in JavaScript, as the pointer moves.
(def resize-filter
  "(event) => {
     event.preventDefault();
     const bar = event.currentTarget, aside = bar.parentElement, frame = aside.querySelector('iframe');
     bar.setPointerCapture(event.pointerId);
     frame.style.pointerEvents = 'none';
     const move = (e) => {
       const height = Math.max(120, Math.min(innerHeight - 160, innerHeight - e.clientY));
       aside.style.height = `${height}px`;
     };
     const up = () => {
       frame.style.pointerEvents = '';
       bar.removeEventListener('pointermove', move);
       bar.removeEventListener('pointerup', up);
       localStorage.setItem('gerbil-doc-repl-height', parseInt(aside.style.height));
     };
     bar.addEventListener('pointermove', move);
     bar.addEventListener('pointerup', up);
   }")

(def (repl-height)
  \(Number(localStorage.getItem("gerbil-doc-repl-height")) || Math.round(innerHeight * 0.35)))

;; The examples get buttons: run sends the input to the REPL, if the docs have one, and
;; copy copies the code.
(def (decorate-examples!)
  (js! "const [root, run] = [@1@.shadowRoot, @3@ ? @2@ : null];
        const button = (label, action) => {
          const b = document.createElement('button');
          b.textContent = label;
          b.addEventListener('click', () => action(b));
          return b;
        };
        for (const pre of root.querySelectorAll('article pre:not([data-example])')) {
          pre.dataset.example = '';
          const code = pre.querySelector('code');
          if (!code) continue;
          const bar = document.createElement('div');
          bar.className = 'example-bar';
          if (run && (/language-(scheme|gerbil|lisp)/.test(code.className) || !/language-/.test(code.className)))
            bar.append(button('run', () => run(code.textContent)));
          bar.append(button('copy', async (b) => {
            await navigator.clipboard.writeText(code.textContent);
            b.textContent = 'copied';
            setTimeout(() => { b.textContent = 'copy'; }, 1200);
          }));
          pre.prepend(bar);
        }"
       self run-example! repl-available?))

;;; Drawing

(def (classes . strings)
  (let loop ((strings strings) (out ""))
    (cond
     ((null? strings) out)
     ((not (car strings)) (loop (cdr strings) out))
     ((equal? out "") (loop (cdr strings) (car strings)))
     (else (loop (cdr strings) (string-append out " " (car strings)))))))

(def (string-prefix? prefix string)
  (let ((n (string-length string)) (k (string-length prefix)))
    (and (>= n k) (string=? (substring string 0 k) prefix))))

(def (in-section? path)
  (let (current (page-ref 'path))
    (and current (or (equal? current path)
                     (equal? (page-ref 'section) path)
                     (string-prefix? (string-append path "/") current)))))

(def (render-tree nodes (depth 0))
  `(ul class: ,(and (> depth 0) "ml-2 border-l border-slate-200 pl-1 dark:border-slate-700")
    ,(map (lambda (node)
            (let* ((id (car node)) (title (cadr node)) (children (caddr node)) (path (cadddr node))
                   (current (equal? (page-id) id))
                   (link `(a href: ,(string-append "#/" id) title: ,path
                             class: ,(classes "truncate rounded px-1 py-0.5"
                                              (if (null? children) "block ml-4" "inline-block max-w-[calc(100%-1.25rem)] align-middle")
                                              (if current
                                                "bg-amber-100 font-semibold text-amber-900 dark:bg-amber-900/40 dark:text-amber-100"
                                                "text-slate-700 hover:bg-slate-100 dark:text-slate-300 dark:hover:bg-slate-800"))
                             ,title)))
              (if (null? children)
                `(li ,link)
                `(li (details open: ,(in-section? path)
                              (summary class: "cursor-pointer marker:text-slate-500" ,link)
                              ,(render-tree children (+ depth 1)))))))
          nodes)))

(def (render-results)
  (and (not (equal? query ""))
       `(div class: "absolute left-0 right-0 top-full z-20 mt-1 max-h-[70vh] overflow-y-auto rounded-lg border border-slate-200 bg-white shadow-lg dark:border-slate-700 dark:bg-slate-900"
         ,(if (null? results)
            '(div class: "px-3 py-2 text-sm text-slate-500" "Nothing found.")
            (map (lambda (result)
                   `(a href: ,(string-append "#/" (car result)) on-click: ,clear-search!
                       class: "block border-b border-slate-100 px-3 py-2 hover:bg-amber-50 dark:border-slate-800 dark:hover:bg-slate-800"
                       (div class: "font-medium text-slate-900 dark:text-slate-100" ,(cadr result)
                            (span class: "ml-1 text-xs text-slate-500" ,(car result)))
                       (div class: "truncate text-xs text-slate-600 dark:text-slate-400" ,(caddr result))))
                 results)))))

(def (render-toc)
  (let (headings (filter (lambda (h) (memv (js-get h 'level) '(2 3)))
                         (let (hs (page-ref 'headings [])) (if (vector? hs) (vector->list hs) hs))))
    (and (pair? headings)
         `(nav class: "sticky top-0 hidden max-h-screen w-56 shrink-0 overflow-y-auto py-6 pr-4 text-sm xl:block"
           (div class: "mb-2 font-semibold text-slate-500 uppercase text-xs" "On this page")
           (ul ,(map (lambda (h)
                       `(li class: ,(and (eqv? (js-get h 'level) 3) "ml-3")
                            (a href: ,(string-append "#/" (page-id) "#" (js-get h 'id))
                               class: "block truncate py-0.5 text-slate-600 hover:text-amber-700 dark:text-slate-400 dark:hover:text-amber-400"
                               ,(js-get h 'text))))
                     headings))))))

;; system → light → dark
(def (theme-button)
  (let* ((pref (theme-preference))
         (label (cond ((equal? pref "light") "Colour scheme: light")
                      ((equal? pref "dark") "Colour scheme: dark")
                      (else (string-append "Colour scheme: system (" (effective-theme) ")")))))
    `(button on-click: ,(lambda (event) \gerbilDoc.cycleThemePreference())
             title: ,label aria-label: ,label
             class: "rounded-md p-1.5 text-slate-600 hover:bg-slate-100 dark:text-slate-300 dark:hover:bg-slate-800"
             ,(cond
               ((equal? pref "light")
                '(svg viewBox: "0 0 24 24" class: "h-5 w-5" fill: "none" stroke: "currentColor" stroke-width: "2" stroke-linecap: "round"
                      (circle cx: "12" cy: "12" r: "4.5")
                      (path d: "M12 2v2M12 20v2M4.9 4.9l1.4 1.4M17.7 17.7l1.4 1.4M2 12h2M20 12h2M4.9 19.1l1.4-1.4M17.7 6.3l1.4-1.4")))
               ((equal? pref "dark")
                '(svg viewBox: "0 0 24 24" class: "h-5 w-5" fill: "currentColor"
                      (path d: "M20.5 14.6A8.5 8.5 0 0 1 9.4 3.5a8.5 8.5 0 1 0 11.1 11.1z")))
               (else
                '(svg viewBox: "0 0 24 24" class: "h-5 w-5" fill: "none" stroke: "currentColor" stroke-width: "2"
                      (circle cx: "12" cy: "12" r: "8.5")
                      (path d: "M12 3.5a8.5 8.5 0 0 1 0 17z" fill: "currentColor")))))))

(def (render-page)
  `(div class: "mx-auto flex max-w-6xl gap-6 px-6"
    (div class: "prose prose-slate min-w-0 max-w-none flex-1 py-6 dark:prose-invert prose-pre:relative prose-pre:pt-8 prose-pre:bg-slate-100 prose-pre:text-slate-800 dark:prose-pre:bg-slate-900 dark:prose-pre:text-slate-200 prose-a:text-amber-800 dark:prose-a:text-amber-400"
     ,(if page `(div ,(raw (page-ref 'body ""))) '(p "Loading…"))
     ,(and (page-ref 'source)
           `(p class: "text-xs text-slate-500" "Source: " (code ,(page-ref 'source)))))
    ,(render-toc)))

(def header-links
  '(("guide" "Guide")
    ("tutorials" "Tutorials")
    ("reference" "Reference")
    ("guide/community" "Community")))

(def (resize-menu! event)
  ;; Let the same responsive classes that hide the button close the drawer.
  (when (and menu? (zero? (js-get (shadow-query "header button[aria-expanded]") 'offsetWidth)))
    (set! menu? #f)
    (update!)))

(def (render-header-links)
  ;; A direct link to a page takes precedence over its enclosing section.
  (let (current (or (assoc (page-id) header-links)
                   (assoc (page-ref 'section) header-links)))
    (map (lambda (link)
           `(a href: ,(string-append "#/" (car link))
               class: ,(if (eq? link current)
                         "text-amber-800 dark:text-amber-400"
                         "text-slate-600 hover:text-amber-800 dark:text-slate-300 dark:hover:text-amber-400")
               ,(cadr link)))
         header-links)))

(def (render element)
  `(div class: "flex h-screen flex-col bg-white text-slate-900 dark:bg-slate-950 dark:text-slate-100"
    (header class: "flex items-center gap-3 border-b border-slate-200 px-4 py-2 dark:border-slate-800"
     ;; the menu holds the header links when the header is too narrow for them
     (button class: ,(classes "rounded-md px-2 py-0.5 text-xl leading-none text-slate-700 hover:bg-slate-100 dark:text-slate-200 dark:hover:bg-slate-800"
                              (if (home?) "md:hidden" "lg:hidden"))
             aria-label: "menu" aria-expanded: ,(if menu? "true" "false") title: "Menu"
             on-click: ,(lambda (event) (set! menu? (not menu?)) (update!))
             "☰")
     (a href: "#/" class: "flex shrink-0 items-center gap-2 font-bold text-amber-800 dark:text-amber-400"
        (img src: ,(asset "favicon.svg") alt: "" class: "h-7 w-7")
        (span class: "sr-only sm:not-sr-only" "Gerbil Scheme"))
     (nav class: "ml-4 hidden gap-4 text-sm md:flex"
      ,(render-header-links))
     (div class: "relative ml-auto w-full max-w-md"
      (input type: "search" placeholder: "Search  /" value: ,query on-input: ,find!
             class: "w-full rounded-md border border-slate-300 bg-slate-50 px-3 py-1 text-sm dark:border-slate-700 dark:bg-slate-900")
      ,(render-results))
     ,(theme-button)
     (button on-click: ,toggle-repl!
             class: ,(classes "rounded-md border px-3 py-1 text-sm"
                              (if repl? "border-amber-700 bg-amber-700 text-white"
                                  "border-slate-300 dark:border-slate-700"))
             "REPL"))
    (div class: "relative flex min-h-0 flex-1"
     ;; a drawer over the page when the window is too narrow for the sidebar
     (nav class: ,(classes (if menu? "absolute inset-y-0 left-0 z-30 block bg-white shadow-xl dark:bg-slate-950" "hidden")
                           (and (not (home?)) "lg:static lg:block lg:shadow-none")
                           "w-72 shrink-0 overflow-y-auto border-r border-slate-200 p-3 text-sm dark:border-slate-800")
          (div class: "mb-3 flex flex-col gap-1 border-b border-slate-200 pb-3 md:hidden dark:border-slate-800"
               ,(render-header-links))
          ,(render-tree tree))
     ,(and menu?
           `(div class: ,(classes "absolute inset-0 z-20 bg-slate-900/30" (if (home?) "md:hidden" "lg:hidden"))
                 on-click: ,(lambda (event) (set! menu? #f) (update!))))
     (article class: "min-w-0 flex-1 overflow-y-auto" data-page: ,(or (page-id) "")
              on-click: ,(on go! follow-filter)
              ,(if (home?) '(gerbil-home) (render-page))))
    ,(and repl-src
          `(aside class: ,(classes (if repl? "flex" "hidden") "shrink-0 flex-col border-t border-slate-200 dark:border-slate-800")
                  style: ,(string-append "height: " (number->string (repl-height)) "px")
                  (div class: "h-1.5 shrink-0 cursor-row-resize bg-slate-200 hover:bg-amber-500 dark:bg-slate-800"
                       title: "drag to resize" on-pointerdown: ,(on void resize-filter))
                  (iframe src: ,repl-src title: "Gerbil REPL" class: "min-h-0 w-full flex-1 border-0")))
    ,(and repl? (not repl-available?)
          `(aside class: "shrink-0 border-t border-slate-200 p-3 text-sm dark:border-slate-800"
                  "These docs were built without the REPL. To have it, build Gerbil in JavaScript with "
                  (code "GERBIL_JS_REPL=yes ./run.sh src/gerbil/js/build.sh \"$PWD/build-js\"")
                  " and run make doc again."))))

;;; The element

(def (connected element)
  (set! self element)
  (watch-theme! element)
  (let (window \window)
    (element-listen! element window "hashchange" navigate)
    (element-listen! element window "resize" resize-menu!)
    (element-listen! element window "keydown" (on clear-search! keys-filter))
    (element-listen! element window "message" (on repl-ready! ready-filter))
    (element-listen! element window "gerbil-doc-theme" on-theme!)
    (element-listen! element element "gerbil-doc-repl" open-repl!))
  (let (index (fetch-json "index.json"))
    (vector-for-each (lambda (entry) (hash-put! pages (js-get entry 'id) entry)) index)
    (set! tree (nav-tree (vector-map (lambda (entry) (js-get entry 'id)) index)
                         (vector-map (lambda (entry) (js-get entry 'title)) index)
                         (vector-map (lambda (entry) (js-get entry 'section)) index)
                         (vector-map nav-path index))))
  (set! repl-available? (eq? (find-repl) #t))
  (navigate)
  (let (texts (fetch-json "search.json"))
    (load-index! (vector-map (lambda (p) (js-get p 'id)) texts)
                 (vector-map (lambda (p) (js-get p 'title)) texts)
                 (vector-map (lambda (p) (js-get p 'text)) texts))))

(define-element "gerbil-doc"
  render: render
  connected: connected
  disconnected: unwatch-theme!)
