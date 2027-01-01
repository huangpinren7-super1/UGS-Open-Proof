import UGSLean.Owner

/-!
# Complete decorated history and typed residual spine
AnTT port: UGS-Rattle/antt/src/History.antt
Mathematical authority: D37 primary §2 and Theorem 3.1; UGS-I §§2–6;
UGS-II A2/A4/A5/A6 and SW3/SW4.

The residual family is retained as a complete typed family. This module
does not select a physical-only subfamily or renormalize its mass.
-/

namespace UGSLean.History

open UGSLean.Source UGSLean.Owner

universe uS uO uE uV uEI uCI uT uRI uRK uRP uRM uRD uG uOV uEV uIV uOI uAI uII uHI

structure HistoryEventRecord
    {SourceToken : Type uS} (source : SourceIdentity SourceToken)
    {OwnerToken : Type uO} (owner : OwnerId OwnerToken)
    (OccurrenceToken : Type uE) (OccurrencePayload : Type uV)
    (EventPayload : Type uV) where
  occurrence : OccurrenceRecord owner OccurrenceToken OccurrencePayload
  event : EventPayload

structure FirstRootChronologyRecord
    {SourceToken : Type uS} (source : SourceIdentity SourceToken)
    {OwnerToken : Type uO} {OccurrenceToken : Type uE}
    (owner : OwnerId OwnerToken) (occurrence : OccurrenceId OccurrenceToken)
    (ChronologyPayload : Type uT) (InsertionProvenance : Type uV)
    (RootPayload : Type uV) where
  firstInsertion : FirstInsertion owner occurrence ChronologyPayload InsertionProvenance
  root : RootPayload

structure ActiveHistoryRecord
    {SourceToken : Type uS} (source : SourceIdentity SourceToken)
    (OwnerToken : Type uO) (OccurrenceToken : Type uE)
    (OccurrencePayload : Type uV) (EventPayload : Type uV)
    (EventIndex : Type uEI) (ChronologyIndex : Type uCI)
    (ChronologyPayload : Type uT) (InsertionProvenance : Type uV)
    (RootPayload : Type uV) where
  eventOwner : EventIndex → OwnerId OwnerToken
  events : ∀ i, HistoryEventRecord source (eventOwner i)
    OccurrenceToken OccurrencePayload EventPayload
  firstRootOwner : ChronologyIndex → OwnerId OwnerToken
  firstRootOccurrence : ChronologyIndex → OccurrenceId OccurrenceToken
  firstRoots : ∀ i, FirstRootChronologyRecord source (firstRootOwner i)
    (firstRootOccurrence i) ChronologyPayload InsertionProvenance RootPayload

inductive TypedResidualClass
  | noBirthClass
  | terminalClass
  | stoppedDormantClass
  | unresolvedUnselectedClass
  | defectExcludedClass
  | restartPendingClass
  | geometryUnavailableClass
  | clockUnavailableClass
  | grazingClass
  | otherTypedResidualClass
  deriving DecidableEq, Repr

structure TypedResidualEntry
    {SourceToken : Type uS} (source : SourceIdentity SourceToken)
    (ResidualKind : Type uRK) (ResidualPayload : Type uRP)
    (MassPayload : Type uRM) (KernelPayload : Type uRD)
    (DenominatorPayload : Type uRD) (ProvenancePayload : Type uV) where
  destinationClass : TypedResidualClass
  kind : ResidualKind
  payload : ResidualPayload
  sourceMass : MassPayload
  continuationKernelData : KernelPayload
  denominatorData : DenominatorPayload
  provenance : ProvenancePayload

structure TypedResidualSpineRecord
    {SourceToken : Type uS} (source : SourceIdentity SourceToken)
    (ResidualIndex : Type uRI) (ResidualKind : Type uRK)
    (ResidualPayload : Type uRP) (MassPayload : Type uRM)
    (KernelPayload : Type uRD) (DenominatorPayload : Type uRD)
    (ProvenancePayload : Type uV) where
  entries : ResidualIndex → TypedResidualEntry source ResidualKind
    ResidualPayload MassPayload KernelPayload DenominatorPayload ProvenancePayload

/-- Active history and the entire typed residual spine share one primitive
source identity; neither component is replaced by a physical-only view. -/
structure DecoratedHistoryRecord
    {SourceToken : Type uS} (source : SourceIdentity SourceToken)
    (OwnerToken : Type uO) (OccurrenceToken : Type uE)
    (OccurrencePayload : Type uV) (EventPayload : Type uV)
    (EventIndex : Type uEI) (ChronologyIndex : Type uCI)
    (ChronologyPayload : Type uT) (InsertionProvenance : Type uV)
    (RootPayload : Type uV) (ResidualIndex : Type uRI)
    (ResidualKind : Type uRK) (ResidualPayload : Type uRP)
    (MassPayload : Type uRM) (KernelPayload : Type uRD)
    (DenominatorPayload : Type uRD) (ProvenancePayload : Type uV) where
  active : ActiveHistoryRecord source OwnerToken OccurrenceToken
    OccurrencePayload EventPayload EventIndex ChronologyIndex
    ChronologyPayload InsertionProvenance RootPayload
  residuals : TypedResidualSpineRecord source ResidualIndex ResidualKind
    ResidualPayload MassPayload KernelPayload DenominatorPayload ProvenancePayload

/-- A history event whose occurrence is selected from the supplied registry. -/
structure RegistryBoundHistoryEventRecord
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {OwnerToken : Type uO} {OccurrenceToken : Type uE}
    {GenealogyPayload : Type uG} {OwnerProvenance : Type uOV}
    {OccurrencePayload : Type uEV} {ChronologyPayload : Type uT}
    {InsertionProvenance : Type uIV} {AliasPayload : Type uIV}
    {IncidencePayload : Type uIV}
    {OwnerIndex : Type uOI} {OccurrenceIndex : Type uEI}
    {AliasIndex : Type uAI} {IncidenceIndex : Type uII}
    (registry : OwnerRegistryRecord OwnerToken OccurrenceToken SourceToken source
      GenealogyPayload OwnerProvenance OccurrencePayload ChronologyPayload
      InsertionProvenance AliasPayload IncidencePayload
      OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex)
    (occurrenceIndex : OccurrenceIndex) (EventPayload : Type uEV) where
  occurrence : registry.occurrences occurrenceIndex
  event : EventPayload

/-- First-root chronology uses the registry's distinguished first occurrence
and its matching first-insertion witness. -/
structure RegistryBoundFirstRootChronologyRecord
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {OwnerToken : Type uO} {OccurrenceToken : Type uE}
    {GenealogyPayload : Type uG} {OwnerProvenance : Type uOV}
    {OccurrencePayload : Type uEV} {ChronologyPayload : Type uT}
    {InsertionProvenance : Type uIV} {AliasPayload : Type uIV}
    {IncidencePayload : Type uIV}
    {OwnerIndex : Type uOI} {OccurrenceIndex : Type uEI}
    {AliasIndex : Type uAI} {IncidenceIndex : Type uII}
    (registry : OwnerRegistryRecord OwnerToken OccurrenceToken SourceToken source
      GenealogyPayload OwnerProvenance OccurrencePayload ChronologyPayload
      InsertionProvenance AliasPayload IncidencePayload
      OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex)
    (ownerIndex : OwnerIndex) (RootPayload : Type uEV) where
  occurrence : registry.occurrences (registry.first_occurrence ownerIndex)
  firstInsertion : registry.first_insertions ownerIndex
  root : RootPayload

/-- Active history is bound to one exact owner registry value. -/
structure RegistryBoundActiveHistoryRecord
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    (OwnerToken : Type uO) (OccurrenceToken : Type uE)
    (GenealogyPayload : Type uG) (OwnerProvenance : Type uOV)
    (OccurrencePayload : Type uEV) (ChronologyPayload : Type uT)
    (InsertionProvenance : Type uIV) (AliasPayload : Type uIV)
    (IncidencePayload : Type uIV)
    (OwnerIndex : Type uOI) (OccurrenceIndex : Type uEI)
    (AliasIndex : Type uAI) (IncidenceIndex : Type uII)
    (EventIndex : Type uHI) (ChronologyIndex : Type uCI)
    (EventPayload : Type uEV) (RootPayload : Type uEV) where
  registry : OwnerRegistryRecord OwnerToken OccurrenceToken SourceToken source
    GenealogyPayload OwnerProvenance OccurrencePayload ChronologyPayload
    InsertionProvenance AliasPayload IncidencePayload
    OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex
  eventOccurrenceIndex : EventIndex → OccurrenceIndex
  events : ∀ i, RegistryBoundHistoryEventRecord registry
    (eventOccurrenceIndex i) EventPayload
  firstRootOwnerIndex : ChronologyIndex → OwnerIndex
  firstRoots : ∀ i, RegistryBoundFirstRootChronologyRecord registry
    (firstRootOwnerIndex i) RootPayload

/-- Registry-bound active history and typed residual spine, with a single
primitive source and a single owner-registry value. -/
structure RegistryBoundDecoratedHistoryRecord
    {SourceToken : Type uS} (source : SourceIdentity SourceToken)
    (OwnerToken : Type uO) (OccurrenceToken : Type uE)
    (GenealogyPayload : Type uG) (OwnerProvenance : Type uOV)
    (OccurrencePayload : Type uEV) (ChronologyPayload : Type uT)
    (InsertionProvenance : Type uIV) (AliasPayload : Type uIV)
    (IncidencePayload : Type uIV)
    (OwnerIndex : Type uOI) (OccurrenceIndex : Type uEI)
    (AliasIndex : Type uAI) (IncidenceIndex : Type uII)
    (EventIndex : Type uHI) (ChronologyIndex : Type uCI)
    (EventPayload : Type uEV) (RootPayload : Type uEV)
    (ResidualIndex : Type uRI) (ResidualKind : Type uRK)
    (ResidualPayload : Type uRP) (MassPayload : Type uRM)
    (KernelPayload : Type uRD) (DenominatorPayload : Type uRD)
    (ProvenancePayload : Type uV) where
  active : RegistryBoundActiveHistoryRecord
    (source := source) (SourceToken := SourceToken) OwnerToken OccurrenceToken
    GenealogyPayload OwnerProvenance OccurrencePayload ChronologyPayload
    InsertionProvenance AliasPayload IncidencePayload
    OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex
    EventIndex ChronologyIndex EventPayload RootPayload
  residuals : TypedResidualSpineRecord source ResidualIndex ResidualKind
    ResidualPayload MassPayload KernelPayload DenominatorPayload ProvenancePayload

end UGSLean.History
