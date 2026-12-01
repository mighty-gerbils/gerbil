;;; -*- Gerbil -*-
;;; © vyzo
;;; DB query iteration
(import :std/error
        :std/interface
        :std/io/interface
        :std/iter
        :std/sync/atomic
        ./interface)
(export new-query-iterator)

(defstruct query-iterator ((query :- Query)))

(def (new-query-iterator (query : Query))
  => Iterator
  (query.start!)
  (Iterator (query-iterator query)))

(implement Iterator query-iterator
  (next!
   (lambda (self)
     (let ((q (struct-atomic-ref query-iterator self query acquire)))
       (if q
         (let (result (Query-fetch! q))
           (if (eof-object? result)
             (let ((claimed (struct-atomic-swap! query-iterator self query #f acquire-release)))
               (when claimed
                 (Query-close claimed))
               #!eof)
             (Query-row q)))
         #!eof)))))
