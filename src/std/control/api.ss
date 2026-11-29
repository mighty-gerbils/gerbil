;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Public API facade for :std/control (SRFI-226 Control, Algebraic Effects & Generators)

(import ./state
        ./prompt
        ./marks
        ./effect
        ./generator)
(export
  ;; SRFI-226 Prompt Tags & Delimited Prompts
  make-continuation-prompt-tag
  continuation-prompt-tag?
  default-continuation-prompt-tag
  call-with-continuation-prompt
  continuation-prompt-available?
  abort-current-continuation

  ;; SRFI-226 Continuation Barriers
  call-with-continuation-barrier

  ;; SRFI-226 Composable, Non-Composable & Atomic One-Shot Continuations
  call-with-composable-continuation
  call-with-non-composable-continuation
  call/1cc
  call-with-one-shot-composable-continuation
  call-in-continuation
  one-shot-continuation?
  one-shot-continuation-consumed?
  promote-one-shot-continuation!

  ;; SRFI-226 Continuation Marks
  with-continuation-mark
  call-with-continuation-mark
  current-continuation-marks
  continuation-marks
  continuation-mark-set?
  continuation-mark-set->list
  continuation-mark-set->list*
  continuation-mark-set-first
  call-with-immediate-continuation-mark

  ;; Delimited Control Sugar
  reset
  shift

  ;; Direct-Style Algebraic Effect Handlers (Koka tail fast path + OCaml-5 suspend + Lexa capabilities)
  make-effect
  effect?
  effect-name
  define-effect
  with-handler
  perform
  resume
  resume-multishot
  resume-with-thunk
  resume-with-exception
  effect-continuation?
  effect-capability?
  call-with-tail-capability
  call-with-suspend-capability
  perform-cap

  ;; Direct-Style Generators
  make-generator
  yield

  ;; Parallel Algebraic Effect & Dynamic-Thread Context Propagation
  capture-parallel-control-context
  call-with-parallel-control-context
  spawn/control

  ;; Internal macro expansion hooks for with-handler
  %make-handler-entry
  %call-with-handler-entries)
