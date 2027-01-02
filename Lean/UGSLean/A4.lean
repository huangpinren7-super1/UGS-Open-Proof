import Mathlib
import UGSLean.Source
import UGSLean.Owner
import UGSLean.Destination

/-!
# A4 — Borel history transport and typed totalization

AnTT source: `UGS-Rattle/antt/src/A4.antt`.
The components are projections of one complete-state generator. Physical
successors and exceptional typed residuals partition the admitted domain;
exceptional strata are retained rather than discarded.
-/

open MeasureTheory

namespace UGSLean.A4

open UGSLean.Source

universe uS uZ uT uC uP uR uO uCO uCH uA uPS uSR uTR uD uE

inductive A4ExceptionalHistoryClass
  | tieOrNonuniqueRoot
  | grazingOrZeroSpeed
  | rootRankDefect
  | unresolvedSelector
  | pointerOrSegmentMismatch
  | invalidActionOrCOState
  | suffixOrRestartUnmaterialized
  | geometryOrClockUnavailable
  | otherTypedHistoryDefect
  deriving DecidableEq, Repr

/-- Borel component maps assembled by one complete-state successor. -/
structure A4BorelHistoryComponents
    (CompleteState : Type uS) (PrimitiveMark : Type uZ)
    (SourceToken : Type uT) (ContextPayload : Type uC)
    (PartitionPayload : Type uP) (CandidateRootPayload : Type uR)
    (RootPayload : Type uO) (COPayload : Type uCO)
    (ChronologyPayload : Type uCH) (OwnerRegistryPayload : Type uA)
    (PointerSegmentChartPayload : Type uPS)
    (SuffixRestartPayload : Type uSR)
    (TerminationResidualPayload : Type uTR)
    [MeasurableSpace CompleteState] [MeasurableSpace PrimitiveMark]
    [MeasurableSpace (SourceIdentity SourceToken)]
    [MeasurableSpace ContextPayload] [MeasurableSpace PartitionPayload]
    [MeasurableSpace CandidateRootPayload] [MeasurableSpace RootPayload]
    [MeasurableSpace COPayload] [MeasurableSpace ChronologyPayload]
    [MeasurableSpace OwnerRegistryPayload]
    [MeasurableSpace PointerSegmentChartPayload]
    [MeasurableSpace SuffixRestartPayload]
    [MeasurableSpace TerminationResidualPayload] where
  sourceIdentityResolution : CompleteState → SourceIdentity SourceToken
  sourceIdentityResolutionMeasurable : Measurable sourceIdentityResolution
  contextResolution : CompleteState → ContextPayload
  contextResolutionMeasurable : Measurable contextResolution
  partitionSelection : CompleteState → PartitionPayload
  partitionSelectionMeasurable : Measurable partitionSelection
  candidateRootExtraction : CompleteState × PrimitiveMark → CandidateRootPayload
  candidateRootExtractionMeasurable : Measurable candidateRootExtraction
  firstRootSelection : CandidateRootPayload → RootPayload
  firstRootSelectionMeasurable : Measurable firstRootSelection
  coTransduction : CompleteState × RootPayload → COPayload
  coTransductionMeasurable : Measurable coTransduction
  eventChronology : CompleteState × RootPayload → ChronologyPayload
  eventChronologyMeasurable : Measurable eventChronology
  ownerRegistryOccurrenceUpdate : CompleteState × PrimitiveMark → OwnerRegistryPayload
  ownerRegistryOccurrenceUpdateMeasurable : Measurable ownerRegistryOccurrenceUpdate
  pointerSegmentRootChartUpdate : CompleteState × PrimitiveMark → PointerSegmentChartPayload
  pointerSegmentRootChartUpdateMeasurable : Measurable pointerSegmentRootChartUpdate
  suffixRestartUpdate : CompleteState × PrimitiveMark → SuffixRestartPayload
  suffixRestartUpdateMeasurable : Measurable suffixRestartUpdate
  terminationResidualDefectTagging : CompleteState × PrimitiveMark → TerminationResidualPayload
  terminationResidualDefectTaggingMeasurable : Measurable terminationResidualDefectTagging
  completeStateGenerator : CompleteState × PrimitiveMark → CompleteState
  completeStateGeneratorMeasurable : Measurable completeStateGenerator
  generatedStatePreservesSourceIdentity :
    ∀ s z, sourceIdentityResolution (completeStateGenerator (s,z)) =
      sourceIdentityResolution s
  contextProjectionOfGeneratedState : CompleteState → ContextPayload
  contextProjectionMeasurable : Measurable contextProjectionOfGeneratedState
  generatedContextMatchesResolution :
    ∀ s z, contextProjectionOfGeneratedState (completeStateGenerator (s,z)) =
      contextResolution s
  partitionProjectionOfGeneratedState : CompleteState → PartitionPayload
  partitionProjectionMeasurable : Measurable partitionProjectionOfGeneratedState
  generatedPartitionMatchesSelection :
    ∀ s z, partitionProjectionOfGeneratedState (completeStateGenerator (s,z)) =
      partitionSelection s
  ownerProjectionOfGeneratedState : CompleteState → OwnerRegistryPayload
  ownerProjectionMeasurable : Measurable ownerProjectionOfGeneratedState
  generatedOwnerRegistryMatchesUpdate :
    ∀ s z, ownerProjectionOfGeneratedState (completeStateGenerator (s,z)) =
      ownerRegistryOccurrenceUpdate (s,z)
  rootProjectionOfGeneratedState : CompleteState → RootPayload
  rootProjectionMeasurable : Measurable rootProjectionOfGeneratedState
  generatedRootMatchesFirstRootSelection :
    ∀ s z, rootProjectionOfGeneratedState (completeStateGenerator (s,z)) =
      firstRootSelection (candidateRootExtraction (s,z))
  coProjectionOfGeneratedState : CompleteState → COPayload
  coProjectionMeasurable : Measurable coProjectionOfGeneratedState
  generatedCoMatchesTransduction :
    ∀ s z, coProjectionOfGeneratedState (completeStateGenerator (s,z)) =
      coTransduction (s, firstRootSelection (candidateRootExtraction (s,z)))
  chronologyProjectionOfGeneratedState : CompleteState → ChronologyPayload
  chronologyProjectionMeasurable : Measurable chronologyProjectionOfGeneratedState
  generatedChronologyMatchesTransduction :
    ∀ s z, chronologyProjectionOfGeneratedState (completeStateGenerator (s,z)) =
      eventChronology (s, firstRootSelection (candidateRootExtraction (s,z)))
  pointerSegmentProjectionOfGeneratedState : CompleteState → PointerSegmentChartPayload
  pointerSegmentProjectionMeasurable : Measurable pointerSegmentProjectionOfGeneratedState
  generatedPointerSegmentMatchesUpdate :
    ∀ s z, pointerSegmentProjectionOfGeneratedState (completeStateGenerator (s,z)) =
      pointerSegmentRootChartUpdate (s,z)
  suffixRestartProjectionOfGeneratedState : CompleteState → SuffixRestartPayload
  suffixRestartProjectionMeasurable : Measurable suffixRestartProjectionOfGeneratedState
  generatedSuffixRestartMatchesUpdate :
    ∀ s z, suffixRestartProjectionOfGeneratedState (completeStateGenerator (s,z)) =
      suffixRestartUpdate (s,z)
  terminationResidualProjectionOfGeneratedState : CompleteState → TerminationResidualPayload
  terminationResidualProjectionMeasurable : Measurable terminationResidualProjectionOfGeneratedState
  generatedTerminationResidualMatchesTagging :
    ∀ s z, terminationResidualProjectionOfGeneratedState (completeStateGenerator (s,z)) =
      terminationResidualDefectTagging (s,z)

/-- The exceptional source domain is the admitted domain after
removing the points with a genuine physical-successor receipt. -/
def a4ExceptionalSourceDomain
    {SourcePoint : Type uS}
    (admittedDomain : Set SourcePoint)
    (hasPhysicalSuccessorReceipt : SourcePoint → Prop) : Set SourcePoint :=
  admittedDomain \ {x | hasPhysicalSuccessorReceipt x}

/-- Whole admitted-domain Borel partition into physical and exceptional cases. -/
structure A4BorelHistoryTotalization
    (SourcePoint : Type uS) (Destination : Type uD)
    (ExceptionalPayload : Type uE) (admittedDomain : Set SourcePoint)
    (totalDestination : SourcePoint → Destination)
    (exceptionalClass : SourcePoint → Option A4ExceptionalHistoryClass)
    (exceptionalPayload : SourcePoint → ExceptionalPayload)
    (destinationExceptionalPayload : Destination → ExceptionalPayload)
    (hasPhysicalSuccessorReceipt : SourcePoint → Prop)
    (destinationHasPhysicalReceipt : Destination → Prop)
    (isPhysicalDestination isTypedResidualDestination : Destination → Prop)
    (destinationExceptionalClass : Destination → Option A4ExceptionalHistoryClass)
    [MeasurableSpace SourcePoint] [MeasurableSpace Destination]
    [MeasurableSpace ExceptionalPayload]
    [MeasurableSpace (Option A4ExceptionalHistoryClass)] where
  admittedDomainMeasurable : MeasurableSet admittedDomain
  totalDestinationMeasurable : Measurable totalDestination
  exceptionalClassMeasurable : Measurable exceptionalClass
  exceptionalPayloadMeasurable : Measurable exceptionalPayload
  destinationExceptionalPayloadMeasurable : Measurable destinationExceptionalPayload
  destinationExceptionalClassMeasurable : Measurable destinationExceptionalClass
  hasPhysicalSuccessorReceiptMeasurable :
    MeasurableSet {x | hasPhysicalSuccessorReceipt x}
  physicalReceiptImpliesAdmitted :
    ∀ x, hasPhysicalSuccessorReceipt x → x ∈ admittedDomain
  destinationReceiptIffPhysical :
    ∀ x, hasPhysicalSuccessorReceipt x ↔
      destinationHasPhysicalReceipt (totalDestination x)
  receiptDestinationIsPhysical :
    ∀ x, destinationHasPhysicalReceipt (totalDestination x) →
      isPhysicalDestination (totalDestination x)
  exceptionalPointsAreTypedResiduals :
    ∀ x, x ∈ a4ExceptionalSourceDomain admittedDomain hasPhysicalSuccessorReceipt →
      isTypedResidualDestination (totalDestination x)
  exceptionalClassIsPreserved :
    ∀ x, x ∈ a4ExceptionalSourceDomain admittedDomain hasPhysicalSuccessorReceipt →
      destinationExceptionalClass (totalDestination x) = exceptionalClass x
  exceptionalPayloadIsPreserved :
    ∀ x, x ∈ a4ExceptionalSourceDomain admittedDomain hasPhysicalSuccessorReceipt →
      destinationExceptionalPayload (totalDestination x) = exceptionalPayload x

namespace A4BorelHistoryTotalization

variable
    {SourcePoint : Type uS} {Destination : Type uD}
    {ExceptionalPayload : Type uE}
    {admittedDomain : Set SourcePoint}
    {totalDestination : SourcePoint → Destination}
    {exceptionalClass : SourcePoint → Option A4ExceptionalHistoryClass}
    {exceptionalPayload : SourcePoint → ExceptionalPayload}
    {destinationExceptionalPayload : Destination → ExceptionalPayload}
    {hasPhysicalSuccessorReceipt : SourcePoint → Prop}
    {destinationHasPhysicalReceipt : Destination → Prop}
    {isPhysicalDestination isTypedResidualDestination : Destination → Prop}
    {destinationExceptionalClass : Destination → Option A4ExceptionalHistoryClass}
    [MeasurableSpace SourcePoint] [MeasurableSpace Destination]
    [MeasurableSpace ExceptionalPayload]
    [MeasurableSpace (Option A4ExceptionalHistoryClass)]
    (totalization : A4BorelHistoryTotalization SourcePoint Destination
      ExceptionalPayload admittedDomain totalDestination exceptionalClass
      exceptionalPayload destinationExceptionalPayload
      hasPhysicalSuccessorReceipt destinationHasPhysicalReceipt
      isPhysicalDestination isTypedResidualDestination
      destinationExceptionalClass)

/-- The physical source domain is exactly the Borel set on which the
original complete successor generator has a physical-successor receipt. -/
def physicalSourceDomain : Set SourcePoint :=
  {x | hasPhysicalSuccessorReceipt x}

/-- Every admitted source point without a physical-successor receipt is
retained as an exceptional typed-residual source point. -/
def exceptionalSourceDomain : Set SourcePoint :=
  a4ExceptionalSourceDomain admittedDomain hasPhysicalSuccessorReceipt

theorem physicalDomainMeasurable :
    MeasurableSet totalization.physicalSourceDomain :=
  totalization.hasPhysicalSuccessorReceiptMeasurable

theorem exceptionalDomainMeasurable :
    MeasurableSet totalization.exceptionalSourceDomain :=
  totalization.admittedDomainMeasurable.diff
    totalization.hasPhysicalSuccessorReceiptMeasurable

theorem physicalDomainIsAdmitted :
    totalization.physicalSourceDomain ⊆ admittedDomain := by
  intro x hx
  exact totalization.physicalReceiptImpliesAdmitted x hx

theorem physicalDomainIffReceipt (x : SourcePoint) :
    x ∈ totalization.physicalSourceDomain ↔ hasPhysicalSuccessorReceipt x :=
  Iff.rfl

theorem exceptionalDomainIsNoPhysicalReceipt :
    ∀ x, x ∈ totalization.exceptionalSourceDomain →
      ¬ hasPhysicalSuccessorReceipt x := by
  intro x hx hReceipt
  exact hx.2 hReceipt

theorem exceptionalDomainIsAdmitted :
    totalization.exceptionalSourceDomain ⊆ admittedDomain :=
  Set.diff_subset

theorem admittedDomainIsPhysicalOrExceptional :
    admittedDomain =
      totalization.physicalSourceDomain ∪ totalization.exceptionalSourceDomain := by
  ext x
  simp [exceptionalSourceDomain, physicalSourceDomain]
  tauto

theorem physicalAndExceptionalDisjoint :
    Disjoint totalization.physicalSourceDomain
      totalization.exceptionalSourceDomain := by
  apply Set.disjoint_left.mpr
  intro x hxPhysical hxExceptional
  exact hxExceptional.2 hxPhysical

theorem physicalPointsHaveActualDestinations :
    ∀ x, x ∈ totalization.physicalSourceDomain →
      isPhysicalDestination (totalDestination x) := by
  intro x hx
  exact totalization.receiptDestinationIsPhysical x
    ((totalization.destinationReceiptIffPhysical x).mp
      (totalization.physicalDomainIffReceipt x |>.mp hx))

end A4BorelHistoryTotalization


/-- Complete source-to-destination transport through one state generator. -/
structure A4CompleteBorelHistoryTransport
    (CompleteState : Type uS) (PrimitiveMark : Type uZ)
    (SourceToken : Type uT) (Destination : Type uD)
    [MeasurableSpace CompleteState] [MeasurableSpace PrimitiveMark]
    [MeasurableSpace (SourceIdentity SourceToken)] [MeasurableSpace Destination] where
  sourceIdentity : CompleteState → SourceIdentity SourceToken
  sourceIdentityMeasurable : Measurable sourceIdentity
  completeStateGenerator : CompleteState × PrimitiveMark → CompleteState
  completeStateGeneratorMeasurable : Measurable completeStateGenerator
  generatedStatePreservesSourceIdentity :
    ∀ s z, sourceIdentity (completeStateGenerator (s,z)) = sourceIdentity s
  destinationReadout : CompleteState → Destination
  destinationReadoutMeasurable : Measurable destinationReadout
  completeSourceToDestination : CompleteState × PrimitiveMark → Destination
  completeSourceToDestinationIsComposition :
    completeSourceToDestination =
      fun pair => destinationReadout (completeStateGenerator pair)

namespace A4CompleteBorelHistoryTransport

variable
    {CompleteState : Type uS} {PrimitiveMark : Type uZ}
    {SourceToken : Type uT} {Destination : Type uD}
    [MeasurableSpace CompleteState] [MeasurableSpace PrimitiveMark]
    [MeasurableSpace (SourceIdentity SourceToken)]
    [MeasurableSpace Destination]
    (transport : A4CompleteBorelHistoryTransport CompleteState PrimitiveMark
      SourceToken Destination)

/-- The complete source-to-destination map is measurable because it is the
composition of the original complete-state generator with the destination
readout. -/
theorem completeSourceToDestinationMeasurable :
    Measurable transport.completeSourceToDestination := by
  rw [transport.completeSourceToDestinationIsComposition]
  exact transport.destinationReadoutMeasurable.comp
    transport.completeStateGeneratorMeasurable

end A4CompleteBorelHistoryTransport


end UGSLean.A4
