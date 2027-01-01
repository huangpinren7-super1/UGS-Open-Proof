import Mathlib
import Mathlib.Probability.Kernel.Basic
import UGSLean.A7
import UGSLean.SW3
import UGSLean.SW1
import UGSLean.D37Admission

/-!
# A5 — complete stage probability row

AnTT source: `UGS-Rattle/antt/src/A5.antt`.
The row is normalized by the actual parent-fibre denominator and includes
physical and typed-residual destinations. The physical restriction is a
subprobability measure, not a replacement conditional law.
-/

open MeasureTheory ProbabilityTheory
open UGSLean.A7
open scoped ENNReal ProbabilityTheory

namespace UGSLean.A5

universe uP uX uD uJ

inductive A5StageDestinationKind
  | freshOwnerBirth
  | certifiedNoBirthOrEmpty
  | neutralStageOutcome
  | chargedStageOutcome
  | ownerUnresolved
  | defectOrTypedResidual
  | continuation
  | restart
  | stopped
  | terminal
  | otherTypedResidual
  deriving DecidableEq, Fintype, Repr

/-- Actual parent-conditioned source fibre and its exact normalization. -/
structure A5ActualParentSourceFibre
    (Parent : Type uP) (SourcePoint : Type uX)
    [MeasurableSpace Parent] [MeasurableSpace SourcePoint] where
  originalParentFibre : Parent → Measure SourcePoint
  originalParentFibreFinite :
    ∀ parent, IsFiniteMeasure (originalParentFibre parent)
  actualParentDenominator : Parent → ℝ≥0∞
  actualDenominatorIsFibreMass :
    ∀ parent, actualParentDenominator parent =
      originalParentFibre parent Set.univ
  actualParentDenominatorNonzero :
    ∀ parent, actualParentDenominator parent ≠ 0
  normalizedParentSourceMeasure : Parent → Measure SourcePoint
  normalizedParentSourceMeasureIsActualInverse :
    ∀ parent, normalizedParentSourceMeasure parent =
      (actualParentDenominator parent)⁻¹ • originalParentFibre parent
  normalizedParentSourceMeasureHasMassOne :
    ∀ parent, normalizedParentSourceMeasure parent Set.univ = 1

/-- One complete probability row, classified from the joint raw signature. -/
structure A5CompleteStageProbabilityRow
    (Parent : Type uP) (SourcePoint : Type uX)
    (Destination : Type uD) (JointFlagSignature : Type uJ)
    [MeasurableSpace Parent] [MeasurableSpace SourcePoint]
    [MeasurableSpace Destination] [MeasurableSpace JointFlagSignature]
    (parentFibre : A5ActualParentSourceFibre Parent SourcePoint) where
  jointRawFlagSignature : Parent × SourcePoint → JointFlagSignature
  jointRawFlagSignatureMeasurable : Measurable jointRawFlagSignature
  classifyJointSignature : JointFlagSignature → A5StageDestinationKind
  classifyJointSignatureMeasurable : Measurable classifyJointSignature
  totalDestinationMap : Parent × SourcePoint → Destination
  totalDestinationMapMeasurable : Measurable totalDestinationMap
  destinationCategory : Destination → A5StageDestinationKind
  destinationCategoryMeasurable : Measurable destinationCategory
  destinationClassIsJointSignature :
    ∀ parent point,
      destinationCategory (totalDestinationMap (parent,point)) =
        classifyJointSignature (jointRawFlagSignature (parent,point))
  parentwiseDestinationMapMeasurable :
    ∀ parent, Measurable (fun point => totalDestinationMap (parent,point))
  completeStageKernel : Kernel Parent Destination
  completeStageKernelIsExactParentPushforward :
    ∀ parent,
      completeStageKernel parent =
        Measure.map (fun point => totalDestinationMap (parent,point))
          (parentFibre.normalizedParentSourceMeasure parent)
  completeStageKernelMarkov : IsMarkovKernel completeStageKernel
  destinationCell : A5StageDestinationKind → Set Destination
  destinationCellMeasurable : ∀ kind, MeasurableSet (destinationCell kind)
  destinationCellsExhaustive :
    ∀ destination, ∃ kind, destination ∈ destinationCell kind
  destinationCellsPairwiseDisjoint :
    ∀ left right, left ≠ right → ∀ destination,
      destination ∈ destinationCell left →
      destination ∈ destinationCell right → False
  destinationKindMass : Parent → A5StageDestinationKind → ℝ≥0∞
  completeRowTotalMass : ∀ parent, completeStageKernel parent Set.univ = 1
  completeRowMassIsSumOfAllKinds :
    ∀ parent, (∑ kind : A5StageDestinationKind, destinationKindMass parent kind) = 1
  isPhysicalDestination : Destination → Prop
  physicalDestinationSet : Set Destination
  physicalDestinationSetMeasurable : MeasurableSet physicalDestinationSet
  physicalSubkernelMeasure : Parent → Measure Destination
  physicalSubkernelIsExactRestriction :
    ∀ parent, physicalSubkernelMeasure parent =
      (completeStageKernel parent).restrict physicalDestinationSet
  physicalSubkernelMassLeOne :
    ∀ parent, physicalSubkernelMeasure parent Set.univ ≤ 1
  fullRowIsNotPhysicalConditioning :
    ∀ parent,
      physicalSubkernelMeasure parent Set.univ =
        (completeStageKernel parent) physicalDestinationSet

/-- Countable measurable atom refinement of the complete destination row. -/
structure A5CountableDestinationAtomPartition
    (Parent : Type uP) (Destination : Type uD)
    [MeasurableSpace Parent] [MeasurableSpace Destination]
    (completeStageKernel : Kernel Parent Destination)
    (cell : ℕ → Set Destination)
    (destinationKind : Destination → A5StageDestinationKind)
    (cellKind : ℕ → A5StageDestinationKind) where
  destinationKindMeasurable : Measurable destinationKind
  cellMeasurable : ∀ index, MeasurableSet (cell index)
  cellKindMeasurable : Measurable cellKind
  eachAtomHasOneJointSignatureKind :
    ∀ index destination, destination ∈ cell index →
      destinationKind destination = cellKind index
  atomsPairwiseDisjoint :
    ∀ i j, i ≠ j → ∀ destination,
      destination ∈ cell i → destination ∈ cell j → False
  atomsExhaustive :
    ∀ destination, destination ∈ Set.univ ↔ ∃ index, destination ∈ cell index
  parentwiseCountableMassSum :
    ∀ parent, (∑' index, completeStageKernel parent (cell index)) = 1
  countablePhysicalSubmass :
    ∀ parent,
      (∑' index,
        if cellKind index = A5StageDestinationKind.freshOwnerBirth ∨
            cellKind index = A5StageDestinationKind.continuation
        then completeStageKernel parent (cell index) else 0) ≤ 1
  residualAtomsAreRetained :
    ∀ index,
      cellKind index = A5StageDestinationKind.defectOrTypedResidual →
      cell index ⊆ Set.univ


/-- Direct A5 parent-source-fibre constructor from the same SW1/D37 R3
source fibre. The denominator and conditional kernel are inherited from
D37; the finite-measure presentation is only a wrapper around that fibre. -/
def a5ActualParentSourceFibreOfSW1D37R3
    (Parent : Type uP) (ContextCarrier : Type uX)
    [MeasurableSpace Parent] [MeasurableSpace ContextCarrier]
    (d37R3 :
      UGSLean.D37Admission.D37R3ParentDependentExtension Parent ContextCarrier)
    (originalParentFibre : Parent → Measure ContextCarrier)
    (originalParentFibreFinite :
      ∀ parent, IsFiniteMeasure (originalParentFibre parent))
    (denominatorIsNonzero : ∀ parent, d37R3.contextDenominator parent ≠ 0)
    (originalParentFibreIsD37Measure :
      ∀ parent, d37R3.sourceFibreMeasure parent = originalParentFibre parent)
    (normalizedFibreHasMassOne :
      ∀ parent, d37R3.conditionalKernel parent Set.univ = 1) :
    A5ActualParentSourceFibre Parent ContextCarrier :=
  { originalParentFibre := originalParentFibre
    originalParentFibreFinite := originalParentFibreFinite
    actualParentDenominator := d37R3.contextDenominator
    actualDenominatorIsFibreMass := fun parent =>
      (d37R3.denominatorIsFibreMass parent).trans
        (congrArg (fun μ : Measure ContextCarrier => μ Set.univ)
          (originalParentFibreIsD37Measure parent))
    actualParentDenominatorNonzero := denominatorIsNonzero
    normalizedParentSourceMeasure := fun parent => d37R3.conditionalKernel parent
    normalizedParentSourceMeasureIsActualInverse := fun parent =>
      (d37R3.rowIsNormalizedFibre parent).trans
        (congrArg (fun μ : Measure ContextCarrier =>
          (d37R3.contextDenominator parent)⁻¹ • μ)
          (originalParentFibreIsD37Measure parent))
    normalizedParentSourceMeasureHasMassOne := normalizedFibreHasMassOne }

/-- Exact A5 receiving carrier from the original SW1 weighted mother,
D37 R3 parent fibre, A7 normalized context fibre, finite A5 fibre wrapper,
and SW3 complete whole-B kernel. -/
structure A5SW1D37SW3ParentFibreReceiving
    (CanonicalSource : Type uX) (Parent : Type uP)
    (ContextCarrier : Type uJ) (Observation : Type uJ)
    (Destination : Type uD) (PrimitiveMark : Type uJ)
    [MeasurableSpace CanonicalSource] [MeasurableSpace Parent]
    [MeasurableSpace ContextCarrier] [MeasurableSpace Observation]
    [MeasurableSpace Destination] [MeasurableSpace PrimitiveMark]
    (masterMeasure : Measure CanonicalSource)
    (parentMeasure : Measure Parent)
    (sw1Context :
      UGSLean.SW1.SW1WeightedContextMeasure CanonicalSource ContextCarrier masterMeasure)
    (d37R3 :
      UGSLean.D37Admission.D37R3ParentDependentExtension Parent ContextCarrier)
    (parentProjection : ContextCarrier → Parent)
    (parentProjectionMeasurable : Measurable parentProjection)
    (parentFibreSourceDomain : Parent → Set CanonicalSource)
    (parentFibreSourceDomainMeasurable :
      ∀ parent, MeasurableSet (parentFibreSourceDomain parent))
    (r3FibreIsExactSW1SourcePushforward :
      ∀ parent,
        d37R3.sourceFibreMeasure parent =
          Measure.map sw1Context.contextEvaluation
            (Measure.restrict sw1Context.weightedMotherMeasure
              (parentFibreSourceDomain parent)))
    (denominatorIsNonzero :
      ∀ parent, d37R3.contextDenominator parent ≠ 0)
    (originalParentFibre : Parent → Measure ContextCarrier)
    (originalParentFibreFinite :
      ∀ parent, IsFiniteMeasure (originalParentFibre parent))
    (originalParentFibreIsD37Measure :
      ∀ parent, d37R3.sourceFibreMeasure parent = originalParentFibre parent)
    (normalizedFibreHasMassOne :
      ∀ parent, d37R3.conditionalKernel parent Set.univ = 1)
    (contextToPrimitiveMark : ContextCarrier → PrimitiveMark)
    (sw3 :
      UGSLean.SW3.SW3WholeBCompleteKernel Parent Observation PrimitiveMark Destination)
    (a7KernelIsSW3PrimitiveEntrance :
      ∀ parent,
        Measure.map contextToPrimitiveMark
          ((a7CanonicalContextFibreOfSW1D37R3
            CanonicalSource Parent ContextCarrier masterMeasure parentMeasure
            sw1Context d37R3 parentProjection parentProjectionMeasurable
            parentFibreSourceDomain parentFibreSourceDomainMeasurable
            r3FibreIsExactSW1SourcePushforward denominatorIsNonzero).
            normalizedContextFibreKernel parent) =
          sw3.primitiveEntrance (sw3.internalObservation parent))
    (a5NormalizedSourcePushforwardIsSW3Entrance :
      ∀ parent,
        Measure.map contextToPrimitiveMark
          ((a5ActualParentSourceFibreOfSW1D37R3
            Parent ContextCarrier d37R3 originalParentFibre
            originalParentFibreFinite denominatorIsNonzero
            originalParentFibreIsD37Measure normalizedFibreHasMassOne).normalizedParentSourceMeasure parent) =
          sw3.primitiveEntrance (sw3.internalObservation parent))
    (fullRowIsExactSourcePushforward :
      ∀ parent,
        sw3.completeKernel parent =
          Measure.map
            (fun point =>
              sw3.completeBorelTransducer (parent, contextToPrimitiveMark point))
            ((a5ActualParentSourceFibreOfSW1D37R3
              Parent ContextCarrier d37R3 originalParentFibre
              originalParentFibreFinite denominatorIsNonzero
              originalParentFibreIsD37Measure normalizedFibreHasMassOne).normalizedParentSourceMeasure parent)) where
  a7ContextFibre :
    A7CanonicalContextFibre CanonicalSource ContextCarrier Parent ℝ≥0∞
      (CanonicalSource → ℝ≥0∞) (CanonicalSource → ContextCarrier) masterMeasure
  a7ContextFibreIsExactSW1D37R3 :
    a7ContextFibre =
      a7CanonicalContextFibreOfSW1D37R3
        CanonicalSource Parent ContextCarrier masterMeasure parentMeasure
        sw1Context d37R3 parentProjection parentProjectionMeasurable
        parentFibreSourceDomain parentFibreSourceDomainMeasurable
        r3FibreIsExactSW1SourcePushforward denominatorIsNonzero
  contextToPrimitiveMarkProjection : ContextCarrier → PrimitiveMark
  sw3CompleteKernelSource :
    UGSLean.SW3.SW3WholeBCompleteKernel Parent Observation PrimitiveMark Destination
  a5ActualParentSourceFibre :
    A5ActualParentSourceFibre Parent ContextCarrier
  a5FibreIsSameSW1D37R3Fibre :
    a5ActualParentSourceFibre =
      a5ActualParentSourceFibreOfSW1D37R3
        Parent ContextCarrier d37R3 originalParentFibre originalParentFibreFinite denominatorIsNonzero
        originalParentFibreIsD37Measure normalizedFibreHasMassOne
  a7NormalizedContextFibreIsSW3PrimitiveEntrance :
    ∀ parent,
      Measure.map contextToPrimitiveMarkProjection
        (a7ContextFibre.normalizedContextFibreKernel parent) =
        sw3CompleteKernelSource.primitiveEntrance
          (sw3CompleteKernelSource.internalObservation parent)
  a5NormalizedParentSourceMeasureIsSW3PrimitiveEntrance :
    ∀ parent,
      Measure.map contextToPrimitiveMarkProjection
        (a5ActualParentSourceFibre.normalizedParentSourceMeasure parent) =
        sw3CompleteKernelSource.primitiveEntrance
          (sw3CompleteKernelSource.internalObservation parent)
  completeSW3RowIsA5SourceFibrePushforward :
    ∀ parent,
      sw3CompleteKernelSource.completeKernel parent =
        Measure.map
          (fun point =>
            sw3CompleteKernelSource.completeBorelTransducer
              (parent, contextToPrimitiveMarkProjection point))
          (a5ActualParentSourceFibre.normalizedParentSourceMeasure parent)

/-- Constructor matching the AnTT A5 D37 receiving: it installs the exact
A7 constructor, the same normalized D37 source fibre, and the SW3 entrance
and complete-row pushforward receipts without changing the parent denominator. -/
def a5SW1D37SW3ParentFibreReceivingOfD37
    (CanonicalSource : Type uX) (Parent : Type uP)
    (ContextCarrier : Type uJ) (Observation : Type uJ)
    (Destination : Type uD) (PrimitiveMark : Type uJ)
    [MeasurableSpace CanonicalSource] [MeasurableSpace Parent]
    [MeasurableSpace ContextCarrier] [MeasurableSpace Observation]
    [MeasurableSpace Destination] [MeasurableSpace PrimitiveMark]
    (masterMeasure : Measure CanonicalSource)
    (parentMeasure : Measure Parent)
    (sw1Context :
      UGSLean.SW1.SW1WeightedContextMeasure CanonicalSource ContextCarrier masterMeasure)
    (d37R3 :
      UGSLean.D37Admission.D37R3ParentDependentExtension Parent ContextCarrier)
    (parentProjection : ContextCarrier → Parent)
    (parentProjectionMeasurable : Measurable parentProjection)
    (parentFibreSourceDomain : Parent → Set CanonicalSource)
    (parentFibreSourceDomainMeasurable :
      ∀ parent, MeasurableSet (parentFibreSourceDomain parent))
    (r3FibreIsExactSW1SourcePushforward :
      ∀ parent,
        d37R3.sourceFibreMeasure parent =
          Measure.map sw1Context.contextEvaluation
            (Measure.restrict sw1Context.weightedMotherMeasure
              (parentFibreSourceDomain parent)))
    (denominatorIsNonzero :
      ∀ parent, d37R3.contextDenominator parent ≠ 0)
    (originalParentFibre : Parent → Measure ContextCarrier)
    (originalParentFibreFinite :
      ∀ parent, IsFiniteMeasure (originalParentFibre parent))
    (originalParentFibreIsD37Measure :
      ∀ parent, d37R3.sourceFibreMeasure parent = originalParentFibre parent)
    (normalizedFibreHasMassOne :
      ∀ parent, d37R3.conditionalKernel parent Set.univ = 1)
    (contextToPrimitiveMark : ContextCarrier → PrimitiveMark)
    (sw3 :
      UGSLean.SW3.SW3WholeBCompleteKernel Parent Observation PrimitiveMark Destination)
    (a7KernelIsSW3PrimitiveEntrance :
      ∀ parent,
        Measure.map contextToPrimitiveMark
          ((a7CanonicalContextFibreOfSW1D37R3
            CanonicalSource Parent ContextCarrier masterMeasure parentMeasure
            sw1Context d37R3 parentProjection parentProjectionMeasurable
            parentFibreSourceDomain parentFibreSourceDomainMeasurable
            r3FibreIsExactSW1SourcePushforward denominatorIsNonzero).
            normalizedContextFibreKernel parent) =
          sw3.primitiveEntrance (sw3.internalObservation parent))
    (a5NormalizedSourcePushforwardIsSW3Entrance :
      ∀ parent,
        Measure.map contextToPrimitiveMark
          ((a5ActualParentSourceFibreOfSW1D37R3
            Parent ContextCarrier d37R3 originalParentFibre
            originalParentFibreFinite originalParentFibreIsD37Measure
            normalizedFibreHasMassOne).normalizedParentSourceMeasure parent) =
          sw3.primitiveEntrance (sw3.internalObservation parent))
    (fullRowIsExactSourcePushforward :
      ∀ parent,
        sw3.completeKernel parent =
          Measure.map
            (fun point =>
              sw3.completeBorelTransducer (parent, contextToPrimitiveMark point))
            ((a5ActualParentSourceFibreOfSW1D37R3
              Parent ContextCarrier d37R3 originalParentFibre
              originalParentFibreFinite originalParentFibreIsD37Measure
              normalizedFibreHasMassOne).normalizedParentSourceMeasure parent)) :
    A5SW1D37SW3ParentFibreReceiving CanonicalSource Parent ContextCarrier
      Observation Destination PrimitiveMark masterMeasure parentMeasure
      sw1Context d37R3 parentProjection parentProjectionMeasurable
      parentFibreSourceDomain parentFibreSourceDomainMeasurable
      r3FibreIsExactSW1SourcePushforward denominatorIsNonzero
      originalParentFibre originalParentFibreFinite originalParentFibreIsD37Measure
      normalizedFibreHasMassOne contextToPrimitiveMark sw3
      a7KernelIsSW3PrimitiveEntrance a5NormalizedSourcePushforwardIsSW3Entrance
      fullRowIsExactSourcePushforward :=
  { a7ContextFibre :=
      a7CanonicalContextFibreOfSW1D37R3
        CanonicalSource Parent ContextCarrier masterMeasure parentMeasure
        sw1Context d37R3 parentProjection parentProjectionMeasurable
        parentFibreSourceDomain parentFibreSourceDomainMeasurable
        r3FibreIsExactSW1SourcePushforward denominatorIsNonzero
    a7ContextFibreIsExactSW1D37R3 := rfl
    contextToPrimitiveMarkProjection := contextToPrimitiveMark
    sw3CompleteKernelSource := sw3
    a5ActualParentSourceFibre :=
      a5ActualParentSourceFibreOfSW1D37R3
        Parent ContextCarrier d37R3 originalParentFibre originalParentFibreFinite denominatorIsNonzero
        originalParentFibreIsD37Measure normalizedFibreHasMassOne
    a5FibreIsSameSW1D37R3Fibre := rfl
    a7NormalizedContextFibreIsSW3PrimitiveEntrance := a7KernelIsSW3PrimitiveEntrance
    a5NormalizedParentSourceMeasureIsSW3PrimitiveEntrance :=
      a5NormalizedSourcePushforwardIsSW3Entrance
    completeSW3RowIsA5SourceFibrePushforward := fullRowIsExactSourcePushforward }


end UGSLean.A5
