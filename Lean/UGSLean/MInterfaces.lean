import UGSLean.Source
import UGSLean.DRA03H

/-!
# UGS-I/II M1–M7 interface records
AnTT port: UGS-Rattle/antt/src/MInterfaces.antt
The records preserve the original carrier distinctions and receipt interfaces.
M1–M7 interfaces are collected here; M8–M12 are defined in their dedicated source-port modules.
-/

namespace UGSLean.MInterfaces

open UGSLean.Source

universe uS uX uG uV uSig uVac uE uB uR uReg uD uN uC uQ uK uT uSh uClock uA uP uH

structure UGSM1SourceGeneratedLorentzianGeometry
    {SourceToken : Type uS}
    (source : SourceIdentity SourceToken)
    (CompleteState : Type uX)
    (LorentzianMetric : Type uG)
    (RegularGeometryCarrier : Set CompleteState)
    (VacuumEquationReceipt : Type uV)
    (SignatureReceipt : Type uSig)
    (ChildRecomputationReceipt : Type uVac)
    [MeasurableSpace CompleteState] [MeasurableSpace LorentzianMetric] where
  sourceIdentity : CompleteState → SourceIdentity SourceToken
  metricReadout :
    (state : CompleteState) → state ∈ RegularGeometryCarrier → LorentzianMetric
  metricReadoutMeasurable :
    Measurable (fun pair : {state : CompleteState // state ∈ RegularGeometryCarrier} =>
      metricReadout pair.1 pair.2)
  sourceIdentityIsPreserved : ∀ state, sourceIdentity state = source
  lorentzianSignatureReceipt :
    (state : CompleteState) → (h : state ∈ RegularGeometryCarrier) → SignatureReceipt
  sourceVacuumEquationReceipt :
    (state : CompleteState) → (h : state ∈ RegularGeometryCarrier) → VacuumEquationReceipt
  completeChildRecomputation :
    (state next : CompleteState) → next ∈ RegularGeometryCarrier →
      ChildRecomputationReceipt

structure UGSM2OrientedCoframeBranch
    {SourceToken : Type uS}
    (source : SourceIdentity SourceToken)
    (CompleteState : Type uX)
    (LorentzianMetric : Type uG)
    (RegularGeometryCarrier : Set CompleteState)
    (VacuumEquationReceipt : Type uV)
    (SignatureReceipt : Type uSig)
    (ChildRecomputationReceipt : Type uVac)
    (Coframe : Type uE)
    (PlebanskiBranch : Type uB)
    (CoframeRegularityReceipt : Type uReg)
    (BranchSelectionReceipt : Type uR)
    [MeasurableSpace CompleteState] [MeasurableSpace LorentzianMetric]
    (m1 : UGSM1SourceGeneratedLorentzianGeometry source CompleteState
      LorentzianMetric RegularGeometryCarrier VacuumEquationReceipt
      SignatureReceipt ChildRecomputationReceipt) where
  coframe : (state : CompleteState) → state ∈ RegularGeometryCarrier → Coframe
  coframeMetric : Coframe → LorentzianMetric
  coframeFactorizesM1Metric :
    ∀ state h, coframeMetric (coframe state h) = m1.metricReadout state h
  coframeIsInvertibleAndOriented :
    ∀ state (h : state ∈ RegularGeometryCarrier), CoframeRegularityReceipt
  selectedPlebanskiBranch :
    ∀ state (h : state ∈ RegularGeometryCarrier), PlebanskiBranch
  branchSelectedBySourceReceipt :
    ∀ state (h : state ∈ RegularGeometryCarrier), BranchSelectionReceipt

structure UGSM3FiniteCausalDiamond
    (CompleteState : Type uX) (Diamond : Type uD) (NullSheet : Type uN)
    (SpacelikeCap : Type uC) (RegularGeometryCarrier : Set CompleteState)
    (M3BoundaryReceipt : Type uR) where
  diamond : (state : CompleteState) → state ∈ RegularGeometryCarrier → Diamond
  pastNullSheet : Diamond → NullSheet
  futureNullSheet : Diamond → NullSheet
  initialCap : Diamond → SpacelikeCap
  finalCap : Diamond → SpacelikeCap
  finiteTruncationReceipt :
    ∀ state (h : state ∈ RegularGeometryCarrier), M3BoundaryReceipt
  nullCapCornerMatching :
    ∀ state (h : state ∈ RegularGeometryCarrier), M3BoundaryReceipt
  completeChildRecomputation :
    ∀ state next, next ∈ RegularGeometryCarrier → M3BoundaryReceipt

structure UGSM4NullOpticalData
    (NullSheet : Type uN) (ScreenMetric : Type uQ)
    (NullSecondFundamentalForm : Type uK) (Expansion : Type uT)
    (Shear : Type uSh) (RadiativeClock : Type uClock)
    (OpticalReceipt : Type uR) where
  screenMetric : NullSheet → ScreenMetric
  nullSecondFundamentalForm : NullSheet → NullSecondFundamentalForm
  expansion : NullSheet → Expansion
  shear : NullSheet → Shear
  raychaudhuriReceipt : (sheet : NullSheet) → OpticalReceipt
  radiativeShearClock : (sheet : NullSheet) → RadiativeClock
  radiativeClockDelayReceipt : (sheet : NullSheet) → OpticalReceipt

structure UGSM5CharacteristicCapCornerPackage
    (CharacteristicData : Type uD) (CapData : Type uC)
    (CornerData : Type uK) (MatchingReceipt : Type uR) where
  characteristicData : CharacteristicData
  capData : CapData
  cornerData : CornerData
  nullNullMatching : MatchingReceipt
  nullCapMatching : MatchingReceipt
  capCornerMatching : MatchingReceipt
  affineFlatReconstructionReceipt : MatchingReceipt
  completeChildRecomputationReceipt : MatchingReceipt

structure UGSM6BoundaryPhaseSpace
    (FieldConfiguration : Type uX) (FirstOrderAction : Type uA)
    (PresymplecticPotential : Type uP) (ReducedPhaseSpace : Type uR)
    (EdgeFrame : Type uE) (BoundaryCharge : Type uQ)
    (CapHamiltonian : Type uH) (BoundaryReceipt : Type uC) where
  fieldConfiguration : FieldConfiguration
  firstOrderAction : FirstOrderAction
  presymplecticPotential : PresymplecticPotential
  reducedPhaseSpace : ReducedPhaseSpace
  edgeFrame : EdgeFrame
  lorentzMomentMap : BoundaryCharge
  cornerCharge : BoundaryCharge
  capTranslationHamiltonian : CapHamiltonian
  bulkNullCapCornerEdgeMatching : BoundaryReceipt
  oppositeOrientationChargeMatching : BoundaryReceipt
  pairedBoundaryRepresentativeCompensation : BoundaryReceipt

structure UGSM7FinitePositiveNewtonCoupling
    {SourceToken : Type uS}
    (source : SourceIdentity SourceToken)
    (SameRootPhysicalConfiguration : Type uX)
    (NewtonCoupling : Type uG)
    (VariationalReceipt : Type uR) where
  sameRootPhysicalConfiguration : SameRootPhysicalConfiguration
  sourceIdentity : SourceIdentity SourceToken
  sourceIdentityIsFixed : sourceIdentity = source
  sourceCoupledVariationalReceipt : VariationalReceipt
  finiteStrictlyPositiveNewtonCoupling : NewtonCoupling
  originalDomainPositivityReceipt : VariationalReceipt


/-- M8: admitted-arrow amplitudes and the embedded R1 phase interface share
one complete-state arrow domain. -/
structure UGSM8AdmittedAmplitudeCorrespondence
    (CompleteState : Type*)
    (AdmittedArrow : CompleteState → CompleteState → Type*)
    (RotationR1Arrow : CompleteState → CompleteState → Type*)
    (PhaseLine UnitaryMap Amplitude AmplitudeReceipt PhaseScalar : Type*)
    (PentagonCoherence :
      (x y z w v : CompleteState) →
      AdmittedArrow x y → AdmittedArrow y z →
      AdmittedArrow z w → AdmittedArrow w v → Type*)
    (historyCorrespondence :
      UGSCompleteHistoryCorrespondenceSystem
        CompleteState AdmittedArrow PentagonCoherence)
    (rotationR1Phase :
      UGSRotationR1PhaseInterface
        CompleteState RotationR1Arrow PhaseLine PhaseScalar) where
  unitaryAction : (x y : CompleteState) → AdmittedArrow x y → UnitaryMap
  amplitude :
    (x y z : CompleteState) →
    AdmittedArrow x y → AdmittedArrow y z → Amplitude
  originalH1H5CommonReducedDomainReceipt : AmplitudeReceipt
  sourcePreservingDiffeomorphismNaturality : AmplitudeReceipt
  cutGluingPhaseLineNaturality : AmplitudeReceipt
  correspondenceAssociatorAndPentagon : AmplitudeReceipt
  rotationR1ArrowEmbedded :
    ∀ x y, RotationR1Arrow x y → AdmittedArrow x y
  rotationR1PhaseNaturalityReceipt : AmplitudeReceipt

/-- M9: the null ideal is a quotient only at the Hilbert/GNS representation
level; source and typed-residual records remain retained. -/
structure UGSM9PositiveGNSRepresentation
    (PreparationAlgebra HilbertCarrier Involution Pairing PositivityReceipt : Type*) where
  sourceConjugationInvolution : Involution
  commonCutPairing : Pairing
  positiveGramReceipt : PositivityReceipt
  hilbertCompletion : HilbertCarrier
  nullIdealIsOnlyHilbertRepresentationQuotient : PositivityReceipt
  sourceAndResidualRecordsAreRetained : PositivityReceipt

/-- M10: disjoint-union factorization is an amplitude/Hilbert tensor law,
not a probabilistic independence statement about primitive sources. -/
structure UGSM10DisjointUnionMonoidalFactorization
    (BoundaryComponent HilbertCarrier TensorProductCarrier Amplitude
      FactorizationReceipt : Type*) where
  disjointUnionHilbertTensor :
    BoundaryComponent → BoundaryComponent → TensorProductCarrier
  tensorProductIdentification : TensorProductCarrier
  disjointUnionAmplitudeProduct : Amplitude → Amplitude → Amplitude
  emptyCobordismUnit : Amplitude
  productStateAndGNSReceipt : FactorizationReceipt
  finitePairingTraceMultiplicativity : FactorizationReceipt

/-- M11: continuous physical time is distinct from the discrete D37
generation index, and its Stone generator is received as the M6 Hamiltonian. -/
structure UGSM11StonePhysicalTimeEvolution
    (HilbertCarrier PhysicalTime UnitaryOperator StoneGenerator StoneReceipt : Type*) where
  timeGroup : PhysicalTime → UnitaryOperator
  groupLawReceipt : StoneReceipt
  inverseAndAdjointReceipt : StoneReceipt
  strongContinuityReceipt : StoneReceipt
  selfAdjointStoneGenerator : StoneGenerator
  generatorIsM6CapHamiltonian : StoneReceipt
  discreteGenerationIndexIsNotPhysicalTime : StoneReceipt

/-- M12: the finite spectral contraction belongs to the Hilbert carrier;
its spectral measure is kept distinct from the A0 source measure. -/
structure UGSM12FiniteSpectralContraction
    (HilbertCarrier SelfAdjointGenerator ProjectionValuedMeasure
      HilbertSpectralMeasure SpectralReceipt : Type*) where
  selfAdjointGenerator : SelfAdjointGenerator
  spectralProjectionValuedMeasure : ProjectionValuedMeasure
  positiveHilbertSpectralMeasure : HilbertSpectralMeasure
  lowerSpectralSupportReceipt : SpectralReceipt
  compactEnergySmearingFiniteness : SpectralReceipt
  finiteCompatibleContractionIdentity : SpectralReceipt
  spectralMeasureIsNotA0SourceMeasure : SpectralReceipt


end UGSLean.MInterfaces
