;;; -*- Gerbil -*-
;;; © vyzo
;;; buffered channels (128B-padded lock-free Vyukov MPMC fast path + growable ring)
(import :std/error
        :std/interface
        :std/time/timeout
        :std/iter/interface
        :gerbil/runtime/util
        ./mutex-guard)
(export Channel Channel?
        (rename: make-Channel make-channel)
        channel-put channel-try-put channel-sync
        channel-get channel-try-get
        channel-close channel-closed?)

(def (%next-pow2 (n :- :fixnum))
  => :fixnum
  (let loop ((p 16))
    (if (fx>= p n) p (loop (fxarithmetic-shift-left p 1)))))

(defstruct Channel ((buf             :- :vector)
                    (head            :- :fixnum)
                    (tail            :- :fixnum)
                    (count           :- :fixnum)
                    (cap             :- :fixnum)
                    (mask            :- :fixnum)
                    (mx              :- :mutex)
                    (rcv             :- :condvar)
                    (wcv             :- :condvar)
                    (readers-waiting :- :fixnum)
                    (writers-waiting :- :fixnum)
                    (limit           :? :fixnum)
                    (eof             :- :boolean)
                    lf-pack)
  constructor: :init!
  final: #t)

(def (%make-vyukov-pack (cap :- :fixnum))
  ;; 64-word (512B) 128B-isolated control vector:
  ;;   meta[0]  = head          (consumer cursor, cache line 0)
  ;;   meta[16] = tail_word     ((tail << 2) | flags: bit 0=CLOSED, bit 1=PROMOTED, line 1)
  ;;   meta[32] = rx-waiters    (Dekker SeqCst blocked/parking readers, cache line 2)
  ;;   meta[48] = tx-waiters    (Dekker SeqCst blocked/parking writers, cache line 3)
  ;;   meta[56] = promoted-flag (read-mostly 0/1 so fast-path readers avoid line 1)
  (let* ((meta (make-vector 64 0))
         (mask (if (fx= (fxand cap (fx- cap 1)) 0) (fx- cap 1) -1))
         (lbuf (make-vector cap #f))
         (seq (make-vector cap 0)))
    (let init ((i 0))
      (when (fx< i cap)
        (##vector-set! seq i (fxarithmetic-shift-left i 1))
        (init (fx+ i 1))))
    (vector cap mask lbuf seq meta)))

(def (%make-useg)
  ;; Write-once 128-slot segment for unbounded lock-free channels:
  ;;   buf       : 128-slot payload vector (cleared on pop for prompt GC)
  ;;   seq       : 128-slot commit flags (0=unwritten, 1=committed via SeqCst store)
  ;;   smeta[0]  : head (consumer CAS cursor 0..128, cache line 0)
  ;;   smeta[16] : tail_word ((tail << 2) | flags: bit 0=CLOSED, bit 1=PROMOTED, line 1)
  ;;   smeta[32] : next (#f, next segment vector, or %ch-useg-sealed, cache line 2)
  (let ((smeta (make-vector 48 0)))
    (##vector-set! smeta 32 #f)
    (vector (make-vector 128 #f)
            (make-vector 128 0)
            smeta)))

(def (%make-unbounded-pack)
  ;; 2-element pack #[cells meta] (distinguished from 5-element bounded Vyukov pack):
  ;;   cells[0]  = head_seg (cache line 0)
  ;;   cells[16] = tail_seg (cache line 1)
  ;;   meta[0]   = global flags (bit 0=CLOSED, bit 1=PROMOTED; read-mostly S-state)
  ;;   meta[32]  = rx-waiters (Dekker SeqCst blocked/parking readers, cache line 2)
  (let ((seg (%make-useg))
        (cells (make-vector 32 #f))
        (meta (make-vector 64 0)))
    (##vector-set! cells 0 seg)
    (##vector-set! cells 16 seg)
    (vector cells meta)))

(defmethod {:init! Channel}
  (lambda (self (limit :? :fixnum := #f))
    (let* ((compiled? (not (##interp-procedure? %ch-grow!)))
           (use-lf-bounded?
            (cond-expand
             (gerbil-smp (and compiled? limit (fx>= limit 1) (fx<= limit 4096)))
             (else #f)))
           (use-lf-unbounded?
            (cond-expand
             (gerbil-smp (and compiled? (not limit)))
             (else #f)))
           (init-cap (if (and (not use-lf-bounded?) (not use-lf-unbounded?) limit (fx> limit 0))
                       (%next-pow2 (if (fx> limit 1024) 1024 limit))
                       16)))
      (set! self.buf (make-vector init-cap #f))
      (set! self.head 0)
      (set! self.tail 0)
      (set! self.count 0)
      (set! self.cap init-cap)
      (set! self.mask (fx- init-cap 1))
      (set! self.mx (make-mutex 'channel))
      (set! self.rcv (make-condition-variable 'channel-read))
      (set! self.wcv (make-condition-variable 'channel-write))
      (set! self.readers-waiting 0)
      (set! self.writers-waiting 0)
      (set! self.limit limit)
      (set! self.eof #f)
      (set! self.lf-pack
        (cond
         (use-lf-bounded? (%make-vyukov-pack limit))
         (use-lf-unbounded? (%make-unbounded-pack))
         (else #f))))))

;; Declared (not interrupts-enabled) because it is invoked while holding anonymous ch.mx.
(def (%ch-grow! (ch :- Channel))
  (declare (not interrupts-enabled))
  (let* ((old-cap ch.cap)
         (new-cap (##fxarithmetic-shift-left old-cap 1))
         (old-buf ch.buf)
         (new-buf (##make-vector new-cap #f))
         (h ch.head)
         (cnt ch.count)
         (old-mask ch.mask))
    (let copy ((i 0))
      (when (##fx< i cnt)
        (##vector-set! new-buf i (##vector-ref old-buf (##fxand (##fx+ h i) old-mask)))
        (copy (##fx+ i 1))))
    (set! ch.buf new-buf)
    (set! ch.head 0)
    (set! ch.tail cnt)
    (set! ch.cap new-cap)
    (set! ch.mask (##fx- new-cap 1))))

(definline (%ch-push! (ch :- Channel) val)
  (when (fx= ch.count ch.cap)
    (%ch-grow! ch))
  (let ((t ch.tail))
    (##vector-set! ch.buf t val)
    (set! ch.tail (fxand (fx+ t 1) ch.mask))
    (set! ch.count (fx+ ch.count 1))))

(definline (%ch-pop! (ch :- Channel))
  (let* ((h ch.head)
         (buf ch.buf)
         (val (##vector-ref buf h)))
    (##vector-set! buf h #f)
    (set! ch.head (fxand (fx+ h 1) ch.mask))
    (set! ch.count (fx- ch.count 1))
    val))

(definline (%ch-peek (ch :- Channel))
  (##vector-ref ch.buf ch.head))

(def %ch-empty-sentinel       '#(ch-empty))
(def %ch-timedout-sentinel    '#(ch-timedout))
(def %ch-woke-sentinel        '#(ch-woke))
(def %ch-retry-sentinel       '#(ch-retry))
(def %ch-promoted-sentinel    '#(ch-promoted))
(def %ch-useg-sealed          '#(ch-useg-sealed))
(def %ch-useg-full-sentinel   '#(ch-useg-full))
(def %ch-useg-closed-sentinel '#(ch-useg-closed))

(cond-expand
 (gerbil-smp
  (extern namespace: #f
    macro-mutex-unlock!
    ##mutex-signal-and-condvar-wait!
    ##condvar-signal-no-reschedule!)

  ;; Lock-free 128B-padded Vyukov bounded MPMC push (64-try CAS loop).
  ;; tail_word = (tail << 2) | flags (bit 0 = CLOSED, bit 1 = PROMOTED).
  ;; Returns fixnum: 0=pushed, 1=full, 2=retry, 3=closed, 4=promoted.
  (def (%ch-vyukov-try-push! (pack :- :vector) val)
    (declare (not interrupts-enabled))
    (##c-code
     "___WORD *___p = ___BODY_AS(___ARG1, ___tVECTOR);
      ___WORD ___cap  = ___INT(___p[0]);
      ___WORD ___mask = ___INT(___p[1]);
      ___SCMOBJ ___buf = ___p[2];
      ___WORD *___buf_p = ___BODY_AS(___buf, ___tVECTOR);
      ___VOLATILE ___WORD *___seq_p  = ___CAST(___VOLATILE ___WORD*, ___BODY_AS(___p[3], ___tVECTOR));
      ___WORD *___meta = ___BODY_AS(___p[4], ___tVECTOR);
      ___VOLATILE ___WORD *___head_p = ___CAST(___VOLATILE ___WORD*, ___meta + 0);
      ___VOLATILE ___WORD *___tail_p = ___CAST(___VOLATILE ___WORD*, ___meta + 16);
      ___WORD ___res = 2;
      int ___tries;
      for (___tries = 0; ___tries < 64; ___tries++) {
        ___WORD ___tw = ___INT(___atomic_word_load(___tail_p, 0));
        if ((___tw & 3) != 0) {
          ___res = ((___tw & 2) != 0) ? 4 : 3;
          break;
        }
        ___WORD ___pos = ___tw >> 2;
        ___WORD ___idx = (___mask >= 0) ? (___pos & ___mask) : (___pos % ___cap);
        ___WORD ___s   = ___INT(___atomic_word_load(___seq_p + ___idx, 1));
        ___WORD ___exp = ___pos << 1;
        ___WORD ___dif = ___s - ___exp;
        if (___dif == 0) {
          if (___atomic_word_cas(___tail_p, ___FIX(___tw), ___FIX(___tw + 4), 0) == ___FIX(___tw)) {
            ___WORD *___slot = ___buf_p + ___idx;
            ___GC_WRITE_BARRIER(___ps, ___buf, ___slot, ___ARG2);
            ___WORD_STORE_RELAXED(___slot, ___ARG2);
            ___atomic_word_store(___seq_p + ___idx, ___FIX(___exp + 1), 4);
            ___res = 0;
            break;
          }
          ___CPU_RELAX();
        } else if (___dif < 0) {
          ___WORD ___tw2 = ___INT(___atomic_word_load(___tail_p, 1));
          if ((___tw2 & 3) != 0) {
            ___res = ((___tw2 & 2) != 0) ? 4 : 3;
            break;
          }
          /* Only report FULL when ring truly has no in-flight consumer pop at slot (pos - cap). */
          ___WORD ___h = ___INT(___atomic_word_load(___head_p, 1));
          if (___pos - ___h >= ___cap) {
            ___res = 1;
            break;
          }
          ___CPU_RELAX();
        } else {
          ___CPU_RELAX();
        }
      }
      ___RESULT = ___FIX(___res);"
     pack val))

  ;; Lock-free 128B-padded Vyukov bounded MPMC pop (64-try CAS loop).
  ;; Fast-path reads only meta[56] (read-mostly S-state) and meta[0] (head),
  ;; never touching writer's meta[16] unless the ring appears empty.
  ;; Returns item directly, or empty-tag / retry-tag / #!eof / promoted-tag.
  (def (%ch-vyukov-try-pop! (pack :- :vector) empty-tag retry-tag eof-tag promoted-tag)
    (declare (not interrupts-enabled))
    (##c-code
     "___WORD *___p = ___BODY_AS(___ARG1, ___tVECTOR);
      ___WORD *___meta = ___BODY_AS(___p[4], ___tVECTOR);
      ___VOLATILE ___WORD *___prom_p = ___CAST(___VOLATILE ___WORD*, ___meta + 56);
      if (___INT(___atomic_word_load(___prom_p, 1)) != 0) {
        ___RESULT = ___ARG5;
      } else {
        ___WORD ___cap  = ___INT(___p[0]);
        ___WORD ___mask = ___INT(___p[1]);
        ___SCMOBJ ___buf = ___p[2];
        ___WORD *___buf_p = ___BODY_AS(___buf, ___tVECTOR);
        ___VOLATILE ___WORD *___seq_p  = ___CAST(___VOLATILE ___WORD*, ___BODY_AS(___p[3], ___tVECTOR));
        ___VOLATILE ___WORD *___head_p = ___CAST(___VOLATILE ___WORD*, ___meta + 0);
        ___VOLATILE ___WORD *___tail_p = ___CAST(___VOLATILE ___WORD*, ___meta + 16);
        ___SCMOBJ ___res = ___ARG3;
        int ___tries;
        for (___tries = 0; ___tries < 64; ___tries++) {
          ___WORD ___pos = ___INT(___atomic_word_load(___head_p, 0));
          ___WORD ___idx = (___mask >= 0) ? (___pos & ___mask) : (___pos % ___cap);
          ___WORD ___s   = ___INT(___atomic_word_load(___seq_p + ___idx, 1));
          ___WORD ___exp = (___pos << 1) + 1;
          ___WORD ___dif = ___s - ___exp;
          if (___dif == 0) {
            if (___atomic_word_cas(___head_p, ___FIX(___pos), ___FIX(___pos + 1), 0) == ___FIX(___pos)) {
              ___WORD *___slot = ___buf_p + ___idx;
              ___SCMOBJ ___item = ___WORD_LOAD_RELAXED(___slot);
              ___GC_WRITE_BARRIER(___ps, ___buf, ___slot, ___FAL);
              ___WORD_STORE_RELAXED(___slot, ___FAL);
              ___atomic_word_store(___seq_p + ___idx, ___FIX((___pos + ___cap) << 1), 4);
              ___res = ___item;
              break;
            }
            ___CPU_RELAX();
          } else if (___dif < 0) {
            ___WORD ___tw = ___INT(___atomic_word_load(___tail_p, 1));
            if ((___tw & 2) != 0) {
              ___res = ___ARG5;
              break;
            }
            /* Only report EMPTY/EOF when no producer has claimed slot pos (pos >= tail). */
            ___WORD ___tail = ___tw >> 2;
            if (___pos >= ___tail) {
              ___res = ((___tw & 1) != 0) ? ___ARG4 : ___ARG2;
              break;
            }
            ___CPU_RELAX();
          } else {
            ___CPU_RELAX();
          }
        }
        ___RESULT = ___res;
      }"
     pack empty-tag retry-tag eof-tag promoted-tag))

  ;; Promotion drain helper: pops next committed item strictly below final-tail
  ;; using head CAS so concurrent fast-path readers cannot duplicate elements.
  (def (%ch-vyukov-drain-one! (pack :- :vector) (final-tail :- :fixnum) empty-tag retry-tag)
    (declare (not interrupts-enabled))
    (##c-code
     "___WORD *___p = ___BODY_AS(___ARG1, ___tVECTOR);
      ___WORD ___cap  = ___INT(___p[0]);
      ___WORD ___mask = ___INT(___p[1]);
      ___SCMOBJ ___buf = ___p[2];
      ___WORD *___buf_p = ___BODY_AS(___buf, ___tVECTOR);
      ___VOLATILE ___WORD *___seq_p  = ___CAST(___VOLATILE ___WORD*, ___BODY_AS(___p[3], ___tVECTOR));
      ___WORD *___meta = ___BODY_AS(___p[4], ___tVECTOR);
      ___VOLATILE ___WORD *___head_p = ___CAST(___VOLATILE ___WORD*, ___meta + 0);
      ___WORD ___ftail = ___INT(___ARG2);
      ___SCMOBJ ___res = ___ARG4;
      int ___tries;
      for (___tries = 0; ___tries < 64; ___tries++) {
        ___WORD ___pos = ___INT(___atomic_word_load(___head_p, 0));
        if (___pos >= ___ftail) {
          ___res = ___ARG3;
          break;
        }
        ___WORD ___idx = (___mask >= 0) ? (___pos & ___mask) : (___pos % ___cap);
        ___WORD ___s   = ___INT(___atomic_word_load(___seq_p + ___idx, 1));
        ___WORD ___exp = (___pos << 1) + 1;
        ___WORD ___dif = ___s - ___exp;
        if (___dif == 0) {
          if (___atomic_word_cas(___head_p, ___FIX(___pos), ___FIX(___pos + 1), 0) == ___FIX(___pos)) {
            ___WORD *___slot = ___buf_p + ___idx;
            ___SCMOBJ ___item = ___WORD_LOAD_RELAXED(___slot);
            ___GC_WRITE_BARRIER(___ps, ___buf, ___slot, ___FAL);
            ___WORD_STORE_RELAXED(___slot, ___FAL);
            ___atomic_word_store(___seq_p + ___idx, ___FIX((___pos + ___cap) << 1), 4);
            ___res = ___item;
            break;
          }
          ___CPU_RELAX();
        } else {
          ___CPU_RELAX();
        }
      }
      ___RESULT = ___res;"
     pack final-tail empty-tag retry-tag))

  ;; Unbounded 128B-padded segmented MPMC segment push (64-try CAS loop).
  ;; smeta[16] = (tail << 2) | flags (bit 0=CLOSED, bit 1=PROMOTED).
  ;; Returns fixnum: 0=pushed, 1=seg-full, 2=retry, 3=closed, 4=promoted.
  (def (%ch-useg-try-push! (seg :- :vector) val)
    (declare (not interrupts-enabled))
    (##c-code
     "___WORD *___sp = ___BODY_AS(___ARG1, ___tVECTOR);
      ___SCMOBJ ___buf = ___sp[0];
      ___WORD *___buf_p = ___BODY_AS(___buf, ___tVECTOR);
      ___VOLATILE ___WORD *___seq_p = ___CAST(___VOLATILE ___WORD*, ___BODY_AS(___sp[1], ___tVECTOR));
      ___WORD *___smeta = ___BODY_AS(___sp[2], ___tVECTOR);
      ___VOLATILE ___WORD *___tail_p = ___CAST(___VOLATILE ___WORD*, ___smeta + 16);
      ___WORD ___res = 2;
      int ___tries;
      for (___tries = 0; ___tries < 64; ___tries++) {
        ___WORD ___tw = ___INT(___atomic_word_load(___tail_p, 0));
        if ((___tw & 3) != 0) {
          ___res = ((___tw & 2) != 0) ? 4 : 3;
          break;
        }
        ___WORD ___pos = ___tw >> 2;
        if (___pos >= 128) {
          ___res = 1;
          break;
        }
        if (___atomic_word_cas(___tail_p, ___FIX(___tw), ___FIX(___tw + 4), 0) == ___FIX(___tw)) {
          ___WORD *___slot = ___buf_p + ___pos;
          ___GC_WRITE_BARRIER(___ps, ___buf, ___slot, ___ARG2);
          ___WORD_STORE_RELAXED(___slot, ___ARG2);
          ___atomic_word_store(___seq_p + ___pos, ___FIX(1), 4);
          ___res = 0;
          break;
        }
        ___CPU_RELAX();
      }
      ___RESULT = ___FIX(___res);"
     seg val))

(def %ch-useg-pop-tags
  (vector %ch-empty-sentinel
          %ch-useg-full-sentinel
          %ch-useg-closed-sentinel
          %ch-retry-sentinel
          %ch-promoted-sentinel))

  ;; Unbounded 128B-padded segmented MPMC segment pop (64-try CAS loop).
  ;; Fast-path reads only meta[0] (read-mostly S-state) and smeta[0] (head).
  ;; tags = #[empty full closed retry promoted].
  (def (%ch-useg-try-pop! (seg :- :vector) (meta :- :vector) (tags :- :vector))
    (declare (not interrupts-enabled))
    (##c-code
     "___WORD *___tags = ___BODY_AS(___ARG3, ___tVECTOR);
      ___WORD *___meta = ___BODY_AS(___ARG2, ___tVECTOR);
      ___VOLATILE ___WORD *___fl_p = ___CAST(___VOLATILE ___WORD*, ___meta + 0);
      if ((___INT(___atomic_word_load(___fl_p, 1)) & 2) != 0) {
        ___RESULT = ___tags[4];
      } else {
        ___WORD *___sp = ___BODY_AS(___ARG1, ___tVECTOR);
        ___SCMOBJ ___buf = ___sp[0];
        ___WORD *___buf_p = ___BODY_AS(___buf, ___tVECTOR);
        ___VOLATILE ___WORD *___seq_p = ___CAST(___VOLATILE ___WORD*, ___BODY_AS(___sp[1], ___tVECTOR));
        ___WORD *___smeta = ___BODY_AS(___sp[2], ___tVECTOR);
        ___VOLATILE ___WORD *___head_p = ___CAST(___VOLATILE ___WORD*, ___smeta + 0);
        ___VOLATILE ___WORD *___tail_p = ___CAST(___VOLATILE ___WORD*, ___smeta + 16);
        ___SCMOBJ ___res = ___tags[3];
        int ___tries;
        for (___tries = 0; ___tries < 64; ___tries++) {
          ___WORD ___h = ___INT(___atomic_word_load(___head_p, 0));
          if (___h >= 128) {
            ___res = ___tags[1];
            break;
          }
          ___WORD ___s = ___INT(___atomic_word_load(___seq_p + ___h, 1));
          if (___s != 0) {
            if (___atomic_word_cas(___head_p, ___FIX(___h), ___FIX(___h + 1), 0) == ___FIX(___h)) {
              ___WORD *___slot = ___buf_p + ___h;
              ___SCMOBJ ___item = ___WORD_LOAD_RELAXED(___slot);
              ___GC_WRITE_BARRIER(___ps, ___buf, ___slot, ___FAL);
              ___WORD_STORE_RELAXED(___slot, ___FAL);
              ___res = ___item;
              break;
            }
            ___CPU_RELAX();
          } else {
            ___WORD ___tw = ___INT(___atomic_word_load(___tail_p, 1));
            if ((___tw & 2) != 0) {
              ___res = ___tags[4];
              break;
            }
            ___WORD ___tail = ___tw >> 2;
            if (___h >= ___tail) {
              ___res = ((___tw & 1) != 0) ? ___tags[2] : ___tags[0];
              break;
            }
            ___CPU_RELAX();
          }
        }
        ___RESULT = ___res;
      }"
     seg meta tags))

  ;; Unbounded segment promotion drain helper: pops committed slots < final-tail via head CAS.
  (def (%ch-useg-drain-one! (seg :- :vector) (final-tail :- :fixnum) empty-tag retry-tag)
    (declare (not interrupts-enabled))
    (##c-code
     "___WORD *___sp = ___BODY_AS(___ARG1, ___tVECTOR);
      ___SCMOBJ ___buf = ___sp[0];
      ___WORD *___buf_p = ___BODY_AS(___buf, ___tVECTOR);
      ___VOLATILE ___WORD *___seq_p = ___CAST(___VOLATILE ___WORD*, ___BODY_AS(___sp[1], ___tVECTOR));
      ___WORD *___smeta = ___BODY_AS(___sp[2], ___tVECTOR);
      ___VOLATILE ___WORD *___head_p = ___CAST(___VOLATILE ___WORD*, ___smeta + 0);
      ___WORD ___ftail = ___INT(___ARG2);
      ___SCMOBJ ___res = ___ARG4;
      int ___tries;
      for (___tries = 0; ___tries < 64; ___tries++) {
        ___WORD ___h = ___INT(___atomic_word_load(___head_p, 0));
        if (___h >= ___ftail) {
          ___res = ___ARG3;
          break;
        }
        ___WORD ___s = ___INT(___atomic_word_load(___seq_p + ___h, 1));
        if (___s != 0) {
          if (___atomic_word_cas(___head_p, ___FIX(___h), ___FIX(___h + 1), 0) == ___FIX(___h)) {
            ___WORD *___slot = ___buf_p + ___h;
            ___SCMOBJ ___item = ___WORD_LOAD_RELAXED(___slot);
            ___GC_WRITE_BARRIER(___ps, ___buf, ___slot, ___FAL);
            ___WORD_STORE_RELAXED(___slot, ___FAL);
            ___res = ___item;
            break;
          }
          ___CPU_RELAX();
        } else {
          ___CPU_RELAX();
        }
      }
      ___RESULT = ___res;"
     seg final-tail empty-tag retry-tag))

  ;; Unbounded segmented lock-free push across 128-slot linked segments.
  ;; Returns fixnum: 0=pushed, 3=closed, 4=promoted.
  (def (%ch-u-try-push! (pack :- :vector) val)
    (let ((cells (##vector-ref pack 0))
          (meta (##vector-ref pack 1)))
      (let loop ()
        (let* ((seg (__atomic-slot-load cells 16 1))
               (st (:- (%ch-useg-try-push! seg val) :fixnum)))
          (cond
           ((##fx= st 0) 0)
           ((##fx= st 3) 3)
           ((##fx= st 4) 4)
           ((##fx= st 2)
            (__cpu-relax!)
            (loop))
           (else
            ;; Current tail segment full (128 slots): link or advance unless sealed!
            (let* ((smeta (##vector-ref seg 2))
                   (nxt (__atomic-slot-load smeta 32 1)))
              (cond
               ((##eq? nxt %ch-useg-sealed)
                (let ((fl (:- (__atomic-fx-load meta 0 1) :fixnum)))
                  (if (##not (##fx= (##fxand fl 2) 0)) 4 3)))
               (nxt
                (__atomic-slot-cas! cells 16 seg nxt 2)
                (loop))
               (else
                (let ((fl (:- (__atomic-fx-load meta 0 1) :fixnum)))
                  (cond
                   ((##not (##fx= (##fxand fl 2) 0)) 4)
                   ((##not (##fx= (##fxand fl 1) 0)) 3)
                   (else
                    (let* ((fresh (%make-useg))
                           (prev (__atomic-slot-cas! smeta 32 #f fresh 3)))
                      (cond
                       ((##not prev)
                        (__atomic-slot-cas! cells 16 seg fresh 2)
                        (loop))
                       ((##eq? prev %ch-useg-sealed)
                        (let ((fl2 (:- (__atomic-fx-load meta 0 1) :fixnum)))
                          (if (##not (##fx= (##fxand fl2 2) 0)) 4 3)))
                       (else
                        (__atomic-slot-cas! cells 16 seg prev 2)
                        (loop))))))))))))))))

  ;; Non-interruptible, strictly non-spinning unbounded segment pop for callers holding
  ;; anonymous ch.mx. Never spins waiting on another thread's %make-useg! allocation or
  ;; slot commit (which would block Gambit's stop-the-world GC safepoint if that producer
  ;; hits heap-limit); instead returns %ch-retry-sentinel immediately so the caller
  ;; releases ch.mx and retries at an interruptible GC safepoint.
  ;; Sentinel values are read via local bindings from %ch-useg-pop-tags so Gambit block
  ;; constant-propagation cannot substitute an outer `interrupts-enabled` constant env.
  (def (%ch-u-try-pop-ni! (pack :- :vector))
    (declare (not interrupts-enabled))
    (let* ((cells (##vector-ref pack 0))
           (meta (##vector-ref pack 1))
           (tags %ch-useg-pop-tags)
           (empty (##vector-ref tags 0))
           (retry (##vector-ref tags 3))
           (promoted (##vector-ref tags 4)))
      (let loop ()
        (let* ((seg (__atomic-slot-load cells 0 1))
               (r (%ch-useg-try-pop! seg meta tags)))
          (cond
           ((##eq? r %ch-useg-full-sentinel)
            (let* ((smeta (##vector-ref seg 2))
                   (nxt (__atomic-slot-load smeta 32 1)))
              (cond
               ((##eq? nxt %ch-useg-sealed)
                (let ((fl (:- (__atomic-fx-load meta 0 1) :fixnum)))
                  (if (##not (##fx= (##fxand fl 2) 0))
                    promoted
                    #!eof)))
               (nxt
                (__atomic-slot-cas! cells 0 seg nxt 3)
                (__atomic-slot-cas! cells 16 seg nxt 2)
                (loop))
               (else
                empty))))
           ((##eq? r %ch-useg-closed-sentinel)
            (let* ((smeta (##vector-ref seg 2))
                   (nxt (__atomic-slot-load smeta 32 1)))
              (cond
               ((##eq? nxt %ch-useg-sealed)
                (let ((fl (:- (__atomic-fx-load meta 0 1) :fixnum)))
                  (if (##not (##fx= (##fxand fl 2) 0))
                    promoted
                    #!eof)))
               (nxt
                (__atomic-slot-cas! cells 0 seg nxt 3)
                (__atomic-slot-cas! cells 16 seg nxt 2)
                (loop))
               (else
                ;; Producer is still allocating/linking next segment; return retry
                ;; so caller can hit an interruptible GC safepoint outside ch.mx.
                retry))))
           ((##eq? r %ch-retry-sentinel)
            retry)
           (else r))))))

  ;; Interruptible unbounded segmented lock-free pop (for callers NOT holding ch.mx).
  ;; Loops on %ch-retry-sentinel with Gambit ___POLL GC safepoints enabled.
  (def (%ch-u-try-pop! (pack :- :vector))
    (let loop ()
      (let ((r (%ch-u-try-pop-ni! pack)))
        (if (##eq? r %ch-retry-sentinel)
          (begin
            (__cpu-relax!)
            (loop))
          r))))

  ;; Seal all remaining segments on unbounded channel-close. Caller holds ch.mx.
  (def (%ch-u-close-locked! (pack :- :vector))
    (declare (not interrupts-enabled))
    (let ((cells (##vector-ref pack 0))
          (meta (##vector-ref pack 1)))
      (__atomic-fx-fetch-ior! meta 0 1 4)
      (let freeze ((seg (__atomic-slot-load cells 16 1)))
        (let ((smeta (##vector-ref seg 2)))
          (__atomic-fx-fetch-ior! smeta 16 1 4)
          (let ((prev (__atomic-slot-cas! smeta 32 #f %ch-useg-sealed 3)))
            (unless (or (##not prev) (##eq? prev %ch-useg-sealed))
              (__atomic-slot-cas! cells 16 seg prev 2)
              (freeze prev)))))))

  ;; Dekker SeqCst blocking step for unbounded lock-free segmented channel-get.
  ;; Uses strictly non-spinning %ch-u-try-pop-ni! under anonymous ch.mx so a consumer
  ;; never spins without a GC safepoint while a producer allocates the next segment.
  (def (%ch-u-get-wait-step! (ch :- Channel) (pack :- :vector) tm state)
    (let ((mx ch.mx)
          (meta (##vector-ref pack 1))
          (tags %ch-useg-pop-tags))
      (let ((retry (##vector-ref tags 3))
            (promoted (##vector-ref tags 4)))
        (with-internal-mutex-cancellable! mx
          (let ((r0 (%ch-u-try-pop-ni! pack)))
            (cond
             ((##eq? r0 %ch-promoted-sentinel)
              (macro-mutex-unlock! mx)
              promoted)
             ((##eq? r0 %ch-retry-sentinel)
              (macro-mutex-unlock! mx)
              retry)
             ((##not (##eq? r0 %ch-empty-sentinel))
              (macro-mutex-unlock! mx)
              r0)
             (else
              (let ((wait-tm (if (##flonum? tm)
                               (if (##fl< (##current-time-point) tm) tm #f)
                               tm)))
                (if (##not wait-tm)
                  (begin
                    (macro-mutex-unlock! mx)
                    %ch-timedout-sentinel)
                  (begin
                    ;; Dekker SeqCst: publish rx-waiters += 1 BEFORE final ring re-check
                    (__atomic-fx-fetch-add! meta 32 1 4)
                    (##vector-set! state 0 #t)
                    (__atomic-fence! 4)
                    (let ((r1 (%ch-u-try-pop-ni! pack)))
                      (cond
                       ((##eq? r1 %ch-promoted-sentinel)
                        (__atomic-fx-fetch-sub! meta 32 1 4)
                        (##vector-set! state 0 #f)
                        (macro-mutex-unlock! mx)
                        promoted)
                       ((##eq? r1 %ch-retry-sentinel)
                        (__atomic-fx-fetch-sub! meta 32 1 4)
                        (##vector-set! state 0 #f)
                        (macro-mutex-unlock! mx)
                        retry)
                       ((##not (##eq? r1 %ch-empty-sentinel))
                        (__atomic-fx-fetch-sub! meta 32 1 4)
                        (##vector-set! state 0 #f)
                        (macro-mutex-unlock! mx)
                        r1)
                       (else
                        (let ((woke? (##mutex-signal-and-condvar-wait! mx ch.rcv wait-tm)))
                          (__atomic-fx-fetch-sub! meta 32 1 4)
                          (##vector-set! state 0 #f)
                          (if woke?
                            (let ((r2 (%ch-u-try-pop-ni! pack)))
                              (if (##eq? r2 %ch-empty-sentinel)
                                %ch-woke-sentinel
                                r2))
                            %ch-timedout-sentinel)))))))))))))))

  (def (%ch-u-get-abort! (ch :- Channel) (pack :- :vector) state)
    (let ((mx ch.mx)
          (meta (##vector-ref pack 1)))
      (with-internal-mutex-uninterruptible! mx
        (when (##vector-ref state 0)
          (##vector-set! state 0 #f)
          (__atomic-fx-fetch-sub! meta 32 1 4))
        ;; Always forward wakeup to a remaining reader even if state[0] was already cleared on wake
        (let ((wake? (##fx> (:- (__atomic-fx-load meta 32 4) :fixnum) 0)))
          (macro-mutex-unlock! mx)
          (when wake?
            (##condvar-signal-no-reschedule! ch.rcv #f))))
      (void)))

  (def (%ch-signal-rcv! (ch :- Channel))
    (let ((mx ch.mx))
      (with-internal-mutex-uninterruptible! mx
        (macro-mutex-unlock! mx)
        (##condvar-signal-no-reschedule! ch.rcv #f))
      (void)))

  (def (%ch-signal-wcv! (ch :- Channel))
    (let ((mx ch.mx))
      (with-internal-mutex-uninterruptible! mx
        (macro-mutex-unlock! mx)
        (##condvar-signal-no-reschedule! ch.wcv #f))
      (void)))

  ;; Permanently promote a lock-free channel (bounded Vyukov or unbounded segmented)
  ;; to the locked growable ring (invoked only if channel-sync or channel-peek is used).
  ;; Caller holds ch.mx.
  (def (%ch-lf-promote-locked! (ch :- Channel))
    (declare (not interrupts-enabled))
    (let ((pack ch.lf-pack))
      (when pack
        (if (##fx= (##vector-length pack) 5)
          ;; Bounded Vyukov promotion
          (let ((meta (##vector-ref pack 4)))
            (when (##fx= (:- (__atomic-fx-load meta 56 1) :fixnum) 0)
              (__atomic-fx-store! meta 56 1 4)
              (let* ((old-tw (:- (__atomic-fx-fetch-ior! meta 16 2 4) :fixnum))
                     (final-tail (##fxarithmetic-shift-right old-tw 2)))
                (let drain ()
                  (let ((head (:- (__atomic-fx-load meta 0 1) :fixnum)))
                    (when (##fx< head final-tail)
                      (let ((item (%ch-vyukov-drain-one! pack final-tail %ch-empty-sentinel %ch-retry-sentinel)))
                        (cond
                         ((##eq? item %ch-empty-sentinel) (void))
                         ((##eq? item %ch-retry-sentinel) (__cpu-relax!) (drain))
                         (else
                          (%ch-push! ch item)
                          (drain)))))))
                (when (##not (##fx= (##fxand old-tw 1) 0))
                  (set! ch.eof #t))
                (##condvar-signal-no-reschedule! ch.rcv #t)
                (##condvar-signal-no-reschedule! ch.wcv #t))))
          ;; Unbounded segmented promotion
          (let ((cells (##vector-ref pack 0))
                (meta (##vector-ref pack 1)))
            (when (##fx= (##fxand (:- (__atomic-fx-load meta 0 1) :fixnum) 2) 0)
              (__atomic-fx-fetch-ior! meta 0 2 4)
              (let walk ((seg (__atomic-slot-load cells 0 1)))
                (let* ((smeta (##vector-ref seg 2))
                       (old-tw (:- (__atomic-fx-fetch-ior! smeta 16 2 4) :fixnum))
                       (raw-tail (##fxarithmetic-shift-right old-tw 2))
                       (ftail (if (##fx> raw-tail 128) 128 raw-tail)))
                  (let drain ()
                    (let ((head (:- (__atomic-fx-load smeta 0 1) :fixnum)))
                      (when (##fx< head ftail)
                        (let ((item (%ch-useg-drain-one! seg ftail %ch-empty-sentinel %ch-retry-sentinel)))
                          (cond
                           ((##eq? item %ch-empty-sentinel) (void))
                           ((##eq? item %ch-retry-sentinel) (__cpu-relax!) (drain))
                           (else
                            (%ch-push! ch item)
                            (drain)))))))
                  (let ((prev (__atomic-slot-cas! smeta 32 #f %ch-useg-sealed 3)))
                    (unless (or (##not prev) (##eq? prev %ch-useg-sealed))
                      (__atomic-slot-cas! cells 0 seg prev 3)
                      (__atomic-slot-cas! cells 16 seg prev 2)
                      (walk prev)))))
              (when (##not (##fx= (##fxand (:- (__atomic-fx-load meta 0 1) :fixnum) 1) 0))
                (set! ch.eof #t))
              (##condvar-signal-no-reschedule! ch.rcv #t)))))))

  ;; Dekker SeqCst blocking step for lock-free Vyukov channel-put.
  ;; Cleans up tx-waiters and retries push lock-free immediately after wakeup.
  (def (%ch-lf-put-wait-step! (ch :- Channel) (pack :- :vector) val tm state)
    (let ((mx ch.mx)
          (meta (##vector-ref pack 4)))
      (with-internal-mutex-cancellable! mx
        ;; Fast check before incrementing tx-waiters
        (let ((st0 (:- (%ch-vyukov-try-push! pack val) :fixnum)))
          (cond
           ((##fx= st0 0)
            (let ((wake? (##fx> (:- (__atomic-fx-load meta 32 4) :fixnum) 0)))
              (macro-mutex-unlock! mx)
              (when wake?
                (##condvar-signal-no-reschedule! ch.rcv #f)))
            'ok)
           ((##fx= st0 3)
            (macro-mutex-unlock! mx)
            'closed)
           ((##fx= st0 4)
            (macro-mutex-unlock! mx)
            'promoted)
           ((##fx= st0 2)
            (macro-mutex-unlock! mx)
            'retry)
           (else
            (let ((wait-tm (if (##flonum? tm)
                             (if (##fl< (##current-time-point) tm) tm #f)
                             tm)))
              (if (##not wait-tm)
                (begin
                  (macro-mutex-unlock! mx)
                  'timeout)
                (begin
                  ;; Dekker SeqCst: publish tx-waiters += 1 BEFORE final ring re-check
                  (__atomic-fx-fetch-add! meta 48 1 4)
                  (##vector-set! state 0 #t)
                  (__atomic-fence! 4)
                  (let ((st1 (:- (%ch-vyukov-try-push! pack val) :fixnum)))
                    (cond
                     ((##fx= st1 0)
                      (__atomic-fx-fetch-sub! meta 48 1 4)
                      (##vector-set! state 0 #f)
                      (let ((wake? (##fx> (:- (__atomic-fx-load meta 32 4) :fixnum) 0)))
                        (macro-mutex-unlock! mx)
                        (when wake?
                          (##condvar-signal-no-reschedule! ch.rcv #f)))
                      'ok)
                     ((##fx= st1 3)
                      (__atomic-fx-fetch-sub! meta 48 1 4)
                      (##vector-set! state 0 #f)
                      (macro-mutex-unlock! mx)
                      'closed)
                     ((##fx= st1 4)
                      (__atomic-fx-fetch-sub! meta 48 1 4)
                      (##vector-set! state 0 #f)
                      (macro-mutex-unlock! mx)
                      'promoted)
                     ((##fx= st1 2)
                      ;; Release ch.mx and retry at an interruptible GC safepoint instead of spinning under lock
                      (__atomic-fx-fetch-sub! meta 48 1 4)
                      (##vector-set! state 0 #f)
                      (macro-mutex-unlock! mx)
                      'retry)
                     (else
                      (let ((woke? (##mutex-signal-and-condvar-wait! mx ch.wcv wait-tm)))
                        (__atomic-fx-fetch-sub! meta 48 1 4)
                        (##vector-set! state 0 #f)
                        (if (##not woke?)
                          'timeout
                          (let ((st2 (:- (%ch-vyukov-try-push! pack val) :fixnum)))
                            (cond
                             ((##fx= st2 0)
                              (when (##fx> (:- (__atomic-fx-load meta 32 4) :fixnum) 0)
                                (%ch-signal-rcv! ch))
                              'ok)
                             ((##fx= st2 3) 'closed)
                             ((##fx= st2 4) 'promoted)
                             ((##fx= st2 2) 'retry)
                             (else #t)))))))))))))))))

  (def (%ch-lf-put-abort! (ch :- Channel) (pack :- :vector) state)
    (let ((mx ch.mx)
          (meta (##vector-ref pack 4)))
      (with-internal-mutex-uninterruptible! mx
        (when (##vector-ref state 0)
          (##vector-set! state 0 #f)
          (__atomic-fx-fetch-sub! meta 48 1 4))
        ;; Always forward wakeup to a remaining sibling writer even if state[0] was cleared on wake
        (let ((wake? (##fx> (:- (__atomic-fx-load meta 48 4) :fixnum) 0)))
          (macro-mutex-unlock! mx)
          (when wake?
            (##condvar-signal-no-reschedule! ch.wcv #f))))
      (void)))

  ;; Dekker SeqCst blocking step for lock-free Vyukov channel-get.
  ;; Cleans up rx-waiters and retries pop lock-free immediately after wakeup.
  (def (%ch-lf-get-wait-step! (ch :- Channel) (pack :- :vector) tm state)
    (let ((mx ch.mx)
          (meta (##vector-ref pack 4)))
      (with-internal-mutex-cancellable! mx
        (let ((r0 (%ch-vyukov-try-pop! pack %ch-empty-sentinel %ch-retry-sentinel #!eof %ch-promoted-sentinel)))
          (cond
           ((##eq? r0 %ch-promoted-sentinel)
            (macro-mutex-unlock! mx)
            (##vector-ref %ch-useg-pop-tags 4))
           ((##eq? r0 %ch-retry-sentinel)
            (macro-mutex-unlock! mx)
            (##vector-ref %ch-useg-pop-tags 3))
           ((##not (##eq? r0 %ch-empty-sentinel))
            (let ((wake? (and (##not (##eq? r0 #!eof))
                              (##fx> (:- (__atomic-fx-load meta 48 4) :fixnum) 0))))
              (macro-mutex-unlock! mx)
              (when wake?
                (##condvar-signal-no-reschedule! ch.wcv #f)))
            r0)
           (else
            (let ((wait-tm (if (##flonum? tm)
                             (if (##fl< (##current-time-point) tm) tm #f)
                             tm)))
              (if (##not wait-tm)
                (begin
                  (macro-mutex-unlock! mx)
                  %ch-timedout-sentinel)
                (begin
                  ;; Dekker SeqCst: publish rx-waiters += 1 BEFORE final ring re-check
                  (__atomic-fx-fetch-add! meta 32 1 4)
                  (##vector-set! state 0 #t)
                  (__atomic-fence! 4)
                  (let ((r1 (%ch-vyukov-try-pop! pack %ch-empty-sentinel %ch-retry-sentinel #!eof %ch-promoted-sentinel)))
                    (cond
                     ((##eq? r1 %ch-promoted-sentinel)
                      (__atomic-fx-fetch-sub! meta 32 1 4)
                      (##vector-set! state 0 #f)
                      (macro-mutex-unlock! mx)
                      (##vector-ref %ch-useg-pop-tags 4))
                     ((##eq? r1 %ch-retry-sentinel)
                      ;; Release ch.mx and retry at an interruptible GC safepoint instead of spinning under lock
                      (__atomic-fx-fetch-sub! meta 32 1 4)
                      (##vector-set! state 0 #f)
                      (macro-mutex-unlock! mx)
                      (##vector-ref %ch-useg-pop-tags 3))
                     ((##not (##eq? r1 %ch-empty-sentinel))
                      (__atomic-fx-fetch-sub! meta 32 1 4)
                      (##vector-set! state 0 #f)
                      (let ((wake? (and (##not (##eq? r1 #!eof))
                                        (##fx> (:- (__atomic-fx-load meta 48 4) :fixnum) 0))))
                        (macro-mutex-unlock! mx)
                        (when wake?
                          (##condvar-signal-no-reschedule! ch.wcv #f)))
                      r1)
                     (else
                      (let ((woke? (##mutex-signal-and-condvar-wait! mx ch.rcv wait-tm)))
                        (__atomic-fx-fetch-sub! meta 32 1 4)
                        (##vector-set! state 0 #f)
                        (if (##not woke?)
                          %ch-timedout-sentinel
                          (let ((r2 (%ch-vyukov-try-pop! pack %ch-empty-sentinel %ch-retry-sentinel #!eof %ch-promoted-sentinel)))
                            (cond
                             ((##eq? r2 %ch-promoted-sentinel) (##vector-ref %ch-useg-pop-tags 4))
                             ((##eq? r2 %ch-retry-sentinel) (##vector-ref %ch-useg-pop-tags 3))
                             ((##eq? r2 %ch-empty-sentinel) %ch-woke-sentinel)
                             (else
                              (when (and (##not (##eq? r2 #!eof))
                                         (##fx> (:- (__atomic-fx-load meta 48 4) :fixnum) 0))
                                (%ch-signal-wcv! ch))
                              r2)))))))))))))))))

  (def (%ch-lf-get-abort! (ch :- Channel) (pack :- :vector) state)
    (let ((mx ch.mx)
          (meta (##vector-ref pack 4)))
      (with-internal-mutex-uninterruptible! mx
        (when (##vector-ref state 0)
          (##vector-set! state 0 #f)
          (__atomic-fx-fetch-sub! meta 32 1 4))
        ;; Always forward wakeup to a remaining sibling reader even if state[0] was cleared on wake
        (let ((wake? (##fx> (:- (__atomic-fx-load meta 32 4) :fixnum) 0)))
          (macro-mutex-unlock! mx)
          (when wake?
            (##condvar-signal-no-reschedule! ch.rcv #f))))
      (void)))

  ;; Non-blocking owned-mutex fast path for locked/unbounded channel-put.
  (def (%ch-put-fast! (ch :- Channel) val)
    (let ((mx ch.mx))
      (with-internal-mutex-cancellable! mx
        (cond
         (ch.eof
          (macro-mutex-unlock! mx)
          'closed)
         ((or (##not ch.limit) (##fx< ch.count (:- ch.limit :fixnum)))
          (%ch-push! ch val)
          (let ((wake? (##fx> ch.readers-waiting 0)))
            (macro-mutex-unlock! mx)
            (when wake?
              (##condvar-signal-no-reschedule! ch.rcv #f)))
          'ok)
         (else
          (macro-mutex-unlock! mx)
          'full)))))

  ;; Single blocking iteration for locked/unbounded channel-put.
  (def (%ch-put-wait-step! (ch :- Channel) val tm woke? state)
    (let ((mx ch.mx))
      (with-internal-mutex-cancellable! mx
        (when woke?
          (set! ch.writers-waiting (##fx- ch.writers-waiting 1))
          (##vector-set! state 0 #f))
        (cond
         (ch.eof
          (macro-mutex-unlock! mx)
          'closed)
         ((or (##not ch.limit) (##fx< ch.count (:- ch.limit :fixnum)))
          (%ch-push! ch val)
          (let ((wake? (##fx> ch.readers-waiting 0)))
            (macro-mutex-unlock! mx)
            (when wake?
              (##condvar-signal-no-reschedule! ch.rcv #f)))
          'ok)
         (else
          (let ((wait-tm (if (##flonum? tm)
                           (if (##fl< (##current-time-point) tm) tm #f)
                           tm)))
            (if (##not wait-tm)
              (begin
                (macro-mutex-unlock! mx)
                'timeout)
              (begin
                (set! ch.writers-waiting (##fx+ ch.writers-waiting 1))
                (##vector-set! state 0 #t)
                (##mutex-signal-and-condvar-wait! mx ch.wcv wait-tm)))))))))

  (def (%ch-put-timeout-cleanup! (ch :- Channel) state)
    (let ((mx ch.mx))
      (with-internal-mutex-uninterruptible! mx
        (when (##vector-ref state 0)
          (##vector-set! state 0 #f)
          (set! ch.writers-waiting (##fx- ch.writers-waiting 1)))
        (macro-mutex-unlock! mx))
      (void)))

  (def (%ch-put-abort! (ch :- Channel) state)
    (let ((mx ch.mx))
      (with-internal-mutex-uninterruptible! mx
        (when (##vector-ref state 0)
          (##vector-set! state 0 #f)
          (set! ch.writers-waiting (##fx- ch.writers-waiting 1)))
        (let ((wake?
               (and (##fx> ch.writers-waiting 0)
                    (or ch.eof (##not ch.limit)
                        (##fx< ch.count (:- ch.limit :fixnum))))))
          (macro-mutex-unlock! mx)
          (when wake?
            (##condvar-signal-no-reschedule! ch.wcv #f))))
      (void)))

  (def (%ch-put-locked! (ch :- Channel) val timeo)
    (let ((fast (%ch-put-fast! ch val)))
      (cond
       ((##eq? fast 'ok) #t)
       ((##eq? fast 'closed)
        (raise-io-closed channel-put "channel is closed" ch))
       (else
        (let ((tm (if timeo (timeout->abs-timeout timeo #t) #t))
              (state (vector #f))
              (done? #f))
          (unwind-protect
            (let loop ((woke? #f))
              (let ((res (%ch-put-wait-step! ch val tm woke? state)))
                (cond
                 ((##eq? res 'ok)
                  (set! done? #t)
                  #t)
                 ((##eq? res 'closed)
                  (set! done? #t)
                  (raise-io-closed channel-put "channel is closed" ch))
                 ((##eq? res 'timeout)
                  (set! done? #t)
                  #f)
                 ((##eq? res #t)
                  (loop #t))
                 (else
                  (%ch-put-timeout-cleanup! ch state)
                  (set! done? #t)
                  #f))))
            (unless done?
              (%ch-put-abort! ch state))))))))

  (def (channel-put (ch : Channel) val (timeo #f))
    (let ((pack ch.lf-pack))
      (if pack
        (if (##fx= (##vector-length pack) 5)
          ;; Bounded Vyukov lock-free fast path
          (let ((meta (##vector-ref pack 4)))
            (let fast-loop ((spins 16))
              (let ((st (:- (%ch-vyukov-try-push! pack val) :fixnum)))
                (cond
                 ((##fx= st 0)
                  (when (##fx> (:- (__atomic-fx-load meta 32 4) :fixnum) 0)
                    (%ch-signal-rcv! ch))
                  #t)
                 ((##fx= st 2)
                  (__cpu-relax!)
                  (fast-loop spins))
                 ((##fx= st 3)
                  (raise-io-closed channel-put "channel is closed" ch))
                 ((##fx= st 4)
                  (%ch-put-locked! ch val timeo))
                 ((and (##not timeo) (##fx> spins 0))
                  (__cpu-relax!)
                  (fast-loop (##fx- spins 1)))
                 (else
                  ;; Ring full: Dekker SeqCst blocking wait on ch.wcv
                  (let ((tm (if timeo (timeout->abs-timeout timeo #t) #t))
                        (state (vector #f))
                        (done? #f)
                        (promoted? #f))
                    (let ((res
                           (unwind-protect
                             (let loop ()
                               (let ((r (%ch-lf-put-wait-step! ch pack val tm state)))
                                 (cond
                                  ((##eq? r 'ok)
                                   (set! done? #t)
                                   #t)
                                  ((##eq? r 'closed)
                                   (set! done? #t)
                                   (raise-io-closed channel-put "channel is closed" ch))
                                  ((##eq? r 'promoted)
                                   (set! done? #t)
                                   (set! promoted? #t)
                                   #f)
                                  ((##eq? r 'timeout)
                                   (set! done? #t)
                                   #f)
                                  ((##eq? r 'retry)
                                   (__cpu-relax!)
                                   (loop))
                                  (else
                                   (loop)))))
                             (unless done?
                               (%ch-lf-put-abort! ch pack state)))))
                      (if promoted?
                        (%ch-put-locked! ch val timeo)
                        res))))))))
          ;; Unbounded 128B-padded segmented lock-free fast path (never blocks)
          (let ((st (:- (%ch-u-try-push! pack val) :fixnum)))
            (cond
             ((##fx= st 0)
              (when (##fx> (:- (__atomic-fx-load (##vector-ref pack 1) 32 4) :fixnum) 0)
                (%ch-signal-rcv! ch))
              #t)
             ((##fx= st 3)
              (raise-io-closed channel-put "channel is closed" ch))
             (else
              (%ch-put-locked! ch val timeo)))))
        (%ch-put-locked! ch val timeo))))

  (def (channel-try-put (ch : Channel) val)
    (let ((pack ch.lf-pack))
      (if pack
        (if (##fx= (##vector-length pack) 5)
          (let ((meta (##vector-ref pack 4)))
            (let loop ()
              (let ((st (:- (%ch-vyukov-try-push! pack val) :fixnum)))
                (cond
                 ((##fx= st 0)
                  (when (##fx> (:- (__atomic-fx-load meta 32 4) :fixnum) 0)
                    (%ch-signal-rcv! ch))
                  #t)
                 ((##fx= st 2)
                  (__cpu-relax!)
                  (loop))
                 ((##fx= st 3)
                  (raise-io-closed channel-try-put "channel is closed" ch))
                 ((##fx= st 4)
                  (let ((res (%ch-put-fast! ch val)))
                    (cond
                     ((##eq? res 'ok) #t)
                     ((##eq? res 'closed)
                      (raise-io-closed channel-try-put "channel is closed" ch))
                     (else #f))))
                 (else #f)))))
          (let ((st (:- (%ch-u-try-push! pack val) :fixnum)))
            (cond
             ((##fx= st 0)
              (when (##fx> (:- (__atomic-fx-load (##vector-ref pack 1) 32 4) :fixnum) 0)
                (%ch-signal-rcv! ch))
              #t)
             ((##fx= st 3)
              (raise-io-closed channel-try-put "channel is closed" ch))
             (else
              (let ((res (%ch-put-fast! ch val)))
                (cond
                 ((##eq? res 'ok) #t)
                 ((##eq? res 'closed)
                  (raise-io-closed channel-try-put "channel is closed" ch))
                 (else #f)))))))
        (let ((res (%ch-put-fast! ch val)))
          (cond
           ((##eq? res 'ok) #t)
           ((##eq? res 'closed)
            (raise-io-closed channel-try-put "channel is closed" ch))
           (else #f))))))

  (def (%ch-sync-fast! (ch :- Channel) vals)
    (let ((mx ch.mx))
      (with-internal-mutex-cancellable! mx
        (when ch.lf-pack
          (%ch-lf-promote-locked! ch))
        (if ch.eof
          (begin
            (macro-mutex-unlock! mx)
            'closed)
          (let ((wake?
                 (if (##null? vals)
                   #f
                   (begin
                     (let lp ((xs vals))
                       (when (##pair? xs)
                         (%ch-push! ch (##car xs))
                         (lp (##cdr xs))))
                     (##fx> ch.readers-waiting 0)))))
            (macro-mutex-unlock! mx)
            (when wake?
              (##condvar-signal-no-reschedule! ch.rcv #t))
            'ok)))))

  (def (channel-sync (ch : Channel) . vals)
    (when (##eq? (%ch-sync-fast! ch vals) 'closed)
      (raise-io-closed channel-sync "channel is closed" ch)))

  ;; Non-blocking owned-mutex fast path for locked/unbounded channel-get / channel-peek.
  (def (%ch-front-fast! (ch :- Channel) dequeue?)
    (let ((mx ch.mx))
      (with-internal-mutex-cancellable! mx
        (when (and (##not dequeue?) ch.lf-pack)
          (%ch-lf-promote-locked! ch))
        (if (##fx= ch.count 0)
          (let ((eof ch.eof))
            (macro-mutex-unlock! mx)
            (if eof #!eof %ch-empty-sentinel))
          (let* ((next (if dequeue? (%ch-pop! ch) (%ch-peek ch)))
                 (wake? (and dequeue? ch.limit (##fx> ch.writers-waiting 0)
                             (##fx< ch.count (:- ch.limit :fixnum)))))
            (macro-mutex-unlock! mx)
            (when wake?
              (##condvar-signal-no-reschedule! ch.wcv #f))
            next)))))

  (def (%ch-front-wait-step! (ch :- Channel) tm dequeue? woke? state)
    (let ((mx ch.mx))
      (with-internal-mutex-cancellable! mx
        (when woke?
          (set! ch.readers-waiting (##fx- ch.readers-waiting 1))
          (##vector-set! state 0 #f))
        (if (##fx= ch.count 0)
          (if ch.eof
            (begin
              (macro-mutex-unlock! mx)
              #!eof)
            (let ((wait-tm (if (##flonum? tm)
                             (if (##fl< (##current-time-point) tm) tm #f)
                             tm)))
              (if (##not wait-tm)
                (begin
                  (macro-mutex-unlock! mx)
                  %ch-timedout-sentinel)
                (begin
                  (set! ch.readers-waiting (##fx+ ch.readers-waiting 1))
                  (##vector-set! state 0 #t)
                  (if (##mutex-signal-and-condvar-wait! mx ch.rcv wait-tm)
                    %ch-woke-sentinel
                    %ch-empty-sentinel)))))
          (let* ((next (if dequeue? (%ch-pop! ch) (%ch-peek ch)))
                 (wake? (and dequeue? ch.limit (##fx> ch.writers-waiting 0)
                             (##fx< ch.count (:- ch.limit :fixnum)))))
            (macro-mutex-unlock! mx)
            (when wake?
              (##condvar-signal-no-reschedule! ch.wcv #f))
            next)))))

  (def (%ch-front-timeout-cleanup! (ch :- Channel) state)
    (let ((mx ch.mx))
      (with-internal-mutex-uninterruptible! mx
        (when (##vector-ref state 0)
          (##vector-set! state 0 #f)
          (set! ch.readers-waiting (##fx- ch.readers-waiting 1)))
        (macro-mutex-unlock! mx))
      (void)))

  (def (%ch-front-abort! (ch :- Channel) state)
    (let ((mx ch.mx))
      (with-internal-mutex-uninterruptible! mx
        (when (##vector-ref state 0)
          (##vector-set! state 0 #f)
          (set! ch.readers-waiting (##fx- ch.readers-waiting 1)))
        (let ((wake?
               (and (##fx> ch.readers-waiting 0)
                    (or ch.eof (##fx> ch.count 0)))))
          (macro-mutex-unlock! mx)
          (when wake?
            (##condvar-signal-no-reschedule! ch.rcv #f))))
      (void)))

  (def (%ch-front-locked! (ch :- Channel) timeo default dequeue?)
    (let ((fast (%ch-front-fast! ch dequeue?)))
      (if (##not (##eq? fast %ch-empty-sentinel))
        fast
        (let ((tm (if timeo (timeout->abs-timeout timeo #t) #t))
              (state (vector #f))
              (done? #f))
          (unwind-protect
            (let loop ((woke? #f))
              (let ((res (%ch-front-wait-step! ch tm dequeue? woke? state)))
                (cond
                 ((##eq? res %ch-woke-sentinel)
                  (loop #t))
                 ((##eq? res %ch-timedout-sentinel)
                  (set! done? #t)
                  default)
                 ((##eq? res %ch-empty-sentinel)
                  (%ch-front-timeout-cleanup! ch state)
                  (set! done? #t)
                  default)
                 (else
                  (set! done? #t)
                  res))))
            (unless done?
              (%ch-front-abort! ch state)))))))

  (def (channel-peek (ch : Channel) (timeo #f) (default #f))
    (%ch-front-locked! ch timeo default #f))

  (def (channel-get (ch : Channel) (timeo #f) (default #f))
    (let ((pack ch.lf-pack))
      (if pack
        (if (##fx= (##vector-length pack) 5)
          ;; Bounded Vyukov lock-free fast path
          (let ((meta (##vector-ref pack 4)))
            (let fast-loop ((spins 16))
              (let ((r (%ch-vyukov-try-pop! pack %ch-empty-sentinel %ch-retry-sentinel #!eof %ch-promoted-sentinel)))
                (cond
                 ((##eq? r %ch-promoted-sentinel)
                  (%ch-front-locked! ch timeo default #t))
                 ((##eq? r %ch-retry-sentinel)
                  (__cpu-relax!)
                  (fast-loop spins))
                 ((##not (##eq? r %ch-empty-sentinel))
                  (when (and (##not (##eq? r #!eof))
                             (##fx> (:- (__atomic-fx-load meta 48 4) :fixnum) 0))
                    (%ch-signal-wcv! ch))
                  r)
                 ((and (##not timeo) (##fx> spins 0))
                  (__cpu-relax!)
                  (fast-loop (##fx- spins 1)))
                 (else
                  ;; Ring empty: Dekker SeqCst blocking wait on ch.rcv
                  (let ((tm (if timeo (timeout->abs-timeout timeo #t) #t))
                        (state (vector #f))
                        (done? #f)
                        (promoted? #f))
                    (let ((res
                           (unwind-protect
                             (let loop ()
                               (let ((v (%ch-lf-get-wait-step! ch pack tm state)))
                                 (cond
                                  ((##eq? v %ch-promoted-sentinel)
                                   (set! done? #t)
                                   (set! promoted? #t)
                                   #f)
                                  ((##eq? v %ch-retry-sentinel)
                                   (__cpu-relax!)
                                   (loop))
                                  ((##eq? v %ch-woke-sentinel)
                                   (loop))
                                  ((##eq? v %ch-timedout-sentinel)
                                   (set! done? #t)
                                   default)
                                  (else
                                   (set! done? #t)
                                   v))))
                             (unless done?
                               (%ch-lf-get-abort! ch pack state)))))
                      (if promoted?
                        (%ch-front-locked! ch timeo default #t)
                        res))))))))
          ;; Unbounded segmented lock-free fast path
          (let fast-loop ((spins 16))
            (let ((r (%ch-u-try-pop! pack)))
              (cond
               ((##eq? r %ch-promoted-sentinel)
                (%ch-front-locked! ch timeo default #t))
               ((##not (##eq? r %ch-empty-sentinel))
                r)
               ((and (##not timeo) (##fx> spins 0))
                (__cpu-relax!)
                (fast-loop (##fx- spins 1)))
               (else
                (let ((tm (if timeo (timeout->abs-timeout timeo #t) #t))
                      (state (vector #f))
                      (done? #f)
                      (promoted? #f))
                  (let ((res
                         (unwind-protect
                           (let loop ()
                             (let ((v (%ch-u-get-wait-step! ch pack tm state)))
                               (cond
                                ((##eq? v %ch-promoted-sentinel)
                                 (set! done? #t)
                                 (set! promoted? #t)
                                 #f)
                                ((##eq? v %ch-retry-sentinel)
                                 (__cpu-relax!)
                                 (loop))
                                ((##eq? v %ch-woke-sentinel)
                                 (loop))
                                ((##eq? v %ch-timedout-sentinel)
                                 (set! done? #t)
                                 default)
                                (else
                                 (set! done? #t)
                                 v))))
                           (unless done?
                             (%ch-u-get-abort! ch pack state)))))
                    (if promoted?
                      (%ch-front-locked! ch timeo default #t)
                      res))))))))
        (%ch-front-locked! ch timeo default #t))))

  (def (channel-try-get (ch : Channel) (default #f))
    (let ((pack ch.lf-pack))
      (if pack
        (if (##fx= (##vector-length pack) 5)
          (let ((meta (##vector-ref pack 4)))
            (let loop ()
              (let ((r (%ch-vyukov-try-pop! pack %ch-empty-sentinel %ch-retry-sentinel #!eof %ch-promoted-sentinel)))
                (cond
                 ((##eq? r %ch-promoted-sentinel)
                  (let ((res (%ch-front-fast! ch #t)))
                    (if (##eq? res %ch-empty-sentinel) default res)))
                 ((##eq? r %ch-retry-sentinel)
                  (__cpu-relax!)
                  (loop))
                 ((##eq? r %ch-empty-sentinel) default)
                 (else
                  (when (and (##not (##eq? r #!eof))
                             (##fx> (:- (__atomic-fx-load meta 48 4) :fixnum) 0))
                    (%ch-signal-wcv! ch))
                  r)))))
          (let ((r (%ch-u-try-pop! pack)))
            (cond
             ((##eq? r %ch-promoted-sentinel)
              (let ((res (%ch-front-fast! ch #t)))
                (if (##eq? res %ch-empty-sentinel) default res)))
             ((##eq? r %ch-empty-sentinel) default)
             (else r))))
        (let ((res (%ch-front-fast! ch #t)))
          (if (##eq? res %ch-empty-sentinel) default res)))))

  (def (channel-close (ch : Channel))
    => :void
    (let ((mx ch.mx)
          (pack ch.lf-pack))
      (with-internal-mutex-uninterruptible! mx
        (when pack
          (if (##fx= (##vector-length pack) 5)
            (__atomic-fx-fetch-ior! (##vector-ref pack 4) 16 1 4)
            (%ch-u-close-locked! pack)))
        (let ((wake? (##not ch.eof)))
          (when wake?
            (set! ch.eof #t))
          (macro-mutex-unlock! mx)
          (when wake?
            (##condvar-signal-no-reschedule! ch.rcv #t)
            (##condvar-signal-no-reschedule! ch.wcv #t)))))
    (void))

  (def (channel-closed? (ch : Channel))
    (let ((pack ch.lf-pack))
      (if pack
        (if (##fx= (##vector-length pack) 5)
          (##not (##fx= (##fxand (:- (__atomic-fx-load (##vector-ref pack 4) 16 1) :fixnum) 1) 0))
          (##not (##fx= (##fxand (:- (__atomic-fx-load (##vector-ref pack 1) 0 1) :fixnum) 1) 0)))
        (let ((mx ch.mx))
          (with-internal-mutex-uninterruptible! mx
            (let ((eof ch.eof))
              (macro-mutex-unlock! mx)
              eof)))))))

 (else
  (def (channel-put (ch : Channel) val (timeo #f))
    ;; mutex-unlock! reads a real number as seconds from now, so the deadline is a time.
    (let (timeo (if timeo (timeout->abs-timeout timeo value: seconds->time) #f))
      (let loop ((waiting? #f))
        (mutex-lock! ch.mx)
        (when waiting?
          (set! ch.writers-waiting (fx- ch.writers-waiting 1)))
        (cond
         (ch.eof
          (mutex-unlock! ch.mx)
          (raise-io-closed channel-put "channel is closed" ch))
         ((or (not ch.limit) (fx< ch.count (:- ch.limit :fixnum)))
          (%ch-push! ch val)
          (when (fx> ch.readers-waiting 0)
            (condition-variable-signal! ch.rcv))
          (mutex-unlock! ch.mx)
          #t)
         (else
          (set! ch.writers-waiting (fx+ ch.writers-waiting 1))
          (let ((completed? #f)
                (signaled? #f))
            (unwind-protect
              (begin
                (set! signaled? (mutex-unlock! ch.mx ch.wcv timeo))
                (set! completed? #t))
              (unless completed?
                (mutex-lock! ch.mx)
                (set! ch.writers-waiting (fx- ch.writers-waiting 1))
                (when (and (fx> ch.writers-waiting 0)
                           (or ch.eof (not ch.limit)
                               (fx< ch.count (:- ch.limit :fixnum))))
                  (condition-variable-signal! ch.wcv))
                (mutex-unlock! ch.mx)))
            (if signaled?
              (loop #t)
              (begin
                (mutex-lock! ch.mx)
                (set! ch.writers-waiting (fx- ch.writers-waiting 1))
                (mutex-unlock! ch.mx)
                #f))))))))

  (def (channel-try-put (ch : Channel) val)
    (mutex-lock! ch.mx)
    (cond
     (ch.eof
      (mutex-unlock! ch.mx)
      (raise-io-closed channel-try-put "channel is closed" ch))
     ((or (not ch.limit) (fx< ch.count (:- ch.limit :fixnum)))
      (%ch-push! ch val)
      (when (fx> ch.readers-waiting 0)
        (condition-variable-signal! ch.rcv))
      (mutex-unlock! ch.mx)
      #t)
     (else
      (mutex-unlock! ch.mx)
      #f)))

  (def (channel-sync (ch : Channel) . vals)
    (mutex-lock! ch.mx)
    (cond
     (ch.eof
      (mutex-unlock! ch.mx)
      (raise-io-closed channel-sync "channel is closed" ch))
     (else
      (unless (null? vals)
        (for-each (lambda (v) (%ch-push! ch v)) vals)
        (when (fx> ch.readers-waiting 0)
          (condition-variable-broadcast! ch.rcv)))
      (mutex-unlock! ch.mx))))

  (defrule (__channel-front chan timeo default front dequeue?)
    (using (ch chan :- Channel)
      (let (timeo (if timeo (timeout->abs-timeout timeo value: seconds->time) #f))
        (let loop ((waiting? #f))
          (mutex-lock! ch.mx)
          (when waiting?
            (set! ch.readers-waiting (fx- ch.readers-waiting 1)))
          (cond
           ((fx= ch.count 0)
            (cond
             (ch.eof
              (mutex-unlock! ch.mx)
              #!eof)
             (else
              (set! ch.readers-waiting (fx+ ch.readers-waiting 1))
              (let ((completed? #f)
                    (signaled? #f))
                (unwind-protect
                  (begin
                    (set! signaled? (mutex-unlock! ch.mx ch.rcv timeo))
                    (set! completed? #t))
                  (unless completed?
                    (mutex-lock! ch.mx)
                    (set! ch.readers-waiting (fx- ch.readers-waiting 1))
                    (when (and (fx> ch.readers-waiting 0)
                               (or ch.eof (fx> ch.count 0)))
                      (condition-variable-signal! ch.rcv))
                    (mutex-unlock! ch.mx)))
                (if signaled?
                  (loop #t)
                  (begin
                    (mutex-lock! ch.mx)
                    (set! ch.readers-waiting (fx- ch.readers-waiting 1))
                    (mutex-unlock! ch.mx)
                    default))))))
           (else
            (let (next (front ch))
              (when (and dequeue? ch.limit (fx> ch.writers-waiting 0)
                         (fx< ch.count (:- ch.limit :fixnum)))
                (condition-variable-signal! ch.wcv))
              (mutex-unlock! ch.mx)
              next)))))))

  (def (channel-peek (ch : Channel) (timeo #f) (default #f))
    (__channel-front ch timeo default %ch-peek #f))

  (def (channel-get (ch : Channel) (timeo #f) (default #f))
    (__channel-front ch timeo default %ch-pop! #t))

  (def (channel-try-get (ch : Channel) (default #f))
    (mutex-lock! ch.mx)
    (cond
     ((fx= ch.count 0)
      (let (eof ch.eof)
        (mutex-unlock! ch.mx)
        (if eof #!eof default)))
     (else
      (let (next (%ch-pop! ch))
        (when (and ch.limit (fx> ch.writers-waiting 0)
                   (fx< ch.count (:- ch.limit :fixnum)))
          (condition-variable-signal! ch.wcv))
        (mutex-unlock! ch.mx)
        next))))

  (def (channel-close (ch : Channel))
    => :void
    (mutex-lock! ch.mx)
    (unless ch.eof
      (set! ch.eof #t)
      (condition-variable-broadcast! ch.rcv)
      (condition-variable-broadcast! ch.wcv))
    (mutex-unlock! ch.mx)
    (void))

  (def (channel-closed? (ch : Channel))
    (mutex-lock! ch.mx)
    (let (eof ch.eof)
      (mutex-unlock! ch.mx)
      eof))))

(implement Iterator Channel
  (next!
   (lambda (self)
     (channel-get self #f #!eof))))
