import UGSLean.PhotonPolarization
import Mathlib

/-!
# Paper III — same-carrier M6/Maxwell receiving
Formalization of the explicit hypothesis (H_M6) in Appendix H.3.
This is deliberately a hypothesis structure on the complete admitted carrier:
the M6 phase-space closure alone does not construct this source-to-M6
receiving.  The registered R_star scoped receiving remains a separate
scoped instance and is not promoted to a complete-carrier theorem here.
-/ 

namespace UGSLean.PhotonReceiving

open UGSLean.PhotonMomentum UGSLean.PhotonPolarization

universe uRaw uDir uSrc uPH uLine uRed uScr uMom uOwner uParent
  uHist uKernel uDen uRN uResidual uLorentz

/-- The C² universal source-coupled family Q_star with its three original
projections: source r, PH field z, and phase-line b. -/
structure UGSPhotonC2UniversalSourceFamily
    (SourceDirection SourceCoordinate PHField PhaseLine : Type*)
    [NormedAddCommGroup SourceDirection] [NormedSpace ℝ SourceDirection]
    [NormedAddCommGroup SourceCoordinate] [NormedSpace ℝ SourceCoordinate]
    [NormedAddCommGroup PHField] [NormedSpace ℝ PHField]
    [NormedAddCommGroup PhaseLine] [NormedSpace ℝ PhaseLine] where
  Qstar : SourceDirection → SourceCoordinate × PHField × PhaseLine
  QstarIsC2 : ContDiff ℝ 2 Qstar

def sourceProjection
    {SourceDirection SourceCoordinate PHField PhaseLine : Type*}
    [NormedAddCommGroup SourceDirection] [NormedSpace ℝ SourceDirection]
    [NormedAddCommGroup SourceCoordinate] [NormedSpace ℝ SourceCoordinate]
    [NormedAddCommGroup PHField] [NormedSpace ℝ PHField]
    [NormedAddCommGroup PhaseLine] [NormedSpace ℝ PhaseLine]
    (Q : UGSPhotonC2UniversalSourceFamily SourceDirection SourceCoordinate
      PHField PhaseLine) : SourceDirection → SourceCoordinate :=
  fun c => (Q.Qstar c).1

def phFieldProjection
    {SourceDirection SourceCoordinate PHField PhaseLine : Type*}
    [NormedAddCommGroup SourceDirection] [NormedSpace ℝ SourceDirection]
    [NormedAddCommGroup SourceCoordinate] [NormedSpace ℝ SourceCoordinate]
    [NormedAddCommGroup PHField] [NormedSpace ℝ PHField]
    [NormedAddCommGroup PhaseLine] [NormedSpace ℝ PhaseLine]
    (Q : UGSPhotonC2UniversalSourceFamily SourceDirection SourceCoordinate
      PHField PhaseLine) : SourceDirection → PHField :=
  fun c => (Q.Qstar c).2.1

def phaseLineProjection
    {SourceDirection SourceCoordinate PHField PhaseLine : Type*}
    [NormedAddCommGroup SourceDirection] [NormedSpace ℝ SourceDirection]
    [NormedAddCommGroup SourceCoordinate] [NormedSpace ℝ SourceCoordinate]
    [NormedAddCommGroup PHField] [NormedSpace ℝ PHField]
    [NormedAddCommGroup PhaseLine] [NormedSpace ℝ PhaseLine]
    (Q : UGSPhotonC2UniversalSourceFamily SourceDirection SourceCoordinate
      PHField PhaseLine) : SourceDirection → PhaseLine :=
  fun c => (Q.Qstar c).2.2

def sourceHorizontalProjection
    {SourceDirection SourceCoordinate PHField PhaseLine : Type*}
    [NormedAddCommGroup SourceDirection] [NormedSpace ℝ SourceDirection]
    [NormedAddCommGroup SourceCoordinate] [NormedSpace ℝ SourceCoordinate]
    [NormedAddCommGroup PHField] [NormedSpace ℝ PHField]
    [NormedAddCommGroup PhaseLine] [NormedSpace ℝ PhaseLine]
    (Q : UGSPhotonC2UniversalSourceFamily SourceDirection SourceCoordinate
      PHField PhaseLine) : SourceDirection → SourceCoordinate × PHField :=
  fun c => ((Q.Qstar c).1, (Q.Qstar c).2.1)

/-- The source-horizontal differential is the differential of the (r,z)
projection of the same C² family. -/
def sourceHorizontalDifferential
    {SourceDirection SourceCoordinate PHField PhaseLine : Type*}
    [NormedAddCommGroup SourceDirection] [NormedSpace ℝ SourceDirection]
    [NormedAddCommGroup SourceCoordinate] [NormedSpace ℝ SourceCoordinate]
    [NormedAddCommGroup PHField] [NormedSpace ℝ PHField]
    [NormedAddCommGroup PhaseLine] [NormedSpace ℝ PhaseLine]
    (Q : UGSPhotonC2UniversalSourceFamily SourceDirection SourceCoordinate
      PHField PhaseLine) :
    SourceDirection →L[ℝ] (SourceCoordinate × PHField) :=
  fderiv ℝ (sourceHorizontalProjection Q) 0

/-- The connection-natural phase-line differential is read from the same
Q_star family, not from an independently selected line receiving. -/
def connectionNaturalLineDifferential
    {SourceDirection SourceCoordinate PHField PhaseLine : Type*}
    [NormedAddCommGroup SourceDirection] [NormedSpace ℝ SourceDirection]
    [NormedAddCommGroup SourceCoordinate] [NormedSpace ℝ SourceCoordinate]
    [NormedAddCommGroup PHField] [NormedSpace ℝ PHField]
    [NormedAddCommGroup PhaseLine] [NormedSpace ℝ PhaseLine]
    (Q : UGSPhotonC2UniversalSourceFamily SourceDirection SourceCoordinate
      PHField PhaseLine) :
    SourceDirection →L[ℝ] PhaseLine :=
  fderiv ℝ (phaseLineProjection Q) 0

abbrev M6Tangent (SourceCoordinate PHField PhaseLine : Type*) :=
  (SourceCoordinate × PHField) × PhaseLine

def sourceToM6Differential
    {SourceDirection SourceCoordinate PHField PhaseLine : Type*}
    [NormedAddCommGroup SourceDirection] [NormedSpace ℝ SourceDirection]
    [NormedAddCommGroup SourceCoordinate] [NormedSpace ℝ SourceCoordinate]
    [NormedAddCommGroup PHField] [NormedSpace ℝ PHField]
    [NormedAddCommGroup PhaseLine] [NormedSpace ℝ PhaseLine]
    (Q : UGSPhotonC2UniversalSourceFamily SourceDirection SourceCoordinate
      PHField PhaseLine) :
    SourceDirection → M6Tangent SourceCoordinate PHField PhaseLine :=
  fun c =>
    (sourceHorizontalDifferential Q c,
      connectionNaturalLineDifferential Q c)

/-- Complete provenance tuple required to survive the M6 receiving:
owner, parent, complete history, original continuation kernel, denominator,
RN/coarea data, and typed residual destinations. -/
structure UGSPhotonSourceProvenance
    (Owner Parent CompleteHistory OriginalKernel OriginalDenominator
      RNCoareaProvenance TypedResidualDestinations : Type*) where
  owner : Owner
  parent : Parent
  completeHistory : CompleteHistory
  originalKernel : OriginalKernel
  originalDenominator : OriginalDenominator
  rnCoareaProvenance : RNCoareaProvenance
  typedResidualDestinations : TypedResidualDestinations

/-- Indicator multiplication by the original source-momentum label. -/
def momentumMultiplier
    {Carrier Momentum : Type*} [Zero Carrier]
    (momentum : Carrier → Momentum) (B : Set Momentum) (x : Carrier) : Carrier :=
  if momentum x ∈ B then x else 0

/-- The complete-carrier H_M6 hypothesis.  The raw source map factors
through the conditional-fiber quotient and annihilates its kernel.  The
M6 and screen reductions remain two distinct quotient maps with their own
exact kernels.  All three maps are module maps for bounded Borel momentum
multipliers, as required by (H.5). -/
structure UGSPhotonM6SameCarrierReceivingHypothesis
    (SourceRaw SourceDirection SourceCoordinate PHField PhaseLine
      M6Reduced PhotonCarrier NullMomentum
      Owner Parent CompleteHistory OriginalKernel OriginalDenominator
      RNCoareaProvenance TypedResidualDestinations AdmittedLorentzArrow : Type*)
    [NormedAddCommGroup SourceDirection] [NormedSpace ℝ SourceDirection]
    [NormedAddCommGroup SourceCoordinate] [NormedSpace ℝ SourceCoordinate]
    [NormedAddCommGroup PHField] [NormedSpace ℝ PHField]
    [NormedAddCommGroup PhaseLine] [NormedSpace ℝ PhaseLine]
    [MeasurableSpace SourceCoordinate] [MeasurableSpace PHField]
    [MeasurableSpace PhaseLine]
    [Zero M6Reduced] [Zero PhotonCarrier]
    [MeasurableSpace SourceRaw] [MeasurableSpace SourceDirection]
    [MeasurableSpace M6Reduced] [MeasurableSpace PhotonCarrier]
    [MeasurableSpace NullMomentum] where
  universalFamily :
    UGSPhotonC2UniversalSourceFamily SourceDirection SourceCoordinate PHField PhaseLine

  sourceFiberQuotient : SourceRaw → SourceDirection
  sourceFiberQuotientMeasurable : Measurable sourceFiberQuotient
  sourceFiberKernel : Set SourceRaw
  sourceFiberKernelIsExact :
    {x | sourceFiberQuotient x = 0} = sourceFiberKernel

  rawSourceM6Receiving :
    SourceRaw → M6Tangent SourceCoordinate PHField PhaseLine
  rawSourceM6ReceivingMeasurable : Measurable rawSourceM6Receiving
  rawReceivingAnnihilatesConditionalFiberKernel :
    ∀ x, x ∈ sourceFiberKernel → rawSourceM6Receiving x = 0
  rawReceivingFactorsThroughConditionalFiber :
    ∀ x, rawSourceM6Receiving x =
      sourceToM6Differential universalFamily (sourceFiberQuotient x)

  sourceM6ReceivingMeasurable :
    Measurable (sourceToM6Differential universalFamily)

  /-- Complete PH range lift on the same full admitted source-direction
  carrier; this is part of H_M6 and is not inferred from M6 closure. -/
  completePHRangeLift : (SourceCoordinate × PHField) → SourceDirection
  completePHRangeLiftIsRightInverse :
    ∀ target,
      sourceHorizontalDifferential universalFamily
        (completePHRangeLift target) = target

  /-- Complete connection-natural phase-line range lift on that same
  source carrier. -/
  completePhaseLineRangeLift : PhaseLine → SourceDirection
  completePhaseLineRangeLiftIsRightInverse :
    ∀ target,
      connectionNaturalLineDifferential universalFamily
        (completePhaseLineRangeLift target) = target

  m6GaugeKernel : Set (M6Tangent SourceCoordinate PHField PhaseLine)
  qM6 :
    M6Tangent SourceCoordinate PHField PhaseLine → M6Reduced
  qM6Measurable : Measurable qM6
  qM6KernelIsOriginalM6GaugeKernel :
    {t | qM6 t = 0} = m6GaugeKernel

  screenLongitudinalKernel : Set M6Reduced
  qScreen : M6Reduced → PhotonCarrier
  qScreenMeasurable : Measurable qScreen
  qScreenKernelIsLongitudinalLine :
    {t | qScreen t = 0} = screenLongitudinalKernel

  sourceMomentumLabel : SourceDirection → NullMomentum
  sourceMomentumLabelMeasurable : Measurable sourceMomentumLabel
  m6MomentumLabel :
    M6Tangent SourceCoordinate PHField PhaseLine → NullMomentum
  m6MomentumLabelMeasurable : Measurable m6MomentumLabel
  reducedMomentumLabel : M6Reduced → NullMomentum
  reducedMomentumLabelMeasurable : Measurable reducedMomentumLabel
  photonMomentumLabel : PhotonCarrier → NullMomentum
  photonMomentumLabelMeasurable : Measurable photonMomentumLabel

  sourceMomentumFactorsThroughM6 :
    ∀ c, sourceMomentumLabel c =
      m6MomentumLabel (sourceToM6Differential universalFamily c)
  m6MomentumFactorsThroughReduction :
    ∀ t, m6MomentumLabel t = reducedMomentumLabel (qM6 t)
  reducedMomentumFactorsThroughScreen :
    ∀ t, reducedMomentumLabel t = photonMomentumLabel (qScreen t)

  sourceReceivingCommutesWithMomentumMultipliers :
    ∀ B, MeasurableSet B → ∀ c,
      sourceToM6Differential universalFamily
        (momentumMultiplier sourceMomentumLabel B c) =
      momentumMultiplier m6MomentumLabel B
        (sourceToM6Differential universalFamily c)
  m6ReductionCommutesWithMomentumMultipliers :
    ∀ B, MeasurableSet B → ∀ t,
      qM6 (momentumMultiplier m6MomentumLabel B t) =
      momentumMultiplier reducedMomentumLabel B (qM6 t)
  screenReductionCommutesWithMomentumMultipliers :
    ∀ B, MeasurableSet B → ∀ t,
      qScreen (momentumMultiplier reducedMomentumLabel B t) =
      momentumMultiplier photonMomentumLabel B (qScreen t)

  transverseReadout : M6Reduced → PhotonCarrier
  sourceTransverseReadout : SourceDirection → PhotonCarrier
  transverseReadoutIsSameSourceResponse :
    ∀ c, transverseReadout
      (qM6 (sourceToM6Differential universalFamily c)) =
        sourceTransverseReadout c
  transverseReadoutVanishesOnM6ReceivingKernel :
    ∀ t, t ∈ m6GaugeKernel →
      transverseReadout (qM6 t) = 0

  sourceProvenance :
    SourceDirection →
      UGSPhotonSourceProvenance Owner Parent CompleteHistory OriginalKernel
        OriginalDenominator RNCoareaProvenance TypedResidualDestinations
  m6Provenance :
    M6Tangent SourceCoordinate PHField PhaseLine →
      UGSPhotonSourceProvenance Owner Parent CompleteHistory OriginalKernel
        OriginalDenominator RNCoareaProvenance TypedResidualDestinations
  receivingPreservesOriginalProvenance :
    ∀ c, m6Provenance (sourceToM6Differential universalFamily c) =
      sourceProvenance c

  sourceLorentzAction :
    AdmittedLorentzArrow → SourceDirection → SourceDirection
  m6LorentzAction :
    AdmittedLorentzArrow →
      M6Tangent SourceCoordinate PHField PhaseLine →
        M6Tangent SourceCoordinate PHField PhaseLine
  receivingIsLorentzEquivariant :
    ∀ arrow c,
      sourceToM6Differential universalFamily (sourceLorentzAction arrow c) =
        m6LorentzAction arrow
          (sourceToM6Differential universalFamily c)

  sourceMomentumIsConstantOnCompositePhysicalClasses :
    ∀ c c',
      qScreen (qM6 (sourceToM6Differential universalFamily c)) =
        qScreen (qM6 (sourceToM6Differential universalFamily c')) →
      sourceMomentumLabel c = sourceMomentumLabel c'

/-- Actual scoped receiving data on the registered R_star regular
one-particle parent stratum.  This is separate from the complete-carrier
H_M6 hypothesis: it records the fixed N=101 root, selected D-star/fixed-
position component, and a measurable source-direction right inverse for
compactly supported photon sections. -/
structure UGSPhotonRStarScopedReceivingData
    (SourceDirection M6Tangent M6Reduced PhotonCarrier NullMomentum
      CompactPhotonSection Owner Parent CompleteHistory OriginalKernel
      OriginalDenominator RNCoareaProvenance TypedResidualDestinations
      RStarRoot : Type*)
    [MeasurableSpace SourceDirection] [MeasurableSpace M6Tangent]
    [MeasurableSpace M6Reduced] [MeasurableSpace PhotonCarrier]
    [MeasurableSpace NullMomentum]
    [Zero M6Reduced] [Zero PhotonCarrier] where
  fixedRStarRoot : RStarRoot
  registeredStageCount : ℕ
  registeredStageCountIs101 : registeredStageCount = 101
  selectedDStarFixedPositionComponent : Set SourceDirection
  admittedRStarCarrier : Set SourceDirection
  admittedCarrierIsSelectedComponent :
    admittedRStarCarrier = selectedDStarFixedPositionComponent

  sourceM6Receiving :
    {c : SourceDirection // c ∈ admittedRStarCarrier} → M6Tangent
  sourceM6ReceivingMeasurable : Measurable sourceM6Receiving

  m6GaugeKernel : Set M6Tangent
  qM6 : M6Tangent → M6Reduced
  qM6Measurable : Measurable qM6
  qM6KernelIsOriginalM6GaugeKernel :
    {t | qM6 t = 0} = m6GaugeKernel

  screenLongitudinalKernel : Set M6Reduced
  qScreen : M6Reduced → PhotonCarrier
  qScreenMeasurable : Measurable qScreen
  qScreenKernelIsLongitudinalLine :
    {t | qScreen t = 0} = screenLongitudinalKernel

  sourceMomentumLabel :
    {c : SourceDirection // c ∈ admittedRStarCarrier} → NullMomentum
  sourceMomentumLabelMeasurable : Measurable sourceMomentumLabel
  m6MomentumLabel : M6Tangent → NullMomentum
  reducedMomentumLabel : M6Reduced → NullMomentum
  photonMomentumLabel : PhotonCarrier → NullMomentum
  sourceMomentumFactorsThroughM6 :
    ∀ c, sourceMomentumLabel c =
      m6MomentumLabel (sourceM6Receiving c)
  m6MomentumFactorsThroughReduction :
    ∀ t, m6MomentumLabel t = reducedMomentumLabel (qM6 t)
  reducedMomentumFactorsThroughScreen :
    ∀ t, reducedMomentumLabel t = photonMomentumLabel (qScreen t)

  sourceProvenance :
    {c : SourceDirection // c ∈ admittedRStarCarrier} →
      UGSPhotonSourceProvenance Owner Parent CompleteHistory OriginalKernel
        OriginalDenominator RNCoareaProvenance TypedResidualDestinations
  m6Provenance :
    M6Tangent →
      UGSPhotonSourceProvenance Owner Parent CompleteHistory OriginalKernel
        OriginalDenominator RNCoareaProvenance TypedResidualDestinations
  receivingPreservesOriginalProvenance :
    ∀ c, m6Provenance (sourceM6Receiving c) = sourceProvenance c

  transverseReadout : M6Reduced → PhotonCarrier
  sourceTransverseReadout :
    {c : SourceDirection // c ∈ admittedRStarCarrier} → PhotonCarrier
  transverseReadoutIsSameSourceResponse :
    ∀ c, transverseReadout (qM6 (sourceM6Receiving c)) =
      sourceTransverseReadout c
  transverseReadoutVanishesOnM6ReceivingKernel :
    ∀ t, t ∈ m6GaugeKernel → transverseReadout (qM6 t) = 0

  compactPhotonSectionReadout : CompactPhotonSection → PhotonCarrier
  measurableSourceDirectionRightInverse :
    CompactPhotonSection →
      {c : SourceDirection // c ∈ admittedRStarCarrier}
  sourceDirectionRightInverseMeasurable :
    Measurable measurableSourceDirectionRightInverse
  sourceDirectionRightInverseLaw :
    ∀ psi,
      qScreen (qM6
        (sourceM6Receiving (measurableSourceDirectionRightInverse psi))) =
          compactPhotonSectionReadout psi

/-- The source-side M6 gauge kernel on the conditionally descended carrier. -/
def sourceM6GaugeKernel
    {SourceRaw SourceDirection SourceCoordinate PHField PhaseLine
      M6Reduced PhotonCarrier NullMomentum
      Owner Parent CompleteHistory OriginalKernel OriginalDenominator
      RNCoareaProvenance TypedResidualDestinations AdmittedLorentzArrow : Type*}
    [NormedAddCommGroup SourceDirection] [NormedSpace ℝ SourceDirection]
    [NormedAddCommGroup SourceCoordinate] [NormedSpace ℝ SourceCoordinate]
    [NormedAddCommGroup PHField] [NormedSpace ℝ PHField]
    [NormedAddCommGroup PhaseLine] [NormedSpace ℝ PhaseLine]
    [MeasurableSpace SourceCoordinate] [MeasurableSpace PHField]
    [MeasurableSpace PhaseLine]
    [Zero M6Reduced] [Zero PhotonCarrier]
    [MeasurableSpace SourceRaw] [MeasurableSpace SourceDirection]
    [MeasurableSpace M6Reduced] [MeasurableSpace PhotonCarrier]
    [MeasurableSpace NullMomentum]
    (H : UGSPhotonM6SameCarrierReceivingHypothesis SourceRaw SourceDirection
      SourceCoordinate PHField PhaseLine M6Reduced PhotonCarrier NullMomentum
      Owner Parent CompleteHistory OriginalKernel OriginalDenominator
      RNCoareaProvenance TypedResidualDestinations AdmittedLorentzArrow) :
    Set SourceDirection :=
  {c | H.sourceToM6Differential H.universalFamily c ∈ H.m6GaugeKernel}

/-- Exact H.6 composite kernel: the Maxwell longitudinal kernel is pulled
back only after the original M6 reduction; it is not identified with the
M6 gauge kernel or the conditional-fiber kernel. -/
theorem compositeKernel_is_screenLongitudinal_preimage
    {SourceRaw SourceDirection SourceCoordinate PHField PhaseLine
      M6Reduced PhotonCarrier NullMomentum
      Owner Parent CompleteHistory OriginalKernel OriginalDenominator
      RNCoareaProvenance TypedResidualDestinations AdmittedLorentzArrow : Type*}
    [NormedAddCommGroup SourceDirection] [NormedSpace ℝ SourceDirection]
    [NormedAddCommGroup SourceCoordinate] [NormedSpace ℝ SourceCoordinate]
    [NormedAddCommGroup PHField] [NormedSpace ℝ PHField]
    [NormedAddCommGroup PhaseLine] [NormedSpace ℝ PhaseLine]
    [MeasurableSpace SourceCoordinate] [MeasurableSpace PHField]
    [MeasurableSpace PhaseLine]
    [Zero M6Reduced] [Zero PhotonCarrier]
    [MeasurableSpace SourceRaw] [MeasurableSpace SourceDirection]
    [MeasurableSpace M6Reduced] [MeasurableSpace PhotonCarrier]
    [MeasurableSpace NullMomentum]
    (H : UGSPhotonM6SameCarrierReceivingHypothesis SourceRaw SourceDirection
      SourceCoordinate PHField PhaseLine M6Reduced PhotonCarrier NullMomentum
      Owner Parent CompleteHistory OriginalKernel OriginalDenominator
      RNCoareaProvenance TypedResidualDestinations AdmittedLorentzArrow) :
    {c | H.qScreen (H.qM6 (sourceToM6Differential H.universalFamily c)) = 0} =
      {c | qM6 (sourceToM6Differential H.universalFamily c) ∈
        H.screenLongitudinalKernel} := by
  ext c
  simp [H.qScreenKernelIsLongitudinalLine]

/-- Exact M6 gauge-kernel preimage identity, separate from the Maxwell
screen-longitudinal preimage above. -/
theorem m6Kernel_is_originalGauge_preimage
    {SourceRaw SourceDirection SourceCoordinate PHField PhaseLine
      M6Reduced PhotonCarrier NullMomentum
      Owner Parent CompleteHistory OriginalKernel OriginalDenominator
      RNCoareaProvenance TypedResidualDestinations AdmittedLorentzArrow : Type*}
    [NormedAddCommGroup SourceDirection] [NormedSpace ℝ SourceDirection]
    [NormedAddCommGroup SourceCoordinate] [NormedSpace ℝ SourceCoordinate]
    [NormedAddCommGroup PHField] [NormedSpace ℝ PHField]
    [NormedAddCommGroup PhaseLine] [NormedSpace ℝ PhaseLine]
    [MeasurableSpace SourceCoordinate] [MeasurableSpace PHField]
    [MeasurableSpace PhaseLine]
    [Zero M6Reduced] [Zero PhotonCarrier]
    [MeasurableSpace SourceRaw] [MeasurableSpace SourceDirection]
    [MeasurableSpace M6Reduced] [MeasurableSpace PhotonCarrier]
    [MeasurableSpace NullMomentum]
    (H : UGSPhotonM6SameCarrierReceivingHypothesis SourceRaw SourceDirection
      SourceCoordinate PHField PhaseLine M6Reduced PhotonCarrier NullMomentum
      Owner Parent CompleteHistory OriginalKernel OriginalDenominator
      RNCoareaProvenance TypedResidualDestinations AdmittedLorentzArrow) :
    {c | H.qM6 (sourceToM6Differential H.universalFamily c) = 0} =
      sourceM6GaugeKernel H := by
  ext c
  simp [sourceM6GaugeKernel, H.qM6KernelIsOriginalM6GaugeKernel]

end UGSLean.PhotonReceiving
