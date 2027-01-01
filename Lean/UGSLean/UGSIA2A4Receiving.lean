import UGSLean.UGSI
import UGSLean.A2
import UGSLean.A4
import UGSLean.UGSCore

/-!
# UGS-I receiving for A2 and A4

This module instantiates the paper's A2 whole-B destination row and A4
complete Borel-history transport from the same primitive-self-closure
carrier. The full destination row is the deterministic readout of the
same complete-state successor; A4 source identity is the fixed source
identity already carried by that source closure.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal

namespace UGSLean.UGSIA2A4Receiving

/-- A2 whole-B complete destination row from the exact UGSI observation,
primitive entrance, recursive generator and destination tag. -/
noncomputable def a2WholeBCompleteRowOfUGSI
    {SourceToken CompleteState ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace CompleteState] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace (UGSLean.Source.SourceIdentity SourceToken)]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    (psc : UGSLean.UGSI.UGSI_PrimitiveSelfClosureConditions
      SourceToken CompleteState ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily View ViewRefinement source) :
    UGSLean.A2.A2WholeBCompleteRow
      CompleteState ObservationValue PrimitiveMark Destination :=
  { observation := psc.observation
    observationMeasurable := psc.observationIsBorel
    primitiveEntrance := psc.primitiveEntrance
    primitiveEntranceMarkov := psc.primitiveEntranceIsProbability
    completeGenerator := psc.recursiveConstructor
    completeGeneratorMeasurable := psc.recursiveConstructorIsBorel
    destinationTag := psc.destinationTag
    destinationTagMeasurable := psc.destinationTagIsBorel
    fullSourceHistoryKernel :=
      UGSLean.UGSCore.endogenousRecursiveDestinationKernel
        psc.observation psc.observationIsBorel
        psc.primitiveEntrance psc.primitiveEntranceIsProbability
        psc.recursiveConstructor psc.recursiveConstructorIsBorel
        psc.destinationTag psc.destinationTagIsBorel
    fullSourceHistoryKernelIsExactUGSRow := rfl
    fullSourceHistoryKernelMarkov :=
      UGSLean.UGSCore.endogenousRecursiveDestinationKernel_isMarkov
        psc.observation psc.observationIsBorel
        psc.primitiveEntrance psc.primitiveEntranceIsProbability
        psc.recursiveConstructor psc.recursiveConstructorIsBorel
        psc.destinationTag psc.destinationTagIsBorel }

/-- A4 complete source-to-destination transport from the same UGSI
successor and destination readout. The source identity is the fixed
identity source, not a newly chosen chart-dependent identity. -/
noncomputable def a4CompleteBorelHistoryTransportOfUGSI
    {SourceToken CompleteState ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace CompleteState] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace (UGSLean.Source.SourceIdentity SourceToken)]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    (psc : UGSLean.UGSI.UGSI_PrimitiveSelfClosureConditions
      SourceToken CompleteState ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily View ViewRefinement source) :
    UGSLean.A4.A4CompleteBorelHistoryTransport
      CompleteState PrimitiveMark SourceToken Destination :=
  { sourceIdentity := fun _ => source
    sourceIdentityMeasurable := measurable_const
    completeStateGenerator := psc.recursiveConstructor
    completeStateGeneratorMeasurable := psc.recursiveConstructorIsBorel
    generatedStatePreservesSourceIdentity := by
      intro state mark
      rfl
    destinationReadout := psc.destinationTag
    destinationReadoutMeasurable := psc.destinationTagIsBorel
    completeSourceToDestination :=
      fun pair => psc.destinationTag (psc.recursiveConstructor pair)
    completeSourceToDestinationIsComposition := rfl
    completeSourceToDestinationMeasurable :=
      psc.destinationTagIsBorel.comp psc.recursiveConstructorIsBorel }

/-- The A2 row and A4 transport use the same generator and destination tag. -/
theorem a2A4_sameUGSISuccessor
    {SourceToken CompleteState ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily : Type*}
    {View : FiniteViewFamily → Type*}
    {ViewRefinement : FiniteViewFamily → FiniteViewFamily → Type*}
    {source : UGSLean.Source.SourceIdentity SourceToken}
    [MeasurableSpace CompleteState] [MeasurableSpace ObservationValue]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination]
    [MeasurableSpace (UGSLean.Source.SourceIdentity SourceToken)]
    [MeasurableSpace PrimitiveDraw] [∀ f, MeasurableSpace (View f)]
    (psc : UGSLean.UGSI.UGSI_PrimitiveSelfClosureConditions
      SourceToken CompleteState ObservationValue PrimitiveMark Destination
      SourceFamily OwnerLedger DenominatorPayload RNProvenance BorelViewIndex
      PrimitiveDraw FiniteViewFamily View ViewRefinement source) :
    (a2WholeBCompleteRowOfUGSI psc).completeGenerator =
      (a4CompleteBorelHistoryTransportOfUGSI psc).completeStateGenerator := rfl

end UGSLean.UGSIA2A4Receiving
