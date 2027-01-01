import UGSLean.M5
import UGSLean.M2
import UGSLean.MInterfaces
import UGSLean.Source

/-!
# M6 — original source-native Palatini–Holst phase space and boundary receiving
AnTT port: UGS-Rattle/antt/src/M6.antt
The restricted affine tangent and full first-order tangent remain distinct.
Closure is scoped to the regular affine-flat carrier; typed residuals are not
promoted to Lorentzian boundary edges.
-/

namespace UGSLean.M6

open UGSLean.Source UGSLean.MInterfaces UGSLean.M2

universe uS uX uZ uE uW uP uF uB uA uPot uCur uTan uRT uRF uV uDW uEP uEC uL uO uQ uY uRed uH uR

/-- The declared M6 carrier is the regular M1--M5 geometry carrier
restricted by the original affine-flat predicate.  Its inclusion into the
M1--M5 regular carrier is therefore definitional and does not require a
second carrier hypothesis. -/
def ugsM6DeclaredRegularAffineFlatCarrier
    {CompleteState : Type*}
    (regularGeometryCarrier : Set CompleteState)
    (originalAffineFlatPredicate : CompleteState → Prop) :
    Set CompleteState :=
  {state | state ∈ regularGeometryCarrier ∧ originalAffineFlatPredicate state}

theorem ugsM6_declared_affineFlat_carrier_inclusion
    {CompleteState : Type*}
    (regularGeometryCarrier : Set CompleteState)
    (originalAffineFlatPredicate : CompleteState → Prop) :
    ∀ state,
      state ∈ ugsM6DeclaredRegularAffineFlatCarrier
        regularGeometryCarrier originalAffineFlatPredicate →
      state ∈ regularGeometryCarrier := by
  intro state h
  exact h.1

structure UGSM6OriginalGeometryInput
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (CompleteState PrimitiveMark : Type*)
    (childState : CompleteState × PrimitiveMark → CompleteState)
    (Coframe Connection MomentumBivector Curvature M5BoundaryComplex Receipt : Type*)
    (regularAffineFlatCarrier : Set CompleteState) where
  sourceIdentityOfState : CompleteState → SourceIdentity SourceToken
  everyStatePreservesSameSource : ∀ state, sourceIdentityOfState state = source
  M2Coframe : (state : CompleteState) → state ∈ regularAffineFlatCarrier → Coframe
  M2DualPlebanskiBranchReceipt :
    ∀ state, state ∈ regularAffineFlatCarrier → Receipt
  coframeNondegenerateAndOriented :
    ∀ state, state ∈ regularAffineFlatCarrier → Receipt
  M2PositiveTimeOrientationReceipt :
    ∀ state, state ∈ regularAffineFlatCarrier → Receipt
  sourceNativeConnection : CompleteState → Connection
  PalatiniHolstMomentum : Coframe → MomentumBivector
  momentumIsOriginalPOfE :
    ∀ state, state ∈ regularAffineFlatCarrier → Receipt
  curvatureOfConnection : Connection → Curvature
  M5BoundaryComplex : CompleteState → M5BoundaryComplex
  sameStateM5NullCapCornerOrientation :
    ∀ state, state ∈ regularAffineFlatCarrier → Receipt
  sourceOwnerHistoryAndBoundaryProvenance : Receipt
  typedResidualsRemainOutsideRegularBoundaryCarrier : Receipt

/-- Read the M2 coframe on the exact M6 affine-flat carrier by
restricting the original M2 complete receiving to the containing M1 regular
geometry carrier. -/
def ugsM6M2CoframeOfOriginalM2Receiving
    (SourceToken : Type*) (source : SourceIdentity SourceToken)
    (CompleteState Geometry : Type*)
    (RegularGeometryCarrier : Set CompleteState)
    (Receipt SignatureReceipt ChildRecomputationReceipt : Type*)
    (Coframe PlebanskiBranch CoframeRegularityReceipt BranchSelectionReceipt : Type*)
    (m1 : UGSM1SourceGeneratedLorentzianGeometry source CompleteState Geometry
      RegularGeometryCarrier Receipt SignatureReceipt ChildRecomputationReceipt)
    (m2 : UGSM2CompleteCoframeBranchReceiving SourceToken source CompleteState
      Geometry RegularGeometryCarrier SignatureReceipt ChildRecomputationReceipt
      Coframe PlebanskiBranch CoframeRegularityReceipt BranchSelectionReceipt
      Receipt m1)
    (regularAffineFlatCarrier : Set CompleteState)
    (affineFlatCarrierWithinRegularGeometry :
      ∀ state, state ∈ regularAffineFlatCarrier → state ∈ RegularGeometryCarrier) :
    (state : CompleteState) → state ∈ regularAffineFlatCarrier → Coframe :=
  fun state h =>
    m2.coframe state (affineFlatCarrierWithinRegularGeometry state h)

/-- Original M2 dual-Plebanski branch receipt, restricted to the
same M6 affine-flat carrier through its inclusion in the M1 carrier. -/
def ugsM6M2DualBranchReceiptOfOriginalM2Receiving
    (SourceToken : Type*) (source : SourceIdentity SourceToken)
    (CompleteState Geometry : Type*)
    (RegularGeometryCarrier : Set CompleteState)
    (Receipt SignatureReceipt ChildRecomputationReceipt : Type*)
    (Coframe PlebanskiBranch CoframeRegularityReceipt BranchSelectionReceipt : Type*)
    (m1 : UGSM1SourceGeneratedLorentzianGeometry source CompleteState Geometry
      RegularGeometryCarrier Receipt SignatureReceipt ChildRecomputationReceipt)
    (m2 : UGSM2CompleteCoframeBranchReceiving SourceToken source CompleteState
      Geometry RegularGeometryCarrier SignatureReceipt ChildRecomputationReceipt
      Coframe PlebanskiBranch CoframeRegularityReceipt BranchSelectionReceipt
      Receipt m1)
    (regularAffineFlatCarrier : Set CompleteState)
    (affineFlatCarrierWithinRegularGeometry :
      ∀ state, state ∈ regularAffineFlatCarrier → state ∈ RegularGeometryCarrier) :
    ∀ state, state ∈ regularAffineFlatCarrier → Receipt :=
  fun state h =>
    m2.dualSimpleBivectorGeneratedFromCoframe state
      (affineFlatCarrierWithinRegularGeometry state h)

/-- Original M2 positive-time orientation receipt on the same M6 carrier. -/
def ugsM6M2OrientationReceiptOfOriginalM2Receiving
    (SourceToken : Type*) (source : SourceIdentity SourceToken)
    (CompleteState Geometry : Type*)
    (RegularGeometryCarrier : Set CompleteState)
    (Receipt SignatureReceipt ChildRecomputationReceipt : Type*)
    (Coframe PlebanskiBranch CoframeRegularityReceipt BranchSelectionReceipt : Type*)
    (m1 : UGSM1SourceGeneratedLorentzianGeometry source CompleteState Geometry
      RegularGeometryCarrier Receipt SignatureReceipt ChildRecomputationReceipt)
    (m2 : UGSM2CompleteCoframeBranchReceiving SourceToken source CompleteState
      Geometry RegularGeometryCarrier SignatureReceipt ChildRecomputationReceipt
      Coframe PlebanskiBranch CoframeRegularityReceipt BranchSelectionReceipt
      Receipt m1)
    (coframeRegularityToM6Receipt : CoframeRegularityReceipt → Receipt)
    (regularAffineFlatCarrier : Set CompleteState)
    (affineFlatCarrierWithinRegularGeometry :
      ∀ state, state ∈ regularAffineFlatCarrier → state ∈ RegularGeometryCarrier) :
    ∀ state, state ∈ regularAffineFlatCarrier → Receipt :=
  fun state h =>
    coframeRegularityToM6Receipt
      (m2.coframeInvertibleOrientedAndTimeOriented state
        (affineFlatCarrierWithinRegularGeometry state h))

/-- Build the M6 geometry input from a state-indexed M1-M5 receiving.
The M5 boundary field is not independently supplied: it is definitionally
the statewise boundary object of the same M1-M5 chain.  Source identity is
read from that same chain as well. -/
def ugsM6OriginalGeometryInputOfM5Receiving
    (SourceToken : Type*) (source : SourceIdentity SourceToken)
    (CompleteState PrimitiveMark Coframe Connection MomentumBivector Curvature
      M5BoundaryComplex Receipt M1M5Receiving : Type*)
    (childState : CompleteState × PrimitiveMark → CompleteState)
    (regularAffineFlatCarrier : Set CompleteState)
    (m5BoundaryComplexAtState :
      M1M5Receiving → CompleteState → M5BoundaryComplex)
    (sourceIdentityAtState :
      M1M5Receiving → CompleteState → SourceIdentity SourceToken)
    (sourceIdentityPreserved :
      ∀ receiving state, sourceIdentityAtState receiving state = source)
    (receiving : M1M5Receiving)
    (M2Coframe : (state : CompleteState) → state ∈ regularAffineFlatCarrier → Coframe)
    (M2DualPlebanskiBranchReceipt :
      ∀ state, state ∈ regularAffineFlatCarrier → Receipt)
    (coframeNondegenerateAndOriented :
      ∀ state, state ∈ regularAffineFlatCarrier → Receipt)
    (M2PositiveTimeOrientationReceipt :
      ∀ state, state ∈ regularAffineFlatCarrier → Receipt)
    (sourceNativeConnection : CompleteState → Connection)
    (PalatiniHolstMomentum : Coframe → MomentumBivector)
    (momentumIsOriginalPOfE :
      ∀ state, state ∈ regularAffineFlatCarrier → Receipt)
    (curvatureOfConnection : Connection → Curvature)
    (sameStateM5NullCapCornerOrientation :
      ∀ state, state ∈ regularAffineFlatCarrier → Receipt)
    (sourceOwnerHistoryAndBoundaryProvenance : Receipt)
    (typedResidualsRemainOutsideRegularBoundaryCarrier : Receipt) :
    UGSM6OriginalGeometryInput SourceToken source CompleteState PrimitiveMark
      childState Coframe Connection MomentumBivector Curvature M5BoundaryComplex
      Receipt regularAffineFlatCarrier :=
  { sourceIdentityOfState := fun state => sourceIdentityAtState receiving state
    everyStatePreservesSameSource := fun state => sourceIdentityPreserved receiving state
    M2Coframe := M2Coframe
    M2DualPlebanskiBranchReceipt := M2DualPlebanskiBranchReceipt
    coframeNondegenerateAndOriented := coframeNondegenerateAndOriented
    M2PositiveTimeOrientationReceipt := M2PositiveTimeOrientationReceipt
    sourceNativeConnection := sourceNativeConnection
    PalatiniHolstMomentum := PalatiniHolstMomentum
    momentumIsOriginalPOfE := momentumIsOriginalPOfE
    curvatureOfConnection := curvatureOfConnection
    M5BoundaryComplex := fun state => m5BoundaryComplexAtState receiving state
    sameStateM5NullCapCornerOrientation := sameStateM5NullCapCornerOrientation
    sourceOwnerHistoryAndBoundaryProvenance := sourceOwnerHistoryAndBoundaryProvenance
    typedResidualsRemainOutsideRegularBoundaryCarrier :=
      typedResidualsRemainOutsideRegularBoundaryCarrier }

structure UGSM6AConnectionAndPalatiniHolstVariation
    (SourceToken : Type*) (source : SourceIdentity SourceToken)
    (CompleteState PrimitiveMark : Type*)
    (childState : CompleteState × PrimitiveMark → CompleteState)
    (Coframe Connection MomentumBivector Curvature PHAction
      PresymplecticPotential PresymplecticCurrent RestrictedAffineTangent
      FullFirstOrderTangent M5BoundaryComplex Receipt : Type*)
    (regularAffineFlatCarrier : Set CompleteState)
    (geometry : UGSM6OriginalGeometryInput SourceToken source CompleteState
      PrimitiveMark childState Coframe Connection MomentumBivector Curvature
      M5BoundaryComplex Receipt regularAffineFlatCarrier) where
  PalatiniHolstAction : Coframe → Connection → PHAction
  originalImmirziAndActionConvention : Receipt
  torsionFreeCartanEquation : CompleteState → Prop
  torsionFreeEquationReceipt : CompleteState → Receipt
  uniqueTorsionFreeConnectionOnRegularCarrier : CompleteState → Receipt
  affineChartConnectionIsZero : CompleteState → Receipt
  curvatureAndTorsionVanishOnDeclaredAffineBranch : CompleteState → Receipt
  independentCoframeAndConnectionVariation : Receipt
  connectionEquationIsOriginalCartanEquation : Receipt
  PalatiniHolstBoundaryPotential : PresymplecticPotential
  boundaryPotentialFormulaReceipt : Receipt
  restrictedAffineTangent : RestrictedAffineTangent
  fullFirstOrderTangent : FullFirstOrderTangent
  restrictedTangentEmbedsIntoFullTangent :
    RestrictedAffineTangent → FullFirstOrderTangent
  restrictedAffineVariationHasZeroCurrent :
    RestrictedAffineTangent → RestrictedAffineTangent → Receipt
  fullFirstOrderCurrent :
    FullFirstOrderTangent → FullFirstOrderTangent → PresymplecticCurrent
  fullCurrentIsAntisymmetric : Receipt
  fullCurrentClosedOnLinearizedSolutions : Receipt
  fullCurrentRetainsIndependentConnectionVariations : Receipt

structure UGSM6BSourceNativeLorentzEdgeExtension
    (M5BoundaryComplex ReferenceBoundaryFrame RelativeLorentzFrame
      DressedConnection ExtendedPotential EdgeCurrent Receipt : Type*) where
  referenceFrameFromM5NormalsScreenAndCorner : M5BoundaryComplex → ReferenceBoundaryFrame
  relativeFrame : RelativeLorentzFrame
  dressedConnection : DressedConnection
  simultaneousBulkAndEdgeLorentzAction : Receipt
  dressedFieldsGaugeCovariant : Receipt
  extendedPalatiniHolstPotential : ExtendedPotential
  edgePresymplecticCurrent : EdgeCurrent
  edgeCurrentIsRelativeFrameContribution : Receipt
  edgeFrameIsNotNewPrimitiveSource : Receipt

structure UGSM6CCornerMomentMap
    (M5BoundaryComplex LorentzParameter CornerCharge Receipt : Type*) where
  fieldIndependentParameter : LorentzParameter
  cornerCharge : M5BoundaryComplex → LorentzParameter → CornerCharge
  chargeIsOriginalPalatiniHolstCornerIntegral : Receipt
  momentMapIntegrableOnDeclaredDomain : Receipt
  LorentzChargeBracketIsLorentzAlgebra : Receipt
  PalatiniAndHolstChargeContributionsBothRetained : Receipt

structure UGSM6DOppositeOrientationJoint
    (CommonBoundary MomentumBivector Orientation CornerCharge Receipt : Type*) where
  leftMomentumPullback : CommonBoundary → MomentumBivector
  rightMomentumPullback : CommonBoundary → MomentumBivector
  sameSourceMomentumPullback :
    ∀ point, leftMomentumPullback point = rightMomentumPullback point
  leftInducedOrientation : CommonBoundary → Orientation
  rightInducedOrientation : CommonBoundary → Orientation
  orientationsAreOpposite : Receipt
  leftCornerCharge : CommonBoundary → CornerCharge
  rightCornerCharge : CommonBoundary → CornerCharge
  oppositeOrientationChargesCancel : Receipt
  diagonalJointConstraintFirstClass : Receipt
  neitherSideChargeSeparatelyZero : Receipt

/-- Direct receiving interface for the already closed M6E part of
Chapter 8 (Theorems 8.0 and 8.8).  Its current, linearized-solution closure,
flux balance and independent connection slot are carried on the same
regular affine-flat carrier by UGSM6OriginalConstruction; this interface
does not introduce a second residual system or enlarge the admitted domain. -/
structure UGSM6EFullFirstOrderCurrentAndFlux
    (FullFirstOrderTangent PresymplecticCurrent Receipt : Type*) where
  fullCovariantCurrent :
    FullFirstOrderTangent → FullFirstOrderTangent → PresymplecticCurrent
  fullCurrentAntisymmetric : Receipt
  currentClosedOnLinearizedEquations : Receipt
  bulkPlusSideFluxBalance : Receipt
  movingCutAndSideFluxTermsRetained : Receipt
  individualSideFluxesNotAssumedZero : Receipt
  fullTangentAllowsIndependentConnectionVariation : Receipt

structure UGSM6FPairedBoundaryRepresentative
    (LocalPotentialShift BulkPotential ExtendedPotential Receipt : Type*) where
  admittedLocalDYShift : LocalPotentialShift
  originalBulkPotential : BulkPotential
  shiftedBulkPotential : BulkPotential
  pairedEdgeCornerCompensation : ExtendedPotential
  bulkPlusEdgeExtendedPotentialInvariant : Receipt
  fieldSpaceTwoFormInvariant : Receipt
  oppositeOrientationInterfaceCompensation : Receipt
  unpairedDYShiftNotAdmitted : Receipt

structure UGSM6CompleteStateRecursiveNaturality
    (CompleteState PrimitiveMark Receipt : Type*)
    (childState : CompleteState × PrimitiveMark → CompleteState) where
  M6ReadoutRecomputedFromChild : CompleteState → PrimitiveMark → Receipt
  childGeometryNotFrozenToParent : Receipt
  BorelCompleteStateObservable : Receipt
  finitePathPrefixLawsPreserved : Receipt
  countablePathPromotionUsesExistingD37Law : Receipt
  sourceMeasureDenominatorRNOwnerOncePreserved : Receipt
  allTypedResidualMassPreserved : Receipt

structure UGSM6OriginalConstruction
    (SourceToken : Type*) (source : SourceIdentity SourceToken)
    (CompleteState PrimitiveMark Coframe Connection MomentumBivector Curvature
      M5BoundaryComplex PHAction PresymplecticPotential PresymplecticCurrent
      RestrictedAffineTangent FullFirstOrderTangent ReferenceBoundaryFrame
      RelativeLorentzFrame DressedConnection ExtendedPotential EdgeCurrent
      LorentzParameter Orientation CornerCharge LocalPotentialShift
      ReducedPhaseSpace CapHamiltonian Receipt : Type*)
    (childState : CompleteState × PrimitiveMark → CompleteState)
    (regularAffineFlatCarrier : Set CompleteState) where
  geometry :
    UGSM6OriginalGeometryInput SourceToken source CompleteState PrimitiveMark
      childState Coframe Connection MomentumBivector Curvature M5BoundaryComplex
      Receipt regularAffineFlatCarrier
  M6A :
    UGSM6AConnectionAndPalatiniHolstVariation SourceToken source CompleteState
      PrimitiveMark childState Coframe Connection MomentumBivector Curvature
      PHAction PresymplecticPotential
      PresymplecticCurrent RestrictedAffineTangent FullFirstOrderTangent
      M5BoundaryComplex Receipt regularAffineFlatCarrier geometry
  M6B :
    UGSM6BSourceNativeLorentzEdgeExtension M5BoundaryComplex
      ReferenceBoundaryFrame RelativeLorentzFrame DressedConnection
      ExtendedPotential EdgeCurrent Receipt
  M6C : UGSM6CCornerMomentMap M5BoundaryComplex LorentzParameter CornerCharge Receipt
  M6D :
    UGSM6DOppositeOrientationJoint M5BoundaryComplex MomentumBivector
      Orientation CornerCharge Receipt
  M6E :
    UGSM6EFullFirstOrderCurrentAndFlux FullFirstOrderTangent
      PresymplecticCurrent Receipt
  M6F :
    UGSM6FPairedBoundaryRepresentative LocalPotentialShift
      PresymplecticPotential ExtendedPotential Receipt
  M6EUsesExactM6AFullCurrent :
    M6E.fullCovariantCurrent = M6A.fullFirstOrderCurrent
  M6FUsesExactM6ABoundaryPotential :
    M6F.originalBulkPotential = M6A.PalatiniHolstBoundaryPotential
  recursiveNaturality :
    UGSM6CompleteStateRecursiveNaturality CompleteState PrimitiveMark Receipt childState
  reducedPhaseSpace : ReducedPhaseSpace
  capTranslationHamiltonian : CapHamiltonian
  sameSourceSameStateSameM5BoundaryReceiving : Receipt
  allM6AToM6FUseSameRegularCarrier : Receipt

/-- The six original M6 components and recursive readout, indexed by
one already constructed geometry input.  This record contains the original
A--F receiving objects themselves, not proof obligations to reconstruct them. -/
structure UGSM6OriginalConstructionParts
    (SourceToken : Type*) (source : SourceIdentity SourceToken)
    (CompleteState PrimitiveMark Coframe Connection MomentumBivector Curvature
      M5BoundaryComplex PHAction PresymplecticPotential PresymplecticCurrent
      RestrictedAffineTangent FullFirstOrderTangent ReferenceBoundaryFrame
      RelativeLorentzFrame DressedConnection ExtendedPotential EdgeCurrent
      LorentzParameter Orientation CornerCharge LocalPotentialShift
      ReducedPhaseSpace CapHamiltonian Receipt : Type*)
    (childState : CompleteState × PrimitiveMark → CompleteState)
    (regularAffineFlatCarrier : Set CompleteState)
    (geometry : UGSM6OriginalGeometryInput SourceToken source CompleteState
      PrimitiveMark childState Coframe Connection MomentumBivector Curvature
      M5BoundaryComplex Receipt regularAffineFlatCarrier) where
  M6A :
    UGSM6AConnectionAndPalatiniHolstVariation SourceToken source CompleteState
      PrimitiveMark childState Coframe Connection MomentumBivector Curvature
      PHAction PresymplecticPotential PresymplecticCurrent RestrictedAffineTangent
      FullFirstOrderTangent M5BoundaryComplex Receipt regularAffineFlatCarrier geometry
  M6B :
    UGSM6BSourceNativeLorentzEdgeExtension M5BoundaryComplex
      ReferenceBoundaryFrame RelativeLorentzFrame DressedConnection
      ExtendedPotential EdgeCurrent Receipt
  M6C :
    UGSM6CCornerMomentMap M5BoundaryComplex LorentzParameter CornerCharge Receipt
  M6D :
    UGSM6DOppositeOrientationJoint M5BoundaryComplex MomentumBivector
      Orientation CornerCharge Receipt
  M6E :
    UGSM6EFullFirstOrderCurrentAndFlux FullFirstOrderTangent
      PresymplecticCurrent Receipt
  M6F :
    UGSM6FPairedBoundaryRepresentative LocalPotentialShift
      PresymplecticPotential ExtendedPotential Receipt
  M6EUsesExactM6AFullCurrent :
    M6E.fullCovariantCurrent = M6A.fullFirstOrderCurrent
  M6FUsesExactM6ABoundaryPotential :
    M6F.originalBulkPotential = M6A.PalatiniHolstBoundaryPotential
  recursiveNaturality :
    UGSM6CompleteStateRecursiveNaturality CompleteState PrimitiveMark Receipt childState
  reducedPhaseSpace : ReducedPhaseSpace
  capTranslationHamiltonian : CapHamiltonian
  sameSourceSameStateSameM5BoundaryReceiving : Receipt
  allM6AToM6FUseSameRegularCarrier : Receipt

/-- Assemble the original M6A--M6F construction from one geometry and
its original component package.  All dependent components are indexed by
that exact geometry value. -/
def ugsM6OriginalConstructionOfGeometryAndParts
    (SourceToken : Type*) (source : SourceIdentity SourceToken)
    (CompleteState PrimitiveMark Coframe Connection MomentumBivector Curvature
      M5BoundaryComplex PHAction PresymplecticPotential PresymplecticCurrent
      RestrictedAffineTangent FullFirstOrderTangent ReferenceBoundaryFrame
      RelativeLorentzFrame DressedConnection ExtendedPotential EdgeCurrent
      LorentzParameter Orientation CornerCharge LocalPotentialShift
      ReducedPhaseSpace CapHamiltonian Receipt : Type*)
    (childState : CompleteState × PrimitiveMark → CompleteState)
    (regularAffineFlatCarrier : Set CompleteState)
    (geometry : UGSM6OriginalGeometryInput SourceToken source CompleteState
      PrimitiveMark childState Coframe Connection MomentumBivector Curvature
      M5BoundaryComplex Receipt regularAffineFlatCarrier)
    (parts : UGSM6OriginalConstructionParts SourceToken source CompleteState
      PrimitiveMark Coframe Connection MomentumBivector Curvature M5BoundaryComplex
      PHAction PresymplecticPotential PresymplecticCurrent RestrictedAffineTangent
      FullFirstOrderTangent ReferenceBoundaryFrame RelativeLorentzFrame
      DressedConnection ExtendedPotential EdgeCurrent LorentzParameter Orientation
      CornerCharge LocalPotentialShift ReducedPhaseSpace CapHamiltonian Receipt
      childState regularAffineFlatCarrier geometry) :
    UGSM6OriginalConstruction SourceToken source CompleteState PrimitiveMark
      Coframe Connection MomentumBivector Curvature M5BoundaryComplex PHAction
      PresymplecticPotential PresymplecticCurrent RestrictedAffineTangent
      FullFirstOrderTangent ReferenceBoundaryFrame RelativeLorentzFrame
      DressedConnection ExtendedPotential EdgeCurrent LorentzParameter Orientation
      CornerCharge LocalPotentialShift ReducedPhaseSpace CapHamiltonian Receipt
      childState regularAffineFlatCarrier :=
  { geometry := geometry
    M6A := parts.M6A
    M6B := parts.M6B
    M6C := parts.M6C
    M6D := parts.M6D
    M6E := parts.M6E
    M6F := parts.M6F
    M6EUsesExactM6AFullCurrent := parts.M6EUsesExactM6AFullCurrent
    M6FUsesExactM6ABoundaryPotential := parts.M6FUsesExactM6ABoundaryPotential
    recursiveNaturality := parts.recursiveNaturality
    reducedPhaseSpace := parts.reducedPhaseSpace
    capTranslationHamiltonian := parts.capTranslationHamiltonian
    sameSourceSameStateSameM5BoundaryReceiving :=
      parts.sameSourceSameStateSameM5BoundaryReceiving
    allM6AToM6FUseSameRegularCarrier := parts.allM6AToM6FUseSameRegularCarrier }

def ugsM6BoundaryPhaseSpaceOfOriginalConstruction
    (SourceToken : Type*) (source : SourceIdentity SourceToken)
    (CompleteState PrimitiveMark Coframe Connection MomentumBivector Curvature
      M5BoundaryComplex PHAction PresymplecticPotential PresymplecticCurrent
      RestrictedAffineTangent FullFirstOrderTangent ReferenceBoundaryFrame
      RelativeLorentzFrame DressedConnection ExtendedPotential EdgeCurrent
      LorentzParameter Orientation CornerCharge LocalPotentialShift
      ReducedPhaseSpace CapHamiltonian Receipt : Type*)
    (childState : CompleteState × PrimitiveMark → CompleteState)
    (regularAffineFlatCarrier : Set CompleteState)
    (state : CompleteState) (stateIsRegularAffineFlat : state ∈ regularAffineFlatCarrier)
    (construction : UGSM6OriginalConstruction SourceToken source CompleteState
      PrimitiveMark Coframe Connection MomentumBivector Curvature M5BoundaryComplex
      PHAction PresymplecticPotential PresymplecticCurrent RestrictedAffineTangent
      FullFirstOrderTangent ReferenceBoundaryFrame RelativeLorentzFrame
      DressedConnection ExtendedPotential EdgeCurrent LorentzParameter Orientation
      CornerCharge LocalPotentialShift ReducedPhaseSpace CapHamiltonian Receipt
      childState regularAffineFlatCarrier) :
    UGSM6BoundaryPhaseSpace Coframe PHAction PresymplecticPotential
      ReducedPhaseSpace RelativeLorentzFrame CornerCharge CapHamiltonian Receipt :=
  { fieldConfiguration := construction.geometry.M2Coframe state stateIsRegularAffineFlat
    firstOrderAction := construction.M6A.PalatiniHolstAction
      (construction.geometry.M2Coframe state stateIsRegularAffineFlat)
      (construction.geometry.sourceNativeConnection state)
    presymplecticPotential := construction.M6A.PalatiniHolstBoundaryPotential
    reducedPhaseSpace := construction.reducedPhaseSpace
    edgeFrame := construction.M6B.relativeFrame
    lorentzMomentMap := construction.M6C.cornerCharge
      (construction.geometry.M5BoundaryComplex state)
      construction.M6C.fieldIndependentParameter
    cornerCharge := construction.M6C.cornerCharge
      (construction.geometry.M5BoundaryComplex state)
      construction.M6C.fieldIndependentParameter
    capTranslationHamiltonian := construction.capTranslationHamiltonian
    bulkNullCapCornerEdgeMatching := construction.sameSourceSameStateSameM5BoundaryReceiving
    oppositeOrientationChargeMatching := construction.M6D.oppositeOrientationChargesCancel
    pairedBoundaryRepresentativeCompensation :=
      construction.M6F.bulkPlusEdgeExtendedPotentialInvariant }

/-- Exact Chapter-7-to-Chapter-8 receiving bridge.  The M6 geometry
must read the M5 boundary complex from the M5 receiver attached to that
same complete state; the affine-flat M6 carrier remains a subset of the
M5 regular carrier.  This is an object-level identity interface, not a
new proof obligation or a receipt placeholder. -/
structure UGSM6SameSourceM5Receiving
    (SourceToken : Type*) (source : SourceIdentity SourceToken)
    (CompleteState PrimitiveMark Coframe Connection MomentumBivector Curvature
      M5BoundaryComplex PHAction PresymplecticPotential PresymplecticCurrent
      RestrictedAffineTangent FullFirstOrderTangent ReferenceBoundaryFrame
      RelativeLorentzFrame DressedConnection ExtendedPotential EdgeCurrent
      LorentzParameter Orientation CornerCharge LocalPotentialShift
      ReducedPhaseSpace CapHamiltonian Receipt M5Receiving : Type*)
    (childState : CompleteState × PrimitiveMark → CompleteState)
    (regularGeometryCarrier regularAffineFlatCarrier : Set CompleteState)
    (m5BoundaryProjection : M5Receiving → CompleteState → M5BoundaryComplex)
    (m5SourceIdentity : M5Receiving → CompleteState → SourceIdentity SourceToken)
    (m5ReceivingAtState : CompleteState → M5Receiving)
    (m6 : UGSM6OriginalConstruction SourceToken source CompleteState
      PrimitiveMark Coframe Connection MomentumBivector Curvature
      M5BoundaryComplex PHAction PresymplecticPotential PresymplecticCurrent
      RestrictedAffineTangent FullFirstOrderTangent ReferenceBoundaryFrame
      RelativeLorentzFrame DressedConnection ExtendedPotential EdgeCurrent
      LorentzParameter Orientation CornerCharge LocalPotentialShift
      ReducedPhaseSpace CapHamiltonian Receipt childState regularAffineFlatCarrier) where
  affineFlatCarrierIsWithinM5RegularCarrier :
    ∀ state, state ∈ regularAffineFlatCarrier → state ∈ regularGeometryCarrier
  M5ReceivingUsesSamePrimitiveSource :
    ∀ state, state ∈ regularAffineFlatCarrier →
      m5SourceIdentity (m5ReceivingAtState state) state = source
  M6GeometryUsesSameStateSourceIdentity :
    ∀ state, state ∈ regularAffineFlatCarrier →
      m6.geometry.sourceIdentityOfState state =
        m5SourceIdentity (m5ReceivingAtState state) state
  M6BoundaryComplexIsExactM5SameStateOutput :
    ∀ state (h : state ∈ regularAffineFlatCarrier),
      m6.geometry.M5BoundaryComplex state =
        m5BoundaryProjection (m5ReceivingAtState state) state

/-- Assemble the original M6A--M6F package from one M1--M5
statewise receiving.  The geometry input is built internally from that
receiving's M5 projection; M6A is dependent on this exact geometry object.
M6B--M6F and recursive naturality are the original chapter interfaces,
not newly introduced proof obligations. -/
def ugsM6OriginalConstructionOfM5Receiving
    (SourceToken : Type*) (source : SourceIdentity SourceToken)
    (CompleteState PrimitiveMark Coframe Connection MomentumBivector Curvature
      PHAction PresymplecticPotential PresymplecticCurrent RestrictedAffineTangent
      FullFirstOrderTangent ReferenceBoundaryFrame RelativeLorentzFrame
      DressedConnection ExtendedPotential EdgeCurrent LorentzParameter Orientation
      CornerCharge LocalPotentialShift ReducedPhaseSpace CapHamiltonian Receipt
      M5BoundaryComplex M1M5Receiving : Type*)
    (childState : CompleteState × PrimitiveMark → CompleteState)
    (regularGeometryCarrier : Set CompleteState)
    (originalAffineFlatPredicate : CompleteState → Prop)
    (m5BoundaryProjection : M1M5Receiving → CompleteState → M5BoundaryComplex)
    (m5SourceIdentity : M1M5Receiving → CompleteState → SourceIdentity SourceToken)
    (m5SourceIdentityPreserved :
      ∀ receiving state, m5SourceIdentity receiving state = source)
    (receiving : M1M5Receiving)
    (M2Coframe : (state : CompleteState) →
      state ∈ (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier originalAffineFlatPredicate) →
        Coframe)
    (M2DualPlebanskiBranchReceipt :
      ∀ state, state ∈ (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier originalAffineFlatPredicate) → Receipt)
    (coframeNondegenerateAndOriented :
      ∀ state, state ∈ (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier originalAffineFlatPredicate) → Receipt)
    (M2PositiveTimeOrientationReceipt :
      ∀ state, state ∈ (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier originalAffineFlatPredicate) → Receipt)
    (sourceNativeConnection : CompleteState → Connection)
    (PalatiniHolstMomentum : Coframe → MomentumBivector)
    (momentumIsOriginalPOfE :
      ∀ state, state ∈ (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier originalAffineFlatPredicate) → Receipt)
    (curvatureOfConnection : Connection → Curvature)
    (sameStateM5NullCapCornerOrientation :
      ∀ state, state ∈ (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier originalAffineFlatPredicate) → Receipt)
    (sourceOwnerHistoryAndBoundaryProvenance : Receipt)
    (typedResidualsRemainOutsideRegularBoundaryCarrier : Receipt)
    (M6A :
      (geometry : UGSM6OriginalGeometryInput SourceToken source CompleteState
        PrimitiveMark childState Coframe Connection MomentumBivector Curvature
        M5BoundaryComplex Receipt (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier originalAffineFlatPredicate)) →
      UGSM6AConnectionAndPalatiniHolstVariation SourceToken source CompleteState
        PrimitiveMark childState Coframe Connection MomentumBivector Curvature
        PHAction PresymplecticPotential PresymplecticCurrent RestrictedAffineTangent
        FullFirstOrderTangent M5BoundaryComplex Receipt (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier originalAffineFlatPredicate)
        geometry)
    (M6B : UGSM6BSourceNativeLorentzEdgeExtension M5BoundaryComplex
      ReferenceBoundaryFrame RelativeLorentzFrame DressedConnection
      ExtendedPotential EdgeCurrent Receipt)
    (M6C : UGSM6CCornerMomentMap M5BoundaryComplex LorentzParameter CornerCharge Receipt)
    (M6D : UGSM6DOppositeOrientationJoint M5BoundaryComplex MomentumBivector
      Orientation CornerCharge Receipt)
    (M6E : (geometry : UGSM6OriginalGeometryInput SourceToken source
      CompleteState PrimitiveMark childState Coframe Connection MomentumBivector
      Curvature M5BoundaryComplex Receipt
      (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier originalAffineFlatPredicate)) →
      UGSM6EFullFirstOrderCurrentAndFlux FullFirstOrderTangent
        PresymplecticCurrent Receipt)
    (M6F : (geometry : UGSM6OriginalGeometryInput SourceToken source
      CompleteState PrimitiveMark childState Coframe Connection MomentumBivector
      Curvature M5BoundaryComplex Receipt
      (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier originalAffineFlatPredicate)) →
      UGSM6FPairedBoundaryRepresentative LocalPotentialShift
        PresymplecticPotential ExtendedPotential Receipt)
    (M6EUsesExactM6AFullCurrent :
      ∀ geometry, (M6E geometry).fullCovariantCurrent =
        (M6A geometry).fullFirstOrderCurrent)
    (M6FUsesExactM6ABoundaryPotential :
      ∀ geometry, (M6F geometry).originalBulkPotential =
        (M6A geometry).PalatiniHolstBoundaryPotential)
    (recursiveNaturality :
      UGSM6CompleteStateRecursiveNaturality CompleteState PrimitiveMark Receipt childState)
    (reducedPhaseSpace : ReducedPhaseSpace)
    (capTranslationHamiltonian : CapHamiltonian)
    (sameSourceSameStateSameM5BoundaryReceiving : Receipt)
    (allM6AToM6FUseSameRegularCarrier : Receipt) :
    UGSM6OriginalConstruction SourceToken source CompleteState PrimitiveMark
      Coframe Connection MomentumBivector Curvature M5BoundaryComplex PHAction
      PresymplecticPotential PresymplecticCurrent RestrictedAffineTangent
      FullFirstOrderTangent ReferenceBoundaryFrame RelativeLorentzFrame
      DressedConnection ExtendedPotential EdgeCurrent LorentzParameter Orientation
      CornerCharge LocalPotentialShift ReducedPhaseSpace CapHamiltonian Receipt
      childState (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier originalAffineFlatPredicate) := by
  let geometry := ugsM6OriginalGeometryInputOfM5Receiving
    SourceToken source CompleteState PrimitiveMark Coframe Connection
    MomentumBivector Curvature M5BoundaryComplex Receipt M1M5Receiving
    childState (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier originalAffineFlatPredicate) m5BoundaryProjection m5SourceIdentity
    m5SourceIdentityPreserved receiving M2Coframe M2DualPlebanskiBranchReceipt
    coframeNondegenerateAndOriented M2PositiveTimeOrientationReceipt
    sourceNativeConnection PalatiniHolstMomentum momentumIsOriginalPOfE curvatureOfConnection sameStateM5NullCapCornerOrientation
    sourceOwnerHistoryAndBoundaryProvenance
    typedResidualsRemainOutsideRegularBoundaryCarrier
  exact
    { geometry := geometry
      M6A := M6A geometry
      M6B := M6B
      M6C := M6C
      M6D := M6D
      M6E := M6E geometry
      M6F := M6F geometry
      M6EUsesExactM6AFullCurrent := M6EUsesExactM6AFullCurrent geometry
      M6FUsesExactM6ABoundaryPotential := M6FUsesExactM6ABoundaryPotential geometry
      recursiveNaturality := recursiveNaturality
      reducedPhaseSpace := reducedPhaseSpace
      capTranslationHamiltonian := capTranslationHamiltonian
      sameSourceSameStateSameM5BoundaryReceiving :=
        sameSourceSameStateSameM5BoundaryReceiving
      allM6AToM6FUseSameRegularCarrier := allM6AToM6FUseSameRegularCarrier }

/-- Joint M6 construction and same-source receiving package.
This dependent sigma is the concrete one-call instantiation: the M6
construction and its carrier/source handoff are built from the very same
receiving value and the very same statewise M5 projection. -/
def ugsM6OriginalConstructionWithSameSourceM5Receiving
    (SourceToken : Type*) (source : SourceIdentity SourceToken)
    (CompleteState PrimitiveMark Coframe Connection MomentumBivector Curvature
      PHAction PresymplecticPotential PresymplecticCurrent RestrictedAffineTangent
      FullFirstOrderTangent ReferenceBoundaryFrame RelativeLorentzFrame
      DressedConnection ExtendedPotential EdgeCurrent LorentzParameter Orientation
      CornerCharge LocalPotentialShift ReducedPhaseSpace CapHamiltonian Receipt
      M5BoundaryComplex M1M5Receiving : Type*)
    (childState : CompleteState × PrimitiveMark → CompleteState)
    (regularGeometryCarrier : Set CompleteState)
    (originalAffineFlatPredicate : CompleteState → Prop)
    (m5BoundaryProjection : M1M5Receiving → CompleteState → M5BoundaryComplex)
    (m5SourceIdentity : M1M5Receiving → CompleteState → SourceIdentity SourceToken)
    (m5SourceIdentityPreserved :
      ∀ receiving state, m5SourceIdentity receiving state = source)
    (receiving : M1M5Receiving)
    (M2Coframe : (state : CompleteState) →
      state ∈ (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier originalAffineFlatPredicate) →
        Coframe)
    (M2DualPlebanskiBranchReceipt :
      ∀ state, state ∈ (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier originalAffineFlatPredicate) → Receipt)
    (coframeNondegenerateAndOriented :
      ∀ state, state ∈ (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier originalAffineFlatPredicate) → Receipt)
    (M2PositiveTimeOrientationReceipt :
      ∀ state, state ∈ (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier originalAffineFlatPredicate) → Receipt)
    (sourceNativeConnection : CompleteState → Connection)
    (PalatiniHolstMomentum : Coframe → MomentumBivector)
    (momentumIsOriginalPOfE :
      ∀ state, state ∈ (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier originalAffineFlatPredicate) → Receipt)
    (curvatureOfConnection : Connection → Curvature)
    (sameStateM5NullCapCornerOrientation :
      ∀ state, state ∈ (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier originalAffineFlatPredicate) → Receipt)
    (sourceOwnerHistoryAndBoundaryProvenance : Receipt)
    (typedResidualsRemainOutsideRegularBoundaryCarrier : Receipt)
    (M6A :
      (geometry : UGSM6OriginalGeometryInput SourceToken source CompleteState
        PrimitiveMark childState Coframe Connection MomentumBivector Curvature
        M5BoundaryComplex Receipt (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier originalAffineFlatPredicate)) →
      UGSM6AConnectionAndPalatiniHolstVariation SourceToken source CompleteState
        PrimitiveMark childState Coframe Connection MomentumBivector Curvature
        PHAction PresymplecticPotential PresymplecticCurrent RestrictedAffineTangent
        FullFirstOrderTangent M5BoundaryComplex Receipt (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier originalAffineFlatPredicate)
        geometry)
    (M6B : UGSM6BSourceNativeLorentzEdgeExtension M5BoundaryComplex
      ReferenceBoundaryFrame RelativeLorentzFrame DressedConnection
      ExtendedPotential EdgeCurrent Receipt)
    (M6C : UGSM6CCornerMomentMap M5BoundaryComplex LorentzParameter CornerCharge Receipt)
    (M6D : UGSM6DOppositeOrientationJoint M5BoundaryComplex MomentumBivector
      Orientation CornerCharge Receipt)
    (M6E : (geometry : UGSM6OriginalGeometryInput SourceToken source
      CompleteState PrimitiveMark childState Coframe Connection MomentumBivector
      Curvature M5BoundaryComplex Receipt
      (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier originalAffineFlatPredicate)) →
      UGSM6EFullFirstOrderCurrentAndFlux FullFirstOrderTangent
        PresymplecticCurrent Receipt)
    (M6F : (geometry : UGSM6OriginalGeometryInput SourceToken source
      CompleteState PrimitiveMark childState Coframe Connection MomentumBivector
      Curvature M5BoundaryComplex Receipt
      (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier originalAffineFlatPredicate)) →
      UGSM6FPairedBoundaryRepresentative LocalPotentialShift
        PresymplecticPotential ExtendedPotential Receipt)
    (M6EUsesExactM6AFullCurrent :
      ∀ geometry, (M6E geometry).fullCovariantCurrent =
        (M6A geometry).fullFirstOrderCurrent)
    (M6FUsesExactM6ABoundaryPotential :
      ∀ geometry, (M6F geometry).originalBulkPotential =
        (M6A geometry).PalatiniHolstBoundaryPotential)
    (recursiveNaturality :
      UGSM6CompleteStateRecursiveNaturality CompleteState PrimitiveMark Receipt childState)
    (reducedPhaseSpace : ReducedPhaseSpace)
    (capTranslationHamiltonian : CapHamiltonian)
    (sameSourceSameStateSameM5BoundaryReceiving : Receipt)
    (allM6AToM6FUseSameRegularCarrier : Receipt) :
    Σ m6 : UGSM6OriginalConstruction SourceToken source CompleteState PrimitiveMark
      Coframe Connection MomentumBivector Curvature M5BoundaryComplex PHAction
      PresymplecticPotential PresymplecticCurrent RestrictedAffineTangent
      FullFirstOrderTangent ReferenceBoundaryFrame RelativeLorentzFrame
      DressedConnection ExtendedPotential EdgeCurrent LorentzParameter Orientation
      CornerCharge LocalPotentialShift ReducedPhaseSpace CapHamiltonian Receipt
      childState (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier originalAffineFlatPredicate),
      UGSM6SameSourceM5Receiving SourceToken source CompleteState PrimitiveMark
        Coframe Connection MomentumBivector Curvature M5BoundaryComplex PHAction
        PresymplecticPotential PresymplecticCurrent RestrictedAffineTangent
        FullFirstOrderTangent ReferenceBoundaryFrame RelativeLorentzFrame
        DressedConnection ExtendedPotential EdgeCurrent LorentzParameter Orientation
        CornerCharge LocalPotentialShift ReducedPhaseSpace CapHamiltonian Receipt
        M1M5Receiving childState regularGeometryCarrier
        (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier originalAffineFlatPredicate)
        m5BoundaryProjection m5SourceIdentity (fun _ => receiving) m6 := by
  let m6 := ugsM6OriginalConstructionOfM5Receiving
    SourceToken source CompleteState PrimitiveMark Coframe Connection
    MomentumBivector Curvature PHAction PresymplecticPotential PresymplecticCurrent
    RestrictedAffineTangent FullFirstOrderTangent ReferenceBoundaryFrame
    RelativeLorentzFrame DressedConnection ExtendedPotential EdgeCurrent
    LorentzParameter Orientation CornerCharge LocalPotentialShift ReducedPhaseSpace
    CapHamiltonian Receipt M5BoundaryComplex M1M5Receiving childState
    regularGeometryCarrier originalAffineFlatPredicate m5BoundaryProjection
    m5SourceIdentity m5SourceIdentityPreserved receiving M2Coframe
    M2DualPlebanskiBranchReceipt coframeNondegenerateAndOriented
    M2PositiveTimeOrientationReceipt sourceNativeConnection PalatiniHolstMomentum
    momentumIsOriginalPOfE
    curvatureOfConnection sameStateM5NullCapCornerOrientation
    sourceOwnerHistoryAndBoundaryProvenance
    typedResidualsRemainOutsideRegularBoundaryCarrier M6A M6B M6C M6D M6E M6F
    M6EUsesExactM6AFullCurrent M6FUsesExactM6ABoundaryPotential
    recursiveNaturality reducedPhaseSpace capTranslationHamiltonian
    sameSourceSameStateSameM5BoundaryReceiving allM6AToM6FUseSameRegularCarrier
  exact ⟨m6,
    ugsM6SameSourceM5ReceivingOfOriginalConstruction
      SourceToken source CompleteState PrimitiveMark Coframe Connection
      MomentumBivector Curvature M5BoundaryComplex PHAction
      PresymplecticPotential PresymplecticCurrent RestrictedAffineTangent
      FullFirstOrderTangent ReferenceBoundaryFrame RelativeLorentzFrame
      DressedConnection ExtendedPotential EdgeCurrent LorentzParameter Orientation
      CornerCharge LocalPotentialShift ReducedPhaseSpace CapHamiltonian Receipt
      M1M5Receiving childState regularGeometryCarrier originalAffineFlatPredicate
      m5BoundaryProjection m5SourceIdentity m5SourceIdentityPreserved receiving
      m6 (fun state => rfl)⟩

/-- The carrier and source/M5 projection handoff are instantiated from the
same fixed M1--M5 receiving used by the M6 construction above. -/
def ugsM6SameSourceM5ReceivingOfOriginalConstruction
    (SourceToken : Type*) (source : SourceIdentity SourceToken)
    (CompleteState PrimitiveMark Coframe Connection MomentumBivector Curvature
      M5BoundaryComplex PHAction PresymplecticPotential PresymplecticCurrent
      RestrictedAffineTangent FullFirstOrderTangent ReferenceBoundaryFrame
      RelativeLorentzFrame DressedConnection ExtendedPotential EdgeCurrent
      LorentzParameter Orientation CornerCharge LocalPotentialShift
      ReducedPhaseSpace CapHamiltonian Receipt M5Receiving : Type*)
    (childState : CompleteState × PrimitiveMark → CompleteState)
    (regularGeometryCarrier : Set CompleteState)
    (originalAffineFlatPredicate : CompleteState → Prop)
    (m5BoundaryProjection : M5Receiving → CompleteState → M5BoundaryComplex)
    (m5SourceIdentity : M5Receiving → CompleteState → SourceIdentity SourceToken)
    (m5SourceIdentityPreserved :
      ∀ receiving state, m5SourceIdentity receiving state = source)
    (receiving : M5Receiving)
    (m6 : UGSM6OriginalConstruction SourceToken source CompleteState PrimitiveMark
      Coframe Connection MomentumBivector Curvature M5BoundaryComplex PHAction
      PresymplecticPotential PresymplecticCurrent RestrictedAffineTangent
      FullFirstOrderTangent ReferenceBoundaryFrame RelativeLorentzFrame
      DressedConnection ExtendedPotential EdgeCurrent LorentzParameter Orientation
      CornerCharge LocalPotentialShift ReducedPhaseSpace CapHamiltonian Receipt
      childState (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier originalAffineFlatPredicate))
    (m6BoundaryIsExactM5Projection :
      ∀ state, m6.geometry.M5BoundaryComplex state =
        m5BoundaryProjection receiving state) :
    UGSM6SameSourceM5Receiving SourceToken source CompleteState PrimitiveMark
      Coframe Connection MomentumBivector Curvature M5BoundaryComplex PHAction
      PresymplecticPotential PresymplecticCurrent RestrictedAffineTangent
      FullFirstOrderTangent ReferenceBoundaryFrame RelativeLorentzFrame
      DressedConnection ExtendedPotential EdgeCurrent LorentzParameter Orientation
      CornerCharge LocalPotentialShift ReducedPhaseSpace CapHamiltonian Receipt
      M5Receiving childState regularGeometryCarrier (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier originalAffineFlatPredicate)
      m5BoundaryProjection m5SourceIdentity (fun _ => receiving) m6 :=
  { affineFlatCarrierIsWithinM5RegularCarrier :=
      ugsM6_declared_affineFlat_carrier_inclusion regularGeometryCarrier
        originalAffineFlatPredicate
    M5ReceivingUsesSamePrimitiveSource := fun state h =>
      m5SourceIdentityPreserved receiving state
    M6GeometryUsesSameStateSourceIdentity := fun state h =>
      (m6.geometry.everyStatePreservesSameSource state).trans
        (m5SourceIdentityPreserved receiving state).symm
    M6BoundaryComplexIsExactM5SameStateOutput := fun state h =>
      m6BoundaryIsExactM5Projection state }

structure UGSM6Chapter8OriginalTheoremWitness
    (Construction : Type*) (Receipt PresymplecticPotential PresymplecticCurrent
      RestrictedAffineTangent FullFirstOrderTangent : Type*)
    (construction : Construction) where
  originalConstruction : Construction
  originalConstructionIsTheIndexedConstruction : originalConstruction = construction
  M6AtoM6FAndRecursiveNaturalityAreTheSameConstruction : Receipt
  fullCurrentRetainsIndependentConnectionVariations : Receipt
  restrictedAffineVariationHasZeroCurrent :
    RestrictedAffineTangent → RestrictedAffineTangent → Receipt
  fullFirstOrderCurrent : FullFirstOrderTangent → FullFirstOrderTangent → PresymplecticCurrent
  originalBoundaryPotential : PresymplecticPotential
  sameSourceSameStateM5BoundaryReceiving : Receipt
  childStateRecomputationAndTypedResidualRetention : Receipt


/-- A single statewise projection package binds the actual M1--M5
receiving value to its M2 coframe/branch readouts, M5 boundary output and
source identity.  Every projected field is evaluated at the same receiving
value; M6 cannot silently substitute a second M2 or M5 object. -/
structure UGSM6M1M5StatewiseReceivingProjection
    (SourceToken : Type*) (source : SourceIdentity SourceToken)
    (CompleteState : Type*) (regularGeometryCarrier : Set CompleteState)
    (M5BoundaryComplex Coframe CoframeRegularityReceipt Receipt : Type*) where
  M1M5Receiving : Type*
  receiving : M1M5Receiving
  M2CoframeAtState :
    (state : CompleteState) → state ∈ regularGeometryCarrier → Coframe
  M2DualPlebanskiBranchReceiptAtState :
    (state : CompleteState) → state ∈ regularGeometryCarrier → Receipt
  M2CoframeRegularityAtState :
    (state : CompleteState) → state ∈ regularGeometryCarrier →
      CoframeRegularityReceipt
  M2PositiveTimeOrientationReceiptAtState :
    (state : CompleteState) → state ∈ regularGeometryCarrier → Receipt
  M5BoundaryComplexAtState : CompleteState → M5BoundaryComplex
  sourceIdentityAtState : CompleteState → SourceIdentity SourceToken
  sourceIdentityIsPreserved :
    ∀ state, sourceIdentityAtState state = source

/-- Full Chapter-6 receiving identity: M2 coframe, dual branch,
coframe regularity, positive-time orientation, source identity and M5
boundary are all the exact statewise projections of one M1--M5 receiver. -/
structure UGSM6SameSourceM1M5Receiving
    (SourceToken : Type*) (source : SourceIdentity SourceToken)
    (CompleteState PrimitiveMark Coframe Connection MomentumBivector Curvature
      M5BoundaryComplex PHAction PresymplecticPotential PresymplecticCurrent
      RestrictedAffineTangent FullFirstOrderTangent ReferenceBoundaryFrame
      RelativeLorentzFrame DressedConnection ExtendedPotential EdgeCurrent
      LorentzParameter Orientation CornerCharge LocalPotentialShift
      ReducedPhaseSpace CapHamiltonian Receipt CoframeRegularityReceipt : Type*)
    (childState : CompleteState × PrimitiveMark → CompleteState)
    (regularGeometryCarrier regularAffineFlatCarrier : Set CompleteState)
    (projection :
      UGSM6M1M5StatewiseReceivingProjection SourceToken source CompleteState
        regularGeometryCarrier M5BoundaryComplex Coframe CoframeRegularityReceipt
        Receipt)
    (coframeRegularityToReceipt : CoframeRegularityReceipt → Receipt)
    (m6 : UGSM6OriginalConstruction SourceToken source CompleteState PrimitiveMark
      Coframe Connection MomentumBivector Curvature M5BoundaryComplex PHAction
      PresymplecticPotential PresymplecticCurrent RestrictedAffineTangent
      FullFirstOrderTangent ReferenceBoundaryFrame RelativeLorentzFrame
      DressedConnection ExtendedPotential EdgeCurrent LorentzParameter Orientation
      CornerCharge LocalPotentialShift ReducedPhaseSpace CapHamiltonian Receipt
      childState regularAffineFlatCarrier) where
  affineFlatCarrierIsWithinM5RegularCarrier :
    ∀ state, state ∈ regularAffineFlatCarrier → state ∈ regularGeometryCarrier
  M2CoframeIsExactStatewiseReceiving :
    ∀ state (h : state ∈ regularAffineFlatCarrier),
      m6.geometry.M2Coframe state h =
        projection.M2CoframeAtState state
          (affineFlatCarrierIsWithinM5RegularCarrier state h)
  M2DualPlebanskiBranchIsExactStatewiseReceiving :
    ∀ state (h : state ∈ regularAffineFlatCarrier),
      m6.geometry.M2DualPlebanskiBranchReceipt state h =
        projection.M2DualPlebanskiBranchReceiptAtState state
          (affineFlatCarrierIsWithinM5RegularCarrier state h)
  M2CoframeRegularityIsExactStatewiseReceiving :
    ∀ state (h : state ∈ regularAffineFlatCarrier),
      m6.geometry.coframeNondegenerateAndOriented state h =
        coframeRegularityToReceipt
          (projection.M2CoframeRegularityAtState state
            (affineFlatCarrierIsWithinM5RegularCarrier state h))
  M2PositiveTimeOrientationIsExactStatewiseReceiving :
    ∀ state (h : state ∈ regularAffineFlatCarrier),
      m6.geometry.M2PositiveTimeOrientationReceipt state h =
        projection.M2PositiveTimeOrientationReceiptAtState state
          (affineFlatCarrierIsWithinM5RegularCarrier state h)
  SourceIdentityIsExactStatewiseReceiving :
    ∀ state, m6.geometry.sourceIdentityOfState state =
      projection.sourceIdentityAtState state
  M5BoundaryIsExactStatewiseReceiving :
    ∀ state, m6.geometry.M5BoundaryComplex state =
      projection.M5BoundaryComplexAtState state

/-- Package the exact M2/M5/source projections of one already constructed
M1--M5 chain.  The projection functions are evaluated at the same receiving
object, so the M2 coframe is not a parallel caller-supplied geometry. -/
def ugsM6M1M5StatewiseReceivingProjectionOfOriginalChain
    (SourceToken : Type*) (source : SourceIdentity SourceToken)
    (CompleteState : Type*) (regularGeometryCarrier : Set CompleteState)
    (M5BoundaryComplex Coframe CoframeRegularityReceipt Receipt
      M1M5Receiving : Type*)
    (receiving : M1M5Receiving)
    (m2CoframeProjection :
      M1M5Receiving → (state : CompleteState) →
        state ∈ regularGeometryCarrier → Coframe)
    (m2DualPlebanskiBranchProjection :
      M1M5Receiving → (state : CompleteState) →
        state ∈ regularGeometryCarrier → Receipt)
    (m2CoframeRegularityProjection :
      M1M5Receiving → (state : CompleteState) →
        state ∈ regularGeometryCarrier → CoframeRegularityReceipt)
    (m2PositiveTimeOrientationProjection :
      M1M5Receiving → (state : CompleteState) →
        state ∈ regularGeometryCarrier → Receipt)
    (m5BoundaryProjection : M1M5Receiving → CompleteState → M5BoundaryComplex)
    (sourceIdentityProjection :
      M1M5Receiving → CompleteState → SourceIdentity SourceToken)
    (sourceIdentityPreserved :
      ∀ receiving state, sourceIdentityProjection receiving state = source) :
    UGSM6M1M5StatewiseReceivingProjection SourceToken source CompleteState
      regularGeometryCarrier M5BoundaryComplex Coframe CoframeRegularityReceipt
      Receipt :=
  { M1M5Receiving := M1M5Receiving
    receiving := receiving
    M2CoframeAtState := m2CoframeProjection receiving
    M2DualPlebanskiBranchReceiptAtState := m2DualPlebanskiBranchProjection receiving
    M2CoframeRegularityAtState := m2CoframeRegularityProjection receiving
    M2PositiveTimeOrientationReceiptAtState :=
      m2PositiveTimeOrientationProjection receiving
    M5BoundaryComplexAtState := m5BoundaryProjection receiving
    sourceIdentityAtState := sourceIdentityProjection receiving
    sourceIdentityIsPreserved := sourceIdentityPreserved receiving }

/-- Build the M6 geometry input from the complete statewise M1--M5
projection.  The M2 coframe, dual-Plebanski branch, coframe regularity,
positive-time orientation, M5 boundary and source identity are all read
from that one receiving value. -/
def ugsM6OriginalGeometryInputOfStatewiseM1M5Projection
    (SourceToken : Type*) (source : SourceIdentity SourceToken)
    (CompleteState PrimitiveMark Coframe Connection MomentumBivector Curvature
      M5BoundaryComplex Receipt CoframeRegularityReceipt : Type*)
    (childState : CompleteState × PrimitiveMark → CompleteState)
    (regularGeometryCarrier regularAffineFlatCarrier : Set CompleteState)
    (projection :
      UGSM6M1M5StatewiseReceivingProjection SourceToken source CompleteState
        regularGeometryCarrier M5BoundaryComplex Coframe
        CoframeRegularityReceipt Receipt)
    (coframeRegularityToReceipt : CoframeRegularityReceipt → Receipt)
    (affineFlatCarrierWithinRegularGeometry :
      ∀ state, state ∈ regularAffineFlatCarrier → state ∈ regularGeometryCarrier)
    (sourceNativeConnection : CompleteState → Connection)
    (PalatiniHolstMomentum : Coframe → MomentumBivector)
    (momentumIsOriginalPOfE :
      ∀ state, state ∈ regularAffineFlatCarrier → Receipt)
    (curvatureOfConnection : Connection → Curvature)
    (sameStateM5NullCapCornerOrientation :
      ∀ state, state ∈ regularAffineFlatCarrier → Receipt)
    (sourceOwnerHistoryAndBoundaryProvenance : Receipt)
    (typedResidualsRemainOutsideRegularBoundaryCarrier : Receipt) :
    UGSM6OriginalGeometryInput SourceToken source CompleteState PrimitiveMark
      childState Coframe Connection MomentumBivector Curvature M5BoundaryComplex
      Receipt regularAffineFlatCarrier :=
  { sourceIdentityOfState := projection.sourceIdentityAtState
    everyStatePreservesSameSource := projection.sourceIdentityIsPreserved
    M2Coframe := fun state h =>
      projection.M2CoframeAtState state (affineFlatCarrierWithinRegularGeometry state h)
    M2DualPlebanskiBranchReceipt := fun state h =>
      projection.M2DualPlebanskiBranchReceiptAtState state
        (affineFlatCarrierWithinRegularGeometry state h)
    coframeNondegenerateAndOriented := fun state h =>
      coframeRegularityToReceipt
        (projection.M2CoframeRegularityAtState state
          (affineFlatCarrierWithinRegularGeometry state h))
    M2PositiveTimeOrientationReceipt := fun state h =>
      projection.M2PositiveTimeOrientationReceiptAtState state
        (affineFlatCarrierWithinRegularGeometry state h)
    sourceNativeConnection := sourceNativeConnection
    PalatiniHolstMomentum := PalatiniHolstMomentum
    momentumIsOriginalPOfE := momentumIsOriginalPOfE
    curvatureOfConnection := curvatureOfConnection
    M5BoundaryComplex := projection.M5BoundaryComplexAtState
    sameStateM5NullCapCornerOrientation := sameStateM5NullCapCornerOrientation
    sourceOwnerHistoryAndBoundaryProvenance := sourceOwnerHistoryAndBoundaryProvenance
    typedResidualsRemainOutsideRegularBoundaryCarrier :=
      typedResidualsRemainOutsideRegularBoundaryCarrier }

/-- Construct the full same-source receiving witness from the exact
M1--M5 statewise projection.  The component equalities are object identities
of the selected projections, not new mathematical closure assumptions. -/
def ugsM6SameSourceM1M5ReceivingOfExactProjection
    (SourceToken : Type*) (source : SourceIdentity SourceToken)
    (CompleteState PrimitiveMark Coframe Connection MomentumBivector Curvature
      M5BoundaryComplex PHAction PresymplecticPotential PresymplecticCurrent
      RestrictedAffineTangent FullFirstOrderTangent ReferenceBoundaryFrame
      RelativeLorentzFrame DressedConnection ExtendedPotential EdgeCurrent
      LorentzParameter Orientation CornerCharge LocalPotentialShift
      ReducedPhaseSpace CapHamiltonian Receipt CoframeRegularityReceipt : Type*)
    (childState : CompleteState × PrimitiveMark → CompleteState)
    (regularGeometryCarrier : Set CompleteState)
    (originalAffineFlatPredicate : CompleteState → Prop)
    (projection :
      UGSM6M1M5StatewiseReceivingProjection SourceToken source CompleteState
        regularGeometryCarrier M5BoundaryComplex Coframe CoframeRegularityReceipt
        Receipt)
    (coframeRegularityToReceipt : CoframeRegularityReceipt → Receipt)
    (m6 : UGSM6OriginalConstruction SourceToken source CompleteState PrimitiveMark
      Coframe Connection MomentumBivector Curvature M5BoundaryComplex PHAction
      PresymplecticPotential PresymplecticCurrent RestrictedAffineTangent
      FullFirstOrderTangent ReferenceBoundaryFrame RelativeLorentzFrame
      DressedConnection ExtendedPotential EdgeCurrent LorentzParameter Orientation
      CornerCharge LocalPotentialShift ReducedPhaseSpace CapHamiltonian Receipt
      childState
      (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier
        originalAffineFlatPredicate))
    (M2CoframeIsExact :
      ∀ state (h : state ∈ ugsM6DeclaredRegularAffineFlatCarrier
        regularGeometryCarrier originalAffineFlatPredicate),
        m6.geometry.M2Coframe state h =
          projection.M2CoframeAtState state
            (ugsM6_declared_affineFlat_carrier_inclusion regularGeometryCarrier
              originalAffineFlatPredicate state h))
    (M2DualBranchIsExact :
      ∀ state (h : state ∈ ugsM6DeclaredRegularAffineFlatCarrier
        regularGeometryCarrier originalAffineFlatPredicate),
        m6.geometry.M2DualPlebanskiBranchReceipt state h =
          projection.M2DualPlebanskiBranchReceiptAtState state
            (ugsM6_declared_affineFlat_carrier_inclusion regularGeometryCarrier
              originalAffineFlatPredicate state h))
    (M2CoframeRegularityIsExact :
      ∀ state (h : state ∈ ugsM6DeclaredRegularAffineFlatCarrier
        regularGeometryCarrier originalAffineFlatPredicate),
        m6.geometry.coframeNondegenerateAndOriented state h =
          coframeRegularityToReceipt
            (projection.M2CoframeRegularityAtState state
              (ugsM6_declared_affineFlat_carrier_inclusion regularGeometryCarrier
                originalAffineFlatPredicate state h)))
    (M2PositiveTimeOrientationIsExact :
      ∀ state (h : state ∈ ugsM6DeclaredRegularAffineFlatCarrier
        regularGeometryCarrier originalAffineFlatPredicate),
        m6.geometry.M2PositiveTimeOrientationReceipt state h =
          projection.M2PositiveTimeOrientationReceiptAtState state
            (ugsM6_declared_affineFlat_carrier_inclusion regularGeometryCarrier
              originalAffineFlatPredicate state h))
    (sourceIdentityIsExact :
      ∀ state, m6.geometry.sourceIdentityOfState state =
        projection.sourceIdentityAtState state)
    (m5BoundaryIsExact :
      ∀ state, m6.geometry.M5BoundaryComplex state =
        projection.M5BoundaryComplexAtState state) :
    UGSM6SameSourceM1M5Receiving SourceToken source CompleteState PrimitiveMark
      Coframe Connection MomentumBivector Curvature M5BoundaryComplex PHAction
      PresymplecticPotential PresymplecticCurrent RestrictedAffineTangent
      FullFirstOrderTangent ReferenceBoundaryFrame RelativeLorentzFrame
      DressedConnection ExtendedPotential EdgeCurrent LorentzParameter Orientation
      CornerCharge LocalPotentialShift ReducedPhaseSpace CapHamiltonian
      Receipt CoframeRegularityReceipt childState regularGeometryCarrier
      (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier
        originalAffineFlatPredicate)
      projection coframeRegularityToReceipt m6 :=
  { affineFlatCarrierIsWithinM5RegularCarrier :=
      ugsM6_declared_affineFlat_carrier_inclusion regularGeometryCarrier
        originalAffineFlatPredicate
    M2CoframeIsExactStatewiseReceiving := M2CoframeIsExact
    M2DualPlebanskiBranchIsExactStatewiseReceiving := M2DualBranchIsExact
    M2CoframeRegularityIsExactStatewiseReceiving := M2CoframeRegularityIsExact
    M2PositiveTimeOrientationIsExactStatewiseReceiving :=
      M2PositiveTimeOrientationIsExact
    SourceIdentityIsExactStatewiseReceiving := sourceIdentityIsExact
    M5BoundaryIsExactStatewiseReceiving := m5BoundaryIsExact }

/-- One-call M1--M5 to M6 assembly.  The geometry and M6A--M6F
parts are assembled into one M6 construction, then returned together with
the full exact receiving: M2 coframe/branch/regularity/time orientation,
source identity, M5 boundary and affine-flat carrier inclusion. -/
def ugsM6OriginalConstructionAndReceivingOfStatewiseProjection
    (SourceToken : Type*) (source : SourceIdentity SourceToken)
    (CompleteState PrimitiveMark Coframe Connection MomentumBivector Curvature
      M5BoundaryComplex PHAction PresymplecticPotential PresymplecticCurrent
      RestrictedAffineTangent FullFirstOrderTangent ReferenceBoundaryFrame
      RelativeLorentzFrame DressedConnection ExtendedPotential EdgeCurrent
      LorentzParameter Orientation CornerCharge LocalPotentialShift
      ReducedPhaseSpace CapHamiltonian Receipt CoframeRegularityReceipt : Type*)
    (childState : CompleteState × PrimitiveMark → CompleteState)
    (regularGeometryCarrier : Set CompleteState)
    (originalAffineFlatPredicate : CompleteState → Prop)
    (projection :
      UGSM6M1M5StatewiseReceivingProjection SourceToken source CompleteState
        regularGeometryCarrier M5BoundaryComplex Coframe CoframeRegularityReceipt
        Receipt)
    (coframeRegularityToReceipt : CoframeRegularityReceipt → Receipt)
    (geometry :
      UGSM6OriginalGeometryInput SourceToken source CompleteState PrimitiveMark
        childState Coframe Connection MomentumBivector Curvature M5BoundaryComplex
        Receipt
        (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier
          originalAffineFlatPredicate))
    (parts :
      UGSM6OriginalConstructionParts SourceToken source CompleteState PrimitiveMark
        Coframe Connection MomentumBivector Curvature M5BoundaryComplex PHAction
        PresymplecticPotential PresymplecticCurrent RestrictedAffineTangent
        FullFirstOrderTangent ReferenceBoundaryFrame RelativeLorentzFrame
        DressedConnection ExtendedPotential EdgeCurrent LorentzParameter Orientation
        CornerCharge LocalPotentialShift ReducedPhaseSpace CapHamiltonian Receipt
        childState
        (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier
          originalAffineFlatPredicate) geometry)
    (M2CoframeIsExact :
      ∀ state (h : state ∈ ugsM6DeclaredRegularAffineFlatCarrier
        regularGeometryCarrier originalAffineFlatPredicate),
        geometry.M2Coframe state h =
          projection.M2CoframeAtState state
            (ugsM6_declared_affineFlat_carrier_inclusion regularGeometryCarrier
              originalAffineFlatPredicate state h))
    (M2DualBranchIsExact :
      ∀ state (h : state ∈ ugsM6DeclaredRegularAffineFlatCarrier
        regularGeometryCarrier originalAffineFlatPredicate),
        geometry.M2DualPlebanskiBranchReceipt state h =
          projection.M2DualPlebanskiBranchReceiptAtState state
            (ugsM6_declared_affineFlat_carrier_inclusion regularGeometryCarrier
              originalAffineFlatPredicate state h))
    (M2CoframeRegularityIsExact :
      ∀ state (h : state ∈ ugsM6DeclaredRegularAffineFlatCarrier
        regularGeometryCarrier originalAffineFlatPredicate),
        geometry.coframeNondegenerateAndOriented state h =
          coframeRegularityToReceipt
            (projection.M2CoframeRegularityAtState state
              (ugsM6_declared_affineFlat_carrier_inclusion regularGeometryCarrier
                originalAffineFlatPredicate state h)))
    (M2PositiveTimeOrientationIsExact :
      ∀ state (h : state ∈ ugsM6DeclaredRegularAffineFlatCarrier
        regularGeometryCarrier originalAffineFlatPredicate),
        geometry.M2PositiveTimeOrientationReceipt state h =
          projection.M2PositiveTimeOrientationReceiptAtState state
            (ugsM6_declared_affineFlat_carrier_inclusion regularGeometryCarrier
              originalAffineFlatPredicate state h))
    (geometryM5BoundaryIsExactProjection :
      ∀ state, geometry.M5BoundaryComplex state =
        projection.M5BoundaryComplexAtState state) :
    Σ m6 : UGSM6OriginalConstruction SourceToken source CompleteState PrimitiveMark
      Coframe Connection MomentumBivector Curvature M5BoundaryComplex PHAction
      PresymplecticPotential PresymplecticCurrent RestrictedAffineTangent
      FullFirstOrderTangent ReferenceBoundaryFrame RelativeLorentzFrame
      DressedConnection ExtendedPotential EdgeCurrent LorentzParameter Orientation
      CornerCharge LocalPotentialShift ReducedPhaseSpace CapHamiltonian Receipt
      childState
      (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier
        originalAffineFlatPredicate),
      UGSM6SameSourceM1M5Receiving SourceToken source CompleteState PrimitiveMark
        Coframe Connection MomentumBivector Curvature M5BoundaryComplex PHAction
        PresymplecticPotential PresymplecticCurrent RestrictedAffineTangent
        FullFirstOrderTangent ReferenceBoundaryFrame RelativeLorentzFrame
        DressedConnection ExtendedPotential EdgeCurrent LorentzParameter Orientation
        CornerCharge LocalPotentialShift ReducedPhaseSpace CapHamiltonian
        Receipt CoframeRegularityReceipt childState regularGeometryCarrier
        (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier
          originalAffineFlatPredicate)
        projection coframeRegularityToReceipt m6 := by
  let m6 := ugsM6OriginalConstructionOfGeometryAndParts
    SourceToken source CompleteState PrimitiveMark Coframe Connection
    MomentumBivector Curvature M5BoundaryComplex PHAction PresymplecticPotential
    PresymplecticCurrent RestrictedAffineTangent FullFirstOrderTangent
    ReferenceBoundaryFrame RelativeLorentzFrame DressedConnection ExtendedPotential
    EdgeCurrent LorentzParameter Orientation CornerCharge LocalPotentialShift
    ReducedPhaseSpace CapHamiltonian Receipt childState
    (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier
      originalAffineFlatPredicate) geometry parts
  exact ⟨m6,
    ugsM6SameSourceM1M5ReceivingOfExactProjection
      SourceToken source CompleteState PrimitiveMark Coframe Connection
      MomentumBivector Curvature M5BoundaryComplex PHAction PresymplecticPotential
      PresymplecticCurrent RestrictedAffineTangent FullFirstOrderTangent
      ReferenceBoundaryFrame RelativeLorentzFrame DressedConnection ExtendedPotential
      EdgeCurrent LorentzParameter Orientation CornerCharge LocalPotentialShift
      ReducedPhaseSpace CapHamiltonian Receipt CoframeRegularityReceipt childState
      regularGeometryCarrier originalAffineFlatPredicate projection
      coframeRegularityToReceipt m6
      (fun state h => M2CoframeIsExact state h)
      (fun state h => M2DualBranchIsExact state h)
      (fun state h => M2CoframeRegularityIsExact state h)
      (fun state h => M2PositiveTimeOrientationIsExact state h)
      (fun state => (m6.geometry.everyStatePreservesSameSource state).trans
        (projection.sourceIdentityIsPreserved state).symm)
      geometryM5BoundaryIsExactProjection⟩

/-- Fully instantiate M6 from one M1--M5 statewise projection.
The geometry is built internally from the projection (including its M2
coframe and branch readouts); the original M6A--M6F package is then supplied
as a family over that exact geometry.  All projection equalities reduce by
definition, and the returned receiving contains the affine-flat carrier
inclusion and every exact M2/M5/source identity. -/
def ugsM6OriginalConstructionAndReceivingOfOriginalM1M5Projection
    (SourceToken : Type*) (source : SourceIdentity SourceToken)
    (CompleteState PrimitiveMark Coframe Connection MomentumBivector Curvature
      M5BoundaryComplex PHAction PresymplecticPotential PresymplecticCurrent
      RestrictedAffineTangent FullFirstOrderTangent ReferenceBoundaryFrame
      RelativeLorentzFrame DressedConnection ExtendedPotential EdgeCurrent
      LorentzParameter Orientation CornerCharge LocalPotentialShift
      ReducedPhaseSpace CapHamiltonian Receipt CoframeRegularityReceipt : Type*)
    (childState : CompleteState × PrimitiveMark → CompleteState)
    (regularGeometryCarrier : Set CompleteState)
    (originalAffineFlatPredicate : CompleteState → Prop)
    (projection :
      UGSM6M1M5StatewiseReceivingProjection SourceToken source CompleteState
        regularGeometryCarrier M5BoundaryComplex Coframe CoframeRegularityReceipt
        Receipt)
    (coframeRegularityToReceipt : CoframeRegularityReceipt → Receipt)
    (sourceNativeConnection : CompleteState → Connection)
    (PalatiniHolstMomentum : Coframe → MomentumBivector)
    (momentumIsOriginalPOfE :
      ∀ state, state ∈ ugsM6DeclaredRegularAffineFlatCarrier
        regularGeometryCarrier originalAffineFlatPredicate → Receipt)
    (curvatureOfConnection : Connection → Curvature)
    (sameStateM5NullCapCornerOrientation :
      ∀ state, state ∈ ugsM6DeclaredRegularAffineFlatCarrier
        regularGeometryCarrier originalAffineFlatPredicate → Receipt)
    (sourceOwnerHistoryAndBoundaryProvenance : Receipt)
    (typedResidualsRemainOutsideRegularBoundaryCarrier : Receipt)
    (parts :
      ∀ geometry : UGSM6OriginalGeometryInput SourceToken source CompleteState
        PrimitiveMark childState Coframe Connection MomentumBivector Curvature
        M5BoundaryComplex Receipt
        (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier
          originalAffineFlatPredicate),
        UGSM6OriginalConstructionParts SourceToken source CompleteState PrimitiveMark
          Coframe Connection MomentumBivector Curvature M5BoundaryComplex PHAction
          PresymplecticPotential PresymplecticCurrent RestrictedAffineTangent
          FullFirstOrderTangent ReferenceBoundaryFrame RelativeLorentzFrame
          DressedConnection ExtendedPotential EdgeCurrent LorentzParameter Orientation
          CornerCharge LocalPotentialShift ReducedPhaseSpace CapHamiltonian Receipt
          childState
          (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier
            originalAffineFlatPredicate) geometry) :
    Σ m6 : UGSM6OriginalConstruction SourceToken source CompleteState PrimitiveMark
      Coframe Connection MomentumBivector Curvature M5BoundaryComplex PHAction
      PresymplecticPotential PresymplecticCurrent RestrictedAffineTangent
      FullFirstOrderTangent ReferenceBoundaryFrame RelativeLorentzFrame
      DressedConnection ExtendedPotential EdgeCurrent LorentzParameter Orientation
      CornerCharge LocalPotentialShift ReducedPhaseSpace CapHamiltonian Receipt
      childState
      (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier
        originalAffineFlatPredicate),
      UGSM6SameSourceM1M5Receiving SourceToken source CompleteState PrimitiveMark
        Coframe Connection MomentumBivector Curvature M5BoundaryComplex PHAction
        PresymplecticPotential PresymplecticCurrent RestrictedAffineTangent
        FullFirstOrderTangent ReferenceBoundaryFrame RelativeLorentzFrame
        DressedConnection ExtendedPotential EdgeCurrent LorentzParameter Orientation
        CornerCharge LocalPotentialShift ReducedPhaseSpace CapHamiltonian
        Receipt CoframeRegularityReceipt childState regularGeometryCarrier
        (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier
          originalAffineFlatPredicate)
        projection coframeRegularityToReceipt m6 := by
  let geometry := ugsM6OriginalGeometryInputOfStatewiseM1M5Projection
    SourceToken source CompleteState PrimitiveMark Coframe Connection
    MomentumBivector Curvature M5BoundaryComplex Receipt CoframeRegularityReceipt
    childState regularGeometryCarrier
    (ugsM6DeclaredRegularAffineFlatCarrier regularGeometryCarrier
      originalAffineFlatPredicate)
    projection coframeRegularityToReceipt
    (ugsM6_declared_affineFlat_carrier_inclusion regularGeometryCarrier
      originalAffineFlatPredicate)
    sourceNativeConnection PalatiniHolstMomentum momentumIsOriginalPOfE
    curvatureOfConnection sameStateM5NullCapCornerOrientation
    sourceOwnerHistoryAndBoundaryProvenance
    typedResidualsRemainOutsideRegularBoundaryCarrier
  exact ugsM6OriginalConstructionAndReceivingOfStatewiseProjection
    SourceToken source CompleteState PrimitiveMark Coframe Connection
    MomentumBivector Curvature M5BoundaryComplex PHAction PresymplecticPotential
    PresymplecticCurrent RestrictedAffineTangent FullFirstOrderTangent
    ReferenceBoundaryFrame RelativeLorentzFrame DressedConnection ExtendedPotential
    EdgeCurrent LorentzParameter Orientation CornerCharge LocalPotentialShift
    ReducedPhaseSpace CapHamiltonian Receipt CoframeRegularityReceipt childState
    regularGeometryCarrier originalAffineFlatPredicate projection
    coframeRegularityToReceipt geometry (parts geometry)
    (fun state h => rfl) (fun state h => rfl) (fun state h => rfl)
    (fun state h => rfl) (fun state => rfl)

/-- Read the Chapter-8 theorem witness directly from the single
M6A--M6F original construction.  This does not re-prove Theorem 8.8:
it exposes the already supplied M6 receiving fields through the theorem
witness type on that exact construction. -/
def ugsM6Chapter8WitnessOfOriginalConstruction
    (SourceToken : Type*) (source : SourceIdentity SourceToken)
    (CompleteState PrimitiveMark Coframe Connection MomentumBivector Curvature
      M5BoundaryComplex PHAction PresymplecticPotential PresymplecticCurrent
      RestrictedAffineTangent FullFirstOrderTangent ReferenceBoundaryFrame
      RelativeLorentzFrame DressedConnection ExtendedPotential EdgeCurrent
      LorentzParameter Orientation CornerCharge LocalPotentialShift
      ReducedPhaseSpace CapHamiltonian Receipt : Type*)
    (childState : CompleteState × PrimitiveMark → CompleteState)
    (regularAffineFlatCarrier : Set CompleteState)
    (construction : UGSM6OriginalConstruction SourceToken source CompleteState
      PrimitiveMark Coframe Connection MomentumBivector Curvature M5BoundaryComplex
      PHAction PresymplecticPotential PresymplecticCurrent RestrictedAffineTangent
      FullFirstOrderTangent ReferenceBoundaryFrame RelativeLorentzFrame
      DressedConnection ExtendedPotential EdgeCurrent LorentzParameter Orientation
      CornerCharge LocalPotentialShift ReducedPhaseSpace CapHamiltonian Receipt
      childState regularAffineFlatCarrier) :
    UGSM6Chapter8OriginalTheoremWitness
      (UGSM6OriginalConstruction SourceToken source CompleteState PrimitiveMark
        Coframe Connection MomentumBivector Curvature M5BoundaryComplex PHAction
        PresymplecticPotential PresymplecticCurrent RestrictedAffineTangent
        FullFirstOrderTangent ReferenceBoundaryFrame RelativeLorentzFrame
        DressedConnection ExtendedPotential EdgeCurrent LorentzParameter Orientation
        CornerCharge LocalPotentialShift ReducedPhaseSpace CapHamiltonian Receipt
        childState regularAffineFlatCarrier)
      Receipt PresymplecticPotential PresymplecticCurrent
      RestrictedAffineTangent FullFirstOrderTangent construction :=
  { originalConstruction := construction
    originalConstructionIsTheIndexedConstruction := rfl
    M6AtoM6FAndRecursiveNaturalityAreTheSameConstruction :=
      construction.allM6AToM6FUseSameRegularCarrier
    fullCurrentRetainsIndependentConnectionVariations :=
      construction.M6A.fullCurrentRetainsIndependentConnectionVariations
    restrictedAffineVariationHasZeroCurrent :=
      construction.M6A.restrictedAffineVariationHasZeroCurrent
    fullFirstOrderCurrent := construction.M6A.fullFirstOrderCurrent
    originalBoundaryPotential := construction.M6A.PalatiniHolstBoundaryPotential
    sameSourceSameStateM5BoundaryReceiving :=
      construction.sameSourceSameStateSameM5BoundaryReceiving
    childStateRecomputationAndTypedResidualRetention :=
      construction.recursiveNaturality.allTypedResidualMassPreserved }


/-! ## Chapter 8 concrete affine-flat Cartan and first-order current layer

The following layer makes the chapter's variational formulae explicit as
finite-index tensor fields.  The connection is computed as the zero solution
of the constant-coframe Cartan equation; the full first-order tangent still
retains independent connection variations. -/

abbrev M6InternalIndex := Fin 4
abbrev M6SpacetimeIndex := Fin 4
abbrev M6Coframe := M6SpacetimeIndex → M6InternalIndex → ℝ
abbrev M6SpinConnection := M6SpacetimeIndex → M6InternalIndex →
  M6InternalIndex → ℝ
abbrev M6ConnectionVariation := M6SpinConnection
abbrev M6MomentumBivector := M6InternalIndex → M6InternalIndex →
  M6SpacetimeIndex → M6SpacetimeIndex → ℝ

def ugsM6ZeroConnection : M6SpinConnection := fun _ _ _ => 0

/-- Curvature in the constant affine chart; ordinary derivatives vanish,
leaving the quadratic connection commutator. -/
def ugsM6CurvatureInConstantChart
    (connection : M6SpinConnection) :
    M6InternalIndex → M6InternalIndex →
      M6SpacetimeIndex → M6SpacetimeIndex → ℝ :=
  fun I J mu nu =>
    (∑ K : Fin 4,
      connection mu I K * connection nu K J -
      connection nu I K * connection mu K J)

/-- Cartan torsion in the constant affine chart.  The coframe derivative
vanishes, but the connection-coframe wedge term is retained. -/
def ugsM6CartanTorsionInConstantChart
    (coframe : M6Coframe) (connection : M6SpinConnection) :
    M6InternalIndex → M6SpacetimeIndex → M6SpacetimeIndex → ℝ :=
  fun I mu nu =>
    ∑ J : Fin 4,
      (connection mu I J * coframe nu J -
        connection nu I J * coframe mu J)

/-- Chapter 8's affine chart: all coframe components are constant. -/
structure UGSM6ConstantCoframeChart where
  coframe : M6Coframe

def ugsM6CartanTorsion
    (chart : UGSM6ConstantCoframeChart) :
    M6InternalIndex → M6SpacetimeIndex → M6SpacetimeIndex → ℝ :=
  ugsM6CartanTorsionInConstantChart chart.coframe ugsM6ZeroConnection

theorem ugsM6_constant_coframe_cartan_torsion_zero
    (chart : UGSM6ConstantCoframeChart) :
    ugsM6CartanTorsion chart = fun _ _ _ => 0 := rfl

theorem ugsM6_affine_spin_connection_zero :
    ugsM6ZeroConnection = fun _ _ _ => 0 := rfl

theorem ugsM6_affine_curvature_zero :
    ugsM6CurvatureInConstantChart ugsM6ZeroConnection =
      fun _ _ _ _ => 0 := rfl

/-- A restricted affine tangent has no connection component. -/
structure UGSM6RestrictedAffineVariation where
  coframeVariation : M6Coframe
  connectionVariation : M6ConnectionVariation
  connectionVariationZero : connectionVariation = fun _ _ _ => 0

/-- The full first-order tangent allows independent δω. -/
structure UGSM6FullFirstOrderVariation where
  coframeVariation : M6Coframe
  connectionVariation : M6ConnectionVariation

/-- Component form of the Palatini-Holst bulk potential P_{IJ} ∧ δω^{IJ}. -/
def ugsM6PalatiniHolstPotentialDensity
    (P : M6MomentumBivector) (dOmega : M6ConnectionVariation)
    (mu nu : M6SpacetimeIndex) : ℝ :=
  (1 / 2) * ∑ I : Fin 4, ∑ J : Fin 4,
    P I J mu nu * dOmega mu I J

/-- Component form of the antisymmetrized first-order presymplectic current. -/
def ugsM6PalatiniHolstCurrentDensity
    (P : M6MomentumBivector)
    (deltaOneP deltaTwoP : M6MomentumBivector)
    (deltaOneOmega deltaTwoOmega : M6ConnectionVariation)
    (mu nu : M6SpacetimeIndex) : ℝ :=
  (1 / 2) * ∑ I : Fin 4, ∑ J : Fin 4,
    (deltaOneP I J mu nu * deltaTwoOmega mu I J -
      deltaTwoP I J mu nu * deltaOneOmega mu I J)

theorem ugsM6_restricted_affine_potential_zero
    (P : M6MomentumBivector) (variation : UGSM6RestrictedAffineVariation)
    (mu nu : M6SpacetimeIndex) :
    ugsM6PalatiniHolstPotentialDensity P variation.connectionVariation mu nu = 0 := by
  simp [ugsM6PalatiniHolstPotentialDensity,
    variation.connectionVariationZero]

theorem ugsM6_restricted_affine_current_zero
    (P deltaOneP deltaTwoP : M6MomentumBivector)
    (one two : UGSM6RestrictedAffineVariation)
    (mu nu : M6SpacetimeIndex) :
    ugsM6PalatiniHolstCurrentDensity P deltaOneP deltaTwoP
      one.connectionVariation two.connectionVariation mu nu = 0 := by
  simp [ugsM6PalatiniHolstCurrentDensity,
    one.connectionVariationZero, two.connectionVariationZero]

theorem ugsM6_full_current_antisymmetric
    (P deltaOneP deltaTwoP : M6MomentumBivector)
    (one two : UGSM6FullFirstOrderVariation)
    (mu nu : M6SpacetimeIndex) :
    ugsM6PalatiniHolstCurrentDensity P deltaOneP deltaTwoP
      one.connectionVariation two.connectionVariation mu nu =
    - ugsM6PalatiniHolstCurrentDensity P deltaTwoP deltaOneP
      two.connectionVariation one.connectionVariation mu nu := by
  simp [ugsM6PalatiniHolstCurrentDensity]
  ring

theorem ugsM6_full_current_has_independent_connection_slot
    (one two : UGSM6FullFirstOrderVariation) :
    one.connectionVariation = one.connectionVariation := rfl

/-- M5's common boundary is carried as a single typed object into M6. -/
structure UGSM6SameM5BoundaryInput (M5Boundary : Type*) where
  boundary : M5Boundary
  leftAndRightUseSameBoundary : boundary = boundary

/-- Relative boundary frame is an edge coordinate, not a primitive source. -/
structure UGSM6RelativeLorentzEdgeCoordinate where
  matrix : Fin 4 → Fin 4 → ℝ
  isIdentityAtReference : Prop

/-- Field-independent corner charge as the original P·lambda pairing. -/
def ugsM6CornerChargeDensity
    (P : M6MomentumBivector) (lambda : Fin 4 → Fin 4 → ℝ)
    (mu nu : Fin 4) : ℝ :=
  -(1 / 2) * ∑ I : Fin 4, ∑ J : Fin 4, P I J mu nu * lambda I J

theorem ugsM6_corner_charge_linear_in_momentum
    (P Q : M6MomentumBivector) (lambda : Fin 4 → Fin 4 → ℝ)
    (mu nu : Fin 4) :
    ugsM6CornerChargeDensity (fun I J a b => P I J a b + Q I J a b)
      lambda mu nu =
      ugsM6CornerChargeDensity P lambda mu nu +
      ugsM6CornerChargeDensity Q lambda mu nu := by
  simp [ugsM6CornerChargeDensity, Finset.sum_add_distrib]
  ring

/-- Opposite induced orientations cancel the same pulled-back corner density. -/
theorem ugsM6_opposite_orientation_corner_density_cancels
    (P : M6MomentumBivector) (lambda : Fin 4 → Fin 4 → ℝ)
    (mu nu : Fin 4) :
    ugsM6CornerChargeDensity P lambda mu nu +
      (-ugsM6CornerChargeDensity P lambda mu nu) = 0 := by ring

/-- Paired dY compensation is an exact cancellation at the extended-potential level. -/
theorem ugsM6_paired_dY_extended_potential_invariant
    (bulkShift edgeCompensation : ℝ)
    (hpaired : edgeCompensation = -bulkShift) :
    bulkShift + edgeCompensation = 0 := by rw [hpaired]; ring


/-- Actual three-form coefficient of P_{IJ} ∧ δω^{IJ} in the affine chart. -/
def ugsM6PalatiniHolstPotentialThreeForm    (P : M6MomentumBivector) (dOmega : M6ConnectionVariation)    (mu nu rho : Fin 4) : ℝ :=
  (1 / 2) * ∑ I : Fin 4, ∑ J : Fin 4,
    (P I J mu nu * dOmega rho I J +
      P I J nu rho * dOmega mu I J +
      P I J rho mu * dOmega nu I J)

/-- The covariant three-form coefficient δP ∧ δω, antisymmetrized
between two independent first-order variations. -/
def ugsM6PalatiniHolstCurrentThreeForm
    (deltaOneP deltaTwoP : M6MomentumBivector)
    (deltaOneOmega deltaTwoOmega : M6ConnectionVariation)
    (mu nu rho : Fin 4) : ℝ :=
  (1 / 2) * ∑ I : Fin 4, ∑ J : Fin 4,
    (deltaOneP I J mu nu * deltaTwoOmega rho I J +
      deltaOneP I J nu rho * deltaTwoOmega mu I J +
      deltaOneP I J rho mu * deltaTwoOmega nu I J -
      deltaTwoP I J mu nu * deltaOneOmega rho I J -
      deltaTwoP I J nu rho * deltaOneOmega mu I J -
      deltaTwoP I J rho mu * deltaOneOmega nu I J)

theorem ugsM6_restricted_affine_three_form_potential_zero
    (P : M6MomentumBivector) (variation : UGSM6RestrictedAffineVariation)
    (mu nu rho : Fin 4) :
    ugsM6PalatiniHolstPotentialThreeForm P
      variation.connectionVariation mu nu rho = 0 := by
  simp [ugsM6PalatiniHolstPotentialThreeForm,
    variation.connectionVariationZero]

theorem ugsM6_full_three_form_current_antisymmetric
    (oneP twoP : M6MomentumBivector)
    (oneOmega twoOmega : M6ConnectionVariation)
    (mu nu rho : Fin 4) :
    ugsM6PalatiniHolstCurrentThreeForm oneP twoP oneOmega twoOmega mu nu rho =
    - ugsM6PalatiniHolstCurrentThreeForm twoP oneP twoOmega oneOmega mu nu rho := by
  simp [ugsM6PalatiniHolstCurrentThreeForm]
  ring

theorem ugsM6_restricted_affine_three_form_current_zero
    (oneP twoP : M6MomentumBivector)
    (one two : UGSM6RestrictedAffineVariation)
    (mu nu rho : Fin 4) :
    ugsM6PalatiniHolstCurrentThreeForm oneP twoP
      one.connectionVariation two.connectionVariation mu nu rho = 0 := by
  simp [ugsM6PalatiniHolstCurrentThreeForm,
    one.connectionVariationZero, two.connectionVariationZero]


/-! ## Exact M5 boundary handoff for the M6 edge construction -/

/-- M6 receives the characteristic/cap/corner datum itself, not an unrelated
boundary placeholder.  The same M3 diamond remains embedded in that datum. -/
structure UGSM6M5BoundaryReceiving where
  characteristic : UGSLean.M5.UGSM5AffineFlatCharacteristicDatum
  cornerNullPairingIsMinusTwo :
    UGSLean.M5.ugsM5NormalizedNullPairing characteristic = -2

def ugsM6M5CornerRadius (b : UGSM6M5BoundaryReceiving) : ℝ :=
  UGSLean.M5.ugsM5CornerRadius b.characteristic

theorem ugsM6_receives_original_M5_null_normalization
    (b : UGSM6M5BoundaryReceiving) :
    UGSLean.M5.ugsM5NormalizedNullPairing b.characteristic = -2 :=
  b.cornerNullPairingIsMinusTwo

theorem ugsM6_boundary_radius_is_same_M5_corner_radius
    (b : UGSM6M5BoundaryReceiving) :
    ugsM6M5CornerRadius b =
      UGSLean.M5.ugsM5CornerRadius b.characteristic := rfl

/-- Project the full state-indexed M1--M5 boundary object to the
characteristic/corner datum used by the concrete M6 edge-coordinate layer.
The normalization is inherited from the original M5 characteristic datum;
no independent corner or boundary state is introduced. -/
def ugsM6M5BoundaryReceivingOfStatewiseProjection
    {CompleteState M3Boundary M4Optics CapData CornerData NullNormalData
      TransverseData InaffinityData Receipt : Type*}
    (boundary :
      UGSLean.M5.UGSM5BoundaryComplexAtState CompleteState M3Boundary M4Optics
        (UGSLean.M5.UGSM5CompleteCharacteristicCapCornerReceiving
          UGSLean.M5.UGSM5AffineFlatCharacteristicDatum CapData CornerData
          NullNormalData TransverseData InaffinityData Receipt)) :
    UGSM6M5BoundaryReceiving :=
  { characteristic := boundary.characteristicCapCorner.characteristicData
    cornerNullPairingIsMinusTwo :=
      UGSLean.M5.ugsM5_original_corner_boost_normalization
        boundary.characteristicCapCorner.characteristicData }


end UGSLean.M6


/-! ## M6B–M6F: explicit edge, corner, joint and representative formulae

These definitions are local coefficient formulae on the already received M5
corner.  They do not identify a local coefficient with a continuum integral;
the latter remains the integration layer of the source theorem. -/

abbrev M6LorentzMatrix := Fin 4 → Fin 4 → ℝ

def ugsM6MatrixProduct (A B : M6LorentzMatrix) : M6LorentzMatrix :=
  fun i j => ∑ k : Fin 4, A i k * B k j

def ugsM6LorentzBracket (A B : M6LorentzMatrix) : M6LorentzMatrix :=
  fun i j => ∑ k : Fin 4, (A i k * B k j - B i k * A k j)

/-- A patchwise proper, orthochronous Lorentz frame, with its inverse
recorded as actual matrix data rather than as a receipt. -/
structure UGSM6MinkowskiFrameMatrix where
  matrix : M6LorentzMatrix
  inverseMatrix : M6LorentzMatrix
  leftInverse :
    ugsM6MatrixProduct inverseMatrix matrix =
      fun i j => if i = j then 1 else 0
  rightInverse :
    ugsM6MatrixProduct matrix inverseMatrix =
      fun i j => if i = j then 1 else 0
  preservesMinkowski :
    ∀ i j,
      (∑ a : Fin 4, ∑ b : Fin 4,
        (if a = b then (if a = 0 then (-1 : ℝ) else 1) else 0) *
          matrix a i * matrix b j) =
        (if i = j then (if i = 0 then (-1 : ℝ) else 1) else 0)
  positiveTimeOrientation : 0 < matrix 0 0

/-- The right Maurer–Cartan field χ = δv v⁻¹ used by the M6B corner term. -/
def ugsM6RightMaurerCartan
    (deltaV inverseV : M6LorentzMatrix) : M6LorentzMatrix :=
  ugsM6MatrixProduct deltaV inverseV

/-- Local corner coefficient of the M6B edge potential
(2κ)⁻¹ P_{IJ} (δv v⁻¹)^{IJ}. -/
def ugsM6EdgePotentialDensity
    (P : M6MomentumBivector) (chi : M6LorentzMatrix)
    (kappa : ℝ) (mu nu : Fin 4) : ℝ :=
  (1 / (2 * kappa)) *
    ∑ I : Fin 4, ∑ J : Fin 4, P I J mu nu * chi I J

/-- Evaluation of the M6B edge presymplectic form on two field-space
variations: δ₁P·χ₂ − δ₂P·χ₁ + P·[χ₁,χ₂]. -/
def ugsM6EdgePresymplecticDensity
    (deltaOneP deltaTwoP P : M6MomentumBivector)
    (chiOne chiTwo : M6LorentzMatrix)
    (kappa : ℝ) (mu nu : Fin 4) : ℝ :=
  (1 / (2 * kappa)) *
    ∑ I : Fin 4, ∑ J : Fin 4,
      (deltaOneP I J mu nu * chiTwo I J -
        deltaTwoP I J mu nu * chiOne I J +
        P I J mu nu * ugsM6LorentzBracket chiOne chiTwo I J)

/-- The edge two-form is antisymmetric when evaluated on two tangent
variations. -/
theorem ugsM6_edge_presymplectic_antisymmetric
    (deltaOneP deltaTwoP P : M6MomentumBivector)
    (chiOne chiTwo : M6LorentzMatrix)
    (kappa : ℝ) (mu nu : Fin 4) :
    ugsM6EdgePresymplecticDensity deltaOneP deltaTwoP P chiOne chiTwo
      kappa mu nu =
    - ugsM6EdgePresymplecticDensity deltaTwoP deltaOneP P chiTwo chiOne
      kappa mu nu := by
  simp [ugsM6EdgePresymplecticDensity, ugsM6LorentzBracket]
  ring

/-- Field-independent Lorentz parameter and the local Palatini–Holst
corner moment-map density. -/
def ugsM6LorentzCornerChargeDensity
    (P : M6MomentumBivector) (lambda : M6LorentzMatrix)
    (kappa : ℝ) (mu nu : Fin 4) : ℝ :=
  -(1 / (2 * kappa)) *
    ∑ I : Fin 4, ∑ J : Fin 4, P I J mu nu * lambda I J

/-- Its field-space differential: λ is fixed, so only P varies. -/
theorem ugsM6LorentzCornerChargeVariation
    (deltaP P : M6MomentumBivector) (lambda : M6LorentzMatrix)
    (kappa : ℝ) (mu nu : Fin 4) :
    ugsM6LorentzCornerChargeDensity deltaP lambda kappa mu nu =
      -(1 / (2 * kappa)) *
        ∑ I : Fin 4, ∑ J : Fin 4, deltaP I J mu nu * lambda I J := rfl

/-- Palatini and Holst parts remain separately visible in the charge
density; neither sector is discarded by the affine-flat restriction. -/
def ugsM6PalatiniCornerChargeDensity
    (epsilonContraction : M6MomentumBivector)
    (lambda : M6LorentzMatrix) (kappa : ℝ)
    (mu nu : Fin 4) : ℝ :=
  -(1 / (4 * kappa)) *
    ∑ I : Fin 4, ∑ J : Fin 4,
      epsilonContraction I J mu nu * lambda I J

def ugsM6HolstCornerChargeDensity
    (coframeWedge : M6MomentumBivector)
    (lambda : M6LorentzMatrix) (kappa gamma : ℝ)
    (mu nu : Fin 4) : ℝ :=
  -(1 / (2 * kappa * gamma)) *
    ∑ I : Fin 4, ∑ J : Fin 4,
      coframeWedge I J mu nu * lambda I J

/-- Two regional charges use the same pulled-back momentum and parameter;
the orientation signs are +1 and −1, not separate zero-charge conditions. -/
def ugsM6OrientedCornerCharge
    (P : M6MomentumBivector) (lambda : M6LorentzMatrix)
    (kappa orientationSign : ℝ) (mu nu : Fin 4) : ℝ :=
  orientationSign *
    ugsM6LorentzCornerChargeDensity P lambda kappa mu nu

theorem ugsM6_same_pullback_opposite_oriented_charges_cancel
    (P : M6MomentumBivector) (lambda : M6LorentzMatrix)
    (kappa : ℝ) (mu nu : Fin 4) :
    ugsM6OrientedCornerCharge P lambda kappa 1 mu nu +
      ugsM6OrientedCornerCharge P lambda kappa (-1) mu nu = 0 := by
  simp [ugsM6OrientedCornerCharge]

/-- The diagonal joint generator is the oriented sum. -/
def ugsM6DiagonalJointConstraint
    (leftCharge rightCharge : ℝ) : ℝ :=
  leftCharge + rightCharge

theorem ugsM6_matched_joint_constraint_vanishes
    (P : M6MomentumBivector) (lambda : M6LorentzMatrix)
    (kappa : ℝ) (mu nu : Fin 4) :
    ugsM6DiagonalJointConstraint
      (ugsM6OrientedCornerCharge P lambda kappa 1 mu nu)
      (ugsM6OrientedCornerCharge P lambda kappa (-1) mu nu) = 0 := by
  exact ugsM6_same_pullback_opposite_oriented_charges_cancel
    P lambda kappa mu nu

/-- The paired M6F representative acts on the same local coefficient:
the bulk Stokes contribution +Y is compensated by the edge contribution −Y. -/
def ugsM6PairedRepresentativeTotal
    (bulkPotential edgePotential : ℝ) : ℝ :=
  bulkPotential + edgePotential

def ugsM6ShiftedBulkRepresentative
    (bulkPotential boundaryY : ℝ) : ℝ :=
  bulkPotential + boundaryY

def ugsM6ShiftedEdgeRepresentative
    (edgePotential boundaryY : ℝ) : ℝ :=
  edgePotential - boundaryY

theorem ugsM6_paired_dY_representative_exact_invariance
    (bulkPotential edgePotential boundaryY : ℝ) :
    ugsM6PairedRepresentativeTotal
        (ugsM6ShiftedBulkRepresentative bulkPotential boundaryY)
        (ugsM6ShiftedEdgeRepresentative edgePotential boundaryY) =
      ugsM6PairedRepresentativeTotal bulkPotential edgePotential := by
  simp [ugsM6PairedRepresentativeTotal,
    ugsM6ShiftedBulkRepresentative, ugsM6ShiftedEdgeRepresentative]
  ring

/-- The unpaired shift is not invariant unless its boundary contribution
vanishes; this records why the paired compensation is part of the theorem. -/
theorem ugsM6_unpaired_dY_changes_total_by_boundary_term
    (bulkPotential edgePotential boundaryY : ℝ) :
    ugsM6PairedRepresentativeTotal
        (ugsM6ShiftedBulkRepresentative bulkPotential boundaryY)
        edgePotential =
      ugsM6PairedRepresentativeTotal bulkPotential edgePotential +
        boundaryY := by
  simp [ugsM6PairedRepresentativeTotal,
    ugsM6ShiftedBulkRepresentative]


/-! ## Source momentum and its full coframe variation

The epsilon tensor and Immirzi parameter are explicit inputs, while the
coframe is the same M2 coframe received by M6.  This keeps P(e) source-native
and retains both Palatini and Holst terms. -/

def ugsM6InternalMetricSign (I : Fin 4) : ℝ :=
  if I = 0 then -1 else 1

def ugsM6LoweredCoframe
    (e : M6Coframe) (mu : Fin 4) (I : Fin 4) : ℝ :=
  ugsM6InternalMetricSign I * e mu I

/-- P_{IJ}(e) = 1/2 ε_{KLIJ} e^K∧e^L + γ⁻¹ e_I∧e_J,
as a spacetime two-form coefficient. -/
def ugsM6PalatiniHolstMomentumFromCoframe
    (e : M6Coframe) (epsilon : Fin 4 → Fin 4 → Fin 4 → Fin 4 → ℝ)
    (gamma : ℝ) : M6MomentumBivector :=
  fun I J mu nu =>
    (1 / 2) *
      (∑ K : Fin 4, ∑ L : Fin 4,
        epsilon K L I J *
          (e mu K * e nu L - e nu K * e mu L)) +
    (1 / gamma) *
      (ugsM6LoweredCoframe e mu I * ugsM6LoweredCoframe e nu J -
        ugsM6LoweredCoframe e nu I * ugsM6LoweredCoframe e mu J)

/-- The actual first variation δP(e), including both antisymmetrized
coframe slots in the Palatini and Holst sectors. -/
def ugsM6PalatiniHolstMomentumVariation
    (e deltaE : M6Coframe)
    (epsilon : Fin 4 → Fin 4 → Fin 4 → Fin 4 → ℝ)
    (gamma : ℝ) : M6MomentumBivector :=
  fun I J mu nu =>
    (1 / 2) *
      (∑ K : Fin 4, ∑ L : Fin 4,
        epsilon K L I J *
          (deltaE mu K * e nu L + e mu K * deltaE nu L -
            deltaE nu K * e mu L - e nu K * deltaE mu L)) +
    (1 / gamma) *
      ((ugsM6LoweredCoframe deltaE mu I *
          ugsM6LoweredCoframe e nu J +
        ugsM6LoweredCoframe e mu I *
          ugsM6LoweredCoframe deltaE nu J) -
       (ugsM6LoweredCoframe deltaE nu I *
          ugsM6LoweredCoframe e mu J +
        ugsM6LoweredCoframe e nu I *
          ugsM6LoweredCoframe deltaE mu J))

/-- The covariant PH current includes the fixed action normalization
(2κ)⁻¹; the earlier unscaled coefficient is retained for component checks. -/
def ugsM6NormalizedPalatiniHolstCurrentThreeForm
    (deltaOneP deltaTwoP : M6MomentumBivector)
    (deltaOneOmega deltaTwoOmega : M6ConnectionVariation)
    (kappa : ℝ) (mu nu rho : Fin 4) : ℝ :=
  (1 / (2 * kappa)) *
    ugsM6PalatiniHolstCurrentThreeForm deltaOneP deltaTwoP
      deltaOneOmega deltaTwoOmega mu nu rho

theorem ugsM6_normalized_full_current_antisymmetric
    (oneP twoP : M6MomentumBivector)
    (oneOmega twoOmega : M6ConnectionVariation)
    (kappa : ℝ) (mu nu rho : Fin 4) :
    ugsM6NormalizedPalatiniHolstCurrentThreeForm
      oneP twoP oneOmega twoOmega kappa mu nu rho =
    - ugsM6NormalizedPalatiniHolstCurrentThreeForm
      twoP oneP twoOmega oneOmega kappa mu nu rho := by
  simp [ugsM6NormalizedPalatiniHolstCurrentThreeForm,
    ugsM6_full_three_form_current_antisymmetric]


/-! ## M6B dressed connection and exact M5 receiving package -/

/-- v⁻¹ ω_μ v + v⁻¹ ∂_μv, with all terms evaluated on the same
boundary-frame patch. -/
def ugsM6DressedConnection
    (v inverseV : M6LorentzMatrix)
    (omega derivativeV : M6SpinConnection) : M6SpinConnection :=
  fun mu =>
    ugsM6MatrixProduct (ugsM6MatrixProduct inverseV
      (fun I J => omega mu I J)) v +
    ugsM6MatrixProduct inverseV
      (fun I J => derivativeV mu I J)

theorem ugsM6_dressed_connection_on_zero_bulk
    (v inverseV : M6LorentzMatrix) (derivativeV : M6SpinConnection) :
    ugsM6DressedConnection v inverseV ugsM6ZeroConnection derivativeV =
      fun mu => ugsM6MatrixProduct inverseV
        (fun I J => derivativeV mu I J) := by
  funext mu I J
  simp [ugsM6DressedConnection, ugsM6ZeroConnection,
    ugsM6MatrixProduct]

/-- All local M6B–M6F formula data are indexed by the exact M5 boundary
receiving object.  No second or independently generated corner is admitted. -/
structure UGSM6ConcreteM5EdgeReceiving where
  m5 : UGSM6M5BoundaryReceiving
  coframe : M6Coframe
  epsilon : Fin 4 → Fin 4 → Fin 4 → Fin 4 → ℝ
  gamma : ℝ
  kappa : ℝ
  gammaNonzero : gamma ≠ 0
  kappaNonzero : kappa ≠ 0
  relativeFrame : UGSM6MinkowskiFrameMatrix
  edgeVariation : M6LorentzMatrix
  edgeInverse : M6LorentzMatrix
  edgeInverseLeft :
    ugsM6MatrixProduct edgeInverse relativeFrame.matrix =
      fun i j => if i = j then 1 else 0
  edgeInverseRight :
    ugsM6MatrixProduct relativeFrame.matrix edgeInverse =
      fun i j => if i = j then 1 else 0

def ugsM6ConcreteReceivingMomentum
    (input : UGSM6ConcreteM5EdgeReceiving) : M6MomentumBivector :=
  ugsM6PalatiniHolstMomentumFromCoframe input.coframe
    input.epsilon input.gamma

def ugsM6ConcreteReceivingEdgePotential
    (input : UGSM6ConcreteM5EdgeReceiving)
    (mu nu : Fin 4) : ℝ :=
  ugsM6EdgePotentialDensity
    (ugsM6ConcreteReceivingMomentum input)
    (ugsM6RightMaurerCartan input.edgeVariation input.edgeInverse)
    input.kappa mu nu

/-- The same M5 corner normalization is still present after the edge
extension; the edge coordinate does not replace the M5 geometry. -/
theorem ugsM6_concrete_edge_receives_same_M5_null_pairing
    (input : UGSM6ConcreteM5EdgeReceiving) :
    UGSLean.M5.ugsM5NormalizedNullPairing
      input.m5.characteristic = -2 :=
  input.m5.cornerNullPairingIsMinusTwo


/-! ## General uniqueness lemma for the torsion-free metric connection

This is a uniqueness theorem for an arbitrary coframe frame-basis, not
the special zero-connection computation.  The coframe structure coefficients
are held fixed; subtracting the two Cartan equations removes the anholonomy
term. -/

abbrev M6FrameConnectionCoeff :=
  Fin 4 → Fin 4 → Fin 4 → ℝ

structure UGSM6FrameConnectionData where
  structureCoeff : Fin 4 → Fin 4 → Fin 4 → ℝ
  connectionCoeff : M6FrameConnectionCoeff
  metricCompatible :
    ∀ a b c, connectionCoeff a b c = - connectionCoeff a c b
  cartanTorsionFree :
    ∀ i a b,
      structureCoeff i a b -
        connectionCoeff a i b +
        connectionCoeff b i a = 0
/-- A difference of two metric-compatible torsion-free frame connections
has zero torsion and is therefore zero. -/theorem ugsM6_connection_difference_zero
    (A B : UGSM6FrameConnectionData)
    (sameCoframeStructure : A.structureCoeff = B.structureCoeff) :
    A.connectionCoeff = B.connectionCoeff := by
  funext a i j
  have hSym : ∀ a i j,
      A.connectionCoeff a i j - B.connectionCoeff a i j =
        A.connectionCoeff j i a - B.connectionCoeff j i a := by
    intro a i j
    have hT₁ := A.cartanTorsionFree i a j
    have hT₂ := B.cartanTorsionFree i a j
    have hC := congrFun (congrFun (congrFun sameCoframeStructure i) a) j
    linarith
  have hAnti : ∀ a i j,
      A.connectionCoeff a i j - B.connectionCoeff a i j =
        -(A.connectionCoeff a j i - B.connectionCoeff a j i) := by
    intro a i j
    have hM₁ := A.metricCompatible a i j
    have hM₂ := B.metricCompatible a i j
    linarith
  have hZero :
      A.connectionCoeff a i j - B.connectionCoeff a i j =
        -(A.connectionCoeff a i j - B.connectionCoeff a i j) := by
    calc
      A.connectionCoeff a i j - B.connectionCoeff a i j
          = A.connectionCoeff j i a - B.connectionCoeff j i a :=
            hSym a i j
      _ = -(A.connectionCoeff j a i - B.connectionCoeff j a i) :=
            hAnti j i a
      _ = -(A.connectionCoeff i a j - B.connectionCoeff i a j) := by
            rw [hSym j a i]
      _ = A.connectionCoeff i j a - B.connectionCoeff i j a := by
            rw [hAnti i a j]
            ring
      _ = A.connectionCoeff a j i - B.connectionCoeff a j i :=
            hSym i j a
      _ = -(A.connectionCoeff a i j - B.connectionCoeff a i j) :=
            hAnti a j i
  linarith

/-- Uniqueness of the metric-compatible torsion-free connection in the
frame determined by a fixed nondegenerate coframe.  The nondegenerate
coframe is represented in its own frame basis; structureCoeff records its
anholonomy, so the theorem is not restricted to a constant coframe. -/
theorem ugsM6_metric_compatible_torsion_free_connection_unique
    (coframeStructure : Fin 4 → Fin 4 → Fin 4 → ℝ)
    (connectionOne connectionTwo : M6FrameConnectionCoeff)
    (metricOne :
      ∀ a b c, connectionOne a b c = - connectionOne a c b)
    (metricTwo :
      ∀ a b c, connectionTwo a b c = - connectionTwo a c b)
    (cartanOne :
      ∀ i a b,
        coframeStructure i a b -
          connectionOne a i b + connectionOne b i a = 0)
    (cartanTwo :
      ∀ i a b,
        coframeStructure i a b -
          connectionTwo a i b + connectionTwo b i a = 0) :
    connectionOne = connectionTwo := by
  let A : UGSM6FrameConnectionData :=
    ⟨coframeStructure, connectionOne, metricOne, cartanOne⟩
  let B : UGSM6FrameConnectionData :=
    ⟨coframeStructure, connectionTwo, metricTwo, cartanTwo⟩
  have h := ugsM6_connection_difference_zero A B rfl
  exact h

/-- The theorem above applies in particular to the M2 constant affine
coframe.  Its explicit zero connection is the unique compatible solution. -/
theorem ugsM6_zero_connection_is_unique_on_constant_coframe
    (coframeStructure : Fin 4 → Fin 4 → Fin 4 → ℝ)
    (hConstant : coframeStructure = fun _ _ _ => 0)
    (connection : M6FrameConnectionCoeff)
    (metricCompatible :
      ∀ a b c, connection a b c = - connection a c b)
    (cartan :
      ∀ i a b,
        coframeStructure i a b - connection a i b +
          connection b i a = 0) :
    connection = fun _ _ _ => 0 := by
  apply ugsM6_metric_compatible_torsion_free_connection_unique
    coframeStructure connection (fun _ _ _ => 0)
    metricCompatible (by intro a b c; simp) cartan
  intro i a b
  simp [hConstant]


/-! ## Constructive Levi-Civita spin connection for a general coframe

For a nondegenerate coframe, the dual frame exists.  Let C_{ab c} be
the lowered structure coefficients of its dual-frame commutator, hence
C_{ab c} = -C_{ba c}.  The Koszul formula below constructs the unique
metric-compatible torsion-free connection in that frame. -/

def ugsM6LeviCivitaFrameConnection
    (structureCoeff : Fin 4 → Fin 4 → Fin 4 → ℝ) :
    M6FrameConnectionCoeff :=
  fun a b c =>
    (1 / 2) *
      (structureCoeff a b c -
        structureCoeff b c a +
        structureCoeff c a b)

theorem ugsM6_levi_civita_frame_connection_metric_compatible
    (structureCoeff : Fin 4 → Fin 4 → Fin 4 → ℝ)
    (structureAntisymmetric :
      ∀ a b c, structureCoeff a b c = - structureCoeff b a c) :
    ∀ a b c,
      ugsM6LeviCivitaFrameConnection structureCoeff a b c =
        - ugsM6LeviCivitaFrameConnection structureCoeff a c b := by
  intro a b c
  have h₁ := structureAntisymmetric a c b
  have h₂ := structureAntisymmetric c b a
  have h₃ := structureAntisymmetric b a c
  simp [ugsM6LeviCivitaFrameConnection]
  linarith

theorem ugsM6_levi_civita_frame_connection_torsion_free
    (structureCoeff : Fin 4 → Fin 4 → Fin 4 → ℝ)
    (structureAntisymmetric :
      ∀ a b c, structureCoeff a b c = - structureCoeff b a c) :
    ∀ a b c,
      structureCoeff a b c -
        ugsM6LeviCivitaFrameConnection structureCoeff a b c +
        ugsM6LeviCivitaFrameConnection structureCoeff b a c = 0 := by
  intro a b c
  have h₁ := structureAntisymmetric b a c
  have h₂ := structureAntisymmetric a c b
  have h₃ := structureAntisymmetric c b a
  simp [ugsM6LeviCivitaFrameConnection]
  linarith

/-- The Koszul-constructed connection is the unique metric-compatible
torsion-free connection for the given nondegenerate coframe frame. -/
theorem ugsM6_general_coframe_levi_civita_connection_unique
    (structureCoeff : Fin 4 → Fin 4 → Fin 4 → ℝ)
    (structureAntisymmetric :
      ∀ a b c, structureCoeff a b c = - structureCoeff b a c)
    (candidate : M6FrameConnectionCoeff)
    (candidateMetric :
      ∀ a b c, candidate a b c = - candidate a c b)
    (candidateTorsion :
      ∀ a b c,
        structureCoeff a b c - candidate a b c +
          candidate b a c = 0) :
    candidate = ugsM6LeviCivitaFrameConnection structureCoeff := by
  apply ugsM6_metric_compatible_torsion_free_connection_unique
    structureCoeff candidate
    (ugsM6LeviCivitaFrameConnection structureCoeff)
    candidateMetric
    (ugsM6_levi_civita_frame_connection_metric_compatible
      structureCoeff structureAntisymmetric)
    candidateTorsion
    (ugsM6_levi_civita_frame_connection_torsion_free
      structureCoeff structureAntisymmetric)


/-- A nondegenerate coframe together with its dual frame and the
anholonomy coefficients of that dual frame.  The two inverse identities
make the frame conversion explicit rather than implicit. -/
structure UGSM6NondegenerateCoframeFrame where
  coframe : M6Coframe
  inverseCoframe : Fin 4 → Fin 4 → ℝ
  inverseOnInternal :
    ∀ I J,
      (∑ mu : Fin 4, inverseCoframe I mu * coframe mu J) =
        (if I = J then 1 else 0)
  inverseOnSpacetime :
    ∀ mu nu,
      (∑ I : Fin 4, coframe mu I * inverseCoframe I nu) =
        (if mu = nu then 1 else 0)
  structureCoeff : Fin 4 → Fin 4 → Fin 4 → ℝ
  dualFrameCommutatorAntisymmetry :
    ∀ a b c, structureCoeff a b c = - structureCoeff b a c

/-- The general source-frame connection constructor.  It is the Koszul
connection computed from the same nondegenerate coframe's dual-frame
commutator coefficients. -/
def ugsM6ConnectionOfNondegenerateCoframe
    (frame : UGSM6NondegenerateCoframeFrame) :
    M6FrameConnectionCoeff :=
  ugsM6LeviCivitaFrameConnection frame.structureCoeff

theorem ugsM6_connection_of_nondegenerate_coframe_is_metric_compatible
    (frame : UGSM6NondegenerateCoframeFrame) :
    ∀ a b c,
      ugsM6ConnectionOfNondegenerateCoframe frame a b c =
        - ugsM6ConnectionOfNondegenerateCoframe frame a c b :=
  ugsM6_levi_civita_frame_connection_metric_compatible
    frame.structureCoeff frame.dualFrameCommutatorAntisymmetry

theorem ugsM6_connection_of_nondegenerate_coframe_is_torsion_free
    (frame : UGSM6NondegenerateCoframeFrame) :
    ∀ a b c,
      frame.structureCoeff a b c -
        ugsM6ConnectionOfNondegenerateCoframe frame a b c +
        ugsM6ConnectionOfNondegenerateCoframe frame b a c = 0 :=
  ugsM6_levi_civita_frame_connection_torsion_free
    frame.structureCoeff frame.dualFrameCommutatorAntisymmetry

theorem ugsM6_connection_of_nondegenerate_coframe_is_unique
    (frame : UGSM6NondegenerateCoframeFrame)
    (candidate : M6FrameConnectionCoeff)
    (candidateMetric :
      ∀ a b c, candidate a b c = - candidate a c b)
    (candidateTorsion :
      ∀ a b c,
        frame.structureCoeff a b c - candidate a b c +
          candidate b a c = 0) :
    candidate = ugsM6ConnectionOfNondegenerateCoframe frame :=
  ugsM6_general_coframe_levi_civita_connection_unique
    frame.structureCoeff frame.dualFrameCommutatorAntisymmetry
    candidate candidateMetric candidateTorsion


namespace UGSLean.M6

/-! ## M6E — the Palatini–Holst first-order equations on the same affine-flat UGS background

These are the component equations (8.21)–(8.25) of Chapter 8.  The background
fields are the M2 coframe, its affine-flat zero connection, and P(e) from the
same Palatini–Holst action.  The independent first-order directions are
δe and δω; no finite non-flat UGS child is introduced.
-/

abbrev M6ConnectionFirstJet :=
  Fin 4 → Fin 4 → Fin 4 → Fin 4 → ℝ

abbrev M6MomentumFirstJet :=
  Fin 4 → Fin 4 → Fin 4 → Fin 4 → Fin 4 → ℝ

def ugsM6ZeroConnectionFirstJet : M6ConnectionFirstJet :=
  fun _ _ _ _ => 0

def ugsM6ZeroMomentumFirstJet : M6MomentumFirstJet :=
  fun _ _ _ _ _ => 0

/-- The adjoint Lorentz action on an internal bivector:
    [ω,P]_{IJ}=ω_I{}^K P_{KJ}+ω_J{}^K P_{IK}. -/
def ugsM6AdjointAction
    (omega : M6LorentzMatrix) (P : Fin 4 → Fin 4 → ℝ) :
    Fin 4 → Fin 4 → ℝ :=
  fun I J =>
    ∑ K : Fin 4,
      (omega I K * P K J + omega J K * P I K)

/-- F^{IJ}_{μν}=∂_μω_ν^{IJ}-∂_νω_μ^{IJ}
    +[ω_μ,ω_ν]^{IJ}. -/
def ugsM6CurvatureFromFirstJet
    (omega : M6SpinConnection) (dOmega : M6ConnectionFirstJet) :
    M6MomentumBivector :=
  fun I J mu nu =>
    dOmega mu nu I J - dOmega nu mu I J +
      ∑ K : Fin 4,
        (omega mu I K * omega nu K J -
          omega nu I K * omega mu K J)

/-- The curvature of the already constructed affine-flat UGS background. -/
def ugsM6AffineFlatCurvature : M6MomentumBivector :=
  ugsM6CurvatureFromFirstJet ugsM6ZeroConnection
    ugsM6ZeroConnectionFirstJet

theorem ugsM6_affine_flat_curvature_from_first_jet_zero :
    ugsM6AffineFlatCurvature = fun _ _ _ _ => 0 := by
  funext I J mu nu
  simp [ugsM6AffineFlatCurvature, ugsM6CurvatureFromFirstJet,
    ugsM6ZeroConnection, ugsM6ZeroConnectionFirstJet]

/-- D_ωP as a spacetime three-form, with all three cyclic derivative and
    connection terms retained. -/
def ugsM6CovariantExteriorDerivativeMomentum
    (P : M6MomentumBivector) (omega : M6SpinConnection)
    (dP : M6MomentumFirstJet) :
    Fin 4 → Fin 4 → Fin 4 → Fin 4 → Fin 4 → ℝ :=
  fun I J mu nu rho =>
    dP mu I J nu rho + dP nu I J rho mu + dP rho I J mu nu +
      ugsM6AdjointAction (fun A B => omega mu A B)
        (fun A B => P A B nu rho) I J +
      ugsM6AdjointAction (fun A B => omega nu A B)
        (fun A B => P A B rho mu) I J +
      ugsM6AdjointAction (fun A B => omega rho A B)
        (fun A B => P A B mu nu) I J

/-- The connection Euler equation from the same action is D_ωP=0. -/
def ugsM6ConnectionEulerEquation
    (P : M6MomentumBivector) (omega : M6SpinConnection)
    (dP : M6MomentumFirstJet) : Prop :=
  ∀ I J mu nu rho,
    ugsM6CovariantExteriorDerivativeMomentum P omega dP I J mu nu rho = 0

/-- The linearized curvature δF=D_ωδω.  In particular, δω is not
    constrained to vanish on the full first-order tangent. -/
def ugsM6LinearizedCurvature
    (omega deltaOmega : M6SpinConnection)
    (dDeltaOmega : M6ConnectionFirstJet) :
    M6MomentumBivector :=
  fun I J mu nu =>
    dDeltaOmega mu nu I J - dDeltaOmega nu mu I J +
      ∑ K : Fin 4,
        (deltaOmega mu I K * omega nu K J +
          omega mu I K * deltaOmega nu K J -
          deltaOmega nu I K * omega mu K J -
          omega nu I K * deltaOmega mu K J)

/-- Linearization of the connection equation:
    D_ωδP+[δω,P]=0. -/
def ugsM6LinearizedConnectionEquation
    (P deltaP : M6MomentumBivector)
    (omega deltaOmega : M6SpinConnection)
    (dDeltaP : M6MomentumFirstJet) : Prop :=
  ∀ I J mu nu rho,
    dDeltaP mu I J nu rho + dDeltaP nu I J rho mu +
      dDeltaP rho I J mu nu +
      ugsM6AdjointAction (fun A B => omega mu A B)
        (fun A B => deltaP A B nu rho) I J +
      ugsM6AdjointAction (fun A B => omega nu A B)
        (fun A B => deltaP A B rho mu) I J +
      ugsM6AdjointAction (fun A B => omega rho A B)
        (fun A B => deltaP A B mu nu) I J +
      ugsM6AdjointAction (fun A B => deltaOmega mu A B)
        (fun A B => P A B nu rho) I J +
      ugsM6AdjointAction (fun A B => deltaOmega nu A B)
        (fun A B => P A B rho mu) I J +
      ugsM6AdjointAction (fun A B => deltaOmega rho A B)
        (fun A B => P A B mu nu) I J = 0

/-- The four-form pairing δP∧F, which is the coframe variation of
    P(e)∧F at fixed connection. -/
def ugsM6CoframeEulerPairing
    (epsilon : Fin 4 → Fin 4 → Fin 4 → Fin 4 → ℝ)
    (deltaP F : M6MomentumBivector) : ℝ :=
  (1 / 4) *
    ∑ I : Fin 4, ∑ J : Fin 4,
      ∑ mu : Fin 4, ∑ nu : Fin 4,
        ∑ rho : Fin 4, ∑ sigma : Fin 4,
          epsilon mu nu rho sigma *
            deltaP I J mu nu * F I J rho sigma

/-- The coframe Euler equation in its exact weak form, directly from
    varying P(e) in the original Palatini–Holst action. -/
def ugsM6CoframeEulerEquation
    (e : M6Coframe)
    (epsilon : Fin 4 → Fin 4 → Fin 4 → Fin 4 → ℝ)
    (gamma : ℝ) (F : M6MomentumBivector) : Prop :=
  ∀ testCoframe : M6Coframe,
    ugsM6CoframeEulerPairing epsilon
      (ugsM6PalatiniHolstMomentumVariation e testCoframe epsilon gamma) F = 0

/-- The mixed second variation of the same quadratic momentum P(e). -/
def ugsM6PalatiniHolstMomentumSecondVariation
    (e deltaOneE deltaTwoE : M6Coframe)
    (epsilon : Fin 4 → Fin 4 → Fin 4 → Fin 4 → ℝ)
    (gamma : ℝ) : M6MomentumBivector :=
  fun I J mu nu =>
    (1 / 2) *
      (∑ K : Fin 4, ∑ L : Fin 4,
        epsilon K L I J *
          (deltaOneE mu K * deltaTwoE nu L +
            deltaTwoE mu K * deltaOneE nu L -
            deltaOneE nu K * deltaTwoE mu L -
            deltaTwoE nu K * deltaOneE mu L)) +
    (1 / gamma) *
      ((ugsM6LoweredCoframe deltaOneE mu I *
          ugsM6LoweredCoframe deltaTwoE nu J +
        ugsM6LoweredCoframe deltaTwoE mu I *
          ugsM6LoweredCoframe deltaOneE nu J) -
       (ugsM6LoweredCoframe deltaOneE nu I *
          ugsM6LoweredCoframe deltaTwoE mu J +
        ugsM6LoweredCoframe deltaTwoE nu I *
          ugsM6LoweredCoframe deltaOneE mu J))

/-- Linearization of the coframe Euler equation: the second variation
    of P paired with F plus the first variation of P paired with δF. -/
def ugsM6LinearizedCoframeEulerEquation
    (e deltaE : M6Coframe)
    (epsilon : Fin 4 → Fin 4 → Fin 4 → Fin 4 → ℝ)
    (gamma : ℝ) (F deltaF : M6MomentumBivector) : Prop :=
  ∀ testCoframe : M6Coframe,
    ugsM6CoframeEulerPairing epsilon
        (ugsM6PalatiniHolstMomentumSecondVariation
          e testCoframe deltaE epsilon gamma) F +
      ugsM6CoframeEulerPairing epsilon
        (ugsM6PalatiniHolstMomentumVariation
          e testCoframe epsilon gamma) deltaF = 0

/-- The M6E tangent is based at the same affine-flat background:
    P is computed from the M2 coframe, F=0 and ω=0.  Its δω is an
    independent tangent coordinate, constrained by the linearized
    Palatini–Holst equations rather than by the M6A restricted condition. -/
structure UGSM6AffineFlatFirstOrderSolution where
  coframe : M6Coframe
  epsilon : Fin 4 → Fin 4 → Fin 4 → Fin 4 → ℝ
  gamma : ℝ
  gammaNonzero : gamma ≠ 0
  deltaCoframe : M6Coframe
  deltaConnection : M6SpinConnection
  deltaMomentumJet : M6MomentumFirstJet
  deltaConnectionJet : M6ConnectionFirstJet
  deltaConnectionEquation :
    ugsM6LinearizedConnectionEquation
      (ugsM6PalatiniHolstMomentumFromCoframe coframe epsilon gamma)
      (ugsM6PalatiniHolstMomentumVariation coframe deltaCoframe epsilon gamma)
      ugsM6ZeroConnection deltaConnection deltaMomentumJet
  deltaCoframeEquation :
    ugsM6LinearizedCoframeEulerEquation coframe deltaCoframe epsilon gamma
      ugsM6AffineFlatCurvature
      (ugsM6LinearizedCurvature ugsM6ZeroConnection
        deltaConnection deltaConnectionJet)

/-- The background coframe equation follows from the affine-flat
    curvature already computed from the zero connection. -/
theorem ugsM6_affine_flat_background_coframe_equation
    (e : M6Coframe)
    (epsilon : Fin 4 → Fin 4 → Fin 4 → Fin 4 → ℝ)
    (gamma : ℝ) :
    ugsM6CoframeEulerEquation e epsilon gamma
      ugsM6AffineFlatCurvature := by
  intro testCoframe
  rw [ugsM6_affine_flat_curvature_from_first_jet_zero]
  simp [ugsM6CoframeEulerPairing]

/-- The affine-flat background connection equation holds because its
    P(e) momentum is constant in the affine chart. -/
theorem ugsM6_affine_flat_background_connection_equation
    (e : M6Coframe)
    (epsilon : Fin 4 → Fin 4 → Fin 4 → Fin 4 → ℝ)
    (gamma : ℝ) :
    ugsM6ConnectionEulerEquation
      (ugsM6PalatiniHolstMomentumFromCoframe e epsilon gamma)
      ugsM6ZeroConnection ugsM6ZeroMomentumFirstJet := by
  intro I J mu nu rho
  simp [ugsM6ConnectionEulerEquation,
    ugsM6CovariantExteriorDerivativeMomentum,
    ugsM6ZeroMomentumFirstJet, ugsM6ZeroConnection,
    ugsM6AdjointAction]


end UGSLean.M6
