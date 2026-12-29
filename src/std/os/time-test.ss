;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; tests for std/os/time
(import :std/test
        ./time)
(export time-test)

(def time-test
  (test-suite "test :std/os/time"
    (test-case "both clocks give the time of day"
      (let* ((before  (##current-time-point))
             (coarse  (current-system-time-coarse))
             (precise (current-system-time-precise))
             (after   (##current-time-point))
             ;; a second more on both sides, for a clock that is set or rounded
             (now?    (lambda (seconds) (<= (- before 1) seconds (+ after 1)))))
        (check (timeval-tv_sec coarse) ? now?)
        (check (timespec-tv_sec precise) ? now?)
        (check (timeval-tv_usec coarse) ? (lambda (n) (<= 0 n 999999)))
        (check (timespec-tv_nsec precise) ? (lambda (n) (<= 0 n 999999999)))))))
