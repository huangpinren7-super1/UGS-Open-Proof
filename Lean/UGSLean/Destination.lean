import UGSLean.History

/-!
# Complete destination space
AnTT port: UGS-Rattle/antt/src/Destination.antt
Mathematical authority: UGS-I §§5–6; UGS-II A5 and the complete
physical-successor plus typed-residual destination construction.

The residual index family is fixed in the carrier. No physical-only
subfamily or renormalized replacement is introduced.
-/

namespace UGSLean.Destination

open UGSLean.Source UGSLean.History

universe uS uP uX uR uPI uRI uRK uRP uRM uRD uV uKV

structure PhysicalSuccessorRecord
    {SourceToken : Type uS} (source : SourceIdentity SourceToken)
    {Parent : Type uP} (parent : Parent)
    (SuccessorPayload : Type uX) (SourceReceipt : Type uR) where
  successor : SuccessorPayload
  sourceReceipt : SourceReceipt

inductive DestinationIndex (PhysicalIndex : Type uPI) (ResidualIndex : Type uRI)
  | physicalDestinationIndex : PhysicalIndex → DestinationIndex PhysicalIndex ResidualIndex
  | typedResidualDestinationIndex : ResidualIndex → DestinationIndex PhysicalIndex ResidualIndex

inductive DestinationRecord
    {SourceToken : Type uS} (source : SourceIdentity SourceToken)
    {Parent : Type uP} (parent : Parent)
    (PhysicalIndex : Type uPI) (SuccessorPayload : Type uX)
    (SourceReceipt : Type uR) (ResidualIndex : Type uRI)
    (ResidualKind : Type uRK) (ResidualPayload : Type uRP)
    (MassPayload : Type uRM) (KernelPayload : Type uRD)
    (DenominatorPayload : Type uRD) (ProvenancePayload : Type uV)
  | physicalSuccessorDestination (index : PhysicalIndex)
      (value : PhysicalSuccessorRecord source parent SuccessorPayload SourceReceipt) :
      DestinationRecord source parent PhysicalIndex SuccessorPayload SourceReceipt
        ResidualIndex ResidualKind ResidualPayload MassPayload KernelPayload
        DenominatorPayload ProvenancePayload
  | typedResidualDestination (index : ResidualIndex)
      (value : TypedResidualEntry source ResidualKind ResidualPayload MassPayload
        KernelPayload DenominatorPayload ProvenancePayload) :
      DestinationRecord source parent PhysicalIndex SuccessorPayload SourceReceipt
        ResidualIndex ResidualKind ResidualPayload MassPayload KernelPayload
        DenominatorPayload ProvenancePayload

structure CompleteDestinationSpace
    {SourceToken : Type uS} (source : SourceIdentity SourceToken)
    {Parent : Type uP} (parent : Parent)
    (PhysicalIndex : Type uPI) (SuccessorPayload : Type uX)
    (SourceReceipt : Type uR) (ResidualIndex : Type uRI)
    (ResidualKind : Type uRK) (ResidualPayload : Type uRP)
    (MassPayload : Type uRM) (KernelPayload : Type uRD)
    (DenominatorPayload : Type uRD) (ProvenancePayload : Type uV)
    (residuals : TypedResidualSpineRecord source ResidualIndex ResidualKind
      ResidualPayload MassPayload KernelPayload DenominatorPayload ProvenancePayload) where
  physicalDestinations : PhysicalIndex →
    PhysicalSuccessorRecord source parent SuccessorPayload SourceReceipt

def destinationAt
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {Parent : Type uP} {parent : Parent}
    {PhysicalIndex : Type uPI} {SuccessorPayload : Type uX}
    {SourceReceipt : Type uR} {ResidualIndex : Type uRI}
    {ResidualKind : Type uRK} {ResidualPayload : Type uRP}
    {MassPayload : Type uRM} {KernelPayload : Type uRD}
    {DenominatorPayload : Type uRD} {ProvenancePayload : Type uV}
    (residuals : TypedResidualSpineRecord source ResidualIndex ResidualKind
      ResidualPayload MassPayload KernelPayload DenominatorPayload ProvenancePayload)
    (space : CompleteDestinationSpace source parent PhysicalIndex SuccessorPayload
      SourceReceipt ResidualIndex ResidualKind ResidualPayload MassPayload
      KernelPayload DenominatorPayload ProvenancePayload residuals)
    (index : DestinationIndex PhysicalIndex ResidualIndex) :
    DestinationRecord source parent PhysicalIndex SuccessorPayload SourceReceipt
      ResidualIndex ResidualKind ResidualPayload MassPayload KernelPayload
      DenominatorPayload ProvenancePayload :=
  match index with
  | .physicalDestinationIndex i =>
      .physicalSuccessorDestination i (space.physicalDestinations i)
  | .typedResidualDestinationIndex i =>
      .typedResidualDestination i (residuals.entries i)

structure CompleteDestinationKernelRow
    {SourceToken : Type uS} (source : SourceIdentity SourceToken)
    {Parent : Type uP} (parent : Parent)
    (PhysicalIndex : Type uPI) (SuccessorPayload : Type uX)
    (SourceReceipt : Type uR) (ResidualIndex : Type uRI)
    (ResidualKind : Type uRK) (ResidualPayload : Type uRP)
    (MassPayload : Type uRM) (KernelPayload : Type uRD)
    (DenominatorPayload : Type uRD) (ProvenancePayload : Type uV)
    (residuals : TypedResidualSpineRecord source ResidualIndex ResidualKind
      ResidualPayload MassPayload KernelPayload DenominatorPayload ProvenancePayload)
    (space : CompleteDestinationSpace source parent PhysicalIndex SuccessorPayload
      SourceReceipt ResidualIndex ResidualKind ResidualPayload MassPayload
      KernelPayload DenominatorPayload ProvenancePayload residuals)
    (KernelValue : DestinationRecord source parent PhysicalIndex SuccessorPayload
      SourceReceipt ResidualIndex ResidualKind ResidualPayload MassPayload
      KernelPayload DenominatorPayload ProvenancePayload → Type uKV) where
  values : (index : DestinationIndex PhysicalIndex ResidualIndex) →
    KernelValue (destinationAt residuals space index)

end UGSLean.Destination
