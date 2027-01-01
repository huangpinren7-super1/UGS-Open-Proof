import UGSLean.MInterfaces
import UGSLean.A0
import Mathlib.MeasureTheory.Measure.Map
import Mathlib.MeasureTheory.Measure.Restrict

/-!
# M1 — original A0 positive velocity cell and LC-02 statewise geometry
AnTT port: UGS-Rattle/antt/src/M1.antt
The A0 seed, Borel selector, regular-carrier scope and child recomputation
receipts remain separate inputs to the M1 interface.
-/

open MeasureTheory
open scoped ENNReal

namespace UGSLean.M1

open UGSLean.Source UGSLean.MInterfaces UGSLean.A0

universe uS uV uB uO uSeg uR uA0 uDatum uMark uDens uX uG uSig uVac uCell uT

/-- Positive-mass source cell in the original A0 mother law, with one
primitive owner, its actual affine segment and the same source-velocity
pushforward. -/
structure UGSM1OriginalA0PositiveVelocityCell
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (A0Space A0Datum : Type uA0) (A0Mark : Type uMark)
    (A0Density : Type uDens)
    (a0Density : A0Datum → A0Density)
    (a0GrandCanonicalMeasure : A0Datum → Measure A0Space)
    (Velocity : Type uV) (ClosedVelocityBall : Type uB)
    (PrimitiveOwner : Type uO) (AffineSegment : Type uSeg)
    (Receipt : Type uR)
    (primitiveSource : A0Datum) (sourceCell : Set A0Space)
    (sourceVelocityReadout : A0Space → Velocity)
    (velocityBall : ClosedVelocityBall)
    [MeasurableSpace A0Space] [MeasurableSpace Velocity] where
  motherMeasure : Measure A0Space
  motherMeasureIsOriginalA0Law :
    motherMeasure = a0GrandCanonicalMeasure primitiveSource
  sourceCellMeasurableReceipt : Receipt
  sourceCellHasPositiveOriginalMassReceipt : Receipt
  sourceCellContainsOpenVelocityBallReceipt : Receipt
  originalDensityLowerBoundReceipt : Receipt
  onePrimitiveOwner : PrimitiveOwner
  actualD15AffineSegment : AffineSegment
  sourceVelocityReadoutIsActualSuccessorMarkMap : Receipt
  sourceVelocityReadoutMeasurable : Measurable sourceVelocityReadout
  velocityPushforward : Measure Velocity
  velocityPushforwardIsSameA0SourceRestriction :
    velocityPushforward =
      Measure.map sourceVelocityReadout (Measure.restrict motherMeasure sourceCell)
  selectedVelocityBallIsExactClosedBallSupport : Receipt
  sourceCellSeedNotPromotedToAllSourceStrata : Receipt
  originalDenominatorAndComplementMassRetained : Receipt


/-- M1 positive-velocity seed specialized to the actual A0 original
grand-canonical source measure and primitive density. -/
abbrev UGSM1OriginalA0PositiveVelocityCellOfA0
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (epsilon : ℝ≥0) (primitiveSource : A0OriginalSourceDatum)
    (PrimitiveOwner : Type uO) (AffineSegment : Type uSeg)
    (Receipt : Type uR) (sourceCell : Set A0GrandCanonicalSpace)
    (sourceVelocityReadout : A0GrandCanonicalSpace → A0Velocity)
    (velocityBall : Set A0Velocity) :=
  UGSM1OriginalA0PositiveVelocityCell SourceToken source
    A0GrandCanonicalSpace A0OriginalSourceDatum A0Mark
    (A0Mark → ℝ≥0∞)
    (fun datum => datum.density)
    (fun datum => a0OriginalGrandCanonicalMeasure epsilon datum)
    A0Velocity (Set A0Velocity) PrimitiveOwner AffineSegment Receipt
    primitiveSource sourceCell sourceVelocityReadout velocityBall

/-- LC-02 countable rational selector gives a Borel statewise geometry
readout only on the declared regular carrier. -/
structure UGSM1LC02BorelStatewiseReadout
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (CompleteState Geometry : Type uX)
    (RegularGeometryCarrier : Set CompleteState)
    (Receipt : Type uR) (SignatureReceipt : Type uSig)
    (ChildRecomputationReceipt : Type uVac)
    (SourceCellReceipt : Type uCell)
    (positiveSourceCell : SourceCellReceipt)
    [MeasurableSpace CompleteState] [MeasurableSpace Geometry]
    [MeasurableSpace {state : CompleteState // state ∈ RegularGeometryCarrier}] where
  sourceIdentity : CompleteState → SourceIdentity SourceToken
  sourceIdentityIsPreserved : ∀ state, sourceIdentity state = source
  statewiseGeometry :
    (state : CompleteState) → state ∈ RegularGeometryCarrier → Geometry
  lc02CountableRationalSupportSelectorIsBorel : Receipt
  selectorUsesActualStatewiseVelocityPushforward : Receipt
  selectedConeIsSourceNativeFutureCone :
    ∀ state (h : state ∈ RegularGeometryCarrier), Receipt
  statewiseGeometryMeasurable :
    Measurable (fun pair : {state : CompleteState // state ∈ RegularGeometryCarrier} =>
      statewiseGeometry pair.1 pair.2)
  lorentzianSignatureIsOriginalSourceReadout :
    ∀ state (h : state ∈ RegularGeometryCarrier), SignatureReceipt
  affineStraighteningChartIsSourceChart : Receipt
  constantMinkowskiPullbackIdentity : Receipt
  flatBranchRicciFlatReceipt : ∀ state, state ∈ RegularGeometryCarrier → Receipt
  childStateRecomputesOwnSupportMetricAndCone :
    ∀ parent child, child ∈ RegularGeometryCarrier → ChildRecomputationReceipt
  sourceOwnerHistoryDenominatorRNAndTypedResidualsPreserved : Receipt

/-- Build the compact M1 source-generated geometry interface directly from
the LC-02 statewise readout and its original A0 positive-cell receipt. -/
def ugsM1InterfaceOfLC02
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (CompleteState Geometry : Type uX)
    (RegularGeometryCarrier : Set CompleteState)
    (Receipt : Type uR) (SignatureReceipt : Type uSig)
    (ChildRecomputationReceipt : Type uVac)
    (SourceCellReceipt : Type uCell)
    (positiveSourceCell : SourceCellReceipt)
    [MeasurableSpace CompleteState] [MeasurableSpace Geometry]
    [MeasurableSpace {state : CompleteState // state ∈ RegularGeometryCarrier}]
    (readout : UGSM1LC02BorelStatewiseReadout SourceToken source
      CompleteState Geometry RegularGeometryCarrier Receipt SignatureReceipt
      ChildRecomputationReceipt SourceCellReceipt positiveSourceCell) :
    UGSM1SourceGeneratedLorentzianGeometry source CompleteState Geometry
      RegularGeometryCarrier Receipt SignatureReceipt ChildRecomputationReceipt :=
  { sourceIdentity := readout.sourceIdentity
    metricReadout := readout.statewiseGeometry
    metricReadoutMeasurable := readout.statewiseGeometryMeasurable
    sourceIdentityIsPreserved := readout.sourceIdentityIsPreserved
    lorentzianSignatureReceipt := readout.lorentzianSignatureIsOriginalSourceReadout
    sourceVacuumEquationReceipt := readout.flatBranchRicciFlatReceipt
    completeChildRecomputation := readout.childStateRecomputesOwnSupportMetricAndCone }

/-- Complete M1 receiving object retains both the LC-02 readout and its
positive original-A0 source-cell witness. -/
structure UGSM1CompleteSourceGeometryReceiving
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (CompleteState Geometry : Type uX)
    (RegularGeometryCarrier : Set CompleteState)
    (Receipt : Type uR) (SignatureReceipt : Type uSig)
    (ChildRecomputationReceipt : Type uVac)
    (SourceCellReceipt : Type uCell)
    (positiveSourceCell : SourceCellReceipt)
    [MeasurableSpace CompleteState] [MeasurableSpace Geometry]
    [MeasurableSpace {state : CompleteState // state ∈ RegularGeometryCarrier}] where
  originalA0PositiveSourceCell : SourceCellReceipt
  lc02StatewiseReadout :
    UGSM1LC02BorelStatewiseReadout SourceToken source CompleteState Geometry
      RegularGeometryCarrier Receipt SignatureReceipt ChildRecomputationReceipt
      SourceCellReceipt positiveSourceCell
  sourceGeneratedGeometry :
    UGSM1SourceGeneratedLorentzianGeometry source CompleteState Geometry
      RegularGeometryCarrier Receipt SignatureReceipt ChildRecomputationReceipt

def ugsM1CompleteReceivingOfLC02
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (CompleteState Geometry : Type uX)
    (RegularGeometryCarrier : Set CompleteState)
    (Receipt : Type uR) (SignatureReceipt : Type uSig)
    (ChildRecomputationReceipt : Type uVac)
    (SourceCellReceipt : Type uCell)
    (positiveSourceCell : SourceCellReceipt)
    [MeasurableSpace CompleteState] [MeasurableSpace Geometry]
    [MeasurableSpace {state : CompleteState // state ∈ RegularGeometryCarrier}]
    (readout : UGSM1LC02BorelStatewiseReadout SourceToken source
      CompleteState Geometry RegularGeometryCarrier Receipt SignatureReceipt
      ChildRecomputationReceipt SourceCellReceipt positiveSourceCell) :
    UGSM1CompleteSourceGeometryReceiving SourceToken source CompleteState Geometry
      RegularGeometryCarrier Receipt SignatureReceipt ChildRecomputationReceipt
      SourceCellReceipt positiveSourceCell :=
  { originalA0PositiveSourceCell := positiveSourceCell
    lc02StatewiseReadout := readout
    sourceGeneratedGeometry :=
      ugsM1InterfaceOfLC02 SourceToken source CompleteState Geometry
        RegularGeometryCarrier Receipt SignatureReceipt ChildRecomputationReceipt
        SourceCellReceipt positiveSourceCell readout }

/-- Chapter-6 metric pullback witness on the exact regular-carrier state. -/
structure UGSM1Chapter6MetricPullbackWitness
    (Geometry Tangent FlatCoordinate : Type*)
    (metricQuadratic : Geometry → Tangent → ℝ)
    (straightenedCoordinates : Geometry → Tangent → FlatCoordinate)
    (constantMinkowskiQuadratic : FlatCoordinate → ℝ) where
  metricPullbackIdentity :
    ∀ geometry tangent,
      metricQuadratic geometry tangent =
        constantMinkowskiQuadratic (straightenedCoordinates geometry tangent)

/-- Future-cone identity is attached to the same statewise geometry value. -/
structure UGSM1Chapter6FutureConeWitness
    (Geometry Tangent : Type*)
    (futureCone sourceNativeCone : Geometry → Set Tangent) where
  futureConeIsSourceNative :
    ∀ geometry, futureCone geometry = sourceNativeCone geometry


/-! ## Chapter 6: concrete A0 one-owner source-cell readout

The following carrier removes the generic Receipt parameter from the
positive-mass part of M1.  The source measure is the primitive marginal
of the same A0 datum; the velocity map is the actual velocity coordinate
of its primitive mark.  The exact-support identity is stated on that
unrenormalized restriction. -/

/-- Concrete A0 source cell with an exact velocity-support readout. -/
structure UGSM1A0ConcretePositiveVelocityCell
    (source : A0OriginalSourceDatum) where
  sourceCell : Set A0Mark
  sourceCellMeasurable : MeasurableSet sourceCell
  sourceCellDensityMassPositive :
    0 < ∫⁻ z in sourceCell, source.density z ∂a0MarkVolume
  velocityBall : Set A0Velocity
  actualVelocityPushforward :
    Measure.map Prod.snd
      (Measure.restrict
        (a0OriginalPrimitiveMarkMeasure source : Measure A0Mark)
        sourceCell)
  exactVelocitySupport :
    actualVelocityPushforward.support = velocityBall

/-- The selected source cell has strictly positive mass under the
original A0 primitive marginal, not under a newly normalized cell law. -/
theorem ugsM1A0ConcreteCell_has_positive_original_mass
    (source : A0OriginalSourceDatum)
    (cell : UGSM1A0ConcretePositiveVelocityCell source) :
    0 < (a0OriginalPrimitiveMarkMeasure source : Measure A0Mark)
      cell.sourceCell := by
  rw [a0PrimitiveMarkMeasure_apply source.density source.density_h1
    cell.sourceCellMeasurable]
  exact cell.sourceCellDensityMassPositive

/-- The velocity law is exactly the pushforward of the original A0
primitive source restricted to the selected cell. -/
theorem ugsM1A0ConcreteVelocityLaw_is_source_restriction
    (source : A0OriginalSourceDatum)
    (cell : UGSM1A0ConcretePositiveVelocityCell source) :
    cell.actualVelocityPushforward =
      Measure.map Prod.snd
        (Measure.restrict
          (a0OriginalPrimitiveMarkMeasure source : Measure A0Mark)
          cell.sourceCell) :=
  rfl

/-- The exact support is therefore a property of the actual source
velocity marginal; no Gaussian envelope or independent velocity draw
is substituted. -/
theorem ugsM1A0ConcreteVelocitySupport
    (source : A0OriginalSourceDatum)
    (cell : UGSM1A0ConcretePositiveVelocityCell source) :
    cell.actualVelocityPushforward.support = cell.velocityBall :=
  cell.exactVelocitySupport

end UGSLean.M1
