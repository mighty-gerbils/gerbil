;;; -*- Gerbil -*-
;;; Improper dotted call to a defdispatch-rule interface method must fail
;;; syntax expansion with a syntax error, matching original defrules behavior.
package: test

(import :std/interface)

(interface StrictAPI
  (ping (x : :fixnum)) => :fixnum)

(def (bad api)
  (StrictAPI-ping api 1 . 2))
