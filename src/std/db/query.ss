;;; -*- Gerbil -*-
;;; © vyzo
;;; DB query iteration
(import :gerbil/runtime/util
        :std/error
        :std/interface
        :std/io/interface
        :std/iter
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
     (let ((q (__atomic-struct-ref self 1 1)))
       (if q
         (let (result (Query-fetch! q))
           (if (eof-object? result)
             (let ((claimed (__atomic-struct-set! self 1 #f 3)))
               (when claimed
                 (Query-close claimed))
               #!eof)
             (Query-row q)))
         #!eof)))))
