import UGSLean.M3
import UGSLean.M4
import UGSLean.MInterfaces

/-!
# M5 — compatible null-characteristic, cap and corner data
AnTT port: UGS-Rattle/antt/src/M5.antt
The reconstruction receipt is confined to the declared affine-flat class;
the complete package is built on the same M3/M4 boundary complex.
-/

namespace UGSLean.M5

open UGSLean.M3 UGSLean.M4 UGSLean.MInterfaces

universe uD uC uK uN uT uI uR uX uSC uKC uChart uSeg uWidth uQ uForm uExp uSh uW uClock uFlatClock uM3R uM4R uM5R

structure UGSM5OriginalCharacteristicCapCornerConstruction
    (CharacteristicData CapData CornerData NullNormalData TransverseData
      InaffinityData Receipt : Type*) where
  characteristicData : CharacteristicData
  nullNormalData : NullNormalData
  transverseNullData : TransverseData
  inaffinityData : InaffinityData
  normalBundleConnectionReceipt : Receipt
  screenDataReceipt : Receipt
  bothCapInducedMetricsPositiveDefinite : Receipt
  cornerNullNormalizationOriginalGMinusTwo : Receipt
  capData : CapData
  cornerData : CornerData
  nullNullMatching : Receipt
  nullCapMatching : Receipt
  capCornerMatching : Receipt
  oppositeInducedOrientationMatching : Receipt
  affineFlatReconstructionReceipt : Receipt
  reconstructionOnlyOnDeclaredM2AffineFlatClass : Receipt
  sameStateM3M4BoundaryComplexReceipt : Receipt
  childRecomputesCharacteristicCapCorner : Receipt
  sourceOwnerHistoryTypedResidualProvenancePreserved : Receipt

def ugsM5InterfaceOfOriginalConstruction
    (CharacteristicData CapData CornerData NullNormalData TransverseData
      InaffinityData Receipt : Type*)
    (construction : UGSM5OriginalCharacteristicCapCornerConstruction
      CharacteristicData CapData CornerData NullNormalData TransverseData
      InaffinityData Receipt) :
    UGSM5CharacteristicCapCornerPackage CharacteristicData CapData CornerData Receipt :=
  { characteristicData := construction.characteristicData
    capData := construction.capData
    cornerData := construction.cornerData
    nullNullMatching := construction.nullNullMatching
    nullCapMatching := construction.nullCapMatching
    capCornerMatching := construction.capCornerMatching
    affineFlatReconstructionReceipt := construction.affineFlatReconstructionReceipt
    completeChildRecomputationReceipt := construction.childRecomputesCharacteristicCapCorner }

/-- Complete M5 receiver preserves every construction field, including
normal, transverse, inaffinity, positivity, orientation and provenance data. -/
structure UGSM5CompleteCharacteristicCapCornerReceiving
    (CharacteristicData CapData CornerData NullNormalData TransverseData
      InaffinityData Receipt : Type*) where
  characteristicData : CharacteristicData
  nullNormalData : NullNormalData
  transverseNullData : TransverseData
  inaffinityData : InaffinityData
  normalBundleConnectionReceipt : Receipt
  screenDataReceipt : Receipt
  bothCapInducedMetricsPositiveDefinite : Receipt
  cornerNullNormalizationOriginalGMinusTwo : Receipt
  capData : CapData
  cornerData : CornerData
  nullNullMatching : Receipt
  nullCapMatching : Receipt
  capCornerMatching : Receipt
  oppositeInducedOrientationMatching : Receipt
  affineFlatReconstructionReceipt : Receipt
  reconstructionOnlyOnDeclaredM2AffineFlatClass : Receipt
  sameStateM3M4BoundaryComplexReceipt : Receipt
  childRecomputesCharacteristicCapCorner : Receipt
  sourceOwnerHistoryTypedResidualProvenancePreserved : Receipt

def ugsM5CompleteReceivingOfOriginalConstruction
    (CharacteristicData CapData CornerData NullNormalData TransverseData
      InaffinityData Receipt : Type*)
    (construction : UGSM5OriginalCharacteristicCapCornerConstruction
      CharacteristicData CapData CornerData NullNormalData TransverseData
      InaffinityData Receipt) :
    UGSM5CompleteCharacteristicCapCornerReceiving CharacteristicData CapData
      CornerData NullNormalData TransverseData InaffinityData Receipt :=
  { characteristicData := construction.characteristicData
    nullNormalData := construction.nullNormalData
    transverseNullData := construction.transverseNullData
    inaffinityData := construction.inaffinityData
    normalBundleConnectionReceipt := construction.normalBundleConnectionReceipt
    screenDataReceipt := construction.screenDataReceipt
    bothCapInducedMetricsPositiveDefinite := construction.bothCapInducedMetricsPositiveDefinite
    cornerNullNormalizationOriginalGMinusTwo := construction.cornerNullNormalizationOriginalGMinusTwo
    capData := construction.capData
    cornerData := construction.cornerData
    nullNullMatching := construction.nullNullMatching
    nullCapMatching := construction.nullCapMatching
    capCornerMatching := construction.capCornerMatching
    oppositeInducedOrientationMatching := construction.oppositeInducedOrientationMatching
    affineFlatReconstructionReceipt := construction.affineFlatReconstructionReceipt
    reconstructionOnlyOnDeclaredM2AffineFlatClass := construction.reconstructionOnlyOnDeclaredM2AffineFlatClass
    sameStateM3M4BoundaryComplexReceipt := construction.sameStateM3M4BoundaryComplexReceipt
    childRecomputesCharacteristicCapCorner := construction.childRecomputesCharacteristicCapCorner
    sourceOwnerHistoryTypedResidualProvenancePreserved :=
      construction.sourceOwnerHistoryTypedResidualProvenancePreserved }

structure UGSM5Chapter7SameCarrierTheoremWitness
    (CompleteState Diamond NullSheet SpacelikeCap CommonCorner EventChart
      D15AffineSegment PositiveTimeWidth CharacteristicData CapData CornerData
      NullNormalData TransverseData InaffinityData ScreenMetric
      NullSecondFundamentalForm Expansion Shear WeylTidalMatrix RadiativeClock
      FlatClockReadout M3Receipt M4Receipt M5Receipt Velocity : Type*)
    (RegularGeometryCarrier : Set CompleteState)
    (m3 : UGSM3CompleteFiniteDiamondReceiving CompleteState Diamond NullSheet
      SpacelikeCap CommonCorner EventChart D15AffineSegment PositiveTimeWidth
      M3Receipt Velocity RegularGeometryCarrier)
    (m4 : UGSM4OriginalTwoBranchConstruction NullSheet ScreenMetric
      NullSecondFundamentalForm Expansion Shear WeylTidalMatrix
      RadiativeClock FlatClockReadout M4Receipt)
    (m5 : UGSM5CompleteCharacteristicCapCornerReceiving CharacteristicData
      CapData CornerData NullNormalData TransverseData InaffinityData M5Receipt) where
  M3CompleteBoundaryComplex :
    UGSM3CompleteFiniteDiamondReceiving CompleteState Diamond NullSheet
      SpacelikeCap CommonCorner EventChart D15AffineSegment PositiveTimeWidth
      M3Receipt Velocity RegularGeometryCarrier
  M4TwoBranchOptics :
    UGSM4OriginalTwoBranchConstruction NullSheet ScreenMetric
      NullSecondFundamentalForm Expansion Shear WeylTidalMatrix
      RadiativeClock FlatClockReadout M4Receipt
  M5CompleteCharacteristicCapCorner :
    UGSM5CompleteCharacteristicCapCornerReceiving CharacteristicData CapData
      CornerData NullNormalData TransverseData InaffinityData M5Receipt
  M3ReceivingIsExactIndexedInput :
    M3CompleteBoundaryComplex = m3
  M4ReceivingIsExactIndexedInput :
    M4TwoBranchOptics = m4
  M5ReceivingIsExactIndexedInput :
    M5CompleteCharacteristicCapCorner = m5
  exactM3M4ToM5SameBoundaryReceipt : M5Receipt
  normalBundleConnectionReceipt : M5Receipt
  screenDataReceipt : M5Receipt
  nullNullMatching : M5Receipt
  nullCapMatching : M5Receipt
  capCornerMatching : M5Receipt
  capMetricsPositiveDefinite : M5Receipt
  originalCornerNullNormalizationRetained : M5Receipt
  oppositeInducedOrientationRetained : M5Receipt
  reconstructionConfinedToM2AffineFlatClass : M5Receipt
  childRecomputesCharacteristicCapCorner : M5Receipt
  sourceOwnerHistoryTypedResidualProvenanceRetained : M5Receipt

def ugsM5Chapter7SameCarrierTheoremWitnessOfOriginalInputs
    (CompleteState Diamond NullSheet SpacelikeCap CommonCorner EventChart
      D15AffineSegment PositiveTimeWidth CharacteristicData CapData CornerData
      NullNormalData TransverseData InaffinityData ScreenMetric
      NullSecondFundamentalForm Expansion Shear WeylTidalMatrix RadiativeClock
      FlatClockReadout M3Receipt M4Receipt M5Receipt Velocity : Type*)
    (RegularGeometryCarrier : Set CompleteState)
    (m3 : UGSM3CompleteFiniteDiamondReceiving CompleteState Diamond NullSheet
      SpacelikeCap CommonCorner EventChart D15AffineSegment PositiveTimeWidth
      M3Receipt Velocity RegularGeometryCarrier)
    (m4 : UGSM4OriginalTwoBranchConstruction NullSheet ScreenMetric
      NullSecondFundamentalForm Expansion Shear WeylTidalMatrix
      RadiativeClock FlatClockReadout M4Receipt)
    (m5 : UGSM5CompleteCharacteristicCapCornerReceiving CharacteristicData
      CapData CornerData NullNormalData TransverseData InaffinityData M5Receipt) :
    UGSM5Chapter7SameCarrierTheoremWitness CompleteState Diamond NullSheet
      SpacelikeCap CommonCorner EventChart D15AffineSegment PositiveTimeWidth
      CharacteristicData CapData CornerData NullNormalData TransverseData
      InaffinityData ScreenMetric NullSecondFundamentalForm Expansion Shear
      WeylTidalMatrix RadiativeClock FlatClockReadout M3Receipt M4Receipt M5Receipt
      Velocity RegularGeometryCarrier m3 m4 m5 :=
  { M3CompleteBoundaryComplex := m3
    M4TwoBranchOptics := m4
    M5CompleteCharacteristicCapCorner := m5
    M3ReceivingIsExactIndexedInput := rfl
    M4ReceivingIsExactIndexedInput := rfl
    M5ReceivingIsExactIndexedInput := rfl
    exactM3M4ToM5SameBoundaryReceipt := m5.sameStateM3M4BoundaryComplexReceipt
    normalBundleConnectionReceipt := m5.normalBundleConnectionReceipt
    screenDataReceipt := m5.screenDataReceipt
    nullNullMatching := m5.nullNullMatching
    nullCapMatching := m5.nullCapMatching
    capCornerMatching := m5.capCornerMatching
    capMetricsPositiveDefinite := m5.bothCapInducedMetricsPositiveDefinite
    originalCornerNullNormalizationRetained := m5.cornerNullNormalizationOriginalGMinusTwo
    oppositeInducedOrientationRetained := m5.oppositeInducedOrientationMatching
    reconstructionConfinedToM2AffineFlatClass := m5.reconstructionOnlyOnDeclaredM2AffineFlatClass
    childRecomputesCharacteristicCapCorner := m5.childRecomputesCharacteristicCapCorner
    sourceOwnerHistoryTypedResidualProvenanceRetained :=
      m5.sourceOwnerHistoryTypedResidualProvenancePreserved }


/-- The M5 boundary object at one complete state is the joint
state-indexed carrier formed from the exact M3 diamond, M4 optical branch
system and M5 characteristic/cap/corner package. -/
structure UGSM5BoundaryComplexAtState
    (CompleteState M3Boundary M4Optics M5CharacteristicCapCorner : Type*) where
  sourceState : CompleteState
  m3Boundary : M3Boundary
  m4Optics : M4Optics
  characteristicCapCorner : M5CharacteristicCapCorner

/-- Unified Chapter-6/7 receiving chain.  Its dependent indices force
M1, M2 and M3 to share one source/state/regular carrier; M4 and M5 then
receive the very same M3 diamond and the same M4 optical construction.
The component witnesses retain their original admitted domains. -/
structure UGSM1M5SameSourceReceivingChain
    (SourceToken : Type*) (source : UGSLean.Source.SourceIdentity SourceToken)
    (CompleteState Geometry : Type*)
    (RegularGeometryCarrier : Set CompleteState)
    (Receipt SignatureReceipt ChildRecomputationReceipt SourceCellReceipt
      M3Receipt M4Receipt M5Receipt : Type*)
    (positiveSourceCell : SourceCellReceipt)
    (Coframe PlebanskiBranch CoframeRegularityReceipt BranchSelectionReceipt : Type*)
    (Diamond NullSheet SpacelikeCap CommonCorner EventChart D15AffineSegment
      PositiveTimeWidth Velocity : Type*)
    (ScreenMetric NullSecondFundamentalForm Expansion Shear WeylTidalMatrix
      RadiativeClock FlatClockReadout : Type*)
    (CharacteristicData CapData CornerData NullNormalData TransverseData
      InaffinityData : Type*)
    (m1Complete :
      UGSLean.M1.UGSM1CompleteSourceGeometryReceiving source CompleteState Geometry
        RegularGeometryCarrier Receipt SignatureReceipt ChildRecomputationReceipt
        SourceCellReceipt positiveSourceCell)
    (m2Complete :
      UGSLean.M2.UGSM2CompleteCoframeBranchReceiving SourceToken source
        CompleteState Geometry RegularGeometryCarrier SignatureReceipt
        ChildRecomputationReceipt Coframe PlebanskiBranch
        CoframeRegularityReceipt BranchSelectionReceipt Receipt
        m1Complete.sourceGeneratedGeometry)
    (m3 :
      UGSLean.M3.UGSM3CompleteFiniteDiamondReceiving CompleteState Diamond
        NullSheet SpacelikeCap CommonCorner EventChart D15AffineSegment
        PositiveTimeWidth M3Receipt Velocity RegularGeometryCarrier)
    (m4 :
      UGSM4OriginalTwoBranchConstruction NullSheet ScreenMetric
        NullSecondFundamentalForm Expansion Shear WeylTidalMatrix
        RadiativeClock FlatClockReadout M4Receipt)
    (m5 :
      UGSM5CompleteCharacteristicCapCornerReceiving CharacteristicData
        CapData CornerData NullNormalData TransverseData InaffinityData M5Receipt) where
  chapter6M1M2M3 :
    UGSLean.M3.UGSM3Chapter6SameCarrierTheoremWitness SourceToken source
      CompleteState Geometry RegularGeometryCarrier Receipt SignatureReceipt
      ChildRecomputationReceipt SourceCellReceipt positiveSourceCell M3Receipt
      Coframe PlebanskiBranch CoframeRegularityReceipt BranchSelectionReceipt
      Diamond NullSheet SpacelikeCap CommonCorner EventChart D15AffineSegment
      PositiveTimeWidth Velocity m1Complete m2Complete m3
  chapter7M4 :
    UGSM4Chapter7SameCarrierTheoremWitness CompleteState Diamond NullSheet
      SpacelikeCap CommonCorner EventChart D15AffineSegment PositiveTimeWidth
      ScreenMetric NullSecondFundamentalForm Expansion Shear WeylTidalMatrix
      RadiativeClock FlatClockReadout M3Receipt M4Receipt Velocity
      RegularGeometryCarrier m3 m4
  chapter7M5 :
    UGSM5Chapter7SameCarrierTheoremWitness CompleteState Diamond NullSheet
      SpacelikeCap CommonCorner EventChart D15AffineSegment PositiveTimeWidth
      CharacteristicData CapData CornerData NullNormalData TransverseData
      InaffinityData ScreenMetric NullSecondFundamentalForm Expansion Shear
      WeylTidalMatrix RadiativeClock FlatClockReadout M3Receipt M4Receipt
      M5Receipt Velocity RegularGeometryCarrier m3 m4 m5
  M5BoundaryComplexAtState : CompleteState →
    UGSM5BoundaryComplexAtState CompleteState
      (UGSM3CompleteFiniteDiamondReceiving CompleteState Diamond NullSheet
        SpacelikeCap CommonCorner EventChart D15AffineSegment PositiveTimeWidth
        M3Receipt Velocity RegularGeometryCarrier)
      (UGSM4OriginalTwoBranchConstruction NullSheet ScreenMetric
        NullSecondFundamentalForm Expansion Shear WeylTidalMatrix
        RadiativeClock FlatClockReadout M4Receipt)
      (UGSM5CompleteCharacteristicCapCornerReceiving CharacteristicData
        CapData CornerData NullNormalData TransverseData InaffinityData M5Receipt) :=
    fun state =>
      { sourceState := state
        m3Boundary := chapter6M1M2M3.M3CompleteFiniteDiamond
        m4Optics := chapter7M4.M4TwoOriginalOpticalBranches
        characteristicCapCorner :=
          chapter7M5.M5CompleteCharacteristicCapCorner }
  sourceIdentityAtState : CompleteState → UGSLean.Source.SourceIdentity SourceToken :=
    fun state =>
      chapter6M1M2M3.M1CompleteA0LC02Receiving.lc02StatewiseReadout.sourceIdentity state
  sourceIdentityAtStateIsSameSource :
    ∀ state, sourceIdentityAtState state = source :=
    fun state =>
      chapter6M1M2M3.M1CompleteA0LC02Receiving.lc02StatewiseReadout.sourceIdentityIsPreserved
        state

/-- Construct the single M1--M5 receiving chain from the original
M1, M2, M3, M4 and M5 receiving objects.  The chapter witnesses are built
from those exact indexed inputs; the statewise M5 boundary and source
identity then use the chain's canonical projections. -/
def ugsM1M5SameSourceReceivingChainOfOriginalInputs
    (SourceToken : Type*) (source : UGSLean.Source.SourceIdentity SourceToken)
    (CompleteState Geometry : Type*)
    (RegularGeometryCarrier : Set CompleteState)
    (Receipt SignatureReceipt ChildRecomputationReceipt SourceCellReceipt
      M3Receipt M4Receipt M5Receipt : Type*)
    (positiveSourceCell : SourceCellReceipt)
    (Coframe PlebanskiBranch CoframeRegularityReceipt BranchSelectionReceipt : Type*)
    (Diamond NullSheet SpacelikeCap CommonCorner EventChart D15AffineSegment
      PositiveTimeWidth Velocity : Type*)
    (ScreenMetric NullSecondFundamentalForm Expansion Shear WeylTidalMatrix
      RadiativeClock FlatClockReadout : Type*)
    (CharacteristicData CapData CornerData NullNormalData TransverseData
      InaffinityData : Type*)
    (m1Complete :
      UGSLean.M1.UGSM1CompleteSourceGeometryReceiving source CompleteState Geometry
        RegularGeometryCarrier Receipt SignatureReceipt ChildRecomputationReceipt
        SourceCellReceipt positiveSourceCell)
    (m2Complete :
      UGSLean.M2.UGSM2CompleteCoframeBranchReceiving SourceToken source
        CompleteState Geometry RegularGeometryCarrier SignatureReceipt
        ChildRecomputationReceipt Coframe PlebanskiBranch
        CoframeRegularityReceipt BranchSelectionReceipt Receipt
        m1Complete.sourceGeneratedGeometry)
    (m3 :
      UGSLean.M3.UGSM3CompleteFiniteDiamondReceiving CompleteState Diamond
        NullSheet SpacelikeCap CommonCorner EventChart D15AffineSegment
        PositiveTimeWidth M3Receipt Velocity RegularGeometryCarrier)
    (m4 :
      UGSM4OriginalTwoBranchConstruction NullSheet ScreenMetric
        NullSecondFundamentalForm Expansion Shear WeylTidalMatrix
        RadiativeClock FlatClockReadout M4Receipt)
    (m5 :
      UGSM5CompleteCharacteristicCapCornerReceiving CharacteristicData
        CapData CornerData NullNormalData TransverseData InaffinityData M5Receipt) :
    UGSM1M5SameSourceReceivingChain SourceToken source CompleteState Geometry
      RegularGeometryCarrier Receipt SignatureReceipt ChildRecomputationReceipt
      SourceCellReceipt M3Receipt M4Receipt M5Receipt positiveSourceCell
      Coframe PlebanskiBranch CoframeRegularityReceipt BranchSelectionReceipt
      Diamond NullSheet SpacelikeCap CommonCorner EventChart D15AffineSegment
      PositiveTimeWidth Velocity ScreenMetric NullSecondFundamentalForm Expansion
      Shear WeylTidalMatrix RadiativeClock FlatClockReadout CharacteristicData
      CapData CornerData NullNormalData TransverseData InaffinityData
      m1Complete m2Complete m3 m4 m5 :=
  { chapter6M1M2M3 :=
      UGSLean.M3.ugsM3Chapter6SameCarrierTheoremWitnessOfOriginalInputs
        SourceToken source CompleteState Geometry RegularGeometryCarrier Receipt
        SignatureReceipt ChildRecomputationReceipt SourceCellReceipt
        positiveSourceCell M3Receipt Coframe PlebanskiBranch
        CoframeRegularityReceipt BranchSelectionReceipt Diamond NullSheet
        SpacelikeCap CommonCorner EventChart D15AffineSegment PositiveTimeWidth
        Velocity m1Complete m2Complete m3
    chapter7M4 :=
      UGSLean.M4.ugsM4Chapter7SameCarrierTheoremWitnessOfOriginalInputs
        CompleteState Diamond NullSheet SpacelikeCap CommonCorner EventChart
        D15AffineSegment PositiveTimeWidth ScreenMetric
        NullSecondFundamentalForm Expansion Shear WeylTidalMatrix RadiativeClock
        FlatClockReadout M3Receipt M4Receipt Velocity RegularGeometryCarrier
        m3 m4
    chapter7M5 :=
      ugsM5Chapter7SameCarrierTheoremWitnessOfOriginalInputs
        CompleteState Diamond NullSheet SpacelikeCap CommonCorner EventChart
        D15AffineSegment PositiveTimeWidth CharacteristicData CapData CornerData
        NullNormalData TransverseData InaffinityData ScreenMetric
        NullSecondFundamentalForm Expansion Shear WeylTidalMatrix RadiativeClock
        FlatClockReadout M3Receipt M4Receipt M5Receipt Velocity
        RegularGeometryCarrier m3 m4 m5 }

/-! ## Explicit affine-flat characteristic data on the same M3 boundary

The fields below are computed from the very same M3 endpoint/radius datum.
They make the null-normal boost, cap radius and common-corner radius
mathematical data rather than opaque receipt labels. -/

structure UGSM5AffineFlatCharacteristicDatum where
  diamond : UGSM3ExplicitDiamondData
  centreVelocity : Fin 3 → ℝ
  angularLabel : Fin 3 → ℝ
  angularLabelUnit : (∑ i, (angularLabel i) ^ 2) = 1

def ugsM5CharacteristicRadius (d : UGSM5AffineFlatCharacteristicDatum) : ℝ :=
  d.diamond.sourceRadius

def ugsM5PastGeneratorVelocity (d : UGSM5AffineFlatCharacteristicDatum) :
    Fin 3 → ℝ :=
  fun i => d.centreVelocity i + ugsM5CharacteristicRadius d * d.angularLabel i

def ugsM5FutureGeneratorVelocity (d : UGSM5AffineFlatCharacteristicDatum) :
    Fin 3 → ℝ :=
  fun i => d.centreVelocity i - ugsM5CharacteristicRadius d * d.angularLabel i

def ugsM5ReconstructedCentreVelocity (d : UGSM5AffineFlatCharacteristicDatum) :
    Fin 3 → ℝ :=
  fun i => (ugsM5PastGeneratorVelocity d i +
    ugsM5FutureGeneratorVelocity d i) / 2

def ugsM5ReconstructedRadialVelocity (d : UGSM5AffineFlatCharacteristicDatum) :
    Fin 3 → ℝ :=
  fun i => (ugsM5PastGeneratorVelocity d i -
    ugsM5FutureGeneratorVelocity d i) / 2

/-- The characteristic pair reconstructs the M2 cone centre componentwise. -/
theorem ugsM5_characteristic_pair_recovers_centre
    (d : UGSM5AffineFlatCharacteristicDatum) (i : Fin 3) :
    ugsM5ReconstructedCentreVelocity d i = d.centreVelocity i := by
  simp [ugsM5ReconstructedCentreVelocity, ugsM5PastGeneratorVelocity,
    ugsM5FutureGeneratorVelocity, ugsM5CharacteristicRadius]
  ring

/-- The characteristic pair reconstructs the radial vector componentwise. -/
theorem ugsM5_characteristic_pair_recovers_radial_vector
    (d : UGSM5AffineFlatCharacteristicDatum) (i : Fin 3) :
    ugsM5ReconstructedRadialVelocity d i =
      ugsM5CharacteristicRadius d * d.angularLabel i := by
  simp [ugsM5ReconstructedRadialVelocity, ugsM5PastGeneratorVelocity,
    ugsM5FutureGeneratorVelocity]
  ring

def ugsM5CornerRadius (d : UGSM5AffineFlatCharacteristicDatum) : ℝ :=
  ugsM5CharacteristicRadius d *
    (d.diamond.futureTime - d.diamond.pastTime) / 2

def ugsM5CapBoundaryRadius (d : UGSM5AffineFlatCharacteristicDatum) : ℝ :=
  ugsM5CharacteristicRadius d *
    (d.diamond.futureTime - d.diamond.pastTime) / 4

/-- The normalized null-pairing scalar in the M2 affine-flat frame. -/
def ugsM5NormalizedNullPairing (d : UGSM5AffineFlatCharacteristicDatum) : ℝ :=
  -1 - ∑ i, (d.angularLabel i) ^ 2

theorem ugsM5_original_corner_boost_normalization
    (d : UGSM5AffineFlatCharacteristicDatum) :
    ugsM5NormalizedNullPairing d = -2 := by
  simp [ugsM5NormalizedNullPairing, d.angularLabelUnit]

theorem ugsM5_corner_radius_positive
    (d : UGSM5AffineFlatCharacteristicDatum) :
    0 < ugsM5CornerRadius d := by
  dsimp [ugsM5CornerRadius, ugsM5CharacteristicRadius]
  have hT : 0 < d.diamond.futureTime - d.diamond.pastTime :=
    sub_pos.mpr d.diamond.timeOrder
  positivity

theorem ugsM5_cap_boundary_radius_positive
    (d : UGSM5AffineFlatCharacteristicDatum) :
    0 < ugsM5CapBoundaryRadius d := by
  dsimp [ugsM5CapBoundaryRadius, ugsM5CharacteristicRadius]
  have hT : 0 < d.diamond.futureTime - d.diamond.pastTime :=
    sub_pos.mpr d.diamond.timeOrder
  positivity

theorem ugsM5_cap_corner_radius_ratio
    (d : UGSM5AffineFlatCharacteristicDatum) :
    ugsM5CapBoundaryRadius d * 2 = ugsM5CornerRadius d := by
  simp [ugsM5CapBoundaryRadius, ugsM5CornerRadius]
  ring


/-- Concrete same-diamond handoff: M4 optical formulae and M5 characteristic
fields are indexed by one and the same Chapter-6 M3 datum. -/
structure UGSM45ConcreteSameM3Boundary where
  m3Diamond : UGSM3ExplicitDiamondData
  m5Characteristic : UGSM5AffineFlatCharacteristicDatum
  characteristicUsesExactM3Diamond :
    m5Characteristic.diamond = m3Diamond

def ugsM45ConcreteCornerRadius (w : UGSM45ConcreteSameM3Boundary) : ℝ :=
  ugsM5CornerRadius w.m5Characteristic

def ugsM45ConcreteCapBoundaryRadius (w : UGSM45ConcreteSameM3Boundary) : ℝ :=
  ugsM5CapBoundaryRadius w.m5Characteristic

theorem ugsM45ConcreteSameM3CornerRadius
    (w : UGSM45ConcreteSameM3Boundary) :
    ugsM45ConcreteCornerRadius w =
      w.m3Diamond.sourceRadius *
        (w.m3Diamond.futureTime - w.m3Diamond.pastTime) / 2 := by
  simp [ugsM45ConcreteCornerRadius, ugsM5CornerRadius,
    ugsM5CharacteristicRadius, w.characteristicUsesExactM3Diamond]

theorem ugsM45ConcreteSameM3CapRadius
    (w : UGSM45ConcreteSameM3Boundary) :
    ugsM45ConcreteCapBoundaryRadius w =
      w.m3Diamond.sourceRadius *
        (w.m3Diamond.futureTime - w.m3Diamond.pastTime) / 4 := by
  simp [ugsM45ConcreteCapBoundaryRadius, ugsM5CapBoundaryRadius,
    ugsM5CharacteristicRadius, w.characteristicUsesExactM3Diamond]


/-- The first two conclusions of Theorem 26.1 are the exact chapter-6
and chapter-7 projections of one already assembled M1--M5 same-source
chain. This record adds no independent M1/M2/M3/M4/M5 input. -/
structure UGSM1M5Theorem261Parts
    (SourceToken : Type*) (source : UGSLean.Source.SourceIdentity SourceToken)
    (CompleteState Geometry : Type*)
    (RegularGeometryCarrier : Set CompleteState)
    (Receipt SignatureReceipt ChildRecomputationReceipt SourceCellReceipt
      M3Receipt M4Receipt M5Receipt : Type*)
    (positiveSourceCell : SourceCellReceipt)
    (Coframe PlebanskiBranch CoframeRegularityReceipt BranchSelectionReceipt : Type*)
    (Diamond NullSheet SpacelikeCap CommonCorner EventChart D15AffineSegment
      PositiveTimeWidth Velocity : Type*)
    (ScreenMetric NullSecondFundamentalForm Expansion Shear WeylTidalMatrix
      RadiativeClock FlatClockReadout : Type*)
    (CharacteristicData CapData CornerData NullNormalData TransverseData
      InaffinityData : Type*)
    (m1Complete :
      UGSLean.M1.UGSM1CompleteSourceGeometryReceiving source CompleteState Geometry
        RegularGeometryCarrier Receipt SignatureReceipt ChildRecomputationReceipt
        SourceCellReceipt positiveSourceCell)
    (m2Complete :
      UGSLean.M2.UGSM2CompleteCoframeBranchReceiving SourceToken source
        CompleteState Geometry RegularGeometryCarrier SignatureReceipt
        ChildRecomputationReceipt Coframe PlebanskiBranch
        CoframeRegularityReceipt BranchSelectionReceipt Receipt
        m1Complete.sourceGeneratedGeometry)
    (m3 :
      UGSLean.M3.UGSM3CompleteFiniteDiamondReceiving CompleteState Diamond
        NullSheet SpacelikeCap CommonCorner EventChart D15AffineSegment
        PositiveTimeWidth M3Receipt Velocity RegularGeometryCarrier)
    (m4 :
      UGSM4OriginalTwoBranchConstruction NullSheet ScreenMetric
        NullSecondFundamentalForm Expansion Shear WeylTidalMatrix
        RadiativeClock FlatClockReadout M4Receipt)
    (m5 :
      UGSM5CompleteCharacteristicCapCornerReceiving CharacteristicData
        CapData CornerData NullNormalData TransverseData InaffinityData M5Receipt)
    (chain : UGSM1M5SameSourceReceivingChain SourceToken source
      CompleteState Geometry RegularGeometryCarrier Receipt SignatureReceipt
      ChildRecomputationReceipt SourceCellReceipt M3Receipt M4Receipt M5Receipt
      positiveSourceCell Coframe PlebanskiBranch CoframeRegularityReceipt
      BranchSelectionReceipt Diamond NullSheet SpacelikeCap CommonCorner
      EventChart D15AffineSegment PositiveTimeWidth Velocity ScreenMetric
      NullSecondFundamentalForm Expansion Shear WeylTidalMatrix RadiativeClock
      FlatClockReadout CharacteristicData CapData CornerData NullNormalData
      TransverseData InaffinityData m1Complete m2Complete m3 m4 m5) where
  originalM1M5SameSourceChain :
    UGSM1M5SameSourceReceivingChain SourceToken source CompleteState Geometry
      RegularGeometryCarrier Receipt SignatureReceipt ChildRecomputationReceipt
      SourceCellReceipt M3Receipt M4Receipt M5Receipt positiveSourceCell
      Coframe PlebanskiBranch CoframeRegularityReceipt BranchSelectionReceipt
      Diamond NullSheet SpacelikeCap CommonCorner EventChart D15AffineSegment
      PositiveTimeWidth Velocity ScreenMetric NullSecondFundamentalForm
      Expansion Shear WeylTidalMatrix RadiativeClock FlatClockReadout
      CharacteristicData CapData CornerData NullNormalData TransverseData
      InaffinityData m1Complete m2Complete m3 m4 m5 := chain
  part1Geometry :
    UGSM3Chapter6SameCarrierTheoremWitness SourceToken source CompleteState
      Geometry RegularGeometryCarrier Receipt SignatureReceipt
      ChildRecomputationReceipt SourceCellReceipt positiveSourceCell M3Receipt
      Coframe PlebanskiBranch CoframeRegularityReceipt BranchSelectionReceipt
      Diamond NullSheet SpacelikeCap CommonCorner EventChart D15AffineSegment
      PositiveTimeWidth Velocity m1Complete m2Complete m3
  part2Optics :
    UGSM4Chapter7SameCarrierTheoremWitness CompleteState Diamond NullSheet
      SpacelikeCap CommonCorner EventChart D15AffineSegment PositiveTimeWidth
      ScreenMetric NullSecondFundamentalForm Expansion Shear WeylTidalMatrix
      RadiativeClock FlatClockReadout M3Receipt M4Receipt Velocity
      RegularGeometryCarrier m3 m4
  part2CharacteristicCapCorner :
    UGSM5Chapter7SameCarrierTheoremWitness CompleteState Diamond NullSheet
      SpacelikeCap CommonCorner EventChart D15AffineSegment PositiveTimeWidth
      CharacteristicData CapData CornerData NullNormalData TransverseData
      InaffinityData ScreenMetric NullSecondFundamentalForm Expansion Shear
      WeylTidalMatrix RadiativeClock FlatClockReadout M3Receipt M4Receipt
      M5Receipt Velocity RegularGeometryCarrier m3 m4 m5

/-- Project the two original same-carrier chapter witnesses from the single
M1--M5 chain without reconstructing any theorem input. -/
def ugsM1M5Theorem261PartsOfSameSourceChain
    (SourceToken : Type*) (source : UGSLean.Source.SourceIdentity SourceToken)
    (CompleteState Geometry : Type*)
    (RegularGeometryCarrier : Set CompleteState)
    (Receipt SignatureReceipt ChildRecomputationReceipt SourceCellReceipt
      M3Receipt M4Receipt M5Receipt : Type*)
    (positiveSourceCell : SourceCellReceipt)
    (Coframe PlebanskiBranch CoframeRegularityReceipt BranchSelectionReceipt : Type*)
    (Diamond NullSheet SpacelikeCap CommonCorner EventChart D15AffineSegment
      PositiveTimeWidth Velocity : Type*)
    (ScreenMetric NullSecondFundamentalForm Expansion Shear WeylTidalMatrix
      RadiativeClock FlatClockReadout : Type*)
    (CharacteristicData CapData CornerData NullNormalData TransverseData
      InaffinityData : Type*)
    (m1Complete :
      UGSLean.M1.UGSM1CompleteSourceGeometryReceiving source CompleteState Geometry
        RegularGeometryCarrier Receipt SignatureReceipt ChildRecomputationReceipt
        SourceCellReceipt positiveSourceCell)
    (m2Complete :
      UGSLean.M2.UGSM2CompleteCoframeBranchReceiving SourceToken source
        CompleteState Geometry RegularGeometryCarrier SignatureReceipt
        ChildRecomputationReceipt Coframe PlebanskiBranch
        CoframeRegularityReceipt BranchSelectionReceipt Receipt
        m1Complete.sourceGeneratedGeometry)
    (m3 :
      UGSLean.M3.UGSM3CompleteFiniteDiamondReceiving CompleteState Diamond
        NullSheet SpacelikeCap CommonCorner EventChart D15AffineSegment
        PositiveTimeWidth M3Receipt Velocity RegularGeometryCarrier)
    (m4 :
      UGSM4OriginalTwoBranchConstruction NullSheet ScreenMetric
        NullSecondFundamentalForm Expansion Shear WeylTidalMatrix
        RadiativeClock FlatClockReadout M4Receipt)
    (m5 :
      UGSM5CompleteCharacteristicCapCornerReceiving CharacteristicData
        CapData CornerData NullNormalData TransverseData InaffinityData M5Receipt)
    (chain : UGSM1M5SameSourceReceivingChain SourceToken source
      CompleteState Geometry RegularGeometryCarrier Receipt SignatureReceipt
      ChildRecomputationReceipt SourceCellReceipt M3Receipt M4Receipt M5Receipt
      positiveSourceCell Coframe PlebanskiBranch CoframeRegularityReceipt
      BranchSelectionReceipt Diamond NullSheet SpacelikeCap CommonCorner
      EventChart D15AffineSegment PositiveTimeWidth Velocity ScreenMetric
      NullSecondFundamentalForm Expansion Shear WeylTidalMatrix RadiativeClock
      FlatClockReadout CharacteristicData CapData CornerData NullNormalData
      TransverseData InaffinityData m1Complete m2Complete m3 m4 m5) :
    UGSM1M5Theorem261Parts SourceToken source CompleteState Geometry
      RegularGeometryCarrier Receipt SignatureReceipt ChildRecomputationReceipt
      SourceCellReceipt M3Receipt M4Receipt M5Receipt positiveSourceCell
      Coframe PlebanskiBranch CoframeRegularityReceipt BranchSelectionReceipt
      Diamond NullSheet SpacelikeCap CommonCorner EventChart D15AffineSegment
      PositiveTimeWidth Velocity ScreenMetric NullSecondFundamentalForm
      Expansion Shear WeylTidalMatrix RadiativeClock FlatClockReadout
      CharacteristicData CapData CornerData NullNormalData TransverseData
      InaffinityData m1Complete m2Complete m3 m4 m5 chain :=
  { part1Geometry := chain.chapter6M1M2M3
    part2Optics := chain.chapter7M4
    part2CharacteristicCapCorner := chain.chapter7M5 }


end UGSLean.M5
