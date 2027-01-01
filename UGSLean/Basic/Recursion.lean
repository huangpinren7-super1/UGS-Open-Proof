import Mathlib

/-!
# Basic recursive state evolution

This module is only a Lean infrastructure smoke test. It does not claim to
formalize the full UGS transition system or any M1--M12 theorem.
-/

namespace UGSLean.Basic

variable {State : Type}

/-- Iterate a deterministic state transition a finite number of times. -/
def iterateState (step : State → State) (x : State) : ℕ → State
  | 0 => x
  | n + 1 => step (iterateState step x n)

@[simp]
theorem iterateState_zero (step : State → State) (x : State) :
    iterateState step x 0 = x := by
  rfl

@[simp]
theorem iterateState_succ (step : State → State) (x : State) (n : ℕ) :
    iterateState step x (n + 1) = step (iterateState step x n) := by
  rfl

end UGSLean.Basic
