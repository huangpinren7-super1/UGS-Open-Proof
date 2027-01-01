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
  physicalSourceDomain : Set SourcePoint
  exceptionalSourceDomain : Set SourcePoint
  physicalDomainMeasurable : MeasurableSet physicalSourceDomain
  exceptionalDomainMeasurable : MeasurableSet exceptionalSourceDomain
  physicalDomainIsAdmitted : physicalSourceDomain ⊆ admittedDomain
  physicalDomainIffReceipt :
    ∀ x, x ∈ physicalSourceDomain ↔ hasPhysicalSuccessorReceipt x
  destinationReceiptIffPhysical :
    ∀ x, hasPhysicalSuccessorReceipt x ↔
      destinationHasPhysicalReceipt (totalDestination x)
  receiptDestinationIsPhysical :
    ∀ x, destinationHasPhysicalReceipt (totalDestination x) →
      isPhysicalDestination (totalDestination x)
  exceptionalDomainIsNoPhysicalReceipt :
    ∀ x, x ∈ exceptionalSourceDomain → ¬ hasPhysicalSuccessorReceipt x
  exceptionalDomainIsAdmitted : exceptionalSourceDomain ⊆ admittedDomain
  admittedDomainIsPhysicalOrExceptional :
    admittedDomain = physicalSourceDomain ∪ exceptionalSourceDomain
  physicalAndExceptionalDisjoint :
    Disjoint physicalSourceDomain exceptionalSourceDomain
  physicalPointsHaveActualDestinations :
    ∀ x, x ∈ physicalSourceDomain → isPhysicalDestination (totalDestination x)
  exceptionalPointsAreTypedResiduals :
    ∀ x, x ∈ exceptionalSourceDomain →
      isTypedResidualDestination (totalDestination x)
  exceptionalClassIsPreserved :
    ∀ x, x ∈ exceptionalSourceDomain →
      destinationExceptionalClass (totalDestination x) = exceptionalClass x
  exceptionalPayloadIsPreserved :
    ∀ x, x ∈ exceptionalSourceDomain →
      destinationExceptionalPayload (totalDestination x) = exceptionalPayload x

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
  completeSourceToDestinationMeasurable : Measurable completeSourceToDestination

end UGSLean.A4
