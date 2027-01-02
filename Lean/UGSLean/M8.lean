import Mathlib
import UGSLean.DRA03H
import UGSLean.MInterfaces
import UGSLean.Source

/-!
# M8 — original H1–H5, same-carrier bounded multiplier action and amplitudes
AnTT port: UGS-Rattle/antt/src/M8.antt
The complete-history associator/pentagon and certified rotation/R1 phase
structures are reused; R1 data are not promoted to an all-arrow phase lift.
-/

namespace UGSLean.M8

open UGSLean.Source UGSLean.DRA03H UGSLean.MInterfaces

universe uS uC uB uT uF uOmega uJ uL uConn uA uLift uR
universe uAlg uComp uHilbert uX uArrow uRR uU uZ uP uPentagon

structure UGSM8OriginalH1H5
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Cut : Type uC) (cut : Cut)
    (CommonReducedBase CommonReducedTangent FisherForm M6ReducedSymplecticForm
      CompatiblePolarization PrequantumLine PrequantumConnection
      AdmittedArrow ConnectionPreservingLift Receipt : Type*) where
  commonReducedBase : CommonReducedBase
  commonReducedTangent : CommonReducedTangent
  H1CompleteSourceFisherForm : FisherForm
  H1PositiveFisherReceipt : Receipt
  H2SameSourcePH02DistributionIdentity : Receipt
  H3SameSourceOnShellPHADM6Receiving : Receipt
  H4SameTangentFisherM6Polarization : CompatiblePolarization
  H4PositiveMetricAndNondegenerateSymplecticReceipt : Receipt
  H5RelativeIntegralityReceipt : Receipt
  H5PrequantumLine : PrequantumLine
  H5PrequantumConnection : PrequantumConnection
  H5ConnectionPreservingLift : AdmittedArrow → ConnectionPreservingLift
  H5LiftPreservesComposition : Receipt
  H5NormalizedU1ComparisonCocycle : Receipt

structure UGSM8OriginalBoundedMultiplierAction
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Cut : Type uC) (cut : Cut)
    (AdmittedCutStarAlgebra L2TauCompletion : Type*)
    (L2Norm : L2TauCompletion → ℝ) (Receipt : Type*)
    (multiply : AdmittedCutStarAlgebra → AdmittedCutStarAlgebra → AdmittedCutStarAlgebra)
    (dagger : AdmittedCutStarAlgebra → AdmittedCutStarAlgebra)
    (unit : AdmittedCutStarAlgebra)
    (coreEmbedding : AdmittedCutStarAlgebra → L2TauCompletion) where
  l2CompletionObject : L2TauCompletion
  leftRightActionsAreBounded : Prop
  leftRightActionsAreBoundedReceipt : leftRightActionsAreBounded
  H1H5CommonReducedDomainBoundedMultiplierReceipt : Receipt
  M8LineSectionSameCutMultiplierReceipt : Receipt
  originalMultiplierNorm : AdmittedCutStarAlgebra → ℝ
  originalMultiplierNormNonnegative :
    ∀ a, 0 ≤ originalMultiplierNorm a
  originalStarOrderBound : Receipt
  leftMultiplication :
    AdmittedCutStarAlgebra → L2TauCompletion → L2TauCompletion
  rightMultiplication :
    AdmittedCutStarAlgebra → L2TauCompletion → L2TauCompletion
  leftActionAgreesWithCutProduct :
    ∀ a x, leftMultiplication a (coreEmbedding x) = coreEmbedding (multiply a x)
  rightActionAgreesWithCutProduct :
    ∀ a x, rightMultiplication a (coreEmbedding x) = coreEmbedding (multiply x a)
  leftActionOperatorNormBound :
    ∀ a x, L2Norm (leftMultiplication a x) ≤ originalMultiplierNorm a * L2Norm x
  rightActionOperatorNormBound :
    ∀ a x, L2Norm (rightMultiplication a x) ≤ originalMultiplierNorm a * L2Norm x
  adjointActionMatchesOriginalDagger : Receipt
  boundedInsertionsAreOriginalAdmittedInsertions : Receipt
  noGeneralL2NormBoundAssumed : Receipt

structure UGSM8SameCarrierHilbertReadout
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Cut : Type uC) (cut : Cut)
    (L2TauCompletion PhysicalHilbert Receipt : Type*) where
  existingPhysicalHilbert : PhysicalHilbert
  faithfulSameCarrierReadout : L2TauCompletion → PhysicalHilbert
  readoutIsometryAndFaithfulness : Receipt
  M8LineSectionMultiplicationIntertwining : Receipt


/-!
## Transport of the original bounded M8 multipliers to the same-carrier Hilbert space

The original M8 multiplier operators are first defined on the original
\(L^2(\tau_L)\) completion.  This adapter retains those very operators,
uses the same-carrier Hilbert readout as a linear isometry, and derives
continuous-linear operators on the physical Hilbert space.  It does not
replace the M8 multiplier norm estimate or enlarge its admitted cut domain.
-/

/-- The exact M8-to-Hilbert transport data needed to realize the original
bounded left/right multipliers as continuous-linear operators on the
existing same-carrier physical Hilbert space.  Additivity and scalar
homogeneity are stated as equations for the actual M8 multiplication maps;
the norm identity identifies the supplied M8 L2 norm with the Hilbert norm.
-/
structure UGSM8BoundedMultiplierHilbertTransport
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Cut : Type uC) (cut : Cut)
    (AdmittedCutStarAlgebra L2TauCompletion : Type*)
    (L2Norm : L2TauCompletion → ℝ) (MultiplierReceipt : Type*)
    (multiply : AdmittedCutStarAlgebra → AdmittedCutStarAlgebra → AdmittedCutStarAlgebra)
    (dagger : AdmittedCutStarAlgebra → AdmittedCutStarAlgebra)
    (unit : AdmittedCutStarAlgebra)
    (coreEmbedding : AdmittedCutStarAlgebra → L2TauCompletion)
    (PhysicalHilbert HilbertReadoutReceipt : Type*)
    (multipliers :
      UGSM8OriginalBoundedMultiplierAction SourceToken source Cut cut
        AdmittedCutStarAlgebra L2TauCompletion L2Norm MultiplierReceipt
        multiply dagger unit coreEmbedding)
    (readout :
      UGSM8SameCarrierHilbertReadout SourceToken source Cut cut
        L2TauCompletion PhysicalHilbert HilbertReadoutReceipt)
    [NormedAddCommGroup L2TauCompletion]
    [InnerProductSpace ℂ L2TauCompletion]
    [NormedAddCommGroup PhysicalHilbert]
    [InnerProductSpace ℂ PhysicalHilbert] where
  readoutIsometry : L2TauCompletion ≃ₗᵢ[ℂ] PhysicalHilbert
  readoutIsometryIsExistingReadout :
    ∀ x, readoutIsometry x = readout.faithfulSameCarrierReadout x
  L2NormIsHilbertNorm : ∀ x, L2Norm x = ‖x‖
  leftMultiplicationAdditive :
    ∀ a x y,
      multipliers.leftMultiplication a (x + y) =
        multipliers.leftMultiplication a x +
          multipliers.leftMultiplication a y
  leftMultiplicationSmul :
    ∀ a (c : ℂ) x,
      multipliers.leftMultiplication a (c • x) =
        c • multipliers.leftMultiplication a x
  rightMultiplicationAdditive :
    ∀ a x y,
      multipliers.rightMultiplication a (x + y) =
        multipliers.rightMultiplication a x +
          multipliers.rightMultiplication a y
  rightMultiplicationSmul :
    ∀ a (c : ℂ) x,
      multipliers.rightMultiplication a (c • x) =
        c • multipliers.rightMultiplication a x

namespace UGSM8BoundedMultiplierHilbertTransport

variable
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {Cut : Type uC} {cut : Cut}
    {AdmittedCutStarAlgebra L2TauCompletion : Type*}
    {L2Norm : L2TauCompletion → ℝ} {MultiplierReceipt : Type*}
    {multiply : AdmittedCutStarAlgebra → AdmittedCutStarAlgebra → AdmittedCutStarAlgebra}
    {dagger : AdmittedCutStarAlgebra → AdmittedCutStarAlgebra}
    {unit : AdmittedCutStarAlgebra}
    {coreEmbedding : AdmittedCutStarAlgebra → L2TauCompletion}
    {PhysicalHilbert HilbertReadoutReceipt : Type*}
    {multipliers :
      UGSM8OriginalBoundedMultiplierAction SourceToken source Cut cut
        AdmittedCutStarAlgebra L2TauCompletion L2Norm MultiplierReceipt
        multiply dagger unit coreEmbedding}
    {readout :
      UGSM8SameCarrierHilbertReadout SourceToken source Cut cut
        L2TauCompletion PhysicalHilbert HilbertReadoutReceipt}
    [NormedAddCommGroup L2TauCompletion]
    [InnerProductSpace ℂ L2TauCompletion]
    [NormedAddCommGroup PhysicalHilbert]
    [InnerProductSpace ℂ PhysicalHilbert]
    (transport :
      UGSM8BoundedMultiplierHilbertTransport SourceToken source Cut cut
        AdmittedCutStarAlgebra L2TauCompletion L2Norm MultiplierReceipt
        multiply dagger unit coreEmbedding PhysicalHilbert
        HilbertReadoutReceipt multipliers readout)

/-- The original left multiplication, now exposed as a complex-linear map
on the original L2 completion. -/
def leftMultiplicationLinearMap (a : AdmittedCutStarAlgebra) :
    L2TauCompletion →ₗ[ℂ] L2TauCompletion where
  toFun := transport.multipliers.leftMultiplication a
  map_add' := transport.leftMultiplicationAdditive a
  map_smul' := transport.leftMultiplicationSmul a

/-- The original right multiplication, as a complex-linear map. -/
def rightMultiplicationLinearMap (a : AdmittedCutStarAlgebra) :
    L2TauCompletion →ₗ[ℂ] L2TauCompletion where
  toFun := transport.multipliers.rightMultiplication a
  map_add' := transport.rightMultiplicationAdditive a
  map_smul' := transport.rightMultiplicationSmul a

/-- The original M8 left multiplier is continuous with its original
multiplier-norm bound. -/
noncomputable def leftMultiplicationContinuousLinearMap
    (a : AdmittedCutStarAlgebra) :
    L2TauCompletion →L[ℂ] L2TauCompletion :=
  (leftMultiplicationLinearMap transport a).mkContinuous
    (transport.multipliers.originalMultiplierNorm a) (by
      intro x
      calc
        ‖transport.multipliers.leftMultiplication a x‖ =
            transport.multipliers.L2Norm
              (transport.multipliers.leftMultiplication a x) :=
          (transport.L2NormIsHilbertNorm _).symm
        _ ≤ transport.multipliers.originalMultiplierNorm a *
              transport.multipliers.L2Norm x :=
          transport.multipliers.leftActionOperatorNormBound a x
        _ = transport.multipliers.originalMultiplierNorm a * ‖x‖ := by
          rw [transport.L2NormIsHilbertNorm x])

/-- The original M8 right multiplier is continuous with its original
multiplier-norm bound. -/
noncomputable def rightMultiplicationContinuousLinearMap
    (a : AdmittedCutStarAlgebra) :
    L2TauCompletion →L[ℂ] L2TauCompletion :=
  (rightMultiplicationLinearMap transport a).mkContinuous
    (transport.multipliers.originalMultiplierNorm a) (by
      intro x
      calc
        ‖transport.multipliers.rightMultiplication a x‖ =
            transport.multipliers.L2Norm
              (transport.multipliers.rightMultiplication a x) :=
          (transport.L2NormIsHilbertNorm _).symm
        _ ≤ transport.multipliers.originalMultiplierNorm a *
              transport.multipliers.L2Norm x :=
          transport.multipliers.rightActionOperatorNormBound a x
        _ = transport.multipliers.originalMultiplierNorm a * ‖x‖ := by
          rw [transport.L2NormIsHilbertNorm x])

/-- Conjugate the original M8 left multiplier by the same-carrier readout
isometry.  The output acts on the exact Hilbert carrier used by M9. -/
noncomputable def leftActionOnHilbert
    (a : AdmittedCutStarAlgebra) :
    PhysicalHilbert →L[ℂ] PhysicalHilbert :=
  transport.readoutIsometry.toContinuousLinearEquiv.toContinuousLinearMap.comp
    ((leftMultiplicationContinuousLinearMap transport a).comp
      transport.readoutIsometry.symm.toContinuousLinearEquiv.toContinuousLinearMap)

/-- Conjugate the original M8 right multiplier by the same-carrier readout
isometry. -/
noncomputable def rightActionOnHilbert
    (a : AdmittedCutStarAlgebra) :
    PhysicalHilbert →L[ℂ] PhysicalHilbert :=
  transport.readoutIsometry.toContinuousLinearEquiv.toContinuousLinearMap.comp
    ((rightMultiplicationContinuousLinearMap transport a).comp
      transport.readoutIsometry.symm.toContinuousLinearEquiv.toContinuousLinearMap)

/-- The left Hilbert action is exactly the original L2 action transported
through the actual M8 same-carrier readout. -/
theorem leftActionOnHilbert_intertwinesReadout
    (a : AdmittedCutStarAlgebra) (x : L2TauCompletion) :
    leftActionOnHilbert transport a
        (transport.readout.faithfulSameCarrierReadout x) =
      transport.readout.faithfulSameCarrierReadout
        (transport.multipliers.leftMultiplication a x) := by
  rw [← transport.readoutIsometryIsExistingReadout x]
  simp [leftActionOnHilbert, leftMultiplicationContinuousLinearMap,
    leftMultiplicationLinearMap]

/-- The right Hilbert action is exactly the original L2 action transported
through the actual M8 same-carrier readout. -/
theorem rightActionOnHilbert_intertwinesReadout
    (a : AdmittedCutStarAlgebra) (x : L2TauCompletion) :
    rightActionOnHilbert transport a
        (transport.readout.faithfulSameCarrierReadout x) =
      transport.readout.faithfulSameCarrierReadout
        (transport.multipliers.rightMultiplication a x) := by
  rw [← transport.readoutIsometryIsExistingReadout x]
  simp [rightActionOnHilbert, rightMultiplicationContinuousLinearMap,
    rightMultiplicationLinearMap]

end UGSM8BoundedMultiplierHilbertTransport


structure UGSM8OriginalAmplitudeData
    (CompleteState : Type uX)
    (AdmittedArrow : CompleteState → CompleteState → Type uArrow)
    (UnitaryMap Amplitude AmplitudeReceipt : Type*)
    (RotationR1Arrow : CompleteState → CompleteState → Type uRR) where
  unitaryAction : (x y : CompleteState) → AdmittedArrow x y → UnitaryMap
  amplitude :
    (x y z : CompleteState) →
      AdmittedArrow x y → AdmittedArrow y z → Amplitude
  originalH1H5CommonReducedDomainReceipt : AmplitudeReceipt
  sourcePreservingDiffeomorphismNaturality : AmplitudeReceipt
  cutGluingPhaseLineNaturality : AmplitudeReceipt
  correspondenceAssociatorAndPentagon : AmplitudeReceipt
  rotationR1ArrowEmbedding :
    ∀ x y, RotationR1Arrow x y → AdmittedArrow x y
  rotationR1PhaseNaturality : AmplitudeReceipt

def ugsM8OriginalAmplitudeOfH1H5
    (CompleteState : Type uX)
    (AdmittedArrow : CompleteState → CompleteState → Type uArrow)
    (RotationR1Arrow : CompleteState → CompleteState → Type uRR)
    (PhaseLine UnitaryMap Amplitude AmplitudeReceipt PhaseScalar : Type*)
    (PentagonCoherence :
      (x y z w v : CompleteState) →
      AdmittedArrow x y → AdmittedArrow y z →
      AdmittedArrow z w → AdmittedArrow w v → Type uPentagon)
    (historyCorrespondence :
      UGSCompleteHistoryCorrespondenceSystem CompleteState AdmittedArrow
        PentagonCoherence)
    (rotationR1Phase :
      UGSRotationR1PhaseInterface CompleteState RotationR1Arrow
        PhaseLine PhaseScalar)
    (amplitudeData : UGSM8OriginalAmplitudeData CompleteState AdmittedArrow
      UnitaryMap Amplitude AmplitudeReceipt RotationR1Arrow) :
    UGSM8AdmittedAmplitudeCorrespondence CompleteState AdmittedArrow
      RotationR1Arrow PhaseLine UnitaryMap Amplitude AmplitudeReceipt
      PhaseScalar PentagonCoherence historyCorrespondence rotationR1Phase :=
  { unitaryAction := amplitudeData.unitaryAction
    amplitude := amplitudeData.amplitude
    originalH1H5CommonReducedDomainReceipt :=
      amplitudeData.originalH1H5CommonReducedDomainReceipt
    sourcePreservingDiffeomorphismNaturality :=
      amplitudeData.sourcePreservingDiffeomorphismNaturality
    cutGluingPhaseLineNaturality := amplitudeData.cutGluingPhaseLineNaturality
    correspondenceAssociatorAndPentagon := amplitudeData.correspondenceAssociatorAndPentagon
    rotationR1ArrowEmbedded := amplitudeData.rotationR1ArrowEmbedding
    rotationR1PhaseNaturalityReceipt := amplitudeData.rotationR1PhaseNaturality }

/-- Chapter-10 receiving bundle keeps H1–H5, the original bounded
multipliers, same-carrier physical Hilbert readout and admitted-arrow
amplitude correspondence together on one source/cut. -/
structure UGSM8Chapter10OriginalTheoremWitness
    (H1H5 BoundedMultipliers HilbertReadout AmplitudeCorrespondence Receipt : Type*) where
  originalH1H5CommonDomain : H1H5
  originalBoundedLeftRightMultiplierAction : BoundedMultipliers
  sameSourceCutPhysicalHilbertReadout : HilbertReadout
  originalAdmittedArrowAmplitudeCorrespondence : AmplitudeCorrespondence
  H1H5IsAmplitudeTheoremCommonDomain : Receipt
  multiplierActionUsesOriginalH1H5CutDomain : Receipt
  multiplierActionUsesSameL2Completion : Receipt
  lineSectionMultiplicationIntertwinesSameCutReadout : Receipt
  R1PhaseNotPromotedBeyondAdmittedArrowDomain : Receipt


/-!
## Original Theorem 8.1 and amplitude-naturality statement layer

This layer keeps the original admitted arrow/cut domain and distinguishes
source disintegration, geometric boundary receiving and quantum phase
sewing.  It is declaration-only and does not instantiate H1–H5.
-/

/-- Four original M8 amplitude invariances on the admitted common domain. -/
structure UGSM8OriginalCutAndAmplitudeNaturality
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Cut CompleteState : Type*)
    (AdmittedDiffeomorphism AdmittedCutChange AdmittedGluing
      AdmittedBoundaryChartFrame : Type*)
    (Amplitude IdentityResolution MultiCutError : Type*) where
  admittedDiffeomorphismAction :
    AdmittedDiffeomorphism → CompleteState → CompleteState
  admittedCutChange : AdmittedCutChange → Cut → Cut
  gluingReassociationAction : AdmittedGluing → AdmittedGluing
  admittedBoundaryChartFrameAction :
    AdmittedBoundaryChartFrame → CompleteState → CompleteState
  boundaryFrameRepresentative : AdmittedBoundaryChartFrame → AdmittedBoundaryChartFrame
  amplitude : CompleteState → Amplitude
  cutAmplitude : Cut → Amplitude
  gluingAmplitude : AdmittedGluing → Amplitude
  boundaryFrameAmplitude : AdmittedBoundaryChartFrame → Amplitude
  identityResolution : Cut → IdentityResolution
  identityResolutionIsAbsolutelyConvergent : Prop
  finiteMultiCutProjectionRestorationEstimate : MultiCutError
  admittedDiffeomorphismAmplitudeInvariance :
    ∀ arrow state,
      amplitude (admittedDiffeomorphismAction arrow state) = amplitude state
  homologousCutLocationAmplitudeInvariance :
    ∀ cutChange cut,
      cutAmplitude (admittedCutChange cutChange cut) = cutAmplitude cut
  gluingReparenthesizationAmplitudeInvariance :
    ∀ gluing,
      gluingAmplitude (gluingReassociationAction gluing) = gluingAmplitude gluing
  boundaryChartFrameRepresentativeInvariance :
    ∀ frame,
      boundaryFrameAmplitude (boundaryFrameRepresentative frame) =
        boundaryFrameAmplitude frame
  allInvariancesUseSameAdmittedCommonDomain : Prop
  sourceIdentityOwnerHistoryAndDenominatorRNNaturality : Prop
  geometricBoundaryReceivingIsNotInformationHistoryBoundary : Prop
  R3IsDirectedStateUpdateNotInvertibleArrow : Prop
  phaseLiftIsRestrictedToOriginalAdmittedArrowDomain : Prop
  noAdditionalCanonicalRootOrInstanceGate : Prop

/-- Statement form of the original five-hypothesis M8 theorem. -/
structure UGSM8OriginalTheorem81Statement
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Cut : Type uC) (cut : Cut)
    (OriginalH1H5 OriginalAmplitudeNaturality : Type*) where
  originalH1H5 : OriginalH1H5
  originalAmplitudeNaturality : OriginalAmplitudeNaturality
  H1CompleteSourceFisherForm : Prop
  H2SameSourcePH02DistributionIdentity : Prop
  H3SameRootOnShellPHADM6Receiving : Prop
  H4SameReducedTangentFisherSymplecticPolarization : Prop
  H5RelativeIntegralityPrequantumLineAndAdmittedLift : Prop
  H1ThroughH5ImplyOriginalM8AmplitudeConclusion : Prop
  originalAdmittedGroupoidScopePreserved : Prop
  noExtraInstanceOrCanonicalRootRequirement : Prop


/-- The literal H1--H5 premise bundle, expressed from the data carried by
the original same-source/same-cut package. This names the hypotheses rather
than leaving them as five unrelated proposition placeholders. -/
def UGSM8OriginalH1H5Premises
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {Cut : Type uC} {cut : Cut}
    {CommonReducedBase CommonReducedTangent FisherForm
      M6ReducedSymplecticForm CompatiblePolarization PrequantumLine
      PrequantumConnection AdmittedArrow ConnectionPreservingLift Receipt : Type*}
    (h : UGSM8OriginalH1H5 SourceToken source Cut cut
      CommonReducedBase CommonReducedTangent FisherForm
      M6ReducedSymplecticForm CompatiblePolarization PrequantumLine
      PrequantumConnection AdmittedArrow ConnectionPreservingLift Receipt) : Prop :=
  Nonempty h.commonReducedBase ∧
  Nonempty h.commonReducedTangent ∧
  Nonempty h.H1CompleteSourceFisherForm ∧
  Nonempty h.H1PositiveFisherReceipt ∧
  Nonempty h.H2SameSourcePH02DistributionIdentity ∧
  Nonempty h.H3SameSourceOnShellPHADM6Receiving ∧
  Nonempty h.H4SameTangentFisherM6Polarization ∧
  Nonempty h.H4PositiveMetricAndNondegenerateSymplecticReceipt ∧
  Nonempty h.H5RelativeIntegralityReceipt ∧
  Nonempty h.H5PrequantumLine ∧
  Nonempty h.H5PrequantumConnection ∧
  (∀ arrow, Nonempty (h.H5ConnectionPreservingLift arrow)) ∧
  Nonempty h.H5LiftPreservesComposition ∧
  Nonempty h.H5NormalizedU1ComparisonCocycle

/-- The four amplitude naturalities and the original convergence/domain
restrictions, stated as one explicit M8 conclusion on the admitted domain. -/
def UGSM8OriginalAmplitudeNaturalityConclusion
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {Cut CompleteState : Type*}
    {AdmittedDiffeomorphism AdmittedCutChange AdmittedGluing
      AdmittedBoundaryChartFrame Amplitude IdentityResolution
      MultiCutError : Type*}
    (n : UGSM8OriginalCutAndAmplitudeNaturality SourceToken source
      Cut CompleteState AdmittedDiffeomorphism AdmittedCutChange
      AdmittedGluing AdmittedBoundaryChartFrame Amplitude
      IdentityResolution MultiCutError) : Prop :=
  (∀ arrow state,
    n.amplitude (n.admittedDiffeomorphismAction arrow state) = n.amplitude state) ∧
  (∀ cutChange cut,
    n.cutAmplitude (n.admittedCutChange cutChange cut) = n.cutAmplitude cut) ∧
  (∀ gluing,
    n.gluingAmplitude (n.gluingReassociationAction gluing) = n.gluingAmplitude gluing) ∧
  (∀ frame,
    n.boundaryFrameAmplitude (n.boundaryFrameRepresentative frame) =
      n.boundaryFrameAmplitude frame) ∧
  n.identityResolutionIsAbsolutelyConvergent ∧
  n.allInvariancesUseSameAdmittedCommonDomain ∧
  n.sourceIdentityOwnerHistoryAndDenominatorRNNaturality ∧
  n.geometricBoundaryReceivingIsNotInformationHistoryBoundary ∧
  n.R3IsDirectedStateUpdateNotInvertibleArrow ∧
  n.phaseLiftIsRestrictedToOriginalAdmittedArrowDomain ∧
  n.noAdditionalCanonicalRootOrInstanceGate

/-- Typed theorem contract for the original M8 Theorem 8.1: its premise is
the actual H1--H5 package, its conclusion is the four original amplitude
naturality statements, and both are indexed by the same source and cut.
This is a statement/interface declaration, not a fabricated proof. -/
structure UGSM8OriginalTheorem81TypedStatement
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {Cut : Type uC} {cut : Cut}
    {CommonReducedBase CommonReducedTangent FisherForm
      M6ReducedSymplecticForm CompatiblePolarization PrequantumLine
      PrequantumConnection AdmittedArrow ConnectionPreservingLift Receipt : Type*}
    {CompleteState : Type*}
    {AdmittedDiffeomorphism AdmittedCutChange AdmittedGluing
      AdmittedBoundaryChartFrame Amplitude IdentityResolution
      MultiCutError : Type*}
    (h1h5 : UGSM8OriginalH1H5 SourceToken source Cut cut
      CommonReducedBase CommonReducedTangent FisherForm
      M6ReducedSymplecticForm CompatiblePolarization PrequantumLine
      PrequantumConnection AdmittedArrow ConnectionPreservingLift Receipt)
    (naturality : UGSM8OriginalCutAndAmplitudeNaturality SourceToken source
      Cut CompleteState AdmittedDiffeomorphism AdmittedCutChange
      AdmittedGluing AdmittedBoundaryChartFrame Amplitude
      IdentityResolution MultiCutError) where
  sameSourceAndCutIdentity : Prop
  H1ThroughH5ImplyOriginalAmplitudeNaturality :
    UGSM8OriginalH1H5Premises h1h5 →
      UGSM8OriginalAmplitudeNaturalityConclusion naturality
  originalAdmittedGroupoidScopePreserved : Prop
  noExtraInstanceOrCanonicalRootRequirement : Prop

/-- Same-source/same-cut M8 Chapter-10 bundle. The H1--H5 data,
bounded multiplier action, existing physical Hilbert readout, admitted-arrow
amplitude correspondence, and Theorem 8.1 naturality statement are all
indexed by the same source identity and cut. -/
structure UGSM8SameSourceCutChapter10Receiving
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Cut : Type uC) (cut : Cut)
    (CommonReducedBase CommonReducedTangent FisherForm
      M6ReducedSymplecticForm CompatiblePolarization PrequantumLine
      PrequantumConnection AdmittedArrow ConnectionPreservingLift M8Receipt : Type*)
    (AdmittedCutStarAlgebra L2TauCompletion : Type*)
    (L2Norm : L2TauCompletion → ℝ) (MultiplierReceipt : Type*)
    (multiply : AdmittedCutStarAlgebra → AdmittedCutStarAlgebra → AdmittedCutStarAlgebra)
    (dagger : AdmittedCutStarAlgebra → AdmittedCutStarAlgebra)
    (unit : AdmittedCutStarAlgebra)
    (coreEmbedding : AdmittedCutStarAlgebra → L2TauCompletion)
    (PhysicalHilbert HilbertReadoutReceipt : Type*)
    (CompleteState : Type uX)
    (RotationR1Arrow : CompleteState → CompleteState → Type uRR)
    (PhaseLine UnitaryMap Amplitude AmplitudeReceipt PhaseScalar : Type*)
    (PentagonCoherence :
      (x y z w v : CompleteState) →
      AdmittedArrow x y → AdmittedArrow y z →
      AdmittedArrow z w → AdmittedArrow w v → Type uPentagon)
    (historyCorrespondence :
      UGSCompleteHistoryCorrespondenceSystem CompleteState AdmittedArrow
        PentagonCoherence)
    (rotationR1Phase :
      UGSRotationR1PhaseInterface CompleteState RotationR1Arrow
        PhaseLine PhaseScalar)
    (AdmittedDiffeomorphism AdmittedCutChange AdmittedGluing
      AdmittedBoundaryChartFrame IdentityResolution MultiCutError : Type*) where
  originalH1H5 :
    UGSM8OriginalH1H5 SourceToken source Cut cut
      CommonReducedBase CommonReducedTangent FisherForm
      M6ReducedSymplecticForm CompatiblePolarization PrequantumLine
      PrequantumConnection AdmittedArrow ConnectionPreservingLift M8Receipt
  originalBoundedMultiplierAction :
    UGSM8OriginalBoundedMultiplierAction SourceToken source Cut cut
      AdmittedCutStarAlgebra L2TauCompletion L2Norm MultiplierReceipt
      multiply dagger unit coreEmbedding
  sameCarrierPhysicalHilbertReadout :
    UGSM8SameCarrierHilbertReadout SourceToken source Cut cut
      L2TauCompletion PhysicalHilbert HilbertReadoutReceipt
  originalAdmittedArrowAmplitudeCorrespondence :
    UGSM8AdmittedAmplitudeCorrespondence CompleteState AdmittedArrow
      RotationR1Arrow PhaseLine UnitaryMap Amplitude AmplitudeReceipt
      PhaseScalar PentagonCoherence historyCorrespondence rotationR1Phase
  originalAmplitudeNaturality :
    UGSM8OriginalCutAndAmplitudeNaturality SourceToken source Cut
      CompleteState AdmittedDiffeomorphism AdmittedCutChange AdmittedGluing
      AdmittedBoundaryChartFrame Amplitude IdentityResolution MultiCutError
  originalTheorem81 :
    UGSM8OriginalTheorem81TypedStatement originalH1H5 originalAmplitudeNaturality
  originalChapter10Witness :
    UGSM8Chapter10OriginalTheoremWitness
      (UGSM8OriginalH1H5 SourceToken source Cut cut
        CommonReducedBase CommonReducedTangent FisherForm
        M6ReducedSymplecticForm CompatiblePolarization PrequantumLine
        PrequantumConnection AdmittedArrow ConnectionPreservingLift M8Receipt)
      (UGSM8OriginalBoundedMultiplierAction SourceToken source Cut cut
        AdmittedCutStarAlgebra L2TauCompletion L2Norm MultiplierReceipt
        multiply dagger unit coreEmbedding)
      (UGSM8SameCarrierHilbertReadout SourceToken source Cut cut
        L2TauCompletion PhysicalHilbert HilbertReadoutReceipt)
      (UGSM8AdmittedAmplitudeCorrespondence CompleteState AdmittedArrow
        RotationR1Arrow PhaseLine UnitaryMap Amplitude AmplitudeReceipt
        PhaseScalar PentagonCoherence historyCorrespondence rotationR1Phase)
      M8Receipt
  originalH1H5Premises : UGSM8OriginalH1H5Premises originalH1H5

/-- The exact amplitude-naturality conclusion supplied by the original
M8 Theorem 8.1 contract on its named H1--H5 premises. -/
def UGSM8SameSourceCutChapter10Receiving.amplitudeNaturalityConclusion
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {Cut : Type uC} {cut : Cut}
    {CommonReducedBase CommonReducedTangent FisherForm
      M6ReducedSymplecticForm CompatiblePolarization PrequantumLine
      PrequantumConnection AdmittedArrow ConnectionPreservingLift M8Receipt : Type*}
    {AdmittedCutStarAlgebra L2TauCompletion : Type*}
    {L2Norm : L2TauCompletion → ℝ} {MultiplierReceipt : Type*}
    {multiply : AdmittedCutStarAlgebra → AdmittedCutStarAlgebra → AdmittedCutStarAlgebra}
    {dagger : AdmittedCutStarAlgebra → AdmittedCutStarAlgebra}
    {unit : AdmittedCutStarAlgebra}
    {coreEmbedding : AdmittedCutStarAlgebra → L2TauCompletion}
    {PhysicalHilbert HilbertReadoutReceipt : Type*}
    {CompleteState : Type uX}
    {RotationR1Arrow : CompleteState → CompleteState → Type uRR}
    {PhaseLine UnitaryMap Amplitude AmplitudeReceipt PhaseScalar : Type*}
    {PentagonCoherence :
      (x y z w v : CompleteState) →
      AdmittedArrow x y → AdmittedArrow y z →
      AdmittedArrow z w → AdmittedArrow w v → Type uPentagon}
    {historyCorrespondence :
      UGSCompleteHistoryCorrespondenceSystem CompleteState AdmittedArrow
        PentagonCoherence}
    {rotationR1Phase :
      UGSRotationR1PhaseInterface CompleteState RotationR1Arrow
        PhaseLine PhaseScalar}
    {AdmittedDiffeomorphism AdmittedCutChange AdmittedGluing
      AdmittedBoundaryChartFrame IdentityResolution MultiCutError : Type*}
    (receiving : UGSM8SameSourceCutChapter10Receiving
      SourceToken source Cut cut
      CommonReducedBase CommonReducedTangent FisherForm
      M6ReducedSymplecticForm CompatiblePolarization PrequantumLine
      PrequantumConnection AdmittedArrow ConnectionPreservingLift M8Receipt
      AdmittedCutStarAlgebra L2TauCompletion L2Norm MultiplierReceipt
      multiply dagger unit coreEmbedding PhysicalHilbert HilbertReadoutReceipt
      CompleteState RotationR1Arrow PhaseLine UnitaryMap Amplitude
      AmplitudeReceipt PhaseScalar PentagonCoherence historyCorrespondence
      rotationR1Phase AdmittedDiffeomorphism AdmittedCutChange AdmittedGluing
      AdmittedBoundaryChartFrame IdentityResolution MultiCutError) :
    UGSM8OriginalAmplitudeNaturalityConclusion receiving.originalAmplitudeNaturality :=
  receiving.originalTheorem81.H1ThroughH5ImplyOriginalAmplitudeNaturality
    receiving.originalH1H5Premises

end UGSLean.M8
