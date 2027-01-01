import UGSLean.Source
import Mathlib.MeasureTheory.Measure.Map
import Mathlib.MeasureTheory.Measure.Restrict
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.Probability.Kernel.Basic

/-!
# Unified canonical source measure and RN descent
AnTT port: UGS-Rattle/antt/src/UnifiedSourceMeasure.antt
All context laws descend from one A0 mother measure through source-preserving
maps, weighted restrictions, actual fibre denominators and RN receipts.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal

namespace UGSLean.UnifiedSourceMeasure

open UGSLean.Source

universe uS uR uT uC uD uX uY uE uA

/-- Unique canonical complete-source-record map and its exact A0
pushforward measure family. -/
structure UGSII_UnifiedCanonicalSourceMeasure
    (SourceToken CompleteSourceRecord A0Space A0Mark : Type*)
    (A0H1 : (A0Mark → ℝ≥0∞) → Type*)
    (sourceIdentity : A0Space → SourceIdentity SourceToken)
    (a0GrandCanonicalMeasure :
      (epsilon : ℝ≥0) → (f0 : A0Mark → ℝ≥0∞) → A0H1 f0 → Measure A0Space)
    [MeasurableSpace A0Space] [MeasurableSpace CompleteSourceRecord] where
  canonicalSourceRecordMap : A0Space → CompleteSourceRecord
  canonicalSourceRecordMapMeasurable : Measurable canonicalSourceRecordMap
  sourceIdentityOfRecord : CompleteSourceRecord → SourceIdentity SourceToken
  sourceIdentityIsPreserved :
    ∀ omega,
      sourceIdentityOfRecord (canonicalSourceRecordMap omega) = sourceIdentity omega
  canonicalSourceMeasure :
    (epsilon : ℝ≥0) → (f0 : A0Mark → ℝ≥0∞) → A0H1 f0 →
      Measure CompleteSourceRecord
  canonicalSourceMeasureIsExactA0Pushforward :
    ∀ epsilon f0 h1,
      canonicalSourceMeasure epsilon f0 h1 =
        Measure.map canonicalSourceRecordMap (a0GrandCanonicalMeasure epsilon f0 h1)

/-- Context-specific weighted restriction and pushforward on the same
canonical source-record carrier. -/
structure UGSII_ContextSourceMeasure
    (CompleteSourceRecord ContextCarrier DenominatorPayload : Type*)
    [MeasurableSpace CompleteSourceRecord] [MeasurableSpace ContextCarrier]
    (canonicalSourceMeasure : Measure CompleteSourceRecord) where
  contextDomain : Set CompleteSourceRecord
  contextDomainMeasurable : MeasurableSet contextDomain
  localWeight : CompleteSourceRecord → ℝ≥0∞
  localWeightMeasurable : Measurable localWeight
  chartCoordinateMap : CompleteSourceRecord → ContextCarrier
  chartCoordinateMapMeasurable : Measurable chartCoordinateMap
  weightedContextSourceMeasure : Measure CompleteSourceRecord
  weightedContextSourceMeasureIsExactCanonicalWeightedRestriction :
    weightedContextSourceMeasure =
      Measure.withDensity
        (Measure.restrict canonicalSourceMeasure contextDomain) localWeight
  contextSourceMeasure : Measure ContextCarrier
  contextSourceMeasureIsExactChartPushforward :
    contextSourceMeasure = Measure.map chartCoordinateMap weightedContextSourceMeasure
  actualFibreSourceMeasure : ContextCarrier → Measure CompleteSourceRecord
  actualFibreDomainMeasurable :
    ∀ context, MeasurableSet {record | chartCoordinateMap record = context}
  actualFibreMeasureIsExactRestriction :
    ∀ context,
      actualFibreSourceMeasure context =
        Measure.restrict weightedContextSourceMeasure
          {record | chartCoordinateMap record = context}
  denominatorPayload : ContextCarrier → DenominatorPayload
  denominatorValue : DenominatorPayload → ℝ≥0∞
  denominatorIsActualFibreMass :
    ∀ context,
      denominatorValue (denominatorPayload context) =
        (actualFibreSourceMeasure context) Set.univ
  denominatorNonzeroOnAdmittedContext :
    ∀ context, denominatorValue (denominatorPayload context) ≠ 0

/-- A chart transition is supported only on a common-source overlap, and
its RN density compares transported restrictions of the actual context laws. -/
structure UGSII_UnifiedRNChartTransition
    (ChartLeft ChartRight SourceToken : Type*)
    (source : SourceIdentity SourceToken)
    (leftSource : ChartLeft → SourceIdentity SourceToken)
    (rightSource : ChartRight → SourceIdentity SourceToken)
    (leftOverlap : Set ChartLeft) (rightOverlap : Set ChartRight)
    [MeasurableSpace ChartLeft] [MeasurableSpace ChartRight]
    (leftContextMeasure : Measure ChartLeft)
    (rightContextMeasure : Measure ChartRight)
    (transition : ChartLeft → ChartRight)
    (inverseTransition : ChartRight → ChartLeft)
    (rho : ChartRight → ℝ≥0∞) where
  leftOverlapMeasurable : MeasurableSet leftOverlap
  rightOverlapMeasurable : MeasurableSet rightOverlap
  transitionMeasurable : Measurable transition
  inverseTransitionMeasurable : Measurable inverseTransition
  overlapIsSameSourceLeft :
    ∀ x, x ∈ leftOverlap → leftSource x = source
  overlapIsSameSourceRight :
    ∀ y, y ∈ rightOverlap → rightSource y = source
  transitionMapsActualOverlap :
    ∀ x, x ∈ leftOverlap → transition x ∈ rightOverlap
  inverseMapsActualOverlap :
    ∀ y, y ∈ rightOverlap → inverseTransition y ∈ leftOverlap
  transitionInverseLeft :
    ∀ x, x ∈ leftOverlap → inverseTransition (transition x) = x
  transitionInverseRight :
    ∀ y, y ∈ rightOverlap → transition (inverseTransition y) = y
  leftRestrictedMeasure : Measure ChartLeft
  leftRestrictedMeasureIsExactOverlapRestriction :
    leftRestrictedMeasure = Measure.restrict leftContextMeasure leftOverlap
  rightRestrictedMeasure : Measure ChartRight
  rightRestrictedMeasureIsExactOverlapRestriction :
    rightRestrictedMeasure = Measure.restrict rightContextMeasure rightOverlap
  rnDensityMeasurable : Measurable rho
  exactRNChangeOfChart :
    Measure.map transition leftRestrictedMeasure =
      Measure.withDensity rightRestrictedMeasure rho

/-- Triple-chart consistency: both coordinates and RN densities obey the
cocycle on the common triple-source domain. -/
structure UGSII_UnifiedRNTripleCocycle
    (ChartX ChartY ChartZ : Type*)
    [MeasurableSpace ChartX] [MeasurableSpace ChartY]
    (tripleSourceDomain : Set ChartX)
    (yzCommonDomain : Set ChartY) (xzCommonDomain : Set ChartX)
    (transitionXY : ChartX → ChartY)
    (transitionYZ : ChartY → ChartZ)
    (transitionXZ : ChartX → ChartZ)
    (rhoXY : ChartX → ℝ≥0∞)
    (rhoYZ : ChartY → ℝ≥0∞)
    (rhoXZ : ChartX → ℝ≥0∞) where
  tripleSourceDomainMeasurable : MeasurableSet tripleSourceDomain
  yzCommonDomainMeasurable : MeasurableSet yzCommonDomain
  xzCommonDomainMeasurable : MeasurableSet xzCommonDomain
  transitionXYMapsTripleSourceToYZCommonDomain :
    ∀ x, x ∈ tripleSourceDomain → transitionXY x ∈ yzCommonDomain
  tripleSourceDomainInsideXZCommonDomain :
    ∀ x, x ∈ tripleSourceDomain → x ∈ xzCommonDomain
  chartPathIndependent :
    ∀ x, x ∈ tripleSourceDomain → transitionYZ (transitionXY x) = transitionXZ x
  rnDensitiesMeasurable :
    Measurable rhoXY ∧ Measurable rhoYZ ∧ Measurable rhoXZ
  rnDensitiesSatisfyCocycle :
    ∀ x, x ∈ tripleSourceDomain →
      rhoXZ x = rhoXY x * rhoYZ (transitionXY x)

/-- The denominator ledger keeps context-specific D_D, D_E, D_3,
bar-D and Z_epsilon(F_M) typed separately. -/
structure UGSII_UnifiedDenominatorLedger
    (MEParent GlobalParent : Type*) where
  D_D : GlobalParent → ℝ≥0∞
  D_E : MEParent → ℝ≥0∞
  Z_E : MEParent → ℝ≥0∞
  Z_epsilon_F_M : MEParent → ℝ≥0∞
  D_3 : GlobalParent → ℝ≥0∞
  bar_D : GlobalParent → ℝ≥0∞
  D_EActualSuffixFibreMass : MEParent → Prop
  D_EEqualsZ_E : ∀ parent, D_E parent = Z_E parent
  Z_EEqualsRootContextPartition :
    ∀ parent, Z_E parent = Z_epsilon_F_M parent
  distinctContextDenominatorsAreNotIdentified : Prop
  noCrossContextDenominatorSubstitutionReceipt :
    distinctContextDenominatorsAreNotIdentified

/-- Two-sided disintegration of the same parent/suffix joint source measure.
Both formulae are equal to one Pi measure. -/
structure UGSII_Pi103UnifiedDisintegration
    (Parent Suffix : Type*)
    [MeasurableSpace Parent] [MeasurableSpace Suffix]
    (betaE beta0E : Measure Parent)
    (DE : Parent → ℝ≥0∞)
    (muME : Parent → Measure Suffix)
    (kappaE : Kernel Parent Suffix)
    (suffixMarginal : Measure Suffix)
    (parentGivenSuffix : Kernel Suffix Parent) where
  DEIsActualSuffixFibreMass :
    ∀ parent, DE parent = (muME parent) Set.univ
  kappaEIsNormalizedActualSuffixFibre :
    ∀ parent, kappaE parent = (DE parent)⁻¹ • muME parent
  Pi103 : Measure (Parent × Suffix)
  Pi103ParentFirst :
    ∀ event,
      Pi103 event =
        ∫⁻ parent, (kappaE parent) {suffix | (parent, suffix) ∈ event} ∂betaE
  Pi103SuffixFirst :
    ∀ event,
      Pi103 event =
        ∫⁻ suffix, (parentGivenSuffix suffix) {parent | (parent, suffix) ∈ event}
          ∂suffixMarginal
  betaEIsBeta0WeightedByDE : betaE = Measure.withDensity beta0E DE

/-- Global descent: every context uses the same canonical source measure;
R1 RN cocycles, R2 partitions and R3 Pi_103 disintegration remain distinct
receiving systems. -/
structure UGSII_GlobalSourceMeasureDescent
    (SourceToken CompleteSourceRecord A0Space A0Mark ContextIndex : Type*)
    (A0H1 : (A0Mark → ℝ≥0∞) → Type*)
    (sourceIdentity : A0Space → SourceIdentity SourceToken)
    (a0GrandCanonicalMeasure :
      (epsilon : ℝ≥0) → (f0 : A0Mark → ℝ≥0∞) → A0H1 f0 → Measure A0Space)
    (ContextCarrier : ContextIndex → Type*)
    [MeasurableSpace A0Space] [MeasurableSpace CompleteSourceRecord]
    [∀ i, MeasurableSpace (ContextCarrier i)]
    (canonicalSource :
      UGSII_UnifiedCanonicalSourceMeasure SourceToken CompleteSourceRecord
        A0Space A0Mark A0H1 sourceIdentity a0GrandCanonicalMeasure) where
  contextMeasure :
    (i : ContextIndex) → (epsilon : ℝ≥0) →
      (f0 : A0Mark → ℝ≥0∞) → (h1 : A0H1 f0) →
        UGSII_ContextSourceMeasure CompleteSourceRecord (ContextCarrier i)
          ℝ≥0∞ (canonicalSource.canonicalSourceMeasure epsilon f0 h1)
  everyContextUsesSameCanonicalMeasure : (i : ContextIndex) → Prop
  contextCommonSourceReceipt :
    ∀ i, everyContextUsesSameCanonicalMeasure i
  R1OverlapRNCocycleSystem : Prop
  RNTripleCocycleReceipt : R1OverlapRNCocycleSystem
  R2DisjointSourceRestrictionSystem : Prop
  R2CountablePartitionReceipt : R2DisjointSourceRestrictionSystem
  R3ParentSuffixKernelDisintegration : Prop
  R3Pi103Receipt : R3ParentSuffixKernelDisintegration

end UGSLean.UnifiedSourceMeasure
