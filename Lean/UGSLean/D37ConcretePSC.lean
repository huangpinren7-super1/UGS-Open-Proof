import Mathlib
import Mathlib.Probability.Kernel.Basic
import UGSLean.D37Closure
import UGSLean.D37SourceClosure

/-!
# D37ConcretePSC — concrete PSC Theorem 3.1 kernel realization

AnTT source: `UGS-Rattle/antt/src/D37ConcretePSC.antt`.
This port binds the admitted PSC components to the actual D37 homogeneous
recursive kernel and complete-destination pushforward kernel. The kernel
proofs are inherited from the same primitive entrance and generator; no
second transition or destination row is introduced.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal ProbabilityTheory

namespace UGSLean.D37ConcretePSC

open UGSLean.D37Closure
open UGSLean.D37SourceClosure

universe uX uV uZ uY uP1 uP2 uP3 uP4 uP5 uP6

/-- Concrete D37 Theorem 3.1 output on one source-native PSC admission. -/
structure D37SourceNativeConcreteTheorem31
    (NativeD37State : Type uX) (ObservationValue : Type uV)
    (SourceMark : Type uZ) (CompleteDestination : Type uY)
    (PSC1SourceConditioning : Type uP1)
    (PSC2RecursiveInvariance : Type uP2)
    (PSC3AdmittedFamilyGeneration : Type uP3)
    (PSC4CompleteDestinationRow : Type uP4)
    (PSC5OwnerMeasureIntegrity : Type uP5)
    (PSC6BorelProjectiveRegularity : Type uP6)
    [MeasurableSpace NativeD37State] [MeasurableSpace ObservationValue]
    [MeasurableSpace SourceMark] [MeasurableSpace CompleteDestination]
    (admission : D37SourceNativeAdmission NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity) where
  primitiveSelfClosure :
    D37PrimitiveSelfClosure NativeD37State ObservationValue SourceMark
      CompleteDestination PSC1SourceConditioning PSC2RecursiveInvariance
      PSC3AdmittedFamilyGeneration PSC4CompleteDestinationRow
      PSC5OwnerMeasureIntegrity PSC6BorelProjectiveRegularity
  primitiveSelfClosureIsAdmission :
    primitiveSelfClosure = d37NativePrimitiveSelfClosure admission
  stateKernel : Kernel NativeD37State NativeD37State
  stateKernelIsTheorem31Kernel :
    stateKernel = d37Theorem31Kernel primitiveSelfClosure
  stateKernelMarkov : IsMarkovKernel stateKernel
  completeDestinationKernel :
    Kernel NativeD37State CompleteDestination
  completeDestinationKernelIsTheorem31Readout :
    completeDestinationKernel =
      d37Theorem31CompleteDestinationKernel primitiveSelfClosure
  completeDestinationKernelMarkov :
    IsMarkovKernel completeDestinationKernel

/-- Construct the actual homogeneous state and destination kernels from the
same admission record. -/
noncomputable def d37SourceNativeConcreteTheorem31OfAdmission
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
    (admission : D37SourceNativeAdmission NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity) :
    D37SourceNativeConcreteTheorem31 NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity admission := by
  let psc := d37NativePrimitiveSelfClosure admission
  letI : IsMarkovKernel (d37Theorem31Kernel psc) :=
    d37Theorem31KernelIsMarkov psc
  letI : IsMarkovKernel (d37Theorem31CompleteDestinationKernel psc) :=
    d37Theorem31CompleteDestinationKernelIsMarkov psc
  exact
    { primitiveSelfClosure := psc
      primitiveSelfClosureIsAdmission := rfl
      stateKernel := d37Theorem31Kernel psc
      stateKernelIsTheorem31Kernel := rfl
      stateKernelMarkov := d37Theorem31KernelIsMarkov psc
      completeDestinationKernel := d37Theorem31CompleteDestinationKernel psc
      completeDestinationKernelIsTheorem31Readout := rfl
      completeDestinationKernelMarkov :=
        d37Theorem31CompleteDestinationKernelIsMarkov psc }


/-- Source-bound concrete Theorem 3.1 constructor: the actual state and
complete-destination kernels are generated from the admission whose source
identity and owner registry are fixed by PSC-5. -/
noncomputable def d37SourceBoundConcreteTheorem31OfAdmission
    {NativeD37State : Type uX} {ObservationValue : Type uV}
    {SourceMark : Type uZ} {CompleteDestination : Type uY}
    {PSC1SourceConditioning : Type uP1}
    {PSC2RecursiveInvariance : Type uP2}
    {PSC3AdmittedFamilyGeneration : Type uP3}
    {PSC4CompleteDestinationRow : Type uP4}
    {PSC5OwnerMeasureIntegrity : Type uP5}
    {PSC6BorelProjectiveRegularity : Type uP6}
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {OwnerToken : Type uO} {OccurrenceToken : Type uE}
    {GenealogyPayload : Type uG} {OwnerProvenance : Type uOV}
    {OccurrencePayload : Type uEV} {ChronologyPayload : Type uT}
    {InsertionProvenance AliasPayload IncidencePayload : Type uIV}
    {OwnerIndex : Type uOI} {OccurrenceIndex : Type uEI}
    {AliasIndex : Type uAI} {IncidenceIndex : Type uII}
    [MeasurableSpace NativeD37State] [MeasurableSpace ObservationValue]
    [MeasurableSpace SourceMark] [MeasurableSpace CompleteDestination]
    [MeasurableSpace (SourceIdentity SourceToken)]
    (bound : D37SourceNativeSourceBoundAdmission NativeD37State
      ObservationValue SourceMark CompleteDestination
      PSC1SourceConditioning PSC2RecursiveInvariance
      PSC3AdmittedFamilyGeneration PSC4CompleteDestinationRow
      PSC5OwnerMeasureIntegrity PSC6BorelProjectiveRegularity
      SourceToken source OwnerToken OccurrenceToken GenealogyPayload
      OwnerProvenance OccurrencePayload ChronologyPayload
      InsertionProvenance AliasPayload IncidencePayload
      OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex) :
    D37SourceNativeConcreteTheorem31 NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity bound.admission :=
  d37SourceNativeConcreteTheorem31OfAdmission bound.admission

end UGSLean.D37ConcretePSC
