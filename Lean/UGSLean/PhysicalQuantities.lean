import UGSLean.Source
import Mathlib
import UGSLean.Owner
import UGSLean.A0

/-!
# Source-bound physical quantities
AnTT port: UGS-Rattle/antt/src/PhysicalQuantities.antt
The records below preserve the distinct carriers for source mass, owner
inertial mass, kinetic energy, Hilbert stress-energy and Newton coupling.
-/

namespace UGSLean.PhysicalQuantities

open UGSLean.Source UGSLean.Owner UGSLean.A0
open scoped ENNReal

universe uS uD uM uO uC uE uX uT uG

structure SourceProbabilityMassRecord
    {SourceToken : Type uS}
    (source : SourceIdentity SourceToken)
    (Domain : Type uD) (MassValue : Type uM) where
  domain : Domain
  value : MassValue

structure PrimitiveOwnerInertialMassRecord
    {SourceToken : Type uS}
    (source : SourceIdentity SourceToken)
    {OwnerToken : Type uO}
    (owner : OwnerId OwnerToken)
    (InertialMassValue : Type uM) where
  value : InertialMassValue

structure KineticEnergyRecord
    {SourceToken : Type uS}
    (source : SourceIdentity SourceToken)
    (Configuration : Type uC) (EnergyValue : Type uE) where
  configuration : Configuration
  value : EnergyValue

structure HilbertStressEnergyTensorRecord
    {SourceToken : Type uS}
    (source : SourceIdentity SourceToken)
    (GeometricPoint : Type uX) (TensorValue : Type uT) where
  point : GeometricPoint
  value : TensorValue

structure NewtonCouplingRecord
    {SourceToken : Type uS}
    (source : SourceIdentity SourceToken)
    (CouplingValue : Type uG) where
  value : CouplingValue


/-- Source tangent carrier with an explicit temporal coordinate and spatial
position carrier. -/
abbrev UGSSourceTangent (Position : Type*) := ℝ × Position

/-- Statewise Lorentzian geometry keeps the lapse, shift, future cone and
velocity support attached to one regular source state. -/
structure UGSII_StatewiseLorentzianGeometry
    (Tangent Velocity : Type*)
    (velocityDistance : Velocity → Velocity → ℝ)
    (unitTimeTangent : Velocity → Tangent)
    (timeCoframe : ℝ → Tangent → ℝ)
    (spatialQuadratic : Velocity → Tangent → ℝ) where
  lapse : ℝ
  shift : Velocity
  lapsePositive : 0 < lapse
  lorentzianQuadratic : Tangent → ℝ
  lorentzianQuadraticIsCoframeForm :
    ∀ tangent,
      lorentzianQuadratic tangent =
        -(timeCoframe lapse tangent) ^ 2 + spatialQuadratic shift tangent
  futureCone : Set Tangent
  futureConeIsCoframeCone :
    futureCone = {tangent | lorentzianQuadratic tangent ≤ 0 ∧
      0 ≤ timeCoframe lapse tangent}
  velocitySupport : Set Velocity
  velocitySupportIsConeSection :
    velocitySupport = {velocity | velocityDistance velocity shift ≤ lapse}
  velocitySupportIsFutureConeUnitTimeSection :
    ∀ velocity, velocity ∈ velocitySupport ↔
      unitTimeTangent velocity ∈ futureCone

/-- The physical position readout is defined only on the admitted physical
history domain and retains the fixed source identity. -/
structure UGSII_PhysicalHistoryPositionMap
    {SourceToken : Type*}
    (source : SourceIdentity SourceToken)
    (CompleteHistory Position : Type*)
    (physicalHistoryDomain : Set CompleteHistory)
    (positionReadoutMeasurable : Prop) where
  sourceIdentity : CompleteHistory → SourceIdentity SourceToken
  positionReadout :
    {history : CompleteHistory // history ∈ physicalHistoryDomain} → Position
  positionReadoutMeasurableProof : positionReadoutMeasurable
  physicalReadoutPreservesSource :
    ∀ history : {h : CompleteHistory // h ∈ physicalHistoryDomain},
      sourceIdentity history.1 = source

/-- A physical clock receipt is attached to an admitted physical edge and
uses the calibrated lapse-times-reverse-root increment. -/
structure UGSII_PhysicalClockEdgeReceipt
    {SourceToken : Type*}
    (source : SourceIdentity SourceToken)
    (PhysicalEdge RegularState : Type*) where
  edge : PhysicalEdge
  state : RegularState
  lapse : ℝ
  reverseRootIncrement : ℝ
  lapsePositive : 0 < lapse
  reverseRootIncrementPositive : 0 < reverseRootIncrement
  elapsedTime : ℝ
  elapsedTimeIsCalibratedSourceTime :
    elapsedTime = lapse * reverseRootIncrement

/-- Finite physical paths retain every edge receipt and add the calibrated
increments without identifying recursive depth with elapsed time. -/
structure UGSII_FinitePhysicalPathClock
    (PhysicalEdge PhysicalPath : Type*)
    (edgeElapsedTime : PhysicalEdge → ℝ)
    (n : ℕ) where
  path : PhysicalPath
  edgeAt : Fin n → PhysicalEdge
  edgeElapsedTimePositive : ∀ i, 0 < edgeElapsedTime (edgeAt i)
  elapsedTime : ℝ
  elapsedTimeIsSumOfEdgeReceipts :
    elapsedTime = ∑ i : Fin n, edgeElapsedTime (edgeAt i)

inductive UGSII_CausalDependencyKind
  | updateOutputConsumedAsInput
  | nonzeroInternalResponse
  | certifiedDependencyEquivalence
  deriving DecidableEq, Repr

/-- Stone-clock input is a source-native continuous unitary group, distinct
from the discrete generation index. -/
structure UGSII_StoneClockConstruction
    (UnitaryOperator SelfAdjointGenerator : Type*) where
  cylinderTranslation : ℝ → UnitaryOperator
  isUnitaryOnSourceHilbertSpace : UnitaryOperator → Prop
  everyTranslationIsUnitary :
    ∀ t, isUnitaryOnSourceHilbertSpace (cylinderTranslation t)
  identityTranslation : UnitaryOperator
  identityIsUnitary : isUnitaryOnSourceHilbertSpace identityTranslation
  composeTranslation : UnitaryOperator → UnitaryOperator → UnitaryOperator
  translationAtZero : cylinderTranslation 0 = identityTranslation
  translationGroupLaw :
    ∀ s t, composeTranslation (cylinderTranslation s) (cylinderTranslation t) =
      cylinderTranslation (s + t)
  stronglyContinuousOnAdmittedPhysicalCylinder : Prop
  strongContinuityReceipt : stronglyContinuousOnAdmittedPhysicalCylinder
  stoneGenerator : SelfAdjointGenerator
  stoneGeneratorIsUniqueSelfAdjointGenerator : Prop
  stoneUniquenessReceipt : stoneGeneratorIsUniqueSelfAdjointGenerator
  sourceStateCalibrationFixesClockScale : Prop
  calibrationReceipt : sourceStateCalibrationFixesClockScale


/-- Source-affine endpoint chord: Euclidean distance between physical
history position readouts, not an infimum over paths. -/
def ugsSourceAffineChordDistance
    (left right : A0Position) : ℝ :=
  dist left right

/-- A causal arrow is admitted only with a source-native dependency
receipt. Clock ordering alone is not a causal constructor. -/
structure UGSII_MicroscopicCausalDependency
    {Event Receipt : Type*}
    (DependencyReceipt : Event → Event → Type*) where
  sourceEvent : Event
  targetEvent : Event
  kind : UGSII_CausalDependencyKind
  receipt : DependencyReceipt sourceEvent targetEvent

/-- Uniform causal propagation bound on one fixed source and one admitted
path. The endpoint chord and elapsed physical time remain distinct data. -/
structure UGSII_UniformCausalPropagationBound
    {SourceToken History Path : Type*}
    (source : SourceIdentity SourceToken)
    (historySourceIdentity : History → SourceIdentity SourceToken)
    (position : History → A0Position)
    (clock : History → ℝ)
    (causalPathReceipt : Path → Prop)
    (pathJoins : Path → History → History → Prop) where
  admittedPath : Path
  initialEndpoint : History
  finalEndpoint : History
  pathIsAdmitted :
    pathJoins admittedPath initialEndpoint finalEndpoint
  pathHasSourceNativeDependencyReceipt :
    causalPathReceipt admittedPath
  initialEndpointHasFixedSource :
    historySourceIdentity initialEndpoint = source
  finalEndpointHasFixedSource :
    historySourceIdentity finalEndpoint = source
  elapsedTimePositive :
    0 < clock finalEndpoint - clock initialEndpoint
  endpointChordDistance : ℝ
  endpointChordIsSourceAffineDistance :
    endpointChordDistance =
      ugsSourceAffineChordDistance
        (position initialEndpoint) (position finalEndpoint)
  uniformCausalSpeedBound :
    endpointChordDistance ≤ clock finalEndpoint - clock initialEndpoint

/-- Sharpness remains on the original positive-source-mass endpoint domain;
the no-shortcut equality is separate from the uniform upper bound. -/
structure UGSII_CausalSpeedSharpness
    {EndpointPair : Type*}
    (SourceMass : ℕ → ℝ≥0∞)
    (endpointPair : ℕ → EndpointPair)
    (isPositiveTimeAdmitted : EndpointPair → Prop)
    (endpointSpeedRatio selectedSegmentLength endpointChordDistance : ℕ → ℝ) where
  endpointPairInOriginalDomain :
    ∀ n, 2 ≤ n → isPositiveTimeAdmitted (endpointPair n)
  positiveSourceMass :
    ∀ n, 2 ≤ n → SourceMass n > 0
  ratioIsOriginalEndpointRatio :
    ∀ n, 2 ≤ n →
      endpointSpeedRatio n = 1 - 1 / (n : ℝ)
  noShortcutEndpointChord :
    ∀ n, 2 ≤ n →
      endpointChordDistance n = selectedSegmentLength n
  ratioApproachesOne :
    ∀ n, 2 ≤ n →
      |endpointSpeedRatio n - 1| ≤ 1 / (n : ℝ)

/-- Scalar null principal polynomial used by the reduced radiative TT
characteristic comparison. -/
def scalarNullPrincipalPolynomial
    {Cotangent : Type*}
    (inverseMetricQuadratic : Cotangent → ℝ)
    (covector : Cotangent) : ℝ :=
  (1 / 2 : ℝ) * inverseMetricQuadratic covector


/-- Radiative TT characteristic data on the same inverse metric and future
null boundary. The nonzero radiative witness is retained independently of
the characteristic-set identity. -/
structure UGSII_TTRadiativeCharacteristic
    {Cotangent Tangent RadiativeWitness : Type*}
    (inverseMetricQuadratic : Cotangent → ℝ)
    (sharp : Cotangent → Tangent)
    (futureNullBoundary : Set Tangent) where
  ttReducedPrincipalSymbol : Cotangent → ℝ
  ttSymbolIsScalarNullPolynomial :
    ∀ covector,
      ttReducedPrincipalSymbol covector =
        scalarNullPrincipalPolynomial inverseMetricQuadratic covector
  ttCharacteristicSet : Set Cotangent
  futureNullCotangent : Set Cotangent
  futureNullCotangentIsCharacteristic :
    futureNullCotangent ⊆ ttCharacteristicSet
  characteristicSetIsNullCotangentSet :
    ttCharacteristicSet =
      {covector | covector ≠ 0 ∧
        scalarNullPrincipalPolynomial inverseMetricQuadratic covector = 0}
  futureNullCovectorsMapToCausalBoundary :
    ∀ covector, covector ∈ futureNullCotangent →
      sharp covector ∈ futureNullBoundary
  nonzeroRadiativeWitness : RadiativeWitness
  radiativeCharacteristicSpeed : ℝ
  radiativeCharacteristicSpeedIsUGSUnit :
    radiativeCharacteristicSpeed = 1



/-- Ten-coordinate M7 source metric chart. The inverse spatial form, metric
quadratic and volume-density identity are all part of the same chart. -/
structure UGSM7_SourceMetricChart where
  sourceChartCoordinates : Fin 10 → ℝ
  lapse : ℝ
  lapsePositive : 0 < lapse
  shift : A0Velocity
  euclideanPairing : A0Position → A0Position → ℝ
  euclideanPairingSymmetric :
    ∀ x y, euclideanPairing x y = euclideanPairing y x
  euclideanPairingAddLeft :
    ∀ x y z,
      euclideanPairing (x + y) z =
        euclideanPairing x z + euclideanPairing y z
  euclideanPairingSmulLeft :
    ∀ a x y,
      euclideanPairing (a • x) y = a * euclideanPairing x y
  euclideanPairingPositive :
    ∀ x, x ≠ 0 → 0 < euclideanPairing x x
  spatialFormQ : A0Position → A0Position → ℝ
  spatialFormQAddLeft :
    ∀ x y z,
      spatialFormQ (x + y) z = spatialFormQ x z + spatialFormQ y z
  spatialFormQSmulLeft :
    ∀ a x y, spatialFormQ (a • x) y = a * spatialFormQ x y
  spatialFormQSymmetric :
    ∀ x y, spatialFormQ x y = spatialFormQ y x
  spatialFormQPositive :
    ∀ x, x ≠ 0 → 0 < spatialFormQ x x
  spatialInverseH : A0Position → A0Position
  spatialInverseHAdd :
    ∀ x y, spatialInverseH (x + y) = spatialInverseH x + spatialInverseH y
  spatialInverseHSmul :
    ∀ a x, spatialInverseH (a • x) = a • spatialInverseH x
  spatialInverseIdentity :
    ∀ x y, spatialFormQ x (spatialInverseH y) =
      euclideanPairing x y
  metricQuadratic : UGSSourceTangent A0Position → ℝ
  metricQuadraticIsSourceConstructor :
    ∀ tangent,
      metricQuadratic tangent =
        lapse ^ 2 *
          (-(tangent.1 ^ 2) +
            euclideanPairing
              (ugsSourceSpatialCoframe shift tangent)
              (spatialInverseH
                (ugsSourceSpatialCoframe shift tangent)))
  volumeDensity : ℝ
  volumeDensityPositive : 0 < volumeDensity
  determinantQ : ℝ
  determinantQPositive : 0 < determinantQ
  volumeDensityIsR4OverSqrtDet :
    volumeDensity ^ 2 * determinantQ = lapse ^ 8

/-- M7 source-to-metric differential and Hilbert representative. Uniqueness
is tested only on the image of the admitted source differential. -/
structure UGSM7_SourceMetricHilbertResponse
    {SourceToken SourceState SourceTangent MetricTangent HilbertTensor : Type*}
    (source : SourceIdentity SourceToken) where
  sourceChartCoordinate : SourceState → Fin 10 → ℝ
  sourceMetricChart : SourceState → UGSM7_SourceMetricChart
  sourceChartCoordinateIsMetricChart :
    ∀ state,
      sourceChartCoordinate state =
        (sourceMetricChart state).sourceChartCoordinates
  sourceChartHasTenAdmittedCoordinates : Prop
  tenCoordinateReceipt : sourceChartHasTenAdmittedCoordinates
  sourceToMetricDifferential :
    SourceState → SourceTangent → MetricTangent
  sourceToMetricDifferentialInjective :
    ∀ state, Function.Injective (sourceToMetricDifferential state)
  sourceActionCovector : SourceState → SourceTangent → ℝ
  hilbertTensor : SourceState → HilbertTensor
  hilbertPairing : HilbertTensor → MetricTangent → ℝ
  sourceHilbertIdentity :
    ∀ state direction,
      sourceActionCovector state direction =
        -(1 / 2 : ℝ) *
          hilbertPairing (hilbertTensor state)
            (sourceToMetricDifferential state direction)
  hilbertRepresentativeUnique :
    ∀ state left right,
      (∀ direction,
        hilbertPairing left (sourceToMetricDifferential state direction) =
          hilbertPairing right (sourceToMetricDifferential state direction)) →
      left = right



/-- M7 Gibbs source action on the original A0 grand-canonical mother law.
The partition, child/parent ratio, residual normalizer and all four
variation contributions stay on one fixed primitive source. -/
structure UGSM7_GibbsSourceAction
    {SourceToken SourceState SourceTangent : Type*}
    (source : SourceIdentity SourceToken)
    (epsilon : ℝ≥0) (hepsilon : epsilon ≠ 0)
    (primitiveSource : A0OriginalSourceDatum)
    [MeasurableSpace A0GrandCanonicalSpace] where
  sourceIdentityOfState : SourceState → SourceIdentity SourceToken
  sourceIdentityIsFixed :
    ∀ state, sourceIdentityOfState state = source
  motherSourceMeasure : Measure A0GrandCanonicalSpace
  motherSourceMeasureIsOriginalA0Law :
    motherSourceMeasure =
      a0GrandCanonicalMeasure epsilon primitiveSource.density
        primitiveSource.density_h1
  partitionFunctionIsOriginalA0Restriction : Prop
  originalA0PartitionReceipt : partitionFunctionIsOriginalA0Restriction
  forbiddenSet : SourceState → Set A0GrandCanonicalSpace
  forbiddenSetMeasurable :
    ∀ state, MeasurableSet (forbiddenSet state)
  partitionMass : SourceState → ℝ≥0∞
  partitionMassIsOriginalRestriction :
    ∀ state,
      partitionMass state = motherSourceMeasure (forbiddenSet state)
  partitionFunction : SourceState → ℝ
  partitionFunctionPositive : ∀ state, 0 < partitionFunction state
  logPartition : SourceState → ℝ
  logPartitionIsLogarithm :
    ∀ state, logPartition state = Real.log (partitionFunction state)
  sourceAction : SourceState → ℝ
  sourceActionIsNegativeLogPartition :
    ∀ state, sourceAction state = -logPartition state
  partitionRatio : SourceState → SourceState → ℝ
  partitionRatioIsChildOverParent :
    ∀ parent child,
      partitionRatio parent child =
        partitionFunction child / partitionFunction parent
  residualContinuationNormalizer : SourceState → ℝ
  residualContinuationIsChildInversePartition :
    ∀ child,
      residualContinuationNormalizer child = 1 / partitionFunction child
  completeJointNormalizerCancellation :
    ∀ parent child,
      partitionRatio parent child * residualContinuationNormalizer child =
        1 / partitionFunction parent
  internalScoreResponse : SourceState → SourceTangent → ℝ
  selectorDomainMotionResponse : SourceState → SourceTangent → ℝ
  rnCoareaResponse : SourceState → SourceTangent → ℝ
  signedReynoldsBoundaryFlux : SourceState → SourceTangent → ℝ
  completeSourceActionCovector : SourceState → SourceTangent → ℝ
  completeSourceActionVariation :
    ∀ state direction,
      completeSourceActionCovector state direction =
        internalScoreResponse state direction +
        selectorDomainMotionResponse state direction +
        rnCoareaResponse state direction +
        signedReynoldsBoundaryFlux state direction



/-- M7 N3 Fisher-Riesz/Newton calibration. The Fisher null quotient,
Moore-Penrose receipt, complete destination-row law and independent
geometric response remain explicit hypotheses on the same source. -/
structure UGSM7_N3FisherRieszNewtonCalibration
    {SourceToken SourceTangent : Type*}
    (source : SourceIdentity SourceToken) where
  sourceActionCovector : SourceTangent → ℝ
  fisherForm : SourceTangent → SourceTangent → ℝ
  fisherFormSymmetric :
    ∀ u v, fisherForm u v = fisherForm v u
  fisherFormNonnegative :
    ∀ u, 0 ≤ fisherForm u u
  fisherIdentifiableQuotientDeclared : Prop
  fisherIdentifiableQuotientReceipt : fisherIdentifiableQuotientDeclared
  fisherNullDirectionsQuotiented : Prop
  fisherNullQuotientReceipt : fisherNullDirectionsQuotiented
  fisherPseudoinverseIsMoorePenroseOnQuotient : Prop
  fisherMoorePenroseReceipt : fisherPseudoinverseIsMoorePenroseOnQuotient
  sourceCovectorAnnihilatesFisherNullDirections : Prop
  sourceCovectorNullspaceReceipt : sourceCovectorAnnihilatesFisherNullDirections
  fisherPseudoinverse : (SourceTangent → ℝ) → SourceTangent
  fisherRieszDirection : SourceTangent
  fisherRieszDirectionIsPseudoinverse :
    fisherRieszDirection = fisherPseudoinverse sourceActionCovector
  sourceResponseAN3 : ℝ
  sourceResponseIsPairing :
    sourceResponseAN3 = sourceActionCovector fisherRieszDirection
  sourceResponseStrictlyPositive : 0 < sourceResponseAN3
  fullKernelDQMReceipt : Prop
  fullKernelDQMIsAdmitted : fullKernelDQMReceipt
  finiteCountableFisherLimitReceipt : Prop
  finiteCountableFisherLimitIsAdmitted : finiteCountableFisherLimitReceipt
  allDestinationStrataEnterFisherLaw : Prop
  completeRowFisherReceipt : allDestinationStrataEnterFisherLaw
  n3DirectionIsAdmittedDifferentiable : Prop
  admittedDirectionReceipt : n3DirectionIsAdmittedDifferentiable
  independentGeometricResponseCN3 : ℝ
  independentGeometricResponseStrictlyNegative :
    independentGeometricResponseCN3 < 0
  geometricResponseExcludesUnknownCoupling : Prop
  independentResponseReceipt : geometricResponseExcludesUnknownCoupling
  kappaUGS : ℝ
  kappaIsSameRootResponseRatio :
    kappaUGS =
      -independentGeometricResponseCN3 / (2 * sourceResponseAN3)
  kappaFinitePositive : 0 < kappaUGS
  newtonConstant : ℝ
  newtonConstantIsPHNormalization :
    newtonConstant = kappaUGS / (8 * Real.pi)
  newtonConstantIsSameN3ResponseRatio :
    newtonConstant =
      -independentGeometricResponseCN3 /
        (16 * Real.pi * sourceResponseAN3)
  newtonConstantFinitePositive : 0 < newtonConstant



/-- Complete three-term M7 action: Palatini-Holst bulk, original Gibbs
source action and the complete M6 boundary/edge/corner receiving term. -/
structure UGSM7_PalatiniHolstSourceCoupledAction
    {SourceToken SourceState SourceTangent MetricTangent HilbertTensor
      CoFrame SpinConnection M6RelativeFrame : Type*}
    (source : SourceIdentity SourceToken)
    (epsilon : ℝ≥0) (hepsilon : epsilon ≠ 0)
    (primitiveSource : A0OriginalSourceDatum)
    [MeasurableSpace A0GrandCanonicalSpace]
    (sourceAction :
      UGSM7_GibbsSourceAction
        (SourceToken := SourceToken) (SourceState := SourceState)
        (SourceTangent := SourceTangent)
        source epsilon hepsilon primitiveSource)
    (sourceMetricResponse :
      UGSM7_SourceMetricHilbertResponse
        (SourceToken := SourceToken) (SourceState := SourceState)
        (SourceTangent := SourceTangent) (MetricTangent := MetricTangent)
        (HilbertTensor := HilbertTensor) source) where
  palatiniHolstBulkAction : CoFrame → SpinConnection → ℝ
  m6CompleteBoundaryAction : CoFrame → SpinConnection → M6RelativeFrame → ℝ
  sourceCoframeOfState : SourceState → CoFrame
  sourceMetricOfCoframe : CoFrame → MetricTangent
  sourceMetricValue : SourceState → MetricTangent
  sourceMetricValueIsCoframeMetric :
    ∀ state,
      sourceMetricValue state = sourceMetricOfCoframe (sourceCoframeOfState state)
  palatiniHolstBulkActionIsRegisteredPHIntegral : Prop
  palatiniHolstBulkActionReceipt : palatiniHolstBulkActionIsRegisteredPHIntegral
  m6ActionIsCompleteReceivingRepresentative : Prop
  m6CompleteReceivingReceipt : m6ActionIsCompleteReceivingRepresentative
  totalAction : CoFrame → SpinConnection → M6RelativeFrame → SourceState → ℝ
  totalActionIsOriginalThreeTermFunctional :
    ∀ coframe connection relativeFrame state,
      totalAction coframe connection relativeFrame state =
        palatiniHolstBulkAction coframe connection +
        sourceAction.sourceAction state +
        m6CompleteBoundaryAction coframe connection relativeFrame
  sourceMetricVariationIsHilbertResponse :
    ∀ state (direction : SourceTangent),
      sourceAction.completeSourceActionCovector state direction =
        -(1 / 2 : ℝ) *
          sourceMetricResponse.hilbertPairing
            (sourceMetricResponse.hilbertTensor state)
            (sourceMetricResponse.sourceToMetricDifferential state direction)
  independentConnectionEquation : Prop
  connectionEquationRetained : independentConnectionEquation
  completeMetricEulerLagrangeEquation : Prop
  metricEulerLagrangeReceipt : completeMetricEulerLagrangeEquation
  m6BoundaryReceivingNotDiscarded : Prop
  m6ReceivingReceipt : m6BoundaryReceivingNotDiscarded
  weakFieldNewtonDictionary :
    ∀ kappaUGS newtonConstant : ℝ,
      newtonConstant = kappaUGS / (8 * Real.pi)

/-- The complete physical zero keeps the fixed root and all four residual
sectors together; no sector is dropped from the zero configuration. -/
structure UGSM7_CompletePhysicalZero
    {Root Field Conn ADM Boundary : Type*}
    (phResidualType : Type*)
    (connectionResidualType : Type*)
    (admResidualType : Type*)
    (m6BoundaryResidualType : Type*)
    (phZero : phResidualType)
    (connectionZero : connectionResidualType)
    (admZero : admResidualType)
    (m6BoundaryZero : m6BoundaryResidualType) where
  fixedSourceRoot : Root
  fieldConfiguration : Field
  connectionConfiguration : Conn
  admConfiguration : ADM
  m6CompleteBoundaryConfiguration : Boundary
  couplingParameter : ℝ
  couplingParameterIsUnit : couplingParameter = 1
  phCoframeResidual : phResidualType
  independentConnectionResidual : connectionResidualType
  admResidual : admResidualType
  m6CompleteReceivingResidual : m6BoundaryResidualType
  phCoframeResidualIsZero : phCoframeResidual = phZero
  independentConnectionResidualIsZero :
    independentConnectionResidual = connectionZero
  admResidualIsZero : admResidual = admZero
  m6CompleteReceivingResidualIsZero :
    m6CompleteReceivingResidual = m6BoundaryZero



/-- Physical clock on the admitted physical-history subtype. Every edge
increment is tied to its receipt and statewise lapse; path time is additive,
and Stone's continuous parameter is explicitly identified with this clock. -/
structure UGSII_PhysicalClockOnAdmittedDomain
    {SourceToken History Edge Path HilbertSpace UnitaryOperator Generator : Type*}
    (source : SourceIdentity SourceToken)
    (historySourceIdentity : History → SourceIdentity SourceToken)
    (pathInitial pathTerminal : Path → History)
    (pathConcat : Path → Path → Path)
    (physicalHistoryDomain : Set History)
    (stateGeometry :
      {history : History // history ∈ physicalHistoryDomain} →
        UGSII_StatewiseLorentzianGeometry
          (UGSSourceTangent A0Position) A0Velocity
          (fun left right => dist left right)
          (fun velocity => (1, velocity))
          ugsSourceTimeCoframe ugsSourceSpatialQuadratic)
    (stoneClock :
      UGSII_StoneClockConstruction UnitaryOperator Generator)
    [MeasurableSpace History] where
  physicalHistoryDomainMeasurable : MeasurableSet physicalHistoryDomain
  clock :
    {history : History // history ∈ physicalHistoryDomain} → ℝ
  edgeReceipt :
    Edge → UGSII_PhysicalClockEdgeReceipt source Edge
      {history : History // history ∈ physicalHistoryDomain}
  edgeElapsedTime : Edge → ℝ
  edgeElapsedTimeIsReceipt :
    ∀ edge, edgeElapsedTime edge = (edgeReceipt edge).elapsedTime
  edgeLapseIsStatewiseLapse :
    ∀ edge,
      (edgeReceipt edge).lapse =
        (stateGeometry (edgeReceipt edge).state).lapse
  pathElapsedTime : Path → ℝ
  edgeAsPhysicalPath : Edge → Path
  edgePathInitialIsReceiptedState :
    ∀ edge, pathInitial (edgeAsPhysicalPath edge) =
      (edgeReceipt edge).state.1
  edgePathInitialInPhysicalDomain :
    ∀ edge, pathInitial (edgeAsPhysicalPath edge) ∈ physicalHistoryDomain
  edgePathTerminalInPhysicalDomain :
    ∀ edge, pathTerminal (edgeAsPhysicalPath edge) ∈ physicalHistoryDomain
  edgePathElapsedTimeIsReceipt :
    ∀ edge, pathElapsedTime (edgeAsPhysicalPath edge) = edgeElapsedTime edge
  edgeClockIncrementIsClockDifference :
    ∀ edge,
      clock ⟨pathTerminal (edgeAsPhysicalPath edge),
        edgePathTerminalInPhysicalDomain edge⟩ -
      clock ⟨pathInitial (edgeAsPhysicalPath edge),
        edgePathInitialInPhysicalDomain edge⟩ = edgeElapsedTime edge
  pathElapsedTimeIsAdditive :
    ∀ left right,
      pathElapsedTime (pathConcat left right) =
        pathElapsedTime left + pathElapsedTime right
  pathClockDifference :
    ∀ path (initialMem : pathInitial path ∈ physicalHistoryDomain)
      (terminalMem : pathTerminal path ∈ physicalHistoryDomain),
      clock ⟨pathTerminal path, terminalMem⟩ -
        clock ⟨pathInitial path, initialMem⟩ = pathElapsedTime path
  initialEndpointHasFixedSource :
    ∀ path, historySourceIdentity (pathInitial path) = source
  terminalEndpointHasFixedSource :
    ∀ path, historySourceIdentity (pathTerminal path) = source
  stoneParameterIsSamePhysicalClock : Prop
  stoneClockReceipt : stoneParameterIsSamePhysicalClock
  clockUniqueRelativeToRegisteredReceipts : Prop
  clockUniquenessReceipt : clockUniqueRelativeToRegisteredReceipts



/-- Source-preserving Lorentzian direct limit. R1 overlap, R2 restriction,
R3 admitted recomputation and R4 separate genealogy retain distinct
receipts; position, clock, metric and future cone descend to the limit. -/
structure UGSII_SourcePreservingLorentzianDirectLimit
    {SourceToken RegularState PrimitiveMark LimitPoint : Type*}
    (source : SourceIdentity SourceToken)
    (stateSourceIdentity : RegularState → SourceIdentity SourceToken)
    (stateGeometry :
      RegularState →
        UGSII_StatewiseLorentzianGeometry
          (UGSSourceTangent A0Position) A0Velocity
          (fun left right => dist left right)
          (fun velocity => (1, velocity))
          ugsSourceTimeCoframe ugsSourceSpatialQuadratic)
    (R1Overlap : RegularState → RegularState → Type)
    (R2Restriction : RegularState → RegularState → Prop)
    (R3Admitted : RegularState → PrimitiveMark → Prop)
    (R4SeparateGenealogy : RegularState → RegularState → Prop)
    (R4EmbeddingReceipt : RegularState → RegularState → Type)
    (physicalHistoryDomain : Set RegularState)
    (positionReadoutMeasurable : Prop)
    (physicalHistoryPositionMap :
      UGSII_PhysicalHistoryPositionMap source RegularState A0Position
        physicalHistoryDomain positionReadoutMeasurable)
    [MeasurableSpace RegularState] where
  stateSourceIsFixed :
    ∀ state, stateSourceIdentity state = source
  r1TangentPullback :
    ∀ left right, R1Overlap left right →
      UGSSourceTangent A0Position → UGSSourceTangent A0Position
  r1LorentzianFormPreserved :
    ∀ left right (overlap : R1Overlap left right) tangent,
      ugsStatewiseLorentzianQuadratic
        (stateGeometry right).lapse (stateGeometry right).shift
        (r1TangentPullback left right overlap tangent) =
      ugsStatewiseLorentzianQuadratic
        (stateGeometry left).lapse (stateGeometry left).shift tangent
  r1SpatialFormPreserved :
    ∀ left right (overlap : R1Overlap left right) tangent,
      ugsSourceSpatialQuadratic (stateGeometry right).shift
        (r1TangentPullback left right overlap tangent) =
      ugsSourceSpatialQuadratic (stateGeometry left).shift tangent
  r1TimeCoframePreserved :
    ∀ left right (overlap : R1Overlap left right) tangent,
      ugsSourceTimeCoframe (stateGeometry right).lapse
        (r1TangentPullback left right overlap tangent) =
      ugsSourceTimeCoframe (stateGeometry left).lapse tangent
  r1FutureConePreserved :
    ∀ left right (overlap : R1Overlap left right) tangent,
      tangent ∈ (stateGeometry left).futureCone ↔
        r1TangentPullback left right overlap tangent ∈
          (stateGeometry right).futureCone
  r2IsSameSourceRestriction :
    ∀ left right, R2Restriction left right →
      stateSourceIdentity left = stateSourceIdentity right
  r3DirectedChildGeneration : RegularState → PrimitiveMark → RegularState
  r3GenerationIsAdmitted :
    ∀ parent mark, R3Admitted parent mark
  r3ChildPreservesPrimitiveSource :
    ∀ parent mark,
      stateSourceIdentity (r3DirectedChildGeneration parent mark) =
        stateSourceIdentity parent
  recomputedChildGeometry :
    RegularState → PrimitiveMark →
      UGSII_StatewiseLorentzianGeometry
        (UGSSourceTangent A0Position) A0Velocity
        (fun left right => dist left right)
        (fun velocity => (1, velocity))
        ugsSourceTimeCoframe ugsSourceSpatialQuadratic
  r3ChildGeometryIsRecomputed :
    ∀ parent mark,
      recomputedChildGeometry parent mark =
        stateGeometry (r3DirectedChildGeneration parent mark)
  r4IdentificationRequiresSourcePreservingEmbedding :
    ∀ left right, R4SeparateGenealogy left right →
      R1Overlap left right → R4EmbeddingReceipt left right
  stateToLimit : RegularState → LimitPoint
  everyRegularStateIsPhysicalHistory :
    ∀ state, state ∈ physicalHistoryDomain
  statePosition : RegularState → A0Position
  statePositionIsPhysicalHistoryReadout :
    ∀ state,
      statePosition state =
        physicalHistoryPositionMap.positionReadout
          ⟨state, everyRegularStateIsPhysicalHistory state⟩
  limitPosition : LimitPoint → A0Position
  positionReadoutDescends :
    ∀ state, limitPosition (stateToLimit state) = statePosition state
  stateClock : RegularState → ℝ
  limitClock : LimitPoint → ℝ
  clockReadoutDescends :
    ∀ state, limitClock (stateToLimit state) = stateClock state
  limitLorentzianQuadratic : LimitPoint → UGSSourceTangent A0Position → ℝ
  stateMetricIsLimitMetric :
    ∀ state tangent,
      limitLorentzianQuadratic (stateToLimit state) tangent =
        ugsStatewiseLorentzianQuadratic
          (stateGeometry state).lapse (stateGeometry state).shift tangent
  limitFutureCone : LimitPoint → Set (UGSSourceTangent A0Position)
  stateFutureConeIsLimitCone :
    ∀ state, limitFutureCone (stateToLimit state) =
      (stateGeometry state).futureCone
  limitChordDistance : LimitPoint → LimitPoint → ℝ
  limitChordDistanceIsSourceAffine :
    ∀ left right,
      limitChordDistance left right =
        ugsSourceAffineChordDistance (limitPosition left) (limitPosition right)


end UGSLean.PhysicalQuantities
