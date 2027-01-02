import UGSLean.UGSCore
import UGSLean.Source
import UGSLean.A3
import Mathlib.MeasureTheory.Measure.Map
import Mathlib.MeasureTheory.Measure.Restrict
import Mathlib.MeasureTheory.Measure.WithDensity

/-!
# A2 — complete-history source coverage and exact history/residual partition
AnTT port: UGS-Rattle/antt/src/A2.antt
A2 classifies every admitted source point into physical history or typed
residual. It does not require a physical successor at every point and does
not set residual mass to zero.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal

namespace UGSLean.A2

open UGSLean.Source

universe uS uD uH uX uV uZ uST uP uQ uR

inductive A2DestinationStatus
  | activePhysicalHistory
  | typedResidualOrTerminal
  deriving DecidableEq, Repr

/-- Whole-B row from one observation, one primitive entrance and one
complete-state generator. -/
structure A2WholeBCompleteRow
    (CompleteState ObservationValue PrimitiveMark Destination : Type*)
    [MeasurableSpace CompleteState] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination] where
  observation : CompleteState → ObservationValue
  observationMeasurable : Measurable observation
  primitiveEntrance : Kernel ObservationValue PrimitiveMark
  primitiveEntranceMarkov : IsMarkovKernel primitiveEntrance
  completeGenerator : CompleteState × PrimitiveMark → CompleteState
  completeGeneratorMeasurable : Measurable completeGenerator
  destinationTag : CompleteState → Destination
  destinationTagMeasurable : Measurable destinationTag
  fullSourceHistoryKernel : Kernel CompleteState Destination
  fullSourceHistoryKernelIsExactUGSRow :
    fullSourceHistoryKernel =
      UGSCore.endogenousRecursiveDestinationKernel observation
        observationMeasurable primitiveEntrance primitiveEntranceMarkov
        completeGenerator completeGeneratorMeasurable destinationTag
        destinationTagMeasurable
  fullSourceHistoryKernelMarkov : IsMarkovKernel fullSourceHistoryKernel

/-- SW4 parent/suffix totalizer: parent, suffix, history and total destination
are all measurable readouts on the same source-point domain. -/
structure A2AllParentSuffixTotalizer
    (SourcePoint ParentPayload SuffixPayload Destination HistoryPayload : Type*)
    (HasPhysicalReceipt : SourcePoint → Prop)
    (IsPhysicalDestination IsTypedResidualDestination : Destination → Prop)
    (destinationStatus : Destination → A2DestinationStatus)
    [MeasurableSpace SourcePoint] [MeasurableSpace Destination]
    [MeasurableSpace HistoryPayload] [MeasurableSpace ParentPayload]
    [MeasurableSpace SuffixPayload] [MeasurableSpace A2DestinationStatus] where
  parentOfSource : SourcePoint → ParentPayload
  parentOfSourceMeasurable : Measurable parentOfSource
  suffixOfSource : SourcePoint → SuffixPayload
  suffixOfSourceMeasurable : Measurable suffixOfSource
  historyPayload : SourcePoint → HistoryPayload
  historyPayloadMeasurable : Measurable historyPayload
  totalDestination : SourcePoint → Destination
  totalDestinationMeasurable : Measurable totalDestination
  destinationStatusMeasurable : Measurable destinationStatus
  statusIsPhysicalIffActualReceipt :
    ∀ x,
      (destinationStatus (totalDestination x) =
        A2DestinationStatus.activePhysicalHistory) ↔ HasPhysicalReceipt x
  statusIsResidualWhenNoReceipt :
    ∀ x, ¬ HasPhysicalReceipt x →
      destinationStatus (totalDestination x) =
        A2DestinationStatus.typedResidualOrTerminal
  physicalClassIffActualReceipt :
    ∀ x, HasPhysicalReceipt x ↔ IsPhysicalDestination (totalDestination x)
  unresolvedOrUnmaterializedIsTypedResidual :
    ∀ x, ¬ HasPhysicalReceipt x →
      IsTypedResidualDestination (totalDestination x)

/-- Exact Borel preimages of the two top-level classes partition one
admitted source domain; both source measures are restrictions of the same
original mother measure and the destination law is its total pushforward. -/
structure A2DisjointBorelSourcePartition
    (SourcePoint Destination : Type*)
    [MeasurableSpace SourcePoint] [MeasurableSpace Destination]
    [MeasurableSpace A2DestinationStatus]
    (originalMotherMeasure : Measure SourcePoint)
    (admittedDomain : Set SourcePoint)
    (totalDestination : SourcePoint → Destination)
    (destinationStatus : Destination → A2DestinationStatus) where
  admittedDomainMeasurable : MeasurableSet admittedDomain
  destinationEvaluationMeasurable : Measurable totalDestination
  destinationStatusMeasurable : Measurable destinationStatus
  activeHistoryPreimage : Set SourcePoint
  typedResidualPreimage : Set SourcePoint
  activeHistoryPreimageMeasurable : MeasurableSet activeHistoryPreimage
  typedResidualPreimageMeasurable : MeasurableSet typedResidualPreimage
  activeHistoryPreimageIsAdmitted : activeHistoryPreimage ⊆ admittedDomain
  typedResidualPreimageIsAdmitted : typedResidualPreimage ⊆ admittedDomain
  domainIsHistoryOrResidual :
    ∀ x, x ∈ admittedDomain ↔
      x ∈ activeHistoryPreimage ∨ x ∈ typedResidualPreimage
  activeResidualAreDisjoint :
    ∀ x, x ∈ activeHistoryPreimage → x ∈ typedResidualPreimage → False
  admittedSourceMeasure : Measure SourcePoint
  activeHistorySourceMeasure : Measure SourcePoint
  typedResidualSourceMeasure : Measure SourcePoint
  destinationMeasure : Measure Destination
  admittedSourceMeasureIsExactMotherRestriction :
    admittedSourceMeasure = Measure.restrict originalMotherMeasure admittedDomain
  activeHistoryMeasureIsExactMotherRestriction :
    activeHistorySourceMeasure =
      Measure.restrict originalMotherMeasure activeHistoryPreimage
  typedResidualMeasureIsExactMotherRestriction :
    typedResidualSourceMeasure =
      Measure.restrict originalMotherMeasure typedResidualPreimage
  destinationMeasureIsExactAdmittedPushforward :
    destinationMeasure = Measure.map totalDestination admittedSourceMeasure
  activePlusResidualMassIsAdmittedMass :
    activeHistorySourceMeasure Set.univ + typedResidualSourceMeasure Set.univ =
      admittedSourceMeasure Set.univ
  destinationPushforwardPreservesAdmittedMass :
    destinationMeasure Set.univ = admittedSourceMeasure Set.univ



/-- Construct the exact A2 history/residual partition from two
measurable, disjoint source preimages whose union is the admitted domain.
Both branch measures are restrictions of the same original mother measure,
and the destination measure is the pushforward of the same admitted
restriction. The two mass-conservation equations are derived, not supplied
as receipt fields. -/
def a2DisjointBorelSourcePartitionOfExactPreimages
    (SourcePoint Destination : Type*)
    [MeasurableSpace SourcePoint] [MeasurableSpace Destination]
    [MeasurableSpace A2DestinationStatus]
    (originalMotherMeasure : Measure SourcePoint)
    (admittedDomain : Set SourcePoint)
    (totalDestination : SourcePoint → Destination)
    (destinationStatus : Destination → A2DestinationStatus)
    (admittedDomainMeasurable : MeasurableSet admittedDomain)
    (destinationEvaluationMeasurable : Measurable totalDestination)
    (destinationStatusMeasurable : Measurable destinationStatus)
    (activeHistoryPreimage typedResidualPreimage : Set SourcePoint)
    (activeHistoryPreimageMeasurable : MeasurableSet activeHistoryPreimage)
    (typedResidualPreimageMeasurable : MeasurableSet typedResidualPreimage)
    (activeHistoryPreimageIsAdmitted : activeHistoryPreimage ⊆ admittedDomain)
    (typedResidualPreimageIsAdmitted : typedResidualPreimage ⊆ admittedDomain)
    (domainIsHistoryOrResidual :
      ∀ x, x ∈ admittedDomain ↔
        x ∈ activeHistoryPreimage ∨ x ∈ typedResidualPreimage)
    (activePreimageResidualPreimagesDisjoint :
      Disjoint activeHistoryPreimage typedResidualPreimage) :
    A2DisjointBorelSourcePartition SourcePoint Destination originalMotherMeasure
      admittedDomain totalDestination destinationStatus := by
  let admittedSourceMeasure :=
    Measure.restrict originalMotherMeasure admittedDomain
  let activeHistorySourceMeasure :=
    Measure.restrict originalMotherMeasure activeHistoryPreimage
  let typedResidualSourceMeasure :=
    Measure.restrict originalMotherMeasure typedResidualPreimage
  let destinationMeasure :=
    Measure.map totalDestination admittedSourceMeasure
  have hDomain :
      admittedDomain = activeHistoryPreimage ∪ typedResidualPreimage := by
    ext x
    simpa [Set.mem_union] using domainIsHistoryOrResidual x
  have hMass :
      activeHistorySourceMeasure Set.univ +
        typedResidualSourceMeasure Set.univ =
          admittedSourceMeasure Set.univ := by
    calc
      activeHistorySourceMeasure Set.univ +
          typedResidualSourceMeasure Set.univ =
          originalMotherMeasure activeHistoryPreimage +
            originalMotherMeasure typedResidualPreimage := by
              simp [activeHistorySourceMeasure, typedResidualSourceMeasure,
                Measure.restrict_apply_univ]
      _ = originalMotherMeasure admittedDomain := by
            rw [hDomain]
            exact (MeasureTheory.measure_union activePreimageResidualPreimagesDisjoint
              typedResidualPreimageMeasurable).symm
      _ = admittedSourceMeasure Set.univ := by
            simp [admittedSourceMeasure, Measure.restrict_apply_univ]
  have hPushforwardMass :
      destinationMeasure Set.univ = admittedSourceMeasure Set.univ := by
    dsimp [destinationMeasure]
    rw [Measure.map_apply destinationEvaluationMeasurable MeasurableSet.univ]
    simp [admittedSourceMeasure, Measure.restrict_apply_univ]
  exact
    { admittedDomainMeasurable := admittedDomainMeasurable
      destinationEvaluationMeasurable := destinationEvaluationMeasurable
      destinationStatusMeasurable := destinationStatusMeasurable
      activeHistoryPreimage := activeHistoryPreimage
      typedResidualPreimage := typedResidualPreimage
      activeHistoryPreimageMeasurable := activeHistoryPreimageMeasurable
      typedResidualPreimageMeasurable := typedResidualPreimageMeasurable
      activeHistoryPreimageIsAdmitted := activeHistoryPreimageIsAdmitted
      typedResidualPreimageIsAdmitted := typedResidualPreimageIsAdmitted
      domainIsHistoryOrResidual := domainIsHistoryOrResidual
      activeResidualAreDisjoint := by
        intro x hxActive hxResidual
        exact (Set.disjoint_left.mp activePreimageResidualPreimagesDisjoint)
          x hxActive hxResidual
      admittedSourceMeasure := admittedSourceMeasure
      activeHistorySourceMeasure := activeHistorySourceMeasure
      typedResidualSourceMeasure := typedResidualSourceMeasure
      destinationMeasure := destinationMeasure
      admittedSourceMeasureIsExactMotherRestriction := rfl
      activeHistoryMeasureIsExactMotherRestriction := rfl
      typedResidualMeasureIsExactMotherRestriction := rfl
      destinationMeasureIsExactAdmittedPushforward := rfl
      activePlusResidualMassIsAdmittedMass := hMass
      destinationPushforwardPreservesAdmittedMass := hPushforwardMass }


/-- Source/owner/fibre/RN provenance on one fixed primitive mother measure.
The owner ledger, state-conditioned denominator and RN change of measure are
all explicit readouts on the same source-point carrier. -/
structure A2SourceOwnerDenominatorRNProvenance
    (SourceToken SourcePoint OwnerRegistryPayload OwnerIndex RNProvenance : Type*)
    [MeasurableSpace SourcePoint]
    (source : SourceIdentity SourceToken)
    (originalMotherMeasure : Measure SourcePoint)
    (coordinateMap : SourcePoint → SourcePoint) where
  sourceIdentityOfPoint : SourcePoint → SourceIdentity SourceToken
  sourceIdentityIsFixed : ∀ point, sourceIdentityOfPoint point = source
  ownerRegistry : SourcePoint → OwnerRegistryPayload
  ownerRegistrySourceIdentity : OwnerRegistryPayload → SourceIdentity SourceToken
  everyOwnerRegistryUsesSameSource :
    ∀ point, ownerRegistrySourceIdentity (ownerRegistry point) =
      sourceIdentityOfPoint point
  ownerSourceIntegrationCount : OwnerRegistryPayload → OwnerIndex → ℕ
  everyPrimitiveOwnerIntegratedOnce :
    ∀ point owner, ownerSourceIntegrationCount (ownerRegistry point) owner = 1
  sourceFibre : SourcePoint → Set SourcePoint
  sourceFibreMeasurable : ∀ point, MeasurableSet (sourceFibre point)
  sourceFibreMeasure : SourcePoint → Measure SourcePoint
  sourceFibreMeasureIsSameMotherRestriction :
    ∀ point, sourceFibreMeasure point =
      Measure.restrict originalMotherMeasure (sourceFibre point)
  contextDenominator : SourcePoint → ℝ≥0∞
  contextDenominatorIsActualFibreMass :
    ∀ point, contextDenominator point =
      sourceFibreMeasure point Set.univ
  coordinateMapMeasurable : Measurable coordinateMap
  coordinateMeasure : SourcePoint → Measure SourcePoint
  RNProvenanceOfPoint : SourcePoint → RNProvenance
  RNDerivative : SourcePoint → SourcePoint → ℝ≥0∞
  RNDerivativeMeasurable : ∀ point, Measurable (RNDerivative point)
  RNMeasureIdentity :
    ∀ point,
      Measure.map coordinateMap (sourceFibreMeasure point) =
        (coordinateMeasure point).withDensity (RNDerivative point)

/-- A2 closure packet: whole-B transition, SW4 parent/suffix totalizer and
SW5 disjoint source-measure partition retain their distinct proof roles. -/
structure A2CompleteHistorySourceCoverage
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (SourcePoint Destination HistoryPayload CompleteState ObservationValue
      PrimitiveMark ParentPayload SuffixPayload OwnerRegistryPayload OwnerIndex RNProvenance : Type*)
    (HasPhysicalReceipt : SourcePoint → Prop)
    (IsPhysicalDestination IsTypedResidualDestination : Destination → Prop)
    [MeasurableSpace SourcePoint] [MeasurableSpace Destination]
    [MeasurableSpace HistoryPayload] [MeasurableSpace CompleteState]
    [MeasurableSpace ObservationValue] [MeasurableSpace PrimitiveMark]
    [MeasurableSpace ParentPayload] [MeasurableSpace SuffixPayload]
    [MeasurableSpace A2DestinationStatus]
    (originalMotherMeasure : Measure SourcePoint)
    (admittedDomain : Set SourcePoint)
    (destinationStatus : Destination → A2DestinationStatus)
    (destinationOfSource : SourcePoint → Destination)
    (historyPayload : SourcePoint → HistoryPayload) where
  sourceOwnerDenominatorRNProvenance :
    A2SourceOwnerDenominatorRNProvenance SourceToken SourcePoint
      OwnerRegistryPayload OwnerIndex RNProvenance source originalMotherMeasure
      (fun point => point)
  sourceIdentityOfPoint : SourcePoint → SourceIdentity SourceToken
  sourceIdentityIsImmutable : ∀ x, sourceIdentityOfPoint x = source
  sourceOwnerProvenanceUsesSameIdentity :
    sourceOwnerDenominatorRNProvenance.sourceIdentityOfPoint =
      sourceIdentityOfPoint
  wholeBCompleteRow :
    A2WholeBCompleteRow CompleteState ObservationValue PrimitiveMark Destination
  parentSuffixTotalizer :
    A2AllParentSuffixTotalizer SourcePoint ParentPayload SuffixPayload
      Destination HistoryPayload HasPhysicalReceipt IsPhysicalDestination
      IsTypedResidualDestination destinationStatus
  disjointBorelPartition :
    A2DisjointBorelSourcePartition SourcePoint Destination originalMotherMeasure
      admittedDomain destinationOfSource destinationStatus
  sourceDestinationIsTheSW4Totalizer :
    destinationOfSource = parentSuffixTotalizer.totalDestination
  sourceStateOfPoint : SourcePoint → CompleteState
  sourceStateOfPointMeasurable : Measurable sourceStateOfPoint
  destinationIsTheSW3FullRowTag :
    ∀ x, destinationOfSource x =
      wholeBCompleteRow.destinationTag (sourceStateOfPoint x)
  sourceHistoryIsTheSW4HistoryPayload :
    historyPayload = parentSuffixTotalizer.historyPayload
  sourceIdentityOfDestination : Destination → SourceIdentity SourceToken
  destinationPreservesSourceIdentity :
    ∀ x, sourceIdentityOfDestination (destinationOfSource x) = source
  historyPayloadSourceIdentity : HistoryPayload → SourceIdentity SourceToken
  historyPreservesSourceIdentity :
    ∀ x, historyPayloadSourceIdentity (historyPayload x) = source
  historyOrTypedResidualExhaustion :
    ∀ x, x ∈ admittedDomain ↔
      x ∈ disjointBorelPartition.activeHistoryPreimage ∨
        x ∈ disjointBorelPartition.typedResidualPreimage
  exactMotherMeasureMassConservation :
    disjointBorelPartition.activeHistorySourceMeasure Set.univ +
        disjointBorelPartition.typedResidualSourceMeasure Set.univ =
      disjointBorelPartition.admittedSourceMeasure Set.univ
  residualMassIsRetained :
    disjointBorelPartition.typedResidualSourceMeasure =
      Measure.restrict originalMotherMeasure
        disjointBorelPartition.typedResidualPreimage
  sourceOwnerHistoryDenominatorRNProvenancePreserved :
    ∀ point,
      sourceOwnerDenominatorRNProvenance.sourceIdentityOfPoint point =
          sourceIdentityOfPoint point ∧
        sourceOwnerDenominatorRNProvenance.ownerRegistrySourceIdentity
          (sourceOwnerDenominatorRNProvenance.ownerRegistry point) =
          sourceIdentityOfPoint point ∧
        sourceOwnerDenominatorRNProvenance.contextDenominator point =
          sourceOwnerDenominatorRNProvenance.sourceFibreMeasure point Set.univ


/-- Same-registry receiving for A2, A3 and D37.

A2's owner counter is indexed by the actual registry OwnerIndex, not by an
assumed Nat encoding.  The A3 ledger and D37 PSC-5 accounting are dependent
on the very registry stored at each A2 source point.  This is an interface
only: it does not manufacture a source-specific registry, owner measure, or
factorial-law witness. -/
structure A2A3D37OwnerRegistryReceiving
    (SourceToken : Type*) (source : SourceIdentity SourceToken)
    (SourcePoint RNProvenance : Type*)
    (OwnerToken OccurrenceToken GenealogyPayload OwnerProvenance
      OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
      IncidencePayload OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex : Type*)
    (chronologyStage : ChronologyPayload → ℕ)
    (originalMotherMeasure : Measure SourcePoint)
    (a2 : A2SourceOwnerDenominatorRNProvenance SourceToken SourcePoint
      (OwnerRegistryRecord OwnerToken OccurrenceToken SourceToken source
        GenealogyPayload OwnerProvenance OccurrencePayload ChronologyPayload
        InsertionProvenance AliasPayload IncidencePayload
        OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex)
      OwnerIndex RNProvenance source originalMotherMeasure (fun point => point))
    [MeasurableSpace OwnerIndex] [MeasurableSpace OccurrenceIndex] where
  a3OwnerOnce : ∀ point,
    A3OwnerOnceSourceIntegration SourceToken source OwnerToken OccurrenceToken
      GenealogyPayload OwnerProvenance OccurrencePayload ChronologyPayload
      chronologyStage InsertionProvenance AliasPayload IncidencePayload
      OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex (a2.ownerRegistry point)
  d37PSC5Integrity : ∀ point,
    D37PSC5SourceIntegrityCore SourceToken source OwnerToken OccurrenceToken
      GenealogyPayload OwnerProvenance OccurrencePayload ChronologyPayload
      InsertionProvenance AliasPayload IncidencePayload
      OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex ℝ
      (a2.ownerRegistry point)
  a2RegistryHasOriginalSourceIdentity :
    ∀ point,
      a2.ownerRegistrySourceIdentity (a2.ownerRegistry point) =
        a2.sourceIdentityOfPoint point
  a2OwnerCountIsA3OwnerCount :
    ∀ point owner,
      a2.ownerSourceIntegrationCount (a2.ownerRegistry point) owner =
        (a3OwnerOnce point).sourceIntegrationCount owner
  a3FirstInsertionIsD37FirstGeneration :
    ∀ point owner,
      (a3OwnerOnce point).firstInsertionStage owner =
        (d37PSC5Integrity point).ownerGenerationAccounting.ownerFirstGeneration owner
  a3ChargedOccurrenceIsTheSameRegistryFirstOccurrence :
    ∀ point owner,
      (a3OwnerOnce point).chargedOccurrence owner =
        (a2.ownerRegistry point).first_occurrence owner

end UGSLean.A2
