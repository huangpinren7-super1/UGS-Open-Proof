import UGSLean.Destination
import UGSLean.Generation

/-!
# D37 nine-component complete UGS state
AnTT port: UGS-Rattle/antt/src/D37.antt
Mathematical authority: D37 Theorem 3.1 §2; UGS-I §3; UGS-II §2.4.

The primitive source and owner registry are fixed native record
applications. All nine state components remain distinct and typed.
-/

namespace UGSLean.D37

open UGSLean.Source UGSLean.Owner UGSLean.History
open UGSLean.Destination UGSLean.Generation

universe uV uC uH uR uST uSC uSP uSV uOV uOT uET uGT uOP uEP uCP uIP uOI uEI uAI uII uP uI uK uD

structure InternalObservationRecord
    (SourceToken : Type uST) (source : SourceIdentity SourceToken)
    (ObservationValue : Type uV) (ObservationSufficientContext : Type uC) where
  sourceIdentity : SourceIdentity SourceToken
  sourceIdentityIsPreserved : sourceIdentity = source
  value : ObservationValue
  sufficientContext : ObservationSufficientContext

structure ActiveHistoryRecord
    (ActiveEventTrace FirstRootChronology : Type uH) where
  eventTrace : ActiveEventTrace
  firstRootChronology : FirstRootChronology

structure PointerRootSegmentRecord
    (SourceToken : Type uST) (source : SourceIdentity SourceToken)
    (Pointers IncomingSegments OutgoingSegments Roots Charts GeometricData : Type uP) where
  sourceIdentity : SourceIdentity SourceToken
  sourceIdentityIsPreserved : sourceIdentity = source
  pointers : Pointers
  incomingSegments : IncomingSegments
  outgoingSegments : OutgoingSegments
  roots : Roots
  charts : Charts
  geometricData : GeometricData

structure ActiveFrontierRecord
    (SourceToken : Type uST) (source : SourceIdentity SourceToken)
    (Frontier TViews PViews BranchPartitionIncidence ConsumedRootKeys : Type uI) where
  sourceIdentity : SourceIdentity SourceToken
  sourceIdentityIsPreserved : sourceIdentity = source
  frontier : Frontier
  tViews : TViews
  pViews : PViews
  branchPartitionIncidence : BranchPartitionIncidence
  consumedRootKeys : ConsumedRootKeys

structure ParentContinuationKernelRecord
    (SourceToken : Type uST) (source : SourceIdentity SourceToken)
    (Parent Destination : Type uK)
    [MeasurableSpace Parent] [MeasurableSpace Destination] where
  sourceIdentity : SourceIdentity SourceToken
  sourceIdentityIsPreserved : sourceIdentity = source
  kernel : ProbabilityTheory.Kernel Parent Destination
  kernelIsMarkov : ProbabilityTheory.IsMarkovKernel kernel

structure MeasureDenominatorProvenanceRecord
    (SourceToken : Type uST) (source : SourceIdentity SourceToken)
    (ActualSourceMeasure ContextSpecificDenominator RNProvenanceChain : Type uD) where
  sourceIdentity : SourceIdentity SourceToken
  sourceIdentityIsPreserved : sourceIdentity = source
  actualSourceMeasure : ActualSourceMeasure
  denominator : ContextSpecificDenominator
  rnProvenance : RNProvenanceChain

/-- Complete D37 state. The owner registry is indexed by the identity
stored in this exact source record. -/
structure D37State
    (SourceToken : Type uST) (SourceContext : Type uSC)
    (SourceParameters : Type uSP) (SourceProvenance : Type uSV)
    (Observation : Type uOV) (ObservationContext : Type uC)
    (ActiveHistory : Type uH) (TypedResidual : Type uR)
    (OwnerToken : Type uOT) (OccurrenceToken : Type uET)
    (GenealogyPayload : Type uGT) (OwnerProvenance : Type uOP)
    (OccurrencePayload : Type uEP) (ChronologyPayload : Type uCP)
    (InsertionProvenance : Type uIP) (AliasPayload : Type uIP)
    (IncidencePayload : Type uIP) (OwnerIndex : Type uOI)
    (OccurrenceIndex : Type uEI) (AliasIndex : Type uAI)
    (IncidenceIndex : Type uII) (PointersRootsSegments : Type uP)
    (Frontier : Type uI) (Kernel : Type uK) (MeasureProvenance : Type uD) where
  source : PrimitiveSourceRecord SourceToken SourceContext SourceParameters SourceProvenance
  observation : InternalObservationRecord SourceToken source.identity
    Observation ObservationContext
  activeHistory : ActiveHistory
  typedResidual : TypedResidual
  ownerRegistry : OwnerRegistryRecord OwnerToken OccurrenceToken SourceToken
    source.identity GenealogyPayload OwnerProvenance OccurrencePayload
    ChronologyPayload InsertionProvenance AliasPayload IncidencePayload
    OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex
  pointersRootsSegments : PointersRootsSegments
  activeFrontier : Frontier
  continuationKernel : Kernel
  measureProvenance : MeasureProvenance


/-- Construct the native D37 state with its active history and complete
typed-residual spine indexed by the identity in the very same primitive
source record.  The owner registry is indexed by that identity as well.
This is the source-faithful specialization of the generic nine-slot D37
record; it does not discard residual destinations or normalize their mass. -/
def d37SourceNativeStateOfRecords
    (SourceToken SourceContext SourceParameters SourceProvenance : Type*)
    (Observation ObservationContext : Type*)
    (OwnerToken OccurrenceToken GenealogyPayload OwnerProvenance
      OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
      IncidencePayload : Type*)
    (OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex : Type*)
    (EventIndex ChronologyIndex RootPayload EventPayload : Type*)
    (ResidualIndex ResidualKind ResidualPayload MassPayload KernelPayload
      DenominatorPayload ProvenancePayload : Type*)
    (Pointers IncomingSegments OutgoingSegments Roots Charts GeometricData : Type*)
    (Frontier TViews PViews BranchPartitionIncidence ConsumedRootKeys : Type*)
    (Parent Destination : Type*)
    [MeasurableSpace Parent] [MeasurableSpace Destination]
    (ActualSourceMeasure ContextSpecificDenominator RNProvenanceChain : Type*)
    (source : PrimitiveSourceRecord SourceToken SourceContext
      SourceParameters SourceProvenance)
    (observation : InternalObservationRecord SourceToken source.identity
      Observation ObservationContext)
    (activeHistory :
      ActiveHistoryRecord source.identity OwnerToken OccurrenceToken
        OccurrencePayload EventPayload EventIndex ChronologyIndex
        ChronologyPayload InsertionProvenance RootPayload)
    (typedResidual :
      TypedResidualSpineRecord source.identity ResidualIndex ResidualKind
        ResidualPayload MassPayload KernelPayload DenominatorPayload
        ProvenancePayload)
    (ownerRegistry :
      OwnerRegistryRecord OwnerToken OccurrenceToken SourceToken source.identity
        GenealogyPayload OwnerProvenance OccurrencePayload ChronologyPayload
        InsertionProvenance AliasPayload IncidencePayload
        OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex)
    (pointersRootsSegments :
      PointerRootSegmentRecord SourceToken source.identity Pointers
        IncomingSegments OutgoingSegments Roots Charts GeometricData)
    (activeFrontier :
      ActiveFrontierRecord SourceToken source.identity Frontier TViews PViews
        BranchPartitionIncidence ConsumedRootKeys)
    (continuationKernel :
      ParentContinuationKernelRecord SourceToken source.identity Parent
        Destination)
    (measureProvenance :
      MeasureDenominatorProvenanceRecord SourceToken source.identity
        ActualSourceMeasure ContextSpecificDenominator RNProvenanceChain) :
    D37State SourceToken SourceContext SourceParameters SourceProvenance
      Observation ObservationContext
      (ActiveHistoryRecord source.identity OwnerToken OccurrenceToken
        OccurrencePayload EventPayload EventIndex ChronologyIndex
        ChronologyPayload InsertionProvenance RootPayload)
      (TypedResidualSpineRecord source.identity ResidualIndex ResidualKind
        ResidualPayload MassPayload KernelPayload DenominatorPayload
        ProvenancePayload)
      OwnerToken OccurrenceToken GenealogyPayload OwnerProvenance
      OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
      IncidencePayload OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex
      (PointerRootSegmentRecord SourceToken source.identity Pointers
        IncomingSegments OutgoingSegments Roots Charts GeometricData)
      (ActiveFrontierRecord SourceToken source.identity Frontier TViews PViews
        BranchPartitionIncidence ConsumedRootKeys)
      (ParentContinuationKernelRecord SourceToken source.identity Parent
        Destination)
      (MeasureDenominatorProvenanceRecord SourceToken source.identity
        ActualSourceMeasure ContextSpecificDenominator RNProvenanceChain) :=
  { source := source
    observation := observation
    activeHistory := activeHistory
    typedResidual := typedResidual
    ownerRegistry := ownerRegistry
    pointersRootsSegments := pointersRootsSegments
    activeFrontier := activeFrontier
    continuationKernel := continuationKernel
    measureProvenance := measureProvenance }


/-- The single canonical source/history/owner binding used by native D37. -/
structure D37HistoryOwnerBinding
    (SourceToken SourceContext SourceParameters SourceProvenance : Type*)
    (OwnerToken OccurrenceToken GenealogyPayload OwnerProvenance : Type*)
    (OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload IncidencePayload : Type*)
    (OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex : Type*)
    (EventIndex ChronologyIndex EventPayload RootPayload : Type*)
    (ResidualIndex ResidualKind ResidualPayload MassPayload KernelPayload
      DenominatorPayload ProvenancePayload : Type*) where
  source : PrimitiveSourceRecord SourceToken SourceContext SourceParameters SourceProvenance
  historyOwner :
    RegistryBoundDecoratedHistoryRecord source.identity
      OwnerToken OccurrenceToken GenealogyPayload OwnerProvenance
      OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
      IncidencePayload OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex
      EventIndex ChronologyIndex EventPayload RootPayload ResidualIndex
      ResidualKind ResidualPayload MassPayload KernelPayload DenominatorPayload
      ProvenancePayload

/-- A registry projection is locked to the canonical registry value. -/
structure RegistryProjectionLock (Registry : Type*) (canonical : Registry) where
  value : Registry
  matches : value = canonical

/-- Generation-qualified owner-once ledger. Every source factor is indexed
by owner identity, while occurrence indices supply the first-insertion view. -/
structure D37GenerationQualifiedOwnerAccounting
    (OwnerIndex OccurrenceIndex SourceFactor : Type*) [Zero SourceFactor]
    (registryFirstOccurrence : OwnerIndex → OccurrenceIndex)
    (occurrenceOwner : OccurrenceIndex → OwnerIndex) where
  occurrenceGeneration : OccurrenceIndex → ℕ
  ownerFirstGeneration : OwnerIndex → ℕ
  firstInsertionGenerationMatches :
    ∀ i, ownerFirstGeneration i = occurrenceGeneration (registryFirstOccurrence i)
  firstInsertionIsGenerationMinimal :
    ∀ i j, occurrenceOwner j = i →
      ownerFirstGeneration i ≤ occurrenceGeneration j
  sourceFactor : OwnerIndex → SourceFactor
  generationCharge : ℕ → OwnerIndex → SourceFactor
  generationChargeAtFirstInsertion :
    ∀ i, generationCharge (ownerFirstGeneration i) i = sourceFactor i
  generationChargeZeroOffFirstInsertion :
    ∀ i g, g ≠ ownerFirstGeneration i → generationCharge g i = 0

def d37FreshOwnerAtGeneration
    {OwnerIndex OccurrenceIndex SourceFactor : Type*}
    {registryFirstOccurrence : OwnerIndex → OccurrenceIndex}
    {occurrenceOwner : OccurrenceIndex → OwnerIndex}
    (accounting : D37GenerationQualifiedOwnerAccounting OwnerIndex
      OccurrenceIndex SourceFactor registryFirstOccurrence occurrenceOwner)
    (generation : ℕ) : OwnerIndex → Prop :=
  fun i => accounting.ownerFirstGeneration i = generation

/-- Source measure, context denominator and RN provenance remain dependent
on the same source/context pair. -/
structure D37NativeMeasureProvenanceBinding
    (SourceToken SourceContext Binding : Type*)
    (ActualSourceMeasure :
      SourceIdentity SourceToken → SourceContextRecord SourceContext → Type*)
    (ContextSpecificDenominator :
      (s : SourceIdentity SourceToken) → (c : SourceContextRecord SourceContext) →
        ActualSourceMeasure s c → Type*)
    (RNProvenanceChain :
      (s : SourceIdentity SourceToken) → (c : SourceContextRecord SourceContext) →
        (m : ActualSourceMeasure s c) →
        ContextSpecificDenominator s c m → Type*)
    (binding : Binding)
    (sourceOf : Binding → SourceIdentity SourceToken)
    (contextOf : Binding → SourceContextRecord SourceContext) where
  actualSourceMeasure : ActualSourceMeasure (sourceOf binding) (contextOf binding)
  contextSpecificDenominator :
    ContextSpecificDenominator (sourceOf binding) (contextOf binding) actualSourceMeasure
  rnProvenance :
    RNProvenanceChain (sourceOf binding) (contextOf binding)
      actualSourceMeasure contextSpecificDenominator



/-- Complete destination binding over the exact history-owner source and
residual spine. The kernel row is indexed by the destination space built
from that same binding. -/
structure D37CompleteDestinationBinding
    (SourceToken SourceContext SourceParameters SourceProvenance : Type*)
    (OwnerToken OccurrenceToken GenealogyPayload OwnerProvenance : Type*)
    (OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
      IncidencePayload : Type*)
    (OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex : Type*)
    (EventIndex ChronologyIndex EventPayload RootPayload : Type*)
    (ResidualIndex ResidualKind ResidualPayload MassPayload KernelPayload
      DenominatorPayload ProvenancePayload : Type*)
    (Parent : Type*) (parent : Parent)
    (PhysicalIndex SuccessorPayload SourceReceipt : Type*)
    (KernelValue :
      (source : SourceIdentity SourceToken) → (atParent : Parent) →
      DestinationRecord source atParent PhysicalIndex SuccessorPayload SourceReceipt
        ResidualIndex ResidualKind ResidualPayload MassPayload KernelPayload
        DenominatorPayload ProvenancePayload → Type*) where
  binding : D37HistoryOwnerBinding SourceToken SourceContext SourceParameters
    SourceProvenance OwnerToken OccurrenceToken GenealogyPayload OwnerProvenance
    OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
    IncidencePayload OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex
    EventIndex ChronologyIndex EventPayload RootPayload ResidualIndex
    ResidualKind ResidualPayload MassPayload KernelPayload DenominatorPayload
    ProvenancePayload
  destinationSpace :
    CompleteDestinationSpace binding.source.identity parent PhysicalIndex
      SuccessorPayload SourceReceipt ResidualIndex ResidualKind ResidualPayload
      MassPayload KernelPayload DenominatorPayload ProvenancePayload
      binding.historyOwner.residuals
  kernelRow :
    CompleteDestinationKernelRow binding.source.identity parent PhysicalIndex
      SuccessorPayload SourceReceipt ResidualIndex ResidualKind ResidualPayload
      MassPayload KernelPayload DenominatorPayload ProvenancePayload
      binding.historyOwner.residuals destinationSpace
      (KernelValue binding.source.identity parent)

/-- Native complete-kernel binding: destination space and kernel row are
both indexed by the one already-fixed source/history binding. -/
structure D37NativeCompleteKernelBinding
    (SourceToken SourceContext SourceParameters SourceProvenance : Type*)
    (OwnerToken OccurrenceToken GenealogyPayload OwnerProvenance : Type*)
    (OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
      IncidencePayload : Type*)
    (OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex : Type*)
    (EventIndex ChronologyIndex EventPayload RootPayload : Type*)
    (ResidualIndex ResidualKind ResidualPayload MassPayload KernelPayload
      DenominatorPayload ProvenancePayload : Type*)
    (binding : D37HistoryOwnerBinding SourceToken SourceContext SourceParameters
      SourceProvenance OwnerToken OccurrenceToken GenealogyPayload OwnerProvenance
      OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
      IncidencePayload OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex
      EventIndex ChronologyIndex EventPayload RootPayload ResidualIndex
      ResidualKind ResidualPayload MassPayload KernelPayload DenominatorPayload
      ProvenancePayload)
    (Parent : Type*) (parent : Parent)
    (PhysicalIndex SuccessorPayload SourceReceipt : Type*)
    (KernelValue :
      (source : SourceIdentity SourceToken) → (atParent : Parent) →
      DestinationRecord source atParent PhysicalIndex SuccessorPayload SourceReceipt
        ResidualIndex ResidualKind ResidualPayload MassPayload KernelPayload
        DenominatorPayload ProvenancePayload → Type*) where
  destinationSpace :
    CompleteDestinationSpace binding.source.identity parent PhysicalIndex
      SuccessorPayload SourceReceipt ResidualIndex ResidualKind ResidualPayload
      MassPayload KernelPayload DenominatorPayload ProvenancePayload
      binding.historyOwner.residuals
  kernelRow :
    CompleteDestinationKernelRow binding.source.identity parent PhysicalIndex
      SuccessorPayload SourceReceipt ResidualIndex ResidualKind ResidualPayload
      MassPayload KernelPayload DenominatorPayload ProvenancePayload
      binding.historyOwner.residuals destinationSpace
      (KernelValue binding.source.identity parent)

/-- Strict native D37 state: source, observation, history, residuals,
registry, pointers/frontier, complete continuation row and measure/RN
provenance all depend on one canonical history-owner binding. -/
structure D37NativeState
    (SourceToken SourceContext SourceParameters SourceProvenance : Type*)
    (Observation ObservationContext : SourceIdentity SourceToken →
      SourceContextRecord SourceContext → Type*)
    (OwnerToken OccurrenceToken GenealogyPayload OwnerProvenance : Type*)
    (OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
      IncidencePayload : Type*)
    (OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex : Type*)
    (EventIndex ChronologyIndex EventPayload RootPayload : Type*)
    (ResidualIndex ResidualKind ResidualPayload MassPayload KernelPayload
      DenominatorPayload ProvenancePayload : Type*)
    (PointersRootsSegments : SourceIdentity SourceToken → Type*)
    (Frontier : (source : SourceIdentity SourceToken) →
      PointersRootsSegments source → Type*)
    (binding : D37HistoryOwnerBinding SourceToken SourceContext SourceParameters
      SourceProvenance OwnerToken OccurrenceToken GenealogyPayload OwnerProvenance
      OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
      IncidencePayload OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex
      EventIndex ChronologyIndex EventPayload RootPayload ResidualIndex
      ResidualKind ResidualPayload MassPayload KernelPayload DenominatorPayload
      ProvenancePayload)
    (Parent : Type*) (parent : Parent)
    (PhysicalIndex SuccessorPayload SourceReceipt : Type*)
    (KernelValue :
      (source : SourceIdentity SourceToken) → (atParent : Parent) →
      DestinationRecord source atParent PhysicalIndex SuccessorPayload SourceReceipt
        ResidualIndex ResidualKind ResidualPayload MassPayload KernelPayload
        DenominatorPayload ProvenancePayload → Type*)
    (ActualSourceMeasure :
      SourceIdentity SourceToken → SourceContextRecord SourceContext → Type*)
    (ContextSpecificDenominator :
      (source : SourceIdentity SourceToken) →
      (context : SourceContextRecord SourceContext) →
      ActualSourceMeasure source context → Type*)
    (RNProvenanceChain :
      (source : SourceIdentity SourceToken) →
      (context : SourceContextRecord SourceContext) →
      (measure : ActualSourceMeasure source context) →
      (denominator : ContextSpecificDenominator source context measure) → Type*) where
  source : RegistryProjectionLock
    (PrimitiveSourceRecord SourceToken SourceContext SourceParameters SourceProvenance)
    binding.source
  observation :
    InternalObservationRecord
      (Observation binding.source.identity binding.source.context)
      (ObservationContext binding.source.identity binding.source.context)
  activeHistory : RegistryProjectionLock
    (RegistryBoundActiveHistoryRecord binding.source.identity
      OwnerToken OccurrenceToken GenealogyPayload OwnerProvenance
      OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
      IncidencePayload OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex
      EventIndex ChronologyIndex EventPayload RootPayload)
    binding.historyOwner.active
  typedResidual : RegistryProjectionLock
    (TypedResidualSpineRecord binding.source.identity ResidualIndex ResidualKind
      ResidualPayload MassPayload KernelPayload DenominatorPayload ProvenancePayload)
    binding.historyOwner.residuals
  ownerRegistry : RegistryProjectionLock
    (OwnerRegistryRecord OwnerToken OccurrenceToken SourceToken binding.source.identity
      GenealogyPayload OwnerProvenance OccurrencePayload ChronologyPayload
      InsertionProvenance AliasPayload IncidencePayload
      OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex)
    binding.historyOwner.active.registry
  pointersRootsSegments : PointersRootsSegments binding.source.identity
  activeFrontier : Frontier binding.source.identity pointersRootsSegments
  continuationKernel :
    D37NativeCompleteKernelBinding SourceToken SourceContext SourceParameters
      SourceProvenance OwnerToken OccurrenceToken GenealogyPayload OwnerProvenance
      OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
      IncidencePayload OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex
      EventIndex ChronologyIndex EventPayload RootPayload ResidualIndex
      ResidualKind ResidualPayload MassPayload KernelPayload DenominatorPayload
      ProvenancePayload binding Parent parent PhysicalIndex SuccessorPayload
      SourceReceipt KernelValue
  measureProvenance :
    D37NativeMeasureProvenanceBinding SourceToken SourceContext
      (D37HistoryOwnerBinding SourceToken SourceContext SourceParameters
        SourceProvenance OwnerToken OccurrenceToken GenealogyPayload OwnerProvenance
        OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
        IncidencePayload OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex
        EventIndex ChronologyIndex EventPayload RootPayload ResidualIndex
        ResidualKind ResidualPayload MassPayload KernelPayload DenominatorPayload
        ProvenancePayload)
      ActualSourceMeasure ContextSpecificDenominator RNProvenanceChain
      binding (fun b => b.source.identity) (fun b => b.source.context)

/-- Physical history is a receipt-bearing readout of the complete decorated
history, not a replacement for that history or its typed residual spine. -/
structure D37NativePhysicalHistoryReceipt
    (SourceToken SourceContext SourceParameters SourceProvenance : Type*)
    (OwnerToken OccurrenceToken GenealogyPayload OwnerProvenance : Type*)
    (OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
      IncidencePayload : Type*)
    (OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex : Type*)
    (EventIndex ChronologyIndex EventPayload RootPayload : Type*)
    (ResidualIndex ResidualKind ResidualPayload MassPayload KernelPayload
      DenominatorPayload ProvenancePayload : Type*)
    (binding : D37HistoryOwnerBinding SourceToken SourceContext SourceParameters
      SourceProvenance OwnerToken OccurrenceToken GenealogyPayload OwnerProvenance
      OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
      IncidencePayload OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex
      EventIndex ChronologyIndex EventPayload RootPayload ResidualIndex
      ResidualKind ResidualPayload MassPayload KernelPayload DenominatorPayload
      ProvenancePayload)
    (PointersRootsSegments : SourceIdentity SourceToken → Type*)
    (GeometryReceipt PhysicalSegmentReceipt SourceTimeReceipt :
      (source : SourceIdentity SourceToken) →
      RegistryBoundDecoratedHistoryRecord source OwnerToken OccurrenceToken
        GenealogyPayload OwnerProvenance OccurrencePayload ChronologyPayload
        InsertionProvenance AliasPayload IncidencePayload OwnerIndex
        OccurrenceIndex AliasIndex IncidenceIndex EventIndex ChronologyIndex
        EventPayload RootPayload ResidualIndex ResidualKind ResidualPayload
        MassPayload KernelPayload DenominatorPayload ProvenancePayload →
      PointersRootsSegments source → Type*) where
  completeDecoratedHistory :
    RegistryBoundDecoratedHistoryRecord binding.source.identity
      OwnerToken OccurrenceToken GenealogyPayload OwnerProvenance
      OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
      IncidencePayload OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex
      EventIndex ChronologyIndex EventPayload RootPayload ResidualIndex
      ResidualKind ResidualPayload MassPayload KernelPayload DenominatorPayload
      ProvenancePayload
  historyMatchesBinding : completeDecoratedHistory = binding.historyOwner
  completeTypedResidualSpine :
    TypedResidualSpineRecord binding.source.identity ResidualIndex ResidualKind
      ResidualPayload MassPayload KernelPayload DenominatorPayload ProvenancePayload
  residualSpineMatchesHistory :
    completeTypedResidualSpine = completeDecoratedHistory.residuals
  pointersRootsSegments : PointersRootsSegments binding.source.identity
  geometryReceipt :
    GeometryReceipt binding.source.identity completeDecoratedHistory pointersRootsSegments
  physicalSegmentReceipt :
    PhysicalSegmentReceipt binding.source.identity completeDecoratedHistory pointersRootsSegments
  sourceTimeReceipt :
    SourceTimeReceipt binding.source.identity completeDecoratedHistory pointersRootsSegments

/-- Parent/child genealogy is indexed by the exact Gamma registry value
carried by the same native D37 state. -/
structure D37NativeOwnerParentChildBinding
    (SourceToken SourceContext SourceParameters SourceProvenance : Type*)
    (Observation ObservationContext : SourceIdentity SourceToken →
      SourceContextRecord SourceContext → Type*)
    (OwnerToken OccurrenceToken GenealogyPayload OwnerProvenance : Type*)
    (OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
      IncidencePayload : Type*)
    (OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex : Type*)
    (EventIndex ChronologyIndex EventPayload RootPayload : Type*)
    (ResidualIndex ResidualKind ResidualPayload MassPayload KernelPayload
      DenominatorPayload ProvenancePayload : Type*)
    (PointersRootsSegments : SourceIdentity SourceToken → Type*)
    (Frontier : (source : SourceIdentity SourceToken) →
      PointersRootsSegments source → Type*)
    (binding : D37HistoryOwnerBinding SourceToken SourceContext SourceParameters
      SourceProvenance OwnerToken OccurrenceToken GenealogyPayload OwnerProvenance
      OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
      IncidencePayload OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex
      EventIndex ChronologyIndex EventPayload RootPayload ResidualIndex
      ResidualKind ResidualPayload MassPayload KernelPayload DenominatorPayload
      ProvenancePayload)
    (Parent : Type*) (parent : Parent)
    (PhysicalIndex SuccessorPayload SourceReceipt : Type*)
    (KernelValue :
      (source : SourceIdentity SourceToken) → (atParent : Parent) →
      DestinationRecord source atParent PhysicalIndex SuccessorPayload SourceReceipt
        ResidualIndex ResidualKind ResidualPayload MassPayload KernelPayload
        DenominatorPayload ProvenancePayload → Type*)
    (ActualSourceMeasure :
      SourceIdentity SourceToken → SourceContextRecord SourceContext → Type*)
    (ContextSpecificDenominator :
      (source : SourceIdentity SourceToken) →
      (context : SourceContextRecord SourceContext) →
      ActualSourceMeasure source context → Type*)
    (RNProvenanceChain :
      (source : SourceIdentity SourceToken) →
      (context : SourceContextRecord SourceContext) →
      (measure : ActualSourceMeasure source context) →
      (denominator : ContextSpecificDenominator source context measure) → Type*)
    (NativeState : Type*)
    (state : NativeState)
    (nativeOwnerRegistry : NativeState →
      OwnerRegistryRecord OwnerToken OccurrenceToken binding.source.identity
        GenealogyPayload OwnerProvenance OccurrencePayload ChronologyPayload
        InsertionProvenance AliasPayload IncidencePayload
        OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex)
    (ParentChildIndex EdgeProvenance : Type*) where
  graph :
    OwnerParentChildGraph binding.source.identity OwnerToken OccurrenceToken
      GenealogyPayload OwnerProvenance OccurrencePayload ChronologyPayload
      InsertionProvenance AliasPayload IncidencePayload OwnerIndex
      OccurrenceIndex AliasIndex IncidenceIndex
      (nativeOwnerRegistry state) ParentChildIndex EdgeProvenance



/-- Complete destination lookup always uses the binding's full residual
spine and the destination space indexed by that same spine. -/
def d37CompleteDestinationAt
    {SourceToken SourceContext SourceParameters SourceProvenance : Type*}
    {OwnerToken OccurrenceToken GenealogyPayload OwnerProvenance : Type*}
    {OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
      IncidencePayload : Type*}
    {OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex : Type*}
    {EventIndex ChronologyIndex EventPayload RootPayload : Type*}
    {ResidualIndex ResidualKind ResidualPayload MassPayload KernelPayload
      DenominatorPayload ProvenancePayload : Type*}
    {Parent : Type*} {parent : Parent}
    {PhysicalIndex SuccessorPayload SourceReceipt : Type*}
    {KernelValue :
      (source : SourceIdentity SourceToken) → (atParent : Parent) →
      DestinationRecord source atParent PhysicalIndex SuccessorPayload SourceReceipt
        ResidualIndex ResidualKind ResidualPayload MassPayload KernelPayload
        DenominatorPayload ProvenancePayload → Type*}
    (binding : D37CompleteDestinationBinding SourceToken SourceContext
      SourceParameters SourceProvenance OwnerToken OccurrenceToken
      GenealogyPayload OwnerProvenance OccurrencePayload ChronologyPayload
      InsertionProvenance AliasPayload IncidencePayload OwnerIndex
      OccurrenceIndex AliasIndex IncidenceIndex EventIndex ChronologyIndex
      EventPayload RootPayload ResidualIndex ResidualKind ResidualPayload
      MassPayload KernelPayload DenominatorPayload ProvenancePayload
      Parent parent PhysicalIndex SuccessorPayload SourceReceipt KernelValue)
    (index : DestinationIndex PhysicalIndex ResidualIndex) :
    DestinationRecord binding.binding.source.identity parent PhysicalIndex
      SuccessorPayload SourceReceipt ResidualIndex ResidualKind ResidualPayload
      MassPayload KernelPayload DenominatorPayload ProvenancePayload :=
  destinationAt binding.binding.historyOwner.residuals binding.destinationSpace index

/-- Kernel-row lookup is indexed by the exact complete destination selected
above; there is no physical-only or renormalized row. -/
def d37CompleteKernelAt
    {SourceToken SourceContext SourceParameters SourceProvenance : Type*}
    {OwnerToken OccurrenceToken GenealogyPayload OwnerProvenance : Type*}
    {OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
      IncidencePayload : Type*}
    {OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex : Type*}
    {EventIndex ChronologyIndex EventPayload RootPayload : Type*}
    {ResidualIndex ResidualKind ResidualPayload MassPayload KernelPayload
      DenominatorPayload ProvenancePayload : Type*}
    {Parent : Type*} {parent : Parent}
    {PhysicalIndex SuccessorPayload SourceReceipt : Type*}
    {KernelValue :
      (source : SourceIdentity SourceToken) → (atParent : Parent) →
      DestinationRecord source atParent PhysicalIndex SuccessorPayload SourceReceipt
        ResidualIndex ResidualKind ResidualPayload MassPayload KernelPayload
        DenominatorPayload ProvenancePayload → Type*}
    (binding : D37CompleteDestinationBinding SourceToken SourceContext
      SourceParameters SourceProvenance OwnerToken OccurrenceToken
      GenealogyPayload OwnerProvenance OccurrencePayload ChronologyPayload
      InsertionProvenance AliasPayload IncidencePayload OwnerIndex
      OccurrenceIndex AliasIndex IncidenceIndex EventIndex ChronologyIndex
      EventPayload RootPayload ResidualIndex ResidualKind ResidualPayload
      MassPayload KernelPayload DenominatorPayload ProvenancePayload
      Parent parent PhysicalIndex SuccessorPayload SourceReceipt KernelValue)
    (index : DestinationIndex PhysicalIndex ResidualIndex) :
    KernelValue binding.binding.source.identity parent
      (d37CompleteDestinationAt binding index) :=
  binding.kernelRow.values index

def d37BoundOwnerRegistry
    {SourceToken SourceContext SourceParameters SourceProvenance : Type*}
    {OwnerToken OccurrenceToken GenealogyPayload OwnerProvenance : Type*}
    {OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
      IncidencePayload : Type*}
    {OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex : Type*}
    {EventIndex ChronologyIndex EventPayload RootPayload : Type*}
    {ResidualIndex ResidualKind ResidualPayload MassPayload KernelPayload
      DenominatorPayload ProvenancePayload : Type*}
    (binding : D37HistoryOwnerBinding SourceToken SourceContext SourceParameters
      SourceProvenance OwnerToken OccurrenceToken GenealogyPayload OwnerProvenance
      OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
      IncidencePayload OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex
      EventIndex ChronologyIndex EventPayload RootPayload ResidualIndex
      ResidualKind ResidualPayload MassPayload KernelPayload DenominatorPayload
      ProvenancePayload) :=
  binding.historyOwner.active.registry

def d37BoundResidualSpine
    {SourceToken SourceContext SourceParameters SourceProvenance : Type*}
    {OwnerToken OccurrenceToken GenealogyPayload OwnerProvenance : Type*}
    {OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
      IncidencePayload : Type*}
    {OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex : Type*}
    {EventIndex ChronologyIndex EventPayload RootPayload : Type*}
    {ResidualIndex ResidualKind ResidualPayload MassPayload KernelPayload
      DenominatorPayload ProvenancePayload : Type*}
    (binding : D37HistoryOwnerBinding SourceToken SourceContext SourceParameters
      SourceProvenance OwnerToken OccurrenceToken GenealogyPayload OwnerProvenance
      OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
      IncidencePayload OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex
      EventIndex ChronologyIndex EventPayload RootPayload ResidualIndex
      ResidualKind ResidualPayload MassPayload KernelPayload DenominatorPayload
      ProvenancePayload) :=
  binding.historyOwner.residuals



/-- Every owner is fresh at its registered first-insertion generation. -/
theorem d37OwnerFreshAtFirstGeneration
    {OwnerIndex OccurrenceIndex SourceFactor : Type*}
    {registryFirstOccurrence : OwnerIndex → OccurrenceIndex}
    {occurrenceOwner : OccurrenceIndex → OwnerIndex}
    (accounting : D37GenerationQualifiedOwnerAccounting OwnerIndex
      OccurrenceIndex SourceFactor registryFirstOccurrence occurrenceOwner)
    (owner : OwnerIndex) :
    d37FreshOwnerAtGeneration accounting
      (accounting.ownerFirstGeneration owner) owner := by
  rfl

/-- A primitive owner cannot be fresh at two different generations. -/
theorem d37OwnerFreshGenerationUnique
    {OwnerIndex OccurrenceIndex SourceFactor : Type*}
    {registryFirstOccurrence : OwnerIndex → OccurrenceIndex}
    {occurrenceOwner : OccurrenceIndex → OwnerIndex}
    (accounting : D37GenerationQualifiedOwnerAccounting OwnerIndex
      OccurrenceIndex SourceFactor registryFirstOccurrence occurrenceOwner)
    (owner : OwnerIndex) (g h : ℕ) :
    d37FreshOwnerAtGeneration accounting g owner →
    d37FreshOwnerAtGeneration accounting h owner →
    g = h := by
  intro hg hh
  exact hg.symm.trans hh

/-- The generation charge is the primitive source factor at first insertion. -/
theorem d37FirstGenerationCharge
    {OwnerIndex OccurrenceIndex SourceFactor : Type*}
    {registryFirstOccurrence : OwnerIndex → OccurrenceIndex}
    {occurrenceOwner : OccurrenceIndex → OwnerIndex}
    [Zero SourceFactor]
    (accounting : D37GenerationQualifiedOwnerAccounting OwnerIndex
      OccurrenceIndex SourceFactor registryFirstOccurrence occurrenceOwner)
    (owner : OwnerIndex) :
    accounting.generationCharge (accounting.ownerFirstGeneration owner) owner =
      accounting.sourceFactor owner :=
  accounting.generationChargeAtFirstInsertion owner

/-- Off-generation charges vanish, so the owner source factor is charged once. -/
theorem d37OffFirstGenerationChargeZero
    {OwnerIndex OccurrenceIndex SourceFactor : Type*}
    {registryFirstOccurrence : OwnerIndex → OccurrenceIndex}
    {occurrenceOwner : OccurrenceIndex → OwnerIndex}
    [Zero SourceFactor]
    (accounting : D37GenerationQualifiedOwnerAccounting OwnerIndex
      OccurrenceIndex SourceFactor registryFirstOccurrence occurrenceOwner)
    (owner : OwnerIndex) (generation : ℕ)
    (h : generation ≠ accounting.ownerFirstGeneration owner) :
    accounting.generationCharge generation owner = 0 :=
  accounting.generationChargeZeroOffFirstInsertion owner generation h

end UGSLean.D37
