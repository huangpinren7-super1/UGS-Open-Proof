import Mathlib
import Mathlib.Probability.Kernel.Basic
import Mathlib.Probability.Kernel.Composition.Comp
import UGSLean.Source
import UGSLean.A0
import UGSLean.A1
import UGSLean.D37
import UGSLean.Owner

/-!
# D37Admission — source-native R1/R2/R3 admission structures

AnTT source: `UGS-Rattle/antt/src/D37Admission.antt`.
R1 is a same-source Borel chart equivalence with RN cocycle; R2 is a
disjoint restriction of one mother measure; R3 is a directed parent-
dependent normalized kernel. These operations are kept distinct.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal ProbabilityTheory

namespace UGSLean.D37Admission

open UGSLean.Source
open UGSLean.A0
open UGSLean.A1

universe uC uX uI uR uP uY uD uS uK uG uSF

/-- Actual R1 atlas on one canonical mother source record carrier. -/
structure D37R1SourceAtlas
    (Chart : Type uC) (SourceRecord : Type uX)
    (SourceToken : Type uI) (CompleteSourceRecord : Type uR)
    [MeasurableSpace SourceRecord] where
  motherSourceMeasure : Measure SourceRecord
  chartDomain : Chart → Set SourceRecord
  chartDomainMeasurable : ∀ c, MeasurableSet (chartDomain c)
  chartWeight : Chart → SourceRecord → ℝ≥0∞
  chartWeightMeasurable : ∀ c, Measurable (chartWeight c)
  chartSourceIdentity : Chart → SourceRecord → SourceIdentity SourceToken
  chartCompleteSourceRecord : Chart → SourceRecord → CompleteSourceRecord
  transition : Chart → Chart → SourceRecord → SourceRecord
  inverseTransition : Chart → Chart → SourceRecord → SourceRecord
  transitionMeasurable : ∀ c d, Measurable (transition c d)
  inverseTransitionMeasurable : ∀ c d, Measurable (inverseTransition c d)
  transitionMapsToTargetDomain :
    ∀ c d x, x ∈ chartDomain c → transition c d x ∈ chartDomain d
  inverseMapsToSourceDomain :
    ∀ c d y, y ∈ chartDomain d → inverseTransition c d y ∈ chartDomain c
  sourceIdentityPreserved :
    ∀ c d x, x ∈ chartDomain c →
      chartSourceIdentity c x = chartSourceIdentity d (transition c d x)
  completeSourceRecordPreserved :
    ∀ c d x, x ∈ chartDomain c →
      chartCompleteSourceRecord c x =
        chartCompleteSourceRecord d (transition c d x)
  inverseLeft :
    ∀ c d x, x ∈ chartDomain c →
      inverseTransition c d (transition c d x) = x
  inverseRight :
    ∀ c d y, y ∈ chartDomain d →
      transition c d (inverseTransition c d y) = y
  transitionComposition :
    ∀ a b c x, x ∈ chartDomain a →
      transition b c (transition a b x) = transition a c x
  rnDensity : Chart → Chart → SourceRecord → ℝ≥0∞
  rnDensityMeasurable : ∀ c d, Measurable (rnDensity c d)
  rnPullbackIdentity :
    ∀ c d,
      Measure.map (inverseTransition c d)
        ((Measure.restrict motherSourceMeasure (chartDomain d)).withDensity (chartWeight d)) =
      ((Measure.restrict motherSourceMeasure (chartDomain c)).withDensity
        (chartWeight c)).withDensity (rnDensity c d)
  rnTripleCocycle :
    ∀ a b c x, x ∈ chartDomain a →
      rnDensity a c x =
        rnDensity a b x * rnDensity b c (transition a b x)

/-- The actual chart measure is a weighted restriction of the mother source. -/
def d37R1AtlasChartMeasure
    {Chart : Type uC} {SourceRecord : Type uX}
    {SourceToken : Type uI} {CompleteSourceRecord : Type uR}
    [MeasurableSpace SourceRecord]
    (atlas : D37R1SourceAtlas Chart SourceRecord SourceToken CompleteSourceRecord)
    (chart : Chart) : Measure SourceRecord :=
  (Measure.restrict atlas.motherSourceMeasure (atlas.chartDomain chart)).withDensity
    (atlas.chartWeight chart)

/-- R2 disjoint Borel partition of one mother source. -/
structure D37R2DisjointBorelPartition
    (Parent : Type uP) (Index : Type uD)
    [MeasurableSpace Parent]
    (motherMeasure : Measure Parent) (cell : Index → Set Parent) where
  cellMeasurable : ∀ i, MeasurableSet (cell i)
  disjointCells :
    ∀ i j, i ≠ j → ∀ x, x ∈ cell i → x ∈ cell j → False
  cellsExhaustive : ∀ x, x ∈ Set.univ ↔ ∃ i, x ∈ cell i

namespace D37R2DisjointBorelPartition

variable
    {Parent : Type uP} {Index : Type uD}
    [MeasurableSpace Parent]
    {motherMeasure : Measure Parent} {cell : Index → Set Parent}
    (partition : D37R2DisjointBorelPartition Parent Index motherMeasure cell)

/-- Every R2 cell measure is, by definition, the restriction of the same
original mother measure to that cell. -/
def cellMeasure (index : Index) : Measure Parent :=
  Measure.restrict motherMeasure (cell index)

/-- The R2 cell measure is exactly the original mother-measure restriction. -/
theorem cellMeasureIsMotherRestriction (index : Index) :
    partition.cellMeasure index =
      Measure.restrict motherMeasure (cell index) := rfl

end D37R2DisjointBorelPartition


/-- R3 directed parent-dependent source extension. -/
structure D37R3ParentDependentExtension
    (Parent : Type uP) (Child : Type uY)
    [MeasurableSpace Parent] [MeasurableSpace Child] where
  conditionalKernel : Kernel Parent Child
  sourceFibreMeasure : Parent → Measure Child
  contextDenominator : Parent → ℝ≥0∞
  denominatorIsFibreMass :
    ∀ parent, contextDenominator parent = sourceFibreMeasure parent Set.univ
  denominatorNonzero : ∀ parent, contextDenominator parent ≠ 0
  rowIsNormalizedFibre :
    ∀ parent,
      conditionalKernel parent =
        (contextDenominator parent)⁻¹ • sourceFibreMeasure parent



namespace D37R3ParentDependentExtension

variable
    {Parent : Type uP} {Child : Type uY}
    [MeasurableSpace Parent] [MeasurableSpace Child]
    (extension : D37R3ParentDependentExtension Parent Child)

/-- The conditional R3 kernel is Markov because it is exactly the
normalized original parent-fibre measure. Markovness is a consequence of
the nonzero fibre denominator and the denominator/fibre-mass identity. -/
theorem conditionalKernelMarkov : IsMarkovKernel extension.conditionalKernel := by
  refine ⟨fun parent => ?_⟩
  refine ⟨?_⟩
  calc
    extension.conditionalKernel parent Set.univ =
        (extension.contextDenominator parent)⁻¹ *
          extension.sourceFibreMeasure parent Set.univ := by
            rw [extension.rowIsNormalizedFibre parent, Measure.smul_apply]
    _ = 1 := by
          rw [← extension.denominatorIsFibreMass parent]
          exact ENNReal.inv_mul_cancel
            (extension.denominatorNonzero parent)

end D37R3ParentDependentExtension


/-- PSC-3 finite closure: every iterate uses one and the same full-row
source-native Markov generator and the original parent measure. -/
structure D37PSC3FiniteGeneratorClosure
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Parent : Type uX) [MeasurableSpace Parent]
    (parentMeasure : Measure Parent) where
  generatorKernel : Kernel Parent Parent
  generatorKernelMarkov : IsMarkovKernel generatorKernel
  iterateStateView : ℕ → Parent → Parent
  iterateStateViewMeasurable : ∀ n, Measurable (iterateStateView n)
  iterateSourceIdentity : Parent → SourceIdentity SourceToken
  iterateSourceIdentityPreserved :
    ∀ x, iterateSourceIdentity x = source
  finiteStageKernel : ℕ → Kernel Parent Parent
  everyFiniteStageUsesSameGenerator :
    ∀ n, finiteStageKernel n = generatorKernel

/-- Canonical finite iterates, defined only by repeated application of the
same generator to the preceding measure. -/
noncomputable def d37PSC3FiniteIterateMeasure
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {Parent : Type uX} [MeasurableSpace Parent]
    {parentMeasure : Measure Parent}
    (finite : D37PSC3FiniteGeneratorClosure SourceToken source Parent parentMeasure) :
    ℕ → Measure Parent
  | 0 => parentMeasure
  | n + 1 => finite.generatorKernel ∘ₘ d37PSC3FiniteIterateMeasure finite n

/-- PSC-3 countable path closure with exact finite-prefix projections,
projective consistency and endpoint marginals equal to the same-generator
finite iterates. -/
structure D37PSC3CountableGeneratorClosure
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {Parent : Type uX} [MeasurableSpace Parent]
    {parentMeasure : Measure Parent}
    (finite : D37PSC3FiniteGeneratorClosure SourceToken source Parent parentMeasure)
    (CountableCarrier : Type uC) [MeasurableSpace CountableCarrier]
    (countableMeasure : Measure CountableCarrier)
    (FinitePrefixCarrier : ℕ → Type uX)
    [∀ n, MeasurableSpace (FinitePrefixCarrier n)] where
  countableSourceIdentity : CountableCarrier → SourceIdentity SourceToken
  countableSourceIdentityPreserved :
    ∀ x, countableSourceIdentity x = source
  finitePrefixMeasure : (n : ℕ) → Measure (FinitePrefixCarrier n)
  finitePrefixProjection : (n : ℕ) → CountableCarrier → FinitePrefixCarrier n
  finitePrefixProjectionMeasurable :
    ∀ n, Measurable (finitePrefixProjection n)
  finitePrefixMeasureIsExact :
    ∀ n,
      Measure.map (finitePrefixProjection n) countableMeasure =
        finitePrefixMeasure n
  finitePrefixRestriction :
    (m n : ℕ) → m ≤ n →
      FinitePrefixCarrier n → FinitePrefixCarrier m
  finitePrefixRestrictionMeasurable :
    ∀ m n h, Measurable (finitePrefixRestriction m n h)
  finitePrefixesProjectivelyConsistent :
    ∀ m n h,
      Measure.map (finitePrefixRestriction m n h) (finitePrefixMeasure n) =
        finitePrefixMeasure m
  endpointProjection : (n : ℕ) → FinitePrefixCarrier n → Parent
  endpointProjectionMeasurable :
    ∀ n, Measurable (endpointProjection n)
  endpointMarginalIsExact :
    ∀ n,
      Measure.map (endpointProjection n) (finitePrefixMeasure n) =
        d37PSC3FiniteIterateMeasure finite n

/-- Inductive PSC-3 admitted source family. It has only the A0 root,
measurable views, actual R1 charts, R2 mother restrictions, finite/countable
same-generator iterates and R3 normalized parent-fibre extensions. -/
inductive D37AdmittedSourceFamilyCore
    (SourceToken : Type uS) (source : SourceIdentity SourceToken) :
    (Carrier : Type uX) → (sourceMeasure : Measure Carrier) → Type (max uS (max uX (max uC (max uR uI))))
  | a0Root (epsilon : ℝ≥0) (seed : A0OriginalSourceDatum)
      (seedSourceIdentity : SourceIdentity SourceToken)
      (seedSourceIdentityIsRoot : seedSourceIdentity = source) :
      D37AdmittedSourceFamilyCore SourceToken source A0GrandCanonicalSpace
        (a0OriginalGrandCanonicalMeasure epsilon seed)
  | borelView {Parent : Type uX} {View : Type uX}
      [MeasurableSpace Parent] [MeasurableSpace View]
      {parentMeasure : Measure Parent}
      (parent : D37AdmittedSourceFamilyCore SourceToken source Parent parentMeasure)
      (view : Parent → View) (viewMeasurable : Measurable view) :
      D37AdmittedSourceFamilyCore SourceToken source View
        (Measure.map view parentMeasure)
  | r1Chart {Chart : Type uC} {Record : Type uX}
      {CompleteRecord : Type uR} [MeasurableSpace Record]
      {parentMeasure : Measure Record}
      (atlas : D37R1SourceAtlas Chart Record SourceToken CompleteRecord)
      (chart : Chart) (epsilon : ℝ≥0) (seed : A0OriginalSourceDatum)
      (motherIsOriginalA0 :
        atlas.motherSourceMeasure = a0OriginalGrandCanonicalMeasure epsilon seed)
      (chartSourceMatches :
        ∀ x, x ∈ atlas.chartDomain chart →
          atlas.chartSourceIdentity chart x = source) :
      D37AdmittedSourceFamilyCore SourceToken source Record
        (d37R1AtlasChartMeasure atlas chart)
  | r2DisjointPartitionCell {Index : Type uI} {Parent : Type uX}
      [MeasurableSpace Parent] {parentMeasure : Measure Parent}
      (parent : D37AdmittedSourceFamilyCore SourceToken source Parent parentMeasure)
      (cell : Index → Set Parent)
      (partition : D37R2DisjointBorelPartition Parent Index parentMeasure cell)
      (index : Index) :
      D37AdmittedSourceFamilyCore SourceToken source Parent
        (Measure.restrict parentMeasure (cell index))
  | finiteSameGeneratorIterate {Parent : Type uX} [MeasurableSpace Parent]
      {parentMeasure : Measure Parent}
      (parent : D37AdmittedSourceFamilyCore SourceToken source Parent parentMeasure)
      (finite : D37PSC3FiniteGeneratorClosure SourceToken source Parent parentMeasure)
      (n : ℕ) :
      D37AdmittedSourceFamilyCore SourceToken source Parent
        (d37PSC3FiniteIterateMeasure finite n)
  | countableSameGeneratorIterate {Parent : Type uX} [MeasurableSpace Parent]
      {parentMeasure : Measure Parent}
      (parent : D37AdmittedSourceFamilyCore SourceToken source Parent parentMeasure)
      (finite : D37PSC3FiniteGeneratorClosure SourceToken source Parent parentMeasure)
      {CountableCarrier : Type uC} [MeasurableSpace CountableCarrier]
      {countableMeasure : Measure CountableCarrier}
      {FinitePrefixCarrier : ℕ → Type uX}
      [∀ n, MeasurableSpace (FinitePrefixCarrier n)]
      (countable : D37PSC3CountableGeneratorClosure finite CountableCarrier
        countableMeasure FinitePrefixCarrier) :
      D37AdmittedSourceFamilyCore SourceToken source CountableCarrier countableMeasure
  | r3ParentFibre {Parent : Type uX} {Child : Type uX}
      [MeasurableSpace Parent] [MeasurableSpace Child]
      {parentMeasure : Measure Parent}
      (parent : D37AdmittedSourceFamilyCore SourceToken source Parent parentMeasure)
      (extension : D37R3ParentDependentExtension Parent Child)
      (parentPoint : Parent) :
      D37AdmittedSourceFamilyCore SourceToken source Child
        (extension.conditionalKernel parentPoint)


/-- Named wrapper for one member of the inductively generated PSC-3 family. -/
structure D37PSC3AdmittedFamilyMember
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Carrier : Type uX) (sourceMeasure : Measure Carrier) where
  generatedFamily :
    D37AdmittedSourceFamilyCore SourceToken source Carrier sourceMeasure

/-- Named Borel-view constructor, retaining the exact pushforward source law. -/
def d37AdmittedSourceBorelView
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {Parent : Type uX} {View : Type uX}
    [MeasurableSpace Parent] [MeasurableSpace View]
    {parentMeasure : Measure Parent}
    (parent : D37AdmittedSourceFamilyCore SourceToken source Parent parentMeasure)
    (view : Parent → View) (viewMeasurable : Measurable view) :
    D37AdmittedSourceFamilyCore SourceToken source View
      (Measure.map view parentMeasure) :=
  D37AdmittedSourceFamilyCore.borelView parent view viewMeasurable


/-- Admit the A1 marked source as the Borel marked view of the exact A0 root
family. Its output measure is the A1 lift's original-A0 pushforward. -/
def d37AdmitA1MarkedSourceLift
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {MarkPayload : Type uK} {OwnerProvenance : Type uO}
    {ParentPayload : Type uP} {ContextPayload : Type uC}
    {PhaseSpaceFibre : Type uG} {SourceCoordinateFibre : Type uD}
    {DenominatorPayload : Type uY}
    (epsilon : ℝ≥0) (sourceDatum : A0OriginalSourceDatum)
    (root : D37AdmittedSourceFamilyCore SourceToken source
      A0GrandCanonicalSpace
      (a0OriginalGrandCanonicalMeasure epsilon sourceDatum))
    (lift : A1OriginalMarkedSourceLift SourceToken source MarkPayload
      OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
      SourceCoordinateFibre DenominatorPayload epsilon sourceDatum) :
    D37AdmittedSourceFamilyCore SourceToken source
      (A1MarkedSourceRecord SourceToken source A0GrandCanonicalSpace
        MarkPayload OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
        SourceCoordinateFibre DenominatorPayload)
      lift.markedSourceMeasure :=
  Eq.mpr
    (by
      change lift.markedSourceMeasure =
        Measure.map lift.markedSourceLift
          (a0OriginalGrandCanonicalMeasure epsilon sourceDatum)
      exact lift.markedSourceMeasureIsOriginalA0Pushforward)
    (D37AdmittedSourceFamilyCore.borelView root lift.markedSourceLift
      lift.markedSourceLiftMeasurable)


/-- Named A0 root-family constructor. -/
def d37AdmitA0Root
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    (epsilon : ℝ≥0) (seed : A0OriginalSourceDatum)
    (seedSourceIdentity : SourceIdentity SourceToken)
    (seedSourceIdentityIsRoot : seedSourceIdentity = source) :
    D37AdmittedSourceFamilyCore SourceToken source A0GrandCanonicalSpace
      (a0OriginalGrandCanonicalMeasure epsilon seed) :=
  D37AdmittedSourceFamilyCore.a0Root epsilon seed seedSourceIdentity
    seedSourceIdentityIsRoot

/-- Named R1 chart-family constructor, tied to the original A0 mother law. -/
def d37AdmitR1Chart
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {Chart : Type uC} {Record : Type uX} {CompleteRecord : Type uR}
    [MeasurableSpace Record]
    (atlas : D37R1SourceAtlas Chart Record SourceToken CompleteRecord)
    (chart : Chart) (epsilon : ℝ≥0) (seed : A0OriginalSourceDatum)
    (motherIsOriginalA0 :
      atlas.motherSourceMeasure = a0OriginalGrandCanonicalMeasure epsilon seed)
    (chartSourceMatches :
      ∀ x, x ∈ atlas.chartDomain chart →
        atlas.chartSourceIdentity chart x = source) :
    D37AdmittedSourceFamilyCore SourceToken source Record
      (d37R1AtlasChartMeasure atlas chart) :=
  D37AdmittedSourceFamilyCore.r1Chart atlas chart epsilon seed
    motherIsOriginalA0 chartSourceMatches

/-- Named R2 disjoint Borel-cell restriction constructor. -/
def d37AdmitR2PartitionCell
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {Index : Type uI} {Parent : Type uX} [MeasurableSpace Parent]
    {parentMeasure : Measure Parent}
    (parent : D37AdmittedSourceFamilyCore SourceToken source Parent parentMeasure)
    (cell : Index → Set Parent)
    (partition : D37R2DisjointBorelPartition Parent Index parentMeasure cell)
    (index : Index) :
    D37AdmittedSourceFamilyCore SourceToken source Parent
      (Measure.restrict parentMeasure (cell index)) :=
  D37AdmittedSourceFamilyCore.r2DisjointPartitionCell
    parent cell partition index

/-- Named finite same-generator iterate constructor. -/
def d37AdmitFiniteSameGeneratorIterate
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {Parent : Type uX} [MeasurableSpace Parent]
    {parentMeasure : Measure Parent}
    (parent : D37AdmittedSourceFamilyCore SourceToken source Parent parentMeasure)
    (finite : D37PSC3FiniteGeneratorClosure SourceToken source Parent parentMeasure)
    (n : ℕ) :
    D37AdmittedSourceFamilyCore SourceToken source Parent
      (d37PSC3FiniteIterateMeasure finite n) :=
  D37AdmittedSourceFamilyCore.finiteSameGeneratorIterate parent finite n

/-- Named countable same-generator path-family constructor. -/
def d37AdmitCountableSameGeneratorIterate
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {Parent : Type uX} [MeasurableSpace Parent]
    {parentMeasure : Measure Parent}
    (parent : D37AdmittedSourceFamilyCore SourceToken source Parent parentMeasure)
    (finite : D37PSC3FiniteGeneratorClosure SourceToken source Parent parentMeasure)
    {CountableCarrier : Type uC} [MeasurableSpace CountableCarrier]
    {countableMeasure : Measure CountableCarrier}
    {FinitePrefixCarrier : ℕ → Type uX}
    [∀ n, MeasurableSpace (FinitePrefixCarrier n)]
    (countable : D37PSC3CountableGeneratorClosure finite CountableCarrier
      countableMeasure FinitePrefixCarrier) :
    D37AdmittedSourceFamilyCore SourceToken source CountableCarrier countableMeasure :=
  D37AdmittedSourceFamilyCore.countableSameGeneratorIterate
    parent finite countable

/-- Named R3 parent-fibre constructor, normalized by its own denominator. -/
def d37AdmitR3ParentFibre
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {Parent : Type uX} {Child : Type uX}
    [MeasurableSpace Parent] [MeasurableSpace Child]
    {parentMeasure : Measure Parent}
    (parent : D37AdmittedSourceFamilyCore SourceToken source Parent parentMeasure)
    (extension : D37R3ParentDependentExtension Parent Child)
    (parentPoint : Parent) :
    D37AdmittedSourceFamilyCore SourceToken source Child
      (extension.conditionalKernel parentPoint) :=
  D37AdmittedSourceFamilyCore.r3ParentFibre parent extension parentPoint

/-- PSC-5 A0 source-measure receipt: the same original mother source,
root partition and forbidden-event residual restriction are used throughout. -/
structure D37PSC5A0SourceMeasureEventReceipt
    (epsilon : ℝ≥0) (sourceDatum : A0OriginalSourceDatum)
    (forbiddenRegion : Set A0Position)
    (forbiddenEventMeasurable :
      MeasurableSet (a0ForbiddenEvent forbiddenRegion))
    (rootBounds : A0RootPartitionFinitePositive epsilon
      sourceDatum.density sourceDatum.density_h1) where
  originalMotherMeasure : Measure A0GrandCanonicalSpace
  originalMotherMeasureIsA0 :
    originalMotherMeasure =
      a0OriginalGrandCanonicalMeasure epsilon sourceDatum
  originalRootPartition : ℝ≥0∞
  originalRootPartitionIsMotherMass :
    originalRootPartition = originalMotherMeasure Set.univ
  originalRootPartitionLowerBound : 1 ≤ originalRootPartition
  originalRootPartitionFinite : originalMotherMeasure Set.univ < ∞
  originalResidualMeasure : Measure A0GrandCanonicalSpace
  originalResidualMeasureIsExactRestriction :
    originalResidualMeasure =
      Measure.restrict originalMotherMeasure
        (a0ForbiddenEvent forbiddenRegion)
  originalResidualPartition : ℝ≥0∞
  originalResidualPartitionIsSameResidualMass :
    originalResidualPartition = originalResidualMeasure Set.univ
  originalResidualPartitionLowerBound : 1 ≤ originalResidualPartition
  rootProbabilityMeasure : ProbabilityMeasure A0GrandCanonicalSpace
  rootProbabilityMeasureIsOriginalNormalization :
    rootProbabilityMeasure =
      a0RootProbabilityMeasure epsilon sourceDatum.density
        sourceDatum.density_h1 rootBounds
  residualUsesNoNewNormalization :
    originalResidualMeasure =
      Measure.restrict
        (a0OriginalGrandCanonicalMeasure epsilon sourceDatum)
        (a0ForbiddenEvent forbiddenRegion)


/-- Construct the PSC-5 A0 receipt directly from the original A0 source and
its finite mother-measure witness. -/
noncomputable def d37PSC5A0SourceMeasureReceiptOfA0
    (epsilon : ℝ≥0) (sourceDatum : A0OriginalSourceDatum)
    (forbiddenRegion : Set A0Position)
    (forbiddenEventMeasurable :
      MeasurableSet (a0ForbiddenEvent forbiddenRegion))
    (rootBounds : A0RootPartitionFinitePositive epsilon
      sourceDatum.density sourceDatum.density_h1) :
    D37PSC5A0SourceMeasureEventReceipt epsilon sourceDatum forbiddenRegion
      forbiddenEventMeasurable rootBounds :=
  { originalMotherMeasure :=
      a0OriginalGrandCanonicalMeasure epsilon sourceDatum
    originalMotherMeasureIsA0 := rfl
    originalRootPartition := a0OriginalRootPartition epsilon sourceDatum
    originalRootPartitionIsMotherMass := rfl
    originalRootPartitionLowerBound :=
      a0RootPartition_lower epsilon sourceDatum.density sourceDatum.density_h1
    originalRootPartitionFinite :=
      rootBounds.motherMeasureIsFinite.measure_univ_lt_top
    originalResidualMeasure :=
      a0ResidualMeasure epsilon sourceDatum.density
        sourceDatum.density_h1 forbiddenRegion
    originalResidualMeasureIsExactRestriction := rfl
    originalResidualPartition :=
      a0ResidualPartition epsilon sourceDatum.density
        sourceDatum.density_h1 forbiddenRegion
    originalResidualPartitionIsSameResidualMass := rfl
    originalResidualPartitionLowerBound :=
      a0ResidualPartition_lower epsilon sourceDatum.density
        sourceDatum.density_h1 forbiddenRegion forbiddenEventMeasurable
    rootProbabilityMeasure :=
      a0RootProbabilityMeasure epsilon sourceDatum.density
        sourceDatum.density_h1 rootBounds
    rootProbabilityMeasureIsOriginalNormalization := rfl
    residualUsesNoNewNormalization := rfl }


/-- PSC-5 source receipt constructor from a Borel forbidden region; the
grand-canonical event measurability is proved stratumwise in A0. -/
noncomputable def d37PSC5A0SourceMeasureReceiptOfBorelRegion
    (epsilon : ℝ≥0) (sourceDatum : A0OriginalSourceDatum)
    (forbiddenRegion : Set A0Position)
    (forbiddenRegionMeasurable : MeasurableSet forbiddenRegion)
    (rootBounds : A0RootPartitionFinitePositive epsilon
      sourceDatum.density sourceDatum.density_h1) :
    D37PSC5A0SourceMeasureEventReceipt epsilon sourceDatum forbiddenRegion
      (a0ForbiddenEvent_measurable forbiddenRegion forbiddenRegionMeasurable)
      rootBounds :=
  d37PSC5A0SourceMeasureReceiptOfA0 epsilon sourceDatum forbiddenRegion
    (a0ForbiddenEvent_measurable forbiddenRegion forbiddenRegionMeasurable)
    rootBounds

/-- PSC-5 source/owner integrity on the original A0 mother source. -/
structure D37PSC5SourceIntegrityCore
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (OwnerToken : Type uO) (OccurrenceToken : Type uE)
    (GenealogyPayload : Type uG) (OwnerProvenance : Type uOV)
    (OccurrencePayload : Type uEV) (ChronologyPayload : Type uT)
    (InsertionProvenance AliasPayload IncidencePayload : Type uIV)
    (OwnerIndex : Type uOI) (OccurrenceIndex : Type uEI)
    (AliasIndex : Type uAI) (IncidenceIndex : Type uII)
    (SourceFactor : Type uSF) [Zero SourceFactor]
    (registry : OwnerRegistryRecord OwnerToken OccurrenceToken SourceToken source
      GenealogyPayload OwnerProvenance OccurrencePayload ChronologyPayload
      InsertionProvenance AliasPayload IncidencePayload
      OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex) where
  sourceIdentityOfA0Point :
    A0GrandCanonicalSpace → SourceIdentity SourceToken
  sourceIdentityOfA0PointIsFixed :
    ∀ point, sourceIdentityOfA0Point point = source
  ownerRegistryIsOriginal : Prop
  ownerRegistryOriginalReceipt : ownerRegistryIsOriginal
  everyRegistryOwnerRetainsRootSource :
    ∀ owner, (registry.owners owner).source = source
  occurrenceToOwner : OccurrenceIndex → OwnerIndex
  occurrenceToOwnerIsRegistryIncidence :
    occurrenceToOwner = registry.occurrence_owner
  ownerGenerationAccounting :
    D37GenerationQualifiedOwnerAccounting OwnerIndex OccurrenceIndex SourceFactor
      registry.first_occurrence registry.occurrence_owner
  ownerOnceIntegrity : Prop
  ownerOnceIntegrityReceipt : ownerOnceIntegrity
  sourceMeasureIsOriginalA0Mother : Prop
  sourceMeasureReceipt : sourceMeasureIsOriginalA0Mother


/-! ## Source-native PSC-5 receipt and complete integrity bundle -/

/-- Native-state A0 receipt from the AnTT D37 source record. The forbidden
position region is state-indexed; every state therefore uses a restriction
of the same original A0 mother measure and its own fibre denominator. -/
structure D37PSC5A0SourceMeasureReceipt
    (NativeD37State : Type*) where
  epsilon : ℝ≥0
  epsilon_positive : epsilon ≠ 0
  primitive_source : A0OriginalSourceDatum
  forbidden_positions : NativeD37State → Set A0Position
  forbidden_positions_measurable :
    ∀ x, MeasurableSet (forbidden_positions x)

/-- The original A0 mother measure fixed by the native-state receipt. -/
noncomputable def d37PSC5MotherSourceMeasure
    {NativeD37State : Type*}
    (receipt : D37PSC5A0SourceMeasureReceipt NativeD37State) :
    Measure A0GrandCanonicalSpace :=
  a0OriginalGrandCanonicalMeasure receipt.epsilon receipt.primitive_source

/-- State-conditioned source fibre: restriction of the same mother source. -/
noncomputable def d37PSC5StateContextMeasure
    {NativeD37State : Type*}
    (receipt : D37PSC5A0SourceMeasureReceipt NativeD37State)
    (x : NativeD37State) : Measure A0GrandCanonicalSpace :=
  a0ResidualMeasure receipt.epsilon receipt.primitive_source.density
    receipt.primitive_source.density_h1 (receipt.forbidden_positions x)

/-- The context denominator is the mass of that exact original-source fibre. -/
noncomputable def d37PSC5StateDenominator
    {NativeD37State : Type*}
    (receipt : D37PSC5A0SourceMeasureReceipt NativeD37State)
    (x : NativeD37State) : ℝ≥0∞ :=
  a0ResidualPartition receipt.epsilon receipt.primitive_source.density
    receipt.primitive_source.density_h1 (receipt.forbidden_positions x)

theorem d37PSC5StateDenominator_eq_context_mass
    {NativeD37State : Type*}
    (receipt : D37PSC5A0SourceMeasureReceipt NativeD37State)
    (x : NativeD37State) :
    d37PSC5StateDenominator receipt x =
      d37PSC5StateContextMeasure receipt x Set.univ := rfl

theorem d37PSC5StateDenominator_eq_original_fiber_mass
    {NativeD37State : Type*}
    (receipt : D37PSC5A0SourceMeasureReceipt NativeD37State)
    (x : NativeD37State) :
    d37PSC5StateDenominator receipt x =
      d37PSC5MotherSourceMeasure receipt
        (a0ForbiddenEvent (receipt.forbidden_positions x)) := by
  exact a0ResidualPartition_eq_root_event receipt.epsilon
    receipt.primitive_source.density receipt.primitive_source.density_h1
    (receipt.forbidden_positions x)
    (a0ForbiddenEvent_measurable (receipt.forbidden_positions x)
      (receipt.forbidden_positions_measurable x))

theorem d37PSC5StateDenominator_positive
    {NativeD37State : Type*}
    (receipt : D37PSC5A0SourceMeasureReceipt NativeD37State)
    (x : NativeD37State) :
    1 ≤ d37PSC5StateDenominator receipt x :=
  a0ResidualPartition_lower receipt.epsilon
    receipt.primitive_source.density receipt.primitive_source.density_h1
    (receipt.forbidden_positions x)
    (a0ForbiddenEvent_measurable (receipt.forbidden_positions x)
      (receipt.forbidden_positions_measurable x))

/-- Full PSC-5 integrity: the R1 atlas is tied to the original A0 mother
measure and immutable source identity, while owner accounting is tied to
the very same registry. -/
structure D37PSC5SourceIntegrity
    {NativeD37State : Type*}
    (a0Receipt : D37PSC5A0SourceMeasureReceipt NativeD37State)
    (Chart CompleteSourceRecord : Type*)
    {SourceToken : Type*} {source : SourceIdentity SourceToken}
    {OwnerToken OccurrenceToken GenealogyPayload OwnerProvenance : Type*}
    {OccurrencePayload ChronologyPayload InsertionProvenance AliasPayload
      IncidencePayload : Type*}
    {OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex : Type*}
    (registry : OwnerRegistryRecord OwnerToken OccurrenceToken SourceToken source
      GenealogyPayload OwnerProvenance OccurrencePayload ChronologyPayload
      InsertionProvenance AliasPayload IncidencePayload
      OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex) where
  r1Atlas :
    D37R1SourceAtlas Chart A0GrandCanonicalSpace SourceToken CompleteSourceRecord
  r1AtlasUsesOriginalA0MotherMeasure :
    r1Atlas.motherSourceMeasure = d37PSC5MotherSourceMeasure a0Receipt
  r1AtlasUsesRegistrySourceIdentity :
    ∀ (c : Chart) (x : A0GrandCanonicalSpace),
      x ∈ r1Atlas.chartDomain c →
        r1Atlas.chartSourceIdentity c x = source
  ownerAccounting :
    D37GenerationQualifiedOwnerAccounting OwnerIndex OccurrenceIndex ℝ
      registry.first_occurrence registry.occurrence_owner



/-- PSC-5: every registered owner is fresh at exactly its first-insertion
generation under the registry's own occurrence maps. -/
theorem d37PSC5OwnerFreshAtFirstGeneration
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {OwnerToken : Type uO} {OccurrenceToken : Type uE}
    {GenealogyPayload : Type uG} {OwnerProvenance : Type uOV}
    {OccurrencePayload : Type uEV} {ChronologyPayload : Type uT}
    {InsertionProvenance AliasPayload IncidencePayload : Type uIV}
    {OwnerIndex : Type uOI} {OccurrenceIndex : Type uEI}
    {AliasIndex : Type uAI} {IncidenceIndex : Type uII}
    {SourceFactor : Type uSF} [Zero SourceFactor]
    {registry : OwnerRegistryRecord OwnerToken OccurrenceToken SourceToken source
      GenealogyPayload OwnerProvenance OccurrencePayload ChronologyPayload
      InsertionProvenance AliasPayload IncidencePayload
      OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex}
    (integrity : D37PSC5SourceIntegrityCore SourceToken source OwnerToken
      OccurrenceToken GenealogyPayload OwnerProvenance OccurrencePayload
      ChronologyPayload InsertionProvenance AliasPayload IncidencePayload
      OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex SourceFactor registry)
    (owner : OwnerIndex) :
    UGSLean.D37.d37FreshOwnerAtGeneration integrity.ownerGenerationAccounting
      (integrity.ownerGenerationAccounting.ownerFirstGeneration owner) owner :=
  UGSLean.D37.d37OwnerFreshAtFirstGeneration
    integrity.ownerGenerationAccounting owner

/-- PSC-5: the source factor is charged at first insertion and nowhere else. -/
theorem d37PSC5OwnerChargeAtFirstInsertion
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {OwnerToken : Type uO} {OccurrenceToken : Type uE}
    {GenealogyPayload : Type uG} {OwnerProvenance : Type uOV}
    {OccurrencePayload : Type uEV} {ChronologyPayload : Type uT}
    {InsertionProvenance AliasPayload IncidencePayload : Type uIV}
    {OwnerIndex : Type uOI} {OccurrenceIndex : Type uEI}
    {AliasIndex : Type uAI} {IncidenceIndex : Type uII}
    {SourceFactor : Type uSF} [Zero SourceFactor]
    {registry : OwnerRegistryRecord OwnerToken OccurrenceToken SourceToken source
      GenealogyPayload OwnerProvenance OccurrencePayload ChronologyPayload
      InsertionProvenance AliasPayload IncidencePayload
      OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex}
    (integrity : D37PSC5SourceIntegrityCore SourceToken source OwnerToken
      OccurrenceToken GenealogyPayload OwnerProvenance OccurrencePayload
      ChronologyPayload InsertionProvenance AliasPayload IncidencePayload
      OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex SourceFactor registry)
    (owner : OwnerIndex) :
    integrity.ownerGenerationAccounting.generationCharge
      (integrity.ownerGenerationAccounting.ownerFirstGeneration owner) owner =
      integrity.ownerGenerationAccounting.sourceFactor owner :=
  integrity.ownerGenerationAccounting.generationChargeAtFirstInsertion owner

/-- PSC-5: no later or earlier generation can charge the same owner again. -/
theorem d37PSC5OwnerChargeZeroOffFirstInsertion
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {OwnerToken : Type uO} {OccurrenceToken : Type uE}
    {GenealogyPayload : Type uG} {OwnerProvenance : Type uOV}
    {OccurrencePayload : Type uEV} {ChronologyPayload : Type uT}
    {InsertionProvenance AliasPayload IncidencePayload : Type uIV}
    {OwnerIndex : Type uOI} {OccurrenceIndex : Type uEI}
    {AliasIndex : Type uAI} {IncidenceIndex : Type uII}
    {SourceFactor : Type uSF} [Zero SourceFactor]
    {registry : OwnerRegistryRecord OwnerToken OccurrenceToken SourceToken source
      GenealogyPayload OwnerProvenance OccurrencePayload ChronologyPayload
      InsertionProvenance AliasPayload IncidencePayload
      OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex}
    (integrity : D37PSC5SourceIntegrityCore SourceToken source OwnerToken
      OccurrenceToken GenealogyPayload OwnerProvenance OccurrencePayload
      ChronologyPayload InsertionProvenance AliasPayload IncidencePayload
      OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex SourceFactor registry)
    (owner : OwnerIndex) (generation : ℕ)
    (h : generation ≠ integrity.ownerGenerationAccounting.ownerFirstGeneration owner) :
    integrity.ownerGenerationAccounting.generationCharge generation owner = 0 :=
  integrity.ownerGenerationAccounting.generationChargeZeroOffFirstInsertion
    owner generation h

end UGSLean.D37Admission
