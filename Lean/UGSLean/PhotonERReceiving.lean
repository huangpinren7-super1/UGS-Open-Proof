import UGSLean.PhotonHilbertQuotient
import Mathlib.MeasureTheory.Measure.Map

/-!
# Paper III — registered ER source-to-photon receiving
Formalization of the separate registered-root hypotheses H_ER^(R_star)
and H_Palm^(R_star), and the scoped conclusions of Theorems J.1--J.2.
These hypotheses are not promoted to complete-carrier statements.
-/ 

namespace UGSLean.PhotonERReceiving

open MeasureTheory

/-- Registered same-root ER source-response hypothesis H_ER^(R_star). -/
structure UGSPhotonERSameRootResponseHypothesis
    (RStarRoot OwnerGenealogy W2MotherSource OriginalDenominator
      ERSourceTangent PrimitiveVelocityResponse PalmCell HilbertState
      PhotonState : Type*)
    [MeasurableSpace PalmCell]
    [NormedAddCommGroup HilbertState] [NormedSpace ℝ HilbertState]
    [Zero PhotonState] where
  fixedRStarRoot : RStarRoot
  registeredStageCount : ℕ
  registeredStageCountIs101 : registeredStageCount = 101
  selectedDStarFixedPositionComponent : Set ERSourceTangent
  admittedERSameRootTangent : ERSourceTangent
  admittedERSameRootTangentInSelectedComponent :
    admittedERSameRootTangent ∈ selectedDStarFixedPositionComponent
  primitiveVelocityResponse :
    ERSourceTangent → PrimitiveVelocityResponse
  selectedPrimitiveVelocityResponse : PrimitiveVelocityResponse
  selectedResponseIsActualPrimitiveVelocityResponse :
    selectedPrimitiveVelocityResponse =
      primitiveVelocityResponse admittedERSameRootTangent

  palmSubcell : Set PalmCell
  palmMeasure : Measure PalmCell
  palmSubcellHasStrictlyPositiveMeasure : 0 < palmMeasure palmSubcell

  responseHilbertState : PrimitiveVelocityResponse → HilbertState
  selectedResponseHasFiniteNonzeroHilbertNorm :
    0 < ‖responseHilbertState selectedPrimitiveVelocityResponse‖
  transverseProjection : HilbertState → PhotonState
  selectedTransverseProjectionIsNonzero :
    transverseProjection
      (responseHilbertState selectedPrimitiveVelocityResponse) ≠ 0

  sourceW2MotherIdentity : ERSourceTangent → W2MotherSource
  responseW2MotherIdentity : PrimitiveVelocityResponse → W2MotherSource
  sameW2MotherSourceIdentity :
    responseW2MotherIdentity selectedPrimitiveVelocityResponse =
      sourceW2MotherIdentity admittedERSameRootTangent

  sourceOwnerGenealogy : ERSourceTangent → OwnerGenealogy
  responseOwnerGenealogy : PrimitiveVelocityResponse → OwnerGenealogy
  sameOwnerGenealogy :
    responseOwnerGenealogy selectedPrimitiveVelocityResponse =
      sourceOwnerGenealogy admittedERSameRootTangent

  sourceOriginalCompleteDenominator : ERSourceTangent → OriginalDenominator
  responseOriginalCompleteDenominator :
    PrimitiveVelocityResponse → OriginalDenominator
  sameOriginalCompleteDenominator :
    responseOriginalCompleteDenominator selectedPrimitiveVelocityResponse =
      sourceOriginalCompleteDenominator admittedERSameRootTangent

/-- Theorem J.1: the registered same-root ER tangent has a nonzero
transverse spin-one source response. -/
theorem registeredER_has_nonzero_transverse_spinOne
    {RStarRoot OwnerGenealogy W2MotherSource OriginalDenominator
      ERSourceTangent PrimitiveVelocityResponse PalmCell HilbertState
      PhotonState : Type*}
    [MeasurableSpace PalmCell]
    [NormedAddCommGroup HilbertState] [NormedSpace ℝ HilbertState]
    [Zero PhotonState]
    (H : UGSPhotonERSameRootResponseHypothesis RStarRoot OwnerGenealogy
      W2MotherSource OriginalDenominator ERSourceTangent
      PrimitiveVelocityResponse PalmCell HilbertState PhotonState) :
    H.transverseProjection
      (H.responseHilbertState H.selectedPrimitiveVelocityResponse) ≠ 0 :=
  H.selectedTransverseProjectionIsNonzero

/-- H_Palm^(R_star): the original conditional multiplicity spaces are
retained as a dependent family over momentum, with an embedding into the
actual conditional history fibers.  No one-dimensional multiplicity
assumption is imposed. -/
structure UGSPhotonPalmReceivingHypothesis
    (Momentum : Type*)
    (ConditionalMultiplicity ConditionalHistoryFiber : Momentum → Type*)
    (PhotonHilbert : Type*)
    (originalPhotonReadout :
      ∀ p, ConditionalHistoryFiber p → PhotonHilbert)
    [MeasurableSpace Momentum] [MeasurableSpace PhotonHilbert]
    [NormedAddCommGroup PhotonHilbert] [InnerProductSpace ℂ PhotonHilbert]
    [CompleteSpace PhotonHilbert] where
  multiplicityEmbedding :
    ∀ p, ConditionalMultiplicity p ↪ ConditionalHistoryFiber p

  ERRegisteredMomentum : Momentum
  ERConditionalHistorySection :
    ∀ p, ConditionalHistoryFiber p
  samePhotonReadout :
    ∀ p, ConditionalHistoryFiber p → PhotonHilbert
  samePhotonReadoutIsOriginal :
    ∀ p h, samePhotonReadout p h = originalPhotonReadout p h
  samePhotonReadoutMeasurable :
    Measurable (fun p => samePhotonReadout p (ERConditionalHistorySection p))
  ERConditionalMeanReadoutIsNonzero :
    originalPhotonReadout ERRegisteredMomentum
      (ERConditionalHistorySection ERRegisteredMomentum) ≠ 0

/-- Theorem J.2: the same photon readout receives the registered ER
conditional mean as a nonzero standard single-photon wave packet. -/
theorem registeredER_has_nonzero_singlePhotonWavePacket
    {Momentum : Type*}
    {ConditionalMultiplicity ConditionalHistoryFiber : Momentum → Type*}
    {PhotonHilbert : Type*}
    (originalPhotonReadout :
      ∀ p, ConditionalHistoryFiber p → PhotonHilbert)
    [MeasurableSpace Momentum] [MeasurableSpace PhotonHilbert]
    [NormedAddCommGroup PhotonHilbert] [InnerProductSpace ℂ PhotonHilbert]
    [CompleteSpace PhotonHilbert]
    (H : UGSPhotonPalmReceivingHypothesis Momentum ConditionalMultiplicity
      ConditionalHistoryFiber PhotonHilbert originalPhotonReadout) :
    originalPhotonReadout H.ERRegisteredMomentum
      (H.ERConditionalHistorySection H.ERRegisteredMomentum) ≠ 0 :=
  H.ERConditionalMeanReadoutIsNonzero

end UGSLean.PhotonERReceiving
