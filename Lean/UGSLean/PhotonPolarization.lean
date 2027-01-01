import UGSLean.PhotonMomentum

/-!
# Paper III — transverse photon polarization
Formalization start for Theorem 5.1 and Appendix F.  This file proves the
orthogonal longitudinal/transverse decomposition on each admitted unit
source direction.  The Maxwell null-screen identification and helicity
bundle are separate interfaces and are not identified by notation alone.
-/ 

namespace UGSLean.PhotonPolarization

open UGSLean.PhotonMomentum

abbrev SpatialVector := UGSLean.PhotonMomentum.SpatialVector

def euclideanDot (v w : SpatialVector) : ℝ :=
  ∑ i : Fin 3, v i * w i

def transverseProjection (n v : SpatialVector) : SpatialVector :=
  fun i => v i - euclideanDot v n * n i

def IsUnitDirection (n : SpatialVector) : Prop :=
  euclideanDot n n = 1

theorem transverseProjection_is_orthogonal
    (n v : SpatialVector) (hn : IsUnitDirection n) :
    euclideanDot (transverseProjection n v) n = 0 := by
  unfold euclideanDot transverseProjection IsUnitDirection at *
  let c := ∑ j : Fin 3, v j * n j
  calc
    (∑ i : Fin 3, (v i - c * n i) * n i)
        = ∑ i : Fin 3, (v i * n i - c * (n i * n i)) := by
            apply Finset.sum_congr rfl
            intro i hi
            ring
    _ = (∑ i : Fin 3, v i * n i) -
          (∑ i : Fin 3, c * (n i * n i)) := by
            rw [Finset.sum_sub_distrib]
    _ = (∑ i : Fin 3, v i * n i) -
          c * (∑ i : Fin 3, n i * n i) := by
            congr 1
            rw [← Finset.mul_sum]
    _ = 0 := by
          dsimp [c]
          rw [hn]
          ring

theorem transverse_longitudinal_decomposition
    (n v : SpatialVector) :
    v = fun i =>
      transverseProjection n v i + euclideanDot v n * n i := by
  funext i
  simp [transverseProjection]

theorem transverseProjection_idempotent
    (n v : SpatialVector) (hn : IsUnitDirection n) :
    transverseProjection n (transverseProjection n v) =
      transverseProjection n v := by
  have horth := transverseProjection_is_orthogonal n v hn
  funext i
  simp [transverseProjection, horth]

/-- The fixed-base-point transverse projector is the identity on
transverse vertical velocity variations.  This is the pointwise right-inverse
identity used in Paper III, Lemma 7.1; the Borel gluing across source charts
is a separate measure-theoretic step. -/
theorem transverseProjection_fixes_transverse_vector
    (n w : SpatialVector)
    (horth : euclideanDot w n = 0) :
    transverseProjection n w = w := by
  funext i
  simp [transverseProjection, horth]

theorem transverseProjection_kernel_iff_longitudinal
    (n v : SpatialVector) (hn : IsUnitDirection n) :
    (∀ i, transverseProjection n v i = 0) ↔
      ∃ a : ℝ, ∀ i, v i = a * n i := by
  constructor
  · intro hzero
    refine ⟨euclideanDot v n, ?_⟩
    intro i
    have hdecomp := transverse_longitudinal_decomposition n v
    have hi := congrFun hdecomp i
    rw [hzero i] at hi
    simpa using hi.symm
  · rintro ⟨a, ha⟩
    have hdot : euclideanDot v n = a := by
      unfold euclideanDot
      calc
        (∑ i : Fin 3, v i * n i)
            = ∑ i : Fin 3, (a * n i) * n i := by
                apply Finset.sum_congr rfl
                intro i hi
                rw [ha i]
        _ = ∑ i : Fin 3, a * (n i * n i) := by
              apply Finset.sum_congr rfl
              intro i hi
              ring
        _ = a * euclideanDot n n := by
              rw [euclideanDot]
              rw [← Finset.mul_sum]
        _ = a := by rw [hn]; ring
    intro i
    simp [transverseProjection, ha i, hdot]

end UGSLean.PhotonPolarization
