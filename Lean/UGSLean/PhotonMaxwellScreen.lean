import UGSLean.PhotonPolarization
import Mathlib

/-!
# Paper III — Maxwell principal-symbol null-screen quotient
Pointwise algebraic formalization of Appendix G.1 in a standard null tetrad.
This is the principal-symbol physical-polarization quotient only; it does
not introduce Maxwell dynamics, an action, or a separate gauge-field theory.
-/ 

namespace UGSLean.PhotonMaxwellScreen

abbrev MinkowskiVector := Fin 4 → ℂ
abbrev ScreenVector := Fin 2 → ℂ

/-- Signature (-,+,+,+), matching k·l = -1 in Appendix G.1. -/
def minkowskiBilinear (a b : MinkowskiVector) : ℂ :=
  -(a 0 * b 0) + a 1 * b 1 + a 2 * b 2 + a 3 * b 3

def standardNullMomentum : MinkowskiVector :=
  fun i => if i = 0 then 1 else if i = 3 then 1 else 0

def standardNullComplement : MinkowskiVector :=
  fun i => if i = 0 then (1 / 2 : ℂ) else if i = 3 then (-1 / 2 : ℂ) else 0

def standardScreenCoordinates (a : MinkowskiVector) : ScreenVector :=
  fun j => if j = 0 then a 1 else a 2

def standardScreenLift (z : ScreenVector) : MinkowskiVector :=
  fun i => if i = 1 then z 0 else if i = 2 then z 1 else 0

def IsOrthogonalToStandardNull (a : MinkowskiVector) : Prop :=
  minkowskiBilinear standardNullMomentum a = 0

/-- Two null-transverse potential representatives are physically equivalent
exactly when they differ by a multiple of the null momentum. -/
def MaxwellGaugeEquivalent (a b : MinkowskiVector) : Prop :=
  ∃ alpha : ℂ,
    a = fun i => b i + alpha * standardNullMomentum i

theorem standardNullMomentum_is_null :
    minkowskiBilinear standardNullMomentum standardNullMomentum = 0 := by
  norm_num [minkowskiBilinear, standardNullMomentum]

theorem standardNullComplement_pairing :
    minkowskiBilinear standardNullMomentum standardNullComplement = -1 := by
  norm_num [minkowskiBilinear, standardNullMomentum, standardNullComplement]

theorem standardNullMomentum_components :
    standardNullMomentum 0 = 1 ∧
    standardNullMomentum 1 = 0 ∧
    standardNullMomentum 2 = 0 ∧
    standardNullMomentum 3 = 1 := by
  norm_num [standardNullMomentum]

theorem standardNullTransverse_decomposition
    (a : MinkowskiVector) (ha : IsOrthogonalToStandardNull a) :
    a = fun i =>
      standardScreenLift (standardScreenCoordinates a) i +
        a 0 * standardNullMomentum i := by
  have h30 : a 3 = a 0 := by
    have h := ha
    simp [IsOrthogonalToStandardNull, minkowskiBilinear,
      standardNullMomentum] at h
    linear_combination h
  funext i
  fin_cases i <;>
    simp [standardScreenLift, standardScreenCoordinates,
      standardNullMomentum, h30]

theorem standardScreenCoordinates_lift
    (z : ScreenVector) :
    standardScreenCoordinates (standardScreenLift z) = z := by
  funext j
  fin_cases j <;> simp [standardScreenCoordinates, standardScreenLift]

theorem screenCoordinates_invariant_under_Maxwell_gauge
    (a b : MinkowskiVector)
    (h : MaxwellGaugeEquivalent a b) :
    standardScreenCoordinates a = standardScreenCoordinates b := by
  rcases h with ⟨alpha, hab⟩
  rw [hab]
  funext j
  fin_cases j <;>
    simp [standardScreenCoordinates, standardNullMomentum]

/-- On k-perp, the two complex screen coordinates classify the exact
Maxwell gauge class.  The only discarded direction is C k. -/
theorem screenCoordinates_equal_iff_Maxwell_gauge
    (a b : MinkowskiVector)
    (ha : IsOrthogonalToStandardNull a)
    (hb : IsOrthogonalToStandardNull b) :
    standardScreenCoordinates a = standardScreenCoordinates b ↔
      MaxwellGaugeEquivalent a b := by
  constructor
  · intro hcoords
    have hdecompA := standardNullTransverse_decomposition a ha
    have hdecompB := standardNullTransverse_decomposition b hb
    refine ⟨a 0 - b 0, ?_⟩
    rw [hdecompA, hdecompB]
    funext i
    have h0 : standardScreenCoordinates a 0 =
        standardScreenCoordinates b 0 := congrFun hcoords 0
    have h1 : standardScreenCoordinates a 1 =
        standardScreenCoordinates b 1 := congrFun hcoords 1
    fin_cases i <;>
      simp [standardScreenLift, standardNullMomentum, h0, h1] <;>
      ring
  · exact screenCoordinates_invariant_under_Maxwell_gauge a b

end UGSLean.PhotonMaxwellScreen
