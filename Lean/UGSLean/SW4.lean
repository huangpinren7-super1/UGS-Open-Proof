import Mathlib
import Mathlib.Probability.Kernel.Basic
import UGSLean.SW1
import UGSLean.A6
import UGSLean.A1
import UGSLean.A5
import UGSLean.A7
import UGSLean.SW3
import UGSLean.Source

/-!
# SW4 — all-parent/suffix source and simultaneous continuation

AnTT source: `UGS-Rattle/antt/src/SW4.antt`.
The parent/suffix law has both disintegrations over one joint source.
History/residual tags are jointly disjointified; one global earliest-root
queue and one simultaneous update generate the complete continuation row.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal ProbabilityTheory

namespace UGSLean.SW4

universe uP uS uH uR uD uC uQ uK uZ uX uV
universe uSource uMark uOwner uContext uPhase uCoord uDen uCI uCK uParentSelector uPred uGene uRestart uLaw uView uEvidence uA7Den uA7Weight uA7Coord uJoint uPath uCount uObs uBridge uA1Lift uSW1Admission uA5Fibre uA5Row

/-- All-parent/suffix source with the actual D_E fibre denominator. -/
structure SW4AllParentSuffixSource
    (Parent : Type uP) (Suffix : Type uS)
    [MeasurableSpace Parent] [MeasurableSpace Suffix] where
  admissibleParentDomain : Set Parent
  admissibleParentDomainMeasurable : MeasurableSet admissibleParentDomain
  beta0_E : Measure Parent
  beta_E : Measure Parent
  mu_M_E : Parent → Measure Suffix
  D_E : Parent → ℝ≥0∞
  Z_E : Parent → ℝ≥0∞
  Z_epsilon_F_M : Parent → ℝ≥0∞
  D_EIsActualSuffixSourceMass :
    ∀ parent, D_E parent = mu_M_E parent Set.univ
  D_EIsZ_E : ∀ parent, D_E parent = Z_E parent
  Z_EIsRootContextPartition : ∀ parent, Z_E parent = Z_epsilon_F_M parent
  D_ENonzero : ∀ parent, D_E parent ≠ 0
  D_EMeasurable : Measurable D_E
  betaEIsWeightedBeta0E : beta_E = beta0_E.withDensity D_E
  kappa_E : Kernel Parent Suffix
  kappaEIsExactParentNormalization :
    ∀ parent, kappa_E parent = (D_E parent)⁻¹ • mu_M_E parent
  kappaEMarkov : IsMarkovKernel kappa_E
  Pi_103 : Measure (Parent × Suffix)
  Pi103ParentFirstDisintegration :
    ∀ event : Set (Parent × Suffix),
      Pi_103 event =
        ∫⁻ parent, kappa_E parent {suffix | (parent,suffix) ∈ event} ∂beta_E
  Pi103Beta0TimesRawSuffixLaw :
    ∀ event : Set (Parent × Suffix),
      Pi_103 event =
        ∫⁻ parent, mu_M_E parent {suffix | (parent,suffix) ∈ event} ∂beta0_E
  suffixMarginalMeasure : Measure Suffix
  parentGivenSuffixKernel : Kernel Suffix Parent
  Pi103SuffixFirstDisintegration :
    ∀ event : Set (Parent × Suffix),
      Pi_103 event =
        ∫⁻ suffix, parentGivenSuffixKernel suffix
          {parent | (parent,suffix) ∈ event} ∂suffixMarginalMeasure
  parentGivenSuffixKernelMarkov : IsMarkovKernel parentGivenSuffixKernel

/-- Joint refinement of primary history tags and residual subtypes. -/
structure SW4HistoryResidualTotalizer
    (SourcePair : Type uP) (PrimaryTag : Type uH)
    (ResidualSubtype : Type uR) (Destination : Type uD)
    [MeasurableSpace SourcePair] [MeasurableSpace Destination]
    (primaryTag : SourcePair → PrimaryTag)
    (residualSubtype : SourcePair → ResidualSubtype)
    (jointCell : PrimaryTag → ResidualSubtype → Set SourcePair)
    (destinationMap : SourcePair → Destination) where
  primaryTagMeasurable : Measurable primaryTag
  residualSubtypeMeasurable : Measurable residualSubtype
  jointCellMeasurable :
    ∀ tag subtype, MeasurableSet (jointCell tag subtype)
  sourcePointHasExactJointTag :
    ∀ source, source ∈ jointCell (primaryTag source) (residualSubtype source)
  jointCellsPairwiseDisjoint :
    ∀ tag1 tag2 sub1 sub2, (tag1,sub1) ≠ (tag2,sub2) →
      ∀ source, source ∈ jointCell tag1 sub1 →
        source ∈ jointCell tag2 sub2 → False
  jointCellsExhaustive :
    ∀ source, ∃ tag subtype, source ∈ jointCell tag subtype
  destinationMapMeasurable : Measurable destinationMap

/-- Global first-root queue with a fixed tie order and explicit empty case. -/
structure SW4GlobalFirstRootQueue
    (Parent : Type uP) (Suffix : Type uS) (Candidate : Type uC)
    (RootQueue : Type uQ) (TieKey : Type uK)
    [MeasurableSpace (Parent × Suffix)] [MeasurableSpace Candidate]
    [MeasurableSpace RootQueue] [MeasurableSpace TieKey]
    (candidateExists : Parent × Suffix → Candidate → Prop)
    (candidateTieKey : Candidate → TieKey)
    (tiePrecedes : TieKey → TieKey → Prop)
    (rootQueue : Parent × Suffix → RootQueue)
    (queueFirstCandidate : RootQueue → Option Candidate) where
  candidateExistsMeasurable :
    ∀ pair, MeasurableSet {candidate | candidateExists pair candidate}
  candidateTieKeyMeasurable : Measurable candidateTieKey
  rootQueueMeasurable : Measurable rootQueue
  queueFirstCandidateMeasurable : Measurable queueFirstCandidate
  chosenCandidateIsReal :
    ∀ pair candidate,
      queueFirstCandidate (rootQueue pair) = some candidate →
        candidateExists pair candidate
  chosenCandidateIsEarliest :
    ∀ pair candidate,
      queueFirstCandidate (rootQueue pair) = some candidate →
      ∀ other, candidateExists pair other →
        ¬ tiePrecedes (candidateTieKey other) (candidateTieKey candidate)
  emptyQueueMeansNoCandidate :
    ∀ pair,
      queueFirstCandidate (rootQueue pair) = none ↔
        ¬ ∃ candidate, candidateExists pair candidate

/-- One simultaneous update; the next queue is rebuilt from the updated state. -/
structure SW4SimultaneousParentSuffixUpdate
    (Parent : Type uP) (Suffix : Type uS) (RootQueue : Type uQ)
    (PrimitiveMark : Type uZ) (CompleteState : Type uX)
    [MeasurableSpace Parent] [MeasurableSpace Suffix]
    [MeasurableSpace RootQueue] [MeasurableSpace PrimitiveMark]
    [MeasurableSpace CompleteState] where
  globalQueue : Parent × Suffix → RootQueue
  globalQueueMeasurable : Measurable globalQueue
  simultaneousUpdate :
    Parent × Suffix × RootQueue × PrimitiveMark → CompleteState × RootQueue
  simultaneousUpdateMeasurable : Measurable simultaneousUpdate
  nextParent : CompleteState → Parent
  nextSuffix : CompleteState → Suffix
  nextParentMeasurable : Measurable nextParent
  nextSuffixMeasurable : Measurable nextSuffix
  nextStateProjection :
    Parent × Suffix × RootQueue × PrimitiveMark → CompleteState
  nextQueueProjection :
    Parent × Suffix × RootQueue × PrimitiveMark → RootQueue
  nextQueueIsRebuiltFromUpdatedParentSuffix :
    ∀ parent suffix mark,
      nextQueueProjection (parent,suffix,globalQueue (parent,suffix),mark) =
        globalQueue
          (nextParent (nextStateProjection
            (parent,suffix,globalQueue (parent,suffix),mark)),
           nextSuffix (nextStateProjection
            (parent,suffix,globalQueue (parent,suffix),mark)))

/-- Complete physical-plus-residual continuation under one primitive entrance. -/
structure SW4AllParentCompleteContinuation
    (Parent : Type uP) (Suffix : Type uS) (PrimitiveMark : Type uZ)
    (Destination : Type uD) (Observation : Type uV)
    (RootQueue : Type uQ) (Candidate : Type uC) (TieKey : Type uK)
    (CompleteState : Type uX)
    [MeasurableSpace (Parent × Suffix)] [MeasurableSpace PrimitiveMark]
    [MeasurableSpace Destination] [MeasurableSpace Observation]
    (source : SW4AllParentSuffixSource Parent Suffix)
    (candidateExists : Parent × Suffix → Candidate → Prop)
    (candidateTieKey : Candidate → TieKey)
    (tiePrecedes : TieKey → TieKey → Prop)
    (rootQueue : Parent × Suffix → RootQueue)
    (queueFirstCandidate : RootQueue → Option Candidate)
    (queue : SW4GlobalFirstRootQueue Parent Suffix Candidate RootQueue TieKey
      candidateExists candidateTieKey tiePrecedes rootQueue queueFirstCandidate)
    (update : SW4SimultaneousParentSuffixUpdate Parent Suffix RootQueue
      PrimitiveMark CompleteState) where
  internalObservation : Parent × Suffix → Observation
  primitiveEntrance : Kernel Observation PrimitiveMark
  primitiveEntranceMarkov : IsMarkovKernel primitiveEntrance
  destinationOfUpdatedState : CompleteState → Destination
  destinationOfUpdatedStateMeasurable : Measurable destinationOfUpdatedState
  globalDestinationMap : Parent × Suffix × PrimitiveMark → Destination
  globalDestinationMapMeasurable : Measurable globalDestinationMap
  globalMapUsesOneQueueAndOneUpdate :
    ∀ parent suffix mark,
      globalDestinationMap (parent,suffix,mark) =
        destinationOfUpdatedState
          (update.nextStateProjection
            (parent,suffix,queue.rootQueue (parent,suffix),mark))
  actualPhysicalSuccessorReceipt : Parent × Suffix × PrimitiveMark → Prop
  physicalDestinationMap :
    (s : Parent × Suffix × PrimitiveMark) →
      actualPhysicalSuccessorReceipt s → Destination
  residualDestinationMap : Parent × Suffix × PrimitiveMark → Destination
  completeMapIsPhysicalOnReceipt :
    ∀ s h, globalDestinationMap s = physicalDestinationMap s h
  completeMapIsTypedResidualWithoutReceipt :
    ∀ s, ¬ actualPhysicalSuccessorReceipt s →
      globalDestinationMap s = residualDestinationMap s
  completeContinuationKernel : Kernel (Parent × Suffix) Destination
  continuationKernelIsPrimitivePushforward :
    ∀ state,
      completeContinuationKernel state =
        Measure.map (fun mark => globalDestinationMap (state.1,state.2,mark))
          (primitiveEntrance (internalObservation state))
  completeContinuationKernelMarkov : IsMarkovKernel completeContinuationKernel


/-- Countable A6 path receiving over the same all-parent/suffix Pi_103 law. -/
structure SW4ParentSuffixA6PathReceiving
    (Parent : Type uP) (Suffix : Type uS)
    (SourceToken : Type uSource) (sourceIdentity : SourceIdentity SourceToken)
    (Path : ℕ → Type uX) (CountablePath : Type uV)
    [MeasurableSpace Parent] [MeasurableSpace Suffix]
    [∀ n, MeasurableSpace (Path n)] [MeasurableSpace CountablePath]
    (source : SW4AllParentSuffixSource Parent Suffix)
    (pathSystem : A6FiniteStagePathSystem (fun _ => Parent × Suffix) Path)
    (initialPathMap : Parent × Suffix → Path 0)
    (initialPathMapMeasurable : Measurable initialPathMap) where
  sourceIdentityOfParentSuffix : Parent × Suffix → SourceIdentity SourceToken
  sourceIdentityOfParentSuffixIsFixed :
    ∀ pair, sourceIdentityOfParentSuffix pair = sourceIdentity
  sourceIdentityOfInitialPath : Path 0 → SourceIdentity SourceToken
  initialPathPreservesParentSuffixIdentity :
    ∀ pair,
      sourceIdentityOfInitialPath (initialPathMap pair) =
        sourceIdentityOfParentSuffix pair
  initialPathLawIsPi103 :
    pathSystem.initialCompletePathMeasure =
      Measure.map initialPathMap source.Pi_103
  countablePathExtension :
    A6CountablePathExtension Path CountablePath pathSystem.finitePathLaw
  countablePathExtensionUsesSameFinitePathLaws :
    ∀ n,
      Measure.map (countablePathExtension.countablePrefixProjection n)
        countablePathExtension.countablePathMeasure =
        pathSystem.finitePathLaw n
  sourceIdentityOfCountablePath : CountablePath → SourceIdentity SourceToken
  countablePathIdentityIsInitialPrefix :
    ∀ path,
      sourceIdentityOfCountablePath path =
        sourceIdentityOfInitialPath
          (countablePathExtension.countablePrefixProjection 0 path)
  parentSuffixSourceIdentityRetained :
    ∀ path, sourceIdentityOfCountablePath path = sourceIdentity
  countablePathExtensionIsSameInitialSource :
    countablePathExtension.countablePathMeasure Set.univ = 1


/-- The exact A1 marked-source carrier used by the SW4 shared path
composition. Parent data is the actual initial D37 state coordinate. -/
abbrev SW4A1MarkedSourceRecord
    (SourceToken : Type uSource) (source : UGSLean.Source.SourceIdentity SourceToken)
    (MarkPayload : Type uMark) (OwnerProvenance : Type uOwner)
    (ContextPayload : Type uContext) (PhaseSpaceFibre : Type uPhase)
    (SourceCoordinateFibre : Type uCoord) (DenominatorPayload : Type uDen)
    (State : ℕ → Type uX) :=
  UGSLean.A1.A1MarkedSourceRecord SourceToken source
    UGSLean.A0.A0GrandCanonicalSpace MarkPayload OwnerProvenance
    (State 0) ContextPayload PhaseSpaceFibre SourceCoordinateFibre
    DenominatorPayload

/-- One parent-indexed A1/SW1/A5/A7/A6 composition. Every object is
parameterized by the same marked-source lift, the same SW1 admission, the
same A5 parent fibre, the same A5 complete row, and the same SW3 stage
kernels. The selected parent changes only the actual source slice and its
initial path law; it does not select a new source or a new transition row. -/
structure SW4A1A5A6SharedContextPathComposition
    {SourceToken : Type uSource}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    {MarkPayload : Type uMark} {OwnerProvenance : Type uOwner}
    {ContextPayload : Type uContext} {PhaseSpaceFibre : Type uPhase}
    {SourceCoordinateFibre : Type uCoord} {DenominatorPayload : Type uDen}
    {epsilon : ℝ≥0} {hepsilon : epsilon ≠ 0}
    {primitiveSource : UGSLean.A0.A0OriginalSourceDatum}
    (ContextIndex : Type uCI) (ContextKind : Type uCK)
    (ParentSelector : Type uParentSelector)
    (PartitionPredicate : Type uPred) (GraftGenealogy : Type uGene)
    (RestartSuffixView : Type uRestart) (SourceLawConvention : Type uLaw)
    (ContextView : ContextIndex → Type uView)
    (RelationEvidence : ContextIndex → Type uEvidence)
    (A7DenominatorPayload : Type uA7Den)
    (A7WeightPayload : Type uA7Weight)
    (A7CoordinatePayload : Type uA7Coord)
    (State : ℕ → Type uX) (Path : ℕ → Type uPath)
    (CountablePath : Type uCount) (Observation : ℕ → Type uObs)
    (PrimitiveMark : ℕ → Type uMark) (JointFlagSignature : Type uJoint)
    (context : ContextIndex)
    [MeasurableSpace (State 0)]
    [MeasurableSpace
      (SW4A1MarkedSourceRecord SourceToken source MarkPayload OwnerProvenance
        ContextPayload PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload
        State)]
    [MeasurableSpace (ContextView context)]
    [MeasurableSpace ContextIndex]
    [∀ c, MeasurableSpace (ContextView c)]
    [MeasurableSpace (State 1)]
    [MeasurableSpace JointFlagSignature]
    [∀ n, MeasurableSpace (State n)]
    [∀ n, MeasurableSpace (Path n)]
    [∀ n, MeasurableSpace (Observation n)]
    [∀ n, MeasurableSpace (PrimitiveMark n)]
    [MeasurableSpace CountablePath]
    (lift : UGSLean.A1.A1CanonicalMarkedSourceLift
      SourceToken source MarkPayload OwnerProvenance (State 0)
      ContextPayload PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload
      epsilon hepsilon primitiveSource)
    (contextAdmission : UGSLean.SW1.SW1GlobalMCFAdmission
      (SW4A1MarkedSourceRecord SourceToken source MarkPayload OwnerProvenance
        ContextPayload PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload
        State)
      ContextIndex SourceToken source ContextKind ParentSelector
      PartitionPredicate GraftGenealogy RestartSuffixView SourceLawConvention
      ContextView RelationEvidence lift.marked_source_measure)
    (parent : State 0)
    (parentFibreDomain : State 0 →
      Set (SW4A1MarkedSourceRecord SourceToken source MarkPayload OwnerProvenance
        ContextPayload PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload
        State))
    (parentFibre : UGSLean.A5.A5ActualParentSourceFibre
      (State 0)
      (SW4A1MarkedSourceRecord SourceToken source MarkPayload OwnerProvenance
        ContextPayload PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload
        State))
    (a7ContextFibre : UGSLean.A7.A7CanonicalContextFibre
      (SW4A1MarkedSourceRecord SourceToken source MarkPayload OwnerProvenance
        ContextPayload PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload
        State)
      (ContextView context) (State 0) A7DenominatorPayload
      A7WeightPayload A7CoordinatePayload lift.marked_source_measure)
    (completeRow : UGSLean.A5.A5CompleteStageProbabilityRow
      (State 0)
      (SW4A1MarkedSourceRecord SourceToken source MarkPayload OwnerProvenance
        ContextPayload PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload
        State)
      (State 1) JointFlagSignature parentFibre)
    (pathSystem : UGSLean.A6.A6FiniteStagePathSystem State Path)
    (sw3StageKernel : (n : ℕ) →
      UGSLean.SW3.SW3WholeBCompleteKernel
        (State n) (Observation n) (PrimitiveMark n) (State (n + 1)))
    (countableExtension : UGSLean.A6.A6CountablePathExtension
      Path CountablePath pathSystem.finitePathLaw)
    (sourceToInitialPath :
      SW4A1MarkedSourceRecord SourceToken source MarkPayload OwnerProvenance
        ContextPayload PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload
        State → Path 0)
    (sourceToInitialPathMeasurable : Measurable sourceToInitialPath) where

  selectedParentIsTheActualA1ParentCoordinate :
    ∀ record ∈ parentFibreDomain parent, record.parentData = parent

  parentFibreDomainIsTheExactA1ParentPreimage :
    ∀ p, parentFibreDomain p = {record | record.parentData = p}

  parentFibreDomainMeasurable :
    ∀ p, MeasurableSet (parentFibreDomain p)

  A7UsesTheSameSW1WeightedSource :
    a7ContextFibre.weightedSourceRestriction =
      (contextAdmission.contextSourceMeasure context).weightedMotherMeasure

  A7UsesTheSameSW1ContextMeasure :
    a7ContextFibre.contextSourceMeasure =
      (contextAdmission.contextSourceMeasure context).contextMeasure

  A7UsesTheSameSW1ContextDomain :
    a7ContextFibre.contextSourceDomain =
      (contextAdmission.contextSourceMeasure context).sourceDomain

  A7UsesTheSameSW1SourceWeight :
    a7ContextFibre.sourceNativeWeight =
      (contextAdmission.contextSourceMeasure context).sourceWeight

  A7UsesTheSameSW1ContextEvaluation :
    a7ContextFibre.coordinateMap = contextAdmission.contextEvaluation context

  A7UsesTheSameParentFibreDomain :
    ∀ p, a7ContextFibre.parentFibreSourceDomain p = parentFibreDomain p

  A7ParentFibreIsThePushforwardOfTheSameA5Fibre :
    ∀ p,
      a7ContextFibre.contextParentFibreMeasure p =
        Measure.map (contextAdmission.contextEvaluation context)
          (parentFibre.originalParentFibre p)

  A7ParentDenominatorIsTheSameA5FibreMass :
    ∀ p,
      a7ContextFibre.denominatorValue (a7ContextFibre.contextDenominator p) =
        parentFibre.actualParentDenominator p

  A5ParentFibreIsTheExactSW1WeightedSlice :
    ∀ p, parentFibre.originalParentFibre p =
      Measure.restrict
        (contextAdmission.contextSourceMeasure context).weightedMotherMeasure
        (parentFibreDomain p)

  A5DenominatorIsTheExactParentFibreMass :
    ∀ p, parentFibre.actualParentDenominator p =
      parentFibre.originalParentFibre p Set.univ

  A6InitialPathLawUsesThisActualA5ParentFibre :
    pathSystem.initialCompletePathMeasure =
      Measure.map sourceToInitialPath
        (parentFibre.normalizedParentSourceMeasure parent)

  A5AndA6UseTheSameInitialCompleteRow :
    pathSystem.completeStageKernel 0 = completeRow.completeStageKernel

  EveryA6StageUsesTheSameSW3WholeBKernel :
    ∀ n, pathSystem.completeStageKernel n =
      (sw3StageKernel n).completeKernel

  CountableExtensionUsesTheSameFinitePathLaws :
    ∀ n,
      Measure.map (countableExtension.countablePrefixProjection n)
        countableExtension.countablePathMeasure = pathSystem.finitePathLaw n

/-- A parent-indexed dependent family whose members are exactly the
A1/SW1/A5/A7/A6 compositions above. The source lift, SW1 admission, A5 fibre,
A5 complete row, A7 context fibre, and SW3 stage kernels are common inputs;
only each parent's finite path laws and countable extension are indexed. -/
abbrev SW4A1A5A6SharedContextPathFamily
    {SourceToken : Type uSource}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    {MarkPayload : Type uMark} {OwnerProvenance : Type uOwner}
    {ContextPayload : Type uContext} {PhaseSpaceFibre : Type uPhase}
    {SourceCoordinateFibre : Type uCoord} {DenominatorPayload : Type uDen}
    {epsilon : ℝ≥0} {hepsilon : epsilon ≠ 0}
    {primitiveSource : UGSLean.A0.A0OriginalSourceDatum}
    (ContextIndex : Type uCI) (ContextKind : Type uCK)
    (ParentSelector : Type uParentSelector)
    (PartitionPredicate : Type uPred) (GraftGenealogy : Type uGene)
    (RestartSuffixView : Type uRestart) (SourceLawConvention : Type uLaw)
    (ContextView : ContextIndex → Type uView)
    (RelationEvidence : ContextIndex → Type uEvidence)
    (A7DenominatorPayload : Type uA7Den)
    (A7WeightPayload : Type uA7Weight)
    (A7CoordinatePayload : Type uA7Coord)
    (State : ℕ → Type uX) (Path : ℕ → Type uPath)
    (CountablePath : Type uCount) (Observation : ℕ → Type uObs)
    (PrimitiveMark : ℕ → Type uMark) (JointFlagSignature : Type uJoint)
    (context : ContextIndex)
    [MeasurableSpace (State 0)]
    [MeasurableSpace
      (SW4A1MarkedSourceRecord SourceToken source MarkPayload OwnerProvenance
        ContextPayload PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload
        State)]
    [MeasurableSpace (ContextView context)]
    [MeasurableSpace ContextIndex]
    [∀ c, MeasurableSpace (ContextView c)]
    [MeasurableSpace (State 1)]
    [MeasurableSpace JointFlagSignature]
    [∀ n, MeasurableSpace (State n)]
    [∀ n, MeasurableSpace (Path n)]
    [∀ n, MeasurableSpace (Observation n)]
    [∀ n, MeasurableSpace (PrimitiveMark n)]
    [MeasurableSpace CountablePath]
    (lift : UGSLean.A1.A1CanonicalMarkedSourceLift
      SourceToken source MarkPayload OwnerProvenance (State 0)
      ContextPayload PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload
      epsilon hepsilon primitiveSource)
    (contextAdmission : UGSLean.SW1.SW1GlobalMCFAdmission
      (SW4A1MarkedSourceRecord SourceToken source MarkPayload OwnerProvenance
        ContextPayload PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload
        State)
      ContextIndex SourceToken source ContextKind ParentSelector
      PartitionPredicate GraftGenealogy RestartSuffixView SourceLawConvention
      ContextView RelationEvidence lift.marked_source_measure)
    (parentFibreDomain : State 0 →
      Set (SW4A1MarkedSourceRecord SourceToken source MarkPayload OwnerProvenance
        ContextPayload PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload
        State))
    (parentFibre : UGSLean.A5.A5ActualParentSourceFibre
      (State 0)
      (SW4A1MarkedSourceRecord SourceToken source MarkPayload OwnerProvenance
        ContextPayload PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload
        State))
    (a7ContextFibre : UGSLean.A7.A7CanonicalContextFibre
      (SW4A1MarkedSourceRecord SourceToken source MarkPayload OwnerProvenance
        ContextPayload PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload
        State)
      (ContextView context) (State 0) A7DenominatorPayload
      A7WeightPayload A7CoordinatePayload lift.marked_source_measure)
    (completeRow : UGSLean.A5.A5CompleteStageProbabilityRow
      (State 0)
      (SW4A1MarkedSourceRecord SourceToken source MarkPayload OwnerProvenance
        ContextPayload PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload
        State)
      (State 1) JointFlagSignature parentFibre)
    (sw3StageKernel : (n : ℕ) →
      UGSLean.SW3.SW3WholeBCompleteKernel
        (State n) (Observation n) (PrimitiveMark n) (State (n + 1)))
    (pathSystemAt : (parent : State 0) →
      UGSLean.A6.A6FiniteStagePathSystem State Path)
    (countableExtensionAt : (parent : State 0) →
      UGSLean.A6.A6CountablePathExtension Path CountablePath
        (pathSystemAt parent).finitePathLaw)
    (sourceToInitialPath :
      SW4A1MarkedSourceRecord SourceToken source MarkPayload OwnerProvenance
        ContextPayload PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload
        State → Path 0)
    (sourceToInitialPathMeasurable : Measurable sourceToInitialPath) :=
  fun parent =>
    SW4A1A5A6SharedContextPathComposition
      ContextIndex ContextKind ParentSelector PartitionPredicate GraftGenealogy
      RestartSuffixView SourceLawConvention ContextView RelationEvidence
      A7DenominatorPayload A7WeightPayload A7CoordinatePayload
      State Path CountablePath Observation PrimitiveMark JointFlagSignature
      context lift contextAdmission parent parentFibreDomain parentFibre
      a7ContextFibre completeRow (pathSystemAt parent) sw3StageKernel
      (countableExtensionAt parent) sourceToInitialPath
      sourceToInitialPathMeasurable


/-- Global all-parent receiving for the concrete dependent SW4 path family.
Unlike a free SharedPathAt parameter, the path family is fixed by the same
A1 lift, SW1 admission, A5 parent fibre and complete row, A7 context fibre,
and SW3 stage kernels. Its global finite and countable laws are the normalized
beta_E mixtures of those parent-indexed path laws. -/
structure SW4A1A5A6AllParentPathReceiving
    {SourceToken : Type uSource}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    {MarkPayload : Type uMark} {OwnerProvenance : Type uOwner}
    {ContextPayload : Type uContext} {PhaseSpaceFibre : Type uPhase}
    {SourceCoordinateFibre : Type uCoord} {DenominatorPayload : Type uDen}
    {epsilon : ℝ≥0} {hepsilon : epsilon ≠ 0}
    {primitiveSource : UGSLean.A0.A0OriginalSourceDatum}
    (ContextIndex : Type uCI) (ContextKind : Type uCK)
    (ParentSelector : Type uParentSelector)
    (PartitionPredicate : Type uPred) (GraftGenealogy : Type uGene)
    (RestartSuffixView : Type uRestart) (SourceLawConvention : Type uLaw)
    (ContextView : ContextIndex → Type uView)
    (RelationEvidence : ContextIndex → Type uEvidence)
    (A7DenominatorPayload : Type uA7Den)
    (A7WeightPayload : Type uA7Weight)
    (A7CoordinatePayload : Type uA7Coord)
    (State : ℕ → Type uX) (Path : ℕ → Type uPath)
    (CountablePath : Type uCount) (Observation : ℕ → Type uObs)
    (PrimitiveMark : ℕ → Type uMark) (JointFlagSignature : Type uJoint)
    (Suffix : Type uS) (context : ContextIndex)
    [MeasurableSpace (State 0)] [MeasurableSpace Suffix]
    [MeasurableSpace
      (SW4A1MarkedSourceRecord SourceToken source MarkPayload OwnerProvenance
        ContextPayload PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload
        State)]
    [MeasurableSpace (ContextView context)]
    [MeasurableSpace ContextIndex]
    [∀ c, MeasurableSpace (ContextView c)]
    [MeasurableSpace (State 1)]
    [MeasurableSpace JointFlagSignature]
    [∀ n, MeasurableSpace (State n)]
    [∀ n, MeasurableSpace (Path n)]
    [∀ n, MeasurableSpace (Observation n)]
    [∀ n, MeasurableSpace (PrimitiveMark n)]
    [MeasurableSpace CountablePath]
    (lift : UGSLean.A1.A1CanonicalMarkedSourceLift
      SourceToken source MarkPayload OwnerProvenance (State 0)
      ContextPayload PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload
      epsilon hepsilon primitiveSource)
    (contextAdmission : UGSLean.SW1.SW1GlobalMCFAdmission
      (SW4A1MarkedSourceRecord SourceToken source MarkPayload OwnerProvenance
        ContextPayload PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload
        State)
      ContextIndex SourceToken source ContextKind ParentSelector
      PartitionPredicate GraftGenealogy RestartSuffixView SourceLawConvention
      ContextView RelationEvidence lift.marked_source_measure)
    (parentFibreDomain : State 0 →
      Set (SW4A1MarkedSourceRecord SourceToken source MarkPayload OwnerProvenance
        ContextPayload PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload
        State))
    (parentFibre : UGSLean.A5.A5ActualParentSourceFibre
      (State 0)
      (SW4A1MarkedSourceRecord SourceToken source MarkPayload OwnerProvenance
        ContextPayload PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload
        State))
    (a7ContextFibre : UGSLean.A7.A7CanonicalContextFibre
      (SW4A1MarkedSourceRecord SourceToken source MarkPayload OwnerProvenance
        ContextPayload PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload
        State)
      (ContextView context) (State 0) A7DenominatorPayload
      A7WeightPayload A7CoordinatePayload lift.marked_source_measure)
    (completeRow : UGSLean.A5.A5CompleteStageProbabilityRow
      (State 0)
      (SW4A1MarkedSourceRecord SourceToken source MarkPayload OwnerProvenance
        ContextPayload PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload
        State)
      (State 1) JointFlagSignature parentFibre)
    (sw3StageKernel : (n : ℕ) →
      UGSLean.SW3.SW3WholeBCompleteKernel
        (State n) (Observation n) (PrimitiveMark n) (State (n + 1)))
    (pathSystemAt : (parent : State 0) →
      UGSLean.A6.A6FiniteStagePathSystem State Path)
    (countableExtensionAt : (parent : State 0) →
      UGSLean.A6.A6CountablePathExtension Path CountablePath
        (pathSystemAt parent).finitePathLaw)
    (sourceToInitialPath :
      SW4A1MarkedSourceRecord SourceToken source MarkPayload OwnerProvenance
        ContextPayload PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload
        State → Path 0)
    (sourceToInitialPathMeasurable : Measurable sourceToInitialPath)
    (sharedPathAt :
      SW4A1A5A6SharedContextPathFamily
        ContextIndex ContextKind ParentSelector PartitionPredicate GraftGenealogy
        RestartSuffixView SourceLawConvention ContextView RelationEvidence
        A7DenominatorPayload A7WeightPayload A7CoordinatePayload
        State Path CountablePath Observation PrimitiveMark JointFlagSignature
        context lift contextAdmission parentFibreDomain parentFibre
        a7ContextFibre completeRow sw3StageKernel pathSystemAt
        countableExtensionAt sourceToInitialPath sourceToInitialPathMeasurable)
    (allParentSource : SW4AllParentSuffixSource (State 0) Suffix)
    (weightedA1SourceMeasure : Measure
      (SW4A1MarkedSourceRecord SourceToken source MarkPayload OwnerProvenance
        ContextPayload PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload
        State))
    (parentProjection :
      SW4A1MarkedSourceRecord SourceToken source MarkPayload OwnerProvenance
        ContextPayload PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload
        State → State 0)
    (D_parent_suffix : ℝ≥0∞)
    (globalPathSystem : UGSLean.A6.A6FiniteStagePathSystem State Path)
    (globalCountableExtension : UGSLean.A6.A6CountablePathExtension
      Path CountablePath globalPathSystem.finitePathLaw) where

  weightedA1SourceMeasureIsTheSameA1Lift :
    weightedA1SourceMeasure = lift.marked_source_measure

  parentProjectionIsTheA1ParentCoordinate :
    parentProjection = fun record => record.parentData

  betaEIsTheSameA1ParentPushforward :
    Measure.map parentProjection weightedA1SourceMeasure =
      allParentSource.beta_E

  DParentSuffixIsTheActualBetaEMass :
    D_parent_suffix = allParentSource.beta_E Set.univ

  DParentSuffixIsTheSameWeightedA1SourceMass :
    D_parent_suffix = weightedA1SourceMeasure Set.univ

  DParentSuffixIsNonzero :
    D_parent_suffix ≠ 0

  GlobalA6UsesTheSameSW3WholeBStageKernels :
    ∀ n, globalPathSystem.completeStageKernel n =
      (sw3StageKernel n).completeKernel

  GlobalFinitePathLawIsTheExactAllParentMixture :
    ∀ n event,
      globalPathSystem.finitePathLaw n event =
        ∫⁻ parent,
          (sharedPathAt parent).pathSystem.finitePathLaw n event
          ∂(D_parent_suffix⁻¹ • allParentSource.beta_E)

  GlobalCountablePathMeasureIsTheExactAllParentMixture :
    ∀ event,
      globalCountableExtension.countablePathMeasure event =
        ∫⁻ parent,
          (sharedPathAt parent).countableExtension.countablePathMeasure event
          ∂(D_parent_suffix⁻¹ • allParentSource.beta_E)

  GlobalCountableExtensionHasTheSameFiniteMarginals :
    ∀ n,
      Measure.map (globalCountableExtension.countablePrefixProjection n)
        globalCountableExtension.countablePathMeasure =
        globalPathSystem.finitePathLaw


end UGSLean.SW4
