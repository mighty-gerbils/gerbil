;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/test
        :std/serde/marshal
        :std/serde/unmarshal
        ./heap
        ./memleak)
(export heap-test)

(defstruct still-probe ((value : :fixnum)))

(def heap-test
  (test-suite "heap diagnostics"
    (test-case "memory counters and still objects"
      (let (usage (memory-usage))
        (check (cdr (assq 'gc-heap-size usage)) ? positive?)
        (check (cdr (assq 'gc-alloc usage)) ? exact-integer?))
      (let ((values still referenced) (count-still))
        (check (>= still referenced 0) => #t))
      (check (still-objects/refcount) ? vector?))
    (test-case "still objects before and after promotion"
      (let (record (##still-copy (still-probe 42)))
        (##gc)
        (let (vec (##still-copy (vector 42)))
          (def (check-objects)
            (let ((all (vector->list (still-objects)))
                  (refs (vector->list (still-objects/refcount))))
              (check (memq record all) ? pair?)
              (check (memq vec all) ? pair?)
              (check (memq record refs) => #f)
              (check (memq vec refs) ? pair?)))
          (##still-obj-refcount-inc! vec)
          (unwind-protect
            (begin
              (check-objects)
              (##gc)
              (check-objects))
            (##still-obj-refcount-dec! vec)))))
    (test-case "cyclic object graph is visited once"
      (let* ((root (cons (vector "retained") #f))
             (_ (set-cdr! root root))
             (seen (walk-heap! root: root)))
        (check (hash-get seen root) => #t)
        (check (hash-get seen (car root)) => #t)
        (check (hash-get seen "not part of the graph") => #f)))
    (test-case "current class, closure, promise and will layouts"
      (let* ((captured (vector "captured"))
             (closure (lambda () captured))
             (promise (delay captured))
             (will (make-will captured void))
             (root (list (class-of captured) closure promise will))
             (seen (walk-heap! root: root)))
        (check (hash-get seen captured) => #t)
        (check (hash-get seen closure) => #t)
        (check (hash-get seen promise) => #t)
        (check (hash-get seen will) => #t)))
    (test-case "summary differences include disappeared types"
      (using ((before (HeapSummary '((gc-live . 100)) 3 2 1
                                   (list->hash-table-eq '((pair . 5) (vector . 3)))
                                   (make-hash-table-eq))
                      : HeapSummary)
              (after (HeapSummary '((gc-live . 90)) 4 2 0
                                  (list->hash-table-eq '((pair . 7) (string . 1)))
                                  (make-hash-table-eq))
                     : HeapSummary)
              (delta (heap-summary-delta before after) : HeapSummary))
        (check delta.memory => '((gc-live . -10)))
        (check delta.objects => 1)
        (check delta.still => 0)
        (check delta.refcounted => -1)
        (check (hash-get delta.heap 'pair) => 2)
        (check (hash-get delta.heap 'vector) => -3)
        (check (hash-get delta.heap 'string) => 1)))
    (test-case "typed summaries serialize their counters and hash tables"
      (using (summary
              (unmarshal
               (marshal
                (HeapSummary '((gc-live . -10)) 1 0 -1
                             (list->hash-table-eq '((pair . 2) (vector . -3)))
                             (list->hash-table-eq '((worker . 1))))))
              : HeapSummary)
        (check summary.memory => '((gc-live . -10)))
        (check summary.objects => 1)
        (check summary.still => 0)
        (check summary.refcounted => -1)
        (check (hash-get summary.heap 'pair) => 2)
        (check (hash-get summary.heap 'vector) => -3)
        (check (hash-get summary.frames 'worker) => 1)))
    (test-case "full heap summary retains counts only"
      (using (summary (heap-summary) : HeapSummary)
        (check summary.objects ? positive?)
        (check (hash-length summary.heap) ? positive?)))))
