;;; -*- Gerbil -*-
;;; © vyzo
;;; date procedures using libc FFI, or Scheme where there is no libc with strptime and timegm
(import :std/error)
(cond-expand
  ((and ,(compilation-target? C) (not windows))
   (import :std/ffi))
  ((or ,(compilation-target? js) windows)
   (import ./calendar)))
(export current-date string->date date->string seconds->date date->seconds Date (rename: tm? Date?)
        Date-sec Date-min Date-hour
        Date-mday Date-mon Date-year
        Date-wday Date-yday Date-isdst)

(cond-expand
  ((and ,(compilation-target? C) (not windows))
   ;; C preamble
   (C-ffi-macrology)
   (C-include "<time.h>")

   ;; struct tm from libc
   (def-C-struct tm)

   ;; field accessors for tm (exported with Date prefix)
   (def-C-lambda (___tm-tm_sec (tm : scheme-object)) => int
     "___result = ___U8VECTOR_AS(struct tm*,___ARG1)->tm_sec;")

   (def-C-lambda (___tm-tm_min (tm : scheme-object)) => int
     "___result = ___U8VECTOR_AS(struct tm*,___ARG1)->tm_min;")

   (def-C-lambda (___tm-tm_hour (tm : scheme-object)) => int
     "___result = ___U8VECTOR_AS(struct tm*,___ARG1)->tm_hour;")

   (def-C-lambda (___tm-tm_mday (tm : scheme-object)) => int
     "___result = ___U8VECTOR_AS(struct tm*,___ARG1)->tm_mday;")

   (def-C-lambda (___tm-tm_mon (tm : scheme-object)) => int
     "___result = ___U8VECTOR_AS(struct tm*,___ARG1)->tm_mon;")

   (def-C-lambda (___tm-tm_year (tm : scheme-object)) => int
     "___result = ___U8VECTOR_AS(struct tm*,___ARG1)->tm_year;")

   (def-C-lambda (___tm-tm_wday (tm : scheme-object)) => int
     "___result = ___U8VECTOR_AS(struct tm*,___ARG1)->tm_wday;")

   (def-C-lambda (___tm-tm_yday (tm : scheme-object)) => int
     "___result = ___U8VECTOR_AS(struct tm*,___ARG1)->tm_yday;")

   (def-C-lambda (___tm-tm_isdst (tm : scheme-object)) => int
     "___result = ___U8VECTOR_AS(struct tm*,___ARG1)->tm_isdst;"))
  ((or ,(compilation-target? js) windows)
   ;; the body is a vector, see ./calendar
   (defstruct tm (body)
     constructor: :init!)
   (defmethod {:init! tm}
     (lambda (self)
       (set! (tm-body self) (make-tm-fields))))

   (def (___tm-tm_sec tm) => :fixnum (:- (vector-ref tm 0) :fixnum))
   (def (___tm-tm_min tm) => :fixnum (:- (vector-ref tm 1) :fixnum))
   (def (___tm-tm_hour tm) => :fixnum (:- (vector-ref tm 2) :fixnum))
   (def (___tm-tm_mday tm) => :fixnum (:- (vector-ref tm 3) :fixnum))
   (def (___tm-tm_mon tm) => :fixnum (:- (vector-ref tm 4) :fixnum))
   (def (___tm-tm_year tm) => :fixnum (:- (vector-ref tm 5) :fixnum))
   (def (___tm-tm_wday tm) => :fixnum (:- (vector-ref tm 6) :fixnum))
   (def (___tm-tm_yday tm) => :fixnum (:- (vector-ref tm 7) :fixnum))
   (def (___tm-tm_isdst tm) => :fixnum (:- (vector-ref tm 8) :fixnum))))

;; Gerbil type alias: Date is tm
(deftype Date tm)

;; Scheme field accessors (use Date type annotation, delegate to tm accessors)
(def (Date-sec (d : Date))
  => :integer
  (___tm-tm_sec d.body))

(def (Date-min (d : Date))
  => :integer
  (___tm-tm_min d.body))

(def (Date-hour (d : Date))
  => :integer
  (___tm-tm_hour d.body))

(def (Date-mday (d : Date))
  => :integer
  (___tm-tm_mday d.body))

(def (Date-mon (d : Date))
  => :integer
  (___tm-tm_mon d.body))

(def (Date-year (d : Date))
  => :integer
  (___tm-tm_year d.body))

(def (Date-wday (d : Date))
  => :integer
  (___tm-tm_wday d.body))

(def (Date-yday (d : Date))
  => :integer
  (___tm-tm_yday d.body))

(def (Date-isdst (d : Date))
  => :integer
  (___tm-tm_isdst d.body))

(cond-expand
  ((and ,(compilation-target? C) (not windows))
   ;; C FFI primitives
   ;; time(0) -> time_t (long)
   (def-C-lambda (___time) => long
     "___result = time(0);")

   ;; gmtime_r(time_t*, struct tm*) -> void
   (def-C-lambda (___gmtime-r (t : long) (tm : scheme-object)) => void
     "gmtime_r((&___arg1), ((struct tm*)(U8_DATA(___arg2))));")

   ;; strftime(char* buf, size_t, char* fmt, struct tm*) -> size_t
   (def-C-lambda (___strftime (buf : scheme-object) (len : long) (fmt : char-string) (tm : scheme-object)) => long
     "___result = strftime((char*)(U8_DATA(___arg1)), ___arg2, ___arg3, ((struct tm*)(U8_DATA(___arg4))));")

   ;; strptime(char* str, char* fmt, struct tm*) -> bytes consumed, or -1 on failure
   (def-C-lambda (___strptime (str : scheme-object) (fmt : char-string) (tm : scheme-object)) => long
     "char *begin = (char*)(U8_DATA(___arg1)); char *end = strptime(begin, ___arg2, ((struct tm*)(U8_DATA(___arg3)))); ___result = end ? (long)(end - begin) : -1;")

   ;; libc needs a terminator. Compare the byte count against the original
   ;; input length so an embedded NUL cannot hide trailing data.
   (def (parse-date str fmt tm)
     (let (input (string->c-string str))
       (values (___strptime input fmt tm) (fx1- (u8vector-length input)))))

   ;; timegm(struct tm*) -> time_t
   (def-C-lambda (___timegm (tm : scheme-object)) => long
     "___result = timegm((struct tm*)(U8_DATA(___arg1)));"))
  ((or ,(compilation-target? js) windows)
   (def (___time)
     (inexact->exact (floor (time->seconds (current-time)))))

   (def ___gmtime-r gmtime!)

   (def (___timegm tm) => :integer (:- (timegm tm) :integer))

   (def (___strftime buf len fmt tm)
     (let* ((bytes (string->utf8 (strftime fmt tm)))
            (n (u8vector-length bytes)))
       (if (fx< n len)
         (begin (subu8vector-move! bytes 0 n buf 0) n)
         0)))

   ;; The Scheme parser returns a character index into the input string.
   (def (parse-date str fmt tm)
     (values (or (strptime! str fmt tm) -1) (string-length str)))))

;;; Public API

(def (current-date)
  => Date
  (using (date (tm) : Date)
    (___gmtime-r (___time) date.body)
    date))

(def (date->string (d : Date) (fmt : :string := "%Y-%m-%d %H:%M:%S"))
  => :string
  (let* ((buf (make-u8vector 256 0))
         (len (___strftime buf 256 fmt d.body)))
    (utf8->string buf 0 len)))

(def (string->date (str : :string) (fmt : :string := "%Y-%m-%d %H:%M:%S"))
  => Date
  (using (date (tm) : Date)
    (let ((values consumed size) (parse-date str fmt date.body))
      (cond
       ((negative? consumed)
        (raise-bad-argument string->date "date string does not match format" str fmt))
       ((= consumed size)
        date)
       (else
        (raise-bad-argument string->date "unparsed input at end of date string" str fmt))))))

(def (seconds->date (s : :integer))
  => Date
  (using (date (tm) : Date)
    (___gmtime-r s date.body)
    date))

(def (date->seconds (d : Date))
  => :integer
  (___timegm d.body))
