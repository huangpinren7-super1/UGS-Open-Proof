import Mathlib

/-!
# Paper III — source-generated photon momentum
Formalization start for Paper III, Theorems 4.1 and E.1--E.2.
The fixed parent/owner fiber is kept distinct from the complete source-history
carrier: this file formalizes the fiberwise kinematics and null-cone image,
not global injectivity or the pushforward measure theorem.
-/ 

namespace UGSLean.PhotonMomentum

abbrev SpatialVector := Fin 3 → ℝ

def spatialNormSq (v : SpatialVector) : ℝ :=
  ∑ i : Fin 3, (v i) ^ 2

/-- Fixed birth-parent/owner data on the original admitted fiber. -/
structure FixedParentOwnerFiber where
  mass : ℝ
  radius : ℝ
  centreVelocity : SpatialVector
  massPositive : 0 < mass
  radiusPositive : 0 < radius

/-- Polar coordinates for an admitted primitive velocity relative to its
fixed birth-parent centre.  The open-ball condition is exactly
0 < ρ < r_s; the angular variable is a unit vector in the original
three-dimensional primitive-velocity space. -/
structure AdmittedPrimitiveVelocity (fiber : FixedParentOwnerFiber) where
  radius : ℝ
  direction : SpatialVector
  radiusPositive : 0 < radius
  radiusBelowParentRadius : radius < fiber.radius
  directionUnit : spatialNormSq direction = 1

def primitiveVelocity
    (fiber : FixedParentOwnerFiber)
    (v : AdmittedPrimitiveVelocity fiber) : SpatialVector :=
  fun i => fiber.centreVelocity i + v.radius * v.direction i

def sourceRadialFrequency
    (fiber : FixedParentOwnerFiber) (rho : ℝ) : ℝ :=
  fiber.mass * rho / Real.sqrt (fiber.radius ^ 2 - rho ^ 2)

/-- The observer-adapted future null momentum on a fixed parent/owner fiber.
The spatial direction is unchanged; only its radial scale is transformed. -/
/-- The explicit inverse radial coordinate from Theorem E.2. -/
def sourceRadiusFromFrequency
    (fiber : FixedParentOwnerFiber) (omega : ℝ) : ℝ :=
  fiber.radius * omega / Real.sqrt (fiber.mass ^ 2 + omega ^ 2)

/-- The forward and inverse radial coordinates agree on the original
punctured open velocity ball. -/
theorem sourceRadiusFromFrequency_sourceRadialFrequency
    (fiber : FixedParentOwnerFiber) (rho : ℝ)
    (rhoPositive : 0 < rho) (rhoBelowRadius : rho < fiber.radius) :
    sourceRadiusFromFrequency fiber
      (sourceRadialFrequency fiber rho) = rho := by
  have hA : 0 < fiber.radius ^ 2 - rho ^ 2 := by
    nlinarith [fiber.radiusPositive, rhoPositive, rhoBelowRadius]
  have hsqrtPos :
      0 < Real.sqrt (fiber.radius ^ 2 - rho ^ 2) :=
    Real.sqrt_pos.2 hA
  have hsqrtSq :
      (Real.sqrt (fiber.radius ^ 2 - rho ^ 2)) ^ 2 =
        fiber.radius ^ 2 - rho ^ 2 :=
    Real.sq_sqrt (le_of_lt hA)
  have hmassNe : fiber.mass ≠ 0 := ne_of_gt fiber.massPositive
  have hradiusNe : fiber.radius ≠ 0 := ne_of_gt fiber.radiusPositive
  have hrootNonneg :
      0 ≤ fiber.mass ^ 2 +
        (sourceRadialFrequency fiber rho) ^ 2 := by
    positivity
  have hrootSq :
      (Real.sqrt (fiber.mass ^ 2 +
        (sourceRadialFrequency fiber rho) ^ 2)) ^ 2 =
        (fiber.mass * fiber.radius /
          Real.sqrt (fiber.radius ^ 2 - rho ^ 2)) ^ 2 := by
    rw [Real.sq_sqrt hrootNonneg, div_pow, hsqrtSq]
    unfold sourceRadialFrequency
    rw [div_pow, hsqrtSq]
    field_simp [ne_of_gt hA]
    ring
  have hrootPos :
      0 < Real.sqrt (fiber.mass ^ 2 +
        (sourceRadialFrequency fiber rho) ^ 2) :=
    Real.sqrt_pos.2 (by positivity)
  have htargetPos :
      0 < fiber.mass * fiber.radius /
        Real.sqrt (fiber.radius ^ 2 - rho ^ 2) :=
    div_pos (mul_pos fiber.massPositive fiber.radiusPositive) hsqrtPos
  have hroot :
      Real.sqrt (fiber.mass ^ 2 +
        (sourceRadialFrequency fiber rho) ^ 2) =
        fiber.mass * fiber.radius /
          Real.sqrt (fiber.radius ^ 2 - rho ^ 2) := by
    nlinarith [hrootSq]
  unfold sourceRadiusFromFrequency
  rw [hroot]
  unfold sourceRadialFrequency
  field_simp [ne_of_gt hsqrtPos, hmassNe, hradiusNe]
  <;> ring

def sourceMomentum
    (fiber : FixedParentOwnerFiber)
    (v : AdmittedPrimitiveVelocity fiber) : ℝ × SpatialVector :=
  let omega := sourceRadialFrequency fiber v.radius
  (omega, fun i => omega * v.direction i)

def IsFutureNonzeroNullMomentum (p : ℝ × SpatialVector) : Prop :=
  0 < p.1 ∧ spatialNormSq p.2 = p.1 ^ 2

theorem sourceRadialFrequency_positive
    (fiber : FixedParentOwnerFiber)
    (v : AdmittedPrimitiveVelocity fiber) :
    0 < sourceRadialFrequency fiber v.radius := by
  have hrad : 0 < fiber.radius ^ 2 - v.radius ^ 2 := by
    nlinarith [fiber.radiusPositive, v.radiusPositive,
      v.radiusBelowParentRadius]
  have hsqrt : 0 < Real.sqrt (fiber.radius ^ 2 - v.radius ^ 2) :=
    Real.sqrt_pos.2 hrad
  unfold sourceRadialFrequency
  exact div_pos (mul_pos fiber.massPositive v.radiusPositive) hsqrt

theorem sourceMomentum_spatial_norm
    (fiber : FixedParentOwnerFiber)
    (v : AdmittedPrimitiveVelocity fiber) :
    spatialNormSq (sourceMomentum fiber v).2 =
      (sourceMomentum fiber v).1 ^ 2 := by
  dsimp [sourceMomentum, spatialNormSq]
  calc
    (∑ i : Fin 3,
        (sourceRadialFrequency fiber v.radius * v.direction i) ^ 2)
        =
      ∑ i : Fin 3,
        (sourceRadialFrequency fiber v.radius) ^ 2 * (v.direction i) ^ 2 := by
          simp [mul_pow]
    _ = (sourceRadialFrequency fiber v.radius) ^ 2 *
          ∑ i : Fin 3, (v.direction i) ^ 2 := by
          rw [← Finset.mul_sum]
    _ = (sourceRadialFrequency fiber v.radius) ^ 2 := by
          rw [v.directionUnit]
          ring

theorem sourceMomentum_is_future_nonzero_null
    (fiber : FixedParentOwnerFiber)
    (v : AdmittedPrimitiveVelocity fiber) :
    IsFutureNonzeroNullMomentum (sourceMomentum fiber v) := by
  constructor
  · exact sourceRadialFrequency_positive fiber v
  · exact sourceMomentum_spatial_norm fiber v

theorem primitiveVelocity_recovers_parent_relative_radius
    (fiber : FixedParentOwnerFiber)
    (v : AdmittedPrimitiveVelocity fiber) :
    spatialNormSq
      (fun i => primitiveVelocity fiber v i - fiber.centreVelocity i) =
        v.radius ^ 2 := by
  have hcomponent :
      ∀ i : Fin 3,
        primitiveVelocity fiber v i - fiber.centreVelocity i =
          v.radius * v.direction i := by
    intro i
    simp [primitiveVelocity]
    ring
  unfold spatialNormSq
  simp_rw [hcomponent]
  calc
    (∑ i : Fin 3, (v.radius * v.direction i) ^ 2)
        = v.radius ^ 2 * ∑ i : Fin 3, (v.direction i) ^ 2 := by
          simp [mul_pow, ← Finset.mul_sum]
    _ = v.radius ^ 2 := by rw [v.directionUnit]

end UGSLean.PhotonMomentum
