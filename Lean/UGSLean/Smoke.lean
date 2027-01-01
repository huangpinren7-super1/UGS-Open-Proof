import Mathlib

/-!
# AnTT smoke-test port
AnTT source: UGS-Rattle/antt/src/Smoke.antt.
This is a syntax/build test, not a UGS theorem.
-/

namespace UGSLean

theorem addZeroRight (n : ℕ) : n + 0 = n := by
  simp

end UGSLean
