;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Custom elements in Gerbil, for the js target: what Lit did for the app.
;;;
;;; (define-element "gerbil-home" render: (lambda (self) tree) connected: ... ) defines
;;; <gerbil-home>, with a shadow root that adopts the sheets in globalThis.gerbilDoc.sheets
;;; (shell.js). render gives the content as a tree of lists, as in SXML but with keywords:
;;;
;;;   `(div class: "p-4" (h1 "Gerbil") (button on-click: ,(lambda (event) ...) "Go"))
;;;
;;; A string or a number is text, #f and #!void are nothing, and a list that doesn't start
;;; with a symbol is its elements. (raw "<p>…</p>") is HTML, as the only child of its
;;; element. An attribute that is #t is there, empty, and one that is #f isn't; value: is
;;; the property of an input.
;;;
;;; (element-update! self) renders it again and patches the DOM as Lit does: an attribute
;;; only changes when its value in the tree does, so the DOM keeps what the user did (an
;;; open <details>, what is typed, an iframe and its page).
;;;
;;; on-name: is a listener of the event name: a procedure, or (on procedure "filter"). A
;;; procedure of Gerbil runs later, as a promise does, so preventDefault there is too late:
;;; the filter is a function of JavaScript that gets the event first, at once. When it
;;; gives something other than undefined, the procedure is called with that.
(import :std/js)
(export define-element element-update! element-state element-emit element-listen!
        raw on)

;; The state of each element, by the number its constructor gives it.
(def states (make-hash-table))
(def renders (make-hash-table))

(def (element-id self) (js-get self 'gid))

;; A hash table of the element, for its state.
(def (element-state self)
  (let (id (element-id self))
    (or (hash-get states id)
        (let (state (make-hash-table)) (hash-put! states id state) state))))

;; A procedure that JavaScript calls: an error in it goes to the console, as one that
;; reaches JavaScript stops the runtime.
(def (guarded procedure)
  (lambda args
    (with-catch
     (lambda (e)
       (js! "console.error(@1@);"
            (call-with-output-string (lambda (port) (display-exception e port)))))
     (lambda () (apply procedure args)))))

;;; The tree

(def (raw html) ['raw html])
(def (on procedure filter) ['on procedure filter])

;; The tree as JavaScript gets it: [tag, [[name, value] ...], child ...], strings for
;; text, and ["#raw", html]. A listener is a function or ["#on", function, filter].
(def (tree->host tree)
  (cond
   ((or (not tree) (void? tree) (null? tree)) [])
   ((string? tree) [tree])
   ((number? tree) [(number->string tree)])
   ((and (pair? tree) (eq? (car tree) 'raw)) [["#raw" (cadr tree)]])
   ((and (pair? tree) (symbol? (car tree)))
    (let loop ((rest (cdr tree)) (attributes []))
      (if (and (pair? rest) (keyword? (car rest)) (pair? (cdr rest)))
        (loop (cddr rest) (attribute (car rest) (cadr rest) attributes))
        [(cons* (symbol->string (car tree)) (reverse attributes)
                (append-map tree->host rest))])))
   ((pair? tree) (append-map tree->host tree))
   (else (error "Bad tree" tree))))

(def (attribute key value attributes)
  (let (name (keyword->string key))
    (cond
     ((or (not value) (void? value)) attributes)
     ((eq? value #t) (cons [name ""] attributes))
     ((string? value) (cons [name value] attributes))
     ((procedure? value) (cons [name (guarded value)] attributes))
     ((number? value) (cons [name (number->string value)] attributes))
     ((symbol? value) (cons [name (symbol->string value)] attributes))
     ((and (pair? value) (eq? (car value) 'on)) (cons [name (listener value)] attributes))
     (else (error "Bad attribute" key value)))))

(def (listener value)
  (if (pair? value) ["#on" (guarded (cadr value)) (caddr value)] (guarded value)))

(def (append-map f list)
  (let loop ((list list) (out []))
    (if (null? list) (reverse out)
        (loop (cdr list) (foldl cons out (f (car list)))))))

;;; The DOM

;; Patches the children of root to be the tree; see above.
(def (render-into! root tree)
  (js! "const svg = 'http://www.w3.org/2000/svg';
        const handler = (value) => {
          if (!Array.isArray(value)) return value;
          const [, procedure, filter] = value;
          const filters = globalThis.gerbilFilters ??= new Map();
          if (!filters.has(filter)) filters.set(filter, (0, eval)(filter));
          const test = filters.get(filter);
          return (event) => { const result = test(event); if (result !== undefined) procedure(result); };
        };
        const listen = (element, name, value) => {
          element._on ??= {};
          if (!(name in element._on))
            element.addEventListener(name, (event) => element._on[name]?.(event));
          element._on[name] = value && handler(value);
        };
        const build = (t, ns) => {
          if (typeof t === 'string') return document.createTextNode(t);
          const space = t[0] === 'svg' ? svg : ns;
          const element = space ? document.createElementNS(space, t[0]) : document.createElement(t[0]);
          patch(element, t, space);
          return element;
        };
        const same = (node, t) =>
          typeof t === 'string' ? node.nodeType === 3 : node.nodeType === 1 && node.localName === t[0];
        const patch = (element, [tag, attributes, ...children], ns) => {
          const old = element._a ?? {}, now = {};
          for (const [name, value] of attributes) {
            now[name] = value;
            if (name.startsWith('on-')) listen(element, name.slice(3), value);
            else if (old[name] === value) continue;
            else if (name === 'value') element.value = value;
            else element.setAttribute(name, value);
          }
          for (const name in old) {
            if (name in now) continue;
            if (name.startsWith('on-')) listen(element, name.slice(3), null);
            else if (name !== 'value') element.removeAttribute(name);
          }
          element._a = now;
          const [first] = children;
          if (children.length === 1 && Array.isArray(first) && first[0] === '#raw') {
            if (element._raw !== first[1]) { element.innerHTML = first[1]; element._raw = first[1]; }
          } else {
            element._raw = undefined;
            patchChildren(element, children, ns);
          }
        };
        const patchChildren = (parent, children, ns) => {
          let i = 0;
          for (const t of children) {
            const node = parent.childNodes[i++];
            if (!node) parent.append(build(t, ns));
            else if (!same(node, t)) parent.replaceChild(build(t, ns), node);
            else if (typeof t === 'string') { if (node.data !== t) node.data = t; }
            else patch(node, t, t[0] === 'svg' ? svg : ns);
          }
          while (parent.childNodes.length > i) parent.lastChild.remove();
        };
        patchChildren(@1@, @2@, null);"
       root (tree->host tree)))

(def (element-update! self)
  (let (render (hash-get renders (js-get self 'localName)))
    (when render
      (render-into! (js-get self 'shadowRoot) (render self)))))

;; A bubbling, composed event: it crosses the shadow roots.
(def (element-emit self name (detail #f))
  (js! "@1@.dispatchEvent(new CustomEvent(@2@, { detail: @3@, bubbles: true, composed: true }))"
       self name detail))

;; Listens to the event name of target, window for instance, while self is connected;
;; value is as for on-name:.
(def (element-listen! self target name value)
  (js! "const [self, target, name, value] = [@1@, @2@, @3@, @4@];
        let f = value;
        if (Array.isArray(value)) {
          const [, procedure, filter] = value, test = (0, eval)(filter);
          f = (event) => { const result = test(event); if (result !== undefined) procedure(result); };
        }
        target.addEventListener(name, f);
        (self._off ??= []).push(() => target.removeEventListener(name, f));"
       self target name (listener value)))

(def (define-element name
       render: (render #f)
       connected: (connected void)
       disconnected: (disconnected void))
  (when render (hash-put! renders name render))
  (js! "if (!customElements.get(@1@)) {
          customElements.define(@1@, class extends HTMLElement {
            constructor() {
              super();
              this.gid = globalThis.gerbilElementCount = (globalThis.gerbilElementCount ?? 0) + 1;
              this.attachShadow({ mode: 'open' });
              this.shadowRoot.adoptedStyleSheets = globalThis.gerbilDoc?.sheets ?? [];
              /* the light DOM, such as the static front page of gerbil-doc, shows until the first render */
              this.shadowRoot.append(document.createElement('slot'));
            }
            connectedCallback() { @2@(this); }
            disconnectedCallback() { for (const off of this._off?.splice(0) ?? []) off(); @3@(this); }
          });
        }"
       name
       (guarded (lambda (self) (connected self) (element-update! self)))
       (guarded disconnected)))
