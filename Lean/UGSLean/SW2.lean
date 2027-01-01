import Mathlib
import Mathlib.Probability.Kernel.Basic
import UGSLean.Source

/-!
# SW2 — global typed source atlas and RN descent

AnTT source: `UGS-Rattle/antt/src/SW2.antt`.
The complete source record preserves ownership, occurrences, pointer/segment
history, roots, kernel context, denominator provenance and typed residuals.
R1, R2, R3 and R4 remain distinct source-relation classes.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal ProbabilityTheory

namespace UGSLean.SW2

open UGSLean.Source

universe uS uC uM uO uP uV uG uR uK uD uT uX uY uW uI uZ

structure SW2CompleteSourceRecord
    (SourceToken : Type uS) (ContextPayload : Type uC)
    (RawMarkPayload : Type uM) (OwnerLedger : Type uO)
    (ParentPayload : Type uP) (OccurrencePayload : Type uV)
    (PointerSegmentPayload : Type uG) (RootChronologyPayload : Type uR)
    (KernelPayload : Type uK) (DenominatorPayload : Type uD)
    (TypedResidualPayload : Type uT) where
  primitiveSource : SourceIdentity SourceToken
  context : ContextPayload
  rawMarks : RawMarkPayload
  ownerLedger : OwnerLedger
  parent : ParentPayload
  occurrencesAndTPSlots : OccurrencePayload
  pointersSegmentsAndCharts : PointerSegmentPayload
  rootsChronologyAndCO : RootChronologyPayload
  completeKernelContext : KernelPayload
  originalDenominatorProvenance : DenominatorPayload
  typedResidualAndRestart : TypedResidualPayload

/-- Borel chart embedding with inverse defined only on its image. -/
structure SW2BorelAtlasChart
    (Context : Type uC) (Chart : Type uX) (CompleteRecord : Type uR)
    [MeasurableSpace Chart] [MeasurableSpace CompleteRecord] where
  contextDescriptor : Context
  sourceRecordEmbedding : Chart → CompleteRecord
  sourceRecordEmbeddingMeasurable : Measurable sourceRecordEmbedding
  sourceRecordEmbeddingInjective :
    ∀ x y, sourceRecordEmbedding x = sourceRecordEmbedding y → x = y
  chartImage : Set CompleteRecord
  chartImageBorel : MeasurableSet chartImage
  inverseOnImage : {r : CompleteRecord // r ∈ chartImage} → Chart
  inverseOnImageMeasurable : Measurable inverseOnImage
  leftInverse :
    ∀ x, inverseOnImage ⟨sourceRecordEmbedding x, ⟨x,rfl⟩⟩ = x
  rightInverse :
    ∀ r, sourceRecordEmbedding (inverseOnImage r) = r.1

inductive SW2SourceRelationKind
  | R1SameSourceChart
  | R2MotherSourcePartition
  | R3ParentDependentExtension
  | R4ExternalToAdmittedUniverse
  deriving DecidableEq, Repr

/-- Genuine same-source R1 transition with inverse and RN pushforward law. -/
structure SW2R1CommonSourceTransition
    (ChartLeft : Type uX) (ChartRight : Type uY)
    (CompleteRecord : Type uR) (SourceToken : Type uS)
    (TransitionPayload : Type uW)
    [MeasurableSpace ChartLeft] [MeasurableSpace ChartRight]
    (leftEmbedding : ChartLeft → CompleteRecord)
    (rightEmbedding : ChartRight → CompleteRecord)
    (leftSourceIdentity : ChartLeft → SourceIdentity SourceToken)
    (rightSourceIdentity : ChartRight → SourceIdentity SourceToken)
    (source : SourceIdentity SourceToken)
    (leftContextMeasure : Measure ChartLeft)
    (rightContextMeasure : Measure ChartRight)
    (leftOverlap : Set ChartLeft) (rightOverlap : Set ChartRight)
    (transition : ChartLeft → ChartRight)
    (inverseTransition : ChartRight → ChartLeft)
    (rnDensity : ChartRight → ℝ≥0∞) where
  leftOverlapMeasurable : MeasurableSet leftOverlap
  rightOverlapMeasurable : MeasurableSet rightOverlap
  transitionMeasurable : Measurable transition
  inverseTransitionMeasurable : Measurable inverseTransition
  commonRecordIdentity :
    ∀ x, x ∈ leftOverlap → leftEmbedding x = rightEmbedding (transition x)
  transitionHasInverse :
    ∀ x, x ∈ leftOverlap → inverseTransition (transition x) = x
  inverseHasTransition :
    ∀ y, y ∈ rightOverlap → transition (inverseTransition y) = y
  leftSourceIsFixed : ∀ x, x ∈ leftOverlap → leftSourceIdentity x = source
  rightSourceIsFixed : ∀ y, y ∈ rightOverlap → rightSourceIdentity y = source
  transitionPreservesSourceIdentity :
    ∀ x, x ∈ leftOverlap →
      rightSourceIdentity (transition x) = leftSourceIdentity x
  leftMeasureOnOverlap : Measure ChartLeft
  rightMeasureOnOverlap : Measure ChartRight
  rnDensityMeasurable : Measurable rnDensity
  rnPushforwardIdentity :
    Measure.map transition leftMeasureOnOverlap =
      rightMeasureOnOverlap.withDensity rnDensity
  measuresMutuallyAbsolutelyContinuousOnOverlap :
    leftMeasureOnOverlap ≪ₘ Measure.map inverseTransition rightMeasureOnOverlap ∧
      Measure.map inverseTransition rightMeasureOnOverlap ≪ₘ leftMeasureOnOverlap

/-- Triple-overlap path independence and RN chain rule. -/
structure SW2R1TripleOverlapCocycle
    (ChartX : Type uX) (ChartY : Type uY) (ChartZ : Type uZ)
    [MeasurableSpace ChartX] [MeasurableSpace ChartY] [MeasurableSpace ChartZ]
    (tripleCommonDomain : Set ChartX) (overlapYZ : Set ChartY)
    (transitionXY : ChartX → ChartY) (transitionYZ : ChartY → ChartZ)
    (transitionXZ : ChartX → ChartZ)
    (rhoXY : ChartX → ℝ≥0∞) (rhoYZ : ChartY → ℝ≥0∞)
    (rhoXZ : ChartX → ℝ≥0∞) where
  tripleDomainMeasurable : MeasurableSet tripleCommonDomain
  XYImageLiesInYZDomain :
    ∀ x, x ∈ tripleCommonDomain → transitionXY x ∈ overlapYZ
  transitionPathIndependence :
    ∀ x, x ∈ tripleCommonDomain → transitionYZ (transitionXY x) = transitionXZ x
  rhoXYMeasurable : Measurable rhoXY
  rhoYZMeasurable : Measurable rhoYZ
  rhoXZMeasurable : Measurable rhoXZ
  exactRNTripleCocycle :
    ∀ x, x ∈ tripleCommonDomain → rhoXZ x = rhoXY x * rhoYZ (transitionXY x)

/-- Borel equivalence relation for genuine R1 chart representations. -/
structure SW2SmoothR1Equivalence
    (ChartUnion : Type uX) (CompleteRecord : Type uR)
    [MeasurableSpace ChartUnion]
    (r1Relation : ChartUnion → ChartUnion → Prop)
    (commonRecordInvariant : ChartUnion → CompleteRecord) where
  r1RelationIsBorel :
    MeasurableSet {pair : ChartUnion × ChartUnion | r1Relation pair.1 pair.2}
  r1Reflexive : ∀ x, r1Relation x x
  r1Symmetric : ∀ x y, r1Relation x y → r1Relation y x
  r1Transitive : ∀ x y z, r1Relation x y → r1Relation y z → r1Relation x z
  commonCompleteRecordIsInvariant :
    ∀ x y, r1Relation x y → commonRecordInvariant x = commonRecordInvariant y

/-- R2 disjoint Borel partition of one mother source. -/
structure SW2R2MotherSourcePartition
    (CompleteRecord : Type uR) (PartitionIndex : Type uI)
    [MeasurableSpace CompleteRecord]
    (motherMeasure : Measure CompleteRecord)
    (cell : PartitionIndex → Set CompleteRecord) where
  cellMeasurable : ∀ i, MeasurableSet (cell i)
  cellsPairwiseDisjoint :
    ∀ i j, i ≠ j → ∀ r, r ∈ cell i → r ∈ cell j → False
  cellsExhaustive : ∀ r, r ∈ Set.univ ↔ ∃ i, r ∈ cell i
  cellMeasure : PartitionIndex → Measure CompleteRecord
  cellMeasureIsMotherRestriction :
    ∀ i, cellMeasure i = Measure.restrict motherMeasure (cell i)

/-- R3 directed parent extension with the actual fibre denominator. -/
structure SW2R3DirectedParentExtension
    (Parent : Type uP) (Child : Type uX) (DenominatorPayload : Type uD)
    [MeasurableSpace Parent] [MeasurableSpace Child]
    (parentMeasure : Measure Parent) where
  parentProjection : Child → Parent
  parentProjectionMeasurable : Measurable parentProjection
  parentSourceFibreMeasure : Parent → Measure Child
  actualParentDenominator : Parent → DenominatorPayload
  denominatorValue : DenominatorPayload → ℝ≥0∞
  denominatorIsActualParentFibreMass :
    ∀ parent, denominatorValue (actualParentDenominator parent) =
      parentSourceFibreMeasure parent Set.univ
  actualConditionalExtensionKernel : Kernel Parent Child
  extensionKernelIsExactFibreNormalization :
    ∀ parent,
      actualConditionalExtensionKernel parent =
        (denominatorValue (actualParentDenominator parent))⁻¹ •
          parentSourceFibreMeasure parent
  extensionKernelMarkov : IsMarkovKernel actualConditionalExtensionKernel
  childSourceMeasure : Measure Child
  sourceLawIsParentKernelExtension :
    ∀ event, childSourceMeasure event =
      ∫⁻ parent, actualConditionalExtensionKernel parent event ∂parentMeasure

/-- R4: an object outside the SW1-admitted universe. -/
structure SW2R4ExternalObject
    (CandidateSourceObject : Type uX)
    (isAdmittedBySW1 : CandidateSourceObject → Prop) where
  object : CandidateSourceObject
  objectIsExternal : ¬ isAdmittedBySW1 object


/-- Global G1–G5 typed atlas: all charts embed into one complete record,
which carries one source identity, owner ledger, complete kernel,
destination transducer and finite-view system. -/
structure SW2GlobalTypedAtlasG1G5
    (Context : Type uC) (Chart : Context → Type uX)
    (ViewPayload : Type uV) (CompleteRecord : Type uR)
    (SourceToken : Type uS) (OwnerPayload : Type uO)
    (KernelPayload : Type uK) (DenominatorPayload : Type uD)
    (Destination : Type uY) (ViewFamily : Type uQ)
    (ContextTransitionPayload ResidualPayload : Type uT)
    [∀ c, MeasurableSpace (Chart c)] [MeasurableSpace CompleteRecord]
    [MeasurableSpace ViewPayload] [MeasurableSpace Destination] where
  chartEmbedding : (context : Context) → Chart context → CompleteRecord
  chartEmbeddingMeasurable :
    ∀ context, Measurable (chartEmbedding context)
  chartEmbeddingInjective :
    ∀ context, Function.Injective (chartEmbedding context)
  chartImage : Context → Set CompleteRecord
  chartImageBorel : ∀ context, MeasurableSet (chartImage context)
  chartEmbeddingIntoImage :
    ∀ context x, chartEmbedding context x ∈ chartImage context
  chartInverse :
    (context : Context) →
      {record : CompleteRecord // record ∈ chartImage context} → Chart context
  chartInverseMeasurable :
    ∀ context, Measurable (chartInverse context)
  chartInverseLeftIdentity :
    ∀ context x,
      chartInverse context ⟨chartEmbedding context x,
        chartEmbeddingIntoImage context x⟩ = x
  sourceIdentityInCompleteRecord : CompleteRecord → SourceIdentity SourceToken
  sourceIdentityMeasurable : Measurable sourceIdentityInCompleteRecord
  ownerLedgerInCompleteRecord : CompleteRecord → OwnerPayload
  ownerLedgerMeasurable : Measurable ownerLedgerInCompleteRecord
  chartTransition : (c d : Context) → Chart c → Chart d
  chartTransitionMeasurable : ∀ c d, Measurable (chartTransition c d)
  chartTransitionPayload : (c d : Context) → ContextTransitionPayload
  r1Overlap : (c d : Context) → Chart c → Prop
  ownerLedgerPreservedOnR1 :
    ∀ c d x, r1Overlap c d x →
      ownerLedgerInCompleteRecord (chartEmbedding c x) =
        ownerLedgerInCompleteRecord (chartEmbedding d (chartTransition c d x))
  completeMasterKernel : Kernel CompleteRecord CompleteRecord
  completeMasterKernelMarkov : IsMarkovKernel completeMasterKernel
  localKernel : (context : Context) → Kernel (Chart context) (Chart context)
  r1KernelIntertwining :
    ∀ c d x, r1Overlap c d x →
      Measure.map (chartTransition c d) (localKernel c x) =
        localKernel d (chartTransition c d x)
  originalContextDenominator : Context → DenominatorPayload
  completeStateTransducer : CompleteRecord → Destination
  completeStateTransducerMeasurable : Measurable completeStateTransducer
  residualPayloadOfDestination : Destination → ResidualPayload
  residualPayloadMeasurable : Measurable residualPayloadOfDestination
  chartTransitionCommutesWithRecordEmbedding :
    ∀ c d x, r1Overlap c d x →
      chartEmbedding d (chartTransition c d x) = chartEmbedding c x
  view : ViewFamily → CompleteRecord → ViewPayload
  viewRestrict : ViewFamily → ViewFamily → ViewPayload → ViewPayload
  finiteViewRestrictionNaturality :
    ∀ small large record,
      viewRestrict small large (view large record) = view small record
  W2InternalAtlasPairReceiptCount : ℕ
  W2InternalAtlasTripleReceiptCount : ℕ
  W2PairReceiptCountIs76 : W2InternalAtlasPairReceiptCount = 76
  W2TripleReceiptCountIs166 : W2InternalAtlasTripleReceiptCount = 166
  EXT1MEW2CommonOrderedParentCount : ℕ
  EXT1MEW2ParentCountIs101 : EXT1MEW2CommonOrderedParentCount = 101

/-- Countable standard-Borel determining coordinates for the global atlas. -/
structure SW2CountableAtlasDeterminingCoordinates
    (CompleteRecord : Type uR) (DeterminingCoordinate : Type uQ)
    [MeasurableSpace CompleteRecord] where
  coordinate : ℕ → CompleteRecord → DeterminingCoordinate
  coordinateMeasurable : ∀ n, Measurable (coordinate n)
  coordinatesSeparateCompleteRecords :
    ∀ left right,
      (∀ n, coordinate n left = coordinate n right) → left = right
  completeRecordSigmaAlgebraGeneratedByCoordinates :
    MeasurableSpace.generateFrom
      (⋃ n : ℕ, Set.range
        (fun value : DeterminingCoordinate =>
          {record : CompleteRecord | coordinate n record = value})) =
      ‹MeasurableSpace CompleteRecord›

end UGSLean.SW2
