import UGSLean.Source
import UGSLean.UGSCore
import Mathlib.MeasureTheory.Measure.Restrict

/-!
# DRA03H source-native recursive, history and dual-readout interfaces
AnTT port: UGS-Rattle/antt/src/DRA03H.antt
The complete-state kernel and source/residual measure laws use the actual
Mathlib kernel and measure constructions; receipts remain only for the
original domain-specific closure data.
-/

namespace UGSLean.DRA03H

open UGSLean.Source MeasureTheory ProbabilityTheory
open scoped ENNReal ProbabilityTheory

universe uS uX uV uZ uY uR uC uW uP uI uPent uA uL uPS uO uD uN uReceipt

/-- One source identity, one observation-conditioned primitive entrance,
and one complete-state generator supply every context and destination readout. -/
structure UGSSameSourceRecursiveGenerator
    {SourceToken : Type uS}
    (source : SourceIdentity SourceToken)
    (CompleteState : Type uX)
    (ObservationValue : Type uV)
    (PrimitiveMark : Type uZ)
    (CompleteDestination : Type uY)
    (ResidualSpine : Type uR)
    (ContextFamily : Type uC)
    (ContextView : ContextFamily → Type uW)
    (physicalDestination typedResidualDestination : Set CompleteDestination)
    [MeasurableSpace CompleteState]
    [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark]
    [MeasurableSpace CompleteDestination]
    [MeasurableSpace ResidualSpine]
    [MeasurableSpace ContextFamily]
    [∀ context, MeasurableSpace (ContextView context)] where
  sourceIdentity : CompleteState → SourceIdentity SourceToken
  sourceIdentityIsFixed : ∀ state, sourceIdentity state = source
  observation : CompleteState → ObservationValue
  observationMeasurable : Measurable observation
  primitiveEntrance : Kernel ObservationValue PrimitiveMark
  primitiveEntranceIsMarkov : IsMarkovKernel primitiveEntrance
  completeGenerator : CompleteState × PrimitiveMark → CompleteState
  completeGeneratorMeasurable : Measurable completeGenerator
  contextProjection : (context : ContextFamily) → CompleteState → ContextView context
  contextProjectionMeasurable :
    ∀ context, Measurable (contextProjection context)
  simultaneousContextTransducer :
    (context : ContextFamily) → CompleteState × PrimitiveMark → ContextView context
  simultaneousContextTransducerMeasurable :
    ∀ context, Measurable (simultaneousContextTransducer context)
  contextTransducerIsSameSuccessorProjection :
    ∀ context state mark,
      simultaneousContextTransducer context (state, mark) =
        contextProjection context (completeGenerator (state, mark))
  contextViewSourceIdentity :
    (context : ContextFamily) → ContextView context → SourceIdentity SourceToken
  contextViewKeepsSourceIdentity :
    ∀ context state mark,
      contextViewSourceIdentity context
        (simultaneousContextTransducer context (state, mark)) = source
  generatorPreservesSourceIdentity :
    ∀ state mark, sourceIdentity (completeGenerator (state, mark)) =
      sourceIdentity state
  completeStateKernel : Kernel CompleteState CompleteState
  completeStateKernelIsSameRecursiveConstructor :
    completeStateKernel =
      UGSCore.endogenousRecursiveKernel observation observationMeasurable
        primitiveEntrance primitiveEntranceIsMarkov
        completeGenerator completeGeneratorMeasurable
  completeStateKernelIsMarkov : IsMarkovKernel completeStateKernel
  destinationTag : CompleteState → CompleteDestination
  destinationTagMeasurable : Measurable destinationTag
  completeDestinationKernel : Kernel CompleteState CompleteDestination
  completeDestinationKernelIsSameCompleteStateReadout :
    completeDestinationKernel =
      UGSCore.endogenousCompleteDestinationKernel completeStateKernel
        destinationTag destinationTagMeasurable
  completeDestinationKernelIsMarkov : IsMarkovKernel completeDestinationKernel
  physicalAndResidualAreDisjoint :
    physicalDestination ∩ typedResidualDestination = ∅
  completeDestinationsAreExhaustive :
    ∀ destination, destination ∈ physicalDestination ∨
      destination ∈ typedResidualDestination
  residualSpine : CompleteState → ResidualSpine
  residualSpineMeasurable : Measurable residualSpine
  residualIsContinuationInput : CompleteState → ResidualSpine → Prop
  everyResidualRemainsContinuationInput :
    ∀ state, residualIsContinuationInput state (residualSpine state)

/-- Physical and information/history layers are readouts of the same
complete state; the residual projection agrees with the state's full spine. -/
structure UGSPhysicalInformationDualEvolution
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (CompleteState : Type uX) (PhysicalLayer : Type uP)
    (InformationHistoryLayer : Type uI) (ResidualSpine : Type uR)
    (completeStateResidual : CompleteState → ResidualSpine) where
  sourceIdentity : CompleteState → SourceIdentity SourceToken
  physicalReadout : CompleteState → PhysicalLayer
  informationHistoryReadout : CompleteState → InformationHistoryLayer
  residualProjection : InformationHistoryLayer → ResidualSpine
  informationReadoutPreservesSource : ∀ state, sourceIdentity state = source
  residualReadoutIsCompleteStateResidual :
    ∀ state, residualProjection (informationHistoryReadout state) =
      completeStateResidual state

/-- Typed composition system for complete-history correspondences, including
identity laws, associativity and the supplied pentagon coherence. -/
structure UGSCompleteHistoryCorrespondenceSystem
    (CompleteState : Type uX)
    (Correspondence : CompleteState → CompleteState → Type uC)
    (PentagonCoherence :
      (v w x y z : CompleteState) →
      Correspondence v w → Correspondence w x →
      Correspondence x y → Correspondence y z → Type uPent) where
  identity : (state : CompleteState) → Correspondence state state
  compose :
    (x y z : CompleteState) →
      Correspondence x y → Correspondence y z → Correspondence x z
  leftIdentity : ∀ x y f, compose x x y (identity x) f = f
  rightIdentity : ∀ x y f, compose x y y f (identity y) = f
  associator :
    ∀ w x y z (f : Correspondence w x) (g : Correspondence x y)
      (h : Correspondence y z),
      compose w y z (compose w x y f g) h =
        compose w x z f (compose x y z g h)
  pentagon :
    ∀ v w x y z (f : Correspondence v w) (g : Correspondence w x)
      (h : Correspondence x y) (k : Correspondence y z),
      PentagonCoherence v w x y z f g h k

/-- Rotation/R1 phase data are restricted to the admitted R1 arrow family. -/
structure UGSRotationR1PhaseInterface
    (CompleteState : Type uX)
    (AdmittedRotationR1Arrow : CompleteState → CompleteState → Type uA)
    (PhaseLine : Type uL) (PhaseScalar : Type uPS) where
  phaseOne : PhaseScalar
  phaseMultiply : PhaseScalar → PhaseScalar → PhaseScalar
  phaseMultiplyAssociative :
    ∀ a b c, phaseMultiply (phaseMultiply a b) c =
      phaseMultiply a (phaseMultiply b c)
  identityRotation : (state : CompleteState) → AdmittedRotationR1Arrow state state
  composeRotation :
    {x y z : CompleteState} →
      AdmittedRotationR1Arrow x y → AdmittedRotationR1Arrow y z →
      AdmittedRotationR1Arrow x z
  phaseLine : (x y : CompleteState) → AdmittedRotationR1Arrow x y → PhaseLine
  phaseTransport :
    (x y : CompleteState) → AdmittedRotationR1Arrow x y → PhaseLine → PhaseLine
  multiplier :
    (x y z : CompleteState) →
      AdmittedRotationR1Arrow x y → AdmittedRotationR1Arrow y z → PhaseScalar
  multiplierNormalized :
    ∀ x y arrow, multiplier x x y (identityRotation x) arrow = phaseOne
  multiplierCocycle :
    ∀ w x y z (f : AdmittedRotationR1Arrow w x)
      (g : AdmittedRotationR1Arrow x y) (h : AdmittedRotationR1Arrow y z),
      phaseMultiply (multiplier w y z (composeRotation f g) h)
        (multiplier w x y f g) =
      phaseMultiply (multiplier w x z f (composeRotation g h))
        (multiplier x y z g h)

/-- Residual measure data retain the original source, owner, denominator and
RN provenance along the source-to-residual map. -/
structure UGSResidualGeneratedMeasureLaw
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (SourcePoint ResidualRecord OwnerProvenance DenominatorProvenance
      RNProvenance : Type*)
    [MeasurableSpace SourcePoint] [MeasurableSpace ResidualRecord] where
  motherMeasure : Measure SourcePoint
  residualSourceDomain : SourcePoint → Prop
  residualSourceDomainMeasurable :
    MeasurableSet {point | residualSourceDomain point}
  residualRecordMap : SourcePoint → ResidualRecord
  residualRecordMapMeasurable : Measurable residualRecordMap
  residualMeasure : Measure ResidualRecord
  residualMeasureIsExactSourcePushforward :
    residualMeasure =
      Measure.map residualRecordMap
        (Measure.restrict motherMeasure {point | residualSourceDomain point})
  sourceIdentityOfSource : SourcePoint → SourceIdentity SourceToken
  sourceIdentityOfResidual : ResidualRecord → SourceIdentity SourceToken
  sourceIdentityPreserved :
    ∀ point, sourceIdentityOfResidual (residualRecordMap point) =
      sourceIdentityOfSource point
  residualSourceIdentityIsFixed :
    ∀ point, residualSourceDomain point → sourceIdentityOfSource point = source
  ownerProvenanceOfSource : SourcePoint → OwnerProvenance
  ownerProvenanceOfResidual : ResidualRecord → OwnerProvenance
  ownerProvenancePreserved :
    ∀ point, ownerProvenanceOfResidual (residualRecordMap point) =
      ownerProvenanceOfSource point
  denominatorOfSource : SourcePoint → DenominatorProvenance
  denominatorOfResidual : ResidualRecord → DenominatorProvenance
  originalDenominatorPreserved :
    ∀ point, denominatorOfResidual (residualRecordMap point) =
      denominatorOfSource point
  rnProvenanceOfSource : SourcePoint → RNProvenance
  rnProvenanceOfResidual : ResidualRecord → RNProvenance
  originalRNProvenancePreserved :
    ∀ point, rnProvenanceOfResidual (residualRecordMap point) =
      rnProvenanceOfSource point

/-- The complete mother row is an actual probability kernel into the
disjoint sum of physical and typed-residual destinations.  Its two branch
kernels are exactly the restrictions of that same row to the two injections;
disjointness and exhaustiveness are therefore represented by the sum carrier,
not by unproved Prop-valued labels. -/
structure UGSResidualCompleteMotherKernel
    (CompleteState PhysicalBranch ResidualBranch : Type*)
    [MeasurableSpace CompleteState]
    [MeasurableSpace PhysicalBranch]
    [MeasurableSpace ResidualBranch] where
  completeMotherKernel : Kernel CompleteState (PhysicalBranch ⊕ ResidualBranch)
  completeMotherKernelIsProbability : IsMarkovKernel completeMotherKernel
  physicalBranchKernel : Kernel CompleteState PhysicalBranch
  residualBranchKernel : Kernel CompleteState ResidualBranch
  physicalBranchIsExactRestrictionOfCompleteRow :
    ∀ state,
      Measure.map Sum.inl (physicalBranchKernel state) =
        Measure.restrict (completeMotherKernel state) (Set.range Sum.inl)
  residualBranchIsExactRestrictionOfCompleteRow :
    ∀ state,
      Measure.map Sum.inr (residualBranchKernel state) =
        Measure.restrict (completeMotherKernel state) (Set.range Sum.inr)

/-- Information/history is defined on the complete carrier; geometric
boundary traces require an actual state-indexed boundary receipt. -/
structure UGSDualBoundaryHistorySpine
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (CompleteState InformationHistorySpine GeometricBoundaryTrace : Type*)
    (BoundaryReceipt : CompleteState → Type*) where
  sourceIdentity : CompleteState → SourceIdentity SourceToken
  informationHistorySpine : CompleteState → InformationHistorySpine
  geometricBoundaryTrace :
    (state : CompleteState) → BoundaryReceipt state → GeometricBoundaryTrace
  sourceIdentityIsPreserved : ∀ state, sourceIdentity state = source

/-- Typed P1–P5 output contract, distinct from the certified R1 subgroupoid
phase interface. -/
structure UGSPhaseGeneratorP1P5Output
    (SourceSimplex FrontierChain OrbitChain FredholmFamily DeterminantLine
      PrequantumLine AdmittedArrow ConnectionLift ChainBoundaryReceipt
      PrefixFredholmReceipt ConnectionComparisonReceipt CompositionLiftReceipt
      HolonomyReceipt : Type*) where
  sourceNativeSimplexAssignment : SourceSimplex → FrontierChain
  frontierToOrbitChainMap : FrontierChain → OrbitChain
  chainMapPreservesBoundary : ChainBoundaryReceipt
  finitePrefixFredholmFamily : FredholmFamily
  fredholmFamilyIsPrefixNatural : PrefixFredholmReceipt
  determinantLine : DeterminantLine
  prequantumLine : PrequantumLine
  commonBaseConnectionComparison : ConnectionComparisonReceipt
  allArrowConnectionLift : AdmittedArrow → ConnectionLift
  connectionLiftPreservesComposition : CompositionLiftReceipt
  flatHolonomyNormalization : HolonomyReceipt

end UGSLean.DRA03H
