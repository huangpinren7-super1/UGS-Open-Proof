import Mathlib.Probability.Kernel.Basic
import Mathlib.Probability.Kernel.Composition.Comp
import Mathlib.Probability.Kernel.Composition.ParallelComp
import Mathlib.Probability.Kernel.IonescuTulcea.Traj

/-!
# Endogenous source entrance and complete-state recursion
AnTT port: UGS-Rattle/antt/src/UGSCore.antt
This module uses Mathlib's actual probability kernels and Ionescu–Tulcea
trajectory construction. The full AnTT module's stage-indexed extensions
are tracked separately in the migration map.
-/

open Finset Function MeasureTheory Preorder ProbabilityTheory
open scoped ENNReal ProbabilityTheory

namespace UGSLean.UGSCore

/-- The source mark law is selected by the current state's internal
observation, not by an independently sampled second state. -/
noncomputable def endogenousSourceEntranceKernel
    {X V Z : Type*}
    [MeasurableSpace X] [MeasurableSpace V] [MeasurableSpace Z]
    (observation : X → V) (observationMeasurable : Measurable observation)
    (entrance : Kernel V Z) : Kernel X Z :=
  entrance ∘ₖ Kernel.deterministic observation observationMeasurable

theorem endogenousSourceEntranceKernel_isMarkov
    {X V Z : Type*}
    [MeasurableSpace X] [MeasurableSpace V] [MeasurableSpace Z]
    (observation : X → V) (observationMeasurable : Measurable observation)
    (entrance : Kernel V Z) (entranceMarkov : IsMarkovKernel entrance) :
    IsMarkovKernel
      (endogenousSourceEntranceKernel observation observationMeasurable entrance) := by
  letI : IsMarkovKernel entrance := entranceMarkov
  infer_instance

/-- One complete-state transition: copy the same current state, draw one
observation-conditioned primitive mark, then apply the single constructor. -/
noncomputable def endogenousRecursiveKernel
    {X V Z : Type*}
    [MeasurableSpace X] [MeasurableSpace V] [MeasurableSpace Z]
    (observation : X → V) (observationMeasurable : Measurable observation)
    (entrance : Kernel V Z) (entranceMarkov : IsMarkovKernel entrance)
    (generator : X × Z → X) (generatorMeasurable : Measurable generator) :
    Kernel X X :=
  Kernel.deterministic generator generatorMeasurable ∘ₖ
    ((Kernel.id ∥ₖ
      endogenousSourceEntranceKernel observation observationMeasurable entrance) ∘ₖ
      Kernel.copy X)

theorem endogenousRecursiveKernel_isMarkov
    {X V Z : Type*}
    [MeasurableSpace X] [MeasurableSpace V] [MeasurableSpace Z]
    (observation : X → V) (observationMeasurable : Measurable observation)
    (entrance : Kernel V Z) (entranceMarkov : IsMarkovKernel entrance)
    (generator : X × Z → X) (generatorMeasurable : Measurable generator) :
    IsMarkovKernel
      (endogenousRecursiveKernel observation observationMeasurable entrance
        entranceMarkov generator generatorMeasurable) := by
  letI : IsMarkovKernel entrance := entranceMarkov
  have hEntrance :
      IsMarkovKernel
        (endogenousSourceEntranceKernel observation observationMeasurable entrance) :=
    endogenousSourceEntranceKernel_isMarkov observation observationMeasurable
      entrance entranceMarkov
  letI : IsMarkovKernel
      (endogenousSourceEntranceKernel observation observationMeasurable entrance) := hEntrance
  infer_instance

/-- Read the full destination tag from the complete successor kernel. -/
noncomputable def endogenousCompleteDestinationKernel
    {X Y : Type*}
    [MeasurableSpace X] [MeasurableSpace Y]
    (completeStateKernel : Kernel X X)
    (destinationTag : X → Y) (destinationTagMeasurable : Measurable destinationTag) :
    Kernel X Y :=
  Kernel.deterministic destinationTag destinationTagMeasurable ∘ₖ completeStateKernel

theorem endogenousCompleteDestinationKernel_isMarkov
    {X Y : Type*}
    [MeasurableSpace X] [MeasurableSpace Y]
    (completeStateKernel : Kernel X X)
    (completeStateKernelMarkov : IsMarkovKernel completeStateKernel)
    (destinationTag : X → Y) (destinationTagMeasurable : Measurable destinationTag) :
    IsMarkovKernel
      (endogenousCompleteDestinationKernel completeStateKernel destinationTag
        destinationTagMeasurable) := by
  letI : IsMarkovKernel completeStateKernel := completeStateKernelMarkov
  infer_instance

/-- Destination readout is the deterministic pushforward of the same
complete-state recursive transition. -/
noncomputable def endogenousRecursiveDestinationKernel
    {X V Z Y : Type*}
    [MeasurableSpace X] [MeasurableSpace V]
    [MeasurableSpace Z] [MeasurableSpace Y]
    (observation : X → V) (observationMeasurable : Measurable observation)
    (entrance : Kernel V Z) (entranceMarkov : IsMarkovKernel entrance)
    (generator : X × Z → X) (generatorMeasurable : Measurable generator)
    (destinationTag : X → Y) (destinationTagMeasurable : Measurable destinationTag) :
    Kernel X Y :=
  endogenousCompleteDestinationKernel
    (endogenousRecursiveKernel observation observationMeasurable entrance
      entranceMarkov generator generatorMeasurable)
    destinationTag destinationTagMeasurable

theorem endogenousRecursiveDestinationKernel_isMarkov
    {X V Z Y : Type*}
    [MeasurableSpace X] [MeasurableSpace V]
    [MeasurableSpace Z] [MeasurableSpace Y]
    (observation : X → V) (observationMeasurable : Measurable observation)
    (entrance : Kernel V Z) (entranceMarkov : IsMarkovKernel entrance)
    (generator : X × Z → X) (generatorMeasurable : Measurable generator)
    (destinationTag : X → Y) (destinationTagMeasurable : Measurable destinationTag) :
    IsMarkovKernel
      (endogenousRecursiveDestinationKernel observation observationMeasurable
        entrance entranceMarkov generator generatorMeasurable
        destinationTag destinationTagMeasurable) := by
  let hKernelMarkov :=
    endogenousRecursiveKernel_isMarkov observation observationMeasurable
      entrance entranceMarkov generator generatorMeasurable
  exact endogenousCompleteDestinationKernel_isMarkov
    (endogenousRecursiveKernel observation observationMeasurable entrance
      entranceMarkov generator generatorMeasurable)
    hKernelMarkov destinationTag destinationTagMeasurable

/-- Countable complete-state paths from a family of full stage kernels. -/
noncomputable def ugsCountablePathKernel
    {X : ℕ → Type*}
    [∀ n, MeasurableSpace (X n)]
    (stageKernel : (n : ℕ) →
      Kernel (Π i : Iic n, X i) (X (n + 1)))
    [∀ n, IsMarkovKernel (stageKernel n)]
    (start : ℕ) :
    Kernel (Π i : Iic start, X i) (Π n, X n) :=
  Kernel.traj stageKernel start

theorem ugsCountablePathKernel_isMarkov
    {X : ℕ → Type*}
    [∀ n, MeasurableSpace (X n)]
    (stageKernel : (n : ℕ) →
      Kernel (Π i : Iic n, X i) (X (n + 1)))
    [∀ n, IsMarkovKernel (stageKernel n)]
    (start : ℕ) :
    IsMarkovKernel (ugsCountablePathKernel stageKernel start) := by
  infer_instance

/-- Exact prefix law: restriction of the countable path to coordinates
at most upto is the finite partial-trajectory kernel from the same stages. -/
theorem ugsCountablePathKernel_prefix
    {X : ℕ → Type*}
    [∀ n, MeasurableSpace (X n)]
    (stageKernel : (n : ℕ) →
      Kernel (Π i : Iic n, X i) (X (n + 1)))
    [∀ n, IsMarkovKernel (stageKernel n)]
    (start upto : ℕ) (initial : Π i : Iic start, X i) :
    (ugsCountablePathKernel stageKernel start initial).map (frestrictLe upto) =
      Kernel.partialTraj stageKernel start upto initial :=
  Kernel.traj_map_frestrictLe_apply stageKernel start upto initial


/-- Stage-indexed complete successor: the source state carrier X and
successor carrier Y may differ, while observation and primitive entrance
remain attached to the same current X-state. -/
noncomputable def endogenousStageRecursiveKernel
    {X Y V Z : Type*}
    [MeasurableSpace X] [MeasurableSpace Y]
    [MeasurableSpace V] [MeasurableSpace Z]
    (observation : X → V) (observationMeasurable : Measurable observation)
    (entrance : Kernel V Z) (entranceMarkov : IsMarkovKernel entrance)
    (successor : X × Z → Y) (successorMeasurable : Measurable successor) :
    Kernel X Y :=
  Kernel.deterministic successor successorMeasurable ∘ₖ
    ((Kernel.id ∥ₖ
      endogenousSourceEntranceKernel observation observationMeasurable entrance) ∘ₖ
      Kernel.copy X)

theorem endogenousStageRecursiveKernel_isMarkov
    {X Y V Z : Type*}
    [MeasurableSpace X] [MeasurableSpace Y]
    [MeasurableSpace V] [MeasurableSpace Z]
    (observation : X → V) (observationMeasurable : Measurable observation)
    (entrance : Kernel V Z) (entranceMarkov : IsMarkovKernel entrance)
    (successor : X × Z → Y) (successorMeasurable : Measurable successor) :
    IsMarkovKernel
      (endogenousStageRecursiveKernel observation observationMeasurable
        entrance entranceMarkov successor successorMeasurable) := by
  letI : IsMarkovKernel entrance := entranceMarkov
  have hEntrance :
      IsMarkovKernel
        (endogenousSourceEntranceKernel observation observationMeasurable entrance) :=
    endogenousSourceEntranceKernel_isMarkov observation observationMeasurable
      entrance entranceMarkov
  letI : IsMarkovKernel
      (endogenousSourceEntranceKernel observation observationMeasurable entrance) := hEntrance
  infer_instance

/-- Complete destination readout from a stage-indexed X-to-Y state kernel. -/
noncomputable def endogenousStageCompleteDestinationKernel
    {X Y Destination : Type*}
    [MeasurableSpace X] [MeasurableSpace Y] [MeasurableSpace Destination]
    (stateKernel : Kernel X Y)
    (destinationTag : Y → Destination)
    (destinationTagMeasurable : Measurable destinationTag) :
    Kernel X Destination :=
  Kernel.deterministic destinationTag destinationTagMeasurable ∘ₖ stateKernel

theorem endogenousStageCompleteDestinationKernel_isMarkov
    {X Y Destination : Type*}
    [MeasurableSpace X] [MeasurableSpace Y] [MeasurableSpace Destination]
    (stateKernel : Kernel X Y) (stateKernelMarkov : IsMarkovKernel stateKernel)
    (destinationTag : Y → Destination)
    (destinationTagMeasurable : Measurable destinationTag) :
    IsMarkovKernel
      (endogenousStageCompleteDestinationKernel stateKernel destinationTag
        destinationTagMeasurable) := by
  letI : IsMarkovKernel stateKernel := stateKernelMarkov
  infer_instance


end UGSLean.UGSCore
