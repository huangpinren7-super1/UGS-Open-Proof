import UGSLean.UGSI
import UGSLean.D37Closure

/-!
# UGS-I / D37 Theorem 3.1 — source-kernel and path receiving

This module closes the formal input/output connection between the Books-native
PSC carrier in UGSI and the actual Markov-kernel / countable-path constructors
in UGSCore and D37Closure.

It does not manufacture a source admission, prove PSC-1--PSC-6 for an
arbitrary source, or replace the original H1/H5/H6 conditions.  Those remain
explicit inputs.  All path laws below are generated from the exact
`psc.completeStateKernel` and the supplied initial prefix measure.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal ProbabilityTheory

namespace UGSLean.UGSID37Receiving

open UGSLean.D37Closure
open UGSLean.UGSI

universe uX uV uZ uD

/-- The state transition output is the very kernel specified by the
UGSI primitive-self-closure record. -/
noncomputable def stateKernel
    {SourceToken CompleteState ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace CompleteState] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    (psc : UGSI_PrimitiveSelfClosureConditions SourceToken CompleteState
      ObservationValue PrimitiveMark Destination SourceFamily OwnerLedger
      DenominatorPayload RNProvenance BorelViewIndex PrimitiveDraw
      FiniteViewFamily View ViewRefinement source) :
    Kernel CompleteState CompleteState :=
  psc.completeStateKernel

/-- Theorem 3.1(i): the same observation-conditioned entrance and measurable
constructor define a probability transition kernel. -/
theorem stateKernel_isMarkov
    {SourceToken CompleteState ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace CompleteState] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    (psc : UGSI_PrimitiveSelfClosureConditions SourceToken CompleteState
      ObservationValue PrimitiveMark Destination SourceFamily OwnerLedger
      DenominatorPayload RNProvenance BorelViewIndex PrimitiveDraw
      FiniteViewFamily View ViewRefinement source) :
    IsMarkovKernel (stateKernel psc) :=
  psc.completeStateKernelIsProbability

/-- Exact constructor identity: no second entrance law or generator is
introduced between the PSC input and the D37 state kernel. -/
theorem stateKernel_eq_endogenousConstructor
    {SourceToken CompleteState ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace CompleteState] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    (psc : UGSI_PrimitiveSelfClosureConditions SourceToken CompleteState
      ObservationValue PrimitiveMark Destination SourceFamily OwnerLedger
      DenominatorPayload RNProvenance BorelViewIndex PrimitiveDraw
      FiniteViewFamily View ViewRefinement source) :
    stateKernel psc =
      UGSLean.UGSCore.endogenousRecursiveKernel
        psc.observation psc.observationIsBorel
        psc.primitiveEntrance psc.primitiveEntranceIsProbability
        psc.recursiveConstructor psc.recursiveConstructorIsBorel :=
  psc.completeStateKernelIsSameObservationEntranceAndConstructor

/-- The complete destination law is the exact deterministic readout of the
same full state kernel. -/
noncomputable def completeDestinationKernel
    {SourceToken CompleteState ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace CompleteState] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    (psc : UGSI_PrimitiveSelfClosureConditions SourceToken CompleteState
      ObservationValue PrimitiveMark Destination SourceFamily OwnerLedger
      DenominatorPayload RNProvenance BorelViewIndex PrimitiveDraw
      FiniteViewFamily View ViewRefinement source) :
    Kernel CompleteState Destination :=
  psc.completeDestinationKernel

theorem completeDestinationKernel_isMarkov
    {SourceToken CompleteState ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace CompleteState] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    (psc : UGSI_PrimitiveSelfClosureConditions SourceToken CompleteState
      ObservationValue PrimitiveMark Destination SourceFamily OwnerLedger
      DenominatorPayload RNProvenance BorelViewIndex PrimitiveDraw
      FiniteViewFamily View ViewRefinement source) :
    IsMarkovKernel (completeDestinationKernel psc) :=
  psc.completeDestinationKernelIsProbability

/-- The complete-destination output is not an independently supplied row:
it is the deterministic pushforward of the same complete-state kernel. -/
theorem completeDestinationKernel_eq_same_full_row
    {SourceToken CompleteState ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace CompleteState] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    (psc : UGSI_PrimitiveSelfClosureConditions SourceToken CompleteState
      ObservationValue PrimitiveMark Destination SourceFamily OwnerLedger
      DenominatorPayload RNProvenance BorelViewIndex PrimitiveDraw
      FiniteViewFamily View ViewRefinement source) :
    completeDestinationKernel psc =
      Kernel.deterministic psc.destinationTag psc.destinationTagIsBorel ∘ₖ
        stateKernel psc :=
  psc.completeDestinationKernelIsSameFullRow

/-- The one-step kernel pulled back to a finite prefix by its endpoint. -/
noncomputable def stageKernel
    {X : Type*} [MeasurableSpace X]
    (endIndex : (n : ℕ) → D37PrefixEndIndex n)
    (lastStateMeasurable :
      (n : ℕ) → Measurable (d37PrefixLastState n (endIndex n)))
    (K : Kernel X X) (n : ℕ) :
    Kernel (D37FinitePrefix X n) X :=
  d37SameKernelStage n (endIndex n) (lastStateMeasurable n) K

/-- Countable paths are generated by the same PSC state kernel at every
depth, via D37's canonical Ionescu--Tulcea construction. -/
noncomputable def countablePathKernel
    {SourceToken X ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace X] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    (psc : UGSI_PrimitiveSelfClosureConditions SourceToken X
      ObservationValue PrimitiveMark Destination SourceFamily OwnerLedger
      DenominatorPayload RNProvenance BorelViewIndex PrimitiveDraw
      FiniteViewFamily View ViewRefinement source)
    (endIndex : (n : ℕ) → D37PrefixEndIndex n)
    (lastStateMeasurable :
      (n : ℕ) → Measurable (d37PrefixLastState n (endIndex n)))
    (start : ℕ) :
    Kernel (D37FinitePrefix X start) (ℕ → X) := by
  letI : IsMarkovKernel psc.completeStateKernel :=
    psc.completeStateKernelIsProbability
  exact d37CountablePathKernel endIndex lastStateMeasurable
    psc.completeStateKernel start

theorem countablePathKernel_isMarkov
    {SourceToken X ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace X] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    (psc : UGSI_PrimitiveSelfClosureConditions SourceToken X
      ObservationValue PrimitiveMark Destination SourceFamily OwnerLedger
      DenominatorPayload RNProvenance BorelViewIndex PrimitiveDraw
      FiniteViewFamily View ViewRefinement source)
    (endIndex : (n : ℕ) → D37PrefixEndIndex n)
    (lastStateMeasurable :
      (n : ℕ) → Measurable (d37PrefixLastState n (endIndex n)))
    (start : ℕ) :
    IsMarkovKernel (countablePathKernel psc endIndex lastStateMeasurable start) := by
  letI : IsMarkovKernel psc.completeStateKernel :=
    psc.completeStateKernelIsProbability
  exact d37CountablePathKernelIsMarkov endIndex lastStateMeasurable
    psc.completeStateKernel start

/-- The finite-prefix marginal of the countable path kernel is exactly the
partial trajectory of the endpoint-pulled versions of that same kernel. -/
theorem countablePathKernel_prefix
    {SourceToken X ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace X] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    (psc : UGSI_PrimitiveSelfClosureConditions SourceToken X
      ObservationValue PrimitiveMark Destination SourceFamily OwnerLedger
      DenominatorPayload RNProvenance BorelViewIndex PrimitiveDraw
      FiniteViewFamily View ViewRefinement source)
    (endIndex : (n : ℕ) → D37PrefixEndIndex n)
    (lastStateMeasurable :
      (n : ℕ) → Measurable (d37PrefixLastState n (endIndex n)))
    (start upto : ℕ) (initial : D37FinitePrefix X start) :
    (countablePathKernel psc endIndex lastStateMeasurable start initial).map
      (frestrictLe upto) =
      Kernel.partialTraj
        (fun n => stageKernel endIndex lastStateMeasurable
          psc.completeStateKernel n)
        start upto initial := by
  letI : IsMarkovKernel psc.completeStateKernel :=
    psc.completeStateKernelIsProbability
  exact d37CountablePathKernelPrefix endIndex lastStateMeasurable
    psc.completeStateKernel start upto initial

/-- Push the canonical countable path kernel through one initial prefix law.
No unrelated countable path measure is accepted as an independent input. -/
noncomputable def countablePathMeasure
    {SourceToken X ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace X] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    (psc : UGSI_PrimitiveSelfClosureConditions SourceToken X
      ObservationValue PrimitiveMark Destination SourceFamily OwnerLedger
      DenominatorPayload RNProvenance BorelViewIndex PrimitiveDraw
      FiniteViewFamily View ViewRefinement source)
    (endIndex : (n : ℕ) → D37PrefixEndIndex n)
    (lastStateMeasurable :
      (n : ℕ) → Measurable (d37PrefixLastState n (endIndex n)))
    (start : ℕ) (initialPrefixLaw : Measure (D37FinitePrefix X start)) :
    Measure (ℕ → X) :=
  countablePathKernel psc endIndex lastStateMeasurable start ∘ₘ
    initialPrefixLaw

/-- Exact finite marginals of the single countable path measure. -/
theorem countablePathMeasure_has_exact_finite_marginals
    {SourceToken X ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace X] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    (psc : UGSI_PrimitiveSelfClosureConditions SourceToken X
      ObservationValue PrimitiveMark Destination SourceFamily OwnerLedger
      DenominatorPayload RNProvenance BorelViewIndex PrimitiveDraw
      FiniteViewFamily View ViewRefinement source)
    (endIndex : (n : ℕ) → D37PrefixEndIndex n)
    (lastStateMeasurable :
      (n : ℕ) → Measurable (d37PrefixLastState n (endIndex n)))
    (start upto : ℕ) (initialPrefixLaw : Measure (D37FinitePrefix X start)) :
    Measure.map (frestrictLe upto)
      (countablePathMeasure psc endIndex lastStateMeasurable start
        initialPrefixLaw) =
      Kernel.partialTraj
        (fun n => stageKernel endIndex lastStateMeasurable
          psc.completeStateKernel n)
        start upto ∘ₘ initialPrefixLaw := by
  letI : IsMarkovKernel psc.completeStateKernel :=
    psc.completeStateKernelIsProbability
  have hPrefix :
      (countablePathKernel psc endIndex lastStateMeasurable start).map
        (frestrictLe upto) =
        Kernel.partialTraj
          (fun n => stageKernel endIndex lastStateMeasurable
            psc.completeStateKernel n) start upto := by
    ext initial
    exact countablePathKernel_prefix psc endIndex lastStateMeasurable
      start upto initial
  rw [countablePathMeasure,
    Measure.map_comp initialPrefixLaw
      (countablePathKernel psc endIndex lastStateMeasurable start)
      (Finset.measurable_restrict (Finset.Iic upto)),
    Kernel.map_comp, hPrefix]

end UGSLean.UGSID37Receiving
