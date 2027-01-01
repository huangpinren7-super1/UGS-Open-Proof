import UGSLean.UGSI
import UGSLean.D37Closure
import UGSLean.D37PSC
import UGSLean.D37SourceClosure
import UGSLean.D37StageKernel

/-!
# UGSI PSC-1--PSC-6 receiving into D37 Theorem 3.1

Each D37 PSC slot is populated by a typed payload built from the matching
field family of one UGSI_PrimitiveSelfClosureConditions value.  In particular,
PSC-1 carries the internal source-conditioned entrance identity; PSC-2 carries
both recursive-carrier invariance and fixed source identity; PSC-3 carries
the admitted-family, Borel-view, finite-iterate, countable-directed-iterate,
and same-source R1 closure data; PSC-4 carries the exact full destination row
and destination-cell partition; PSC-5 carries the actual restricted source
fibre measures, state-dependent denominators, RN cocycle and owner-once
accounting; PSC-6 is the original common primitive-draw witness.

The payloads do not assert these conditions for arbitrary sources: they
repackage the exact source-indexed UGSI fields without weakening them.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal ProbabilityTheory

namespace UGSLean.UGSID37PSCReceiving

open UGSLean.D37Closure
open UGSLean.D37PSC
open UGSLean.UGSI

universe uX uV uZ uY uS uO uD uR uB uP uF uW

/-- PSC-1: D37's observation/entrance pair plus UGSI's exact internal
state-conditioned entrance identity. -/
structure UGSI_D37PSC1Receiving
    {SourceToken CompleteState ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace CompleteState] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    (psc : UGSI_PrimitiveSelfClosureConditions SourceToken CompleteState
      ObservationValue PrimitiveMark Destination SourceFamily OwnerLedger
      DenominatorPayload RNProvenance BorelViewIndex PrimitiveDraw
      FiniteViewFamily View ViewRefinement source) where
  d37InternalSource :
    D37PSC1InternalSource CompleteState ObservationValue PrimitiveMark
  observationIsSame : d37InternalSource.observation = psc.observation
  entranceIsSame : d37InternalSource.entrance = psc.primitiveEntrance
  stateConditionedEntrance : Kernel CompleteState PrimitiveMark
  internalSourceConditioningIsExact :
    stateConditionedEntrance =
      UGSCore.endogenousSourceEntranceKernel psc.observation
        psc.observationIsBorel psc.primitiveEntrance
  markovEntranceIsSame : d37InternalSource.entranceMarkov =
    psc.primitiveEntranceIsProbability

/-- PSC-2: D37's source-preserving generator is exactly UGSI's recursive
constructor, and UGSI's recursive carrier is invariant under every mark. -/
structure UGSI_D37PSC2Receiving
    {SourceToken CompleteState ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace CompleteState] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    (psc : UGSI_PrimitiveSelfClosureConditions SourceToken CompleteState
      ObservationValue PrimitiveMark Destination SourceFamily OwnerLedger
      DenominatorPayload RNProvenance BorelViewIndex PrimitiveDraw
      FiniteViewFamily View ViewRefinement source) where
  d37RecursiveInvariance :
    D37PSC2RecursiveInvariance CompleteState PrimitiveMark SourceToken
  sourceIdentityIsSame :
    d37RecursiveInvariance.stateSourceIdentity = psc.sourceIdentityOfState
  generatorIsSame :
    d37RecursiveInvariance.generator = psc.recursiveConstructor
  recursiveCarrierInvariant :
    ∀ state mark, state ∈ psc.recursiveCarrier →
      psc.recursiveConstructor (state, mark) ∈ psc.recursiveCarrier

/-- PSC-3: the full UGSI generation closure, including finite and countable
iterations and genuine same-source R1 charts. -/
structure UGSI_D37PSC3Receiving
    {SourceToken CompleteState ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace CompleteState] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    (psc : UGSI_PrimitiveSelfClosureConditions SourceToken CompleteState
      ObservationValue PrimitiveMark Destination SourceFamily OwnerLedger
      DenominatorPayload RNProvenance BorelViewIndex PrimitiveDraw
      FiniteViewFamily View ViewRefinement source) where
  admittedFamilyGeneration :
    ∀ state, state ∈ psc.recursiveCarrier →
      psc.sourceFamilyOfState state ∈ psc.admittedSourceFamily
  BorelViewClosure :
    ∀ view state, state ∈ psc.recursiveCarrier →
      psc.borelView view state ∈ psc.recursiveCarrier
  finiteIterateClosure :
    ∀ n (marks : Fin n → PrimitiveMark) state,
      state ∈ psc.recursiveCarrier →
        psc.finiteConstructorIterate n marks state ∈ psc.recursiveCarrier
  countableDirectedIterateClosure :
    ∀ family : ℕ → CompleteState,
      (∀ n, family n ∈ psc.recursiveCarrier) →
      (∀ i j, ∃ k,
        psc.directedExtensionRelation (family i) (family k) ∧
          psc.directedExtensionRelation (family j) (family k)) →
      ∃ limit, (∀ n, psc.directedExtensionRelation (family n) limit) ∧
        limit ∈ psc.recursiveCarrier
  sameSourceR1ChartClosure :
    ∀ state, state ∈ psc.recursiveCarrier →
      psc.sameSourceR1Chart state ∈ psc.recursiveCarrier
  sameSourceR1ChartPreservesIdentity :
    ∀ state,
      psc.sourceIdentityOfState (psc.sameSourceR1Chart state) =
        psc.sourceIdentityOfState state

/-- PSC-4: one complete destination row, its deterministic full-row identity,
and the original measurable/disjoint/exhaustive destination partition. -/
structure UGSI_D37PSC4Receiving
    {SourceToken CompleteState ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace CompleteState] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    (psc : UGSI_PrimitiveSelfClosureConditions SourceToken CompleteState
      ObservationValue PrimitiveMark Destination SourceFamily OwnerLedger
      DenominatorPayload RNProvenance BorelViewIndex PrimitiveDraw
      FiniteViewFamily View ViewRefinement source) where
  destinationTagIsSame : CompleteState → Destination
  destinationTagIsSame_eq : destinationTagIsSame = psc.destinationTag
  fullDestinationRow : Kernel CompleteState Destination
  fullDestinationRowIsSame :
    fullDestinationRow = psc.completeDestinationKernel
  fullDestinationRowIsExactFullStateReadout :
    fullDestinationRow =
      Kernel.deterministic psc.destinationTag psc.destinationTagIsBorel ∘ₖ
        psc.completeStateKernel
  fullDestinationRowIsProbability : IsMarkovKernel fullDestinationRow
  cellsMeasurable : ∀ n, MeasurableSet (psc.destinationCells n)
  cellsPairwiseDisjoint :
    ∀ i j, i ≠ j → ∀ y, y ∈ psc.destinationCells i →
      y ∈ psc.destinationCells j → False
  cellsExhaustive : ∀ y, ∃ n, y ∈ psc.destinationCells n

/-- PSC-5: source-fibre restriction, actual state-dependent denominator,
RN composition/no-illegal-merge and owner-once accounting. -/
structure UGSI_D37PSC5Receiving
    {SourceToken CompleteState ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace CompleteState] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    (psc : UGSI_PrimitiveSelfClosureConditions SourceToken CompleteState
      ObservationValue PrimitiveMark Destination SourceFamily OwnerLedger
      DenominatorPayload RNProvenance BorelViewIndex PrimitiveDraw
      FiniteViewFamily View ViewRefinement source) where
  originalSourceMeasure : Measure CompleteState
  originalSourceMeasureIsSame : originalSourceMeasure = psc.originalSourceMeasure
  sourceFibreRestriction :
    ∀ state,
      psc.contextSourceFibreMeasure state =
        Measure.restrict psc.originalSourceMeasure
          (psc.contextSourceFibre state)
  denominatorIsActualFibreMass :
    ∀ state,
      psc.denominatorValue (psc.contextDenominator state) =
        psc.contextSourceFibreMeasure state Set.univ
  RNComposition :
    ∀ left middle right,
      psc.RNIdentityOnContextPair left middle →
      psc.RNIdentityOnContextPair middle right →
      psc.RNIdentityOnContextPair left right →
      psc.RNDerivativeOnContextPair left right =
        psc.RNDerivativeOnContextPair left middle *
          psc.RNDerivativeOnContextPair middle right
  denominatorMergeRequiresRNIdentity :
    ∀ left right,
      psc.denominatorMergeAllowed left right ↔
        psc.RNIdentityOnContextPair left right
  ownerOnce :
    ∀ owner, psc.ownerSourceIntegrationCount psc.ownerLedger owner = 1
  repeatedOccurrenceDoesNotReintegrate :
    ∀ occurrence,
      psc.ownerSourceIntegrationCount psc.ownerLedger
        (psc.occurrenceOwner psc.ownerLedger occurrence) = 1

/-- Construct the D37 PSC-1 input from the exact UGSI observation and
primitive entrance. -/
noncomputable def psc1Input
    {SourceToken CompleteState ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace CompleteState] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    (psc : UGSI_PrimitiveSelfClosureConditions SourceToken CompleteState
      ObservationValue PrimitiveMark Destination SourceFamily OwnerLedger
      DenominatorPayload RNProvenance BorelViewIndex PrimitiveDraw
      FiniteViewFamily View ViewRefinement source) :
    UGSI_D37PSC1Receiving psc :=
  { d37InternalSource :=
      { observation := psc.observation
        observationMeasurable := psc.observationIsBorel
        entrance := psc.primitiveEntrance
        entranceMarkov := psc.primitiveEntranceIsProbability }
    observationIsSame := rfl
    entranceIsSame := rfl
    stateConditionedEntrance := psc.stateConditionedEntrance
    internalSourceConditioningIsExact := psc.PSC1InternalSource
    markovEntranceIsSame := rfl }

/-- Construct PSC-2 while deriving source preservation from the fixed source
identity carried by every state of this one UGSI carrier. -/
noncomputable def psc2Input
    {SourceToken CompleteState ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace CompleteState] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    (psc : UGSI_PrimitiveSelfClosureConditions SourceToken CompleteState
      ObservationValue PrimitiveMark Destination SourceFamily OwnerLedger
      DenominatorPayload RNProvenance BorelViewIndex PrimitiveDraw
      FiniteViewFamily View ViewRefinement source) :
    UGSI_D37PSC2Receiving psc :=
  { d37RecursiveInvariance :=
      { stateSourceIdentity := psc.sourceIdentityOfState
        generator := psc.recursiveConstructor
        generatorMeasurable := psc.recursiveConstructorIsBorel
        sourceIdentityPreserved := by
          intro state mark
          calc
            psc.sourceIdentityOfState (psc.recursiveConstructor (state, mark)) =
                source := psc.sourceIdentityIsFixed _
            _ = psc.sourceIdentityOfState state :=
              (psc.sourceIdentityIsFixed state).symm }
    sourceIdentityIsSame := rfl
    generatorIsSame := rfl
    recursiveCarrierInvariant := psc.PSC2RecursiveInvariance }

/-- Package the complete PSC-3 generation closure without dropping the
countable directed-limit or genuine same-source chart clauses. -/
def psc3Input
    {SourceToken CompleteState ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace CompleteState] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    (psc : UGSI_PrimitiveSelfClosureConditions SourceToken CompleteState
      ObservationValue PrimitiveMark Destination SourceFamily OwnerLedger
      DenominatorPayload RNProvenance BorelViewIndex PrimitiveDraw
      FiniteViewFamily View ViewRefinement source) :
    UGSI_D37PSC3Receiving psc :=
  { admittedFamilyGeneration := psc.PSC3AdmittedFamilyGeneration
    BorelViewClosure := psc.PSC3ClosureUnderBorelViewsOfCompleteStates
    finiteIterateClosure := psc.PSC3ClosureUnderFiniteConstructorIterates
    countableDirectedIterateClosure := psc.PSC3ClosureUnderCountableDirectedIterates
    sameSourceR1ChartClosure := psc.PSC3ClosureUnderGenuineSameSourceR1Charts
    sameSourceR1ChartPreservesIdentity := psc.sameSourceR1ChartPreservesSource }

/-- Package PSC-4's exact complete-destination kernel and the original
countable destination partition. -/
def psc4Input
    {SourceToken CompleteState ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace CompleteState] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    (psc : UGSI_PrimitiveSelfClosureConditions SourceToken CompleteState
      ObservationValue PrimitiveMark Destination SourceFamily OwnerLedger
      DenominatorPayload RNProvenance BorelViewIndex PrimitiveDraw
      FiniteViewFamily View ViewRefinement source) :
    UGSI_D37PSC4Receiving psc :=
  { destinationTagIsSame := psc.destinationTag
    destinationTagIsSame_eq := rfl
    fullDestinationRow := psc.completeDestinationKernel
    fullDestinationRowIsSame := rfl
    fullDestinationRowIsExactFullStateReadout :=
      psc.completeDestinationKernelIsSameFullRow
    fullDestinationRowIsProbability := psc.completeDestinationKernelIsProbability
    cellsMeasurable := psc.destinationCellsAreMeasurable
    cellsPairwiseDisjoint := psc.destinationCellsArePairwiseDisjoint
    cellsExhaustive := psc.destinationCellsAreExhaustive }

/-- Package the original source measure and all PSC-5 denominator/RN/owner
identities. -/
def psc5Input
    {SourceToken CompleteState ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace CompleteState] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    (psc : UGSI_PrimitiveSelfClosureConditions SourceToken CompleteState
      ObservationValue PrimitiveMark Destination SourceFamily OwnerLedger
      DenominatorPayload RNProvenance BorelViewIndex PrimitiveDraw
      FiniteViewFamily View ViewRefinement source) :
    UGSI_D37PSC5Receiving psc :=
  { originalSourceMeasure := psc.originalSourceMeasure
    originalSourceMeasureIsSame := rfl
    sourceFibreRestriction := psc.contextSourceFibreMeasureIsOriginalRestriction
    denominatorIsActualFibreMass :=
      psc.PSC5DenominatorIsActualStateDependentSourceFibreMass
    RNComposition := psc.RNDerivativeComposition
    denominatorMergeRequiresRNIdentity :=
      psc.PSC5DistinctContextDenominatorsAreNotMergedWithoutRNIdentity
    ownerOnce := psc.PSC5MeasureIntegrityAndOwnerOnce
    repeatedOccurrenceDoesNotReintegrate :=
      psc.PSC5RepeatedOccurrencesDoNotRepeatPrimitiveOwnerIntegration }

/-- PSC-6: named receiving of the common primitive draw and its
Borel/projective regularity package.  This is definitionally the original
PSC-6 payload; it introduces no second primitive draw or additional premise. -/
def psc6Input
    {SourceToken CompleteState ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace CompleteState] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    (psc : UGSI_PrimitiveSelfClosureConditions SourceToken CompleteState
      ObservationValue PrimitiveMark Destination SourceFamily OwnerLedger
      DenominatorPayload RNProvenance BorelViewIndex PrimitiveDraw
      FiniteViewFamily View ViewRefinement source) :
    D37PSC6BorelProjectiveRegularity CompleteState PrimitiveDraw
      FiniteViewFamily View ViewRefinement :=
  psc.PSC6CommonPrimitiveDraw


/-- The six typed PSC inputs are now the six fields of one D37 primitive
self-closure record; no PSC slot is supplied independently. -/
noncomputable def ugsiToD37PrimitiveSelfClosure
    {SourceToken CompleteState ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace CompleteState] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    (psc : UGSI_PrimitiveSelfClosureConditions SourceToken CompleteState
      ObservationValue PrimitiveMark Destination SourceFamily OwnerLedger
      DenominatorPayload RNProvenance BorelViewIndex PrimitiveDraw
      FiniteViewFamily View ViewRefinement source) :
    D37PrimitiveSelfClosure CompleteState ObservationValue PrimitiveMark
      Destination (UGSI_D37PSC1Receiving psc) (UGSI_D37PSC2Receiving psc)
      (UGSI_D37PSC3Receiving psc) (UGSI_D37PSC4Receiving psc)
      (UGSI_D37PSC5Receiving psc)
      (D37PSC6BorelProjectiveRegularity CompleteState PrimitiveDraw
        FiniteViewFamily View ViewRefinement) :=
  { observation := psc.observation
    observationMeasurable := psc.observationIsBorel
    entrance := psc.primitiveEntrance
    entranceMarkov := psc.primitiveEntranceIsProbability
    psc1SourceConditioning := psc1Input psc
    generator := psc.recursiveConstructor
    generatorMeasurable := psc.recursiveConstructorIsBorel
    psc2RecursiveInvariance := psc2Input psc
    psc3AdmittedFamilyGeneration := psc3Input psc
    destinationTag := psc.destinationTag
    destinationTagMeasurable := psc.destinationTagIsBorel
    psc4CompleteDestinationRow := psc4Input psc
    psc5OwnerMeasureIntegrity := psc5Input psc
    psc6BorelProjectiveRegularity := psc6Input psc }


/-- Build one source-native D37 admission directly from the six typed PSC
receiving payloads and the original A0 grand-canonical measure generated
from the same epsilon and source datum. -/
noncomputable def ugsiToD37SourceNativeAdmission
    {SourceToken CompleteState ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace CompleteState] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    (psc : UGSI_PrimitiveSelfClosureConditions SourceToken CompleteState
      ObservationValue PrimitiveMark Destination SourceFamily OwnerLedger
      DenominatorPayload RNProvenance BorelViewIndex PrimitiveDraw
      FiniteViewFamily View ViewRefinement source)
    (epsilon : ℝ≥0) (sourceDatum : UGSLean.A0.A0OriginalSourceDatum) :
    UGSLean.D37SourceClosure.D37SourceNativeAdmission
      CompleteState ObservationValue PrimitiveMark Destination
      (UGSI_D37PSC1Receiving psc) (UGSI_D37PSC2Receiving psc)
      (UGSI_D37PSC3Receiving psc) (UGSI_D37PSC4Receiving psc)
      (UGSI_D37PSC5Receiving psc)
      (D37PSC6BorelProjectiveRegularity CompleteState PrimitiveDraw
        FiniteViewFamily View ViewRefinement) :=
  { observation := psc.observation
    observationMeasurable := psc.observationIsBorel
    entrance := psc.primitiveEntrance
    entranceMarkov := psc.primitiveEntranceIsProbability
    generator := psc.recursiveConstructor
    generatorMeasurable := psc.recursiveConstructorIsBorel
    destinationTag := psc.destinationTag
    destinationTagMeasurable := psc.destinationTagIsBorel
    originalA0MotherMeasure :=
      UGSLean.A0.a0OriginalGrandCanonicalMeasure epsilon sourceDatum
    psc3FamilyMeasure :=
      UGSLean.A0.a0OriginalGrandCanonicalMeasure epsilon sourceDatum
    psc3FamilyMeasureIsOriginalMother := rfl
    psc1SourceConditioning := psc1Input psc
    psc2RecursiveInvariance := psc2Input psc
    psc3AdmittedFamilyGeneration := psc3Input psc
    psc4CompleteDestinationRow := psc4Input psc
    psc5OwnerMeasureIntegrity := psc5Input psc
    psc6BorelProjectiveRegularity := psc.PSC6CommonPrimitiveDraw }

/-- The UGSI PSC carrier, original A0 source datum and measurable state-view
jointly produce the existing D37 source-native path closure.  Its initial
state law is definitionally the original A0 grand-canonical measure pushed
through the source-native state view. -/
noncomputable def ugsiToD37SourceNativePathClosure
    {SourceToken CompleteState ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace CompleteState] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    [MeasurableSpace UGSLean.A0.A0GrandCanonicalSpace]
    (psc : UGSI_PrimitiveSelfClosureConditions SourceToken CompleteState
      ObservationValue PrimitiveMark Destination SourceFamily OwnerLedger
      DenominatorPayload RNProvenance BorelViewIndex PrimitiveDraw
      FiniteViewFamily View ViewRefinement source)
    (epsilon : ℝ≥0) (sourceDatum : UGSLean.A0.A0OriginalSourceDatum)
    (stateView : UGSLean.A0.A0GrandCanonicalSpace → CompleteState)
    (stateViewMeasurable : Measurable stateView)
    (endIndexData : (n : ℕ) → D37PrefixEndIndex n)
    (lastStateMeasurable :
      ∀ n, Measurable (d37PrefixLastState n (endIndexData n))) :
    UGSLean.D37SourceClosure.D37SourceNativePathClosure
      CompleteState ObservationValue PrimitiveMark Destination
      (UGSI_D37PSC1Receiving psc) (UGSI_D37PSC2Receiving psc)
      (UGSI_D37PSC3Receiving psc) (UGSI_D37PSC4Receiving psc)
      (UGSI_D37PSC5Receiving psc)
      (D37PSC6BorelProjectiveRegularity CompleteState PrimitiveDraw
        FiniteViewFamily View ViewRefinement)
      (ugsiToD37SourceNativeAdmission psc epsilon sourceDatum) :=
  let admission := ugsiToD37SourceNativeAdmission psc epsilon sourceDatum
  let stateKernel :=
    UGSCore.endogenousRecursiveKernel psc.observation psc.observationIsBorel
      psc.primitiveEntrance psc.primitiveEntranceIsProbability
      psc.recursiveConstructor psc.recursiveConstructorIsBorel
  letI : IsMarkovKernel stateKernel :=
    UGSCore.endogenousRecursiveKernel_isMarkov psc.observation
      psc.observationIsBorel psc.primitiveEntrance
      psc.primitiveEntranceIsProbability psc.recursiveConstructor
      psc.recursiveConstructorIsBorel
  { initialStateMeasure :=
      Measure.map stateView
        (UGSLean.A0.a0OriginalGrandCanonicalMeasure epsilon sourceDatum)
    stateView := stateView
    stateViewMeasurable := stateViewMeasurable
    initialStateMeasureIsExactA0StateView := rfl
    endIndexData := endIndexData
    lastStateMeasurable := lastStateMeasurable
    oneStepKernel := stateKernel
    oneStepKernelIsTheAdmissionKernel := rfl
    oneStepKernelMarkov :=
      UGSCore.endogenousRecursiveKernel_isMarkov psc.observation
        psc.observationIsBorel psc.primitiveEntrance
        psc.primitiveEntranceIsProbability psc.recursiveConstructor
        psc.recursiveConstructorIsBorel
    completeDestinationKernel :=
      UGSCore.endogenousCompleteDestinationKernel stateKernel
        psc.destinationTag psc.destinationTagIsBorel
    completeDestinationKernelIsSameAdmissionRow := rfl
    completeDestinationKernelMarkov :=
      UGSCore.endogenousCompleteDestinationKernel_isMarkov stateKernel
        (UGSCore.endogenousRecursiveKernel_isMarkov psc.observation
          psc.observationIsBorel psc.primitiveEntrance
          psc.primitiveEntranceIsProbability psc.recursiveConstructor
          psc.recursiveConstructorIsBorel)
        psc.destinationTag psc.destinationTagIsBorel }

/-- The initial state marginal is exactly the original A0 grand-canonical
source measure pushed through the fixed state-view map. -/
theorem ugsiToD37PathClosure_initialMeasure
    {SourceToken CompleteState ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace CompleteState] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    [MeasurableSpace UGSLean.A0.A0GrandCanonicalSpace]
    (psc : UGSI_PrimitiveSelfClosureConditions SourceToken CompleteState
      ObservationValue PrimitiveMark Destination SourceFamily OwnerLedger
      DenominatorPayload RNProvenance BorelViewIndex PrimitiveDraw
      FiniteViewFamily View ViewRefinement source)
    (epsilon : ℝ≥0) (sourceDatum : UGSLean.A0.A0OriginalSourceDatum)
    (stateView : UGSLean.A0.A0GrandCanonicalSpace → CompleteState)
    (stateViewMeasurable : Measurable stateView)
    (endIndexData : (n : ℕ) → D37PrefixEndIndex n)
    (lastStateMeasurable :
      ∀ n, Measurable (d37PrefixLastState n (endIndexData n))) :
    (ugsiToD37SourceNativePathClosure psc epsilon sourceDatum stateView
      stateViewMeasurable endIndexData lastStateMeasurable).initialStateMeasure =
      Measure.map stateView
        (UGSLean.A0.a0OriginalGrandCanonicalMeasure epsilon sourceDatum) := rfl

/-- The A1 marked-source marginal is received by the same A0-to-native-state
view and therefore equals the initial state measure of the same D37 closure. -/
theorem ugsiToD37PathClosure_A1SourceMeasureReceiving
    {SourceToken CompleteState ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace CompleteState] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    [MeasurableSpace UGSLean.A0.A0GrandCanonicalSpace]
    {epsilon : ℝ≥0} {sourceDatum : UGSLean.A0.A0OriginalSourceDatum}
    {MarkPayload OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
      SourceCoordinateFibre DenominatorPayload : Type*}
    (lift : UGSLean.A1.A1OriginalMarkedSourceLift SourceToken source
      MarkPayload OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
      SourceCoordinateFibre DenominatorPayload epsilon sourceDatum)
    (psc : UGSI_PrimitiveSelfClosureConditions SourceToken CompleteState
      ObservationValue PrimitiveMark Destination SourceFamily OwnerLedger
      DenominatorPayload RNProvenance BorelViewIndex PrimitiveDraw
      FiniteViewFamily View ViewRefinement source)
    (stateView : UGSLean.A0.A0GrandCanonicalSpace → CompleteState)
    (stateViewMeasurable : Measurable stateView)
    (endIndexData : (n : ℕ) → D37PrefixEndIndex n)
    (lastStateMeasurable :
      ∀ n, Measurable (d37PrefixLastState n (endIndexData n))) :
    Measure.map (fun record => stateView (lift.primitiveProjection record))
      lift.markedSourceMeasure =
      (ugsiToD37SourceNativePathClosure psc epsilon sourceDatum stateView
        stateViewMeasurable endIndexData lastStateMeasurable).initialStateMeasure := by
  let admission := ugsiToD37SourceNativeAdmission psc epsilon sourceDatum
  let pathClosure := ugsiToD37SourceNativePathClosure psc epsilon sourceDatum
    stateView stateViewMeasurable endIndexData lastStateMeasurable
  exact UGSLean.D37SourceClosure.d37SourceNativeA1StateViewMeasureReceiving
    admission pathClosure lift lift.primitiveMarginalPreserved


/-- Theorem 3.1 path-field receiving.  The abstract UGSI statement retains
its original Standard-Borel, consistency and uniqueness clauses, while this
identity lock forces its initial law, every finite law, countable path
measure and countable-prefix projections to be precisely those generated
by the same A0-initialized D37 A6 closure. -/
structure UGSI_D37Theorem31A6PathReceiving
    {SourceToken CompleteState ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace CompleteState] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    [MeasurableSpace UGSLean.A0.A0GrandCanonicalSpace]
    (psc : UGSI_PrimitiveSelfClosureConditions SourceToken CompleteState
      ObservationValue PrimitiveMark Destination SourceFamily OwnerLedger
      DenominatorPayload RNProvenance BorelViewIndex PrimitiveDraw
      FiniteViewFamily View ViewRefinement source)
    (epsilon : ℝ≥0) (sourceDatum : UGSLean.A0.A0OriginalSourceDatum)
    (stateView : UGSLean.A0.A0GrandCanonicalSpace → CompleteState)
    (stateViewMeasurable : Measurable stateView)
    (endIndexData : (n : ℕ) → D37PrefixEndIndex n)
    (lastStateMeasurable :
      ∀ n, Measurable (d37PrefixLastState n (endIndexData n)))
    (closure : UGSLean.D37SourceClosure.D37SourceNativePathClosure
      CompleteState ObservationValue PrimitiveMark Destination
      (UGSI_D37PSC1Receiving psc) (UGSI_D37PSC2Receiving psc)
      (UGSI_D37PSC3Receiving psc) (UGSI_D37PSC4Receiving psc)
      (UGSI_D37PSC5Receiving psc)
      (D37PSC6BorelProjectiveRegularity CompleteState PrimitiveDraw
        FiniteViewFamily View ViewRefinement)
      (ugsiToD37SourceNativeAdmission psc epsilon sourceDatum))
    (statement : UGSI_D37Theorem31Statement SourceToken CompleteState
      ObservationValue PrimitiveMark Destination SourceFamily OwnerLedger
      DenominatorPayload RNProvenance BorelViewIndex PrimitiveDraw
      FiniteViewFamily View ViewRefinement source psc
      (fun n => D37FinitePrefix CompleteState n) (ℕ → CompleteState)) where
  initialPathLawIsA6 :
    statement.initialPathLaw =
      UGSLean.D37StageKernel.d37SourceNativeA6FinitePathLawFromInitialMeasure
        closure closure.initialStateMeasure 0
  finitePathLawIsA6 :
    statement.finitePathLaw =
      fun n =>
        UGSLean.D37StageKernel.d37SourceNativeA6FinitePathLawFromInitialMeasure
          closure closure.initialStateMeasure n
  countablePathMeasureIsA6 :
    statement.countablePathMeasure =
      UGSLean.D37StageKernel.d37SourceNativeA6CountablePathMeasureFromInitialMeasure
        closure closure.initialStateMeasure
  countablePrefixProjectionIsA6 :
    statement.countablePrefixProjection = fun n => frestrictLe n
  finitePrefixProjectionIsRestriction :
    statement.prefixProjection =
      fun m n h path i => path ⟨i.1, le_trans i.2 h⟩

/-- Once the identity lock is installed, Theorem 3.1's stated countable
marginal identity is exactly the already-constructed A6 marginal theorem. -/
theorem ugsiD37Theorem31_countableMarginals_fromA6
    {SourceToken CompleteState ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace CompleteState] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    [MeasurableSpace UGSLean.A0.A0GrandCanonicalSpace]
    {psc : UGSI_PrimitiveSelfClosureConditions SourceToken CompleteState
      ObservationValue PrimitiveMark Destination SourceFamily OwnerLedger
      DenominatorPayload RNProvenance BorelViewIndex PrimitiveDraw
      FiniteViewFamily View ViewRefinement source}
    {epsilon : ℝ≥0} {sourceDatum : UGSLean.A0.A0OriginalSourceDatum}
    {stateView : UGSLean.A0.A0GrandCanonicalSpace → CompleteState}
    {stateViewMeasurable : Measurable stateView}
    {endIndexData : (n : ℕ) → D37PrefixEndIndex n}
    {lastStateMeasurable :
      ∀ n, Measurable (d37PrefixLastState n (endIndexData n))}
    {closure : UGSLean.D37SourceClosure.D37SourceNativePathClosure
      CompleteState ObservationValue PrimitiveMark Destination
      (UGSI_D37PSC1Receiving psc) (UGSI_D37PSC2Receiving psc)
      (UGSI_D37PSC3Receiving psc) (UGSI_D37PSC4Receiving psc)
      (UGSI_D37PSC5Receiving psc)
      (D37PSC6BorelProjectiveRegularity CompleteState PrimitiveDraw
        FiniteViewFamily View ViewRefinement)
      (ugsiToD37SourceNativeAdmission psc epsilon sourceDatum)}
    {statement : UGSI_D37Theorem31Statement SourceToken CompleteState
      ObservationValue PrimitiveMark Destination SourceFamily OwnerLedger
      DenominatorPayload RNProvenance BorelViewIndex PrimitiveDraw
      FiniteViewFamily View ViewRefinement source psc
      (fun n => D37FinitePrefix CompleteState n) (ℕ → CompleteState)}
    (receiving : UGSI_D37Theorem31A6PathReceiving psc epsilon sourceDatum
      stateView stateViewMeasurable endIndexData lastStateMeasurable
      closure statement)
    (n : ℕ) :
    Measure.map (statement.countablePrefixProjection n)
      statement.countablePathMeasure = statement.finitePathLaw n := by
  rw [receiving.countablePrefixProjectionIsA6,
    receiving.countablePathMeasureIsA6,
    receiving.finitePathLawIsA6]
  exact UGSLean.D37StageKernel.d37SourceNativeA6CountablePathMeasureHasExactFiniteMarginals
    closure closure.initialStateMeasure n


/-- Source-bound owner-registry join for P1--P7.  The P1--P7 incidence map
and the PSC ledger map are fixed by the same UGSI carrier; this record then
requires the actual D37 source-bound registry at the selected native state
to have exactly that incidence map.  The registry itself remains the
source-bound object, with its immutable root identity and first-occurrence
data, rather than being replaced by a bare function. -/
structure UGSI_D37P1P7SourceBoundOwnerRegistryReceiving
    {SourceToken CompleteState ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace CompleteState] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    [MeasurableSpace (UGSLean.Source.SourceIdentity SourceToken)]
    (psc : UGSI_PrimitiveSelfClosureConditions SourceToken CompleteState
      ObservationValue PrimitiveMark Destination SourceFamily OwnerLedger
      DenominatorPayload RNProvenance BorelViewIndex PrimitiveDraw
      FiniteViewFamily View ViewRefinement source)
    (epsilon : ℝ≥0) (sourceDatum : UGSLean.A0.A0OriginalSourceDatum)
    (GenealogyPayload OwnerProvenance OccurrencePayload ChronologyPayload
      InsertionProvenance AliasPayload IncidencePayload : Type*)
    (state : CompleteState)
    (p1p7OwnerRegistryIncidence : ℕ → ℕ)
    (bound : UGSLean.D37SourceClosure.D37SourceNativeSourceBoundAdmission
      CompleteState ObservationValue PrimitiveMark Destination
      (UGSI_D37PSC1Receiving psc) (UGSI_D37PSC2Receiving psc)
      (UGSI_D37PSC3Receiving psc) (UGSI_D37PSC4Receiving psc)
      (UGSI_D37PSC5Receiving psc)
      (D37PSC6BorelProjectiveRegularity CompleteState PrimitiveDraw
        FiniteViewFamily View ViewRefinement)
      SourceToken source ℕ ℕ GenealogyPayload OwnerProvenance
      OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
      IncidencePayload ℕ ℕ ℕ ℕ) where
  boundAdmissionIsSameUGSIAdmission :
    bound.admission =
      ugsiToD37SourceNativeAdmission psc epsilon sourceDatum
  p1p7IncidenceIsPSC :
    p1p7OwnerRegistryIncidence = psc.occurrenceOwner psc.ownerLedger
  sourceBoundRegistryIsSamePSC :
    (bound.ownerRegistry state).occurrence_owner =
      psc.occurrenceOwner psc.ownerLedger

/-- The P1--P7 owner/occurrence incidence is the incidence of the actual
source-bound D37 registry, not merely a parallel ledger function. -/
theorem p1p7OwnerIncidence_eq_sourceBoundRegistry
    {SourceToken CompleteState ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace CompleteState] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    [MeasurableSpace (UGSLean.Source.SourceIdentity SourceToken)]
    {psc : UGSI_PrimitiveSelfClosureConditions SourceToken CompleteState
      ObservationValue PrimitiveMark Destination SourceFamily OwnerLedger
      DenominatorPayload RNProvenance BorelViewIndex PrimitiveDraw
      FiniteViewFamily View ViewRefinement source}
    {epsilon : ℝ≥0} {sourceDatum : UGSLean.A0.A0OriginalSourceDatum}
    {GenealogyPayload OwnerProvenance OccurrencePayload ChronologyPayload
      InsertionProvenance AliasPayload IncidencePayload : Type*}
    {state : CompleteState} {p1p7OwnerRegistryIncidence : ℕ → ℕ}
    {bound : UGSLean.D37SourceClosure.D37SourceNativeSourceBoundAdmission
      CompleteState ObservationValue PrimitiveMark Destination
      (UGSI_D37PSC1Receiving psc) (UGSI_D37PSC2Receiving psc)
      (UGSI_D37PSC3Receiving psc) (UGSI_D37PSC4Receiving psc)
      (UGSI_D37PSC5Receiving psc)
      (D37PSC6BorelProjectiveRegularity CompleteState PrimitiveDraw
        FiniteViewFamily View ViewRefinement)
      SourceToken source ℕ ℕ GenealogyPayload OwnerProvenance
      OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
      IncidencePayload ℕ ℕ ℕ ℕ}
    (receiving : UGSI_D37P1P7SourceBoundOwnerRegistryReceiving psc
      epsilon sourceDatum GenealogyPayload OwnerProvenance OccurrencePayload
      ChronologyPayload InsertionProvenance AliasPayload IncidencePayload
      state p1p7OwnerRegistryIncidence bound) :
    p1p7OwnerRegistryIncidence =
      (bound.ownerRegistry state).occurrence_owner :=
  receiving.p1p7IncidenceIsPSC.trans
    receiving.sourceBoundRegistryIsSamePSC.symm

end UGSLean.UGSID37PSCReceiving
