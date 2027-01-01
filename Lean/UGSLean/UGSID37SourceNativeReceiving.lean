import UGSLean.UGSID37Receiving
import UGSLean.D37SourceClosure
import UGSLean.D37StageKernel

/-!
# UGSI / D37 — A0-native initial law and A6 countable path receiving

The initial state measure is the exact pushforward of the admission's
original A0 mother measure through the source-native state view.  Countable
paths and all finite-prefix marginals are then taken directly from the
existing D37StageKernel A6 constructors, using the same
D37SourceNativePathClosure and its oneStepKernel.  No arbitrary initial
prefix law or independently supplied path measure is accepted.

This is a receiving construction.  It does not manufacture an A0 mother
measure, a state-view map, or a D37 admission; those remain the original
source inputs carried by D37SourceNativeAdmission and
D37SourceNativePathClosure.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal ProbabilityTheory

namespace UGSLean.UGSID37SourceNativeReceiving

open UGSLean.D37Closure
open UGSLean.D37SourceClosure
open UGSLean.D37StageKernel

universe uX uV uZ uY uP1 uP2 uP3 uP4 uP5 uP6

/-- The source-native initial state law already carried by the path closure. -/
def a0InitialStateMeasure
    {NativeD37State : Type uX} {ObservationValue : Type uV}
    {SourceMark : Type uZ} {CompleteDestination : Type uY}
    {PSC1SourceConditioning : Type uP1}
    {PSC2RecursiveInvariance : Type uP2}
    {PSC3AdmittedFamilyGeneration : Type uP3}
    {PSC4CompleteDestinationRow : Type uP4}
    {PSC5OwnerMeasureIntegrity : Type uP5}
    {PSC6BorelProjectiveRegularity : Type uP6}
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
    Measure NativeD37State :=
  closure.initialStateMeasure

/-- Exact A0 source origin of the initial state law. -/
theorem a0InitialStateMeasure_eq_motherPushforward
    {NativeD37State : Type uX} {ObservationValue : Type uV}
    {SourceMark : Type uZ} {CompleteDestination : Type uY}
    {PSC1SourceConditioning : Type uP1}
    {PSC2RecursiveInvariance : Type uP2}
    {PSC3AdmittedFamilyGeneration : Type uP3}
    {PSC4CompleteDestinationRow : Type uP4}
    {PSC5OwnerMeasureIntegrity : Type uP5}
    {PSC6BorelProjectiveRegularity : Type uP6}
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
    a0InitialStateMeasure closure =
      Measure.map closure.stateView admission.originalA0MotherMeasure :=
  closure.initialStateMeasureIsExactA0StateView

/-- The countable path kernel is the existing A6 kernel from the exact
source-native path closure, including its canonical initial-prefix embedding. -/
noncomputable def a0CountablePathKernel
    {NativeD37State : Type uX} {ObservationValue : Type uV}
    {SourceMark : Type uZ} {CompleteDestination : Type uY}
    {PSC1SourceConditioning : Type uP1}
    {PSC2RecursiveInvariance : Type uP2}
    {PSC3AdmittedFamilyGeneration : Type uP3}
    {PSC4CompleteDestinationRow : Type uP4}
    {PSC5OwnerMeasureIntegrity : Type uP5}
    {PSC6BorelProjectiveRegularity : Type uP6}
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
    Kernel NativeD37State (ℕ → NativeD37State) :=
  d37SourceNativeA6CountablePathKernel closure

theorem a0CountablePathKernel_isMarkov
    {NativeD37State : Type uX} {ObservationValue : Type uV}
    {SourceMark : Type uZ} {CompleteDestination : Type uY}
    {PSC1SourceConditioning : Type uP1}
    {PSC2RecursiveInvariance : Type uP2}
    {PSC3AdmittedFamilyGeneration : Type uP3}
    {PSC4CompleteDestinationRow : Type uP4}
    {PSC5OwnerMeasureIntegrity : Type uP5}
    {PSC6BorelProjectiveRegularity : Type uP6}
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
    IsMarkovKernel (a0CountablePathKernel closure) :=
  d37SourceNativeA6CountablePathKernel_isMarkov closure

/-- The source-native countable path measure is the existing A6 path kernel
pushed forward from the very initial state measure induced by A0. -/
noncomputable def a0CountablePathMeasure
    {NativeD37State : Type uX} {ObservationValue : Type uV}
    {SourceMark : Type uZ} {CompleteDestination : Type uY}
    {PSC1SourceConditioning : Type uP1}
    {PSC2RecursiveInvariance : Type uP2}
    {PSC3AdmittedFamilyGeneration : Type uP3}
    {PSC4CompleteDestinationRow : Type uP4}
    {PSC5OwnerMeasureIntegrity : Type uP5}
    {PSC6BorelProjectiveRegularity : Type uP6}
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
    Measure (ℕ → NativeD37State) :=
  d37SourceNativeA6CountablePathMeasureFromInitialMeasure closure
    (a0InitialStateMeasure closure)

/-- Every finite-prefix marginal is the A6 finite-path law generated from
the same A0-induced initial state measure and the same D37 stage kernels. -/
theorem a0CountablePathMeasure_has_exact_finite_marginals
    {NativeD37State : Type uX} {ObservationValue : Type uV}
    {SourceMark : Type uZ} {CompleteDestination : Type uY}
    {PSC1SourceConditioning : Type uP1}
    {PSC2RecursiveInvariance : Type uP2}
    {PSC3AdmittedFamilyGeneration : Type uP3}
    {PSC4CompleteDestinationRow : Type uP4}
    {PSC5OwnerMeasureIntegrity : Type uP5}
    {PSC6BorelProjectiveRegularity : Type uP6}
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
    (upto : ℕ) :
    Measure.map (frestrictLe upto) (a0CountablePathMeasure closure) =
      d37SourceNativeA6FinitePathLawFromInitialMeasure closure
        (a0InitialStateMeasure closure) upto := by
  exact d37SourceNativeA6CountablePathMeasureHasExactFiniteMarginals
    closure (a0InitialStateMeasure closure) upto

/-- The path kernel's one-step transition is the exact admission kernel;
the A6 stage family is only its endpoint pullback. -/
theorem a0PathKernel_uses_admission_kernel
    {NativeD37State : Type uX} {ObservationValue : Type uV}
    {SourceMark : Type uZ} {CompleteDestination : Type uY}
    {PSC1SourceConditioning : Type uP1}
    {PSC2RecursiveInvariance : Type uP2}
    {PSC3AdmittedFamilyGeneration : Type uP3}
    {PSC4CompleteDestinationRow : Type uP4}
    {PSC5OwnerMeasureIntegrity : Type uP5}
    {PSC6BorelProjectiveRegularity : Type uP6}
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
    closure.oneStepKernel =
      UGSCore.endogenousRecursiveKernel
        admission.observation admission.observationMeasurable
        admission.entrance admission.entranceMarkov
        admission.generator admission.generatorMeasurable :=
  closure.oneStepKernelIsTheAdmissionKernel

end UGSLean.UGSID37SourceNativeReceiving
