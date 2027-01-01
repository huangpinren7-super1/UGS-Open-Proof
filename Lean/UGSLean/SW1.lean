import Mathlib
import Mathlib.Probability.Kernel.Basic
import UGSLean.Source
import UGSLean.A0
import UGSLean.A1
import UGSLean.UGSCore

/-!
# SW1 — global MCF admission by one primitive source weave

AnTT source: `UGS-Rattle/antt/src/SW1.antt`.
All finite views are read from one complete generated state after one
observation-conditioned primitive draw. Context weights, source restrictions,
and denominators remain context-indexed.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal ProbabilityTheory

namespace UGSLean.SW1

open UGSLean.Source

universe uΩ uX uP uQ uG uR uL uK uC uS uE uO uZ uF uV uH uD

structure SW1ContextDescriptor
    (ContextKind : Type uK) (ParentSelector : Type uP)
    (PartitionPredicate : Type uQ) (GraftGenealogy : Type uG)
    (RestartSuffixView : Type uR) (SourceLawConvention : Type uL) where
  contextKind : ContextKind
  parentSelector : ParentSelector
  partitionPredicate : PartitionPredicate
  birthDepth : ℕ
  graftGenealogy : GraftGenealogy
  restartSuffixView : RestartSuffixView
  sourceLawConvention : SourceLawConvention

inductive SW1ContextRelationKind
  | borelStateView
  | genuineR1SameSourceRepresentation
  | R2DisjointMotherSourceRestriction
  | R3ParentDependentDirectedExtension
  | typedResidualContextView
  deriving DecidableEq, Repr

/-- Exact weighted restriction and pushforward defining one context measure. -/
structure SW1WeightedContextMeasure
    (MotherSource : Type uΩ) (ContextView : Type uX)
    [MeasurableSpace MotherSource] [MeasurableSpace ContextView]
    (motherMeasure : Measure MotherSource) where
  sourceDomain : Set MotherSource
  sourceDomainMeasurable : MeasurableSet sourceDomain
  sourceWeight : MotherSource → ℝ≥0∞
  sourceWeightMeasurable : Measurable sourceWeight
  weightedMotherMeasure : Measure MotherSource
  weightedMotherMeasureIsExactRestriction :
    weightedMotherMeasure =
      (Measure.restrict motherMeasure sourceDomain).withDensity sourceWeight
  contextEvaluation : MotherSource → ContextView
  contextEvaluationMeasurable : Measurable contextEvaluation
  contextMeasure : Measure ContextView
  contextMeasureIsExactPushforward :
    contextMeasure = Measure.map contextEvaluation weightedMotherMeasure
  contextDenominator : ℝ≥0∞
  contextDenominatorIsItsTotalMass :
    contextDenominator = contextMeasure Set.univ

/-- One complete-state draw produces all finite views simultaneously. -/
structure SW1FinitePrimitiveWeave
    (CompleteState : Type uS) (ObservationValue : Type uO)
    (PrimitiveMark : Type uZ) (FiniteViewFamily : Type uF)
    (ViewFamily : FiniteViewFamily → Type uV)
    (FiniteInclusion : FiniteViewFamily → FiniteViewFamily → Type uH)
    [MeasurableSpace CompleteState] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark]
    [∀ f, MeasurableSpace (ViewFamily f)] where
  observation : CompleteState → ObservationValue
  observationMeasurable : Measurable observation
  primitiveEntrance : Kernel ObservationValue PrimitiveMark
  primitiveEntranceMarkov : IsMarkovKernel primitiveEntrance
  primitiveDrawKernel : Kernel CompleteState PrimitiveMark
  primitiveDrawKernelIsObservationEntrance :
    primitiveDrawKernel =
      UGSLean.UGSCore.endogenousSourceEntranceKernel
        observation observationMeasurable primitiveEntrance
  primitiveDrawKernelMarkov : IsMarkovKernel primitiveDrawKernel
  completeConstructor : CompleteState × PrimitiveMark → CompleteState
  completeConstructorMeasurable : Measurable completeConstructor
  completeStateView : (f : FiniteViewFamily) → CompleteState → ViewFamily f
  completeStateViewMeasurable : ∀ f, Measurable (completeStateView f)
  jointView : (f : FiniteViewFamily) → CompleteState × PrimitiveMark → ViewFamily f
  jointViewIsViewOfOneGeneratedState :
    ∀ f state mark,
      jointView f (state,mark) =
        completeStateView f (completeConstructor (state,mark))
  jointViewMeasurable : ∀ f, Measurable (jointView f)
  restrictFiniteView :
    (small large : FiniteViewFamily) →
      FiniteInclusion small large → ViewFamily large → ViewFamily small
  jointViewRestrictionNaturality :
    ∀ small large (h : FiniteInclusion small large) state mark,
      restrictFiniteView small large h (jointView large (state,mark)) =
        jointView small (state,mark)
  finiteJointMeasure : (f : FiniteViewFamily) → CompleteState → Measure (ViewFamily f)
  finiteJointMeasureIsOneDrawPushforward :
    ∀ f state,
      finiteJointMeasure f state =
        Measure.map (fun mark => jointView f (state,mark))
          (primitiveDrawKernel state)
  finiteJointMeasureProjective :
    ∀ small large (h : FiniteInclusion small large) state,
      Measure.map (restrictFiniteView small large h) (finiteJointMeasure large state) =
        finiteJointMeasure small state

/-- All context descriptors evaluate on one mother source and preserve identity. -/
structure SW1GlobalMCFAdmission
    (MotherSource : Type uΩ) (ContextIndex : Type uC)
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (ContextKind : Type uK) (ParentSelector : Type uP)
    (PartitionPredicate : Type uQ) (GraftGenealogy : Type uG)
    (RestartSuffixView : Type uR) (SourceLawConvention : Type uL)
    (ContextView : ContextIndex → Type uV)
    (RelationEvidence : ContextIndex → Type uE)
    [MeasurableSpace MotherSource] [MeasurableSpace ContextIndex]
    [∀ c, MeasurableSpace (ContextView c)]
    (motherMeasure : Measure MotherSource) where
  descriptor : ContextIndex →
    SW1ContextDescriptor ContextKind ParentSelector PartitionPredicate
      GraftGenealogy RestartSuffixView SourceLawConvention
  contextEvaluation : (c : ContextIndex) → MotherSource → ContextView c
  contextEvaluationMeasurable : ∀ c, Measurable (contextEvaluation c)
  contextSourceMeasure :
    (c : ContextIndex) → SW1WeightedContextMeasure MotherSource
      (ContextView c) motherMeasure
  contextSourceMeasureUsesDeclaredEvaluation :
    ∀ c, (contextSourceMeasure c).contextEvaluation = contextEvaluation c
  contextRelationKind : ContextIndex → SW1ContextRelationKind
  contextRelationEvidence : (c : ContextIndex) → RelationEvidence c
  contextSourceIdentity :
    (c : ContextIndex) → ContextView c → SourceIdentity SourceToken
  contextEvaluationPreservesSourceIdentity :
    ∀ c omega, contextSourceIdentity c (contextEvaluation c omega) = source

/-- Explicit countable determining family; the full context space need not be countable. -/
structure SW1CountableDeterminingContexts
    (ContextIndex : Type uC) (DeterminingEvidence : Type uD) where
  determiningContext : ℕ → ContextIndex
  determiningEvidence : DeterminingEvidence

/-- Actual parent-dependent directed R3 source law, including subrow domain. -/
structure SW1R3ConditionalSourceMeasure
    (Parent : Type uP) (Child : Type uZ)
    [MeasurableSpace Parent] [MeasurableSpace Child] where
  parentSourceMeasure : Measure Parent
  Q3ConditionalKernel : Kernel Parent Child
  Q3SourceDomain : Parent → Set Child
  Q3SourceDomainMeasurable : ∀ parent, MeasurableSet (Q3SourceDomain parent)
  Q3SubrowMassAtMostOne :
    ∀ parent, Q3ConditionalKernel parent (Q3SourceDomain parent) ≤ 1
  admittedParent : Parent → Prop
  D3Value : Parent → ℝ≥0∞
  D3IsActualParentSourceDenominator :
    ∀ parent, D3Value parent = Q3ConditionalKernel parent (Q3SourceDomain parent)
  D3IsNonzeroOnAdmittedParent : ∀ parent, admittedParent parent → D3Value parent ≠ 0
  nu3SourceMeasure : Measure (Parent × Child)
  nu3IsParentKernelDisintegration :
    ∀ event : Set (Parent × Child),
      nu3SourceMeasure event =
        ∫⁻ parent, Q3ConditionalKernel parent
          {child | (parent,child) ∈ event} ∂parentSourceMeasure

/-- Receiver tying an SW1 context to the same original R3 joint measure. -/
structure SW1R3ContextMeasureBridge
    (MotherSource : Type uΩ) (Parent : Type uP) (Child : Type uZ)
    [MeasurableSpace MotherSource] [MeasurableSpace Parent]
    [MeasurableSpace Child]
    (motherMeasure : Measure MotherSource)
    (sourceMeasure : SW1R3ConditionalSourceMeasure Parent Child) where
  contextMeasure :
    SW1WeightedContextMeasure MotherSource (Parent × Child) motherMeasure
  contextMeasureIsOriginalNu3 :
    contextMeasure.contextMeasure = sourceMeasure.nu3SourceMeasure


/-- Restriction of a context source to one outer parent, without changing
its source weight or its context evaluation map. -/
structure SW1OuterParentContextRestriction
    (MotherSource : Type uΩ) (ContextView : Type uX)
    [MeasurableSpace MotherSource] [MeasurableSpace ContextView]
    (motherMeasure : Measure MotherSource)
    (base : SW1WeightedContextMeasure MotherSource ContextView motherMeasure)
    (outerParentDomain : Set MotherSource) where
  outerParentDomainMeasurable : MeasurableSet outerParentDomain
  baseSourceDomainInsideOuterParent :
    base.sourceDomain ⊆ outerParentDomain
  restrictedWeightedSourceMeasure : Measure MotherSource
  restrictedWeightedSourceMeasureIsOuterRestriction :
    restrictedWeightedSourceMeasure =
      Measure.restrict base.weightedMotherMeasure outerParentDomain
  contextEvaluation : MotherSource → ContextView
  contextEvaluationIsUnchanged :
    contextEvaluation = base.contextEvaluation
  contextEvaluationMeasurable : Measurable contextEvaluation
  restrictedContextMeasure : Measure ContextView
  restrictedContextMeasureIsSameEvaluationPushforward :
    restrictedContextMeasure =
      Measure.map contextEvaluation restrictedWeightedSourceMeasure
  restrictedContextDenominator : ℝ≥0∞
  restrictedContextDenominatorIsActualMass :
    restrictedContextDenominator = restrictedContextMeasure Set.univ

/-- Positive source preimage receipt for a measurable context cell. -/
structure SW1PositiveSourcePreimage
    (MotherSource : Type uΩ) (ContextView : Type uX)
    [MeasurableSpace MotherSource] [MeasurableSpace ContextView]
    (motherMeasure : Measure MotherSource)
    (base : SW1WeightedContextMeasure MotherSource ContextView motherMeasure)
    (positiveSourceCell : Set MotherSource)
    (contextCell : Set ContextView) where
  positiveSourceCellMeasurable : MeasurableSet positiveSourceCell
  contextCellMeasurable : MeasurableSet contextCell
  positiveSourceCellInsideBaseDomain :
    positiveSourceCell ⊆ base.sourceDomain
  sourceWeightPositiveOnCell :
    ∀ x, x ∈ positiveSourceCell → base.sourceWeight x > 0
  contextCellIsExactPreimage :
    positiveSourceCell = base.contextEvaluation ⁻¹' contextCell
  positiveMotherSourceMass :
    Measure.restrict base.weightedMotherMeasure positiveSourceCell Set.univ > 0

end UGSLean.SW1
