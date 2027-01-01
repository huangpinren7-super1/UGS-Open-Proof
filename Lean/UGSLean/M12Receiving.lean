import Mathlib
import UGSLean.Source

/-!
# M12Receiving — same-source/same-cut Stage III receiving

AnTT source: `UGS-Rattle/antt/src/M12Receiving.antt`.
The original Lorentzian trace and its faithful-normal-semifinite extension
are one trace-extension object. The scalar spectral measure is kept distinct
from the A0 source measure; the Stage III output is indexed by one source
identity and one cut.
-/

namespace UGSLean.M12Receiving

open UGSLean.Source

universe uS uC uH uG uP uN uA uL uV uSc uR uM8 uM9 uM11

structure UGSM12OriginalAndExtendedLorentzianTrace
    (AdmittedCutStarAlgebra : Type uA) (LeftVonNeumannClosure : Type uV)
    (Scalar : Type uSc) (TraceReceipt : Type uR) where
  originalTauL : AdmittedCutStarAlgebra → Scalar
  faithfulNormalSemifiniteExtension : LeftVonNeumannClosure → Scalar
  finiteCoreEmbedding : AdmittedCutStarAlgebra → LeftVonNeumannClosure
  finiteCoreEmbeddingInjective : Function.Injective finiteCoreEmbedding
  extensionAgreesWithOriginalTauLOnFiniteCore :
    ∀ a, faithfulNormalSemifiniteExtension (finiteCoreEmbedding a) = originalTauL a
  extensionIsNotNewProbabilityOrEuclideanTrace : TraceReceipt

/-- UGS-native Hilbert-algebra/PVM trace output on one source and cut. -/
structure UGSM12OriginalHilbertAlgebraPVMTraceOutput
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Cut : Type uC) (cut : Cut) (PhysicalHilbert : Type uH)
    (StoneGenerator : Type uG) (ProjectionValuedMeasure : Type uP)
    (HilbertSpectralMeasure : Type uN) (AdmittedCutStarAlgebra : Type uA)
    (L2CutCompletion : Type uL) (LeftVonNeumannClosure : Type uV)
    (Scalar : Type uSc) (TraceReceipt : Type uR) where
  physicalHilbert : PhysicalHilbert
  stoneGenerator : StoneGenerator
  projectionValuedMeasure : ProjectionValuedMeasure
  l2Completion : L2CutCompletion
  leftVonNeumannClosure : LeftVonNeumannClosure
  originalAndExtendedTrace :
    UGSM12OriginalAndExtendedLorentzianTrace
      AdmittedCutStarAlgebra LeftVonNeumannClosure Scalar TraceReceipt
  scalarSpectralMeasure : HilbertSpectralMeasure
  spectralMeasureIsNotA0SourceMeasure : TraceReceipt
  originalLQ5HasNoUntruncatedHeatTraceRequirement : TraceReceipt
  admittedAlgebraIsHilbertAlgebraCore : Prop
  hilbertAlgebraCoreReceipt : admittedAlgebraIsHilbertAlgebraCore
  traceIsFaithfulNormalSemifinite : TraceReceipt
  stoneGroupAffiliatedWithSameLeftClosure : Prop
  sameStonePVMInLeftClosure : TraceReceipt
  scalarSpectralMeasureIsSameTraceReadout : TraceReceipt
  pvmNullSetsAreTraceNull : Prop
  originalCompactEnergySmearingPairingIdentity : Prop
  everyAdmittedBoundedEnergyWindowHasFiniteOriginalTrace : Prop

/-- All upstream M8/M9/M11/Stage-II data are bound to the same source/cut. -/
structure UGSM12OriginalStageIIIUpstream
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Cut : Type uC) (cut : Cut) (PhysicalHilbert : Type uH)
    (StoneGenerator : Type uG) (ProjectionValuedMeasure : Type uP)
    (HilbertSpectralMeasure : Type uN) (AdmittedCutStarAlgebra : Type uA)
    (L2CutCompletion : Type uL) (LeftVonNeumannClosure : Type uV)
    (Scalar : Type uSc) (M8Receipt : Type uM8) (M9Receipt : Type uM9)
    (M11Receipt : Type uM11) (TraceReceipt : Type uR)
    (m8Hilbert m9Hilbert m11Hilbert stageIIHilbert : PhysicalHilbert)
    (stageIIStone m11Stone : StoneGenerator)
    (m8L2 traceL2 : L2CutCompletion)
    (m9OriginalTauL traceOriginalTauL : AdmittedCutStarAlgebra → Scalar)
    (stageIIFinite : Type uR)
    (traceOutput : UGSM12OriginalHilbertAlgebraPVMTraceOutput
      SourceToken source Cut cut PhysicalHilbert StoneGenerator
      ProjectionValuedMeasure HilbertSpectralMeasure AdmittedCutStarAlgebra
      L2CutCompletion LeftVonNeumannClosure Scalar TraceReceipt) where
  m8M9M11StageIISameSourceCut : TraceReceipt
  m8ReadoutAndM9CompletionSamePhysicalHilbert : m8Hilbert = m9Hilbert
  m11AndM9SamePhysicalHilbert : m11Hilbert = m9Hilbert
  traceOutputUsesSamePhysicalHilbert : traceOutput.physicalHilbert = m9Hilbert
  traceOutputUsesSameStoneGenerator : traceOutput.stoneGenerator = stageIIStone
  stageIIAndM9SamePhysicalHilbert : stageIIHilbert = m9Hilbert
  stageIIAndM11SameStoneGenerator : stageIIStone = m11Stone
  m11CutoffNetIsOriginalStageIIINet : TraceReceipt
  m8L2CompletionIsSameHilbertAlgebraCompletion : m8L2 = traceOutput.l2Completion
  m8L2CompletionSameCarrierReceipt : TraceReceipt
  m9TauLIsOriginalTraceInExtension :
    ∀ a, m9OriginalTauL a = traceOutput.originalAndExtendedTrace.originalTauL a
  m9TauLSameTraceReceipt : TraceReceipt
  stageIIAndStageIIIUseSameLorentzianTrace : TraceReceipt
  stageIIFinitenessOnOriginalPairingDomain :
    stageIIFinite
  M8MultiplierActionOnAdmittedAlgebra : TraceReceipt
  M8LineSectionMultiplierIntertwining : TraceReceipt
  M9SameCutM8LineSectionIntertwining : TraceReceipt
  M9CutCoreToPhysicalHilbertSameCarrier : TraceReceipt
  M9PositiveTraceAndDaggerGluingSameCut : TraceReceipt
  M11PVMAndCutoffsUseSameStoneGenerator : TraceReceipt


/-!
## Original-definition Stage III syntax

This is the source-locked shape of the 12.8B trace extension.  It binds the
original cut trace, its faithful-normal-semifinite extension, the M11 Stone
generator and its PVM readout.  It declares no concrete trace, cutoff net,
Hilbert algebra, or witness.
-/

/-- UGS-native Stage III trace extension on one admitted cut. -/
structure UGSM12OriginalStageIIITraceExtension
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Cut : Type uC) (cut : Cut)
    (AdmittedCutStarAlgebra : Type uA) (CutClosedElement : Type uA)
    (LeftVonNeumannClosure : Type uV) (Scalar : Type uSc)
    (StoneGenerator : Type uG) (ProjectionValuedMeasure : Type uP)
    (BorelEvent : Type*) where
  originalCutClosure : AdmittedCutStarAlgebra → CutClosedElement
  originalZetaL : CutClosedElement → ℝ≥0∞
  originalTauL : AdmittedCutStarAlgebra → ℝ≥0∞
  originalTauLIsZetaLOfCutClosure :
    ∀ a, originalTauL a = originalZetaL (originalCutClosure a)
  finiteCoreEmbedding : AdmittedCutStarAlgebra → LeftVonNeumannClosure
  finiteCoreEmbeddingIsInjective : Function.Injective finiteCoreEmbedding
  faithfulNormalSemifiniteExtension : LeftVonNeumannClosure → ℝ≥0∞
  extensionAgreesWithOriginalTauLOnFiniteCore :
    ∀ a,
      faithfulNormalSemifiniteExtension (finiteCoreEmbedding a) =
        originalTauL a
  extensionIsFaithfulNormalSemifinite : Prop
  stoneGenerator : StoneGenerator
  stoneGroupAffiliatedWithSameLeftClosure : Prop
  stonePVM : BorelEvent → ProjectionValuedMeasure
  pvmProjectionEmbedding : ProjectionValuedMeasure → LeftVonNeumannClosure
  stonePVMBelongsToSameLeftClosure : Prop
  scalarSpectralMeasure : BorelEvent → ℝ≥0∞
  scalarSpectralMeasureIsSameTraceReadout :
    ∀ event,
      scalarSpectralMeasure event =
        faithfulNormalSemifiniteExtension
          (pvmProjectionEmbedding (stonePVM event))
  pvmNullSetsAreTraceNull : Prop
  originalCompactEnergySmearingPairingIdentity : Prop
  everyAdmittedBoundedEnergyWindowHasFiniteOriginalTrace : Prop
  cutoffNet : ℕ → AdmittedCutStarAlgebra
  cutoffNetIsOriginalStoneFunctionalCalculus : Prop
  cutoffNetIsPositiveContractiveApproximateLocalUnit : Prop
  m8BoundedLeftAndRightMultiplierActions : Prop
  m8LineSectionMultiplierIntertwining : Prop
  m9PositiveTraceAndDaggerGluingCompatibility : Prop
  m9SameCutLineSectionIntertwining : Prop
  m9CutCoreIsometricallyReadOutToSamePhysicalHilbert : Prop
  m11PVMAndCompactCutoffsUseSameStoneGenerator : Prop
  stageIIFinitenessUsesOriginalAdmittedPairingDomain : Prop
  noUntruncatedHeatTraceFinitenessRequirement : Prop
  originalCutSourceIdentityAndContextDenominatorPreserved : Prop
  originalRNProvenanceAndTypedResidualMassPreserved : Prop


end UGSLean.M12Receiving
