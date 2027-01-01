import UGSLean.M1
import UGSLean.M2
import UGSLean.MInterfaces

/-!
# M3 — same-event-chart finite causal diamond and complete boundary complex
AnTT port: UGS-Rattle/antt/src/M3.antt
The diamond is selected from the actual owner segment and source event chart;
the positive patch margin controls the whole closed diamond.
-/

namespace UGSLean.M3

open UGSLean.Source UGSLean.MInterfaces UGSLean.M1 UGSLean.M2

universe uS uX uD uN uC uK uChart uSeg uWidth uR uV uSig uVac uCell uM3R

structure UGSM3OriginalFiniteDiamondConstruction
    (CompleteState Diamond NullSheet SpacelikeCap CommonCorner EventChart
      D15AffineSegment PositiveTimeWidth Receipt Velocity : Type*)
    (regularGeometryCarrier : Set CompleteState) where
  D15OwnerAffineSegment : CompleteState → D15AffineSegment
  D16SourceEventChart : CompleteState → EventChart
  supportCenterAndRadius : CompleteState → Velocity × ℝ
  sourceCellCenterAndPositiveInradius : CompleteState → Velocity × ℝ
  selectedPositiveRationalTimeWidth :
    (state : CompleteState) → state ∈ regularGeometryCarrier → PositiveTimeWidth
  selectedTimeWidthIsPositive :
    ∀ state (h : state ∈ regularGeometryCarrier), Receipt
  selectedWidthSatisfiesFullPatchMargin :
    ∀ state (h : state ∈ regularGeometryCarrier), Receipt
  ownerVelocityAndSupportCenterAreNotIdentified : Receipt
  wholeClosedDiamondInsideSameEventChart :
    ∀ state (h : state ∈ regularGeometryCarrier), Receipt
  diamond :
    (state : CompleteState) → state ∈ regularGeometryCarrier → Diamond
  diamondIsSameChartCausalFuturePastIntersection :
    ∀ state (h : state ∈ regularGeometryCarrier), Receipt
  pastNullSheet : Diamond → NullSheet
  futureNullSheet : Diamond → NullSheet
  initialSpacelikeCap : Diamond → SpacelikeCap
  finalSpacelikeCap : Diamond → SpacelikeCap
  commonCorner : Diamond → CommonCorner
  bothNullSheetsTruncatedInSelectedChart : Receipt
  bothCapsAreSpacelike : Receipt
  cornerIsCommonNullSheetIntersection : Receipt
  completeBoundaryComplexIsFourPieceUnion :
    ∀ state (h : state ∈ regularGeometryCarrier), Receipt
  boundaryIncidenceAndOrientationAreBorel : Receipt
  D15D16M1M2SameSourceOwnerStateReceiving : Receipt
  completeChildStateRecomputesOwnDiamondAndBoundary :
    ∀ parent child, child ∈ regularGeometryCarrier → Receipt
  sourceMeasureOwnerHistoryDenominatorAndResidualsPreserved : Receipt

def ugsM3InterfaceOfOriginalConstruction
    (CompleteState Diamond NullSheet SpacelikeCap CommonCorner EventChart
      D15AffineSegment PositiveTimeWidth Receipt Velocity : Type*)
    (regularGeometryCarrier : Set CompleteState)
    (construction : UGSM3OriginalFiniteDiamondConstruction CompleteState Diamond
      NullSheet SpacelikeCap CommonCorner EventChart D15AffineSegment
      PositiveTimeWidth Receipt Velocity regularGeometryCarrier) :
    UGSM3FiniteCausalDiamond CompleteState Diamond NullSheet SpacelikeCap
      regularGeometryCarrier Receipt :=
  { diamond := construction.diamond
    pastNullSheet := construction.pastNullSheet
    futureNullSheet := construction.futureNullSheet
    initialCap := construction.initialSpacelikeCap
    finalCap := construction.finalSpacelikeCap
    finiteTruncationReceipt := construction.wholeClosedDiamondInsideSameEventChart
    nullCapCornerMatching := construction.completeBoundaryComplexIsFourPieceUnion
    completeChildRecomputation := construction.completeChildStateRecomputesOwnDiamondAndBoundary }

/-- Full M3 receiving object retains the actual D15/D16 inputs, selected
positive width, common corner, all four boundary pieces and source receipts. -/
structure UGSM3CompleteFiniteDiamondReceiving
    (CompleteState Diamond NullSheet SpacelikeCap CommonCorner EventChart
      D15AffineSegment PositiveTimeWidth Receipt Velocity : Type*)
    (regularGeometryCarrier : Set CompleteState) where
  D15OwnerAffineSegment : CompleteState → D15AffineSegment
  D16SourceEventChart : CompleteState → EventChart
  supportCenterAndRadius : CompleteState → Velocity × ℝ
  sourceCellCenterAndPositiveInradius : CompleteState → Velocity × ℝ
  selectedPositiveRationalTimeWidth :
    (state : CompleteState) → state ∈ regularGeometryCarrier → PositiveTimeWidth
  selectedTimeWidthIsPositive :
    ∀ state (h : state ∈ regularGeometryCarrier), Receipt
  selectedWidthSatisfiesFullPatchMargin :
    ∀ state (h : state ∈ regularGeometryCarrier), Receipt
  ownerVelocityAndSupportCenterAreNotIdentified : Receipt
  wholeClosedDiamondInsideSameEventChart :
    ∀ state (h : state ∈ regularGeometryCarrier), Receipt
  diamond :
    (state : CompleteState) → state ∈ regularGeometryCarrier → Diamond
  diamondIsSameChartCausalFuturePastIntersection :
    ∀ state (h : state ∈ regularGeometryCarrier), Receipt
  pastNullSheet : Diamond → NullSheet
  futureNullSheet : Diamond → NullSheet
  initialSpacelikeCap : Diamond → SpacelikeCap
  finalSpacelikeCap : Diamond → SpacelikeCap
  commonCorner : Diamond → CommonCorner
  bothNullSheetsTruncatedInSelectedChart : Receipt
  bothCapsAreSpacelike : Receipt
  cornerIsCommonNullSheetIntersection : Receipt
  completeBoundaryComplexIsFourPieceUnion :
    ∀ state (h : state ∈ regularGeometryCarrier), Receipt
  boundaryIncidenceAndOrientationAreBorel : Receipt
  D15D16M1M2SameSourceOwnerStateReceiving : Receipt
  completeChildStateRecomputesOwnDiamondAndBoundary :
    ∀ parent child, child ∈ regularGeometryCarrier → Receipt
  sourceMeasureOwnerHistoryDenominatorAndResidualsPreserved : Receipt

def ugsM3CompleteReceivingOfOriginalConstruction
    (CompleteState Diamond NullSheet SpacelikeCap CommonCorner EventChart
      D15AffineSegment PositiveTimeWidth Receipt Velocity : Type*)
    (regularGeometryCarrier : Set CompleteState)
    (construction : UGSM3OriginalFiniteDiamondConstruction CompleteState Diamond
      NullSheet SpacelikeCap CommonCorner EventChart D15AffineSegment
      PositiveTimeWidth Receipt Velocity regularGeometryCarrier) :
    UGSM3CompleteFiniteDiamondReceiving CompleteState Diamond NullSheet
      SpacelikeCap CommonCorner EventChart D15AffineSegment PositiveTimeWidth
      Receipt Velocity regularGeometryCarrier :=
  { D15OwnerAffineSegment := construction.D15OwnerAffineSegment
    D16SourceEventChart := construction.D16SourceEventChart
    supportCenterAndRadius := construction.supportCenterAndRadius
    sourceCellCenterAndPositiveInradius := construction.sourceCellCenterAndPositiveInradius
    selectedPositiveRationalTimeWidth := construction.selectedPositiveRationalTimeWidth
    selectedTimeWidthIsPositive := construction.selectedTimeWidthIsPositive
    selectedWidthSatisfiesFullPatchMargin := construction.selectedWidthSatisfiesFullPatchMargin
    ownerVelocityAndSupportCenterAreNotIdentified := construction.ownerVelocityAndSupportCenterAreNotIdentified
    wholeClosedDiamondInsideSameEventChart := construction.wholeClosedDiamondInsideSameEventChart
    diamond := construction.diamond
    diamondIsSameChartCausalFuturePastIntersection := construction.diamondIsSameChartCausalFuturePastIntersection
    pastNullSheet := construction.pastNullSheet
    futureNullSheet := construction.futureNullSheet
    initialSpacelikeCap := construction.initialSpacelikeCap
    finalSpacelikeCap := construction.finalSpacelikeCap
    commonCorner := construction.commonCorner
    bothNullSheetsTruncatedInSelectedChart := construction.bothNullSheetsTruncatedInSelectedChart
    bothCapsAreSpacelike := construction.bothCapsAreSpacelike
    cornerIsCommonNullSheetIntersection := construction.cornerIsCommonNullSheetIntersection
    completeBoundaryComplexIsFourPieceUnion := construction.completeBoundaryComplexIsFourPieceUnion
    boundaryIncidenceAndOrientationAreBorel := construction.boundaryIncidenceAndOrientationAreBorel
    D15D16M1M2SameSourceOwnerStateReceiving := construction.D15D16M1M2SameSourceOwnerStateReceiving
    completeChildStateRecomputesOwnDiamondAndBoundary := construction.completeChildStateRecomputesOwnDiamondAndBoundary
    sourceMeasureOwnerHistoryDenominatorAndResidualsPreserved := construction.sourceMeasureOwnerHistoryDenominatorAndResidualsPreserved }

/-- Same-carrier theorem witness: M1's original-A0/LC-02 receiver, M2's
dual-Plebanski receiver and M3's complete finite diamond are tied to one
source, state type and regular carrier. -/
structure UGSM3Chapter6SameCarrierTheoremWitness
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (CompleteState Geometry : Type uX)
    (RegularGeometryCarrier : Set CompleteState)
    (Receipt : Type uR) (SignatureReceipt : Type uSig)
    (ChildRecomputationReceipt : Type uVac) (SourceCellReceipt : Type uCell)
    (positiveSourceCell : SourceCellReceipt) (M3Receipt : Type uM3R)
    (Coframe PlebanskiBranch CoframeRegularityReceipt BranchSelectionReceipt : Type*)
    (Diamond NullSheet SpacelikeCap CommonCorner EventChart D15AffineSegment
      PositiveTimeWidth Velocity : Type*)
    (m1Complete :
      UGSM1CompleteSourceGeometryReceiving source CompleteState Geometry
        RegularGeometryCarrier Receipt SignatureReceipt ChildRecomputationReceipt
        SourceCellReceipt positiveSourceCell)
    (m2Complete :
      UGSM2CompleteCoframeBranchReceiving SourceToken source CompleteState Geometry
        RegularGeometryCarrier SignatureReceipt ChildRecomputationReceipt
        Coframe PlebanskiBranch CoframeRegularityReceipt BranchSelectionReceipt
        Receipt m1Complete.sourceGeneratedGeometry)
    (m3 :
      UGSM3CompleteFiniteDiamondReceiving CompleteState Diamond NullSheet
        SpacelikeCap CommonCorner EventChart D15AffineSegment PositiveTimeWidth
        M3Receipt Velocity RegularGeometryCarrier) where
  M1CompleteA0LC02Receiving :
    UGSM1CompleteSourceGeometryReceiving source CompleteState Geometry
      RegularGeometryCarrier Receipt SignatureReceipt ChildRecomputationReceipt
      SourceCellReceipt positiveSourceCell
  M1SourceGeneratedGeometry :
    UGSM1SourceGeneratedLorentzianGeometry source CompleteState Geometry
      RegularGeometryCarrier Receipt SignatureReceipt ChildRecomputationReceipt
  M2CompleteDualPlebanskiReceiving :
    UGSM2CompleteCoframeBranchReceiving SourceToken source CompleteState Geometry
      RegularGeometryCarrier SignatureReceipt ChildRecomputationReceipt
      Coframe PlebanskiBranch CoframeRegularityReceipt BranchSelectionReceipt
      Receipt m1Complete.sourceGeneratedGeometry
  M3CompleteFiniteDiamond :
    UGSM3CompleteFiniteDiamondReceiving CompleteState Diamond NullSheet
      SpacelikeCap CommonCorner EventChart D15AffineSegment PositiveTimeWidth
      M3Receipt Velocity RegularGeometryCarrier
  M1ReceivingIsExactIndexedInput :
    M1CompleteA0LC02Receiving = m1Complete
  M1GeometryIsExactM1Receiving :
    M1SourceGeneratedGeometry = m1Complete.sourceGeneratedGeometry
  M2ReceivingIsExactIndexedInput :
    M2CompleteDualPlebanskiReceiving = m2Complete
  M3ReceivingIsExactIndexedInput :
    M3CompleteFiniteDiamond = m3
  exactM1M2M3SourceOwnerStateReceiving : M3Receipt
  D15OwnerSegmentIsRetained : CompleteState → D15AffineSegment
  D16EventChartIsRetained : CompleteState → EventChart
  completeFourPieceBoundaryIsRetained :
    ∀ state, state ∈ RegularGeometryCarrier → M3Receipt
  childGeometryRecomputedNotInherited :
    ∀ parent child, child ∈ RegularGeometryCarrier → M3Receipt
  sourceMeasureDenominatorRNOwnerOnceAndResidualsRetained : M3Receipt

def ugsM3Chapter6SameCarrierTheoremWitnessOfOriginalInputs
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (CompleteState Geometry : Type uX)
    (RegularGeometryCarrier : Set CompleteState)
    (Receipt : Type uR) (SignatureReceipt : Type uSig)
    (ChildRecomputationReceipt : Type uVac) (SourceCellReceipt : Type uCell)
    (positiveSourceCell : SourceCellReceipt) (M3Receipt : Type uM3R)
    (Coframe PlebanskiBranch CoframeRegularityReceipt BranchSelectionReceipt : Type*)
    (Diamond NullSheet SpacelikeCap CommonCorner EventChart D15AffineSegment
      PositiveTimeWidth Velocity : Type*)
    (m1Complete :
      UGSM1CompleteSourceGeometryReceiving source CompleteState Geometry
        RegularGeometryCarrier Receipt SignatureReceipt ChildRecomputationReceipt
        SourceCellReceipt positiveSourceCell)
    (m2Complete :
      UGSM2CompleteCoframeBranchReceiving SourceToken source CompleteState Geometry
        RegularGeometryCarrier SignatureReceipt ChildRecomputationReceipt
        Coframe PlebanskiBranch CoframeRegularityReceipt BranchSelectionReceipt
        Receipt m1Complete.sourceGeneratedGeometry)
    (m3 :
      UGSM3CompleteFiniteDiamondReceiving CompleteState Diamond NullSheet
        SpacelikeCap CommonCorner EventChart D15AffineSegment PositiveTimeWidth
        M3Receipt Velocity RegularGeometryCarrier) :
    UGSM3Chapter6SameCarrierTheoremWitness SourceToken source CompleteState Geometry
      RegularGeometryCarrier Receipt SignatureReceipt ChildRecomputationReceipt
      SourceCellReceipt positiveSourceCell M3Receipt Coframe PlebanskiBranch
      CoframeRegularityReceipt BranchSelectionReceipt Diamond NullSheet
      SpacelikeCap CommonCorner EventChart D15AffineSegment PositiveTimeWidth
      Velocity m1Complete m2Complete m3 :=
  { M1CompleteA0LC02Receiving := m1Complete
    M1SourceGeneratedGeometry := m1Complete.sourceGeneratedGeometry
    M2CompleteDualPlebanskiReceiving := m2Complete
    M3CompleteFiniteDiamond := m3
    M1ReceivingIsExactIndexedInput := rfl
    M1GeometryIsExactM1Receiving := rfl
    M2ReceivingIsExactIndexedInput := rfl
    M3ReceivingIsExactIndexedInput := rfl
    exactM1M2M3SourceOwnerStateReceiving := m3.D15D16M1M2SameSourceOwnerStateReceiving
    D15OwnerSegmentIsRetained := m3.D15OwnerAffineSegment
    D16EventChartIsRetained := m3.D16SourceEventChart
    completeFourPieceBoundaryIsRetained := m3.completeBoundaryComplexIsFourPieceUnion
    childGeometryRecomputedNotInherited := m3.completeChildStateRecomputesOwnDiamondAndBoundary
    sourceMeasureDenominatorRNOwnerOnceAndResidualsRetained :=
      m3.sourceMeasureOwnerHistoryDenominatorAndResidualsPreserved }


/-! ## Chapter 6: explicit same-chart finite diamond

The following construction fixes the two endpoint times and the M1 source
radius in one chart.  The owner velocity is deliberately not used as the
support-ball centre: the diamond is written in the M1 straightened spatial
coordinate, while owner-segment data remains a separate input above. -/

abbrev M3StraightenedPoint := ℝ × (Fin 3 → ℝ)

structure UGSM3ExplicitDiamondData where
  pastTime : ℝ
  futureTime : ℝ
  sourceRadius : ℝ
  timeOrder : pastTime < futureTime
  radiusPositive : 0 < sourceRadius

def ugsM3DiamondMidpoint (data : UGSM3ExplicitDiamondData) : ℝ :=
  (data.pastTime + data.futureTime) / 2

/-- The complete closed causal diamond in the selected straightened chart. -/
def ugsM3ClosedDiamond (data : UGSM3ExplicitDiamondData) :
    Set M3StraightenedPoint :=
  {point | data.pastTime ≤ point.1 ∧ point.1 ≤ data.futureTime ∧
    ‖point.2‖ ≤ data.sourceRadius *
      min (point.1 - data.pastTime) (data.futureTime - point.1)}

/-- Past and future null boundary sheets, truncated at the common middle cut. -/
def ugsM3PastNullSheet (data : UGSM3ExplicitDiamondData) :
    Set M3StraightenedPoint :=
  {point | data.pastTime ≤ point.1 ∧
    point.1 ≤ ugsM3DiamondMidpoint data ∧
    ‖point.2‖ = data.sourceRadius * (point.1 - data.pastTime)}

def ugsM3FutureNullSheet (data : UGSM3ExplicitDiamondData) :
    Set M3StraightenedPoint :=
  {point | ugsM3DiamondMidpoint data ≤ point.1 ∧
    point.1 ≤ data.futureTime ∧
    ‖point.2‖ = data.sourceRadius * (data.futureTime - point.1)}

/-- The common corner is the spherical cut at the midpoint. -/
def ugsM3CommonCorner (data : UGSM3ExplicitDiamondData) :
    Set M3StraightenedPoint :=
  {point | point.1 = ugsM3DiamondMidpoint data ∧
    ‖point.2‖ =
      data.sourceRadius *
        (ugsM3DiamondMidpoint data - data.pastTime)}

/-- The corner is exactly the intersection of the two truncated null sheets. -/
theorem ugsM3CommonCorner_eq_nullSheet_intersection
    (data : UGSM3ExplicitDiamondData) :
    ugsM3CommonCorner data =
      ugsM3PastNullSheet data ∩ ugsM3FutureNullSheet data := by
  ext point
  constructor
  · intro h
    rcases h with ⟨ht, hn⟩
    constructor
    · exact ⟨by rw [ht]; linarith [data.timeOrder],
        le_of_eq ht, hn⟩
    · refine ⟨le_of_eq ht.symm, ?_, ?_⟩
      · rw [ht]
        linarith [data.timeOrder]
      · rw [ht]
        congr 1
        dsimp [ugsM3DiamondMidpoint]
        ring
  · intro h
    rcases h with ⟨hp, hf⟩
    rcases hp with ⟨_, hpm, hpn⟩
    rcases hf with ⟨hfm, _, _⟩
    have ht : point.1 = ugsM3DiamondMidpoint data := le_antisymm hpm hfm
    exact ⟨ht, hpn⟩

/-- The initial and final spacelike caps are the fixed-time sections of
the same closed diamond. -/
def ugsM3InitialCap (data : UGSM3ExplicitDiamondData) :
    Set M3StraightenedPoint :=
  {point | point.1 = data.pastTime ∧ ‖point.2‖ = 0}

def ugsM3FinalCap (data : UGSM3ExplicitDiamondData) :
    Set M3StraightenedPoint :=
  {point | point.1 = data.futureTime ∧ ‖point.2‖ = 0}


end UGSLean.M3
