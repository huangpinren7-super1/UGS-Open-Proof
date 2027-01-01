import Mathlib
import UGSLean.Source
import UGSLean.D37
import UGSLean.D37Closure

/-!
# SW7 — Books-native finite-to-countable lifting interface

Mathematical authority: UGS Special Edition Part I, §6.4
(“SW7 and countable lifting”).  SW7 uses complete probability rows,
finite-prefix projections and consistent source/history/atlas maps to lift
the declared finite-level carrier to a countable path carrier.  D37 supplies
the corresponding countable path-measure theory.

This is a statement-level Lean port only.  It creates no concrete source,
path law, atlas instance or proof.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal

namespace UGSLean.SW7

open UGSLean.Source

/-- Books §6.4: finite complete rows and consistent prefix laws on one
declared source/history/atlas carrier. -/
structure SW7BooksFiniteToCountableLift
    (SourceToken : Type*)
    (source : SourceIdentity SourceToken)
    (Path : ℕ → Type*)
    (HistoryView AtlasView : ℕ → Type*)
    (CountablePath : Type*)
    [∀ n, MeasurableSpace (Path n)]
    [∀ n, MeasurableSpace (HistoryView n)]
    [∀ n, MeasurableSpace (AtlasView n)]
    [MeasurableSpace CountablePath] where
  completeStageKernel : (n : ℕ) → Kernel (Path n) (Path (n + 1))
  completeStageKernelIsProbability :
    ∀ n, IsMarkovKernel (completeStageKernel n)
  completePhysicalAndTypedResidualRow : Prop
  initialFinitePathLaw : Measure (Path 0)
  finitePathLaw : (n : ℕ) → Measure (Path n)
  finitePathLawAtZero : finitePathLaw 0 = initialFinitePathLaw
  finitePathLawsAreProbability :
    ∀ n, finitePathLaw n Set.univ = 1
  finitePathLawIsGeneratedBySameCompleteStageKernel : Prop
  prefixProjection : (m n : ℕ) → m ≤ n → Path n → Path m
  prefixProjectionIsMeasurable :
    ∀ m n (h : m ≤ n), Measurable (prefixProjection m n h)
  finitePathLawsArePrefixConsistent :
    ∀ m n (h : m ≤ n),
      Measure.map (prefixProjection m n h) (finitePathLaw n) =
        finitePathLaw m
  countablePathMeasure : Measure CountablePath
  countablePathMeasureIsProbability : countablePathMeasure Set.univ = 1
  countablePrefixProjection : (n : ℕ) → CountablePath → Path n
  countablePrefixProjectionIsMeasurable :
    ∀ n, Measurable (countablePrefixProjection n)
  countablePathHasExactFinitePrefixLaws :
    ∀ n,
      Measure.map (countablePrefixProjection n) countablePathMeasure =
        finitePathLaw n
  countablePathMeasureIsUniqueWithTheseFiniteMarginals : Prop
  sourceIdentityAtFiniteStage : (n : ℕ) → Path n → SourceIdentity SourceToken
  sourceIdentityAtFiniteStageIsFixed :
    ∀ n path, sourceIdentityAtFiniteStage n path = source
  sourceIdentityOnCountablePath : CountablePath → SourceIdentity SourceToken
  sourceIdentityOnCountablePathIsFixed :
    ∀ path, sourceIdentityOnCountablePath path = source
  finiteHistoryView : (n : ℕ) → Path n → HistoryView n
  finiteAtlasView : (n : ℕ) → Path n → AtlasView n
  historyPrefixProjection :
    (m n : ℕ) → m ≤ n → HistoryView n → HistoryView m
  atlasPrefixProjection :
    (m n : ℕ) → m ≤ n → AtlasView n → AtlasView m
  historyViewCommutesWithPathPrefix :
    ∀ m n (h : m ≤ n),
      historyPrefixProjection m n h ∘ finiteHistoryView n =
        finiteHistoryView m ∘ prefixProjection m n h
  atlasViewCommutesWithPathPrefix :
    ∀ m n (h : m ≤ n),
      atlasPrefixProjection m n h ∘ finiteAtlasView n =
        finiteAtlasView m ∘ prefixProjection m n h
  countableHistoryView : (n : ℕ) → CountablePath → HistoryView n
  countableAtlasView : (n : ℕ) → CountablePath → AtlasView n
  countableHistoryViewIsFinitePrefixReadout :
    ∀ n, countableHistoryView n =
      finiteHistoryView n ∘ countablePrefixProjection n
  countableAtlasViewIsFinitePrefixReadout :
    ∀ n, countableAtlasView n =
      finiteAtlasView n ∘ countablePrefixProjection n
  sourceHistoryAtlasMapsUseOnePrimitiveCarrier : Prop
  finiteToCountableLiftIsRestrictedToDeclaredCarrier : Prop
  noBranchEnumerationOrNewSourceMeasureIsIntroduced : Prop

/-- The joint SW7/D37 statement: SW7's source/history/atlas lifting uses
the same complete D37 path law and its finite-prefix projections. -/
structure SW7BooksD37JointClosure
    (SourceToken : Type*)
    (source : SourceIdentity SourceToken)
    (Path : ℕ → Type*)
    (HistoryView AtlasView : ℕ → Type*)
    (CountablePath : Type*)
    [∀ n, MeasurableSpace (Path n)]
    [∀ n, MeasurableSpace (HistoryView n)]
    [∀ n, MeasurableSpace (AtlasView n)]
    [MeasurableSpace CountablePath] where
  SW7FiniteToCountable :
    SW7BooksFiniteToCountableLift SourceToken source Path
      HistoryView AtlasView CountablePath
  D37UsesSameCompleteStageKernels : Prop
  D37UsesSameFinitePrefixProjectionSystem : Prop
  D37CountablePathMeasureIsTheSW7LiftCarrier : Prop
  sourceIdentityHistoryAndAtlasNaturalityPreserved : Prop
  typedResidualDestinationsRemainInTheCountablePath : Prop

end UGSLean.SW7
