;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; content coding negotiation: Accept-Encoding, RFC 9110 §12.5.3
(import :std/string/misc)
(export request-accept-encoding
        negotiate-content-coding)

;; The quality of a qvalue in thousandths, 0 to 1000, or #f when it is not
;; one: "0" or "1", then optionally "." and up to three digits, at most 1.
;; RFC 9110 §12.4.2.
(def (parse-qvalue (str : :string))
  => (Maybe :fixnum)
  (let ((len (string-length str)))
    (and (fx<= 1 len 5)
         (memv (string-ref str 0) '(#\0 #\1))
         (or (fx= len 1)
             (eqv? (string-ref str 1) #\.))
         (let loop ((i 2)
                    (q (if (eqv? (string-ref str 0) #\1) 1000 0))
                    (unit 100))
           (if (fx< i len)
             (let (char (string-ref str i))
               (and (char<=? #\0 char #\9)
                    (loop (fx1+ i)
                          (fx+ q (fx* unit (fx- (char->integer char) 48)))
                          (fxquotient unit 10))))
             (and (fx<= q 1000) q))))))

;; The quality of a member's parameters: that of its first q parameter, 1000
;; without one. A weight that is not a qvalue refuses the coding, so that a
;; malformed field never selects a coding.
(def (member-quality (params : (List :string)))
  => :fixnum
  (let loop ((rest params))
    (match rest
      ([param . rest]
       (let (param (string-trim param))
         (if (and (fx>= (string-length param) 2)
                  (char-ci=? (string-ref param 0) #\q)
                  (eqv? (string-ref param 1) #\=))
           (or (parse-qvalue (substring param 2 (string-length param))) 0)
           (loop rest))))
      (else 1000))))

(definstance CodingIndex (Table :string (Pair :string :fixnum)))

(def (request-accept-encoding (headers : (AList :string :string)))
  => (Maybe (AList :string :fixnum))
  ;; A short list is cheaper for ordinary browser headers. Beyond eight
  ;; distinct codings, index the pairs so duplicate checks stay bounded.
  (def accepted [])
  (def count 0)
  (def index #f)
  (def (remember! coding q)
    (let (entry (cons coding q))
      (set! accepted (cons entry accepted))
      (cond
       (index (hash-put! index coding entry))
       (else
        (set! count (fx1+ count))
        (when (fx= count 8)
          (let (table (:> CodingIndex (make-hash-table-string)))
            (for-each (lambda (item) (table.set! (car item) item)) accepted)
            (set! index table)))))))
  (def (add! (member : :string))
    ;; Ignore empty members, including adjacent commas (§5.6.1).
    (match (string-split member #\;)
      ([name . params]
       (let* ((name (string-downcase (string-trim name)))
              (coding (if (equal? name "x-gzip") "gzip" name)))
         (unless (string-empty? coding)
           (let ((q (member-quality params))
                 (entry (if index (hash-get index coding) (assoc coding accepted))))
             (if entry
               (when (fx< q (cdr entry))
                 (set-cdr! entry q))
               (remember! coding q))))))
      (else (void))))
  ;; An empty field returns the empty list, an absent field returns #f.
  (let loop ((rest headers) (seen? #f))
    (match rest
      ([["Accept-Encoding" . value] . rest]
       (for-each add! (string-split value #\,))
       (loop rest #t))
      ([_ . rest] (loop rest seen?))
      (else (and seen? (reverse accepted))))))

;; The quality of coding: that of its own member, else that of "*", else #f.
(def (coding-quality (accepted : (AList :string :fixnum))
                     (coding   : :string))
  => (Maybe :fixnum)
  (cond
   ((assoc coding accepted) => (lambda (entry) (: (cdr entry) :fixnum)))
   ((assoc "*" accepted) => (lambda (entry) (: (cdr entry) :fixnum)))
   (else #f)))

;; The content coding to send, among the available ones in the server's order
;; of preference, or #f to send the content as it is. The coding of the highest
;; positive quality is chosen; a tie goes to the one the server prefers. An
;; explicit q=0 refuses a coding even when "*" accepts the rest. identity comes
;; after all the codings: it is chosen when its own quality, or that of "*", is
;; higher than theirs, and when none is acceptable. Without an Accept-Encoding
;; field (accepted is #f) nothing is coded.
(def (negotiate-content-coding (accepted  : (Maybe (AList :string :fixnum)))
                               (available : (List :string)))
  => (Maybe :string)
  (and accepted
       (let loop ((rest available)
                  (best #f)
                  (best-q 0))
         (match rest
           ([coding . rest]
            (let (q (or (coding-quality accepted coding) 0))
              (if (fx> q best-q)
                (loop rest coding q)
                (loop rest best best-q))))
           (else
            (and best
                 (let (identity-q (coding-quality accepted "identity"))
                   (and (not (and identity-q (fx> identity-q best-q)))
                        best))))))))
