;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; JavaScript from Gerbil, in compiled modules.
;;;
;;; In the js target these are JavaScript's own objects and functions: (js "…" arg ...) is
;;; an expression of JavaScript, with @1@ for the first argument and so on, and the others
;;; get, set and call the properties of objects. Values convert as at the prompt: strings,
;;; numbers and booleans are the same, lists and vectors become arrays, procedures become
;;; functions, and other objects of JavaScript are #<foreign>. A promise is waited for.
;;; A function that js-get or js-global gives stays a function of JavaScript, a #<foreign>,
;;; so that it can go back: call it with js-apply, or make an object with js-new, which also
;;; takes the name of a global, as in (js-new 'Date 0).
;;;
;;; A procedure that becomes a function returns a promise of its value. (js-sync proc) is a
;;; function that runs proc at once and returns the value itself, for event handlers, getters
;;; and comparators; proc must not wait for anything, which raises an error instead.
;;; An exception rejects the promise, or js-sync throws it: a value of JavaScript that was
;;; raised is itself, and anything else an Error with its message (see js-exception).
;;;
;;; In C the objects are hash tables with string keys, so code that only makes and reads
;;; objects works in both; js-sync returns the procedure, and the rest raises an error there.
;;;
;;; The reader reads \expr, JavaScript in infix syntax (SIX), as (six.infix ast), and this
;;; module has the macro for it: \(document.title = \title) is the same as
;;; (js "document.title = @1@" title). Inside the infix, \datum is an expression of Gerbil,
;;; and `...` is a template literal of JavaScript, with ${...} as more infix, so
;;; \(`${\n} left`). Outside parentheses the infix ends at a space, and \ reads one datum,
;;; so \a.b is the symbol a.b: write \(\x + 2) and \((\o).name).
;;;
;;; (import-js "./x.js") is a static import of JavaScript, an import declaration that
;;; gerbil-loader puts at the top of the module that it makes: (import-js x "./x.js")
;;; binds x to the namespace object, and (import-js (default: d a b) "./x.js") to the
;;; default and named exports. (js-import "./x.ss") is a dynamic one, import(), and waits
;;; for the namespace object. Both take a literal string, a path relative to the file.
(export js js! js-object js-object* js-get js-put! js-call js-apply js-new js-global
        js-sync js-key six.infix import-js js-import)


;; The name of a property: a string, from a string, a symbol or a keyword, or an integer.
(def (js-key key)
  (cond
   ((string? key) key)
   ((symbol? key) (symbol->string key))
   ((keyword? key) (keyword->string key))
   ((fixnum? key) key)
   (else (error "Bad property name" key))))

;; (js-object name: value ...): an object, with keywords as the names of its properties.
(defsyntax (js-object stx)
  (syntax-case stx ()
    ((_ . body)
     (let loop ((rest #'body) (pairs []))
       (syntax-case rest ()
         (() (with-syntax (((pair ...) (reverse pairs)))
               #'(js-object* (list pair ...))))
         ((key value . more)
          (stx-keyword? #'key)
          (with-syntax ((name (keyword->string (stx-e #'key))))
            (loop #'more (cons #'(cons name value) pairs)))))))))

;; Static and dynamic imports. gerbil-loader looks for the mark of import-js in front of
;; the source of a descriptor, /*gerbil-import-js {"from": path, "names": names}*/, adds
;; the import declaration, and replaces the function, which returns false without it, by
;; one that returns an object with the imported bindings by name ("*" for the namespace).
(begin-syntax
  ;; a string of JavaScript in double quotes, which is also one of JSON; with mark? the *
  ;; is escaped too, so that it can be in a comment
  (def (js-string-literal str (mark? #f))
    (def (hex4 n)
      (let (digits (number->string n 16))
        (string-append (make-string (- 4 (string-length digits)) #\0) digits)))
    (call-with-output-string
     (lambda (out)
       (write-char #\" out)
       (string-for-each
        (lambda (c)
          (let (n (char->integer c))
            (cond
             ((memv c '(#\" #\\)) (write-char #\\ out) (write-char c out))
             ((or (< n 32) (and mark? (eqv? c #\*)))
              (write-string (string-append "\\u" (hex4 n)) out))
             (else (write-char c out)))))
        str)
       (write-char #\" out))))

  (def (import-js-source path names)
    (string-append "/*gerbil-import-js {\"from\":" (js-string-literal path #t)
                   ",\"names\":"
                   (if (string? names)
                     (js-string-literal names #t)
                     (string-append "["
                                    (let loop ((names names) (out ""))
                                      (cond
                                       ((null? names) out)
                                       ((string=? out "") (loop (cdr names) (js-string-literal (car names) #t)))
                                       (else (loop (cdr names)
                                                   (string-append out "," (js-string-literal (car names) #t))))))
                                    "]"))
                   "}*/() => false"))

  ;; the names that a spec imports, "*" or a list, and the identifiers for them
  (def (import-js-spec stx spec)
    (def (fail) (raise-syntax-error #f "Bad import-js spec; expected an identifier or (default: id id ...)" stx spec))
    (def (items stx)
      (if (stx-pair? stx) (cons (stx-car stx) (items (stx-cdr stx))) []))
    (cond
     ((identifier? spec) (values "*" [spec]))
     ((stx-list? spec)
      (let loop ((rest (items spec)) (names []) (ids []))
        (cond
         ((null? rest)
          (if (null? ids) (fail) (values (reverse names) (reverse ids))))
         ((and (stx-keyword? (car rest)) (eq? (stx-e (car rest)) default:)
               (pair? (cdr rest)) (identifier? (cadr rest)))
          (loop (cddr rest) (cons "default" names) (cons (cadr rest) ids)))
         ((identifier? (car rest))
          (loop (cdr rest) (cons (symbol->string (stx-e (car rest))) names) (cons (car rest) ids)))
         (else (fail)))))
     (else (fail)))))

;; (import-js "./x.js"), (import-js x "./x.js"), (import-js (default: d a b) "./x.js")
(defsyntax (import-js stx)
  (def (bad)
    (raise-syntax-error #f "Bad syntax; import-js takes an optional spec and a literal string" stx))
  (syntax-case stx ()
    ((_ path)
     (if (stx-string? #'path)
       (with-syntax ((descr (box (import-js-source (stx-e #'path) []))))
         #'(import-js-value (js-descriptor descr) path))
       (bad)))
    ((_ spec path)
     (if (stx-string? #'path)
       (let-values (((names ids) (import-js-spec stx #'spec)))
         (with-syntax ((descr (box (import-js-source (stx-e #'path) names)))
                       ((id ...) ids)
                       ((name ...) (if (string? names) [names] names)))
           #'(defvalues (id ...)
               (let (imported (import-js-value (js-descriptor descr) path))
                 (values (js-get imported name) ...)))))
       (bad)))
    (_ (bad))))

;; (js-import "./x.ss"): (js "import(\"./x.ss\")"), with the path from a literal string, so
;; that a bundler sees the import() in the output and can give the module a chunk
(defsyntax (js-import stx)
  (syntax-case stx ()
    ((_ path)
     (stx-string? #'path)
     (with-syntax ((code (string-append "import(" (js-string-literal (stx-e #'path)) ")")))
       #'(js code)))
    (_ (raise-syntax-error #f "Bad syntax; js-import takes one literal string, the path of the module" stx))))

(cond-expand
  (,(compilation-target? C)
   (defsyntax (js stx)
     (syntax-case stx ()
       ((_ code arg ...) (stx-string? #'code)
        #'(error "JavaScript is only in the js target" code))))

   (defsyntax (js! stx)
     (syntax-case stx ()
       ((_ code arg ...) (stx-string? #'code)
        #'(error "JavaScript is only in the js target" code))))

   (defsyntax (six.infix stx)
     (syntax-case stx ()
       ((_ ast) #'(error "JavaScript is only in the js target" 'ast))))

   (def (js-object* pairs)
     (let (table (make-hash-table))
       (for-each (lambda (pair) (hash-put! table (js-key (car pair)) (cdr pair))) pairs)
       table))

   (def (js-get object . keys)
     (let loop ((object object) (keys keys))
       (if (null? keys) object
           (loop (hash-ref object (js-key (car keys)) (void)) (cdr keys)))))

   (def (js-put! object key value)
     (hash-put! object (js-key key) value))

   (def (js-call object method . args)
     (apply (hash-ref object (js-key method)) args))

   (def (js-apply function . args)
     (apply function args))

   (def (js-new constructor . args)
     (error "JavaScript is only in the js target" constructor))

   (def (js-global name)
     (error "JavaScript is only in the js target" name))

   ;; in C, a procedure is called synchronously anyway
   (def (js-sync proc)
     proc)

   (defsyntax (js-descriptor stx)
     (syntax-case stx ()
       ((_ descr) #''descr)))

   (def (import-js-value descr path)
     (error "JavaScript is only in the js target" path)))

  (,(compilation-target? js)
   ;; Mark the use of a descriptor in gsc's output. A quoted box in user
   ;; data has exactly the same representation, but no such use.
   (defsyntax (js-descriptor stx)
     (syntax-case stx ()
       ((_ descr)
        (if (current-expander-compiling?)
          #'(##inline-host-expression "/*host-function*/@1@" 'descr)
          #''descr))))

   ;; Evaluates a string of JavaScript, as an async function: it raises the errors of
   ;; JavaScript here and waits for promises (see gerbil/js/init.ss).
   (def js-eval-descr (js-descriptor #&"(async (code) => (1, eval)(code))"))
   (def (js-eval code)
     ((##host-function-memoized js-eval-descr) code))

   ;; The function of the source in a box, which it evaluates the first time.
   (def (js-function descr)
     (when (string? (unbox descr))
       (set-box! descr (js-eval (unbox descr))))
     (unbox descr))

   ;; the bindings of an import-js, by name, from its descriptor
   (def (import-js-value descr path)
     (or ((js-function descr))
         (error "import-js needs gerbil-loader, which adds the import to the module" path)))

   ;; (js "…@1@…" arg ...) and (js! "statements" arg ...): the code becomes a function of
   ;; the arguments, evaluated once; @n@ is the nth.
   (begin-syntax
     (def (js-source code count statements?)
       (let* ((params (let loop ((i count) (params []))
                        (if (= i 0) params (loop (- i 1) (cons (string-append "_" (number->string i)) params)))))
              (body (let loop ((i count) (code code))
                      (if (= i 0) code
                          (loop (- i 1) (string-replace-all code (string-append "@" (number->string i) "@")
                                                            (string-append "_" (number->string i)))))))
              (async (if (string-search "await" body) "async " "")))
         (string-append "(" async "("
                        (join params)
                        ") => " (if statements? (string-append "{ " body " }") (string-append "(" body ")"))
                        ")")))
     (def (join strings)
       (if (null? strings) ""
           (foldl (lambda (s acc) (string-append acc ", " s)) (car strings) (cdr strings))))
     (def (string-search pattern string)
       (let ((n (string-length string)) (k (string-length pattern)))
         (let loop ((i 0))
           (cond ((> (+ i k) n) #f)
                 ((string=? (substring string i (+ i k)) pattern) i)
                 (else (loop (+ i 1)))))))
     (def (string-replace-all string from to)
       (let loop ((rest string) (out ""))
         (let (i (string-search from rest))
           (if i
             (loop (substring rest (+ i (string-length from)) (string-length rest))
                   (string-append out (substring rest 0 i) to))
             (string-append out rest))))))

   (defsyntax (js stx)
     (syntax-case stx ()
       ((_ code arg ...) (stx-string? #'code)
        ;; one box for each place in the code, so that it is evaluated once
        (with-syntax ((descr (box (js-source (stx-e #'code) (stx-length #'(arg ...)) #f))))
          #'((js-function (js-descriptor descr)) arg ...)))))

   (defsyntax (js! stx)
     (syntax-case stx ()
       ((_ code arg ...) (stx-string? #'code)
        (with-syntax ((descr (box (js-source (stx-e #'code) (stx-length #'(arg ...)) #t))))
          #'(begin ((js-function (js-descriptor descr)) arg ...) (void))))))

   ;; SIX, as in the REPL (gerbil/js/init.ss): gambit's expander of SIX works on datums,
   ;; so the expressions of Gerbil in the ast get names, and are put back afterwards with
   ;; their lexical context. An expression of Gerbil is a datum that isn't a node of SIX,
   ;; as \datum reads, or a quasiquote, as `datum reads with the old syntax of SIX.
   (defsyntax (six.infix stx)
     (def exprs [])
     (def (gerbil-expr stx)
       (let (name (gensym))
         (set! exprs (cons (cons name stx) exprs))
         name))
     ;; stx-car and stx-cdr, not stx-e, so that the parts keep the marks of the macro
     (def (items stx)
       (if (stx-pair? stx) (cons (stx-car stx) (items (stx-cdr stx))) []))
     (def (six-head stx)
       (and (stx-pair? stx)
            (let (head (stx-e (stx-car stx)))
              (and (symbol? head)
                   (let (str (symbol->string head))
                     (and (>= (string-length str) 4)
                          (string=? (substring str 0 4) "six.")))
                   head))))
     (def (name-node stx)
       (let ((head (six-head stx))
             (parts (cdr (items stx))))
         (case head
           ((six.identifier six.literal six.regex) (syntax->datum stx))
           ;; the type and the parameters, then the body
           ((six.procedure)
            (cons head (append (map syntax->datum (list (car parts) (cadr parts)))
                               (map name-exprs (cddr parts)))))
           ;; the identifier, the type and dimensions, then the value
           ((six.define-variable)
            (cons head (append (list (name-exprs (car parts)))
                               (map syntax->datum (list (cadr parts) (caddr parts)))
                               (map name-exprs (cdddr parts)))))
           (else (cons head (map name-exprs parts))))))
     (def (name-exprs stx)
       (cond
        ((six-head stx) (name-node stx))
        ((and (stx-pair? stx) (eq? (stx-e (stx-car stx)) 'quasiquote) (stx-pair? (stx-cdr stx)))
         (gerbil-expr (stx-car (stx-cdr stx))))
        ((or (stx-pair? stx) (symbol? (stx-e stx))) (gerbil-expr stx))
        (else (syntax->datum stx))))
     (syntax-case stx ()
       ((macro ast)
        (let* ((ast (name-exprs #'ast))
               (call (_six/six-expand#six.infix-js-expand
                      (##sourcify (list 'six.infix ast) (##make-source #f #f)))))
          (if (pair? (car call))
            ;; ((##host-function-memoized 'descr) name ...)
            (with-syntax ((descr (cadr (cadar call)))
                          ((arg ...) (map (lambda (name) (cdr (assq name exprs))) (cdr call))))
              #'((js-function (js-descriptor descr)) arg ...))
            ;; it raises an error
            (datum->syntax #'macro call))))))

   (def (js-object* pairs)
     ((js-function object-descr) (map (lambda (pair) (list (js-key (car pair)) (cdr pair))) pairs)))
   (def object-descr (js-descriptor #&"(pairs) => Object.fromEntries(pairs)"))

   ;; a value of JavaScript for Gerbil, but a function stays one of JavaScript
   (def (js-get1 object key)
     (##inline-host-expression
      "((x) => typeof x === 'function' ? @host2foreign@(x) : @host2scm@(x))(@scm2host@(@1@)[@scm2host@(@2@)])"
      object key))
   (def (js-get object . keys)
     (let loop ((object object) (keys keys))
       (if (null? keys) object (loop (js-get1 object (js-key (car keys))) (cdr keys)))))

   (def (js-put! object key value)
     ((js-function put-descr) object (js-key key) value)
     (void))
   (def put-descr (js-descriptor #&"(object, key, value) => { object[key] = value; }"))

   (def (js-call object method . args)
     (apply (js-function call-descr) object (js-key method) args))
   (def call-descr (js-descriptor #&"(object, method, ...args) => object[method](...args)"))

   (def (js-apply function . args)
     (apply (js-function apply-descr) function args))
   (def apply-descr (js-descriptor #&"(f, ...args) => f(...args)"))

   (def (js-new constructor . args)
     (when (procedure? constructor)
       (error "js-new takes a function of JavaScript, from js-get or js-global, or a name"
              constructor))
     (let (constructor (if (or (string? constructor) (symbol? constructor))
                         (js-global constructor)
                         constructor))
       (apply (js-function new-descr) constructor args)))
   (def new-descr (js-descriptor #&"(constructor, ...args) => new constructor(...args)"))

   (def (js-global name)
     (##inline-host-expression
      "((x) => typeof x === 'function' ? @host2foreign@(x) : @host2scm@(x))(globalThis[@scm2host@(@1@)])"
      (js-key name)))

   ;; (js-sync proc): a function of JavaScript that runs proc at once, in a trampoline of
   ;; its own on a fresh stack, and returns its value instead of a promise. The bridge
   ;; below is compiled and evaluated once; it saves the registers of the virtual machine,
   ;; the current thread and its dynamic environment, and restores them afterwards.
   ;; proc returns straight to the bridge. Its dynamic environment has js-sync-fail as
   ;; the exception handler, which costs nothing until an exception: a catcher would
   ;; capture the continuation in every call, which made a call 10 times slower.
   ;;
   ;; Everything that waits (sleep, join, I/O, a lock, a condition variable, a promise)
   ;; starts in the runtime's thread_save2 to thread_save4, and a yield in thread_save1.
   ;; With a runtime that lets us replace them, while a synchronous call runs the first
   ;; ones raise "would block in a synchronous call" in place of the waiting operation, and
   ;; a yield returns at once; the heartbeat is off, so there is no preemption either.
   ;; Without that, a call that waits breaks the state of Gerbil.
   ;;
   ;; The bridge also makes a function of JavaScript that became a procedure go back to
   ;; JavaScript as itself, everywhere, so that a call can use a function it receives,
   ;; and it delays the scheduler that a call from JavaScript wakes during a synchronous call.

   ;; the parent of the return point of a call, for backtraces
   (def (js-sync-boundary) #f)

   ;; the thread of a call when the current one has terminated
   (def js-sync-thread (make-thread void 'js-sync))

   ;; The message of an Error for an exception: the message and the irritants of an error,
   ;; and the text of display-exception, without a backtrace, for the others.
   (def (js-exception-message e)
     (with-catch
      (lambda (_) "an exception that display-exception can't show")
      (lambda ()
        (call-with-output-string
         (lambda (port)
           (if (error-object? e)
             (begin
               (display (error-message e) port)
               (for-each (lambda (x) (write-char #\space port) (write x port))
                         (or (error-irritants e) [])))
             (parameterize ((dump-stack-trace? #f))
               (display-exception e port))))))))

   ;; What JavaScript gets for an exception, as a #<foreign>: a value of JavaScript is
   ;; itself, and anything else is an Error, with the raised object as its property scheme.
   (def (js-exception e)
     (if (##foreign? e)
       e
       (##inline-host-expression "@host2foreign@(Object.defineProperty(
  new Error(@scm2host@(@1@).trim()),
  'scheme', { value: @scm2host@(@2@), writable: true, configurable: true }))"
                                 (js-exception-message e) e)))

   ;; the exception handler of a call: it runs the after thunks of dynamic-wind down to
   ;; those of the caller, and throws the exception out of the trampoline
   (def (js-sync-fail e)
     (let ((exception (js-exception e))
           (src (##inline-host-expression "@current_processor@.@slots@[14].@slots@[24][1]"))
           (dst (##inline-host-expression "RTS.names.jsSync.dynwind")))
       (def (abort)
         (##inline-host-statement "throw @foreign2host@(@1@);" exception))
       (if (eq? src dst)
         (abort)
         (##continuation-unwind-wind src dst abort))))

   ;; A procedure that became a function of JavaScript runs in this, which returns the
   ;; exception that its call raised, in a box of JavaScript: its promise rejects with it.
   (def (js-async-call proc . args)
     (with-catch
      (lambda (e)
        (##inline-host-expression "@host2foreign@(new RTS.names.jsSync.Raised(@foreign2host@(@1@)))"
                                  (js-exception e)))
      (lambda () (apply proc args))))

   ;; thread_save2 to thread_save4 jump here instead, with their arguments
   (def (js-sync-refuse . args)
     (error "would block in a synchronous call"))

   (def js-sync-bridge
     (##inline-host-expression "(function (idle, boundary, refuse, fail, handlerParameter, asyncCall) {
  // one state per runtime, even if this module is loaded more than once
  var names = RTS.names;
  var state = names.jsSync ||
      (names.jsSync = { depth: 0, guard: false, installed: false, dynwind: null });
  // the box of an exception for a promise, see js-async-call
  var Raised = state.Raised ||
      (state.Raised = function Raised(value) { this.value = value; });
  function settable(name) {
    var descriptor = Object.getOwnPropertyDescriptor(names, name);
    return descriptor !== undefined && descriptor.set !== undefined;
  }
  if (!state.installed) {
    state.installed = true;
    state.guard = ['_thread_save1', '_thread_save2', '_thread_save3', '_thread_save4',
                   '_heartbeat_time'].every(settable);
    if (state.guard) install();
    if (settable('_os_condvar_select_resume')) deferResume();
    if (['_function2scm', '_procedure2host'].every(settable)) unwrapFunctions();
    if (settable('_async_call')) rejectWithRaised();
  }
  function refuseInSync(n) {
    var name = '_thread_save' + n, save = names[name];
    names[name] = function () {
      if (state.depth > 0) { @nargs@ = n; return refuse; }
      return save();
    };
  }
  function install() {
    var reschedule = names._thread_save1;
    names._thread_save1 = function () {
      if (state.depth > 0) { @r1@ = void 0; return @r0@; }
      return reschedule();
    };
    refuseInSync(2);
    refuseInSync(3);
    refuseInSync(4);
  }
  // JavaScript that calls a procedure during a synchronous call, as forEach does with
  // a procedure for its callback, queues the call, and that wakes the idle scheduler,
  // which would run Gerbil's threads at once, on the stack of the synchronous call.
  // The scheduler resumes when JavaScript is back in its event loop instead.
  function deferResume() {
    var resume = names._os_condvar_select_resume;
    names._os_condvar_select_resume = function () {
      if (state.depth > 0) setTimeout(names._os_condvar_select_resume, 0);
      else resume();
    };
  }
  // A function of JavaScript that became a procedure goes back to JavaScript as itself,
  // and not as a new function that calls it in a thread and returns a promise, which a
  // synchronous call can't wait for.
  function unwrapFunctions() {
    var function2scm = names._function2scm, procedure2host = names._procedure2host;
    names._function2scm = function (fn) {
      var proc = function2scm(fn);
      proc.hostFunction = fn;
      return proc;
    };
    names._procedure2host = function (proc) {
      var fn = proc.hostFunction;
      return fn !== undefined ? fn : procedure2host(proc);
    };
  }
  // A call from JavaScript that waits for the result, as a procedure that became a function
  // makes, runs the procedure in asyncCall, and its promise rejects with what JavaScript
  // gets for an exception, such as the Error of JavaScript that it raised, and not with an
  // Error of its text.
  function settle(result) {
    if (result instanceof Raised) throw result.value;
    return result;
  }
  function rejectWithRaised() {
    var asyncCallHost = names._async_call;
    names._async_call = function (needResult, thread, proc, args) {
      if (!needResult) return asyncCallHost(needResult, thread, proc, args);
      args.unshift(proc);
      return asyncCallHost(needResult, thread, asyncCall, args).then(settle);
    };
  }
  // names is large and slow, so the heartbeat is set through its accessors
  var heartbeatAccessor = Object.getOwnPropertyDescriptor(names, '_heartbeat_time');
  var getHeartbeat = state.guard ? heartbeatAccessor.get : function () { return Infinity; };
  var setHeartbeat = state.guard ? heartbeatAccessor.set : null;
  var denvCache = null, boundCache = null;
  var returned = false, value = void 0;
  function syncReturn() {
    returned = true;
    value = @r1@;
    return null; // leaves the trampoline
  }
  syncReturn.@id@ = 0;
  syncReturn.@parent@ = boundary; // null breaks ##subprocedure-info
  syncReturn.@fs@ = 2;
  syncReturn.@link@ = 2;
  return @host2foreign@(function (proc) {
    return @host2foreign@(function (a, b, c) {
      var n = arguments.length;
      var r0 = @r0@, r1 = @r1@, r2 = @r2@, r3 = @r3@, r4 = @r4@, nargs = @nargs@,
          stack = @stack@, sp = @sp@, pollcount = @pollcount@, returncount = @returncount@,
          heartbeat = getHeartbeat(),
          dynwind = state.dynwind;
      var processor = @current_processor@, current = processor.@slots@[14];
      var thread = current.@slots@[24] === false ? idle : current, slots = thread.@slots@;
      var denv = slots[24], cache1 = slots[25], cache2 = slots[26], cache3 = slots[27];
      // the dynamic environment of the call has fail as its exception handler
      var bound = boundCache;
      if (denvCache !== denv || bound[4].@cdr@ !== fail) {
        bound = denv.slice();
        bound[4] = new @Pair@(handlerParameter, fail);
        denvCache = denv; boundCache = bound;
      }
      state.depth++;
      state.dynwind = denv[1];
      returned = false;
      try {
        processor.@slots@[14] = thread;
        slots[24] = bound;
        if (heartbeat !== Infinity) setHeartbeat(Infinity);
        @pollcount@ = 0x3fffffff;
        @stack@ = [void 0, null, @underflow@];
        @sp@ = 2;
        if (n > 3) {
          var args = new Array(n);
          for (var i = 0; i < n; i++) args[i] = @host2scm@(arguments[i]);
          @call_start@(proc, args, syncReturn);
        } else {
          if (n > 0) @r1@ = @host2scm@(a);
          if (n > 1) @r2@ = @host2scm@(b);
          if (n > 2) @r3@ = @host2scm@(c);
          @nargs@ = n;
          @r0@ = syncReturn;
          @trampoline@(proc);
        }
      } finally {
        state.depth--;
        state.dynwind = dynwind;
        @r0@ = r0; @r1@ = r1; @r2@ = r2; @r3@ = r3; @r4@ = r4; @nargs@ = nargs;
        @stack@ = stack; @sp@ = sp; @pollcount@ = pollcount; @returncount@ = returncount;
        if (heartbeat !== Infinity) setHeartbeat(heartbeat);
        processor.@slots@[14] = current;
        slots[24] = denv; slots[25] = cache1; slots[26] = cache2; slots[27] = cache3;
      }
      if (!returned) throw new Error('escaped from a synchronous call');
      returned = false;
      var result = value;
      value = void 0;
      return typeof result === 'number' || typeof result === 'boolean'
        ? result : @scm2host@(result);
    });
  });
})(@1@, @2@, @3@, @4@, @5@, @6@)" js-sync-thread js-sync-boundary js-sync-refuse js-sync-fail
   ##current-exception-handler js-async-call))

   (def (js-sync proc)
     (##inline-host-expression "@foreign2host@(@1@)(@2@)" js-sync-bridge proc))))
