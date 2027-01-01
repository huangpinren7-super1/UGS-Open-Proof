import Mathlib
import Mathlib.Probability.Kernel.Basic
import UGSLean.A0
import UGSLean.Source
import UGSLean.Owner
import UGSLean.D37
import UGSLean.D37Closure
import UGSLean.D37Admission
import UGSLean.SW1

/-!
# D37SourceClosure — source-native PSC admission and path closure

AnTT source: `UGS-Rattle/antt/src/D37SourceClosure.antt`.
The admission binds one complete native state, its observation, primitive
entrance, recursive generator, total destination readout, source identity
and owner registry. PSC receipts remain explicit components of the same
primitive self-closure object.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal ProbabilityTheory

namespace UGSLean.D37SourceClosure

open UGSLean.A0
open UGSLean.A1
open UGSLean.Source
open UGSLean.Owner
open UGSLean.D37Closure
open UGSLean.D37Admission
open UGSLean.SW1

universe uX uV uZ uY uS uO uE uG uOV uEV uT uIV uOI uEI uAI uII
universe uP1 uP2 uP3 uP4 uP5 uP6 uK uP uC uD

/-- Native observation value and its separately typed sufficient context. -/
structure InternalObservationRecord (ObservationValue : Type uV)
    (SufficientContext : Type uG) where
  value : ObservationValue
  sufficientContext : SufficientContext

/-- PSC-3 admitted family member, tied to the original A0 mother measure. -/
structure D37PSC3AdmittedFamilyMember
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (A0Space : Type uX) (familyMeasure : Measure A0Space) where
  originalMotherMeasure : Measure A0Space
  admittedFamily : Set A0Space
  admittedFamilyMeasurable : MeasurableSet admittedFamily
  familyMeasureIsOriginalMother : familyMeasure = originalMotherMeasure
  sourceIdentityOfMember : A0Space → SourceIdentity SourceToken
  everyMemberHasSameSource :
    ∀ x, x ∈ admittedFamily → sourceIdentityOfMember x = source

/-- PSC-5 source/owner integrity witness for one exact registry. -/
structure D37PSC5SourceIntegrityWitness
    (NativeState : Type uX) (SourceToken : Type uS)
    (source : SourceIdentity SourceToken) (OwnerToken : Type uO)
    (OccurrenceToken : Type uE) (GenealogyPayload : Type uG)
    (OwnerProvenance : Type uOV) (OccurrencePayload : Type uEV)
    (ChronologyPayload : Type uT) (InsertionProvenance AliasPayload IncidencePayload : Type uIV)
    (OwnerIndex : Type uOI) (OccurrenceIndex : Type uEI)
    (AliasIndex : Type uAI) (IncidenceIndex : Type uII)
    (registry : OwnerRegistryRecord OwnerToken OccurrenceToken SourceToken source
      GenealogyPayload OwnerProvenance OccurrencePayload ChronologyPayload
      InsertionProvenance AliasPayload IncidencePayload
      OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex) where
  nativeStateSourceIdentity : NativeState → SourceIdentity SourceToken
  nativeStateSourceIdentityMatches :
    ∀ state, nativeStateSourceIdentity state = source
  nativeStateOwnerRegistry :
    NativeState → OwnerRegistryRecord OwnerToken OccurrenceToken SourceToken source
      GenealogyPayload OwnerProvenance OccurrencePayload ChronologyPayload
      InsertionProvenance AliasPayload IncidencePayload
      OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex
  initialNativeState : NativeState
  initialRegistryIsTheDeclaredRegistry :
    nativeStateOwnerRegistry initialNativeState = registry
  ownerOnceIntegrity :
    ∀ owner,
      (registry.owners owner).source = source ∧
        registry.occurrence_owner (registry.first_occurrence owner) = owner

/-- Source-native admission of the six PSC components and the same D37 kernel. -/
structure D37SourceNativeAdmission
    (NativeD37State : Type uX) (ObservationValue : Type uV)
    (SourceMark : Type uZ) (CompleteDestination : Type uY)
    (PSC1SourceConditioning : Type uP1)
    (PSC2RecursiveInvariance : Type uP2)
    (PSC3AdmittedFamilyGeneration : Type uP3)
    (PSC4CompleteDestinationRow : Type uP4)
    (PSC5OwnerMeasureIntegrity : Type uP5)
    (PSC6BorelProjectiveRegularity : Type uP6)
    [MeasurableSpace NativeD37State] [MeasurableSpace ObservationValue]
    [MeasurableSpace SourceMark] [MeasurableSpace CompleteDestination] where
  observation : NativeD37State → ObservationValue
  observationMeasurable : Measurable observation
  entrance : Kernel ObservationValue SourceMark
  entranceMarkov : IsMarkovKernel entrance
  generator : NativeD37State × SourceMark → NativeD37State
  generatorMeasurable : Measurable generator
  destinationTag : NativeD37State → CompleteDestination
  destinationTagMeasurable : Measurable destinationTag
  originalA0MotherMeasure : Measure A0GrandCanonicalSpace
  psc3FamilyMeasure : Measure A0GrandCanonicalSpace
  psc3FamilyMeasureIsOriginalMother :
    psc3FamilyMeasure = originalA0MotherMeasure
  psc1SourceConditioning : PSC1SourceConditioning
  psc2RecursiveInvariance : PSC2RecursiveInvariance
  psc3AdmittedFamilyGeneration : PSC3AdmittedFamilyGeneration
  psc4CompleteDestinationRow : PSC4CompleteDestinationRow
  psc5OwnerMeasureIntegrity : PSC5OwnerMeasureIntegrity
  psc6BorelProjectiveRegularity : PSC6BorelProjectiveRegularity



/-- A1-to-D37 mother-measure receiving: the A1 primitive marginal is
identified with the original mother measure fixed by the native-state
PSC-5 receipt. -/
structure D37SourceNativeA1MotherMeasureReceiving
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (PSC1SourceConditioning : Type uP1)
    (PSC2RecursiveInvariance : Type uP2)
    (PSC3AdmittedFamilyGeneration : Type uP3)
    (PSC4CompleteDestinationRow : Type uP4)
    (PSC5OwnerMeasureIntegrity : Type uP5)
    (PSC6BorelProjectiveRegularity : Type uP6)
    (NativeD37State : Type uX) (ObservationValue : Type uV)
    (SourceMark : Type uZ) (CompleteDestination : Type uY)
    [MeasurableSpace NativeD37State] [MeasurableSpace ObservationValue]
    [MeasurableSpace SourceMark] [MeasurableSpace CompleteDestination]
    (admission : D37SourceNativeAdmission NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity)
    (psc5 : D37PSC5A0SourceMeasureReceipt NativeD37State)
    (MarkPayload : Type uK) (OwnerProvenance : Type uO)
    (ParentPayload : Type uP) (ContextPayload : Type uC)
    (PhaseSpaceFibre : Type uG) (SourceCoordinateFibre : Type uD)
    (DenominatorPayload : Type uY)
    (lift : A1OriginalMarkedSourceLift SourceToken source MarkPayload
      OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
      SourceCoordinateFibre DenominatorPayload psc5.epsilon
      psc5.primitive_source) where
  psc3FamilyMeasureIsPSC5Mother :
    admission.psc3FamilyMeasure = d37PSC5MotherSourceMeasure psc5
  a1PrimitiveMarginalIsPSC3Family :
    Measure.map lift.primitiveProjection lift.markedSourceMeasure =
      admission.psc3FamilyMeasure

/-- The A1 primitive marginal identity is derived from its original-A0
pushforward and the equality with the native PSC-5 mother measure. -/
theorem d37SourceNativeA1MotherMeasureReceivingOfOriginalA0
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {PSC1SourceConditioning : Type uP1}
    {PSC2RecursiveInvariance : Type uP2}
    {PSC3AdmittedFamilyGeneration : Type uP3}
    {PSC4CompleteDestinationRow : Type uP4}
    {PSC5OwnerMeasureIntegrity : Type uP5}
    {PSC6BorelProjectiveRegularity : Type uP6}
    {NativeD37State : Type uX} {ObservationValue : Type uV}
    {SourceMark : Type uZ} {CompleteDestination : Type uY}
    [MeasurableSpace NativeD37State] [MeasurableSpace ObservationValue]
    [MeasurableSpace SourceMark] [MeasurableSpace CompleteDestination]
    {admission : D37SourceNativeAdmission NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity}
    {psc5 : D37PSC5A0SourceMeasureReceipt NativeD37State}
    {MarkPayload : Type uK} {OwnerProvenance : Type uO}
    {ParentPayload : Type uP} {ContextPayload : Type uC}
    {PhaseSpaceFibre : Type uG} {SourceCoordinateFibre : Type uD}
    {DenominatorPayload : Type uY}
    {lift : A1OriginalMarkedSourceLift SourceToken source MarkPayload
      OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
      SourceCoordinateFibre DenominatorPayload psc5.epsilon
      psc5.primitive_source}
    (psc3FamilyMeasureIsPSC5Mother :
      admission.psc3FamilyMeasure = d37PSC5MotherSourceMeasure psc5) :
    Measure.map lift.primitiveProjection lift.markedSourceMeasure =
      admission.psc3FamilyMeasure := by
  calc
    Measure.map lift.primitiveProjection lift.markedSourceMeasure =
        a0OriginalGrandCanonicalMeasure psc5.epsilon psc5.primitive_source :=
      lift.primitiveMarginalPreserved
    _ = d37PSC5MotherSourceMeasure psc5 := rfl
    _ = admission.psc3FamilyMeasure :=
      psc3FamilyMeasureIsPSC5Mother.symm

/-- Source-bound D37 admission with the exact registry owner/occurrence
incidence and one immutable root identity. -/
structure D37SourceNativeSourceBoundAdmission
    (NativeD37State : Type uX) (ObservationValue : Type uV)
    (SourceMark : Type uZ) (CompleteDestination : Type uY)
    (PSC1SourceConditioning : Type uP1)
    (PSC2RecursiveInvariance : Type uP2)
    (PSC3AdmittedFamilyGeneration : Type uP3)
    (PSC4CompleteDestinationRow : Type uP4)
    (PSC5OwnerMeasureIntegrity : Type uP5)
    (PSC6BorelProjectiveRegularity : Type uP6)
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (OwnerToken : Type uO) (OccurrenceToken : Type uE)
    (GenealogyPayload : Type uG) (OwnerProvenance : Type uOV)
    (OccurrencePayload : Type uEV) (ChronologyPayload : Type uT)
    (InsertionProvenance AliasPayload IncidencePayload : Type uIV)
    (OwnerIndex : Type uOI) (OccurrenceIndex : Type uEI)
    (AliasIndex : Type uAI) (IncidenceIndex : Type uII)
    [MeasurableSpace NativeD37State] [MeasurableSpace CompleteDestination]
    [MeasurableSpace (SourceIdentity SourceToken)]
    (admission : D37SourceNativeAdmission NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity) where
  nativeStateSourceIdentity : NativeD37State → SourceIdentity SourceToken
  nativeStateSourceIdentityMeasurable : Measurable nativeStateSourceIdentity
  everyNativeStateRetainsOneSource :
    ∀ state, nativeStateSourceIdentity state = source
  ownerRegistry : NativeD37State →
    OwnerRegistryRecord OwnerToken OccurrenceToken SourceToken source
      GenealogyPayload OwnerProvenance OccurrencePayload ChronologyPayload
      InsertionProvenance AliasPayload IncidencePayload
      OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex
  everyRegisteredOwnerRetainsSource :
    ∀ state owner,
      ((ownerRegistry state).owners owner).source = source
  occurrenceToOwner : NativeD37State → OccurrenceIndex → OwnerIndex
  occurrenceToOwnerIsRegistryIncidence :
    ∀ state occurrence,
      occurrenceToOwner state occurrence =
        (ownerRegistry state).occurrence_owner occurrence
  ownerOnceAccounting :
    ∀ state owner,
      ((ownerRegistry state).owners owner).source = source ∧
        (ownerRegistry state).occurrence_owner
          ((ownerRegistry state).first_occurrence owner) = owner
  destinationSourceIdentity :
    CompleteDestination → SourceIdentity SourceToken
  destinationSourceIdentityMeasurable : Measurable destinationSourceIdentity
  completeDestinationPreservesNativeSource :
    ∀ state,
      destinationSourceIdentity (admission.destinationTag state) =
        nativeStateSourceIdentity state

/-- The native admission's primitive self-closure is the D37 theorem input. -/
def d37NativePrimitiveSelfClosure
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
    D37PrimitiveSelfClosure NativeD37State ObservationValue SourceMark
      CompleteDestination PSC1SourceConditioning PSC2RecursiveInvariance
      PSC3AdmittedFamilyGeneration PSC4CompleteDestinationRow
      PSC5OwnerMeasureIntegrity PSC6BorelProjectiveRegularity :=
  { observation := admission.observation
    observationMeasurable := admission.observationMeasurable
    entrance := admission.entrance
    entranceMarkov := admission.entranceMarkov
    psc1SourceConditioning := admission.psc1SourceConditioning
    generator := admission.generator
    generatorMeasurable := admission.generatorMeasurable
    psc2RecursiveInvariance := admission.psc2RecursiveInvariance
    psc3AdmittedFamilyGeneration := admission.psc3AdmittedFamilyGeneration
    destinationTag := admission.destinationTag
    destinationTagMeasurable := admission.destinationTagMeasurable
    psc4CompleteDestinationRow := admission.psc4CompleteDestinationRow
    psc5OwnerMeasureIntegrity := admission.psc5OwnerMeasureIntegrity
    psc6BorelProjectiveRegularity := admission.psc6BorelProjectiveRegularity }

/-- D37 source-native path closure: one admission, one initial measure and
the finite-prefix endpoint system used for all stages. -/
structure D37SourceNativePathClosure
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
  initialStateMeasure : Measure NativeD37State
  stateView : A0GrandCanonicalSpace → NativeD37State
  stateViewMeasurable : Measurable stateView
  initialStateMeasureIsExactA0StateView :
    initialStateMeasure =
      Measure.map stateView admission.originalA0MotherMeasure
  endIndexData : (n : ℕ) → D37PrefixEndIndex n
  lastStateMeasurable :
    ∀ n, Measurable (d37PrefixLastState n (endIndexData n))
  oneStepKernel : Kernel NativeD37State NativeD37State
  oneStepKernelIsTheAdmissionKernel :
    oneStepKernel = UGSCore.endogenousRecursiveKernel
      admission.observation admission.observationMeasurable
      admission.entrance admission.entranceMarkov
      admission.generator admission.generatorMeasurable
  oneStepKernelMarkov : IsMarkovKernel oneStepKernel
  completeDestinationKernel :
    Kernel NativeD37State CompleteDestination
  completeDestinationKernelIsSameAdmissionRow :
    completeDestinationKernel =
      UGSCore.endogenousRecursiveDestinationKernel
        admission.observation admission.observationMeasurable
        admission.entrance admission.entranceMarkov
        admission.generator admission.generatorMeasurable
        admission.destinationTag admission.destinationTagMeasurable
  completeDestinationKernelMarkov : IsMarkovKernel completeDestinationKernel


/-- Every D37 finite-prefix endpoint retains the same root source identity. -/
theorem d37SourceBoundPathPrefixIdentity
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
      OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex)
    (pathClosure : D37SourceNativePathClosure NativeD37State
      ObservationValue SourceMark CompleteDestination
      PSC1SourceConditioning PSC2RecursiveInvariance
      PSC3AdmittedFamilyGeneration PSC4CompleteDestinationRow
      PSC5OwnerMeasureIntegrity PSC6BorelProjectiveRegularity
      bound.admission)
    (n : ℕ) (path : D37FinitePrefix NativeD37State n) :
    bound.nativeStateSourceIdentity
      (d37PrefixLastState n (pathClosure.endIndexData n) path) = source :=
  bound.everyNativeStateRetainsOneSource _

/-- The complete destination readout retains the root source identity. -/
theorem d37SourceBoundDestinationIdentity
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
      OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex)
    (state : NativeD37State) :
    bound.destinationSourceIdentity (bound.admission.destinationTag state) = source := by
  rw [bound.completeDestinationPreservesNativeSource state]
  exact bound.everyNativeStateRetainsOneSource state



/-- Construct the A1-to-D37 mother receiving from the exact PSC-3/PSC-5
same-mother equality; the primitive marginal itself is proved from A1. -/
noncomputable def d37SourceNativeA1MotherMeasureReceivingOfPSC5
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {PSC1SourceConditioning : Type uP1}
    {PSC2RecursiveInvariance : Type uP2}
    {PSC3AdmittedFamilyGeneration : Type uP3}
    {PSC4CompleteDestinationRow : Type uP4}
    {PSC5OwnerMeasureIntegrity : Type uP5}
    {PSC6BorelProjectiveRegularity : Type uP6}
    {NativeD37State : Type uX} {ObservationValue : Type uV}
    {SourceMark : Type uZ} {CompleteDestination : Type uY}
    [MeasurableSpace NativeD37State] [MeasurableSpace ObservationValue]
    [MeasurableSpace SourceMark] [MeasurableSpace CompleteDestination]
    {admission : D37SourceNativeAdmission NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity}
    {psc5 : D37PSC5A0SourceMeasureReceipt NativeD37State}
    {MarkPayload : Type uK} {OwnerProvenance : Type uO}
    {ParentPayload : Type uP} {ContextPayload : Type uC}
    {PhaseSpaceFibre : Type uG} {SourceCoordinateFibre : Type uD}
    {DenominatorPayload : Type uY}
    {lift : A1OriginalMarkedSourceLift SourceToken source MarkPayload
      OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
      SourceCoordinateFibre DenominatorPayload psc5.epsilon
      psc5.primitive_source}
    (psc3FamilyMeasureIsPSC5Mother :
      admission.psc3FamilyMeasure = d37PSC5MotherSourceMeasure psc5) :
    D37SourceNativeA1MotherMeasureReceiving SourceToken source
      PSC1SourceConditioning PSC2RecursiveInvariance
      PSC3AdmittedFamilyGeneration PSC4CompleteDestinationRow
      PSC5OwnerMeasureIntegrity PSC6BorelProjectiveRegularity
      NativeD37State ObservationValue SourceMark CompleteDestination
      admission psc5 MarkPayload OwnerProvenance ParentPayload ContextPayload
      PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload lift :=
  { psc3FamilyMeasureIsPSC5Mother := psc3FamilyMeasureIsPSC5Mother
    a1PrimitiveMarginalIsPSC3Family :=
      d37SourceNativeA1MotherMeasureReceivingOfOriginalA0
        psc3FamilyMeasureIsPSC5Mother }

/-- A1 state-view receiving: the D37 initial state law is the pushforward of
the same A1 marked law through its primitive A0 projection and the fixed
A0-to-native-state view. -/
/-- A1 state-view receiving: the D37 initial state law is the pushforward of
the same A1 marked law through its primitive A0 projection and the fixed
A0-to-native-state view. -/
theorem d37SourceNativeA1StateViewMeasureReceiving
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
      PSC6BorelProjectiveRegularity)
    (pathClosure : D37SourceNativePathClosure NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity admission)
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {MarkPayload : Type uK} {OwnerProvenance : Type uO}
    {ParentPayload : Type uP} {ContextPayload : Type uC}
    {PhaseSpaceFibre : Type uG} {SourceCoordinateFibre : Type uD}
    {DenominatorPayload : Type uY}
    {epsilon : ℝ≥0} {sourceDatum : A0OriginalSourceDatum}
    (lift : A1OriginalMarkedSourceLift SourceToken source MarkPayload
      OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
      SourceCoordinateFibre DenominatorPayload epsilon sourceDatum)
    (a1PrimitiveMarginalIsPSC3Family :
      Measure.map lift.primitiveProjection lift.markedSourceMeasure =
        admission.psc3FamilyMeasure) :
    Measure.map (fun record => pathClosure.stateView
      (lift.primitiveProjection record)) lift.markedSourceMeasure =
      pathClosure.initialStateMeasure := by
  calc
    Measure.map (fun record => pathClosure.stateView
      (lift.primitiveProjection record)) lift.markedSourceMeasure =
        Measure.map pathClosure.stateView
          (Measure.map lift.primitiveProjection lift.markedSourceMeasure) := by
            rw [← Measure.map_map pathClosure.stateViewMeasurable
              lift.primitiveProjectionMeasurable]
    _ = Measure.map pathClosure.stateView admission.psc3FamilyMeasure := by
      rw [a1PrimitiveMarginalIsPSC3Family]
    _ = Measure.map pathClosure.stateView admission.originalA0MotherMeasure := by
      rw [admission.psc3FamilyMeasureIsOriginalMother]
    _ = pathClosure.initialStateMeasure :=
      pathClosure.initialStateMeasureIsExactA0StateView.symm


/-- The SW1 context identity receiving is on the exact A1 marked-source
carrier and its exact pushforward measure; the source identity is unchanged. -/
theorem d37SourceNativeA1SW1ContextIdentityReceiving
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {MarkPayload : Type uK} {OwnerProvenance : Type uO}
    {ParentPayload : Type uP} {ContextPayload : Type uC}
    {PhaseSpaceFibre : Type uG} {SourceCoordinateFibre : Type uD}
    {DenominatorPayload : Type uY}
    {epsilon : ℝ≥0} {sourceDatum : A0OriginalSourceDatum}
    (lift : A1OriginalMarkedSourceLift SourceToken source MarkPayload
      OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
      SourceCoordinateFibre DenominatorPayload epsilon sourceDatum)
    {ContextIndex ContextKind ParentSelector PartitionPredicate GraftGenealogy
      RestartSuffixView SourceLawConvention : Type}
    {ContextView : ContextIndex → Type}
    {RelationEvidence : ContextIndex → Type}
    [MeasurableSpace
      (A1MarkedSourceRecord SourceToken source A0GrandCanonicalSpace
        MarkPayload OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
        SourceCoordinateFibre DenominatorPayload)]
    [MeasurableSpace ContextIndex]
    [∀ c, MeasurableSpace (ContextView c)]
    (sw1 : SW1GlobalMCFAdmission
      (A1MarkedSourceRecord SourceToken source A0GrandCanonicalSpace
        MarkPayload OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
        SourceCoordinateFibre DenominatorPayload)
      ContextIndex SourceToken source ContextKind ParentSelector
      PartitionPredicate GraftGenealogy RestartSuffixView SourceLawConvention
      ContextView RelationEvidence lift.markedSourceMeasure)
    (context : ContextIndex)
    (omega : A1MarkedSourceRecord SourceToken source A0GrandCanonicalSpace
      MarkPayload OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
      SourceCoordinateFibre DenominatorPayload) :
    sw1.contextSourceIdentity context (sw1.contextEvaluation context omega) =
      source :=
  sw1.contextEvaluationPreservesSourceIdentity context omega


/-- Fully composed A1 → native PSC-5 → D37 initial-state measure
receiving. -/
theorem d37SourceNativeA1StateViewMeasureReceivingOfPSC5
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {PSC1SourceConditioning : Type uP1}
    {PSC2RecursiveInvariance : Type uP2}
    {PSC3AdmittedFamilyGeneration : Type uP3}
    {PSC4CompleteDestinationRow : Type uP4}
    {PSC5OwnerMeasureIntegrity : Type uP5}
    {PSC6BorelProjectiveRegularity : Type uP6}
    {NativeD37State : Type uX} {ObservationValue : Type uV}
    {SourceMark : Type uZ} {CompleteDestination : Type uY}
    [MeasurableSpace NativeD37State] [MeasurableSpace ObservationValue]
    [MeasurableSpace SourceMark] [MeasurableSpace CompleteDestination]
    {admission : D37SourceNativeAdmission NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity}
    {psc5 : D37PSC5A0SourceMeasureReceipt NativeD37State}
    {MarkPayload : Type uK} {OwnerProvenance : Type uO}
    {ParentPayload : Type uP} {ContextPayload : Type uC}
    {PhaseSpaceFibre : Type uG} {SourceCoordinateFibre : Type uD}
    {DenominatorPayload : Type uY}
    {lift : A1OriginalMarkedSourceLift SourceToken source MarkPayload
      OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
      SourceCoordinateFibre DenominatorPayload psc5.epsilon
      psc5.primitive_source}
    (motherReceiving :
      D37SourceNativeA1MotherMeasureReceiving SourceToken source
        PSC1SourceConditioning PSC2RecursiveInvariance
        PSC3AdmittedFamilyGeneration PSC4CompleteDestinationRow
        PSC5OwnerMeasureIntegrity PSC6BorelProjectiveRegularity
        NativeD37State ObservationValue SourceMark CompleteDestination
        admission psc5 MarkPayload OwnerProvenance ParentPayload ContextPayload
        PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload lift)
    (pathClosure : D37SourceNativePathClosure NativeD37State
      ObservationValue SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity admission) :
    Measure.map (fun record => pathClosure.stateView
      (lift.primitiveProjection record)) lift.markedSourceMeasure =
      pathClosure.initialStateMeasure :=
  d37SourceNativeA1StateViewMeasureReceiving admission pathClosure lift
    motherReceiving.a1PrimitiveMarginalIsPSC3Family


/-- Build the PSC-3 finite same-generator closure from the actual D37
source-bound path closure; every finite stage uses its one native kernel. -/
noncomputable def d37PSC3FiniteGeneratorClosureOfSourceBoundPathClosure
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
      OwnerIndex OccurrenceIndex AliasIndex IncidenceIndex)
    (pathClosure : D37SourceNativePathClosure NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity bound.admission)
    (iterateStateView : ℕ → NativeD37State → NativeD37State)
    (iterateStateViewMeasurable : ∀ n, Measurable (iterateStateView n)) :
    D37PSC3FiniteGeneratorClosure SourceToken source NativeD37State
      pathClosure.initialStateMeasure :=
  { generatorKernel := pathClosure.oneStepKernel
    generatorKernelMarkov := pathClosure.oneStepKernelMarkov
    iterateStateView := iterateStateView
    iterateStateViewMeasurable := iterateStateViewMeasurable
    iterateSourceIdentity := bound.nativeStateSourceIdentity
    iterateSourceIdentityPreserved := bound.everyNativeStateRetainsOneSource
    finiteStageKernel := fun _ => pathClosure.oneStepKernel
    everyFiniteStageUsesSameGenerator := by intro n; rfl }

end UGSLean.D37SourceClosure
