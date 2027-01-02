import UGSLean.M5
import UGSLean.M7
import UGSLean.M8
import UGSLean.M9M10Unified
import UGSLean.M12

/-!
# Theorem 26.1 — five-part original-receiving synthesis

This is the assembly layer for the five conclusions of Theorem 26.1. Each
slot is occupied by the original typed receiving object from its chapter:
the first two parts are projected from the one M1--M5 same-source chain;
the remaining parts are the original M6--M7, M8--M10, and M11--M12
same-source receivers.

The assembly itself introduces no new physical hypothesis, no second
source identity, no reproof of M1--M7 or M11--M12, and no generic Prop
placeholder. It is deliberately distinct from claiming that all five
original input objects have already been instantiated in the repository.
-/

namespace UGSLean.Theorem261

open UGSLean.Source
open UGSLean.M5
open UGSLean.M7
open UGSLean.M8
open UGSLean.M12
open UGSLean.M9M10Unified

/-- The five original realization outputs named in Theorem 26.1.
The first two outputs are projections from one source-indexed M1--M5
same-source package; the final three are source-indexed original receiving
objects for M6--M7, M8--M10, and M11--M12. -/
structure UGSTheorem261FivePartSynthesis
    (SourceToken : Type*)
    (source : SourceIdentity SourceToken)
    (Part12 Part1 Part2 Part3 Part4 Part5 :
      SourceIdentity SourceToken → Type*)
    (part1Of : Part12 source → Part1 source)
    (part2Of : Part12 source → Part2 source) where
  originalM1M5SameSourcePackage : Part12 source
  part1GeometryAndCausalDiamonds : Part1 source :=
    part1Of originalM1M5SameSourcePackage
  part2OpticsAndCharacteristicCapCorner : Part2 source :=
    part2Of originalM1M5SameSourcePackage
  part3BoundaryPhaseSpaceAndNewtonCoupling : Part3 source
  part4AmplitudeHilbertAndIndependentFactorization : Part4 source
  part5PhysicalTimeAndSpectralStructure : Part5 source

/-- Assemble the five conclusions while retaining the exact M1--M5 package
from which parts 1 and 2 are projected. The caller cannot substitute
independent part-1 or part-2 values unrelated to that chain. -/
def ugsTheorem261FivePartSynthesisOfOriginalReceivings
    {SourceToken : Type*}
    (source : SourceIdentity SourceToken)
    {Part12 Part1 Part2 Part3 Part4 Part5 :
      SourceIdentity SourceToken → Type*}
    {part1Of : Part12 source → Part1 source}
    {part2Of : Part12 source → Part2 source}
    (originalM1M5SameSourcePackage : Part12 source)
    (part3 : Part3 source)
    (part4 : Part4 source)
    (part5 : Part5 source) :
    UGSTheorem261FivePartSynthesis SourceToken Part12 Part1 Part2 Part3
      Part4 Part5 part1Of part2Of source :=
  { originalM1M5SameSourcePackage := originalM1M5SameSourcePackage
    part3BoundaryPhaseSpaceAndNewtonCoupling := part3
    part4AmplitudeHilbertAndIndependentFactorization := part4
    part5PhysicalTimeAndSpectralStructure := part5 }

/-- Project the first two Theorem 26.1 outputs from the original single
M1--M5 chain. In particular, M4 and M5 are not allowed to use a different
M3 diamond or event chart. -/
def ugsTheorem261FirstTwoPartsOfM1M5Chain
    (SourceToken : Type*) (source : SourceIdentity SourceToken)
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
      UGSLean.M4.UGSM4OriginalTwoBranchConstruction NullSheet ScreenMetric
        NullSecondFundamentalForm Expansion Shear WeylTidalMatrix
        RadiativeClock FlatClockReadout M4Receipt)
    (m5 :
      UGSLean.M5.UGSM5CompleteCharacteristicCapCornerReceiving CharacteristicData
        CapData CornerData NullNormalData TransverseData InaffinityData M5Receipt)
    (chain :
      UGSM1M5SameSourceReceivingChain SourceToken source CompleteState Geometry
        RegularGeometryCarrier Receipt SignatureReceipt ChildRecomputationReceipt
        SourceCellReceipt M3Receipt M4Receipt M5Receipt positiveSourceCell
        Coframe PlebanskiBranch CoframeRegularityReceipt BranchSelectionReceipt
        Diamond NullSheet SpacelikeCap CommonCorner EventChart D15AffineSegment
        PositiveTimeWidth Velocity ScreenMetric NullSecondFundamentalForm
        Expansion Shear WeylTidalMatrix RadiativeClock FlatClockReadout
        CharacteristicData CapData CornerData NullNormalData TransverseData
        InaffinityData m1Complete m2Complete m3 m4 m5) :
    UGSM1M5Theorem261Parts SourceToken source CompleteState Geometry
      RegularGeometryCarrier Receipt SignatureReceipt ChildRecomputationReceipt
      SourceCellReceipt M3Receipt M4Receipt M5Receipt positiveSourceCell
      Coframe PlebanskiBranch CoframeRegularityReceipt BranchSelectionReceipt
      Diamond NullSheet SpacelikeCap CommonCorner EventChart D15AffineSegment
      PositiveTimeWidth Velocity ScreenMetric NullSecondFundamentalForm
      Expansion Shear WeylTidalMatrix RadiativeClock FlatClockReadout
      CharacteristicData CapData CornerData NullNormalData TransverseData
      InaffinityData m1Complete m2Complete m3 m4 m5 chain :=
  ugsM1M5Theorem261PartsOfSameSourceChain
    SourceToken source CompleteState Geometry RegularGeometryCarrier
    Receipt SignatureReceipt ChildRecomputationReceipt SourceCellReceipt
    M3Receipt M4Receipt M5Receipt positiveSourceCell Coframe PlebanskiBranch
    CoframeRegularityReceipt BranchSelectionReceipt Diamond NullSheet
    SpacelikeCap CommonCorner EventChart D15AffineSegment PositiveTimeWidth
    Velocity ScreenMetric NullSecondFundamentalForm Expansion Shear
    WeylTidalMatrix RadiativeClock FlatClockReadout CharacteristicData CapData
    CornerData NullNormalData TransverseData InaffinityData m1Complete
    m2Complete m3 m4 m5 chain

end UGSLean.Theorem261
