import UGSLean.PhotonReceiving
import Mathlib

/-!
# Paper III — conditional-expectation quotient and canonical photon lift
Formalization of the operator identities in Appendix H.1.  The source
disintegration and construction of the conditional expectation are kept as
separate inputs; this module proves the exact quotient/lift identities from
the isometric pullback, its adjoint identity, helicity unitary, and
Radon--Nikodym measure unitary.
-/ 

namespace UGSLean.PhotonHilbertQuotient

/-- Hilbert-space data for the conditional-expectation quotient.  The
conditional pullback is isometric, and its adjoint is a left inverse on the
base-space image.  The two unitary factors remain separate. -/
structure UGSPhotonConditionalExpectationQuotient
    (SourceHilbert PhotonHilbert StandardPhotonHilbert : Type*)
    [NormedAddCommGroup SourceHilbert] [InnerProductSpace ℂ SourceHilbert]
    [CompleteSpace SourceHilbert]
    [NormedAddCommGroup PhotonHilbert] [InnerProductSpace ℂ PhotonHilbert]
    [CompleteSpace PhotonHilbert]
    [NormedAddCommGroup StandardPhotonHilbert]
    [InnerProductSpace ℂ StandardPhotonHilbert]
    [CompleteSpace StandardPhotonHilbert] where
  helicityUnitary : SourceHilbert → SourceHilbert
  helicityUnitaryInverse : SourceHilbert → SourceHilbert
  helicityUnitaryLeftInverse :
    ∀ f, helicityUnitaryInverse (helicityUnitary f) = f
  helicityUnitaryRightInverse :
    ∀ f, helicityUnitary (helicityUnitaryInverse f) = f
  helicityUnitaryInverseIsometry :
    ∀ f, ‖helicityUnitaryInverse f‖ = ‖f‖

  conditionalPullback : PhotonHilbert → SourceHilbert
  conditionalPullbackAdjoint : SourceHilbert → PhotonHilbert
  conditionalPullbackIsometry :
    ∀ g, ‖conditionalPullback g‖ = ‖g‖
  conditionalAdjointIsLeftInverse :
    ∀ g, conditionalPullbackAdjoint (conditionalPullback g) = g

  radonNikodymMeasureUnitary : PhotonHilbert → StandardPhotonHilbert
  radonNikodymMeasureUnitaryInverse : StandardPhotonHilbert → PhotonHilbert
  radonNikodymUnitaryLeftInverse :
    ∀ g,
      radonNikodymMeasureUnitaryInverse (radonNikodymMeasureUnitary g) = g
  radonNikodymUnitaryRightInverse :
    ∀ psi,
      radonNikodymMeasureUnitary
        (radonNikodymMeasureUnitaryInverse psi) = psi
  radonNikodymInverseIsometry :
    ∀ psi, ‖radonNikodymMeasureUnitaryInverse psi‖ = ‖psi‖

def conditionalExpectationProjection
    {SourceHilbert PhotonHilbert StandardPhotonHilbert : Type*}
    [NormedAddCommGroup SourceHilbert] [InnerProductSpace ℂ SourceHilbert]
    [CompleteSpace SourceHilbert]
    [NormedAddCommGroup PhotonHilbert] [InnerProductSpace ℂ PhotonHilbert]
    [CompleteSpace PhotonHilbert]
    [NormedAddCommGroup StandardPhotonHilbert]
    [InnerProductSpace ℂ StandardPhotonHilbert]
    [CompleteSpace StandardPhotonHilbert]
    (H : UGSPhotonConditionalExpectationQuotient
      SourceHilbert PhotonHilbert StandardPhotonHilbert) :
    SourceHilbert → SourceHilbert :=
  fun f => H.conditionalPullback (H.conditionalPullbackAdjoint f)

def photonQuotientReadout
    {SourceHilbert PhotonHilbert StandardPhotonHilbert : Type*}
    [NormedAddCommGroup SourceHilbert] [InnerProductSpace ℂ SourceHilbert]
    [CompleteSpace SourceHilbert]
    [NormedAddCommGroup PhotonHilbert] [InnerProductSpace ℂ PhotonHilbert]
    [CompleteSpace PhotonHilbert]
    [NormedAddCommGroup StandardPhotonHilbert]
    [InnerProductSpace ℂ StandardPhotonHilbert]
    [CompleteSpace StandardPhotonHilbert]
    (H : UGSPhotonConditionalExpectationQuotient
      SourceHilbert PhotonHilbert StandardPhotonHilbert) :
    SourceHilbert → StandardPhotonHilbert :=
  fun f =>
    H.radonNikodymMeasureUnitary
      (H.conditionalPullbackAdjoint (H.helicityUnitary f))

def canonicalPhotonLift
    {SourceHilbert PhotonHilbert StandardPhotonHilbert : Type*}
    [NormedAddCommGroup SourceHilbert] [InnerProductSpace ℂ SourceHilbert]
    [CompleteSpace SourceHilbert]
    [NormedAddCommGroup PhotonHilbert] [InnerProductSpace ℂ PhotonHilbert]
    [CompleteSpace PhotonHilbert]
    [NormedAddCommGroup StandardPhotonHilbert]
    [InnerProductSpace ℂ StandardPhotonHilbert]
    [CompleteSpace StandardPhotonHilbert]
    (H : UGSPhotonConditionalExpectationQuotient
      SourceHilbert PhotonHilbert StandardPhotonHilbert) :
    StandardPhotonHilbert → SourceHilbert :=
  fun psi =>
    H.helicityUnitaryInverse
      (H.conditionalPullback
        (H.radonNikodymMeasureUnitaryInverse psi))

theorem conditionalExpectationProjection_idempotent
    {SourceHilbert PhotonHilbert StandardPhotonHilbert : Type*}
    [NormedAddCommGroup SourceHilbert] [InnerProductSpace ℂ SourceHilbert]
    [CompleteSpace SourceHilbert]
    [NormedAddCommGroup PhotonHilbert] [InnerProductSpace ℂ PhotonHilbert]
    [CompleteSpace PhotonHilbert]
    [NormedAddCommGroup StandardPhotonHilbert]
    [InnerProductSpace ℂ StandardPhotonHilbert]
    [CompleteSpace StandardPhotonHilbert]
    (H : UGSPhotonConditionalExpectationQuotient
      SourceHilbert PhotonHilbert StandardPhotonHilbert)
    (f : SourceHilbert) :
    conditionalExpectationProjection H
      (conditionalExpectationProjection H f) =
        conditionalExpectationProjection H f := by
  unfold conditionalExpectationProjection
  rw [H.conditionalAdjointIsLeftInverse]

/-- The exact H.1 right-inverse identity Q_kappa S_kappa = I. -/
theorem photonQuotientReadout_canonicalPhotonLift
    {SourceHilbert PhotonHilbert StandardPhotonHilbert : Type*}
    [NormedAddCommGroup SourceHilbert] [InnerProductSpace ℂ SourceHilbert]
    [CompleteSpace SourceHilbert]
    [NormedAddCommGroup PhotonHilbert] [InnerProductSpace ℂ PhotonHilbert]
    [CompleteSpace PhotonHilbert]
    [NormedAddCommGroup StandardPhotonHilbert]
    [InnerProductSpace ℂ StandardPhotonHilbert]
    [CompleteSpace StandardPhotonHilbert]
    (H : UGSPhotonConditionalExpectationQuotient
      SourceHilbert PhotonHilbert StandardPhotonHilbert)
    (psi : StandardPhotonHilbert) :
    photonQuotientReadout H (canonicalPhotonLift H psi) = psi := by
  unfold photonQuotientReadout canonicalPhotonLift
  rw [H.helicityUnitaryRightInverse]
  rw [H.conditionalAdjointIsLeftInverse]
  exact H.radonNikodymUnitaryRightInverse psi

theorem canonicalPhotonLift_isometry
    {SourceHilbert PhotonHilbert StandardPhotonHilbert : Type*}
    [NormedAddCommGroup SourceHilbert] [InnerProductSpace ℂ SourceHilbert]
    [CompleteSpace SourceHilbert]
    [NormedAddCommGroup PhotonHilbert] [InnerProductSpace ℂ PhotonHilbert]
    [CompleteSpace PhotonHilbert]
    [NormedAddCommGroup StandardPhotonHilbert]
    [InnerProductSpace ℂ StandardPhotonHilbert]
    [CompleteSpace StandardPhotonHilbert]
    (H : UGSPhotonConditionalExpectationQuotient
      SourceHilbert PhotonHilbert StandardPhotonHilbert)
    (psi : StandardPhotonHilbert) :
    ‖canonicalPhotonLift H psi‖ = ‖psi‖ := by
  unfold canonicalPhotonLift
  rw [H.helicityUnitaryInverseIsometry]
  rw [H.conditionalPullbackIsometry]
  exact H.radonNikodymInverseIsometry psi

end UGSLean.PhotonHilbertQuotient
