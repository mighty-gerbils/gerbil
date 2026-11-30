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
  continuation?
  non-composable-continuation?
  call-with-composable-continuation
  call-with-non-composable-continuation
  call/1cc
  call-with-one-shot-composable-continuation
  call-with-one-shot-non-composable-continuation
  call-in-continuation
  call-in
  return-to
  one-shot-continuation?
  one-shot-composable-continuation?
  one-shot-non-composable-continuation?
  one-shot-continuation-state
  one-shot-continuation-consumed?
  one-shot-continuation-promoted?
  promote-one-shot-continuation!
  ConsumedContinuationError
  ConsumedContinuationError?
  make-consumed-continuation-error
  consumed-continuation-error?
  consumed-continuation-error-message
  consumed-continuation-error-continuation

  ;; SRFI-226 Continuation Marks
  make-continuation-mark-key
  continuation-mark-key?
  with-continuation-mark
  with-continuation-marks
  call-with-continuation-mark
  call-with-continuation-marks
  current-continuation-marks
  continuation-marks
  continuation-mark-set?
  continuation-mark-set->list
  continuation-mark-set->list*
  continuation-mark-set-first
  continuation-mark-set->iterator
  call-with-immediate-continuation-mark

  ;; Delimited Control Sugar
  unwind-protect
  reset
  shift
  reset-at
  shift-at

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
