;;; -*- Gerbil -*-
;;; © vyzo
;;; time related OS provided functionality
(import ./error)
(export #t)

(cond-expand
  (,(compilation-target? C)
   (import :std/ffi)

   (def (current-system-time-coarse) => timeval
     (let (tv (make-timeval))
       (do-syscall (__gettimeofday tv))
       tv))

   (def (current-system-time-precise) => timespec
     (let (ts (make-timespec))
       (do-syscall (__clock_getrealtime ts))
       ts))

   (C-ffi-macrology)
   (C-include "<errno.h>"
              "<time.h>"
              "<sys/time.h>")
   (C-declare #<<END-C
/* macOS has clock_gettime since 10.12, and its headers define CLOCK_REALTIME since then */
static int gerbil_realtime (struct timespec *ts)
{
#ifdef CLOCK_REALTIME
  return clock_gettime (CLOCK_REALTIME, ts);
#else
  struct timeval tv;
  if (gettimeofday (&tv, NULL) < 0) return -1;
  ts->tv_sec = tv.tv_sec;
  ts->tv_nsec = tv.tv_usec * 1000;
  return 0;
#endif
}
END-C
)

   (def-C-struct timespec)
   (def-C-struct timeval)

   (def (timespec-tv_sec (ts : timespec))
     => :integer
     (___timespec-tv_sec ts.body))

   (def-C-lambda (___timespec-tv_sec (ts : scheme-object))
     => int64
     "___result = ___U8VECTOR_AS(struct timespec*,___ARG1)->tv_sec;")

   (def (timespec-tv_nsec (ts : timespec))
     => :integer
     (___timespec-tv_nsec ts.body))

   (def-C-lambda (___timespec-tv_nsec (ts : scheme-object))
     => long
     "___result = ___U8VECTOR_AS(struct timespec*,___ARG1)->tv_nsec;")

   (def (timeval-tv_sec (tv : timeval))
     => :integer
     (___timeval-tv_sec tv.body))

   (def-C-lambda (___timeval-tv_sec (tv : scheme-object))
     => int64
     "___result = ___U8VECTOR_AS(struct timeval*,___ARG1)->tv_sec;")

   (def (timeval-tv_usec (tv : timeval))
     => :integer
     (___timeval-tv_usec tv.body))

   (def-C-lambda (___timeval-tv_usec (tv : scheme-object))
     => long
     "___result = ___U8VECTOR_AS(struct timeval*,___ARG1)->tv_usec;")

   (def-C-syscall (__gettimeofday (result :- timeval))
     "gettimeofday(___arg1, NULL)")

   (def-C-syscall (__clock_getrealtime (result :- timespec))
     "gerbil_realtime(___arg1)"))
  (,(compilation-target? js)
   (defstruct timespec ((tv_sec :- :integer) (tv_nsec :- :integer))
     final: #t
     acyclic: #t)
   (defstruct timeval ((tv_sec :- :integer) (tv_usec :- :integer))
     final: #t
     acyclic: #t)

   (def (current-system-time-coarse) => timeval
     (milliseconds->time timeval 1e3
       (##inline-host-expression "new @Flonum@(Date.now())")))

   ;; not all engines have a performance object with the time it started at
   (def (current-system-time-precise) => timespec
     (milliseconds->time timespec 1e6
       (##inline-host-expression
        "new @Flonum@((globalThis.performance?.timeOrigin + globalThis.performance?.now()) || Date.now())")))

   (defrule (milliseconds->time make-time units-per-ms expr)
     (let* ((ms  (:- expr :flonum))
            (sec (flfloor (fl/ ms 1e3))))
       (make-time (inexact->exact sec)
                  (inexact->exact
                   (flfloor (fl* (fl- ms (fl* sec 1e3)) units-per-ms))))))))
