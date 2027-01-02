import Mathlib
import Mathlib.Probability.Kernel.Basic
import UGSLean.Source
import UGSLean.SW1
import UGSLean.D37Admission

/-!
# A7 — canonical fibre normalization and RN descent

AnTT source: `UGS-Rattle/antt/src/A7.antt`.
Each context retains its own source domain, native weight, coordinate map,
fibre law and denominator. R1 is restricted to a genuine common-source
overlap; R2 remains a disjoint mother restriction; R3 is parent-directed.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal ProbabilityTheory

namespace UGSLean.A7

open UGSLean.Source

universe uΩ uX uY uS uR uT uP uD uW uN uI

/-- One canonical context fibre on a fixed mother source. -/
structure A7CanonicalContextFibre
    (CanonicalSource : Type uΩ) (ContextCarrier : Type uX)
    (Parent : Type uP) (DenominatorPayload : Type uD)
    (WeightPayload : Type uW) (CoordinatePayload : Type uN)
    [MeasurableSpace CanonicalSource] [MeasurableSpace ContextCarrier]
    (masterMeasure : Measure CanonicalSource) where
  contextSourceDomain : Set CanonicalSource
  contextSourceDomainMeasurable : MeasurableSet contextSourceDomain
  sourceNativeWeight : CanonicalSource → ℝ≥0∞
  sourceNativeWeightMeasurable : Measurable sourceNativeWeight
  coordinateMap : CanonicalSource → ContextCarrier
  coordinateMapMeasurable : Measurable coordinateMap
  coordinatePayload : CoordinatePayload
  contextWeightPayload : WeightPayload
  weightedSourceRestriction : Measure CanonicalSource
  contextSourceMeasure : Measure ContextCarrier
  contextParentFibreMeasure : Parent → Measure ContextCarrier
  parentFibreSourceDomain : Parent → Set CanonicalSource
  parentFibreSourceDomainMeasurable :
    ∀ parent, MeasurableSet (parentFibreSourceDomain parent)
  contextParentFibreIsSourcePushforward :
    ∀ parent,
      contextParentFibreMeasure parent =
        Measure.map coordinateMap
          (Measure.restrict weightedSourceRestriction (parentFibreSourceDomain parent))
  contextDenominator : Parent → DenominatorPayload
  denominatorValue : DenominatorPayload → ℝ≥0∞
  denominatorIsActualFibreMass :
    ∀ parent,
      denominatorValue (contextDenominator parent) =
        contextParentFibreMeasure parent Set.univ
  normalizedContextFibreKernel : Kernel Parent ContextCarrier
  normalizedFibreIsActualDenominatorInverse :
    ∀ parent,
      normalizedContextFibreKernel parent =
        (denominatorValue (contextDenominator parent))⁻¹ •
          contextParentFibreMeasure parent
  denominatorIsNonzero :
    ∀ parent, denominatorValue (contextDenominator parent) ≠ 0
  normalizedContextFibreIsMarkov :
    IsMarkovKernel normalizedContextFibreKernel

/-- The precise E-side parent denominator identity. -/
structure A7ESideActualParentDenominator
    (Parent : Type uP) (DenominatorPayload : Type uD)
    (denominatorValue : DenominatorPayload → ℝ≥0∞)
    (D_E Z_E Z_epsilon_F : Parent → DenominatorPayload) where
  D_EIsZ_E : ∀ parent, D_E parent = Z_E parent
  Z_EIsRootContextPartition : ∀ parent, Z_E parent = Z_epsilon_F parent
  actualEDenominatorValue :
    ∀ parent, denominatorValue (D_E parent) =
      denominatorValue (Z_epsilon_F parent)

/-- Typed denominator ledger; the five context denominators remain distinct. -/
structure A7DistinctContextDenominatorLedger
    (GlobalBase : Type uY) (Parent : Type uP)
    (DenominatorPayload : Type uD)
    (D_D : GlobalBase → DenominatorPayload)
    (D_E : Parent → DenominatorPayload)
    (D_3 : GlobalBase → DenominatorPayload)
    (bar_D : GlobalBase → DenominatorPayload)
    (Z_epsilon : Parent → DenominatorPayload)
    (denominatorValue : DenominatorPayload → ℝ≥0∞) where
  D_DValue : GlobalBase → ℝ≥0∞
  D_EValue : Parent → ℝ≥0∞
  D_3Value : GlobalBase → ℝ≥0∞
  bar_DValue : GlobalBase → ℝ≥0∞
  Z_epsilonValue : Parent → ℝ≥0∞
  D_DValueIsSlot : ∀ x, D_DValue x = denominatorValue (D_D x)
  D_EValueIsSlot : ∀ x, D_EValue x = denominatorValue (D_E x)
  D_3ValueIsSlot : ∀ x, D_3Value x = denominatorValue (D_3 x)
  bar_DValueIsSlot : ∀ x, bar_DValue x = denominatorValue (bar_D x)
  Z_epsilonValueIsSlot : ∀ x, Z_epsilonValue x = denominatorValue (Z_epsilon x)

/-- R1 overlap: source-preserving chart transition with an RN density. -/
structure A7R1SourcePreservingRNOverlap
    (CanonicalSource : Type uΩ) (ChartLeft : Type uX) (ChartRight : Type uY)
    (SourceToken : Type uS) (TransitionPayload : Type uT)
    [MeasurableSpace CanonicalSource] [MeasurableSpace ChartLeft]
    [MeasurableSpace ChartRight]
    (source : SourceIdentity SourceToken)
    (leftMeasure : Measure ChartLeft) (rightMeasure : Measure ChartRight)
    (leftOverlap : Set ChartLeft) (rightOverlap : Set ChartRight)
    (transition : ChartLeft → ChartRight) (inverseTransition : ChartRight → ChartLeft)
    (leftSourceIdentity : ChartLeft → SourceIdentity SourceToken)
    (rightSourceIdentity : ChartRight → SourceIdentity SourceToken)
    (rnDensity : ChartRight → ℝ≥0∞) where
  commonSourceDomain : Set CanonicalSource
  commonSourceDomainMeasurable : MeasurableSet commonSourceDomain
  leftCanonicalSourcePoint : ChartLeft → CanonicalSource
  rightCanonicalSourcePoint : ChartRight → CanonicalSource
  leftCanonicalSourcePointMeasurable : Measurable leftCanonicalSourcePoint
  rightCanonicalSourcePointMeasurable : Measurable rightCanonicalSourcePoint
  leftOverlapIsCommonSourceDomain :
    ∀ x, x ∈ leftOverlap ↔ leftCanonicalSourcePoint x ∈ commonSourceDomain
  rightOverlapIsCommonSourceDomain :
    ∀ y, y ∈ rightOverlap ↔ rightCanonicalSourcePoint y ∈ commonSourceDomain
  leftOverlapMeasurable : MeasurableSet leftOverlap
  rightOverlapMeasurable : MeasurableSet rightOverlap
  transitionMeasurable : Measurable transition
  inverseTransitionMeasurable : Measurable inverseTransition
  transitionPayload : TransitionPayload
  transitionLeftIdentity :
    ∀ x, x ∈ leftOverlap → inverseTransition (transition x) = x
  transitionRightIdentity :
    ∀ y, y ∈ rightOverlap → transition (inverseTransition y) = y
  leftIdentityIsSameSource :
    ∀ x, x ∈ leftOverlap → leftSourceIdentity x = source
  rightIdentityIsSameSource :
    ∀ y, y ∈ rightOverlap → rightSourceIdentity y = source
  transitionPreservesSourceIdentity :
    ∀ x, x ∈ leftOverlap →
      rightSourceIdentity (transition x) = leftSourceIdentity x
  transitionPreservesExactCommonSourcePoint :
    ∀ x, x ∈ leftOverlap →
      rightCanonicalSourcePoint (transition x) = leftCanonicalSourcePoint x
  rnDensityMeasurable : Measurable rnDensity
  leftMeasureRestricted : Measure ChartLeft
  leftMeasureRestrictedIsActualOverlapRestriction :
    leftMeasureRestricted = Measure.restrict leftMeasure leftOverlap
  rightMeasureRestricted : Measure ChartRight
  rightMeasureRestrictedIsActualOverlapRestriction :
    rightMeasureRestricted = Measure.restrict rightMeasure rightOverlap
  rnMeasureIdentity :
    Measure.map transition leftMeasureRestricted =
      rightMeasureRestricted.withDensity rnDensity

/-- RN triple cocycle on one triple common-source overlap. -/
/-- The three-chart RN data on one genuine common-source overlap.

All chart measures are pulled back to the same `ChartX` source carrier and
restricted to the triple overlap.  The intermediate and direct density
identities are the original pairwise Radon--Nikodym definitions.  The
multiplicative cocycle itself is not an input: it is derived almost
everywhere from these measure identities and uniqueness of RN densities. -/
structure A7RNTripleCocycle
    (ChartX : Type uX) (ChartY : Type uY) (ChartZ : Type uD)
    [MeasurableSpace ChartX] [MeasurableSpace ChartY]
    [MeasurableSpace ChartZ]
    (overlapXY : Set ChartX) (overlapYZ : Set ChartY)
    (overlapXZ : Set ChartX)
    (rhoXY : ChartX → ℝ≥0∞) (rhoYZ : ChartY → ℝ≥0∞)
    (rhoXZ : ChartX → ℝ≥0∞) (transitionXY : ChartX → ChartY)
    (tripleCommonSourceDomain : Set ChartX)
    (motherReferenceMeasure : Measure ChartX)
    [SigmaFinite (Measure.restrict motherReferenceMeasure tripleCommonSourceDomain)] where
  tripleDomainMeasurable : MeasurableSet tripleCommonSourceDomain
  tripleDomainIsInAllOverlapDomains :
    tripleCommonSourceDomain ⊆ overlapXY ∩ overlapXZ
  transitionYZDefinedOnImage :
    ∀ x, x ∈ tripleCommonSourceDomain → transitionXY x ∈ overlapYZ
  transitionXYMeasurable : Measurable transitionXY
  rhoXYMeasurable : Measurable rhoXY
  rhoYZMeasurable : Measurable rhoYZ
  rhoXZMeasurable : Measurable rhoXZ
  /-- Pullback of the Y-chart measure to the common X-source carrier,
  expressed relative to the pulled-back Z-chart reference measure. -/
  intermediateChartMeasure : Measure ChartX
  intermediateChartMeasureIsYZDensity :
    intermediateChartMeasure =
      (Measure.restrict motherReferenceMeasure tripleCommonSourceDomain).withDensity
        (fun x => rhoYZ (transitionXY x))
  intermediateChartMeasureMutuallyAbsolutelyContinuous :
    intermediateChartMeasure ≪
      Measure.restrict motherReferenceMeasure tripleCommonSourceDomain ∧
    Measure.restrict motherReferenceMeasure tripleCommonSourceDomain ≪
      intermediateChartMeasure
  /-- The X-chart measure, obtained by applying the X-to-Y RN density to
  the same pulled-back intermediate chart measure. -/
  compositeChartMeasure : Measure ChartX
  compositeChartMeasureIsXYDensity :
    compositeChartMeasure = intermediateChartMeasure.withDensity rhoXY
  compositeChartMeasureMutuallyAbsolutelyContinuousWithIntermediate :
    compositeChartMeasure ≪ intermediateChartMeasure ∧
      intermediateChartMeasure ≪ compositeChartMeasure
  /-- The same X-chart measure, obtained directly from the pulled-back
  Z-chart reference measure by the X-to-Z RN density. -/
  compositeChartMeasureIsXZDensity :
    compositeChartMeasure =
      (Measure.restrict motherReferenceMeasure tripleCommonSourceDomain).withDensity rhoXZ
  compositeChartMeasureMutuallyAbsolutelyContinuousWithReference :
    compositeChartMeasure ≪
      Measure.restrict motherReferenceMeasure tripleCommonSourceDomain ∧
    Measure.restrict motherReferenceMeasure tripleCommonSourceDomain ≪
      compositeChartMeasure

namespace A7RNTripleCocycle

variable
    {ChartX : Type uX} {ChartY : Type uY} {ChartZ : Type uD}
    [MeasurableSpace ChartX] [MeasurableSpace ChartY]
    [MeasurableSpace ChartZ]
    {overlapXY : Set ChartX} {overlapYZ : Set ChartY}
    {overlapXZ : Set ChartX}
    {rhoXY : ChartX → ℝ≥0∞} {rhoYZ : ChartY → ℝ≥0∞}
    {rhoXZ : ChartX → ℝ≥0∞} {transitionXY : ChartX → ChartY}
    {tripleCommonSourceDomain : Set ChartX}
    {motherReferenceMeasure : Measure ChartX}
    [SigmaFinite (Measure.restrict motherReferenceMeasure tripleCommonSourceDomain)]
    (triple : A7RNTripleCocycle ChartX ChartY ChartZ
      overlapXY overlapYZ overlapXZ rhoXY rhoYZ rhoXZ transitionXY
      tripleCommonSourceDomain motherReferenceMeasure)

/-- Theorem 3.2's multiplicative RN cocycle holds almost everywhere on the
genuine triple-overlap source measure.  It is derived by composing the
intermediate density and comparing it with the direct density; the result
is deliberately not strengthened to pointwise equality. -/
theorem sourceRNTripleCocycle :
    rhoXZ =ᵐ[Measure.restrict motherReferenceMeasure tripleCommonSourceDomain]
      (fun x => rhoXY x * rhoYZ (transitionXY x)) := by
  let tripleMeasure : Measure ChartX :=
    Measure.restrict motherReferenceMeasure tripleCommonSourceDomain
  let pulledBackYZ : ChartX → ℝ≥0∞ :=
    fun x => rhoYZ (transitionXY x)
  have hPulledBackYZ : Measurable pulledBackYZ :=
    triple.rhoYZMeasurable.comp triple.transitionXYMeasurable
  have hCompositeDensity :
      triple.compositeChartMeasure =
        tripleMeasure.withDensity (fun x => pulledBackYZ x * rhoXY x) := by
    calc
      triple.compositeChartMeasure =
          triple.intermediateChartMeasure.withDensity rhoXY :=
        triple.compositeChartMeasureIsXYDensity
      _ = (tripleMeasure.withDensity pulledBackYZ).withDensity rhoXY := by
        rw [triple.intermediateChartMeasureIsYZDensity]
      _ = tripleMeasure.withDensity (pulledBackYZ * rhoXY) :=
        (MeasureTheory.withDensity_mul₀
          hPulledBackYZ.aemeasurable triple.rhoXYMeasurable.aemeasurable).symm
  have hDirectDensity :
      triple.compositeChartMeasure = tripleMeasure.withDensity rhoXZ :=
    triple.compositeChartMeasureIsXZDensity
  have hDensity :
      (fun x => pulledBackYZ x * rhoXY x) =ᵐ[tripleMeasure] rhoXZ :=
    (MeasureTheory.withDensity_eq_iff_of_sigmaFinite
      hPulledBackYZ.aemeasurable.mul triple.rhoXYMeasurable.aemeasurable
      triple.rhoXZMeasurable.aemeasurable).mp
        (hCompositeDensity.symm.trans hDirectDensity)
  filter_upwards [hDensity] with x hx
  calc
    rhoXZ x = pulledBackYZ x * rhoXY x := hx.symm
    _ = rhoXY x * pulledBackYZ x := mul_comm _ _

end A7RNTripleCocycle

/-- R2: pairwise-disjoint restrictions of one mother measure. -/
structure A7R2DisjointMotherRestriction
    (CanonicalSource : Type uΩ) (PartitionIndex : Type uI)
    [MeasurableSpace CanonicalSource]
    (motherMeasure : Measure CanonicalSource)
    (cell : PartitionIndex → Set CanonicalSource) where
  cellMeasurable : ∀ i, MeasurableSet (cell i)
  cellsPairwiseDisjoint :
    ∀ i j, i ≠ j → ∀ x, x ∈ cell i → x ∈ cell j → False
  cellsExhaustive :
    ∀ x, x ∈ Set.univ ↔ ∃ i, x ∈ cell i
  cellMeasure : PartitionIndex → Measure CanonicalSource
  cellMeasureIsMotherRestriction :
    ∀ i, cellMeasure i = Measure.restrict motherMeasure (cell i)

/-- R3: directed parent-dependent fibre kernel with its actual denominator. -/
structure A7R3ParentDependentDirectedFibre
    (Parent : Type uP) (ParentFibre : Type uX) (ExtendedFibre : Type uY)
    (DenominatorPayload : Type uD)
    [MeasurableSpace Parent] [MeasurableSpace ParentFibre]
    [MeasurableSpace ExtendedFibre]
    (parentMeasure : Measure Parent) where
  parentProjection : ExtendedFibre → ParentFibre
  parentProjectionMeasurable : Measurable parentProjection
  directedExtensionKernel : Kernel ParentFibre ExtendedFibre
  directedExtensionKernelMarkov : IsMarkovKernel directedExtensionKernel
  parentFibreMeasure : ParentFibre → Measure ExtendedFibre
  actualParentDenominator : ParentFibre → DenominatorPayload
  denominatorValue : DenominatorPayload → ℝ≥0∞
  denominatorIsActualFibreMass :
    ∀ parent,
      denominatorValue (actualParentDenominator parent) =
        parentFibreMeasure parent Set.univ
  directedKernelIsActualFibreNormalization :
    ∀ parent,
      directedExtensionKernel parent =
        (denominatorValue (actualParentDenominator parent))⁻¹ •
          parentFibreMeasure parent

/-- Explicit receipt for a common-source fibre denominator identity. -/
structure A7ExplicitDenominatorIdentityReceipt
    (FibreLeft : Type uX) (FibreRight : Type uY)
    (Parent : Type uP) (DenominatorPayload : Type uD)
    [MeasurableSpace FibreLeft] [MeasurableSpace FibreRight]
    (leftDenominator rightDenominator : Parent → DenominatorPayload)
    (denominatorValue : DenominatorPayload → ℝ≥0∞)
    (leftFibreMeasure : Parent → Measure FibreLeft)
    (rightFibreMeasure : Parent → Measure FibreRight)
    (fibreMap : FibreLeft → FibreRight) where
  actualCommonSourceFibre : Parent → Prop
  actualCommonSourceFibreNonempty :
    ∀ parent, actualCommonSourceFibre parent
  fibreMapMeasurable : Measurable fibreMap
  sourceFibreMeasureIdentity :
    ∀ parent, actualCommonSourceFibre parent →
      Measure.map fibreMap (leftFibreMeasure parent) =
        rightFibreMeasure parent
  denominatorIdentityIsProved :
    ∀ parent, actualCommonSourceFibre parent →
      denominatorValue (leftDenominator parent) =
        denominatorValue (rightDenominator parent)


/-- The R3 parent-directed fibre package obtained from the actual D37
conditional source-fibre extension. -/
def a7R3ParentDependentDirectedFibreOfD37
    (Parent : Type uP) (Child : Type uX)
    [MeasurableSpace Parent] [MeasurableSpace Child]
    (parentMeasure : Measure Parent)
    (d37R3 : UGSLean.D37Admission.D37R3ParentDependentExtension Parent Child)
    (parentProjection : Child → Parent)
    (parentProjectionMeasurable : Measurable parentProjection) :
    A7R3ParentDependentDirectedFibre Parent Parent Child ℝ≥0∞ parentMeasure :=
  { parentProjection := parentProjection
    parentProjectionMeasurable := parentProjectionMeasurable
    directedExtensionKernel := d37R3.conditionalKernel
    directedExtensionKernelMarkov := d37R3.conditionalKernelMarkov
    parentFibreMeasure := d37R3.sourceFibreMeasure
    actualParentDenominator := d37R3.contextDenominator
    denominatorValue := id
    denominatorIsActualFibreMass := d37R3.denominatorIsFibreMass
    directedKernelIsActualFibreNormalization := d37R3.rowIsNormalizedFibre }

/-- Build the canonical A7 fibre from the same SW1 weighted mother measure
and the D37 R3 parent-indexed source fibres. No context-wide denominator is
introduced: each denominator is the mass of its own D37 fibre. -/
def a7CanonicalContextFibreOfSW1D37R3
    (MotherSource : Type uΩ) (Parent : Type uP) (ExtendedFibre : Type uX)
    [MeasurableSpace MotherSource] [MeasurableSpace Parent]
    [MeasurableSpace ExtendedFibre]
    (motherMeasure : Measure MotherSource) (parentMeasure : Measure Parent)
    (sw1Context :
      UGSLean.SW1.SW1WeightedContextMeasure MotherSource ExtendedFibre motherMeasure)
    (d37R3 :
      UGSLean.D37Admission.D37R3ParentDependentExtension Parent ExtendedFibre)
    (parentProjection : ExtendedFibre → Parent)
    (parentProjectionMeasurable : Measurable parentProjection)
    (parentFibreSourceDomain : Parent → Set MotherSource)
    (parentFibreSourceDomainMeasurable :
      ∀ parent, MeasurableSet (parentFibreSourceDomain parent))
    (r3FibreIsExactSW1SourcePushforward :
      ∀ parent,
        d37R3.sourceFibreMeasure parent =
          Measure.map sw1Context.contextEvaluation
            (Measure.restrict sw1Context.weightedMotherMeasure
              (parentFibreSourceDomain parent)))
    (denominatorIsNonzero :
      ∀ parent, d37R3.contextDenominator parent ≠ 0) :
    A7CanonicalContextFibre MotherSource ExtendedFibre Parent ℝ≥0∞
      (MotherSource → ℝ≥0∞) (MotherSource → ExtendedFibre) motherMeasure := by
  let r3 := a7R3ParentDependentDirectedFibreOfD37
    Parent ExtendedFibre parentMeasure d37R3 parentProjection
    parentProjectionMeasurable
  exact
    { contextSourceDomain := sw1Context.sourceDomain
      contextSourceDomainMeasurable := sw1Context.sourceDomainMeasurable
      sourceNativeWeight := sw1Context.sourceWeight
      sourceNativeWeightMeasurable := sw1Context.sourceWeightMeasurable
      coordinateMap := sw1Context.contextEvaluation
      coordinateMapMeasurable := sw1Context.contextEvaluationMeasurable
      coordinatePayload := sw1Context.contextEvaluation
      contextWeightPayload := sw1Context.sourceWeight
      weightedSourceRestriction := sw1Context.weightedMotherMeasure
      contextSourceMeasure := sw1Context.contextMeasure
      contextParentFibreMeasure := r3.parentFibreMeasure
      parentFibreSourceDomain := parentFibreSourceDomain
      parentFibreSourceDomainMeasurable := parentFibreSourceDomainMeasurable
      contextParentFibreIsSourcePushforward := r3FibreIsExactSW1SourcePushforward
      contextDenominator := r3.actualParentDenominator
      denominatorValue := r3.denominatorValue
      denominatorIsActualFibreMass := r3.denominatorIsActualFibreMass
      normalizedContextFibreKernel := r3.directedExtensionKernel
      normalizedFibreIsActualDenominatorInverse :=
        r3.directedKernelIsActualFibreNormalization
      denominatorIsNonzero := denominatorIsNonzero
      normalizedContextFibreIsMarkov := r3.directedExtensionKernelMarkov }


end UGSLean.A7
