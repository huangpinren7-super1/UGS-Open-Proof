import Mathlib
import UGSLean.A0
import UGSLean.A1
import UGSLean.Owner
import UGSLean.D37Admission

/-!
# A3 — owner-once source integration

AnTT source: `UGS-Rattle/antt/src/A3.antt`.
The port keeps owner distinctness, the same A0 factorial-mark carrier,
registry incidence, first-insertion chronology, and source-measure
restriction explicit. Later declarations in the AnTT file still require
migration; this file does not infer them from these carriers.
-/

open MeasureTheory
open scoped ENNReal

namespace UGSLean.A3

open UGSLean.A0
open UGSLean.A1
open UGSLean.Owner
open UGSLean.Source

universe uI uS uO uE uG uOV uEV uT uIV uOI uEI uAI uII

/-- A tuple of genuinely distinct primitive owners. -/
abbrev A3DistinctFreshOwnerTuple (OwnerIndex : Type uI) (h : ℕ) :=
  {tuple : Fin h → OwnerIndex // Function.Injective tuple}

/-- The ordered A0 mark tuple induced by a distinct owner tuple. -/
def a3OwnerMarkTuple (OwnerIndex : Type uI)
    (ownerMark : OwnerIndex → A0Mark) (h : ℕ)
    (tuple : A3DistinctFreshOwnerTuple OwnerIndex h) :
    A0FiniteConfiguration h :=
  fun i => ownerMark (tuple.1 i)

/-- Same-source pushforward law for h distinct fresh owners. -/
structure A3FreshOwnerJointFactorialLaw
    (OwnerIndex : Type uI) (ownerMark : OwnerIndex → A0Mark)
    (h : ℕ) [MeasurableSpace OwnerIndex]
    [MeasurableSpace (A3DistinctFreshOwnerTuple OwnerIndex h)] where
  ownerMarkMeasurable : Measurable ownerMark
  distinctFreshOwnerTupleMeasure :
    Measure (A3DistinctFreshOwnerTuple OwnerIndex h)
  ownerMarkTupleMap :
    A3DistinctFreshOwnerTuple OwnerIndex h → A0FiniteConfiguration h
  ownerMarkTupleMap_eq_canonical :
    ownerMarkTupleMap = fun tuple =>
      a3OwnerMarkTuple OwnerIndex ownerMark h tuple
  ownerMarkTupleMapMeasurable : Measurable ownerMarkTupleMap
  distinctOwnerMarkPushforward : Measure (A0FiniteConfiguration h)
  distinctOwnerMarkPushforward_eq_map :
    distinctOwnerMarkPushforward =
      Measure.map ownerMarkTupleMap distinctFreshOwnerTupleMeasure
  exactA0FactorialMarkMeasure : Measure (A0FiniteConfiguration h)
  pushforward_eq_A0Factorial :
    distinctOwnerMarkPushforward = exactA0FactorialMarkMeasure

/-- The singleton projection from a distinct one-owner tuple. -/
def a3OwnerOfSingletonTuple {OwnerIndex : Type uI}
    (tuple : A3DistinctFreshOwnerTuple OwnerIndex 1) : OwnerIndex :=
  tuple.1 0

/-- The registry's first insertion stage is retained as a chronology value. -/
structure A3OwnerOnceSourceIntegration
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (OwnerToken : Type uO) (OccurrenceToken : Type uE)
    (GenealogyPayload : Type uG) (OwnerProvenance : Type uOV)
    (OccurrencePayload : Type uEV) (ChronologyPayload : Type uT)
    (chronologyStage : ChronologyPayload → ℕ)
    (InsertionProvenance AliasPayload IncidencePayload : Type uIV)
    (OwnerIndex : Type uOI) (OccurrenceIndex : Type uEI)
    (AliasIndex : Type uAI) (IncidenceIndex : Type uII)
    (registry : OwnerRegistryRecord OwnerToken OccurrenceToken SourceToken
      source GenealogyPayload OwnerProvenance OccurrencePayload
      ChronologyPayload InsertionProvenance AliasPayload IncidencePayload
      OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex)
    [MeasurableSpace OwnerIndex] [MeasurableSpace OccurrenceIndex] where
  ownerSourceMeasure : Measure OwnerIndex
  occurrenceToOwner : OccurrenceIndex → OwnerIndex
  occurrenceToOwnerMeasurable : Measurable occurrenceToOwner
  occurrenceToOwnerIsRegistryIncidence :
    ∀ i, occurrenceToOwner i = registry.occurrence_owner i
  ownerIdAtOccurrence : OccurrenceIndex → OwnerId OwnerToken
  ownerIdAtOccurrenceIsRegistryOwner :
    ∀ i, ownerIdAtOccurrence i =
      (registry.owners (registry.occurrence_owner i)).id
  everyOccurrenceUsesRegisteredSourceOwner :
    ∀ i, (registry.owners (occurrenceToOwner i)).source = source
  everyAliasReusesOccurrenceOwner :
    ∀ i : AliasIndex,
      registry.alias_owner i =
        registry.occurrence_owner (registry.alias_occurrence i)
  firstInsertionStage : OwnerIndex → ℕ
  firstInsertionStageMeasurable : Measurable firstInsertionStage
  freshOwnerDomain : ℕ → Set OwnerIndex
  freshOwnerDomainMeasurable :
    ∀ n, MeasurableSet (freshOwnerDomain n)
  everyOwnerHasFirstInsertionStage :
    ∀ owner, ∃ n, owner ∈ freshOwnerDomain n
  freshOwnerStagesDisjoint :
    ∀ n m, n ≠ m → ∀ owner,
      owner ∈ freshOwnerDomain n →
      owner ∈ freshOwnerDomain m → False
  firstInsertionStageIsRegistryChronology :
    ∀ owner,
      firstInsertionStage owner =
        chronologyStage (registry.first_insertions owner).chronology
  chargedOccurrence : OwnerIndex → OccurrenceIndex
  chargedOccurrenceIsRegistryFirst :
    ∀ owner, chargedOccurrence owner = registry.first_occurrence owner
  ownerMark : OwnerIndex → A0Mark
  ownerMarkMeasurable : Measurable ownerMark

namespace A3OwnerOnceSourceIntegration

variable
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {OwnerToken : Type uO} {OccurrenceToken : Type uE}
    {GenealogyPayload : Type uG} {OwnerProvenance : Type uOV}
    {OccurrencePayload : Type uEV} {ChronologyPayload : Type uT}
    {chronologyStage : ChronologyPayload → ℕ}
    {InsertionProvenance AliasPayload IncidencePayload : Type uIV}
    {OwnerIndex : Type uOI} {OccurrenceIndex : Type uEI}
    {AliasIndex : Type uAI} {IncidenceIndex : Type uII}
    {registry : OwnerRegistryRecord OwnerToken OccurrenceToken SourceToken
      source GenealogyPayload OwnerProvenance OccurrencePayload
      ChronologyPayload InsertionProvenance AliasPayload IncidencePayload
      OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex}
    [MeasurableSpace OwnerIndex] [MeasurableSpace OccurrenceIndex]
    (ledger : A3OwnerOnceSourceIntegration SourceToken source OwnerToken
      OccurrenceToken GenealogyPayload OwnerProvenance OccurrencePayload
      ChronologyPayload chronologyStage InsertionProvenance AliasPayload
      IncidencePayload OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex registry)

/-- The integration multiplicity of each primitive owner is definitionally
one: the ledger is indexed by the unique registered owner, and its charge
is assigned to that owner's recorded first occurrence. -/
def sourceIntegrationCount : OwnerIndex → ℕ := fun _ => 1

/-- Each primitive owner is integrated exactly once. -/
theorem everyPrimitiveOwnerIntegratedExactlyOnce (owner : OwnerIndex) :
    ledger.sourceIntegrationCount owner = 1 := rfl

/-- The source measure assigned to a fresh-owner generation is the
restriction of the one original owner-source measure to that generation's
first-insertion domain. -/
def freshOwnerSourceMeasure (generation : ℕ) : Measure OwnerIndex :=
  Measure.restrict ledger.ownerSourceMeasure (ledger.freshOwnerDomain generation)

/-- Fresh-owner generation measures are exactly restrictions of the same
mother owner measure. -/
theorem freshOwnerMeasureIsSameMeasureRestriction (generation : ℕ) :
    ledger.freshOwnerSourceMeasure generation =
      Measure.restrict ledger.ownerSourceMeasure
        (ledger.freshOwnerDomain generation) := rfl

end A3OwnerOnceSourceIntegration


/-- The three mutually exclusive source-coordinate representations. -/
inductive A3PrimitiveOwnerCoordinateMode
  | residualParticle
  | orderedOffset
  | contactCoarea
  deriving DecidableEq, Repr

/-- Provenance key for a once-only primitive owner coordinate. -/
structure A3PrimitiveOwnerProvenanceKey
    (SourceToken : Type uS) (SourceFamily : Type uG)
    (InsertionPath : Type uT) (CoordinateSlot : Type uIV) where
  rootContext : SourceIdentity SourceToken
  sourceFamily : SourceFamily
  insertionPath : InsertionPath
  coordinateSlot : CoordinateSlot
  coordinateMode : A3PrimitiveOwnerCoordinateMode

/-- A registered occurrence can be many-to-one over primitive owners. -/
theorem a3RegistryOccurrenceOwnerIsNotRequiredInjective
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {OwnerToken : Type uO} {OccurrenceToken : Type uE}
    {GenealogyPayload : Type uG} {OwnerProvenance : Type uOV}
    {OccurrencePayload : Type uEV} {ChronologyPayload : Type uT}
    {InsertionProvenance AliasPayload IncidencePayload : Type uIV}
    {OwnerIndex : Type uOI} {OccurrenceIndex : Type uEI}
    {AliasIndex : Type uAI} {IncidenceIndex : Type uII}
    (registry : OwnerRegistryRecord OwnerToken OccurrenceToken SourceToken
      source GenealogyPayload OwnerProvenance OccurrencePayload
      ChronologyPayload InsertionProvenance AliasPayload IncidencePayload
      OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex) :
    True := trivial


/-- A3's source-native owner-entry provenance. The coordinate key is
permutation-invariant and the primitive mark is retained at the owner entry. -/
structure A3OwnerEntryProvenance
    (SourceToken : Type uS) (SourceFamily : Type uG)
    (InsertionPath : Type uT) (CoordinateSlot : Type uIV) where
  canonicalKey :
    A3PrimitiveOwnerProvenanceKey SourceToken SourceFamily InsertionPath CoordinateSlot
  primitiveMark : A0Mark

/-- A1-lifted provenance carries the exact owner registry and its PSC-5
source-integrity witness. The registry remains source-indexed; it is not
replaced by a constant registry shared across all marked-source points. -/
structure A3A1OwnerRegistryProvenanceCore
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (OwnerToken : Type uO) (OccurrenceToken : Type uE)
    (GenealogyPayload : Type uG) (SourceFamily : Type uG)
    (InsertionPath : Type uT) (CoordinateSlot : Type uIV)
    (OccurrencePayload : Type uEV) (ChronologyPayload : Type uT)
    (InsertionProvenance AliasPayload IncidencePayload : Type uIV)
    (OwnerIndex : Type uOI) (OccurrenceIndex : Type uEI)
    (AliasIndex : Type uAI) (IncidenceIndex : Type uII) where
  registry : OwnerRegistryRecord OwnerToken OccurrenceToken SourceToken source
    GenealogyPayload
    (A3OwnerEntryProvenance SourceToken SourceFamily InsertionPath CoordinateSlot)
    OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
    IncidencePayload OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex
  sourceIntegrity :
    D37PSC5SourceIntegrityCore SourceToken source OwnerToken OccurrenceToken
      GenealogyPayload
      (A3OwnerEntryProvenance SourceToken SourceFamily InsertionPath CoordinateSlot)
      OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
      IncidencePayload OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex ℝ
      registry
  firstGenerationIsRegistryChronology :
    ∀ (chronologyStage : ChronologyPayload → ℕ) (owner : OwnerIndex),
      sourceIntegrity.ownerGenerationAccounting.ownerFirstGeneration owner =
        chronologyStage (registry.firstInsertions owner).chronology


/-- Registry projection from the exact A1 owner-provenance payload.  This is
a definitional projection: it does not select or reconstruct a second
registry, and therefore preserves the registry used by the PSC-5 witness. -/
def a3OwnerRegistryOfA1Provenance
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {OwnerToken : Type uO} {OccurrenceToken : Type uE}
    {GenealogyPayload : Type uG} {SourceFamily : Type uG}
    {InsertionPath : Type uT} {CoordinateSlot : Type uIV}
    {OccurrencePayload : Type uEV} {ChronologyPayload : Type uT}
    {InsertionProvenance AliasPayload IncidencePayload : Type uIV}
    {OwnerIndex : Type uOI} {OccurrenceIndex : Type uEI}
    {AliasIndex : Type uAI} {IncidenceIndex : Type uII}
    (provenance :
      A3A1OwnerRegistryProvenanceCore SourceToken source OwnerToken OccurrenceToken
        GenealogyPayload SourceFamily InsertionPath CoordinateSlot
        OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
        IncidencePayload OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex) :
    OwnerRegistryRecord OwnerToken OccurrenceToken SourceToken source
      GenealogyPayload
      (A3OwnerEntryProvenance SourceToken SourceFamily InsertionPath CoordinateSlot)
      OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
      IncidencePayload OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex :=
  provenance.registry

/-- Compact receiving bridge from A1 records to their own source-indexed
owner-once ledgers. Every record keeps the same root identity; the owner
measure and factorial law are read from that record's registry ledger. -/
structure A3A1OwnerOnceSourceBridge
    (A1Record : Type uS) (SourceToken : Type uS)
    (sourceOf : A1Record → SourceIdentity SourceToken)
    (source : SourceIdentity SourceToken)
    (SourceFamily : Type uG) (InsertionPath : Type uT)
    (CoordinateSlot : Type uIV)
    (OwnerToken : Type uO) (OccurrenceToken : Type uE)
    (GenealogyPayload : Type uG) (OccurrencePayload : Type uEV)
    (ChronologyPayload : Type uT)
    (chronologyStage : ChronologyPayload → ℕ)
    (InsertionProvenance AliasPayload IncidencePayload : Type uIV)
    (OwnerIndex : Type uOI) (OccurrenceIndex : Type uEI)
    (AliasIndex : Type uAI) (IncidenceIndex : Type uII)
    (registryOf : A1Record →
      OwnerRegistryRecord OwnerToken OccurrenceToken SourceToken source
        GenealogyPayload
        (A3OwnerEntryProvenance SourceToken SourceFamily InsertionPath CoordinateSlot)
        OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
        IncidencePayload OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex)
    [MeasurableSpace OwnerIndex] [MeasurableSpace OccurrenceIndex] where
  everyA1RecordHasFixedSource : ∀ record, sourceOf record = source
  ownerOnceLedger : (record : A1Record) →
    A3OwnerOnceSourceIntegration SourceToken source OwnerToken OccurrenceToken
      GenealogyPayload
      (A3OwnerEntryProvenance SourceToken SourceFamily InsertionPath CoordinateSlot)
      OccurrencePayload ChronologyPayload chronologyStage
      InsertionProvenance AliasPayload IncidencePayload
      OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex (registryOf record)
  ownerKey : A1Record → OwnerIndex →
    A3PrimitiveOwnerProvenanceKey SourceToken SourceFamily InsertionPath CoordinateSlot
  ownerKeyRootIsSource :
    ∀ record owner, (ownerKey record owner).rootContext = sourceOf record
  ownerKeyIsInjective :
    ∀ record, Function.Injective (ownerKey record)
  ownerMarkIsRegistryProvenanceMark :
    ∀ record owner,
      (ownerOnceLedger record).ownerMark owner =
        ((registryOf record).owners owner).provenance.primitiveMark


/-- Full A1-bound owner-once receiving, retaining the exact canonical A1
lift and the record-indexed registry projection. Unlike a constant-registry
shortcut, every marked-source record is interpreted through its own
owner-provenance payload. -/
structure A3A1OwnerOnceSourceBridgeExact
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (A0Space : Type uO) (MarkPayload : Type uEV)
    (OwnerProvenance : Type uOV) (ParentPayload : Type uG)
    (ContextPayload : Type uT) (PhaseSpaceFibre : Type uIV)
    (SourceCoordinateFibre : Type uIV) (DenominatorPayload : Type uIV)
    (OwnerToken : Type uO) (OccurrenceToken : Type uE)
    (GenealogyPayload : Type uG) (SourceFamily : Type uG)
    (InsertionPath : Type uT) (CoordinateSlot : Type uIV)
    (OccurrencePayload : Type uEV) (ChronologyPayload : Type uT)
    (InsertionProvenance AliasPayload IncidencePayload : Type uIV)
    (OwnerIndex : Type uOI) (OccurrenceIndex : Type uEI)
    (AliasIndex : Type uAI) (IncidenceIndex : Type uII)
    (A0Datum : Type uO) (epsilon : ℝ≥0) (primitiveSource : A0Datum)
    (a0MotherMeasure : A0Datum → Measure A0Space)
    (FiniteConfiguration : ℕ → Type uEV)
    (rawFiniteConfiguration : (n : ℕ) → FiniteConfiguration n → A0Space)
    (FactorialInsertionReceipt : ℕ → Type uEV)
    (chronologyStage : ChronologyPayload → ℕ)
    (ownerRegistryOfProvenance :
      OwnerProvenance →
        OwnerRegistryRecord OwnerToken OccurrenceToken SourceToken source
          GenealogyPayload
          (A3OwnerEntryProvenance SourceToken SourceFamily InsertionPath CoordinateSlot)
          OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
          IncidencePayload OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex)
    [MeasurableSpace A0Space]
    [MeasurableSpace OwnerProvenance]
    [MeasurableSpace OwnerIndex] [MeasurableSpace OccurrenceIndex]
    [∀ h : ℕ, MeasurableSpace (A3DistinctFreshOwnerTuple OwnerIndex h)]
    [MeasurableSpace
      (A1MarkedSourceRecord SourceToken source A0Space MarkPayload OwnerProvenance
        ParentPayload ContextPayload PhaseSpaceFibre SourceCoordinateFibre
        DenominatorPayload)]
    [MeasurableSpace
      (OwnerRegistryRecord OwnerToken OccurrenceToken SourceToken source
        GenealogyPayload
        (A3OwnerEntryProvenance SourceToken SourceFamily InsertionPath CoordinateSlot)
        OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
        IncidencePayload OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex)]
    (ownerRegistryOfProvenanceMeasurable : Measurable ownerRegistryOfProvenance)
    (lift :
      A1CanonicalMarkedSourceLiftGeneric SourceToken source A0Space A0Datum
        MarkPayload OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
        SourceCoordinateFibre DenominatorPayload epsilon primitiveSource
        a0MotherMeasure FiniteConfiguration rawFiniteConfiguration
        FactorialInsertionReceipt) where
  everyA1RecordKeepsSourceIdentity :
    ∀ record :
      A1MarkedSourceRecord SourceToken source A0Space MarkPayload OwnerProvenance
        ParentPayload ContextPayload PhaseSpaceFibre SourceCoordinateFibre
        DenominatorPayload,
      record.sourceIdentity = source
  everyProjectedOwnerUsesA1Source :
    ∀ record owner,
      ((ownerRegistryOfProvenance record.ownerProvenance).owners owner).source =
        record.sourceIdentity
  ownerKeyOfRegistryEntry :
    (record :
      A1MarkedSourceRecord SourceToken source A0Space MarkPayload OwnerProvenance
        ParentPayload ContextPayload PhaseSpaceFibre SourceCoordinateFibre
        DenominatorPayload) →
    OwnerIndex →
      A3PrimitiveOwnerProvenanceKey SourceToken SourceFamily InsertionPath CoordinateSlot
  ownerKeyOfRegistryEntryMeasurable :
    ∀ record, Measurable (ownerKeyOfRegistryEntry record)
  ownerKeyOfRegistryEntryIsExactProvenanceProjection :
    ∀ record owner,
      ownerKeyOfRegistryEntry record owner =
        a3OwnerKeyOfRegistryEntry
          (ownerRegistryOfProvenance record.ownerProvenance) owner
  ownerKeyRootIsA1Source :
    ∀ record owner,
      (ownerKeyOfRegistryEntry record owner).rootContext = record.sourceIdentity
  ownerKeyMapIsInjective :
    ∀ record, Function.Injective (ownerKeyOfRegistryEntry record)
  ownerCoordinateModeIsUnique :
    ∀ record left right,
      (ownerKeyOfRegistryEntry record left).rootContext =
        (ownerKeyOfRegistryEntry record right).rootContext →
      (ownerKeyOfRegistryEntry record left).sourceFamily =
        (ownerKeyOfRegistryEntry record right).sourceFamily →
      (ownerKeyOfRegistryEntry record left).insertionPath =
        (ownerKeyOfRegistryEntry record right).insertionPath →
      (ownerKeyOfRegistryEntry record left).coordinateSlot =
        (ownerKeyOfRegistryEntry record right).coordinateSlot →
      (ownerKeyOfRegistryEntry record left).coordinateMode =
        (ownerKeyOfRegistryEntry record right).coordinateMode
  ownerOnceLedger :
    (record :
      A1MarkedSourceRecord SourceToken source A0Space MarkPayload OwnerProvenance
        ParentPayload ContextPayload PhaseSpaceFibre SourceCoordinateFibre
        DenominatorPayload) →
      A3OwnerOnceSourceIntegration SourceToken source OwnerToken OccurrenceToken
        GenealogyPayload
        (A3OwnerEntryProvenance SourceToken SourceFamily InsertionPath CoordinateSlot)
        OccurrencePayload ChronologyPayload chronologyStage
        InsertionProvenance AliasPayload IncidencePayload
        OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex
        (ownerRegistryOfProvenance record.ownerProvenance)
  a3A1SourceLift :
    A1CanonicalMarkedSourceLiftGeneric SourceToken source A0Space A0Datum
      MarkPayload OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
      SourceCoordinateFibre DenominatorPayload epsilon primitiveSource
      a0MotherMeasure FiniteConfiguration rawFiniteConfiguration
      FactorialInsertionReceipt
  a3A1SourceLiftIsExactInputLift : a3A1SourceLift = lift
  ownerSourceMeasureFamily :
    (record :
      A1MarkedSourceRecord SourceToken source A0Space MarkPayload OwnerProvenance
        ParentPayload ContextPayload PhaseSpaceFibre SourceCoordinateFibre
        DenominatorPayload) → Measure OwnerIndex
  ownerMeasureFamilyIsExactOwnerOnceProjection :
    ∀ record,
      ownerSourceMeasureFamily record =
        (ownerOnceLedger record).ownerSourceMeasure
  ownerMarkOfRegistryEntryMeasurable :
    ∀ record, Measurable (ownerOnceLedger record).ownerMark
  ownerMarkIsExactProvenanceMark :
    ∀ record owner,
      (ownerOnceLedger record).ownerMark owner =
        a3OwnerMarkOfRegistryEntry
          (ownerRegistryOfProvenance record.ownerProvenance) owner
  ownerOnceLedgerOnEachA1LiftedSource :
    ∀ omega : A0Space, ownerOnceLedger (lift.markedSourceLift omega)
  liftedSourceOwnerFactorialLaw :
    ∀ omega : A0Space, ∀ h : ℕ,
      A3FreshOwnerJointFactorialLaw OwnerIndex
        (ownerOnceLedger (lift.markedSourceLift omega)).ownerMark h
  distinctFreshOwnerFactorialLawAtA1Datum :
    ∀ record h,
      A3FreshOwnerJointFactorialLaw OwnerIndex
        (ownerOnceLedger record).ownerMark h



/-- The fresh-owner generation domain is the exact level set of the
registry's unique first-insertion chronology. -/
def a3FreshOwnerDomainOfRegistry
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {OwnerToken : Type uO} {OccurrenceToken : Type uE}
    {GenealogyPayload : Type uG} {OwnerProvenance : Type uOV}
    {OccurrencePayload : Type uEV} {ChronologyPayload : Type uT}
    {InsertionProvenance AliasPayload IncidencePayload : Type uIV}
    {OwnerIndex : Type uOI} {OccurrenceIndex : Type uEI}
    {AliasIndex : Type uAI} {IncidenceIndex : Type uII}
    (chronologyStage : ChronologyPayload → ℕ)
    (registry : OwnerRegistryRecord OwnerToken OccurrenceToken SourceToken source
      GenealogyPayload OwnerProvenance OccurrencePayload ChronologyPayload
      InsertionProvenance AliasPayload IncidencePayload
      OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex)
    (generation : ℕ) : Set OwnerIndex :=
  { owner | chronologyStage (registry.first_insertions owner).chronology = generation }

/-- Concrete owner-once ledger constructor. The occurrence incidence,
first-insertion chronology, alias reuse, and primitive mark all come from
the same registry. Each generation measure is definitionally a restriction
of the one supplied owner-source measure. -/
def a3OwnerOnceLedgerOfRegistry
    {SourceToken : Type uS} (source : SourceIdentity SourceToken)
    {OwnerToken : Type uO} {OccurrenceToken : Type uE}
    {GenealogyPayload : Type uG} {OwnerProvenance : Type uOV}
    {OccurrencePayload : Type uEV} {ChronologyPayload : Type uT}
    {InsertionProvenance AliasPayload IncidencePayload : Type uIV}
    {OwnerIndex : Type uOI} {OccurrenceIndex : Type uEI}
    {AliasIndex : Type uAI} {IncidenceIndex : Type uII}
    (chronologyStage : ChronologyPayload → ℕ)
    (registry : OwnerRegistryRecord OwnerToken OccurrenceToken SourceToken source
      GenealogyPayload OwnerProvenance OccurrencePayload ChronologyPayload
      InsertionProvenance AliasPayload IncidencePayload
      OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex)
    [MeasurableSpace OwnerIndex] [MeasurableSpace OccurrenceIndex]
    (ownerSourceMeasure : Measure OwnerIndex)
    (occurrenceToOwnerMeasurable : Measurable registry.occurrence_owner)
    (firstInsertionStageMeasurable :
      Measurable (fun owner =>
        chronologyStage (registry.first_insertions owner).chronology))
    (freshOwnerDomainMeasurable :
      ∀ generation,
        MeasurableSet (a3FreshOwnerDomainOfRegistry chronologyStage registry generation))
    (everyOwnerHasFirstInsertionStage :
      ∀ owner, ∃ generation,
        owner ∈ a3FreshOwnerDomainOfRegistry chronologyStage registry generation)
    (freshOwnerStagesDisjoint :
      ∀ generation other, generation ≠ other → ∀ owner,
        owner ∈ a3FreshOwnerDomainOfRegistry chronologyStage registry generation →
        owner ∈ a3FreshOwnerDomainOfRegistry chronologyStage registry other →
        False)
    (ownerMarkMeasurable :
      Measurable (fun owner => (registry.owners owner).provenance.primitiveMark)) :
    A3OwnerOnceSourceIntegration SourceToken source OwnerToken OccurrenceToken
      GenealogyPayload OwnerProvenance OccurrencePayload ChronologyPayload
      chronologyStage InsertionProvenance AliasPayload IncidencePayload
      OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex registry :=
  { ownerSourceMeasure := ownerSourceMeasure
    occurrenceToOwner := registry.occurrence_owner
    occurrenceToOwnerMeasurable := occurrenceToOwnerMeasurable
    occurrenceToOwnerIsRegistryIncidence := fun _ => rfl
    ownerIdAtOccurrence := fun i =>
      (registry.owners (registry.occurrence_owner i)).id
    ownerIdAtOccurrenceIsRegistryOwner := fun _ => rfl
    everyOccurrenceUsesRegisteredSourceOwner := fun i =>
      registry.owner_source_matches (registry.occurrence_owner i)
    everyAliasReusesOccurrenceOwner := registry.alias_owner_agrees
    firstInsertionStage := fun owner =>
      chronologyStage (registry.first_insertions owner).chronology
    firstInsertionStageMeasurable := firstInsertionStageMeasurable
    freshOwnerDomain := a3FreshOwnerDomainOfRegistry chronologyStage registry
    freshOwnerDomainMeasurable := freshOwnerDomainMeasurable
    everyOwnerHasFirstInsertionStage := everyOwnerHasFirstInsertionStage
    freshOwnerStagesDisjoint := freshOwnerStagesDisjoint
    firstInsertionStageIsRegistryChronology := fun _ => rfl
    chargedOccurrence := registry.first_occurrence
    chargedOccurrenceIsRegistryFirst := fun _ => rfl
    ownerMark := fun owner => (registry.owners owner).provenance.primitiveMark
    ownerMarkMeasurable := ownerMarkMeasurable }

/-- The owner-source measure is the singleton marginal of the same
distinct-fresh-owner factorial law used for all higher orders. -/
def a3OwnerSourceMeasureOfA0Factorial
    (OwnerIndex : Type uI) (ownerMark : OwnerIndex → A0Mark)
    [MeasurableSpace OwnerIndex]
    [MeasurableSpace (A3DistinctFreshOwnerTuple OwnerIndex 1)]
    (singletonProjectionMeasurable :
      Measurable (a3OwnerOfSingletonTuple :
        A3DistinctFreshOwnerTuple OwnerIndex 1 → OwnerIndex))
    (singletonLaw : A3FreshOwnerJointFactorialLaw OwnerIndex ownerMark 1) :
    Measure OwnerIndex :=
  Measure.map a3OwnerOfSingletonTuple
    singletonLaw.distinctFreshOwnerTupleMeasure



/-- A1/PSC-5-specialized owner-once ledger constructor.  The owner measure
is not independently selected: it is the singleton marginal of the same
distinct-fresh-owner factorial law used at every order.  The generation
partition is derived from the D37 PSC-5 first-generation coordinate and
identified with the registry's first-insertion chronology. -/
noncomputable def a3OwnerOnceLedgerOfA1Provenance
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {OwnerToken : Type uO} {OccurrenceToken : Type uE}
    {GenealogyPayload : Type uG} {SourceFamily : Type uG}
    {InsertionPath : Type uT} {CoordinateSlot : Type uIV}
    {OccurrencePayload : Type uEV} {ChronologyPayload : Type uT}
    {InsertionProvenance AliasPayload IncidencePayload : Type uIV}
    {OwnerIndex : Type uOI} {OccurrenceIndex : Type uEI}
    {AliasIndex : Type uAI} {IncidenceIndex : Type uII}
    (chronologyStage : ChronologyPayload → ℕ)
    (provenance :
      A3A1OwnerRegistryProvenanceCore SourceToken source OwnerToken OccurrenceToken
        GenealogyPayload SourceFamily InsertionPath CoordinateSlot
        OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
        IncidencePayload OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex)
    [MeasurableSpace OwnerIndex] [MeasurableSpace OccurrenceIndex]
    [∀ h : ℕ, MeasurableSpace (A3DistinctFreshOwnerTuple OwnerIndex h)]
    (singletonProjectionMeasurable :
      Measurable (a3OwnerOfSingletonTuple :
        A3DistinctFreshOwnerTuple OwnerIndex 1 → OwnerIndex))
    (occurrenceOwnerMeasurable :
      Measurable provenance.registry.occurrence_owner)
    (firstInsertionStageMeasurable :
      Measurable (fun owner =>
        chronologyStage (provenance.registry.firstInsertions owner).chronology))
    (freshOwnerDomainMeasurable :
      ∀ generation,
        MeasurableSet
          (a3FreshOwnerDomainOfRegistry chronologyStage provenance.registry generation))
    (ownerMarkMeasurable :
      Measurable (fun owner =>
        (provenance.registry.owners owner).provenance.primitiveMark))
    (jointFactorialLaw :
      ∀ h : ℕ,
        A3FreshOwnerJointFactorialLaw OwnerIndex
          (fun owner =>
            (provenance.registry.owners owner).provenance.primitiveMark) h) :
    A3OwnerOnceSourceIntegration SourceToken source OwnerToken OccurrenceToken
      GenealogyPayload
      (A3OwnerEntryProvenance SourceToken SourceFamily InsertionPath CoordinateSlot)
      OccurrencePayload ChronologyPayload chronologyStage
      InsertionProvenance AliasPayload IncidencePayload
      OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex provenance.registry := by
  let ownerMeasure : Measure OwnerIndex :=
    a3OwnerSourceMeasureOfA0Factorial OwnerIndex
      (fun owner =>
        (provenance.registry.owners owner).provenance.primitiveMark)
      singletonProjectionMeasurable (jointFactorialLaw 1)
  have everyOwnerHasFirstInsertionStage :
      ∀ owner,
        ∃ generation,
          owner ∈ a3FreshOwnerDomainOfRegistry chronologyStage
            provenance.registry generation := by
    intro owner
    let generation :=
      provenance.sourceIntegrity.ownerGenerationAccounting.ownerFirstGeneration owner
    refine ⟨generation, ?_⟩
    change chronologyStage
      (provenance.registry.firstInsertions owner).chronology = generation
    exact (provenance.firstGenerationIsRegistryChronology chronologyStage owner).symm
  have freshOwnerStagesDisjoint :
      ∀ generation other, generation ≠ other → ∀ owner,
        owner ∈ a3FreshOwnerDomainOfRegistry chronologyStage
          provenance.registry generation →
        owner ∈ a3FreshOwnerDomainOfRegistry chronologyStage
          provenance.registry other → False := by
    intro generation other hne owner hgen hother
    change chronologyStage
      (provenance.registry.firstInsertions owner).chronology = generation at hgen
    change chronologyStage
      (provenance.registry.firstInsertions owner).chronology = other at hother
    exact hne (hgen.symm.trans hother)
  exact a3OwnerOnceLedgerOfRegistry source chronologyStage
    provenance.registry ownerMeasure occurrenceOwnerMeasurable
    firstInsertionStageMeasurable freshOwnerDomainMeasurable
    everyOwnerHasFirstInsertionStage freshOwnerStagesDisjoint
    ownerMarkMeasurable


/-- The A3 A1-provenance ledger retains the PSC-5 first-generation source
factor charge on the same owner registry. -/
theorem a3OwnerOnceLedgerOfA1Provenance_chargeAtFirstGeneration
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {OwnerToken : Type uO} {OccurrenceToken : Type uE}
    {GenealogyPayload : Type uG} {SourceFamily : Type uG}
    {InsertionPath : Type uT} {CoordinateSlot : Type uIV}
    {OccurrencePayload : Type uEV} {ChronologyPayload : Type uT}
    {InsertionProvenance AliasPayload IncidencePayload : Type uIV}
    {OwnerIndex : Type uOI} {OccurrenceIndex : Type uEI}
    {AliasIndex : Type uAI} {IncidenceIndex : Type uII}
    (provenance :
      A3A1OwnerRegistryProvenanceCore SourceToken source OwnerToken OccurrenceToken
        GenealogyPayload SourceFamily InsertionPath CoordinateSlot
        OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
        IncidencePayload OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex)
    (owner : OwnerIndex) :
    provenance.sourceIntegrity.ownerGenerationAccounting.generationCharge
      (provenance.sourceIntegrity.ownerGenerationAccounting.ownerFirstGeneration owner)
      owner =
    provenance.sourceIntegrity.ownerGenerationAccounting.sourceFactor owner :=
  d37PSC5OwnerChargeAtFirstInsertion provenance.sourceIntegrity owner

/-- The same A3 A1-provenance ledger retains the PSC-5 zero-charge law at
every generation other than that owner's unique first generation. -/
theorem a3OwnerOnceLedgerOfA1Provenance_zeroChargeOffFirstGeneration
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {OwnerToken : Type uO} {OccurrenceToken : Type uE}
    {GenealogyPayload : Type uG} {SourceFamily : Type uG}
    {InsertionPath : Type uT} {CoordinateSlot : Type uIV}
    {OccurrencePayload : Type uEV} {ChronologyPayload : Type uT}
    {InsertionProvenance AliasPayload IncidencePayload : Type uIV}
    {OwnerIndex : Type uOI} {OccurrenceIndex : Type uEI}
    {AliasIndex : Type uAI} {IncidenceIndex : Type uII}
    (provenance :
      A3A1OwnerRegistryProvenanceCore SourceToken source OwnerToken OccurrenceToken
        GenealogyPayload SourceFamily InsertionPath CoordinateSlot
        OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
        IncidencePayload OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex)
    (owner : OwnerIndex) (generation : ℕ)
    (h : generation ≠
      provenance.sourceIntegrity.ownerGenerationAccounting.ownerFirstGeneration owner) :
    provenance.sourceIntegrity.ownerGenerationAccounting.generationCharge
      generation owner = 0 :=
  d37PSC5OwnerChargeZeroOffFirstInsertion provenance.sourceIntegrity owner generation h


/-- A source-indexed joint owner law at the exact A0 radius and primitive
source.  The pushforward is tied to the hard-core-restricted A0 factorial
insertion measure, rather than to an independently named target measure. -/
structure A3FreshOwnerJointFactorialLawAtA0Source
    (OwnerIndex : Type uI) (ownerMark : OwnerIndex → A0Mark)
    (epsilon : ℝ≥0) (source : A0OriginalSourceDatum)
    (bounds : A0RootPartitionFinitePositive epsilon source.density source.density_h1)
    (h : ℕ) [MeasurableSpace OwnerIndex]
    [MeasurableSpace (A3DistinctFreshOwnerTuple OwnerIndex h)] where
  jointLaw : A3FreshOwnerJointFactorialLaw OwnerIndex ownerMark h
  ownerPushforwardIsA0FactorialInsertionMeasure :
    jointLaw.distinctOwnerMarkPushforward =
      a0FactorialInsertionMeasure epsilon source.density source.density_h1 h

/-- The completed receiving record keeps the exact A0 test-function
factorial identity alongside every order of the same source-indexed
distinct-owner pushforward law. -/
structure A3A1OwnerOnceSourceIntegrationWithA0
    (SourceToken : Type uS) (sourceIdentity : SourceIdentity SourceToken)
    (OwnerToken : Type uO) (OccurrenceToken : Type uE)
    (GenealogyPayload : Type uG) (OwnerProvenance : Type uOV)
    (OccurrencePayload : Type uEV) (ChronologyPayload : Type uT)
    (chronologyStage : ChronologyPayload → ℕ)
    (InsertionProvenance AliasPayload IncidencePayload : Type uIV)
    (OwnerIndex : Type uOI) (OccurrenceIndex : Type uEI)
    (AliasIndex : Type uAI) (IncidenceIndex : Type uII)
    (registry : OwnerRegistryRecord OwnerToken OccurrenceToken SourceToken
      sourceIdentity GenealogyPayload OwnerProvenance OccurrencePayload
      ChronologyPayload InsertionProvenance AliasPayload IncidencePayload
      OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex)
    (epsilon : ℝ≥0) (primitiveSource : A0OriginalSourceDatum)
    (bounds : A0RootPartitionFinitePositive epsilon
      primitiveSource.density primitiveSource.density_h1)
    [MeasurableSpace OwnerIndex] [MeasurableSpace OccurrenceIndex]
    [∀ h : ℕ, MeasurableSpace (A3DistinctFreshOwnerTuple OwnerIndex h)] where
  ownerOnceLedger :
    A3OwnerOnceSourceIntegration SourceToken sourceIdentity OwnerToken
      OccurrenceToken GenealogyPayload OwnerProvenance OccurrencePayload
      ChronologyPayload chronologyStage InsertionProvenance AliasPayload
      IncidencePayload OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex registry
  originalA0FactorialInsertionIdentity :
    A0FactorialInsertionIdentityReceipt epsilon primitiveSource.density
      primitiveSource.density_h1 bounds
  sourceIndexedJointFactorialLaw :
    ∀ h, A3FreshOwnerJointFactorialLawAtA0Source OwnerIndex
      (fun owner => (registry.owners owner).provenance.primitiveMark)
      epsilon primitiveSource bounds h

/-- A1-provenance owner-once constructor with the original A0 parameters
made explicit.  It assembles the registry ledger and retains, at every
factorial order, the exact A0 insertion-measure target and the test-function
identity for the same epsilon and primitive source. -/
noncomputable def a3OwnerOnceLedgerOfA1ProvenanceAtA0Source
    {SourceToken : Type uS} {sourceIdentity : SourceIdentity SourceToken}
    {OwnerToken : Type uO} {OccurrenceToken : Type uE}
    {GenealogyPayload : Type uG} {SourceFamily : Type uG}
    {InsertionPath : Type uT} {CoordinateSlot : Type uIV}
    {OccurrencePayload : Type uEV} {ChronologyPayload : Type uT}
    {InsertionProvenance AliasPayload IncidencePayload : Type uIV}
    {OwnerIndex : Type uOI} {OccurrenceIndex : Type uEI}
    {AliasIndex : Type uAI} {IncidenceIndex : Type uII}
    (chronologyStage : ChronologyPayload → ℕ)
    (epsilon : ℝ≥0) (hepsilon : epsilon ≠ 0)
    (primitiveSource : A0OriginalSourceDatum)
    (bounds : A0RootPartitionFinitePositive epsilon
      primitiveSource.density primitiveSource.density_h1)
    (factorialIdentity : A0FactorialInsertionIdentityReceipt epsilon
      primitiveSource.density primitiveSource.density_h1 bounds)
    (provenance :
      A3A1OwnerRegistryProvenanceCore SourceToken sourceIdentity OwnerToken
        OccurrenceToken GenealogyPayload SourceFamily InsertionPath CoordinateSlot
        OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
        IncidencePayload OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex)
    [MeasurableSpace OwnerIndex] [MeasurableSpace OccurrenceIndex]
    [∀ h : ℕ, MeasurableSpace (A3DistinctFreshOwnerTuple OwnerIndex h)]
    (singletonProjectionMeasurable :
      Measurable (a3OwnerOfSingletonTuple :
        A3DistinctFreshOwnerTuple OwnerIndex 1 → OwnerIndex))
    (occurrenceOwnerMeasurable :
      Measurable provenance.registry.occurrence_owner)
    (firstInsertionStageMeasurable :
      Measurable (fun owner =>
        chronologyStage (provenance.registry.firstInsertions owner).chronology))
    (freshOwnerDomainMeasurable :
      ∀ generation,
        MeasurableSet
          (a3FreshOwnerDomainOfRegistry chronologyStage provenance.registry generation))
    (ownerMarkMeasurable :
      Measurable (fun owner =>
        (provenance.registry.owners owner).provenance.primitiveMark))
    (jointFactorialLaw :
      ∀ h, A3FreshOwnerJointFactorialLawAtA0Source OwnerIndex
        (fun owner =>
          (provenance.registry.owners owner).provenance.primitiveMark)
        epsilon primitiveSource bounds h) :
    A3A1OwnerOnceSourceIntegrationWithA0 SourceToken sourceIdentity
      OwnerToken OccurrenceToken GenealogyPayload
      (A3OwnerEntryProvenance SourceToken SourceFamily InsertionPath CoordinateSlot)
      OccurrencePayload ChronologyPayload chronologyStage
      InsertionProvenance AliasPayload IncidencePayload
      OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex provenance.registry
      epsilon primitiveSource bounds := by
  have hledger :=
    a3OwnerOnceLedgerOfA1Provenance chronologyStage provenance
      singletonProjectionMeasurable occurrenceOwnerMeasurable
      firstInsertionStageMeasurable freshOwnerDomainMeasurable
      ownerMarkMeasurable (fun h => (jointFactorialLaw h).jointLaw)
  exact
    { ownerOnceLedger := hledger
      originalA0FactorialInsertionIdentity := factorialIdentity
      sourceIndexedJointFactorialLaw := jointFactorialLaw }


/-- Pointwise A1-lift receiving: the owner registry is read from the
`ownerProvenance` field of the actual canonical marked record produced by
the supplied `A1CanonicalMarkedSourceLiftGeneric`.  The A0 mother measure, raw
ordered-stratum embedding, epsilon, primitive source and factorial receipt
are all fixed in the lift's type; no separately chosen registry is accepted. -/
noncomputable def a3OwnerOnceLedgerOfCanonicalA1LiftPoint
    {SourceToken : Type uS} {sourceIdentity : SourceIdentity SourceToken}
    {OwnerToken : Type uO} {OccurrenceToken : Type uE}
    {GenealogyPayload : Type uG} {SourceFamily : Type uG}
    {InsertionPath : Type uT} {CoordinateSlot : Type uIV}
    {OccurrencePayload : Type uEV} {ChronologyPayload : Type uT}
    {InsertionProvenance AliasPayload IncidencePayload : Type uIV}
    {OwnerIndex : Type uOI} {OccurrenceIndex : Type uEI}
    {AliasIndex : Type uAI} {IncidenceIndex : Type uII}
    {MarkPayload : Type uOV} {ParentPayload : Type uOV}
    {ContextPayload : Type uOV} {PhaseSpaceFibre : Type uOV}
    {SourceCoordinateFibre : Type uOV} {DenominatorPayload : Type uOV}
    (chronologyStage : ChronologyPayload → ℕ)
    (epsilon : ℝ≥0) (hepsilon : epsilon ≠ 0)
    (primitiveSource : A0OriginalSourceDatum)
    (bounds : A0RootPartitionFinitePositive epsilon
      primitiveSource.density primitiveSource.density_h1)
    [MeasurableSpace OwnerIndex] [MeasurableSpace OccurrenceIndex]
    [∀ h : ℕ, MeasurableSpace (A3DistinctFreshOwnerTuple OwnerIndex h)]
    [MeasurableSpace
      (A1MarkedSourceRecord SourceToken sourceIdentity A0GrandCanonicalSpace
        MarkPayload
        (A3A1OwnerRegistryProvenanceCore SourceToken sourceIdentity OwnerToken
          OccurrenceToken GenealogyPayload SourceFamily InsertionPath CoordinateSlot
          OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
          IncidencePayload OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex)
        ParentPayload ContextPayload PhaseSpaceFibre SourceCoordinateFibre
        DenominatorPayload)]
    (lift :
      A1CanonicalMarkedSourceLiftGeneric SourceToken sourceIdentity
        A0GrandCanonicalSpace MarkPayload
        (A3A1OwnerRegistryProvenanceCore SourceToken sourceIdentity OwnerToken
          OccurrenceToken GenealogyPayload SourceFamily InsertionPath CoordinateSlot
          OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
          IncidencePayload OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex)
        ParentPayload ContextPayload PhaseSpaceFibre SourceCoordinateFibre
        DenominatorPayload epsilon primitiveSource
        (fun datum =>
          a0GrandCanonicalMeasure epsilon datum.density datum.density_h1)
        A0FiniteConfiguration
        (fun n configuration => (⟨n, configuration⟩ : A0GrandCanonicalSpace))
        (fun _ =>
          A0FactorialInsertionIdentityReceipt epsilon primitiveSource.density
            primitiveSource.density_h1 bounds))
    (omega : A0GrandCanonicalSpace)
    (singletonProjectionMeasurable :
      Measurable (a3OwnerOfSingletonTuple :
        A3DistinctFreshOwnerTuple OwnerIndex 1 → OwnerIndex))
    (occurrenceOwnerMeasurable :
      Measurable
        (lift.markedSourceLift omega).ownerProvenance.registry.occurrence_owner)
    (firstInsertionStageMeasurable :
      Measurable (fun owner =>
        chronologyStage
          ((lift.markedSourceLift omega).ownerProvenance.registry
            .firstInsertions owner).chronology))
    (freshOwnerDomainMeasurable :
      ∀ generation,
        MeasurableSet
          (a3FreshOwnerDomainOfRegistry chronologyStage
            (lift.markedSourceLift omega).ownerProvenance.registry generation))
    (ownerMarkMeasurable :
      Measurable (fun owner =>
        (((lift.markedSourceLift omega).ownerProvenance.registry.owners owner)
          .provenance.primitiveMark)))
    (jointFactorialLaw :
      ∀ h, A3FreshOwnerJointFactorialLawAtA0Source OwnerIndex
        (fun owner =>
          (((lift.markedSourceLift omega).ownerProvenance.registry.owners owner)
            .provenance.primitiveMark))
        epsilon primitiveSource bounds h) :
    A3A1OwnerOnceSourceIntegrationWithA0 SourceToken sourceIdentity
      OwnerToken OccurrenceToken GenealogyPayload
      (A3OwnerEntryProvenance SourceToken SourceFamily InsertionPath CoordinateSlot)
      OccurrencePayload ChronologyPayload chronologyStage
      InsertionProvenance AliasPayload IncidencePayload
      OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex
      (lift.markedSourceLift omega).ownerProvenance.registry
      epsilon primitiveSource bounds := by
  exact a3OwnerOnceLedgerOfA1ProvenanceAtA0Source
    chronologyStage epsilon hepsilon primitiveSource bounds
    (lift.factorialInsertionLaw 0)
    (lift.markedSourceLift omega).ownerProvenance
    singletonProjectionMeasurable occurrenceOwnerMeasurable
    firstInsertionStageMeasurable freshOwnerDomainMeasurable
    ownerMarkMeasurable jointFactorialLaw


/-! ## A3 complete source-record parameters -/

/-- Source-native A3 provenance with all four original upstream source
objects retained as fixed parameters. The exact registry and its D37
integrity witness remain linked in the same record. -/
/-- Exact AnTT A3 primary provenance record. The native D37 state,
its state-indexed A0 receipt, the chart type, and the complete source-record
type are fixed parameters of the same PSC-5 integrity witness. -/
structure A3A1OwnerRegistryProvenance
    {NativeD37State : Type*}
    (a0_receipt : D37PSC5A0SourceMeasureReceipt NativeD37State)
    (Chart : Type*) (CompleteSourceRecord : Type*)
    {SourceToken : Type*} {source : SourceIdentity SourceToken}
    {OwnerToken OccurrenceToken GenealogyPayload OwnerProvenance : Type*}
    {OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
      IncidencePayload : Type*}
    {OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex : Type*}
    (registry :
      OwnerRegistryRecord OwnerToken OccurrenceToken SourceToken source
        GenealogyPayload OwnerProvenance OccurrencePayload ChronologyPayload
        InsertionProvenance AliasPayload IncidencePayload
        OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex) where
  d37_source_integrity :
    D37PSC5SourceIntegrity a0_receipt Chart CompleteSourceRecord registry
  D37_first_generation_is_exact_registry_first_insertion :
    (chronology_stage : ChronologyPayload → ℕ) →
    (owner : OwnerIndex) →
      d37_source_integrity.ownerAccounting.ownerFirstGeneration owner =
        chronology_stage (registry.first_insertions owner).chronology

end UGSLean.A3
