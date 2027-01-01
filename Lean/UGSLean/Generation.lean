import UGSLean.History

/-!
# Source-native owner genealogy and physical-history readouts
AnTT port: UGS-Rattle/antt/src/Generation.antt
Mathematical authority: D37 PSC-2–PSC-4 and Theorem 3.1; UGS-I §§4–6;
UGS-II SW2/SW4/SW6 for the corresponding owner/occurrence interfaces.
-/

namespace UGSLean.Generation

open UGSLean.Source UGSLean.Owner UGSLean.History

universe uS uO uV uE uG uOV uEV uT uIV uOI uEI uAI uII uPCI uEP uH uP uSEG uTime uR uC uA uRI uRK uRP uRM uRD

structure OwnerParentChildEdge
    {SourceToken : Type uS} (source : SourceIdentity SourceToken)
    {OwnerToken : Type uO}
    (parentOwner childOwner : OwnerId OwnerToken)
    (EdgeProvenance : Type uV) where
  provenance : EdgeProvenance

structure OwnerParentChildGraph
    {SourceToken : Type uS} (source : SourceIdentity SourceToken)
    (OwnerToken : Type uO) (OccurrenceToken : Type uE)
    (GenealogyPayload : Type uG)
    (OwnerProvenance : Type uOV) (OccurrencePayload : Type uEV)
    (ChronologyPayload : Type uT) (InsertionProvenance : Type uIV)
    (AliasPayload : Type uIV) (IncidencePayload : Type uIV)
    (OwnerIndex : Type uOI) (OccurrenceIndex : Type uEI)
    (AliasIndex : Type uAI) (IncidenceIndex : Type uII)
    (registry : OwnerRegistryRecord OwnerToken OccurrenceToken source
      GenealogyPayload OwnerProvenance OccurrencePayload ChronologyPayload
      InsertionProvenance AliasPayload IncidencePayload
      OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex)
    (ParentChildIndex : Type uPCI) (EdgeProvenance : Type uEP) where
  parentOwnerIndex : ParentChildIndex → OwnerIndex
  childOwnerIndex : ParentChildIndex → OwnerIndex
  edges : ∀ i, OwnerParentChildEdge source
    (registry.owners (parentOwnerIndex i)).id
    (registry.owners (childOwnerIndex i)).id EdgeProvenance

/-- Physical history is a receipt-bearing readout of a complete decorated
history. It does not replace the complete history or residual spine. -/
structure SourceNativePhysicalHistoryReadout
    {SourceToken : Type uS} (source : SourceIdentity SourceToken)
    (CompleteDecoratedHistory : SourceIdentity SourceToken → Type uH)
    (PointersRootsSegments : SourceIdentity SourceToken → Type uP)
    (GeometryReceipt :
      (s : SourceIdentity SourceToken) →
      CompleteDecoratedHistory s → PointersRootsSegments s → Type uG)
    (PhysicalSegmentReceipt :
      (s : SourceIdentity SourceToken) →
      CompleteDecoratedHistory s → PointersRootsSegments s → Type uSEG)
    (SourceTimeReceipt :
      (s : SourceIdentity SourceToken) →
      CompleteDecoratedHistory s → PointersRootsSegments s → Type uTime) where
  completeDecoratedHistory : CompleteDecoratedHistory source
  pointersRootsSegments : PointersRootsSegments source
  geometryReceipt : GeometryReceipt source completeDecoratedHistory pointersRootsSegments
  physicalSegmentReceipt :
    PhysicalSegmentReceipt source completeDecoratedHistory pointersRootsSegments
  sourceTimeReceipt : SourceTimeReceipt source completeDecoratedHistory pointersRootsSegments

structure ScalarClockOnPhysicalReadout
    (PhysicalReadout : Type uR) (physicalReadout : PhysicalReadout)
    (ScalarClockValue : Type uC) where
  value : ScalarClockValue

structure UniqueScalarClockOnPhysicalReadouts
    (PhysicalReadout : Type uR) (ScalarClockValue : Type uC)
    (ClockAdmissibility : PhysicalReadout → ScalarClockValue → Type uA) where
  clock : (readout : PhysicalReadout) → ScalarClockValue
  clockIsAdmissible : ∀ readout, ClockAdmissibility readout (clock readout)
  unique : ∀ readout candidate, ClockAdmissibility readout candidate →
    candidate = clock readout

def typedResidualInformationEntry
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {ResidualIndex : Type uRI} {ResidualKind : Type uRK}
    {ResidualPayload : Type uRP} {MassPayload : Type uRM}
    {KernelPayload : Type uRD} {DenominatorPayload : Type uRD}
    {ProvenancePayload : Type uV}
    (spine : TypedResidualSpineRecord source ResidualIndex ResidualKind
      ResidualPayload MassPayload KernelPayload DenominatorPayload ProvenancePayload)
    (index : ResidualIndex) :
    TypedResidualEntry source ResidualKind ResidualPayload MassPayload
      KernelPayload DenominatorPayload ProvenancePayload :=
  spine.entries index

end UGSLean.Generation
