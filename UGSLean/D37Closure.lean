import UGSLean.UGSCore
import UGSLean.D37
import Mathlib.Order.Interval.Finset.Defs

/-!
# D37 Theorem 3.1 — primitive self-recursive kernel and path closure
AnTT port: UGS-Rattle/antt/src/D37Closure.antt
The PSC receipts remain explicit inputs. The same complete-state kernel is
used at every depth; complete destinations are deterministic readouts of
that full kernel, and finite prefixes are restrictions of one countable path.
-/

open Finset Function MeasureTheory Preorder ProbabilityTheory
open scoped ENNReal ProbabilityTheory

namespace UGSLean.D37Closure

universe uX uV uZ uY uP1 uP2 uP3 uP4 uP5 uP6

structure D37PrimitiveSelfClosure
    (NativeD37State ObservationValue SourceMark CompleteDestination
      PSC1SourceConditioning PSC2RecursiveInvariance
      PSC3AdmittedFamilyGeneration PSC4CompleteDestinationRow
      PSC5OwnerMeasureIntegrity PSC6BorelProjectiveRegularity : Type*)
    [MeasurableSpace NativeD37State]
    [MeasurableSpace ObservationValue]
    [MeasurableSpace SourceMark]
    [MeasurableSpace CompleteDestination] where
  observation : NativeD37State → ObservationValue
  observationMeasurable : Measurable observation
  entrance : Kernel ObservationValue SourceMark
  entranceMarkov : IsMarkovKernel entrance
  psc1SourceConditioning : PSC1SourceConditioning
  generator : NativeD37State × SourceMark → NativeD37State
  generatorMeasurable : Measurable generator
  psc2RecursiveInvariance : PSC2RecursiveInvariance
  psc3AdmittedFamilyGeneration : PSC3AdmittedFamilyGeneration
  destinationTag : NativeD37State → CompleteDestination
  destinationTagMeasurable : Measurable destinationTag
  psc4CompleteDestinationRow : PSC4CompleteDestinationRow
  psc5OwnerMeasureIntegrity : PSC5OwnerMeasureIntegrity
  psc6BorelProjectiveRegularity : PSC6BorelProjectiveRegularity

/-- Theorem 3.1(i): one source-observation entrance and one complete-state
constructor define the homogeneous D37 transition kernel. -/
noncomputable def d37Theorem31Kernel
    {NativeD37State ObservationValue SourceMark CompleteDestination
      PSC1SourceConditioning PSC2RecursiveInvariance
      PSC3AdmittedFamilyGeneration PSC4CompleteDestinationRow
      PSC5OwnerMeasureIntegrity PSC6BorelProjectiveRegularity : Type*}
    [MeasurableSpace NativeD37State]
    [MeasurableSpace ObservationValue]
    [MeasurableSpace SourceMark]
    [MeasurableSpace CompleteDestination]
    (psc : D37PrimitiveSelfClosure NativeD37State ObservationValue SourceMark
      CompleteDestination PSC1SourceConditioning PSC2RecursiveInvariance
      PSC3AdmittedFamilyGeneration PSC4CompleteDestinationRow
      PSC5OwnerMeasureIntegrity PSC6BorelProjectiveRegularity) :
    Kernel NativeD37State NativeD37State :=
  UGSCore.endogenousRecursiveKernel psc.observation psc.observationMeasurable
    psc.entrance psc.entranceMarkov psc.generator psc.generatorMeasurable

theorem d37Theorem31KernelIsMarkov
    {NativeD37State ObservationValue SourceMark CompleteDestination
      PSC1SourceConditioning PSC2RecursiveInvariance
      PSC3AdmittedFamilyGeneration PSC4CompleteDestinationRow
      PSC5OwnerMeasureIntegrity PSC6BorelProjectiveRegularity : Type*}
    [MeasurableSpace NativeD37State]
    [MeasurableSpace ObservationValue]
    [MeasurableSpace SourceMark]
    [MeasurableSpace CompleteDestination]
    (psc : D37PrimitiveSelfClosure NativeD37State ObservationValue SourceMark
      CompleteDestination PSC1SourceConditioning PSC2RecursiveInvariance
      PSC3AdmittedFamilyGeneration PSC4CompleteDestinationRow
      PSC5OwnerMeasureIntegrity PSC6BorelProjectiveRegularity) :
    IsMarkovKernel (d37Theorem31Kernel psc) :=
  UGSCore.endogenousRecursiveKernel_isMarkov psc.observation
    psc.observationMeasurable psc.entrance psc.entranceMarkov
    psc.generator psc.generatorMeasurable

/-- Theorem 3.1(iii): total complete-destination readout of the same full
D37 state kernel, retaining both physical and typed-residual destinations. -/
noncomputable def d37Theorem31CompleteDestinationKernel
    {NativeD37State ObservationValue SourceMark CompleteDestination
      PSC1SourceConditioning PSC2RecursiveInvariance
      PSC3AdmittedFamilyGeneration PSC4CompleteDestinationRow
      PSC5OwnerMeasureIntegrity PSC6BorelProjectiveRegularity : Type*}
    [MeasurableSpace NativeD37State]
    [MeasurableSpace ObservationValue]
    [MeasurableSpace SourceMark]
    [MeasurableSpace CompleteDestination]
    (psc : D37PrimitiveSelfClosure NativeD37State ObservationValue SourceMark
      CompleteDestination PSC1SourceConditioning PSC2RecursiveInvariance
      PSC3AdmittedFamilyGeneration PSC4CompleteDestinationRow
      PSC5OwnerMeasureIntegrity PSC6BorelProjectiveRegularity) :
    Kernel NativeD37State CompleteDestination :=
  UGSCore.endogenousRecursiveDestinationKernel psc.observation
    psc.observationMeasurable psc.entrance psc.entranceMarkov
    psc.generator psc.generatorMeasurable
    psc.destinationTag psc.destinationTagMeasurable

theorem d37Theorem31CompleteDestinationKernelIsMarkov
    {NativeD37State ObservationValue SourceMark CompleteDestination
      PSC1SourceConditioning PSC2RecursiveInvariance
      PSC3AdmittedFamilyGeneration PSC4CompleteDestinationRow
      PSC5OwnerMeasureIntegrity PSC6BorelProjectiveRegularity : Type*}
    [MeasurableSpace NativeD37State]
    [MeasurableSpace ObservationValue]
    [MeasurableSpace SourceMark]
    [MeasurableSpace CompleteDestination]
    (psc : D37PrimitiveSelfClosure NativeD37State ObservationValue SourceMark
      CompleteDestination PSC1SourceConditioning PSC2RecursiveInvariance
      PSC3AdmittedFamilyGeneration PSC4CompleteDestinationRow
      PSC5OwnerMeasureIntegrity PSC6BorelProjectiveRegularity) :
    IsMarkovKernel (d37Theorem31CompleteDestinationKernel psc) :=
  UGSCore.endogenousRecursiveDestinationKernel_isMarkov
    psc.observation psc.observationMeasurable psc.entrance psc.entranceMarkov
    psc.generator psc.generatorMeasurable psc.destinationTag
    psc.destinationTagMeasurable

abbrev D37FinitePrefix (X : Type*) (n : ℕ) :=
  (i : ↥(Finset.Iic n)) → X

structure D37PrefixEndIndex (n : ℕ) where
  index : ↥(Finset.Iic n)
  indexIsEndpoint : index.1 = n

def d37PrefixLastState
    {X : Type*} (n : ℕ) (endIndex : D37PrefixEndIndex n)
    (prefix : D37FinitePrefix X n) : X :=
  prefix endIndex.index

/-- Pull the same homogeneous K back along the final coordinate of each
finite prefix. -/
noncomputable def d37SameKernelStage
    {X : Type*} [MeasurableSpace X]
    (n : ℕ) (endIndex : D37PrefixEndIndex n)
    [MeasurableSpace (D37FinitePrefix X n)]
    (lastStateMeasurable : Measurable (d37PrefixLastState n endIndex))
    (K : Kernel X X) : Kernel (D37FinitePrefix X n) X :=
  K ∘ₖ Kernel.deterministic (d37PrefixLastState n endIndex) lastStateMeasurable

theorem d37SameKernelStageIsMarkov
    {X : Type*} [MeasurableSpace X]
    (n : ℕ) (endIndex : D37PrefixEndIndex n)
    [MeasurableSpace (D37FinitePrefix X n)]
    (lastStateMeasurable : Measurable (d37PrefixLastState n endIndex))
    (K : Kernel X X) (hK : IsMarkovKernel K) :
    IsMarkovKernel (d37SameKernelStage n endIndex lastStateMeasurable K) := by
  letI : IsMarkovKernel K := hK
  infer_instance

/-- One homogeneous transition kernel induces the countable D37 path law. -/
noncomputable def d37CountablePathKernel
    {X : Type*} [MeasurableSpace X]
    (endIndex : (n : ℕ) → D37PrefixEndIndex n)
    (lastStateMeasurable :
      (n : ℕ) → Measurable (d37PrefixLastState n (endIndex n)))
    (K : Kernel X X) [IsMarkovKernel K] (start : ℕ) :
    Kernel (D37FinitePrefix X start) (ℕ → X) :=
  letI : ∀ n, IsMarkovKernel
      (d37SameKernelStage n (endIndex n) (lastStateMeasurable n) K) :=
    fun n => d37SameKernelStageIsMarkov n (endIndex n)
      (lastStateMeasurable n) K inferInstance
  UGSCore.ugsCountablePathKernel
    (fun n => d37SameKernelStage n (endIndex n) (lastStateMeasurable n) K)
    start

theorem d37CountablePathKernelIsMarkov
    {X : Type*} [MeasurableSpace X]
    (endIndex : (n : ℕ) → D37PrefixEndIndex n)
    (lastStateMeasurable :
      (n : ℕ) → Measurable (d37PrefixLastState n (endIndex n)))
    (K : Kernel X X) [IsMarkovKernel K] (start : ℕ) :
    IsMarkovKernel (d37CountablePathKernel endIndex lastStateMeasurable K start) :=
  letI : ∀ n, IsMarkovKernel
      (d37SameKernelStage n (endIndex n) (lastStateMeasurable n) K) :=
    fun n => d37SameKernelStageIsMarkov n (endIndex n)
      (lastStateMeasurable n) K inferInstance
  UGSCore.ugsCountablePathKernel_isMarkov
    (fun n => d37SameKernelStage n (endIndex n) (lastStateMeasurable n) K) start

theorem d37CountablePathKernelPrefix
    {X : Type*} [MeasurableSpace X]
    (endIndex : (n : ℕ) → D37PrefixEndIndex n)
    (lastStateMeasurable :
      (n : ℕ) → Measurable (d37PrefixLastState n (endIndex n)))
    (K : Kernel X X) [IsMarkovKernel K]
    (start upto : ℕ) (initial : D37FinitePrefix X start) :
    (d37CountablePathKernel endIndex lastStateMeasurable K start initial).map
      (frestrictLe upto) =
      Kernel.partialTraj
        (fun n => d37SameKernelStage n (endIndex n) (lastStateMeasurable n) K)
        start upto initial :=
  letI : ∀ n, IsMarkovKernel
      (d37SameKernelStage n (endIndex n) (lastStateMeasurable n) K) :=
    fun n => d37SameKernelStageIsMarkov n (endIndex n)
      (lastStateMeasurable n) K inferInstance
  UGSCore.ugsCountablePathKernel_prefix
    (fun n => d37SameKernelStage n (endIndex n) (lastStateMeasurable n) K)
    start upto initial

end UGSLean.D37Closure
