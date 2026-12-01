;;; -*- Gerbil -*-
;;; © vyzo
;;; cache management
(import :std/interface
        :std/iter
        :std/sync/spinlock)
(export #t)

(defstruct Cache
  ((name :- :symbol)
   (lock :- SpinLock)))

(interface CacheOps
  (size)  => :fixnum
  (flush!) => :void
  ;; TODO mem-usage
  )

(defcall-interface-method CacheOps flush!
  (__cache-flush! cache))

(defcall-interface-method CacheOps size
  (__cache-size cache)
  :- :fixnum)

;; The global cache -- it is a registry of all (standard) caches in the process
(defstruct (GlobalCache Cache)
  ((caches   :- :list))
  final: #t)

(def __global-cache
  (GlobalCache '/sys/cache (SpinLock) []))

(def (global-cache-size)
  => :fixnum
  ;; Snapshot the immutable registry list under global.lock, then iterate
  ;; without holding the outer spinlock across child cache locks / dispatch.
  (let ((caches
         (using (global __global-cache : GlobalCache)
           (do-with-spin-lock global.lock :- :list
             global.caches))))
    (for/fold (r 0) (cache caches)
      (fx+ r (__cache-size cache)))))

(def (global-cache-flush!)
  => :void
  (let ((caches
         (using (global __global-cache : GlobalCache)
           (do-with-spin-lock global.lock :- :list
             global.caches))))
    (for (cache caches)
      (__cache-flush! cache))))

(def (global-cache-register! (cache : Cache))
  => :void
  (let ((cell (cons cache [])))
    (using (global __global-cache : GlobalCache)
      (do-with-spin-lock global.lock
        (##set-cdr! cell global.caches)
        (set! global.caches cell)))))

;; object caches
(def DEFAULT-OBJECT-CACHE-SIZE 128)

(defstruct (ObjectCache Cache)
  ((objects  :- :list)
   (size     :- :fixnum)
   (max-size :- :fixnum)
   (new      :- :procedure)
   (reset!   :- :procedure))
  final: #t)

(def (object-cache-flush! (cache : ObjectCache))
  => :void
  (let ((lk cache.lock))
    (declare (not interrupts-enabled))
    (spin-lock! lk)
    (set! cache.objects [])
    (set! cache.size 0)
    (spin-unlock! lk)))

(implement CacheOps ObjectCache
  (size   &ObjectCache-size)
  (flush! __object-cache-flush!))

(def (object-cache-try-get (cache : ObjectCache))
  (if (null? cache.objects)
    absent-obj
    (let ((lk cache.lock))
      (declare (not interrupts-enabled))
      (spin-lock! lk)
      (let (objs cache.objects)
        (if (null? objs)
          (begin
            (spin-unlock! lk)
            absent-obj)
          (let (obj (##car objs))
            (set! cache.objects (##cdr objs))
            (set! cache.size    (##fx- cache.size 1))
            (spin-unlock! lk)
            obj))))))

(def (object-cache-get (cache : ObjectCache))
  (let (cached (object-cache-try-get cache))
    (if (eq? cached absent-obj)
      (cache.new)
      cached)))

(def (object-cache-put! (cache : ObjectCache) o)
  => :void
  (when (fx< cache.size cache.max-size)
    (cache.reset! o)
    (let ((cell (cons o []))
          (lk cache.lock))
      (declare (not interrupts-enabled))
      (spin-lock! lk)
      (when (##fx< cache.size cache.max-size)
        (##set-cdr! cell cache.objects)
        (set! cache.objects cell)
        (set! cache.size    (##fx+ cache.size 1)))
      (spin-unlock! lk))))

(defsyntax-case defobject-cache ()
  ((_ cache name klass new reset! max-size)
   (and (identifier? #'cache)
        (syntax-local-runtime-type-info? #'klass))
   (with-identifiers
       ((get    #'cache #'cache ".get")
        (put!   #'cache #'cache ".put!")
        (flush! #'cache #'cache ".flush!")
        (size   #'cache #'cache ".size"))
     #'(begin
         (def cache
           (ObjectCache 'name (SpinLock) [] 0
                        (: max-size :fixnum)
                        (: new      :procedure)
                        (: reset!   :procedure)))
         (def (get)
           => klass
           (: (object-cache-get cache) klass))
         (def (put! (o : klass))
           => :void
           (object-cache-put! cache o))
         (def (flush!)
           => :void
           (object-cache-flush! cache))
         (def (size)
           => :fixnum
           (using (cache :- ObjectCache)
             cache.size))
         (global-cache-register! cache))))
  ((_ name klass new reset!)
   #'(defobject-cache name klass new reset! DEFAULT-OBJECT-CACHE-SIZE)))
