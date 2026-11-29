;;; -*- Gerbil -*-
;;; © vyzo
;;; buffered io related caches
(import :gerbil/runtime/util
        :std/error
        :std/interface
        :std/iter
        :std/cache
        :std/sync/spinlock)
(export #t)
(declare (not safe))

(defstruct (ExptCache Cache)
  ((expts :- :vector))
  final: #t)

(implement CacheOps ExptCache
  (size
   (lambda (self)
     (do-with-spin-lock self.lock :- :fixnum
       (let (expts self.expts)
         (for/fold (r 0) (i (in-range (vector-length expts)))
           (if (immediate? (__atomic-slot-load expts i 0))
             r
             (fx+ r 1)))))))
  (flush!
   (lambda (self)
     (do-with-spin-lock self.lock
       (let (expts self.expts)
         (for (i (in-range (vector-length expts)))
           (let (e (__atomic-slot-load expts i 0))
             (unless (immediate? e)
               (__atomic-slot-exchange! expts i #f 2)))))))))

(def __expt-cache
  (ExptCache '/system/cache/bio/expt (SpinLock) (make-vector 64 #f)))

(global-cache-register! __expt-cache)

(def (expt-cache.get (len :- :fixnum))
  => :integer
  (using (cache __expt-cache :- ExptCache)
    (let (expts cache.expts)
      (if (and (fx> len 0) (fx<= len (vector-length expts)))
        (let* ((index (fx- len 1))
               (cached (__atomic-slot-load expts index 1)))
          (if cached
            (:- cached :integer)
            (let (e (expt 2 len))
              (do-with-spin-lock cache.lock :- :integer
                (let (cur (__atomic-slot-load expts index 0))
                  (if cur
                    (:- cur :integer)
                    (begin
                      (__atomic-slot-exchange! expts index e 2)
                      e)))))))
        (expt 2 len)))))

(def BUFFER-CACHE-SHARDS     16)
(def BUFFER-CACHE-SHARD-MASK 15)

(defstruct (BufferCache Cache)
  ((caches         :- :vector)
   (max-cache-size :- :fixnum))
  final: #t)

(implement CacheOps BufferCache
  (size
   (lambda (self)
     (let (caches self.caches)
       (for/fold (r 0) (i (in-range (vector-length caches)))
         (let (shards (__atomic-slot-load caches i 1))
           (if shards
             (let (sv (:- shards :vector))
               (for/fold (r r) (s (in-range (vector-length sv)))
                 (let (oc (__atomic-slot-load sv s 1))
                   (if oc
                     (fx+ r (__cache-size (:- oc ObjectCache)))
                     r))))
             r))))))
  (flush!
   (lambda (self)
     (let (caches self.caches)
       (for (i (in-range (vector-length caches)))
         (let (shards (__atomic-slot-load caches i 1))
           (when shards
             (let (sv (:- shards :vector))
               (for (s (in-range (vector-length sv)))
                 (let (oc (__atomic-slot-load sv s 1))
                   (when oc
                     (__cache-flush! (:- oc ObjectCache)))))))))))))

(def __buffer-cache
  (BufferCache '/system/cache/bio/buffer (SpinLock)
               (make-vector 64 #f)
               DEFAULT-OBJECT-CACHE-SIZE))

(global-cache-register! __buffer-cache)

(def (buffer-cache.get (size : :fixnum))
  => :u8vector
  (cond
   ((fx> size 0)
    ;; Ceiling bucket without shifting a capacity beyond the fixnum range.
    (let (bucket (integer-length (fx- size 1)))
      (using (cache __buffer-cache :- BufferCache)
        (let (caches cache.caches)
          (cond
           ((and (fx< bucket (vector-length caches))
                 (__atomic-slot-load caches bucket 1))
            => (lambda ((shards :- :vector))
                 => :u8vector
                 (let* ((start (fxand (##current-processor-id) BUFFER-CACHE-SHARD-MASK))
                        (local (__atomic-slot-load shards start 1))
                        (hit (if local
                               (object-cache-try-get (:- local ObjectCache))
                               absent-obj)))
                   (if (not (eq? hit absent-obj))
                     (:- hit :u8vector)
                     ;; Local shard missed or empty: steal from sibling shards before
                     ;; allocating to preserve reuse across green-thread migrations.
                     (let loop ((off 1))
                       => :u8vector
                       (if (fx< off BUFFER-CACHE-SHARDS)
                         (let* ((idx (fxand (fx+ start off) BUFFER-CACHE-SHARD-MASK))
                                (oc (__atomic-slot-load shards idx 1)))
                           (if oc
                             (let (sh (object-cache-try-get (:- oc ObjectCache)))
                               (if (eq? sh absent-obj)
                                 (loop (fx+ off 1))
                                 (:- sh :u8vector)))
                             (loop (fx+ off 1))))
                         (make-u8vector (if (fx< bucket 60) (fxshift 1 bucket) size))))))))
           (else
            (make-u8vector size)))))))
   ((fxzero? size)
    #u8())
   (else
    (raise-bad-argument buffer-cache.get "nonnegative fixnum" size))))

(def (buffer-cache.put! (buf : :u8vector))
  => :void
  (let (size (u8vector-length buf))
    (unless (fxzero? size)
      ;; Only cache buffers that can hold the bucket's full capacity.
      (let* ((bucket (fx- (integer-length size) 1))
             (bucket-size (fxshift 1 bucket)))
        (using (cache __buffer-cache :- BufferCache)
          (let (caches cache.caches)
            (when (fx< bucket (vector-length caches))
              (let* ((shards
                      (:- (or (__atomic-slot-load caches bucket 1)
                              (do-with-spin-lock cache.lock
                                (or (__atomic-slot-load caches bucket 0)
                                    (let (sv (make-vector BUFFER-CACHE-SHARDS #f))
                                      (__atomic-slot-exchange! caches bucket sv 2)
                                      sv))))
                          :vector))
                     (shard (fxand (##current-processor-id) BUFFER-CACHE-SHARD-MASK))
                     (ocache
                      (or (__atomic-slot-load shards shard 1)
                          (do-with-spin-lock cache.lock
                            (or (__atomic-slot-load shards shard 0)
                                (let (oc
                                      (ObjectCache (make-symbol "system/cache/bio/buffer/" bucket-size)
                                                   (SpinLock)
                                                   []
                                                   0
                                                   (fxmax 16 (fxquotient cache.max-cache-size 4))
                                                   (lambda () (make-u8vector bucket-size))
                                                   (lambda ((buf :- :u8vector))
                                                     (when (fx> (u8vector-length buf) bucket-size)
                                                       (u8vector-shrink! buf bucket-size)))))
                                  (__atomic-slot-exchange! shards shard oc 2)
                                  oc))))))
                (object-cache-put! (:- ocache ObjectCache) buf)))))))))

(def very-small-buffer-size 256)
(def small-buffer-size      1024)
(def default-buffer-size    32768)

(def (get-u8vector-buffer buffer-or-size)
  => :u8vector
  (cond
   ((fixnum? buffer-or-size)
    (buffer-cache.get buffer-or-size))
   ((u8vector? buffer-or-size)
    buffer-or-size)
   (else
    (raise-bad-argument make-u8vector-buffer "fixnum or u8vector" buffer-or-size))))
