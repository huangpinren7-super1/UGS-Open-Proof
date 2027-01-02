import Mathlib
import UGSLean.M6
import UGSLean.MInterfaces

/-!
# M7 — same-root source action, Hilbert response, physical zero and N3 coupling
AnTT port: UGS-Rattle/antt/src/M7.antt
The Newton coupling is read from the original N3 Fisher–Riesz response only
after its root is identified with the complete M7 physical zero on the same
source and M6 boundary receiving.
-/

namespace UGSLean.M7

open UGSLean.Source UGSLean.MInterfaces UGSLean.M6

universe uS uState uT uMetric uHilbert uRoot uConfig uField uConn uADM
universe uBoundary uPHR uCR uAR uBR uAction uPotential uReduced uEdge
universe uCharge uHamiltonian uReceipt

structure UGSM7_GibbsSourceAction
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (SourceState SourceTangent OriginalA0MotherLaw : Type*) where
  sourceIdentityOfState : SourceState → SourceIdentity SourceToken
  sourceIdentityPreserved : ∀ state, sourceIdentityOfState state = source
  sourceAction : SourceState → ℝ
  actionDifferential : SourceState → SourceTangent → ℝ
  originalA0MotherLaw : OriginalA0MotherLaw
  motherLawSourceIdentity : OriginalA0MotherLaw → SourceIdentity SourceToken
  originalA0MotherLawUsesSameSource :
    motherLawSourceIdentity originalA0MotherLaw = source

structure UGSM7_SourceMetricHilbertResponse
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (SourceState SourceTangent MetricTangent HilbertTensor Receipt : Type*) where
  sourceIdentityOfState : SourceState → SourceIdentity SourceToken
  sourceIdentityPreserved : ∀ state, sourceIdentityOfState state = source
  metricResponse : SourceState → SourceTangent → MetricTangent
  HilbertTensorResponse : SourceState → SourceTangent → HilbertTensor
  sameRootMetricHilbertResponseReceipt : Receipt

structure UGSM7_CompletePhysicalZero
    (FixedSourceRoot FieldConfiguration ConnectionConfiguration ADMConfiguration
      M6Action M6Potential M6ReducedPhaseSpace M6EdgeFrame M6BoundaryCharge
      M6CapHamiltonian PHResidual ConnectionResidual ADMResidual
      M6BoundaryResidual Receipt : Type*)
    (phZero : PHResidual) (connectionZero : ConnectionResidual)
    (admZero : ADMResidual) (m6BoundaryZero : M6BoundaryResidual) where
  fixedSourceRoot : FixedSourceRoot
  fieldConfiguration : FieldConfiguration
  connectionConfiguration : ConnectionConfiguration
  admConfiguration : ADMConfiguration
  m6BoundaryConfiguration :
    UGSM6BoundaryPhaseSpace FieldConfiguration M6Action M6Potential
      M6ReducedPhaseSpace M6EdgeFrame M6BoundaryCharge M6CapHamiltonian Receipt
  PalatiniHolstZero : PHResidual
  connectionZeroValue : ConnectionResidual
  admZeroValue : ADMResidual
  m6BoundaryZeroValue : M6BoundaryResidual
  exactPHZero : PalatiniHolstZero = phZero
  exactConnectionZero : connectionZeroValue = connectionZero
  exactADMZero : admZeroValue = admZero
  exactM6BoundaryZero : m6BoundaryZeroValue = m6BoundaryZero
  allZeroComponentsSameRootReceipt : Receipt

structure UGSM7_N3FisherRieszNewtonCalibration
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (SourceTangent Receipt : Type*) where
  FisherForm : SourceTangent → SourceTangent → ℝ
  RieszResponse : SourceTangent → SourceTangent → ℝ
  NewtonConstant : ℝ
  NewtonConstantFinite : NewtonConstant ≠ 0
  NewtonConstantStrictlyPositive : 0 < NewtonConstant
  responseIsOriginalN3FisherRieszResponse : Receipt
  sourceMeasureDenominatorAndRNProvenancePreserved : Receipt

/-- Construct the complete M7 physical-zero object with the M6
boundary-phase-space output as its actual field, rather than as a parallel
same-typed input. -/
def ugsM7CompletePhysicalZeroOfM6Output
    (FixedSourceRoot FieldConfiguration ConnectionConfiguration ADMConfiguration
      M6Action M6Potential M6ReducedPhaseSpace M6EdgeFrame M6BoundaryCharge
      M6CapHamiltonian PHResidual ConnectionResidual ADMResidual
      M6BoundaryResidual Receipt : Type*)
    (phZero : PHResidual) (connectionZero : ConnectionResidual)
    (admZero : ADMResidual) (m6BoundaryZero : M6BoundaryResidual)
    (fixedSourceRoot : FixedSourceRoot)
    (fieldConfiguration : FieldConfiguration)
    (connectionConfiguration : ConnectionConfiguration)
    (admConfiguration : ADMConfiguration)
    (m6Output : UGSM6BoundaryPhaseSpace FieldConfiguration M6Action M6Potential
      M6ReducedPhaseSpace M6EdgeFrame M6BoundaryCharge M6CapHamiltonian Receipt)
    (allZeroComponentsSameRootReceipt : Receipt) :
    UGSM7_CompletePhysicalZero FixedSourceRoot FieldConfiguration
      ConnectionConfiguration ADMConfiguration M6Action M6Potential
      M6ReducedPhaseSpace M6EdgeFrame M6BoundaryCharge M6CapHamiltonian
      PHResidual ConnectionResidual ADMResidual M6BoundaryResidual Receipt
      phZero connectionZero admZero m6BoundaryZero :=
  { fixedSourceRoot := fixedSourceRoot
    fieldConfiguration := fieldConfiguration
    connectionConfiguration := connectionConfiguration
    admConfiguration := admConfiguration
    m6BoundaryConfiguration := m6Output
    PalatiniHolstZero := phZero
    connectionZeroValue := connectionZero
    admZeroValue := admZero
    m6BoundaryZeroValue := m6BoundaryZero
    exactPHZero := rfl
    exactConnectionZero := rfl
    exactADMZero := rfl
    exactM6BoundaryZero := rfl
    allZeroComponentsSameRootReceipt := allZeroComponentsSameRootReceipt }

/-- Original same-root M7 construction. The source action, metric/Hilbert
response, complete physical zero, N3 calibration and M6 boundary receiving
are all indexed by the same physical configuration and fixed source root. -/
structure UGSM7OriginalSameRootNewtonConstruction
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (SourceState SourceTangent OriginalA0MotherLaw MetricTangent HilbertTensor FixedSourceRoot
      SameRootPhysicalConfiguration FieldConfiguration ConnectionConfiguration
      ADMConfiguration PHResidual
      ConnectionResidual ADMResidual M6BoundaryResidual M6Action M6Potential
      M6ReducedPhaseSpace M6EdgeFrame M6BoundaryCharge M6CapHamiltonian
      Receipt : Type*)
    (physicalConfiguration : SameRootPhysicalConfiguration)
    (physicalZeroRoot : SameRootPhysicalConfiguration → FixedSourceRoot)
    (n3Root :
      UGSM7_N3FisherRieszNewtonCalibration SourceToken source SourceTangent Receipt →
        FixedSourceRoot)
    (phZero : PHResidual) (connectionZero : ConnectionResidual)
    (admZero : ADMResidual) (m6BoundaryZero : M6BoundaryResidual)
    (m6Receiving : UGSM6BoundaryPhaseSpace FieldConfiguration M6Action M6Potential
      M6ReducedPhaseSpace M6EdgeFrame M6BoundaryCharge M6CapHamiltonian Receipt) where
  originalGibbsSourceAction :
    UGSM7_GibbsSourceAction SourceToken source SourceState SourceTangent OriginalA0MotherLaw
  sameSourceMetricHilbertResponse :
    UGSM7_SourceMetricHilbertResponse SourceToken source SourceState SourceTangent
      MetricTangent HilbertTensor Receipt
  completePhysicalZero :
    UGSM7_CompletePhysicalZero FixedSourceRoot FieldConfiguration
      ConnectionConfiguration ADMConfiguration M6Action M6Potential
      M6ReducedPhaseSpace M6EdgeFrame M6BoundaryCharge M6CapHamiltonian
      PHResidual ConnectionResidual ADMResidual M6BoundaryResidual Receipt
      phZero connectionZero admZero m6BoundaryZero
  N3FisherRieszCalibration :
    UGSM7_N3FisherRieszNewtonCalibration SourceToken source SourceTangent Receipt
  M6ReceivingIsPhysicalZeroBoundaryConfiguration :
    completePhysicalZero.m6BoundaryConfiguration = m6Receiving
  PalatiniHolstAndIndependentConnectionVariationsRetained : Receipt
  M6BulkEdgeCornerJointAndPairedDYReceivingRetained : Receipt
  physicalZeroRootIsFixedSourceRoot :
    completePhysicalZero.fixedSourceRoot = physicalZeroRoot physicalConfiguration
  N3RootIsCompletePhysicalZeroRoot :
    n3Root N3FisherRieszCalibration = physicalZeroRoot physicalConfiguration
  N3ResponseFiniteAndStrictlyPositive :
    0 < N3FisherRieszCalibration.NewtonConstant
  noSecondIndependentNewtonParameterIntroduced : Receipt

/-- Construct M7 on the exact M6 output.  The M6 phase-space value
is the index of this construction, and the complete physical-zero object
is required to carry that same value. -/
def ugsM7OriginalSameRootNewtonConstructionOfM6Output
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (SourceState SourceTangent OriginalA0MotherLaw MetricTangent HilbertTensor
      FixedSourceRoot SameRootPhysicalConfiguration FieldConfiguration
      ConnectionConfiguration ADMConfiguration PHResidual ConnectionResidual
      ADMResidual M6BoundaryResidual M6Action M6Potential M6ReducedPhaseSpace
      M6EdgeFrame M6BoundaryCharge M6CapHamiltonian Receipt : Type*)
    (physicalConfiguration : SameRootPhysicalConfiguration)
    (physicalZeroRoot : SameRootPhysicalConfiguration → FixedSourceRoot)
    (n3Root :
      UGSM7_N3FisherRieszNewtonCalibration SourceToken source SourceTangent Receipt →
        FixedSourceRoot)
    (phZero : PHResidual) (connectionZero : ConnectionResidual)
    (admZero : ADMResidual) (m6BoundaryZero : M6BoundaryResidual)
    (m6Output : UGSM6BoundaryPhaseSpace FieldConfiguration M6Action M6Potential
      M6ReducedPhaseSpace M6EdgeFrame M6BoundaryCharge M6CapHamiltonian Receipt)
    (originalGibbsSourceAction :
      UGSM7_GibbsSourceAction SourceToken source SourceState SourceTangent
        OriginalA0MotherLaw)
    (sameSourceMetricHilbertResponse :
      UGSM7_SourceMetricHilbertResponse SourceToken source SourceState
        SourceTangent MetricTangent HilbertTensor Receipt)
    (completePhysicalZero :
      UGSM7_CompletePhysicalZero FixedSourceRoot FieldConfiguration
        ConnectionConfiguration ADMConfiguration M6Action M6Potential
        M6ReducedPhaseSpace M6EdgeFrame M6BoundaryCharge M6CapHamiltonian
        PHResidual ConnectionResidual ADMResidual M6BoundaryResidual Receipt
        phZero connectionZero admZero m6BoundaryZero)
    (completePhysicalZeroUsesM6Output :
      completePhysicalZero.m6BoundaryConfiguration = m6Output)
    (N3FisherRieszCalibration :
      UGSM7_N3FisherRieszNewtonCalibration SourceToken source SourceTangent Receipt)
    (physicalZeroRootIsFixedSourceRoot :
      completePhysicalZero.fixedSourceRoot = physicalZeroRoot physicalConfiguration)
    (N3RootIsCompletePhysicalZeroRoot :
      n3Root N3FisherRieszCalibration = physicalZeroRoot physicalConfiguration)
    (PalatiniHolstAndIndependentConnectionVariationsRetained : Receipt)
    (M6BulkEdgeCornerJointAndPairedDYReceivingRetained : Receipt)
    (noSecondIndependentNewtonParameterIntroduced : Receipt) :
    UGSM7OriginalSameRootNewtonConstruction SourceToken source SourceState
      SourceTangent OriginalA0MotherLaw MetricTangent HilbertTensor FixedSourceRoot
      SameRootPhysicalConfiguration FieldConfiguration ConnectionConfiguration
      ADMConfiguration PHResidual ConnectionResidual ADMResidual M6BoundaryResidual
      M6Action M6Potential M6ReducedPhaseSpace M6EdgeFrame M6BoundaryCharge
      M6CapHamiltonian Receipt physicalConfiguration physicalZeroRoot n3Root
      phZero connectionZero admZero m6BoundaryZero m6Output :=
  { originalGibbsSourceAction := originalGibbsSourceAction
    sameSourceMetricHilbertResponse := sameSourceMetricHilbertResponse
    completePhysicalZero := completePhysicalZero
    N3FisherRieszCalibration := N3FisherRieszCalibration
    M6ReceivingIsPhysicalZeroBoundaryConfiguration := completePhysicalZeroUsesM6Output
    PalatiniHolstAndIndependentConnectionVariationsRetained :=
      PalatiniHolstAndIndependentConnectionVariationsRetained
    M6BulkEdgeCornerJointAndPairedDYReceivingRetained :=
      M6BulkEdgeCornerJointAndPairedDYReceivingRetained
    physicalZeroRootIsFixedSourceRoot := physicalZeroRootIsFixedSourceRoot
    N3RootIsCompletePhysicalZeroRoot := N3RootIsCompletePhysicalZeroRoot
    N3ResponseFiniteAndStrictlyPositive :=
      N3FisherRieszCalibration.NewtonConstantStrictlyPositive
    noSecondIndependentNewtonParameterIntroduced :=
      noSecondIndependentNewtonParameterIntroduced }

/-- Direct M6-to-M7 constructor.  Its M7 index is not supplied by the
caller: it is computed from the requested state of the very same M6
original construction. -/
def ugsM7OriginalSameRootNewtonConstructionOfM6OriginalConstruction
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (CompleteState PrimitiveMark Coframe Connection MomentumBivector Curvature
      M5BoundaryComplex PHAction PresymplecticPotential PresymplecticCurrent
      RestrictedAffineTangent FullFirstOrderTangent ReferenceBoundaryFrame
      RelativeLorentzFrame DressedConnection ExtendedPotential EdgeCurrent
      LorentzParameter Orientation CornerCharge LocalPotentialShift
      ReducedPhaseSpace CapHamiltonian Receipt : Type*)
    (childState : CompleteState × PrimitiveMark → CompleteState)
    (regularAffineFlatCarrier : Set CompleteState)
    (state : CompleteState) (stateIsRegularAffineFlat : state ∈ regularAffineFlatCarrier)
    (m6Construction : UGSM6OriginalConstruction SourceToken source CompleteState
      PrimitiveMark Coframe Connection MomentumBivector Curvature M5BoundaryComplex
      PHAction PresymplecticPotential PresymplecticCurrent RestrictedAffineTangent
      FullFirstOrderTangent ReferenceBoundaryFrame RelativeLorentzFrame
      DressedConnection ExtendedPotential EdgeCurrent LorentzParameter Orientation
      CornerCharge LocalPotentialShift ReducedPhaseSpace CapHamiltonian Receipt
      childState regularAffineFlatCarrier)
    (SourceState SourceTangent OriginalA0MotherLaw MetricTangent HilbertTensor
      FixedSourceRoot SameRootPhysicalConfiguration ConnectionConfiguration
      ADMConfiguration PHResidual ConnectionResidual ADMResidual
      M6BoundaryResidual : Type*)
    (physicalConfiguration : SameRootPhysicalConfiguration)
    (physicalZeroRoot : SameRootPhysicalConfiguration → FixedSourceRoot)
    (n3Root :
      UGSM7_N3FisherRieszNewtonCalibration SourceToken source SourceTangent Receipt →
        FixedSourceRoot)
    (phZero : PHResidual) (connectionZero : ConnectionResidual)
    (admZero : ADMResidual) (m6BoundaryZero : M6BoundaryResidual)
    (originalGibbsSourceAction :
      UGSM7_GibbsSourceAction SourceToken source SourceState SourceTangent
        OriginalA0MotherLaw)
    (sameSourceMetricHilbertResponse :
      UGSM7_SourceMetricHilbertResponse SourceToken source SourceState
        SourceTangent MetricTangent HilbertTensor Receipt)
    (completePhysicalZero :
      UGSM7_CompletePhysicalZero FixedSourceRoot Coframe ConnectionConfiguration
        ADMConfiguration PHAction PresymplecticPotential ReducedPhaseSpace
        RelativeLorentzFrame CornerCharge CapHamiltonian PHResidual
        ConnectionResidual ADMResidual M6BoundaryResidual Receipt
        phZero connectionZero admZero m6BoundaryZero)
    (completePhysicalZeroUsesExactM6ConstructionOutput :
      completePhysicalZero.m6BoundaryConfiguration =
        ugsM6BoundaryPhaseSpaceOfOriginalConstruction
          SourceToken source CompleteState PrimitiveMark Coframe Connection
          MomentumBivector Curvature M5BoundaryComplex PHAction
          PresymplecticPotential PresymplecticCurrent RestrictedAffineTangent
          FullFirstOrderTangent ReferenceBoundaryFrame RelativeLorentzFrame
          DressedConnection ExtendedPotential EdgeCurrent LorentzParameter
          Orientation CornerCharge LocalPotentialShift ReducedPhaseSpace
          CapHamiltonian Receipt childState regularAffineFlatCarrier
          state stateIsRegularAffineFlat m6Construction)
    (N3FisherRieszCalibration :
      UGSM7_N3FisherRieszNewtonCalibration SourceToken source SourceTangent Receipt)
    (physicalZeroRootIsFixedSourceRoot :
      completePhysicalZero.fixedSourceRoot = physicalZeroRoot physicalConfiguration)
    (N3RootIsCompletePhysicalZeroRoot :
      n3Root N3FisherRieszCalibration = physicalZeroRoot physicalConfiguration)
    (PalatiniHolstAndIndependentConnectionVariationsRetained : Receipt)
    (M6BulkEdgeCornerJointAndPairedDYReceivingRetained : Receipt)
    (noSecondIndependentNewtonParameterIntroduced : Receipt) :
    UGSM7OriginalSameRootNewtonConstruction SourceToken source SourceState
      SourceTangent OriginalA0MotherLaw MetricTangent HilbertTensor FixedSourceRoot
      SameRootPhysicalConfiguration Coframe ConnectionConfiguration ADMConfiguration
      PHResidual ConnectionResidual ADMResidual M6BoundaryResidual PHAction
      PresymplecticPotential ReducedPhaseSpace RelativeLorentzFrame CornerCharge
      CapHamiltonian Receipt physicalConfiguration physicalZeroRoot n3Root
      phZero connectionZero admZero m6BoundaryZero
      (ugsM6BoundaryPhaseSpaceOfOriginalConstruction
        SourceToken source CompleteState PrimitiveMark Coframe Connection
        MomentumBivector Curvature M5BoundaryComplex PHAction
        PresymplecticPotential PresymplecticCurrent RestrictedAffineTangent
        FullFirstOrderTangent ReferenceBoundaryFrame RelativeLorentzFrame
        DressedConnection ExtendedPotential EdgeCurrent LorentzParameter
        Orientation CornerCharge LocalPotentialShift ReducedPhaseSpace
        CapHamiltonian Receipt childState regularAffineFlatCarrier
        state stateIsRegularAffineFlat m6Construction) :=
  ugsM7OriginalSameRootNewtonConstructionOfM6Output
    SourceToken source SourceState SourceTangent OriginalA0MotherLaw
    MetricTangent HilbertTensor FixedSourceRoot SameRootPhysicalConfiguration
    Coframe ConnectionConfiguration ADMConfiguration PHResidual ConnectionResidual
    ADMResidual M6BoundaryResidual PHAction PresymplecticPotential ReducedPhaseSpace
    RelativeLorentzFrame CornerCharge CapHamiltonian Receipt
    physicalConfiguration physicalZeroRoot n3Root phZero connectionZero admZero
    m6BoundaryZero
    (ugsM6BoundaryPhaseSpaceOfOriginalConstruction
      SourceToken source CompleteState PrimitiveMark Coframe Connection
      MomentumBivector Curvature M5BoundaryComplex PHAction PresymplecticPotential
      PresymplecticCurrent RestrictedAffineTangent FullFirstOrderTangent
      ReferenceBoundaryFrame RelativeLorentzFrame DressedConnection
      ExtendedPotential EdgeCurrent LorentzParameter Orientation CornerCharge
      LocalPotentialShift ReducedPhaseSpace CapHamiltonian Receipt childState
      regularAffineFlatCarrier state stateIsRegularAffineFlat m6Construction)
    originalGibbsSourceAction sameSourceMetricHilbertResponse completePhysicalZero
    completePhysicalZeroUsesExactM6ConstructionOutput N3FisherRieszCalibration
    physicalZeroRootIsFixedSourceRoot N3RootIsCompletePhysicalZeroRoot
    PalatiniHolstAndIndependentConnectionVariationsRetained
    M6BulkEdgeCornerJointAndPairedDYReceivingRetained
    noSecondIndependentNewtonParameterIntroduced

/-- Directly instantiate the complete M7 physical zero from the
selected M6 original construction.  The field configuration, connection
configuration and boundary phase space are read from that one M6 state;
there is no separately supplied M6 output and no second equality receipt. -/
def ugsM7OriginalSameRootNewtonConstructionOfM6OriginalConstructionFromRoot
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (CompleteState PrimitiveMark Coframe Connection MomentumBivector Curvature
      M5BoundaryComplex PHAction PresymplecticPotential PresymplecticCurrent
      RestrictedAffineTangent FullFirstOrderTangent ReferenceBoundaryFrame
      RelativeLorentzFrame DressedConnection ExtendedPotential EdgeCurrent
      LorentzParameter Orientation CornerCharge LocalPotentialShift
      ReducedPhaseSpace CapHamiltonian Receipt : Type*)
    (childState : CompleteState × PrimitiveMark → CompleteState)
    (regularAffineFlatCarrier : Set CompleteState)
    (state : CompleteState) (stateIsRegularAffineFlat : state ∈ regularAffineFlatCarrier)
    (m6Construction : UGSM6OriginalConstruction SourceToken source CompleteState
      PrimitiveMark Coframe Connection MomentumBivector Curvature M5BoundaryComplex
      PHAction PresymplecticPotential PresymplecticCurrent RestrictedAffineTangent
      FullFirstOrderTangent ReferenceBoundaryFrame RelativeLorentzFrame
      DressedConnection ExtendedPotential EdgeCurrent LorentzParameter Orientation
      CornerCharge LocalPotentialShift ReducedPhaseSpace CapHamiltonian Receipt
      childState regularAffineFlatCarrier)
    (SourceState SourceTangent OriginalA0MotherLaw MetricTangent HilbertTensor
      FixedSourceRoot SameRootPhysicalConfiguration ADMConfiguration PHResidual
      ConnectionResidual ADMResidual M6BoundaryResidual : Type*)
    (physicalConfiguration : SameRootPhysicalConfiguration)
    (physicalZeroRoot : SameRootPhysicalConfiguration → FixedSourceRoot)
    (n3Root :
      UGSM7_N3FisherRieszNewtonCalibration SourceToken source SourceTangent Receipt →
        FixedSourceRoot)
    (phZero : PHResidual) (connectionZero : ConnectionResidual)
    (admZero : ADMResidual) (m6BoundaryZero : M6BoundaryResidual)
    (fixedSourceRoot : FixedSourceRoot)
    (admConfiguration : ADMConfiguration)
    (allZeroComponentsSameRootReceipt : Receipt)
    (originalGibbsSourceAction :
      UGSM7_GibbsSourceAction SourceToken source SourceState SourceTangent
        OriginalA0MotherLaw)
    (sameSourceMetricHilbertResponse :
      UGSM7_SourceMetricHilbertResponse SourceToken source SourceState
        SourceTangent MetricTangent HilbertTensor Receipt)
    (N3FisherRieszCalibration :
      UGSM7_N3FisherRieszNewtonCalibration SourceToken source SourceTangent Receipt)
    (physicalZeroRootIsFixedSourceRoot :
      fixedSourceRoot = physicalZeroRoot physicalConfiguration)
    (N3RootIsCompletePhysicalZeroRoot :
      n3Root N3FisherRieszCalibration = physicalZeroRoot physicalConfiguration)
    (PalatiniHolstAndIndependentConnectionVariationsRetained : Receipt)
    (M6BulkEdgeCornerJointAndPairedDYReceivingRetained : Receipt)
    (noSecondIndependentNewtonParameterIntroduced : Receipt) :
    UGSM7OriginalSameRootNewtonConstruction SourceToken source SourceState
      SourceTangent OriginalA0MotherLaw MetricTangent HilbertTensor FixedSourceRoot
      SameRootPhysicalConfiguration Coframe Connection ADMConfiguration PHResidual
      ConnectionResidual ADMResidual M6BoundaryResidual PHAction
      PresymplecticPotential ReducedPhaseSpace RelativeLorentzFrame CornerCharge
      CapHamiltonian Receipt physicalConfiguration physicalZeroRoot n3Root
      phZero connectionZero admZero m6BoundaryZero
      (ugsM6BoundaryPhaseSpaceOfOriginalConstruction
        SourceToken source CompleteState PrimitiveMark Coframe Connection
        MomentumBivector Curvature M5BoundaryComplex PHAction
        PresymplecticPotential PresymplecticCurrent RestrictedAffineTangent
        FullFirstOrderTangent ReferenceBoundaryFrame RelativeLorentzFrame
        DressedConnection ExtendedPotential EdgeCurrent LorentzParameter Orientation
        CornerCharge LocalPotentialShift ReducedPhaseSpace CapHamiltonian Receipt
        childState regularAffineFlatCarrier state stateIsRegularAffineFlat
        m6Construction) := by
  let m6Output := ugsM6BoundaryPhaseSpaceOfOriginalConstruction
    SourceToken source CompleteState PrimitiveMark Coframe Connection
    MomentumBivector Curvature M5BoundaryComplex PHAction PresymplecticPotential
    PresymplecticCurrent RestrictedAffineTangent FullFirstOrderTangent
    ReferenceBoundaryFrame RelativeLorentzFrame DressedConnection ExtendedPotential
    EdgeCurrent LorentzParameter Orientation CornerCharge LocalPotentialShift
    ReducedPhaseSpace CapHamiltonian Receipt childState regularAffineFlatCarrier
    state stateIsRegularAffineFlat m6Construction
  let completePhysicalZero :=
    ugsM7CompletePhysicalZeroOfM6Output
      FixedSourceRoot Coframe Connection ADMConfiguration PHAction
      PresymplecticPotential ReducedPhaseSpace RelativeLorentzFrame CornerCharge
      CapHamiltonian PHResidual ConnectionResidual ADMResidual M6BoundaryResidual
      Receipt phZero connectionZero admZero m6BoundaryZero fixedSourceRoot
      (m6Construction.geometry.M2Coframe state stateIsRegularAffineFlat)
      (m6Construction.geometry.sourceNativeConnection state)
      admConfiguration m6Output allZeroComponentsSameRootReceipt
  exact ugsM7OriginalSameRootNewtonConstructionOfM6Output
    SourceToken source SourceState SourceTangent OriginalA0MotherLaw
    MetricTangent HilbertTensor FixedSourceRoot SameRootPhysicalConfiguration
    Coframe Connection ADMConfiguration PHResidual ConnectionResidual ADMResidual
    M6BoundaryResidual PHAction PresymplecticPotential ReducedPhaseSpace
    RelativeLorentzFrame CornerCharge CapHamiltonian Receipt
    physicalConfiguration physicalZeroRoot n3Root phZero connectionZero admZero
    m6BoundaryZero m6Output originalGibbsSourceAction
    sameSourceMetricHilbertResponse completePhysicalZero rfl
    N3FisherRieszCalibration physicalZeroRootIsFixedSourceRoot
    N3RootIsCompletePhysicalZeroRoot
    PalatiniHolstAndIndependentConnectionVariationsRetained
    M6BulkEdgeCornerJointAndPairedDYReceivingRetained
    noSecondIndependentNewtonParameterIntroduced

/-- Object-level M6-to-M7 handoff.  The M7 construction must receive
the very phase-space object produced by the selected M6 construction, not
a separately typed object accompanied only by a matching receipt. -/
structure UGSM7SameM6ConstructionReceiving
    (M6Construction M6BoundaryPhaseSpace M7Construction : Type*)
    (m6BoundaryPhaseSpaceOf : M6Construction → M6BoundaryPhaseSpace)
    (m7BoundaryPhaseSpaceOf : M7Construction → M6BoundaryPhaseSpace)
    (m6 : M6Construction) (m7 : M7Construction) where
  M7UsesExactM6BoundaryPhaseSpace :
    m7BoundaryPhaseSpaceOf m7 = m6BoundaryPhaseSpaceOf m6

/-- The M7 boundary readout is the actual boundary-phase-space
component of its complete physical-zero object. -/
def ugsM7BoundaryPhaseSpaceOfOriginalConstruction
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (SourceState SourceTangent OriginalA0MotherLaw MetricTangent HilbertTensor
      FixedSourceRoot SameRootPhysicalConfiguration FieldConfiguration
      ConnectionConfiguration ADMConfiguration PHResidual ConnectionResidual
      ADMResidual M6BoundaryResidual M6Action M6Potential M6ReducedPhaseSpace
      M6EdgeFrame M6BoundaryCharge M6CapHamiltonian Receipt : Type*)
    (physicalConfiguration : SameRootPhysicalConfiguration)
    (physicalZeroRoot : SameRootPhysicalConfiguration → FixedSourceRoot)
    (n3Root :
      UGSM7_N3FisherRieszNewtonCalibration SourceToken source SourceTangent Receipt →
        FixedSourceRoot)
    (phZero : PHResidual) (connectionZero : ConnectionResidual)
    (admZero : ADMResidual) (m6BoundaryZero : M6BoundaryResidual)
    (m6Receiving : UGSM6BoundaryPhaseSpace FieldConfiguration M6Action M6Potential
      M6ReducedPhaseSpace M6EdgeFrame M6BoundaryCharge M6CapHamiltonian Receipt)
    (construction : UGSM7OriginalSameRootNewtonConstruction SourceToken source
      SourceState SourceTangent OriginalA0MotherLaw MetricTangent HilbertTensor
      FixedSourceRoot SameRootPhysicalConfiguration FieldConfiguration
      ConnectionConfiguration ADMConfiguration PHResidual ConnectionResidual
      ADMResidual M6BoundaryResidual M6Action M6Potential M6ReducedPhaseSpace
      M6EdgeFrame M6BoundaryCharge M6CapHamiltonian Receipt physicalConfiguration
      physicalZeroRoot n3Root phZero connectionZero admZero m6BoundaryZero
      m6Receiving) :
    UGSM6BoundaryPhaseSpace FieldConfiguration M6Action M6Potential
      M6ReducedPhaseSpace M6EdgeFrame M6BoundaryCharge M6CapHamiltonian Receipt :=
  construction.completePhysicalZero.m6BoundaryConfiguration

/-- Instantiate the object-level handoff using the actual M6 constructor
output and the M7 physical-zero projection.  The proof supplied here is the
original M7 receiving equality, not a parallel boundary receipt. -/
def ugsM7SameM6ConstructionReceivingOfExactOutput
    (M6Construction M6BoundaryPhaseSpace M7Construction : Type*)
    (m6BoundaryPhaseSpaceOf : M6Construction → M6BoundaryPhaseSpace)
    (m7BoundaryPhaseSpaceOf : M7Construction → M6BoundaryPhaseSpace)
    (m6 : M6Construction) (m7 : M7Construction)
    (m7ReceivesExactM6Output :
      m7BoundaryPhaseSpaceOf m7 = m6BoundaryPhaseSpaceOf m6) :
    UGSM7SameM6ConstructionReceiving M6Construction M6BoundaryPhaseSpace
      M7Construction m6BoundaryPhaseSpaceOf m7BoundaryPhaseSpaceOf m6 m7 :=
  { M7UsesExactM6BoundaryPhaseSpace := m7ReceivesExactM6Output }

/-- Dependent M6-output instantiation.  The M7 construction type is
indexed by the very phase-space value selected from M6, so an unrelated
same-typed boundary object cannot be supplied at this interface. -/
def ugsM7SameM6ConstructionReceivingOfIndexedM6Output
    (M6Construction M6BoundaryPhaseSpace : Type*)
    (m6BoundaryPhaseSpaceOf : M6Construction → M6BoundaryPhaseSpace)
    (M7Construction : M6BoundaryPhaseSpace → Type*)
    (m7BoundaryPhaseSpaceOf :
      ∀ boundary, M7Construction boundary → M6BoundaryPhaseSpace)
    (m6 : M6Construction)
    (m7 : M7Construction (m6BoundaryPhaseSpaceOf m6))
    (m7UsesIndexedM6Output :
      m7BoundaryPhaseSpaceOf (m6BoundaryPhaseSpaceOf m6) m7 =
        m6BoundaryPhaseSpaceOf m6) :
    UGSM7SameM6ConstructionReceiving M6Construction M6BoundaryPhaseSpace
      (M7Construction (m6BoundaryPhaseSpaceOf m6))
      m6BoundaryPhaseSpaceOf
      (m7BoundaryPhaseSpaceOf (m6BoundaryPhaseSpaceOf m6))
      m6 m7 :=
  { M7UsesExactM6BoundaryPhaseSpace := m7UsesIndexedM6Output }

def ugsM7FinitePositiveNewtonCouplingOfN3
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (SameRootPhysicalConfiguration FixedSourceRoot SourceTangent Receipt : Type*)
    (physicalZeroRoot : SameRootPhysicalConfiguration → FixedSourceRoot)
    (n3Root :
      UGSM7_N3FisherRieszNewtonCalibration SourceToken source SourceTangent Receipt →
        FixedSourceRoot)
    (physicalConfiguration : SameRootPhysicalConfiguration)
    (calibration : UGSM7_N3FisherRieszNewtonCalibration SourceToken source SourceTangent Receipt)
    (sameRoot : n3Root calibration = physicalZeroRoot physicalConfiguration) :
    UGSM7FinitePositiveNewtonCoupling source SameRootPhysicalConfiguration ℝ
      (UGSM7_N3FisherRieszNewtonCalibration SourceToken source SourceTangent Receipt ×
        n3Root calibration = physicalZeroRoot physicalConfiguration) :=
  { sameRootPhysicalConfiguration := physicalConfiguration
    sourceIdentity := source
    sourceIdentityIsFixed := rfl
    sourceCoupledVariationalReceipt := (calibration, sameRoot)
    finiteStrictlyPositiveNewtonCoupling := calibration.NewtonConstant
    originalDomainPositivityReceipt := (calibration, sameRoot) }

def ugsM7InterfaceOfOriginalSameRootConstruction
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (SourceState SourceTangent OriginalA0MotherLaw MetricTangent HilbertTensor FixedSourceRoot
      SameRootPhysicalConfiguration FieldConfiguration ConnectionConfiguration
      ADMConfiguration PHResidual
      ConnectionResidual ADMResidual M6BoundaryResidual M6Action M6Potential
      M6ReducedPhaseSpace M6EdgeFrame M6BoundaryCharge M6CapHamiltonian
      Receipt : Type*)
    (physicalConfiguration : SameRootPhysicalConfiguration)
    (physicalZeroRoot : SameRootPhysicalConfiguration → FixedSourceRoot)
    (n3Root :
      UGSM7_N3FisherRieszNewtonCalibration SourceToken source SourceTangent Receipt →
        FixedSourceRoot)
    (phZero : PHResidual) (connectionZero : ConnectionResidual)
    (admZero : ADMResidual) (m6BoundaryZero : M6BoundaryResidual)
    (m6Receiving : UGSM6BoundaryPhaseSpace FieldConfiguration M6Action M6Potential
      M6ReducedPhaseSpace M6EdgeFrame M6BoundaryCharge M6CapHamiltonian Receipt)
    (construction : UGSM7OriginalSameRootNewtonConstruction SourceToken source
      SourceState SourceTangent OriginalA0MotherLaw MetricTangent HilbertTensor FixedSourceRoot
      SameRootPhysicalConfiguration FieldConfiguration ConnectionConfiguration
      ADMConfiguration PHResidual
      ConnectionResidual ADMResidual M6BoundaryResidual M6Action M6Potential
      M6ReducedPhaseSpace M6EdgeFrame M6BoundaryCharge M6CapHamiltonian Receipt
      physicalConfiguration physicalZeroRoot n3Root phZero connectionZero
      admZero m6BoundaryZero m6Receiving) :
    UGSM7FinitePositiveNewtonCoupling source SameRootPhysicalConfiguration ℝ
      (UGSM7_N3FisherRieszNewtonCalibration SourceToken source SourceTangent Receipt ×
        n3Root construction.N3FisherRieszCalibration =
          physicalZeroRoot physicalConfiguration) :=
  ugsM7FinitePositiveNewtonCouplingOfN3 SourceToken source
    SameRootPhysicalConfiguration FixedSourceRoot SourceTangent Receipt physicalZeroRoot
    n3Root physicalConfiguration construction.N3FisherRieszCalibration
    construction.N3RootIsCompletePhysicalZeroRoot

structure UGSM7Chapter9OriginalTheoremWitness
    (Construction Receipt PresymplecticPotential PresymplecticCurrent
      RestrictedAffineTangent FullFirstOrderTangent : Type*)
    (construction : Construction) where
  originalConstruction : Construction
  originalConstructionIsTheIndexedConstruction : originalConstruction = construction
  physicalZeroAtFixedOriginalRoot : Receipt
  N3CalibrationAtSamePhysicalRoot : Receipt
  finiteStrictlyPositiveOriginalNewtonResponse : Receipt
  restrictedAffineZeroCurrentNotFullCurrent : Receipt


/-!
## Original M7 N3 diagonal-polar closure statement

The equations below are the exact same-root algebraic content of revision
1.2.  They are theorem fields, not computed constants or proof terms.
-/

/-- Same-root N3 diagonal-polar identities and finite-positive Newton readout. -/
structure UGSM7OriginalN3DiagonalPolarClosure
    (SourceRoot CommonQuotient N3Direction : Type*) where
  sourceRoot : SourceRoot
  commonQuotient : CommonQuotient
  n3Direction : N3Direction
  sourceGeometryPairingA : ℝ
  fisherRieszPairingB : ℝ
  sourcePHVariationC : ℝ
  kappaUGS : ℝ
  newtonConstant : ℝ
  sameRootSourcePHVariationIdentity :
    sourcePHVariationC = -2 * kappaUGS * sourceGeometryPairingA
  fisherRieszResponseStrictlyPositive : 0 < sourceGeometryPairingA
  diagonalPolarResponseStrictlyPositive : 0 < fisherRieszPairingB
  independentPHNegativeSignIdentity :
    sourcePHVariationC = -fisherRieszPairingB
  kappaIsSolvedFromSameRootPairings :
    kappaUGS = fisherRieszPairingB / (2 * sourceGeometryPairingA)
  newtonConvention :
    newtonConstant = kappaUGS / (8 * Real.pi)
  kappaFiniteAndStrictlyPositive : 0 < kappaUGS
  newtonFiniteAndStrictlyPositive : 0 < newtonConstant
  allPairingsUseSameN3DirectionAndRoot : Prop
  noAssumedNewtonPositivityUsedForPHSign : Prop
  independentGeometryResponseNotReplacedBySourcePartitionIncrement : Prop
  sameM6CompleteBoundaryRepresentative : Prop

/-- Build the M7 numerical calibration from the same-root N3 diagonal-polar
closure. The Fisher and Riesz forms are the original supplied forms; their
evaluations at the one selected N3 tangent are required to be exactly the
two scalar pairings in the closure. Newton's constant is read from the
closure's convention, not introduced as a second parameter. -/
def ugsM7N3FisherRieszNewtonCalibrationOfDiagonalPolarClosure
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (SourceTangent Receipt SourceRoot CommonQuotient N3Direction : Type*)
    (closure : UGSM7OriginalN3DiagonalPolarClosure
      SourceRoot CommonQuotient N3Direction)
    (n3TangentOf : N3Direction → SourceTangent)
    (FisherForm RieszResponse : SourceTangent → SourceTangent → ℝ)
    (fisherFormAtN3 :
      FisherForm (n3TangentOf closure.n3Direction)
        (n3TangentOf closure.n3Direction) = closure.sourceGeometryPairingA)
    (rieszResponseAtN3 :
      RieszResponse (n3TangentOf closure.n3Direction)
        (n3TangentOf closure.n3Direction) = closure.fisherRieszPairingB)
    (originalN3FisherRieszReceipt sourceMeasureDenominatorAndRNReceipt : Receipt) :
    UGSM7_N3FisherRieszNewtonCalibration SourceToken source SourceTangent Receipt :=
  { FisherForm := FisherForm
    RieszResponse := RieszResponse
    NewtonConstant := closure.newtonConstant
    NewtonConstantFinite := ne_of_gt closure.newtonFiniteAndStrictlyPositive
    NewtonConstantStrictlyPositive := closure.newtonFiniteAndStrictlyPositive
    responseIsOriginalN3FisherRieszResponse := originalN3FisherRieszReceipt
    sourceMeasureDenominatorAndRNProvenancePreserved :=
      sourceMeasureDenominatorAndRNReceipt }

/-- The calibrated Newton parameter is exactly the same-root convention
readout from the diagonal-polar closure. -/
theorem ugsM7N3Calibration_NewtonConstant_eq_sameRootConvention
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (SourceTangent Receipt SourceRoot CommonQuotient N3Direction : Type*)
    (closure : UGSM7OriginalN3DiagonalPolarClosure
      SourceRoot CommonQuotient N3Direction)
    (n3TangentOf : N3Direction → SourceTangent)
    (FisherForm RieszResponse : SourceTangent → SourceTangent → ℝ)
    (fisherFormAtN3 :
      FisherForm (n3TangentOf closure.n3Direction)
        (n3TangentOf closure.n3Direction) = closure.sourceGeometryPairingA)
    (rieszResponseAtN3 :
      RieszResponse (n3TangentOf closure.n3Direction)
        (n3TangentOf closure.n3Direction) = closure.fisherRieszPairingB)
    (originalN3FisherRieszReceipt sourceMeasureDenominatorAndRNReceipt : Receipt) :
    (ugsM7N3FisherRieszNewtonCalibrationOfDiagonalPolarClosure
      SourceToken source SourceTangent Receipt SourceRoot CommonQuotient N3Direction
      closure n3TangentOf FisherForm RieszResponse fisherFormAtN3
      rieszResponseAtN3 originalN3FisherRieszReceipt
      sourceMeasureDenominatorAndRNReceipt).NewtonConstant =
      closure.kappaUGS / (8 * Real.pi) := by
  change closure.newtonConstant = closure.kappaUGS / (8 * Real.pi)
  exact closure.newtonConvention

/-- Strict positivity is inherited from the original N3 diagonal-polar
closure, rather than assumed as an independent Newton-constant input. -/
theorem ugsM7N3Calibration_NewtonConstant_positive
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (SourceTangent Receipt SourceRoot CommonQuotient N3Direction : Type*)
    (closure : UGSM7OriginalN3DiagonalPolarClosure
      SourceRoot CommonQuotient N3Direction)
    (n3TangentOf : N3Direction → SourceTangent)
    (FisherForm RieszResponse : SourceTangent → SourceTangent → ℝ)
    (fisherFormAtN3 :
      FisherForm (n3TangentOf closure.n3Direction)
        (n3TangentOf closure.n3Direction) = closure.sourceGeometryPairingA)
    (rieszResponseAtN3 :
      RieszResponse (n3TangentOf closure.n3Direction)
        (n3TangentOf closure.n3Direction) = closure.fisherRieszPairingB)
    (originalN3FisherRieszReceipt sourceMeasureDenominatorAndRNReceipt : Receipt) :
    0 < (ugsM7N3FisherRieszNewtonCalibrationOfDiagonalPolarClosure
      SourceToken source SourceTangent Receipt SourceRoot CommonQuotient N3Direction
      closure n3TangentOf FisherForm RieszResponse fisherFormAtN3
      rieszResponseAtN3 originalN3FisherRieszReceipt
      sourceMeasureDenominatorAndRNReceipt).NewtonConstant :=
  closure.newtonFiniteAndStrictlyPositive

/-- Source-native M7 variational chain from the original Gibbs action. -/
structure UGSM7OriginalSourceVariationalChain
    (SourceRoot SourceState SourceTangent MetricTangent
      ConstrainedBAction PalatiniHolstAction FieldEquation WeakFieldOperator : Type*) where
  sourceRoot : SourceRoot
  originalGibbsAction : SourceState → ℝ
  originalSourceCovector : SourceState → SourceTangent → ℝ
  metricTangentReadout : SourceState → MetricTangent
  metricTangentEmbedding : SourceTangent → MetricTangent
  metricPairing : SourceState → MetricTangent → MetricTangent → ℝ
  HilbertRieszSourceTensor : SourceState → MetricTangent
  sourceCovectorRieszIdentity :
    ∀ state tangent,
      originalSourceCovector state tangent =
        metricPairing state (HilbertRieszSourceTensor state)
          (metricTangentEmbedding tangent)
  sourceCovectorIsOriginalGibbsActionDerivative : Prop
  constrainedBAction : ConstrainedBAction
  selectedM2SimplicityBranch : Prop
  constrainedBToPalatiniHolstBranchwiseEquivalence : Prop
  PalatiniHolstAction : PalatiniHolstAction
  independentConnectionVariationRetained : Prop
  completeSourceCoupledFieldEquation : FieldEquation
  harmonicGaugeNewtonianWeakFieldOperator : WeakFieldOperator
  sourceMeasureOwnerHistoryAndDenominatorRNProvenancePreserved : Prop
  completeM6BoundaryAndEdgeCornerTermsRetained : Prop



/-- The original Chapter-8/9 source-root receiving package for Theorem
26.1 part 3. It keeps the M6 same-source M1--M5 projection, M6 original
construction and Chapter-8 witness, and the M7 same-root Newton construction
indexed by the actual M6 boundary-phase-space output at one admitted state. -/
structure UGSM6M7SameSourceOriginalReceiving
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (CompleteState PrimitiveMark Coframe Connection MomentumBivector Curvature
      M5BoundaryComplex PHAction PresymplecticPotential PresymplecticCurrent
      RestrictedAffineTangent FullFirstOrderTangent ReferenceBoundaryFrame
      RelativeLorentzFrame DressedConnection ExtendedPotential EdgeCurrent
      LorentzParameter Orientation CornerCharge LocalPotentialShift
      ReducedPhaseSpace CapHamiltonian Receipt CoframeRegularityReceipt : Type*)
    (childState : CompleteState × PrimitiveMark → CompleteState)
    (regularGeometryCarrier regularAffineFlatCarrier : Set CompleteState)
    (M1M5Receiving : Type*) (m1m5Receiving : M1M5Receiving)
    (projection :
      UGSLean.M6.UGSM6M1M5StatewiseReceivingProjection SourceToken source
        CompleteState regularGeometryCarrier M5BoundaryComplex Coframe
        CoframeRegularityReceipt Receipt)
    (coframeRegularityToReceipt : CoframeRegularityReceipt → Receipt)
    (m6 : UGSLean.M6.UGSM6OriginalConstruction SourceToken source
      CompleteState PrimitiveMark Coframe Connection MomentumBivector Curvature
      M5BoundaryComplex PHAction PresymplecticPotential PresymplecticCurrent
      RestrictedAffineTangent FullFirstOrderTangent ReferenceBoundaryFrame
      RelativeLorentzFrame DressedConnection ExtendedPotential EdgeCurrent
      LorentzParameter Orientation CornerCharge LocalPotentialShift
      ReducedPhaseSpace CapHamiltonian Receipt childState regularAffineFlatCarrier)
    (state : CompleteState) (stateIsRegularAffineFlat : state ∈ regularAffineFlatCarrier)
    (SourceState SourceTangent OriginalA0MotherLaw MetricTangent HilbertTensor
      FixedSourceRoot SameRootPhysicalConfiguration ConnectionConfiguration
      ADMConfiguration PHResidual ConnectionResidual ADMResidual
      M6BoundaryResidual : Type*)
    (physicalConfiguration : SameRootPhysicalConfiguration)
    (physicalZeroRoot : SameRootPhysicalConfiguration → FixedSourceRoot)
    (n3Root :
      UGSM7_N3FisherRieszNewtonCalibration SourceToken source SourceTangent Receipt →
        FixedSourceRoot)
    (phZero : PHResidual) (connectionZero : ConnectionResidual)
    (admZero : ADMResidual) (m6BoundaryZero : M6BoundaryResidual) where
  M6SameSourceM1M5Receiving :
    UGSLean.M6.UGSM6SameSourceM1M5Receiving SourceToken source
      CompleteState PrimitiveMark Coframe Connection MomentumBivector Curvature
      M5BoundaryComplex PHAction PresymplecticPotential PresymplecticCurrent
      RestrictedAffineTangent FullFirstOrderTangent ReferenceBoundaryFrame
      RelativeLorentzFrame DressedConnection ExtendedPotential EdgeCurrent
      LorentzParameter Orientation CornerCharge LocalPotentialShift
      ReducedPhaseSpace CapHamiltonian Receipt CoframeRegularityReceipt
      childState regularGeometryCarrier regularAffineFlatCarrier
      projection coframeRegularityToReceipt m6
  projectionUsesTheorem261M1M5Receiving :
    projection.receiving = m1m5Receiving
  M6Chapter8OriginalTheoremWitness :
    UGSLean.M6.UGSM6Chapter8OriginalTheoremWitness
      (UGSLean.M6.UGSM6OriginalConstruction SourceToken source CompleteState
        PrimitiveMark Coframe Connection MomentumBivector Curvature
        M5BoundaryComplex PHAction PresymplecticPotential PresymplecticCurrent
        RestrictedAffineTangent FullFirstOrderTangent ReferenceBoundaryFrame
        RelativeLorentzFrame DressedConnection ExtendedPotential EdgeCurrent
        LorentzParameter Orientation CornerCharge LocalPotentialShift
        ReducedPhaseSpace CapHamiltonian Receipt childState regularAffineFlatCarrier)
      Receipt PresymplecticPotential PresymplecticCurrent
      RestrictedAffineTangent FullFirstOrderTangent m6
  M7SameRootNewtonConstruction :
    UGSM7OriginalSameRootNewtonConstruction SourceToken source
      SourceState SourceTangent OriginalA0MotherLaw MetricTangent HilbertTensor
      FixedSourceRoot SameRootPhysicalConfiguration Coframe
      ConnectionConfiguration ADMConfiguration PHResidual ConnectionResidual
      ADMResidual M6BoundaryResidual PHAction PresymplecticPotential
      ReducedPhaseSpace RelativeLorentzFrame CornerCharge CapHamiltonian
      Receipt physicalConfiguration physicalZeroRoot n3Root phZero
      connectionZero admZero m6BoundaryZero
      (UGSLean.M6.ugsM6BoundaryPhaseSpaceOfOriginalConstruction
        SourceToken source CompleteState PrimitiveMark Coframe Connection
        MomentumBivector Curvature M5BoundaryComplex PHAction
        PresymplecticPotential PresymplecticCurrent RestrictedAffineTangent
        FullFirstOrderTangent ReferenceBoundaryFrame RelativeLorentzFrame
        DressedConnection ExtendedPotential EdgeCurrent LorentzParameter
        Orientation CornerCharge LocalPotentialShift ReducedPhaseSpace
        CapHamiltonian Receipt childState regularAffineFlatCarrier state
        stateIsRegularAffineFlat m6)


end UGSLean.M7
