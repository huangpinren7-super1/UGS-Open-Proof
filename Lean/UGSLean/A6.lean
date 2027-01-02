import Mathlib
import Mathlib.Probability.Kernel.Basic
import UGSLean.Source
import UGSLean.UGSCore

/-!
# A6 — stage/history projective compatibility

AnTT source: `UGS-Rattle/antt/src/A6.antt`.
Finite paths are extended with the complete stage kernel, and all prefix
marginals refer to that same full-row law. Parent-first and suffix-first
disintegrations are recorded against one joint source measure.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal ProbabilityTheory

namespace UGSLean.A6

universe uX uP uC uF uV uI uS uR uZ

/-- Finite-stage path system with complete-row Markov kernels. -/
structure A6FiniteStagePathSystem
    (State : ℕ → Type uX) (Path : ℕ → Type uP)
    [∀ n, MeasurableSpace (State n)] [∀ n, MeasurableSpace (Path n)] where
  completeStageKernel : (n : ℕ) → Kernel (State n) (State (n+1))
  completeStageKernelMarkov : ∀ n, IsMarkovKernel (completeStageKernel n)
  lastState : (n : ℕ) → Path n → State n
  lastStateMeasurable : ∀ n, Measurable (lastState n)
  appendNextState : (n : ℕ) → Path n × State (n+1) → Path (n+1)
  appendNextStateMeasurable : ∀ n, Measurable (appendNextState n)
  prefixProjection : (m n : ℕ) → m ≤ n → Path n → Path m
  prefixProjectionMeasurable :
    ∀ m n (h : m ≤ n), Measurable (prefixProjection m n h)
  prefixProjectionIdentity :
    ∀ n, prefixProjection n n (Nat.le_refl n) = id
  prefixProjectionComposition :
    ∀ l m n (h₁ : l ≤ m) (h₂ : m ≤ n),
      prefixProjection l n (Nat.le_trans h₁ h₂) =
        prefixProjection l m h₁ ∘ prefixProjection m n h₂
  pathExtensionKernel : (n : ℕ) → Kernel (Path n) (Path (n+1))
  pathExtensionKernelIsExactFullRowLift :
    ∀ n path,
      pathExtensionKernel n path =
        Measure.map (fun next => appendNextState n (path,next))
          (completeStageKernel n (lastState n path))
  prefixProjectionAppendIsIdentity :
    ∀ n path next,
      prefixProjection n (n+1) (Nat.le_succ n)
        (appendNextState n (path,next)) = path
  initialCompletePathMeasure : Measure (Path 0)
  initialPathMeasureIsProbability :
    initialCompletePathMeasure Set.univ = 1
  pathLawExtension : (n : ℕ) → Measure (Path n) → Measure (Path (n+1))
  pathLawExtensionIntegralFormula :
    ∀ n oldLaw event, MeasurableSet event →
      pathLawExtension n oldLaw event =
        ∫⁻ path, pathExtensionKernel n path event ∂oldLaw
  finitePathLaw : (n : ℕ) → Measure (Path n)
  finitePathLawZero : finitePathLaw 0 = initialCompletePathMeasure
  finitePathLawSuccessor :
    ∀ n, finitePathLaw (n+1) = pathLawExtension n (finitePathLaw n)

namespace A6FiniteStagePathSystem

variable
    {State : ℕ → Type uX} {Path : ℕ → Type uP}
    [∀ n, MeasurableSpace (State n)] [∀ n, MeasurableSpace (Path n)]
    (system : A6FiniteStagePathSystem State Path)

/-- Each lifted path-extension kernel is Markov because it is the
pushforward of the original complete-stage probability row through the
measurable append map. -/
theorem pathExtensionKernelMarkov (n : ℕ) :
    IsMarkovKernel (system.pathExtensionKernel n) := by
  refine ⟨fun path => ?_⟩
  refine ⟨?_⟩
  rw [system.pathExtensionKernelIsExactFullRowLift n path]
  rw [Measure.map_apply (system.appendNextStateMeasurable n) MeasurableSet.univ]
  exact (system.completeStageKernelMarkov n).isProbabilityMeasure
    (system.lastState n path) |>.measure_univ

/-- Every finite path law remains a probability measure under the
recursive extension by the full Markov path kernel. -/
theorem everyFinitePathLawIsProbability :
    ∀ n, system.finitePathLaw n Set.univ = 1 := by
  intro n
  induction n with
  | zero =>
      rw [system.finitePathLawZero]
      exact system.initialPathMeasureIsProbability
  | succ n ih =>
      rw [system.finitePathLawSuccessor]
      rw [system.pathLawExtensionIntegralFormula n (system.finitePathLaw n)
        Set.univ MeasurableSet.univ]
      calc
        (∫⁻ path, system.pathExtensionKernel n path Set.univ
            ∂system.finitePathLaw n) =
            ∫⁻ _path, (1 : ℝ≥0∞) ∂system.finitePathLaw n := by
              apply lintegral_congr
              intro path
              exact (system.pathExtensionKernelMarkov n).isProbabilityMeasure
                path |>.measure_univ
        _ = system.finitePathLaw n Set.univ := by simp
        _ = 1 := ih


/-- The one-step path extension has the old path as its exact marginal.
This follows by mapping the appended path back through the one-step prefix
projection; the next-state kernel disappears because its complete row has
mass one. -/
theorem oneStepPrefixMarginal
    {State : ℕ → Type uX} {Path : ℕ → Type uP}
    [∀ n, MeasurableSpace (State n)] [∀ n, MeasurableSpace (Path n)]
    (system : A6FiniteStagePathSystem State Path) (n : ℕ) :
    Measure.map (system.prefixProjection n (n+1) (Nat.le_succ n))
      (system.finitePathLaw (n+1)) = system.finitePathLaw n := by
  ext event hEvent
  rw [Measure.map_apply
    (system.prefixProjectionMeasurable n (n+1) (Nat.le_succ n)) hEvent]
  rw [system.finitePathLawSuccessor,
    system.pathLawExtensionIntegralFormula n (system.finitePathLaw n)
      ((system.prefixProjection n (n+1) (Nat.le_succ n)) ⁻¹' event)
      (hEvent.preimage
        (system.prefixProjectionMeasurable n (n+1) (Nat.le_succ n)))]
  have hKernel (path : Path n) :
      system.pathExtensionKernel n path
        ((system.prefixProjection n (n+1) (Nat.le_succ n)) ⁻¹' event) =
          if path ∈ event then 1 else 0 := by
    rw [system.pathExtensionKernelIsExactFullRowLift n path,
      Measure.map_apply (system.appendNextStateMeasurable n)
        (hEvent.preimage
          (system.prefixProjectionMeasurable n (n+1) (Nat.le_succ n)))]
    have hPreimage :
        (fun next => system.appendNextState n (path,next)) ⁻¹'
          ((system.prefixProjection n (n+1) (Nat.le_succ n)) ⁻¹' event) =
            if path ∈ event then Set.univ else ∅ := by
      ext next
      by_cases h : path ∈ event <;>
        simp [h, system.prefixProjectionAppendIsIdentity n path next]
    rw [hPreimage]
    split_ifs with h
    · exact (system.completeStageKernelMarkov n).isProbabilityMeasure
        (system.lastState n path) |>.measure_univ
    · simp
  calc
    (∫⁻ path, system.pathExtensionKernel n path
        ((system.prefixProjection n (n+1) (Nat.le_succ n)) ⁻¹' event)
        ∂system.finitePathLaw n) =
      ∫⁻ path, (if path ∈ event then (1 : ℝ≥0∞) else 0)
        ∂system.finitePathLaw n := by
          apply lintegral_congr
          intro path
          exact hKernel path
    _ = system.finitePathLaw n event := by
          rw [← lintegral_indicator_one hEvent]
          congr 1
          funext path
          by_cases h : path ∈ event <;> simp [h]

/-- All finite-stage laws are projectively compatible once the prefix maps
obey the defining identity, append and composition laws of finite histories. -/
theorem finitePathProjectiveCompatibility
    {State : ℕ → Type uX} {Path : ℕ → Type uP}
    [∀ n, MeasurableSpace (State n)] [∀ n, MeasurableSpace (Path n)]
    (system : A6FiniteStagePathSystem State Path) :
    ∀ m n (h : m ≤ n),
      Measure.map (system.prefixProjection m n h) (system.finitePathLaw n) =
        system.finitePathLaw m := by
  intro m n
  induction n with
  | zero =>
      intro h
      have hm : m = 0 := Nat.eq_zero_of_le_zero h
      subst m
      rw [system.prefixProjectionIdentity 0]
      simp
  | succ n ih =>
      intro h
      by_cases hEq : m = n + 1
      · subst m
        rw [system.prefixProjectionIdentity (n+1)]
        simp
      · have hmn : m ≤ n := by omega
        let hStep : n ≤ n+1 := Nat.le_succ n
        have hCompose :
            system.prefixProjection m (n+1) (Nat.le_trans hmn hStep) =
              system.prefixProjection m n hmn ∘
                system.prefixProjection n (n+1) hStep :=
          system.prefixProjectionComposition m n (n+1) hmn hStep
        calc
          Measure.map (system.prefixProjection m (n+1) h) (system.finitePathLaw (n+1)) =
              Measure.map (system.prefixProjection m n hmn)
                (Measure.map (system.prefixProjection n (n+1) hStep)
                  (system.finitePathLaw (n+1))) := by
                    have hProof : h = Nat.le_trans hmn hStep := Subsingleton.elim _ _
                    rw [hProof, hCompose, ← Measure.map_map
                      (system.prefixProjectionMeasurable m n hmn)
                      (system.prefixProjectionMeasurable n (n+1) hStep)]
          _ = Measure.map (system.prefixProjection m n hmn)
                (system.finitePathLaw n) := by
                  rw [system.oneStepPrefixMarginal n]
          _ = system.finitePathLaw m := ih hmn

end A6FiniteStagePathSystem


/-- A countable path measure with exactly the prescribed finite marginals. -/
structure A6CountablePathExtension
    (Path : ℕ → Type uP) (CountablePath : Type uC)
    [∀ n, MeasurableSpace (Path n)] [MeasurableSpace CountablePath]
    (finiteLaws : (n : ℕ) → Measure (Path n)) where
  countablePathMeasure : Measure CountablePath
  countablePrefixProjection : (n : ℕ) → CountablePath → Path n
  countablePrefixProjectionMeasurable :
    ∀ n, Measurable (countablePrefixProjection n)
  countableMeasureHasExactFiniteMarginals :
    ∀ n, Measure.map (countablePrefixProjection n) countablePathMeasure =
      finiteLaws n

/-- Increasing filtration generated by the finite-prefix projections. -/
structure A6NaturalSourceFiltration
    (CountablePath : Type uC) (FinitePath : ℕ → Type uP)
    [MeasurableSpace CountablePath] [∀ n, MeasurableSpace (FinitePath n)]
    (prefixProjection : (n : ℕ) → CountablePath → FinitePath n)
    (prefixProjectionMeasurable : ∀ n, Measurable (prefixProjection n))
    (prefixRestriction : (m n : ℕ) → m ≤ n → FinitePath n → FinitePath m)
    (prefixRestrictionMeasurable :
      ∀ m n (h : m ≤ n), Measurable (prefixRestriction m n h))
    (prefixProjectionCompatibility :
      ∀ m n (h : m ≤ n),
        prefixProjection m = prefixRestriction m n h ∘ prefixProjection n) where
  sourceFiltration : ℕ → MeasurableSpace CountablePath
  sourceFiltrationIsPrefixGenerated :
    ∀ n, sourceFiltration n = MeasurableSpace.comap (prefixProjection n) inferInstance
  sourceFiltrationIncreasing :
    ∀ m n, m ≤ n → sourceFiltration m ≤ sourceFiltration n

/-- One complete-state view restricts naturally to every smaller view. -/
structure A6SourceViewRestrictionSystem
    (CompleteState : Type uX) (ViewFamily : Type uF)
    (View : ViewFamily → Type uV) (ViewInclusion : ViewFamily → ViewFamily → Type uI)
    [MeasurableSpace CompleteState] [∀ f, MeasurableSpace (View f)] where
  completeStateView : (family : ViewFamily) → CompleteState → View family
  completeStateViewMeasurable :
    ∀ family, Measurable (completeStateView family)
  restrictView : (small large : ViewFamily) →
    ViewInclusion small large → View large → View small
  restrictionNaturality :
    ∀ small large (h : ViewInclusion small large) state,
      restrictView small large h (completeStateView large state) =
        completeStateView small state

/-- Both disintegrations reconstruct one joint source and retain the
actual parent-fibre denominator. -/
structure A6ParentSuffixJointDisintegration
    (Parent : Type uP) (Suffix : Type uS)
    [MeasurableSpace Parent] [MeasurableSpace Suffix]
    (jointSourceMeasure : Measure (Parent × Suffix)) where
  parentFirstConditionalKernel : Kernel Parent Suffix
  suffixFirstConditionalKernel : Kernel Suffix Parent
  parentFirstReconstructedJointMeasure : Measure (Parent × Suffix)
  suffixFirstReconstructedJointMeasure : Measure (Parent × Suffix)
  parentFirstReconstructionIsSameJointSource :
    parentFirstReconstructedJointMeasure = jointSourceMeasure
  suffixFirstReconstructionIsSameJointSource :
    suffixFirstReconstructedJointMeasure = jointSourceMeasure
  twoDisintegrationsHaveEqualJointPushforward :
    parentFirstReconstructedJointMeasure = suffixFirstReconstructedJointMeasure
  actualParentSourceDenominator : Parent → ℝ≥0∞
  actualParentSourceFibreMass : Parent → Measure Suffix
  denominatorIsActualParentFibreMass :
    ∀ parent, actualParentSourceDenominator parent =
      actualParentSourceFibreMass parent Set.univ

/-- A single global first-root queue and simultaneous state/queue update. -/
structure A6GlobalFirstRootUpdate
    (CompleteState : Type uX) (RootQueue : Type uR) (PrimitiveMark : Type uZ)
    [MeasurableSpace CompleteState] [MeasurableSpace RootQueue]
    [MeasurableSpace PrimitiveMark] where
  globalFirstRootQueue : CompleteState → RootQueue
  globalFirstRootQueueMeasurable : Measurable globalFirstRootQueue
  simultaneousStateAndQueueUpdate :
    CompleteState × PrimitiveMark → CompleteState × RootQueue
  simultaneousStateAndQueueUpdateMeasurable :
    Measurable simultaneousStateAndQueueUpdate
  nextStateProjection : CompleteState × PrimitiveMark → CompleteState
  nextQueueProjection : CompleteState × PrimitiveMark → RootQueue
  nextStateIsProjectionOfSameUpdate :
    nextStateProjection = fun pair => (simultaneousStateAndQueueUpdate pair).1
  nextQueueIsProjectionOfSameUpdate :
    nextQueueProjection = fun pair => (simultaneousStateAndQueueUpdate pair).2
  newQueueIsGlobalQueueOfNewState :
    ∀ state mark,
      nextQueueProjection (state,mark) =
        globalFirstRootQueue (nextStateProjection (state,mark))


/-- Source-name constructor from A6.antt: the filtration is the sigma-algebra
generated by each finite-prefix projection, and prefix compatibility makes
these sigma-algebras increasing. -/
def a6NaturalSourceFiltration
    {CountablePath : Type uC} {FinitePath : ℕ → Type uP}
    [MeasurableSpace CountablePath] [∀ n, MeasurableSpace (FinitePath n)]
    (prefixProjection : (n : ℕ) → CountablePath → FinitePath n)
    (prefixProjectionMeasurable : ∀ n, Measurable (prefixProjection n))
    (prefixRestriction : (m n : ℕ) → m ≤ n → FinitePath n → FinitePath m)
    (prefixRestrictionMeasurable :
      ∀ m n (h : m ≤ n), Measurable (prefixRestriction m n h))
    (prefixProjectionCompatibility :
      ∀ m n (h : m ≤ n),
        prefixProjection m = prefixRestriction m n h ∘ prefixProjection n) :
    A6NaturalSourceFiltration CountablePath FinitePath
      prefixProjection prefixProjectionMeasurable
      prefixRestriction prefixRestrictionMeasurable
      prefixProjectionCompatibility :=
  { sourceFiltration := fun n =>
      MeasurableSpace.comap (prefixProjection n) inferInstance
    sourceFiltrationIsPrefixGenerated := fun _ => rfl
    sourceFiltrationIncreasing := by
      intro m n h
      rw [prefixProjectionCompatibility m n h, ← MeasurableSpace.comap_comp]
      exact MeasurableSpace.comap_mono
        ((measurable_iff_comap_le).1 (prefixRestrictionMeasurable m n h)) }

end UGSLean.A6
