import Mathlib
import UGSLean.A0
import UGSLean.A1
import UGSLean.Source
import UGSLean.GlobalHistoryMeasure
import UGSLean.A8
import UGSLean.SW2

/-!
# GlobalMHA — global measure/history/atlas source

AnTT source: `UGS-Rattle/antt/src/GlobalMHA.antt`.
The global measured structure is built on one canonical source carrier.
Countable source coordinates separate complete records; the canonical
source measure is the pushforward of the original A0 mother measure.
-/

open MeasureTheory
open scoped ENNReal

namespace UGSLean.GlobalMHA

open UGSLean.A0
open UGSLean.Source
open UGSLean.GlobalHistoryMeasure
open UGSLean.A8
open UGSLean.SW2

universe uS uR uC uH uT uD uV

/-- Countable source-native coordinates generating the full source structure. -/
structure UGSII_GlobalCountableSourceCoordinates
    (CanonicalSource : Type uR) (Coordinate : Type uC)
    [MeasurableSpace CanonicalSource] [MeasurableSpace Coordinate] where
  coordinate : ℕ → CanonicalSource → Coordinate
  coordinateMeasurable : ∀ n, Measurable (coordinate n)
  sourceRecordsSeparatedByCoordinates :
    ∀ left right,
      (∀ n, coordinate n left = coordinate n right) → left = right
  generatedSigmaAlgebraIsFullSourceSigmaAlgebra : Prop
  sigmaGenerationReceipt : generatedSigmaAlgebraIsFullSourceSigmaAlgebra


/-- Reuse the exact SW2 countable atlas coordinates as the global MHA
determining family on the same complete-record carrier. -/
def ugsiiGlobalCountableCoordinatesOfSW2
    {CanonicalSource : Type uR} {Coordinate : Type uC}
    [MeasurableSpace CanonicalSource]
    (sw2Coordinates :
      UGSLean.SW2.SW2CountableAtlasDeterminingCoordinates
        CanonicalSource Coordinate) :
    UGSII_GlobalCountableSourceCoordinates CanonicalSource Coordinate :=
  { coordinate := sw2Coordinates.coordinate
    coordinateMeasurable := sw2Coordinates.coordinateMeasurable
    sourceRecordsSeparatedByCoordinates :=
      sw2Coordinates.coordinatesSeparateCompleteRecords
    generatedSigmaAlgebraIsFullSourceSigmaAlgebra :=
      sw2Coordinates.generatesCompleteRecordSigmaAlgebra
    sigmaGenerationReceipt := sw2Coordinates.sigmaGenerationReceipt }

/-- Construct the canonical MHA input from the A8 quotient and the SW2
countable coordinates. The source measure is the pushforward of the exact
A0 mother measure supplied to this constructor. -/
def ugsiiGlobalMHAInputOfA8SW2
    {SourceToken : Type uS} {CanonicalSource : Type uR}
    {Coordinate : Type uC}
    [MeasurableSpace CanonicalSource]
    (sourceIdentity : A0GrandCanonicalSpace → SourceIdentity SourceToken)
    (a0MotherMeasure : Measure A0GrandCanonicalSpace)
    (a8Quotient :
      UGSLean.A8.A8CanonicalSourceQuotient
        CanonicalSource SourceToken sourceIdentity)
    (sw2Coordinates :
      UGSLean.SW2.SW2CountableAtlasDeterminingCoordinates
        CanonicalSource Coordinate) :
    UGSII_GlobalMHAInput SourceToken CanonicalSource Coordinate
      sourceIdentity a8Quotient.canonicalQuotientMap
      (ugsiiGlobalCountableCoordinatesOfSW2 sw2Coordinates)
      a0MotherMeasure :=
  { canonicalSourceMapMeasurable := a8Quotient.canonicalQuotientMapMeasurable
    sourceIdentityOfCanonicalRecord := a8Quotient.sourceIdentityOfQuotient
    canonicalSourceMapPreservesSourceIdentity :=
      a8Quotient.quotientPreservesSourceIdentity
    canonicalSourceMeasure :=
      Measure.map a8Quotient.canonicalQuotientMap a0MotherMeasure
    canonicalSourceMeasureIsExactA0Pushforward := rfl }

/-- Exact proposition expressing that the initial map, complete successor,
and full-state kernel are the D37-native objects. -/
def UGSII_GlobalMHAIsEndogenous
    {CanonicalSource : Type uR}
    (CompleteStateAt : ℕ → Type uK)
    (PrimitiveMarkAt : ℕ → Type uZ)
    (initialStateMap d37InitialStateMap :
      CanonicalSource → CompleteStateAt 0)
    (completeStateTransition d37StageSuccessor :
      (n : ℕ) → CompleteStateAt n × PrimitiveMarkAt n →
        CompleteStateAt (n + 1))
    (fullStateTransitionKernel d37StageKernel :
      (n : ℕ) → Kernel (CompleteStateAt n) (CompleteStateAt (n + 1))) :
    Prop :=
  initialStateMap = d37InitialStateMap ∧
    (∀ n state primitive,
      completeStateTransition n (state, primitive) =
        d37StageSuccessor n (state, primitive)) ∧
    (∀ n, fullStateTransitionKernel n = d37StageKernel n)

/-- Exact proposition excluding an independently supplied source measure:
the input is the A0 pushforward, the admitted law is its restriction, and
the initial-state source law is the pushforward of that restriction. -/
def UGSII_GlobalMHAUsesNoExternalSourceOrAxiom
    {CanonicalSource : Type uR} {CompleteState : Type uK}
    (inputSourceMeasure a0PushforwardMeasure : Measure CanonicalSource)
    (admittedSourceMeasure admittedRestriction : Measure CanonicalSource)
    (initialStateSourceMeasure initialStatePushforward :
      Measure CompleteState) : Prop :=
  inputSourceMeasure = a0PushforwardMeasure ∧
    admittedSourceMeasure = admittedRestriction ∧
    initialStateSourceMeasure = initialStatePushforward

/-- One global MHA input: one A0 mother measure, one canonical map and one
countable determining family. -/
structure UGSII_GlobalMHAInput
    (SourceToken : Type uS) (CanonicalSource : Type uR)
    (Coordinate : Type uC)
    [MeasurableSpace CanonicalSource]
    (sourceIdentity : A0GrandCanonicalSpace → SourceIdentity SourceToken)
    (canonicalSourceMap : A0GrandCanonicalSpace → CanonicalSource)
    (coordinates : UGSII_GlobalCountableSourceCoordinates CanonicalSource Coordinate)
    (a0MotherMeasure : Measure A0GrandCanonicalSpace) where
  canonicalSourceMapMeasurable : Measurable canonicalSourceMap
  sourceIdentityOfCanonicalRecord : CanonicalSource → SourceIdentity SourceToken
  canonicalSourceMapPreservesSourceIdentity :
    ∀ omega,
      sourceIdentityOfCanonicalRecord (canonicalSourceMap omega) = sourceIdentity omega
  canonicalSourceMeasure :
    Measure CanonicalSource
  canonicalSourceMeasureIsExactA0Pushforward :
    canonicalSourceMeasure = Measure.map canonicalSourceMap a0MotherMeasure

/-- The global history/atlas output partitions the admitted source into
physical-history and typed-residual sectors under the same measure. -/
structure UGSII_GlobalMeasureHistoryAtlasTheorem
    (SourceToken : Type uS) (CanonicalSource : Type uR)
    (Coordinate : Type uC) (HistoryPayload : Type uH)
    (TypedResidualPayload : Type uT) (Destination : Type uD)
    [MeasurableSpace CanonicalSource] [MeasurableSpace HistoryPayload]
    [MeasurableSpace TypedResidualPayload] [MeasurableSpace Destination]
    (sourceIdentity : A0GrandCanonicalSpace → SourceIdentity SourceToken)
    (canonicalSourceMap : A0GrandCanonicalSpace → CanonicalSource)
    (coordinates : UGSII_GlobalCountableSourceCoordinates CanonicalSource Coordinate)
    (a0MotherMeasure : Measure A0GrandCanonicalSpace)
    (input : UGSII_GlobalMHAInput SourceToken CanonicalSource Coordinate
      sourceIdentity canonicalSourceMap coordinates a0MotherMeasure)
    (historyOrResidualMap : CanonicalSource →
      UGSII_HistoryOrResidual HistoryPayload TypedResidualPayload)
    (completeDestinationMap : CanonicalSource → Destination)
    (admittedSourceDomain : Set CanonicalSource) where
  historyOrResidualMapMeasurable : Measurable historyOrResidualMap
  completeDestinationMapMeasurable : Measurable completeDestinationMap
  atlasCoordinate : ℕ → CanonicalSource → Coordinate
  atlasCoordinateIsCountableDetermining :
    atlasCoordinate = coordinates.coordinate
  historySourceDomain : Set CanonicalSource
  residualSourceDomain : Set CanonicalSource
  admittedSourceDomainMeasurable : MeasurableSet admittedSourceDomain
  historyAndResidualInsideAdmitted :
    historySourceDomain ⊆ admittedSourceDomain ∧
      residualSourceDomain ⊆ admittedSourceDomain
  historyDomainMeasurable : MeasurableSet historySourceDomain
  residualDomainMeasurable : MeasurableSet residualSourceDomain
  historyResidualPartitionDisjoint :
    Disjoint historySourceDomain residualSourceDomain
  historyResidualPartitionExhaustive :
    ∀ x, x ∈ admittedSourceDomain ↔
      x ∈ historySourceDomain ∨ x ∈ residualSourceDomain
  historySourceMeasure : Measure CanonicalSource
  residualSourceMeasure : Measure CanonicalSource
  admittedSourceMeasure : Measure CanonicalSource
  admittedMeasureIsExactInputSourceRestriction :
    admittedSourceMeasure =
      Measure.restrict input.canonicalSourceMeasure admittedSourceDomain
  historyMeasureIsExactAdmittedRestriction :
    historySourceMeasure =
      Measure.restrict admittedSourceMeasure historySourceDomain
  residualMeasureIsExactAdmittedRestriction :
    residualSourceMeasure =
      Measure.restrict admittedSourceMeasure residualSourceDomain


/-- Construct the global MHA theorem from the original A8 quotient, SW2
countable atlas coordinates, and the same complete history/residual
totalizer used by the source-mass conservation ledger. The admitted,
physical-history, and typed-residual measures are literal restrictions of
one canonical A0 pushforward measure. -/
def ugsiiGlobalMeasureHistoryAtlasTheoremOfOriginalTotalizer
    {SourceToken : Type uS} {CanonicalSource : Type uR}
    {Coordinate : Type uC} {HistoryPayload : Type uH}
    {TypedResidualPayload : Type uT}
    [MeasurableSpace CanonicalSource]
    [MeasurableSpace HistoryPayload]
    [MeasurableSpace TypedResidualPayload]
    [MeasurableSpace
      (UGSII_HistoryOrResidual HistoryPayload TypedResidualPayload)]
    (sourceIdentity : A0GrandCanonicalSpace → SourceIdentity SourceToken)
    (source : SourceIdentity SourceToken)
    (a0MotherMeasure : Measure A0GrandCanonicalSpace)
    (a8Quotient :
      UGSLean.A8.A8CanonicalSourceQuotient
        CanonicalSource SourceToken sourceIdentity)
    (sw2Coordinates :
      UGSLean.SW2.SW2CountableAtlasDeterminingCoordinates
        CanonicalSource Coordinate)
    (admittedSourceDomain : Set CanonicalSource)
    (historyOfSource : CanonicalSource → HistoryPayload)
    (residualOfSource : CanonicalSource → TypedResidualPayload)
    (hasCompletePhysicalSuccessorReceipt : CanonicalSource → Prop)
    (totalizer :
      UGSII_GlobalHistoryResidualTotalizer CanonicalSource HistoryPayload
        TypedResidualPayload SourceToken
        source admittedSourceDomain
        historyOfSource residualOfSource hasCompletePhysicalSuccessorReceipt)
    (massConservation :
      UGSII_GlobalHistoryResidualMassConservation CanonicalSource
        HistoryPayload TypedResidualPayload SourceToken
        source admittedSourceDomain
        (Measure.map a8Quotient.canonicalQuotientMap a0MotherMeasure)
        historyOfSource residualOfSource hasCompletePhysicalSuccessorReceipt
        totalizer) :
    UGSII_GlobalMeasureHistoryAtlasTheorem SourceToken CanonicalSource
      Coordinate HistoryPayload TypedResidualPayload
      (UGSII_HistoryOrResidual HistoryPayload TypedResidualPayload)
      sourceIdentity a8Quotient.canonicalQuotientMap
      (ugsiiGlobalCountableCoordinatesOfSW2 sw2Coordinates)
      a0MotherMeasure
      (ugsiiGlobalMHAInputOfA8SW2 sourceIdentity a0MotherMeasure
        a8Quotient sw2Coordinates)
      totalizer.completeDestination totalizer.completeDestination
      admittedSourceDomain := by
  let input := ugsiiGlobalMHAInputOfA8SW2 sourceIdentity a0MotherMeasure
    a8Quotient sw2Coordinates
  refine
    { historyOrResidualMapMeasurable := totalizer.completeDestinationMeasurable
      completeDestinationMapMeasurable := totalizer.completeDestinationMeasurable
      atlasCoordinate := sw2Coordinates.coordinate
      atlasCoordinateIsCountableDetermining := rfl
      historySourceDomain := totalizer.physicalHistoryDomain
      residualSourceDomain := totalizer.typedResidualDomain
      admittedSourceDomainMeasurable := totalizer.admittedSourceDomainMeasurable
      historyAndResidualInsideAdmitted := ?_
      historyDomainMeasurable := totalizer.physicalHistoryDomainMeasurable
      residualDomainMeasurable := totalizer.typedResidualDomainMeasurable
      historyResidualPartitionDisjoint := ?_
      historyResidualPartitionExhaustive :=
        massConservation.admittedDomainIsExactHistoryOrResidual
      admittedSourceMeasure :=
        Measure.restrict input.canonicalSourceMeasure admittedSourceDomain
      historySourceMeasure :=
        Measure.restrict admittedSourceMeasure totalizer.physicalHistoryDomain
      residualSourceMeasure :=
        Measure.restrict admittedSourceMeasure totalizer.typedResidualDomain
      admittedMeasureIsExactInputSourceRestriction := rfl
      historyMeasureIsExactAdmittedRestriction := rfl
      residualMeasureIsExactAdmittedRestriction := rfl }
  · constructor
    · intro x hx
      exact (massConservation.admittedDomainIsExactHistoryOrResidual x).mpr
        (Or.inl hx)
    · intro x hx
      exact (massConservation.admittedDomainIsExactHistoryOrResidual x).mpr
        (Or.inr hx)
  · exact Set.disjoint_left.mpr
      (fun x hx hy =>
        totalizer.physicalHistoryDomainAndResidualAreDisjoint x hx hy)



/-- A0-specialized global MHA input, with no substitute mother measure:
the canonical source is pushed forward from the original A0 datum. -/
structure UGSII_GlobalMHAOriginalA0Input
    (SourceToken : Type uS) (CanonicalSource : Type uR)
    (Coordinate : Type uC)
    [MeasurableSpace CanonicalSource]
    (epsilon : ℝ≥0) (sourceDatum : A0OriginalSourceDatum)
    (sourceIdentity : A0GrandCanonicalSpace → SourceIdentity SourceToken)
    (canonicalSourceMap : A0GrandCanonicalSpace → CanonicalSource)
    (coordinates : UGSII_GlobalCountableSourceCoordinates CanonicalSource Coordinate) where
  input : UGSII_GlobalMHAInput SourceToken CanonicalSource Coordinate
    sourceIdentity canonicalSourceMap coordinates
    (a0OriginalGrandCanonicalMeasure epsilon sourceDatum)
  inputUsesOriginalA0MotherMeasure :
    input.canonicalSourceMeasure =
      Measure.map canonicalSourceMap
        (a0OriginalGrandCanonicalMeasure epsilon sourceDatum)


/-- Step 1 of Theorem 21.1 with the actual A1 marked lift present.
The MHA quotient input is still the A8 quotient of the original A0
configuration, while the A1 marked carrier is required to project back to
that very same A0 mother measure. No second source law is introduced. -/
def ugsiiGlobalMHAInputOfA1A8SW2
    {SourceToken : Type uS} {CanonicalSource : Type uR}
    {Coordinate : Type uC}
    {MarkPayload : Type uM} {OwnerProvenance : Type uO}
    {ParentPayload : Type uP} {ContextPayload : Type uV}
    {PhaseSpaceFibre : Type uF} {SourceCoordinateFibre : Type uD}
    {DenominatorPayload : Type uT}
    [MeasurableSpace CanonicalSource]
    [MeasurableSpace
      (UGSLean.A1.A1MarkedSourceRecord SourceToken source
        A0GrandCanonicalSpace MarkPayload OwnerProvenance ParentPayload
        ContextPayload PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload)]
    (sourceIdentity : A0GrandCanonicalSpace → SourceIdentity SourceToken)
    (epsilon : ℝ≥0) (primitiveSource : A0OriginalSourceDatum)
    (a1Lift : UGSLean.A1.A1OriginalMarkedSourceLift SourceToken source
      MarkPayload OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
      SourceCoordinateFibre DenominatorPayload epsilon primitiveSource)
    (a8Quotient :
      UGSLean.A8.A8CanonicalSourceQuotient
        CanonicalSource SourceToken sourceIdentity)
    (sw2Coordinates :
      UGSLean.SW2.SW2CountableAtlasDeterminingCoordinates
        CanonicalSource Coordinate) :
    UGSII_GlobalMHAInput SourceToken CanonicalSource Coordinate
      sourceIdentity a8Quotient.canonicalQuotientMap
      (ugsiiGlobalCountableCoordinatesOfSW2 sw2Coordinates)
      (a0OriginalGrandCanonicalMeasure epsilon primitiveSource) \\
      (Measure.map a1Lift.primitiveProjection a1Lift.markedSourceMeasure =
        a0OriginalGrandCanonicalMeasure epsilon primitiveSource) :=
  (ugsiiGlobalMHAInputOfA8SW2 sourceIdentity
      (a0OriginalGrandCanonicalMeasure epsilon primitiveSource)
      a8Quotient sw2Coordinates,
    a1Lift.primitiveMarginalPreserved)

end UGSLean.GlobalMHA
