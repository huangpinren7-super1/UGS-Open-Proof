import UGSLean.UGSI
import UGSLean.A6
import UGSLean.D37SourceClosure
import UGSLean.D37StageKernel
import UGSLean.UGSID37PSCReceiving

/-!
# UGS-I / D37 Theorem 3.1 — constructed A6 path output

This module constructs the finite-stage path system and its countable-path
extension from the single source-native D37 path closure.  The initial law is
not supplied independently: it is fixed to
`closure.initialStateMeasure`, whose defining identity is the pushforward
of the original A0 mother measure through the closure's state view.

The construction reuses the canonical D37 path kernels and their exact
finite-marginal theorem.  It does not take
`UGSI_D37Theorem31Statement` as an input.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal ProbabilityTheory

namespace UGSLean.UGSID37Theorem31Construction

open UGSLean.D37Closure
open UGSLean.D37SourceClosure
open UGSLean.D37StageKernel

/-- The concrete A6 finite-stage system and countable extension constituting
the path-law part of D37 Theorem 3.1. -/
structure UGSI_D37Theorem31A6Output
    {NativeD37State : Type*} {ObservationValue : Type*}
    {SourceMark : Type*} {CompleteDestination : Type*}
    {PSC1SourceConditioning : Type*}
    {PSC2RecursiveInvariance : Type*}
    {PSC3AdmittedFamilyGeneration : Type*}
    {PSC4CompleteDestinationRow : Type*}
    {PSC5OwnerMeasureIntegrity : Type*}
    {PSC6BorelProjectiveRegularity : Type*}
    [MeasurableSpace NativeD37State] [MeasurableSpace ObservationValue]
    [MeasurableSpace SourceMark] [MeasurableSpace CompleteDestination]
    {admission : D37SourceNativeAdmission NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity}
    (closure : D37SourceNativePathClosure NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity admission) where
  finiteStageSystem :
    UGSLean.A6.A6FiniteStagePathSystem
      (fun _ : ℕ => NativeD37State)
      (fun n => D37FinitePrefix NativeD37State n)
  countableExtension :
    UGSLean.A6.A6CountablePathExtension
      (fun n => D37FinitePrefix NativeD37State n)
      (ℕ → NativeD37State) finiteStageSystem.finitePathLaw
  countableMeasureIsCanonicalD37Measure :
    countableExtension.countablePathMeasure =
      d37SourceNativeA6CountablePathMeasureFromInitialMeasure
        closure closure.initialStateMeasure
  countablePrefixIsCanonicalRestriction :
    countableExtension.countablePrefixProjection = frestrictLe

/-- Construct the complete A6 path output from the one D37 closure and its
own A0-induced initial measure.  The only probability premise is the
probability law of that already-fixed initial measure. -/
noncomputable def ugsiD37Theorem31A6OutputOfSourceClosure
    {NativeD37State : Type*} {ObservationValue : Type*}
    {SourceMark : Type*} {CompleteDestination : Type*}
    {PSC1SourceConditioning : Type*}
    {PSC2RecursiveInvariance : Type*}
    {PSC3AdmittedFamilyGeneration : Type*}
    {PSC4CompleteDestinationRow : Type*}
    {PSC5OwnerMeasureIntegrity : Type*}
    {PSC6BorelProjectiveRegularity : Type*}
    [MeasurableSpace NativeD37State] [MeasurableSpace ObservationValue]
    [MeasurableSpace SourceMark] [MeasurableSpace CompleteDestination]
    {admission : D37SourceNativeAdmission NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity}
    (closure : D37SourceNativePathClosure NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity admission)
    (initialStateMeasureIsProbability :
      closure.initialStateMeasure Set.univ = 1) :
    UGSI_D37Theorem31A6Output closure := by
  let finiteSystem :=
    d37SourceNativeA6FiniteStagePathSystem closure
      closure.initialStateMeasure initialStateMeasureIsProbability
  let countableMeasure :=
    d37SourceNativeA6CountablePathMeasureFromInitialMeasure
      closure closure.initialStateMeasure
  let countableExtension :
      UGSLean.A6.A6CountablePathExtension
        (fun n => D37FinitePrefix NativeD37State n)
        (ℕ → NativeD37State) finiteSystem.finitePathLaw :=
    { countablePathMeasure := countableMeasure
      countablePrefixProjection := frestrictLe
      countablePrefixProjectionMeasurable :=
        fun n => Finset.measurable_restrict (Finset.Iic n)
      countableMeasureHasExactFiniteMarginals := by
        intro n
        simpa [finiteSystem, countableMeasure,
          d37SourceNativeA6FiniteStagePathSystem] using
          d37SourceNativeA6CountablePathMeasureHasExactFiniteMarginals
            closure closure.initialStateMeasure n }
  exact
    { finiteStageSystem := finiteSystem
      countableExtension := countableExtension
      countableMeasureIsCanonicalD37Measure := rfl
      countablePrefixIsCanonicalRestriction := rfl }

/-- The countable extension has exactly the finite-stage laws of the
constructed A6 system. -/
theorem ugsiD37Theorem31A6Output_exactFiniteMarginals
    {NativeD37State : Type*} {ObservationValue : Type*}
    {SourceMark : Type*} {CompleteDestination : Type*}
    {PSC1SourceConditioning : Type*}
    {PSC2RecursiveInvariance : Type*}
    {PSC3AdmittedFamilyGeneration : Type*}
    {PSC4CompleteDestinationRow : Type*}
    {PSC5OwnerMeasureIntegrity : Type*}
    {PSC6BorelProjectiveRegularity : Type*}
    [MeasurableSpace NativeD37State] [MeasurableSpace ObservationValue]
    [MeasurableSpace SourceMark] [MeasurableSpace CompleteDestination]
    {admission : D37SourceNativeAdmission NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity}
    (closure : D37SourceNativePathClosure NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity admission)
    (hInitial : closure.initialStateMeasure Set.univ = 1)
    (n : ℕ) :
    Measure.map (frestrictLe n)
      (ugsiD37Theorem31A6OutputOfSourceClosure closure hInitial).countableExtension.countablePathMeasure =
      (ugsiD37Theorem31A6OutputOfSourceClosure closure hInitial).finiteStageSystem.finitePathLaw n := by
  exact
    (ugsiD37Theorem31A6OutputOfSourceClosure closure hInitial).countableExtension.countableMeasureHasExactFiniteMarginals n

/-- The initial state law remains the original A0 mother law pushed through
the one fixed state-view map; no replacement initial distribution is used. -/
theorem ugsiD37Theorem31A6Output_initialLawIsA0Pushforward
    {NativeD37State : Type*} {ObservationValue : Type*}
    {SourceMark : Type*} {CompleteDestination : Type*}
    {PSC1SourceConditioning : Type*}
    {PSC2RecursiveInvariance : Type*}
    {PSC3AdmittedFamilyGeneration : Type*}
    {PSC4CompleteDestinationRow : Type*}
    {PSC5OwnerMeasureIntegrity : Type*}
    {PSC6BorelProjectiveRegularity : Type*}
    [MeasurableSpace NativeD37State] [MeasurableSpace ObservationValue]
    [MeasurableSpace SourceMark] [MeasurableSpace CompleteDestination]
    {admission : D37SourceNativeAdmission NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity}
    (closure : D37SourceNativePathClosure NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity admission) :
    closure.initialStateMeasure =
      Measure.map closure.stateView closure.admission.originalA0MotherMeasure :=
  closure.initialStateMeasureIsExactA0StateView

end UGSLean.UGSID37Theorem31Construction
