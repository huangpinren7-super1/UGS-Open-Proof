import UGSLean.M3
import UGSLean.MInterfaces

/-!
# M4 — source-native optical data with distinct affine-flat and shear branches
AnTT port: UGS-Rattle/antt/src/M4.antt
The affine-flat baseline and current-event-position shear-sensitive branch
remain separate constructions on the exact M3 null-sheet carrier.
-/

namespace UGSLean.M4

open UGSLean.M3 UGSLean.MInterfaces

universe uN uQ uK uT uSh uW uClock uFlatClock uR uX uD uC uCorner uChart uSeg uWidth uM3R uM4R

structure UGSM4AffineFlatOpticalBranch
    (NullSheet ScreenMetric NullSecondFundamentalForm Expansion Shear
      ClockReadout Receipt : Type*) where
  screenMetric : NullSheet → ScreenMetric
  screenAreaDensityPositiveOnTruncatedSegment : Receipt
  nullSecondFundamentalForm : NullSheet → NullSecondFundamentalForm
  expansion : NullSheet → Expansion
  shear : NullSheet → Shear
  shearIdenticallyZeroOnAffineFlatBranch : Receipt
  raychaudhuriIdentityOnActualM3Sheet : (sheet : NullSheet) → Receipt
  jacobiDeterminantNonzeroOnRetainedSegment : Receipt
  causticExclusionOnlyOnRetainedTruncatedSegment : Receipt
  clockReadout : NullSheet → ClockReadout
  zeroShearBranchNotShearSensitiveBranch : Receipt

structure UGSM4CurrentEventPositionShearBranch
    (NullSheet ScreenMetric NullSecondFundamentalForm Expansion Shear
      WeylTidalMatrix RadiativeClock Receipt : Type*) where
  currentEventPositionConditioningIsOriginalPalmFibre : Receipt
  fixedBirthPositionConditioningNotSubstituted : Receipt
  screenMetric : NullSheet → ScreenMetric
  nullSecondFundamentalForm : NullSheet → NullSecondFundamentalForm
  expansion : NullSheet → Expansion
  shear : NullSheet → Shear
  WeylTidalMatrix : WeylTidalMatrix
  raychaudhuriIdentityOnActualM3Sheet : (sheet : NullSheet) → Receipt
  WeylTidalAnisotropyNonzero : Receipt
  opticalShearNonzero : Receipt
  shearHistoryClockContributionPositive : Receipt
  radiativeClock : NullSheet → RadiativeClock
  radiativeClockDelayReceipt : (sheet : NullSheet) → Receipt
  sourceCoareaAndRNProvenancePreserved : Receipt
  branchNotAffineFlatBaseline : Receipt

structure UGSM4OriginalTwoBranchConstruction
    (NullSheet ScreenMetric NullSecondFundamentalForm Expansion Shear
      WeylTidalMatrix RadiativeClock FlatClockReadout Receipt : Type*) where
  affineFlatBranch :
    UGSM4AffineFlatOpticalBranch NullSheet ScreenMetric
      NullSecondFundamentalForm Expansion Shear FlatClockReadout Receipt
  currentEventPositionShearBranch :
    UGSM4CurrentEventPositionShearBranch NullSheet ScreenMetric
      NullSecondFundamentalForm Expansion Shear WeylTidalMatrix RadiativeClock Receipt
  bothBranchesUseOwnDeclaredM3SourceCarrier : Receipt
  noShearZeroToNonzeroBranchIdentification : Receipt

def ugsM4InterfaceOfCurrentEventPositionBranch
    (NullSheet ScreenMetric NullSecondFundamentalForm Expansion Shear
      WeylTidalMatrix RadiativeClock Receipt : Type*)
    (branch : UGSM4CurrentEventPositionShearBranch NullSheet ScreenMetric
      NullSecondFundamentalForm Expansion Shear WeylTidalMatrix RadiativeClock Receipt) :
    UGSM4NullOpticalData NullSheet ScreenMetric NullSecondFundamentalForm
      Expansion Shear RadiativeClock Receipt :=
  { screenMetric := branch.screenMetric
    nullSecondFundamentalForm := branch.nullSecondFundamentalForm
    expansion := branch.expansion
    shear := branch.shear
    raychaudhuriReceipt := branch.raychaudhuriIdentityOnActualM3Sheet
    radiativeShearClock := branch.radiativeClock
    radiativeClockDelayReceipt := branch.radiativeClockDelayReceipt }

/-- Full affine-flat receiver keeps its clock distinct from the shear-history
radiative clock of the Palm-conditioned branch. -/
structure UGSM4AffineFlatOpticalReceiving
    (NullSheet ScreenMetric NullSecondFundamentalForm Expansion Shear
      ClockReadout Receipt : Type*) where
  screenMetric : NullSheet → ScreenMetric
  screenAreaDensityPositiveOnTruncatedSegment : Receipt
  nullSecondFundamentalForm : NullSheet → NullSecondFundamentalForm
  expansion : NullSheet → Expansion
  shear : NullSheet → Shear
  shearIdenticallyZeroOnAffineFlatBranch : Receipt
  raychaudhuriIdentityOnActualM3Sheet : (sheet : NullSheet) → Receipt
  jacobiDeterminantNonzeroOnRetainedSegment : Receipt
  causticExclusionOnlyOnRetainedTruncatedSegment : Receipt
  clockReadout : NullSheet → ClockReadout
  zeroShearBranchNotShearSensitiveBranch : Receipt

def ugsM4AffineFlatReceivingOfOriginalBranch
    (NullSheet ScreenMetric NullSecondFundamentalForm Expansion Shear
      ClockReadout Receipt : Type*)
    (branch : UGSM4AffineFlatOpticalBranch NullSheet ScreenMetric
      NullSecondFundamentalForm Expansion Shear ClockReadout Receipt) :
    UGSM4AffineFlatOpticalReceiving NullSheet ScreenMetric
      NullSecondFundamentalForm Expansion Shear ClockReadout Receipt :=
  { screenMetric := branch.screenMetric
    screenAreaDensityPositiveOnTruncatedSegment := branch.screenAreaDensityPositiveOnTruncatedSegment
    nullSecondFundamentalForm := branch.nullSecondFundamentalForm
    expansion := branch.expansion
    shear := branch.shear
    shearIdenticallyZeroOnAffineFlatBranch := branch.shearIdenticallyZeroOnAffineFlatBranch
    raychaudhuriIdentityOnActualM3Sheet := branch.raychaudhuriIdentityOnActualM3Sheet
    jacobiDeterminantNonzeroOnRetainedSegment := branch.jacobiDeterminantNonzeroOnRetainedSegment
    causticExclusionOnlyOnRetainedTruncatedSegment := branch.causticExclusionOnlyOnRetainedTruncatedSegment
    clockReadout := branch.clockReadout
    zeroShearBranchNotShearSensitiveBranch := branch.zeroShearBranchNotShearSensitiveBranch }

structure UGSM4Chapter7SameCarrierTheoremWitness
    (CompleteState Diamond NullSheet SpacelikeCap CommonCorner EventChart
      D15AffineSegment PositiveTimeWidth ScreenMetric NullSecondFundamentalForm
      Expansion Shear WeylTidalMatrix RadiativeClock FlatClockReadout
      M3Receipt M4Receipt Velocity : Type*)
    (RegularGeometryCarrier : Set CompleteState)
    (m3 : UGSM3CompleteFiniteDiamondReceiving CompleteState Diamond NullSheet
      SpacelikeCap CommonCorner EventChart D15AffineSegment PositiveTimeWidth
      M3Receipt Velocity RegularGeometryCarrier)
    (m4 : UGSM4OriginalTwoBranchConstruction NullSheet ScreenMetric
      NullSecondFundamentalForm Expansion Shear WeylTidalMatrix
      RadiativeClock FlatClockReadout M4Receipt) where
  M3SameEventChartDiamond :
    UGSM3CompleteFiniteDiamondReceiving CompleteState Diamond NullSheet
      SpacelikeCap CommonCorner EventChart D15AffineSegment PositiveTimeWidth
      M3Receipt Velocity RegularGeometryCarrier
  M4TwoOriginalOpticalBranches :
    UGSM4OriginalTwoBranchConstruction NullSheet ScreenMetric
      NullSecondFundamentalForm Expansion Shear WeylTidalMatrix
      RadiativeClock FlatClockReadout M4Receipt
  M3ReceivingIsExactIndexedInput :
    M3SameEventChartDiamond = m3
  M4ReceivingIsExactIndexedInput :
    M4TwoOriginalOpticalBranches = m4
  affineFlatBranchUsesM3NullSheetCarrier : M4Receipt
  shearBranchUsesM3NullSheetCarrier : M4Receipt
  currentEventPositionConditioningIsOriginalPalmFibre : M4Receipt
  fixedBirthPositionConditioningNotSubstituted : M4Receipt
  shearSensitiveBranchNotCollapsedToZeroShear : M4Receipt
  causticExclusionRemainsOnRetainedTruncatedSegment : M4Receipt

def ugsM4Chapter7SameCarrierTheoremWitnessOfOriginalInputs
    (CompleteState Diamond NullSheet SpacelikeCap CommonCorner EventChart
      D15AffineSegment PositiveTimeWidth ScreenMetric NullSecondFundamentalForm
      Expansion Shear WeylTidalMatrix RadiativeClock FlatClockReadout
      M3Receipt M4Receipt Velocity : Type*)
    (RegularGeometryCarrier : Set CompleteState)
    (m3 : UGSM3CompleteFiniteDiamondReceiving CompleteState Diamond NullSheet
      SpacelikeCap CommonCorner EventChart D15AffineSegment PositiveTimeWidth
      M3Receipt Velocity RegularGeometryCarrier)
    (m4 : UGSM4OriginalTwoBranchConstruction NullSheet ScreenMetric
      NullSecondFundamentalForm Expansion Shear WeylTidalMatrix
      RadiativeClock FlatClockReadout M4Receipt) :
    UGSM4Chapter7SameCarrierTheoremWitness CompleteState Diamond NullSheet
      SpacelikeCap CommonCorner EventChart D15AffineSegment PositiveTimeWidth
      ScreenMetric NullSecondFundamentalForm Expansion Shear WeylTidalMatrix
      RadiativeClock FlatClockReadout M3Receipt M4Receipt Velocity
      RegularGeometryCarrier m3 m4 :=
  { M3SameEventChartDiamond := m3
    M4TwoOriginalOpticalBranches := m4
    M3ReceivingIsExactIndexedInput := rfl
    M4ReceivingIsExactIndexedInput := rfl
    affineFlatBranchUsesM3NullSheetCarrier := m4.bothBranchesUseOwnDeclaredM3SourceCarrier
    shearBranchUsesM3NullSheetCarrier := m4.bothBranchesUseOwnDeclaredM3SourceCarrier
    currentEventPositionConditioningIsOriginalPalmFibre :=
      m4.currentEventPositionShearBranch.currentEventPositionConditioningIsOriginalPalmFibre
    fixedBirthPositionConditioningNotSubstituted :=
      m4.currentEventPositionShearBranch.fixedBirthPositionConditioningNotSubstituted
    shearSensitiveBranchNotCollapsedToZeroShear := m4.noShearZeroToNonzeroBranchIdentification
    causticExclusionRemainsOnRetainedTruncatedSegment :=
      m4.affineFlatBranch.causticExclusionOnlyOnRetainedTruncatedSegment }


/-! ## Explicit affine-flat optical branch on the M3 diamond

This is the concrete M4A branch from Chapter 7: both truncated sheets are
parameterized by the same M3 endpoint data.  The shear-sensitive Palm branch
above remains a distinct construction and is not identified with this one. -/

abbrev M4OpticalParameter := ℝ

def ugsM4Duration (data : UGSM3ExplicitDiamondData) : ℝ :=
  data.futureTime - data.pastTime

def ugsM4Cutoff (data : UGSM3ExplicitDiamondData) : ℝ :=
  ugsM4Duration data / 4

def ugsM4PastRetainedInterval (data : UGSM3ExplicitDiamondData) : Set ℝ :=
  {t | data.pastTime + ugsM4Cutoff data ≤ t ∧
    t ≤ ugsM3DiamondMidpoint data}

def ugsM4FutureRetainedInterval (data : UGSM3ExplicitDiamondData) : Set ℝ :=
  {t | ugsM3DiamondMidpoint data ≤ t ∧
    t ≤ data.futureTime - ugsM4Cutoff data}

def ugsM4PastAreaRadius (data : UGSM3ExplicitDiamondData) (t : ℝ) : ℝ :=
  data.sourceRadius * (t - data.pastTime)

def ugsM4FutureAreaRadius (data : UGSM3ExplicitDiamondData) (t : ℝ) : ℝ :=
  data.sourceRadius * (data.futureTime - t)

def ugsM4PastAreaDensity (data : UGSM3ExplicitDiamondData) (t : ℝ) : ℝ :=
  (ugsM4PastAreaRadius data t) ^ 2

def ugsM4FutureAreaDensity (data : UGSM3ExplicitDiamondData) (t : ℝ) : ℝ :=
  (ugsM4FutureAreaRadius data t) ^ 2

def ugsM4PastExpansion (data : UGSM3ExplicitDiamondData) (t : ℝ) : ℝ :=
  2 / (t - data.pastTime)

def ugsM4FutureExpansion (data : UGSM3ExplicitDiamondData) (t : ℝ) : ℝ :=
  -2 / (data.futureTime - t)

/-- The affine-flat branch has exactly zero screen trace-free deformation. -/
def ugsM4AffineFlatShear : ℝ := 0

theorem ugsM4_cutoff_positive (data : UGSM3ExplicitDiamondData) :
    0 < ugsM4Cutoff data := by
  dsimp [ugsM4Cutoff, ugsM4Duration]
  linarith [data.timeOrder]

theorem ugsM4_past_radius_positive
    (data : UGSM3ExplicitDiamondData) {t : ℝ}
    (ht : t ∈ ugsM4PastRetainedInterval data) :
    0 < ugsM4PastAreaRadius data t := by
  rcases ht with ⟨hlo, _⟩
  dsimp [ugsM4PastAreaRadius, ugsM4PastRetainedInterval] at *
  have hcut : 0 < ugsM4Cutoff data := ugsM4_cutoff_positive data
  have htime : data.pastTime < t := by
    dsimp [ugsM4Cutoff, ugsM4Duration] at hlo
    linarith [data.timeOrder]
  exact mul_pos data.radiusPositive (sub_pos.mpr htime)

theorem ugsM4_future_radius_positive
    (data : UGSM3ExplicitDiamondData) {t : ℝ}
    (ht : t ∈ ugsM4FutureRetainedInterval data) :
    0 < ugsM4FutureAreaRadius data t := by
  rcases ht with ⟨_, hhi⟩
  have hcut : 0 < ugsM4Cutoff data := ugsM4_cutoff_positive data
  have htime : t < data.futureTime := by
    dsimp [ugsM4FutureRetainedInterval, ugsM4Cutoff, ugsM4Duration] at hhi
    linarith [data.timeOrder]
  exact mul_pos data.radiusPositive (sub_pos.mpr htime)

theorem ugsM4_past_area_density_positive
    (data : UGSM3ExplicitDiamondData) {t : ℝ}
    (ht : t ∈ ugsM4PastRetainedInterval data) :
    0 < ugsM4PastAreaDensity data t := by
  exact sq_pos_of_pos (ugsM4_past_radius_positive data ht)

theorem ugsM4_future_area_density_positive
    (data : UGSM3ExplicitDiamondData) {t : ℝ}
    (ht : t ∈ ugsM4FutureRetainedInterval data) :
    0 < ugsM4FutureAreaDensity data t := by
  exact sq_pos_of_pos (ugsM4_future_radius_positive data ht)

theorem ugsM4_past_expansion_positive
    (data : UGSM3ExplicitDiamondData) {t : ℝ}
    (ht : t ∈ ugsM4PastRetainedInterval data) :
    0 < ugsM4PastExpansion data t := by
  have hr := ugsM4_past_radius_positive data ht
  dsimp [ugsM4PastAreaRadius] at hr
  dsimp [ugsM4PastExpansion]
  positivity

theorem ugsM4_future_expansion_negative
    (data : UGSM3ExplicitDiamondData) {t : ℝ}
    (ht : t ∈ ugsM4FutureRetainedInterval data) :
    ugsM4FutureExpansion data t < 0 := by
  have hr := ugsM4_future_radius_positive data ht
  dsimp [ugsM4FutureAreaRadius] at hr
  dsimp [ugsM4FutureExpansion]
  positivity

theorem ugsM4_affine_flat_shear_is_zero :
    ugsM4AffineFlatShear = 0 := rfl


/-! ## Selected current-event-position Weyl/shear branch

This is the Chapter-7 local narrow-Palm component calculation.  It is kept
separate from the affine-flat branch and does not assert that this selected
subcell is the full parent-conditioned support envelope. -/

structure UGSM4EventPositionShearDatum where
  properTime : ℝ
  properTimePositive : 0 < properTime
  affineParameter : ℝ
  affineParameterPositive : 0 < affineParameter

abbrev M4ScreenMatrix := ℝ × ℝ × ℝ × ℝ

def ugsM4EventPositionWeylScreen
    (d : UGSM4EventPositionShearDatum) : M4ScreenMatrix :=
  (-9 / d.properTime ^ 2, 0, 0, 9 / d.properTime ^ 2)

def ugsM4EventPositionLeadingShear
    (d : UGSM4EventPositionShearDatum) : M4ScreenMatrix :=
  (3 * d.affineParameter / d.properTime ^ 2, 0, 0,
    -3 * d.affineParameter / d.properTime ^ 2)

theorem ugsM4_event_position_weyl_first_eigenvalue_negative
    (d : UGSM4EventPositionShearDatum) :
    (ugsM4EventPositionWeylScreen d).1 < 0 := by
  dsimp [ugsM4EventPositionWeylScreen]
  have hsq : 0 < d.properTime ^ 2 := sq_pos_of_pos d.properTimePositive
  exact div_neg_of_neg_of_pos (by norm_num) hsq

theorem ugsM4_event_position_weyl_second_eigenvalue_positive
    (d : UGSM4EventPositionShearDatum) :
    (ugsM4EventPositionWeylScreen d).2.2.2 > 0 := by
  dsimp [ugsM4EventPositionWeylScreen]
  positivity

theorem ugsM4_event_position_leading_shear_nonzero
    (d : UGSM4EventPositionShearDatum) :
    (ugsM4EventPositionLeadingShear d).1 ≠ 0 := by
  dsimp [ugsM4EventPositionLeadingShear]
  have hnum : 0 < 3 * d.affineParameter := by positivity
  have hden : 0 < d.properTime ^ 2 := sq_pos_of_pos d.properTimePositive
  exact ne_of_gt (div_pos hnum hden)

end UGSLean.M4
