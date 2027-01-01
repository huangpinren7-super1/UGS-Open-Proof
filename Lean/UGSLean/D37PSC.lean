import UGSLean.UGSCore
import UGSLean.Source
import Mathlib.MeasureTheory.Measure.Map
import Mathlib.MeasureTheory.Constructions.Polish.Basic
import Mathlib.Probability.Kernel.Basic

/-!
# D37 Primitive-Self Closure interfaces
AnTT port: UGS-Rattle/antt/src/D37PSC.antt
PSC-1/2 share one native state; PSC-4 uses their exact constructor; PSC-6
records one primitive draw and commuting finite-view restrictions.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal

namespace UGSLean.D37PSC

open UGSLean.Source

universe uX uV uZ uS uY uD uF uR

structure D37PSC1InternalSource
    (NativeD37State ObservationValue SourceMark : Type*)
    [MeasurableSpace NativeD37State]
    [MeasurableSpace ObservationValue] [MeasurableSpace SourceMark] where
  observation : NativeD37State → ObservationValue
  observationMeasurable : Measurable observation
  entrance : Kernel ObservationValue SourceMark
  entranceMarkov : IsMarkovKernel entrance

structure D37PSC2RecursiveInvariance
    (NativeD37State SourceMark SourceToken : Type*)
    [MeasurableSpace NativeD37State] [MeasurableSpace SourceMark] where
  stateSourceIdentity : NativeD37State → SourceIdentity SourceToken
  generator : NativeD37State × SourceMark → NativeD37State
  generatorMeasurable : Measurable generator
  sourceIdentityPreserved :
    ∀ x z, stateSourceIdentity (generator (x, z)) = stateSourceIdentity x

inductive D37DestinationKind
  | physicalSuccessor
  | noBirth
  | terminal
  | stopped
  | defect
  | unresolved
  | typedResidual
  deriving DecidableEq, Repr

/-- PSC-4's full destination row is exactly the pushforward of the PSC-1
entrance and PSC-2 generator; no selected subrow replaces it. -/
structure D37PSC4CompleteDestinationRow
    (NativeD37State ObservationValue SourceMark CompleteDestination SourceToken : Type*)
    [MeasurableSpace NativeD37State]
    [MeasurableSpace ObservationValue] [MeasurableSpace SourceMark]
    [MeasurableSpace CompleteDestination]
    (psc1 : D37PSC1InternalSource NativeD37State ObservationValue SourceMark)
    (psc2 : D37PSC2RecursiveInvariance NativeD37State SourceMark SourceToken) where
  destinationTag : NativeD37State → CompleteDestination
  destinationTagMeasurable : Measurable destinationTag
  destinationClass : CompleteDestination → D37DestinationKind
  fullRow : Kernel NativeD37State CompleteDestination
  fullRowIsSameConstructor :
    fullRow =
      UGSCore.endogenousRecursiveDestinationKernel
        psc1.observation psc1.observationMeasurable
        psc1.entrance psc1.entranceMarkov
        psc2.generator psc2.generatorMeasurable
        destinationTag destinationTagMeasurable
  fullRowMarkov : IsMarkovKernel fullRow

/-- PSC-6: finite Borel views are read from one common state-dependent
primitive draw, and every refinement commutes with that same draw. -/
structure D37PSC6BorelProjectiveRegularity
    (NativeD37State PrimitiveDraw FiniteViewFamily : Type*)
    (View : FiniteViewFamily → Type*)
    (ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*)
    [MeasurableSpace NativeD37State] [MeasurableSpace PrimitiveDraw]
    [∀ f, MeasurableSpace (View f)] where
  nativeStateStandardBorelReceipt : StandardBorelSpace NativeD37State
  primitiveDrawStandardBorelReceipt : StandardBorelSpace PrimitiveDraw
  viewStandardBorelReceipt :
    (f : FiniteViewFamily) → StandardBorelSpace (View f)
  primitiveDrawKernel : Kernel NativeD37State PrimitiveDraw
  primitiveDrawKernelMarkov : IsMarkovKernel primitiveDrawKernel
  viewFromDraw : NativeD37State → (f : FiniteViewFamily) → PrimitiveDraw → View f
  viewFromDrawMeasurable :
    ∀ state f, Measurable (viewFromDraw state f)
  restrictView :
    (large small : FiniteViewFamily) →
    ViewRefinement large small → View large → View small
  restrictionCommutesWithCommonDraw :
    ∀ large small (h : ViewRefinement large small) state draw,
      restrictView large small h (viewFromDraw state large draw) =
        viewFromDraw state small draw
  finiteJointMeasure : (f : FiniteViewFamily) → NativeD37State → Measure (View f)
  finiteJointMeasureIsOneDrawPushforward :
    ∀ f state,
      finiteJointMeasure f state =
        Measure.map (viewFromDraw state f) (primitiveDrawKernel state)
  finiteJointMeasureProjective :
    ∀ large small (h : ViewRefinement large small) state,
      Measure.map (restrictView large small h) (finiteJointMeasure large state) =
        finiteJointMeasure small state

end UGSLean.D37PSC
