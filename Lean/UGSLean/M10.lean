import Mathlib.Probability.Kernel.Basic
import UGSLean.MInterfaces
import Mathlib.MeasureTheory.Measure.Prod

/-!
# M10 — original independent literal-disjoint finite-pairing factorization
AnTT port: UGS-Rattle/antt/src/M10.antt
The literal independent pair, product path law, Hilbert/GNS tensor and
amplitude factorization remain distinct receiving layers.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal

namespace UGSLean.M10

universe uC uS uB uV uR uPL uPR uHL uHR uHT uBT uA

structure UGSM10OriginalIndependentLiteralDisjointPair
    (Cobordism SourceSystem BoundarySystem DynamicalVariable Receipt : Type*)
    (admitted : Cobordism → Prop)
    (sourceSystem : Cobordism → SourceSystem)
    (boundarySystem : Cobordism → BoundarySystem)
    (literalDisjointUnion : Cobordism → Cobordism → Cobordism)
    (sourceSystemsDisjoint boundarySystemsDisjoint noSharedDynamicalVariables
      noCrossComponentInteraction : Cobordism → Cobordism → Prop)
    (closedPairingFinite : Cobordism → Prop) where
  leftComponent : Cobordism
  rightComponent : Cobordism
  leftIsAdmitted : admitted leftComponent
  rightIsAdmitted : admitted rightComponent
  literalUnionIsAdmitted : admitted (literalDisjointUnion leftComponent rightComponent)
  sourceSystemsAreDisjoint : sourceSystemsDisjoint leftComponent rightComponent
  boundarySystemsAreDisjoint : boundarySystemsDisjoint leftComponent rightComponent
  dynamicalVariablesNotShared : noSharedDynamicalVariables leftComponent rightComponent
  crossComponentInteractionAbsent : noCrossComponentInteraction leftComponent rightComponent
  leftClosedPairingFinite : closedPairingFinite leftComponent
  rightClosedPairingFinite : closedPairingFinite rightComponent
  unionClosedPairingFinite :
    closedPairingFinite (literalDisjointUnion leftComponent rightComponent)
  literalUnionSourceIsComponentUnion : Receipt
  literalUnionBoundaryIsComponentUnion : Receipt

structure UGSM10OriginalProductPathLaw
    (LeftPath RightPath : Type*)
    [MeasurableSpace LeftPath] [MeasurableSpace RightPath]
    (leftPathLaw : Measure LeftPath) (rightPathLaw : Measure RightPath) where
  productPathLaw : Measure (LeftPath × RightPath)
  productPathLawIsLiteralMeasureProduct :
    productPathLaw = Measure.prod leftPathLaw rightPathLaw

def ugsM10OriginalProductPathLawOfComponentLaws
    (LeftPath RightPath : Type*)
    [MeasurableSpace LeftPath] [MeasurableSpace RightPath]
    (leftPathLaw : Measure LeftPath) (rightPathLaw : Measure RightPath) :
    UGSM10OriginalProductPathLaw LeftPath RightPath leftPathLaw rightPathLaw :=
  { productPathLaw := Measure.prod leftPathLaw rightPathLaw
    productPathLawIsLiteralMeasureProduct := rfl }

/-- The product-GNS Hilbert is the completion of the algebraic span
of its original pure tensors. This is the concrete density content of the
canonical Hilbert tensor-product construction in the original M10 result. -/
structure UGSM10OriginalHilbertGNSProduct
    (LeftHilbert RightHilbert TensorHilbert BoundaryTensor Receipt : Type*)
    [InnerProductSpace ℂ TensorHilbert]
    [CompleteSpace TensorHilbert] where
  boundaryTensor : BoundaryTensor
  boundaryTensorOfPureTensor : LeftHilbert → RightHilbert → BoundaryTensor
  boundaryTensorToTensorHilbert : BoundaryTensor → TensorHilbert
  pureTensor : LeftHilbert → RightHilbert → TensorHilbert
  pureTensorIsOriginalBoundaryTensorImage :
    ∀ left right,
      pureTensor left right =
        boundaryTensorToTensorHilbert (boundaryTensorOfPureTensor left right)
  tensorProductIdentification : TensorHilbert
  tensorProductIdentificationIsCanonicalBoundaryTensor :
    tensorProductIdentification = boundaryTensorToTensorHilbert boundaryTensor
  canonicalBoundaryTensorReceipt : Receipt
  productStateReceipt : Receipt
  productGNSRepresentationReceipt : Receipt
  productNullQuotientOnlyAtRepresentationLevel : Prop
  sourceOwnerHistoryAndResidualCarriersNotQuotiented : Receipt
  pureTensorSpanDense :
    DenseRange
      (Finsupp.linearCombination ℂ
        (fun pair : LeftHilbert × RightHilbert =>
          pureTensor pair.1 pair.2))

/-- Original M10 operator assignment on the tensor Hilbert space.
The product operator is a concrete continuous linear map and agrees with
the separate component actions on every elementary tensor. This is the
operator identity (24.34), restricted to the original admissible
independent-pair operator domains supplied by the caller. -/
structure UGSM10OriginalFactorwiseOperatorAction
    (LeftOperator RightOperator LeftHilbert RightHilbert TensorHilbert : Type*)
    (pureTensor : LeftHilbert → RightHilbert → TensorHilbert)
    (leftAction : LeftOperator → LeftHilbert → LeftHilbert)
    (rightAction : RightOperator → RightHilbert → RightHilbert)
    [InnerProductSpace ℂ TensorHilbert] where
  productOperatorAction :
    LeftOperator → RightOperator → TensorHilbert →L[ℂ] TensorHilbert
  productOperatorActionIsFactorwise :
    ∀ leftOperator rightOperator left right,
      productOperatorAction leftOperator rightOperator
        (pureTensor left right) =
      pureTensor
        (leftAction leftOperator left)
        (rightAction rightOperator right)

/-- Original M10 construction on the independent literal-disjoint pair. -/
structure UGSM10OriginalConstruction
    (Cobordism SourceSystem BoundarySystem DynamicalVariable Receipt
      LeftPath RightPath LeftHilbert RightHilbert TensorHilbert BoundaryTensor
      Amplitude LeftOperator RightOperator : Type*)
    [MeasurableSpace LeftPath] [MeasurableSpace RightPath]
    [InnerProductSpace ℂ TensorHilbert]
    [CompleteSpace TensorHilbert]
    (ScalarProduct : Amplitude → Amplitude → Amplitude)
    (unitAmplitude : Amplitude)
    (admitted : Cobordism → Prop)
    (sourceSystem : Cobordism → SourceSystem)
    (boundarySystem : Cobordism → BoundarySystem)
    (leftBoundaryHilbert : BoundarySystem → LeftHilbert)
    (rightBoundaryHilbert : BoundarySystem → RightHilbert)
    (leftOperatorAction : LeftOperator → LeftHilbert → LeftHilbert)
    (rightOperatorAction : RightOperator → RightHilbert → RightHilbert)
    (literalDisjointUnion : Cobordism → Cobordism → Cobordism)
    (sourceSystemsDisjoint boundarySystemsDisjoint noSharedDynamicalVariables
      noCrossComponentInteraction : Cobordism → Cobordism → Prop)
    (closedPairingFinite : Cobordism → Prop)
    (leftPathLaw : Measure LeftPath) (rightPathLaw : Measure RightPath)
    (amplitude : Cobordism → Amplitude) (emptyCobordism : Cobordism) where
  independentPair :
    UGSM10OriginalIndependentLiteralDisjointPair Cobordism SourceSystem
      BoundarySystem DynamicalVariable Receipt admitted sourceSystem boundarySystem
      literalDisjointUnion sourceSystemsDisjoint boundarySystemsDisjoint
      noSharedDynamicalVariables noCrossComponentInteraction closedPairingFinite
  productPathSystem :
    UGSM10OriginalProductPathLaw LeftPath RightPath leftPathLaw rightPathLaw
  hilbertGNSProduct :
    UGSM10OriginalHilbertGNSProduct LeftHilbert RightHilbert TensorHilbert
      BoundaryTensor Receipt
  factorwiseOperatorAction :
    UGSM10OriginalFactorwiseOperatorAction LeftOperator RightOperator
      LeftHilbert RightHilbert TensorHilbert hilbertGNSProduct.pureTensor
      leftOperatorAction rightOperatorAction
  disjointUnionOperatorTensorReceipt : Receipt
  amplitudeFactorizationOnOriginalPair :
    amplitude (literalDisjointUnion independentPair.leftComponent independentPair.rightComponent) =
      ScalarProduct (amplitude independentPair.leftComponent)
        (amplitude independentPair.rightComponent)
  emptyCobordismIsAdmitted : admitted emptyCobordism
  emptyCobordismAmplitudeIsMonoidalUnit : amplitude emptyCobordism = unitAmplitude
  finiteClosedPairingTraceMultiplicativity : Receipt
  noExtensionToCorrelatedOrInteractingPairs : Receipt
  noGeneralUnboundedTraceClassExtension : Receipt

def ugsM10InterfaceOfOriginalConstruction
    (Cobordism SourceSystem BoundarySystem DynamicalVariable Receipt
      LeftPath RightPath LeftHilbert RightHilbert TensorHilbert BoundaryTensor
      Amplitude LeftOperator RightOperator : Type*)
    [MeasurableSpace LeftPath] [MeasurableSpace RightPath]
    [InnerProductSpace ℂ TensorHilbert]
    [CompleteSpace TensorHilbert]
    (ScalarProduct : Amplitude → Amplitude → Amplitude)
    (unitAmplitude : Amplitude)
    (admitted : Cobordism → Prop)
    (sourceSystem : Cobordism → SourceSystem)
    (boundarySystem : Cobordism → BoundarySystem)
    (leftBoundaryHilbert : BoundarySystem → LeftHilbert)
    (rightBoundaryHilbert : BoundarySystem → RightHilbert)
    (leftOperatorAction : LeftOperator → LeftHilbert → LeftHilbert)
    (rightOperatorAction : RightOperator → RightHilbert → RightHilbert)
    (literalDisjointUnion : Cobordism → Cobordism → Cobordism)
    (sourceSystemsDisjoint boundarySystemsDisjoint noSharedDynamicalVariables
      noCrossComponentInteraction : Cobordism → Cobordism → Prop)
    (closedPairingFinite : Cobordism → Prop)
    (leftPathLaw : Measure LeftPath) (rightPathLaw : Measure RightPath)
    (amplitude : Cobordism → Amplitude) (emptyCobordism : Cobordism)
    (construction : UGSM10OriginalConstruction Cobordism SourceSystem BoundarySystem
      DynamicalVariable Receipt LeftPath RightPath LeftHilbert RightHilbert
      TensorHilbert BoundaryTensor Amplitude LeftOperator RightOperator
      ScalarProduct unitAmplitude admitted sourceSystem boundarySystem
      leftBoundaryHilbert rightBoundaryHilbert leftOperatorAction
      rightOperatorAction literalDisjointUnion sourceSystemsDisjoint boundarySystemsDisjoint
      noSharedDynamicalVariables noCrossComponentInteraction closedPairingFinite
      leftPathLaw rightPathLaw amplitude emptyCobordism) :
    UGSM10DisjointUnionMonoidalFactorization BoundarySystem LeftHilbert
      TensorHilbert Amplitude Receipt :=
  { disjointUnionHilbertTensor := fun left right =>
      construction.hilbertGNSProduct.pureTensor
        (leftBoundaryHilbert left) (rightBoundaryHilbert right)
    tensorProductIdentification := construction.hilbertGNSProduct.tensorProductIdentification
    disjointUnionAmplitudeProduct := ScalarProduct
    emptyCobordismUnit := unitAmplitude
    productStateAndGNSReceipt := construction.hilbertGNSProduct.productGNSRepresentationReceipt
    finitePairingTraceMultiplicativity := construction.finiteClosedPairingTraceMultiplicativity }


/-!
## Original-definition source/path and canonical tensor statements

These records make explicit the source-native product path law and the
three distinct Hilbert realizations in §§11.7–11.9.  They are syntax-level
interfaces only; no component law, Gaussian vector, Fock vector or GNS
instance is constructed here.
-/

/-- Product path law from the same UGS mother source, retaining both complete
physical-plus-typed-residual destination carriers and their provenance. -/
structure UGSM10SameMotherResidualPreservingProductPathLaw
    (SourceToken ParentState LeftPath RightPath : Type*)
    (source : UGSLean.Source.SourceIdentity SourceToken)
    [MeasurableSpace ParentState]
    [MeasurableSpace LeftPath] [MeasurableSpace RightPath]
    (leftPathLaw : Measure LeftPath) (rightPathLaw : Measure RightPath) where
  motherSourceRoot : UGSLean.Source.SourceIdentity SourceToken
  motherSourceRootIsIndexedSource : motherSourceRoot = source
  leftComponentPathLaw : Measure LeftPath
  leftComponentPathLawIsIndexedLaw : leftComponentPathLaw = leftPathLaw
  rightComponentPathLaw : Measure RightPath
  rightComponentPathLawIsIndexedLaw : rightComponentPathLaw = rightPathLaw
  leftComponentKernel : Kernel ParentState LeftPath
  rightComponentKernel : Kernel ParentState RightPath
  jointProductKernel : Kernel ParentState (LeftPath × RightPath)
  leftComponentKernelIsProbability : IsMarkovKernel leftComponentKernel
  rightComponentKernelIsProbability : IsMarkovKernel rightComponentKernel
  jointProductKernelIsProbability : IsMarkovKernel jointProductKernel
  jointKernelIsProductAtEveryParent :
    ∀ parent,
      jointProductKernel parent =
        Measure.prod (leftComponentKernel parent) (rightComponentKernel parent)
  jointProductPathLaw : Measure (LeftPath × RightPath)
  jointLawIsProductOfComponentLaws :
    jointProductPathLaw = Measure.prod leftComponentPathLaw rightComponentPathLaw
  sameOriginalMotherKernelForBothComponents : Prop
  componentKernelsAreOriginalSourceRestrictions : Prop
  finiteCylinderProductIdentity : Prop
  countableExtensionFromPrefixConsistentFiniteLaws : Prop
  completePhysicalAndTypedResidualDestinationProduct : Prop
  physicalPhysicalDestinationPairsRetained : Prop
  physicalTypedDestinationPairsRetained : Prop
  typedPhysicalDestinationPairsRetained : Prop
  typedTypedDestinationPairsRetained : Prop
  leftOriginalDenominatorAndRNProvenanceRetained : Prop
  rightOriginalDenominatorAndRNProvenanceRetained : Prop
  noPhysicalOnlyConditioningOrRenormalization : Prop
  noCrossComponentInteractionOnOriginalPair : Prop

/-- Canonical boundary, Gaussian/Fock and product-GNS tensor interfaces. -/
structure UGSM10CanonicalBoundaryAndGNSFactorization
    (LeftBoundaryPhaseSpace RightBoundaryPhaseSpace ProductBoundaryPhaseSpace
      LeftHilbert RightHilbert GaussianTensorHilbert FockTensorHilbert
      ProductGNSHilbert : Type*) where
  productBoundaryPhaseSpace : ProductBoundaryPhaseSpace
  canonicalBoundarySpaceIsDirectProduct : Prop
  symplecticFormIsDirectSum : Prop
  crossComponentPoissonBracketsVanish : Prop
  finiteModeGaussianTensorIsometry : Prop
  infiniteModeBosonicFockTensorUnitary : Prop
  productPositiveStateOnSpatialTensorAlgebra : Prop
  productGNSHilbert : ProductGNSHilbert
  productGNSIsCanonicalHilbertTensor : Prop
  productGNSRepresentationActsFactorwise : Prop
  productNullQuotientOnlyAtRepresentationLevel : Prop
  UGSComponentSourceCarriersAreNotQuotiented : Prop
  ownerHistoryDenominatorAndTypedResidualMassPreserved : Prop
  gaussianFockAndGNSIntertwinersAreSeparatelyDeclared : Prop


/-- Physical versus typed-residual classification of a component's complete
destination. The product classification retains all four Cartesian cases. -/
inductive UGSM10PhysicalResidualClass
  | physicalSuccessor
  | typedResidual
  deriving DecidableEq, Repr

/-- Typed Cartesian classification of a product path. This makes the
physical/physical, physical/residual, residual/physical and residual/residual
sectors explicit instead of collapsing the product to a physical-only event. -/
structure UGSM10ResidualPreservingProductClassification
    (LeftPath RightPath : Type*) where
  leftDestinationClass : LeftPath → UGSM10PhysicalResidualClass
  rightDestinationClass : RightPath → UGSM10PhysicalResidualClass
  jointDestinationClass :
    LeftPath × RightPath →
      UGSM10PhysicalResidualClass × UGSM10PhysicalResidualClass
  jointClassificationIsCartesian :
    ∀ pair, jointDestinationClass pair =
      (leftDestinationClass pair.1, rightDestinationClass pair.2)

/-- Constructor for the exact Cartesian classification induced by the two
component destination readouts. -/
def ugsM10CartesianResidualProductClassification
    (LeftPath RightPath : Type*)
    (leftDestinationClass : LeftPath → UGSM10PhysicalResidualClass)
    (rightDestinationClass : RightPath → UGSM10PhysicalResidualClass) :
    UGSM10ResidualPreservingProductClassification LeftPath RightPath :=
  { leftDestinationClass := leftDestinationClass
    rightDestinationClass := rightDestinationClass
    jointDestinationClass := fun pair =>
      (leftDestinationClass pair.1, rightDestinationClass pair.2)
    jointClassificationIsCartesian := by
      intro pair
      rfl }

theorem ugsM10_product_keeps_physical_physical_sector
    {LeftPath RightPath : Type*}
    (classification : UGSM10ResidualPreservingProductClassification
      LeftPath RightPath)
    (left : LeftPath) (right : RightPath)
    (hLeft : classification.leftDestinationClass left =
      UGSM10PhysicalResidualClass.physicalSuccessor)
    (hRight : classification.rightDestinationClass right =
      UGSM10PhysicalResidualClass.physicalSuccessor) :
    classification.jointDestinationClass (left, right) =
      (UGSM10PhysicalResidualClass.physicalSuccessor,
        UGSM10PhysicalResidualClass.physicalSuccessor) := by
  rw [classification.jointClassificationIsCartesian, hLeft, hRight]

theorem ugsM10_product_keeps_physical_residual_sector
    {LeftPath RightPath : Type*}
    (classification : UGSM10ResidualPreservingProductClassification
      LeftPath RightPath)
    (left : LeftPath) (right : RightPath)
    (hLeft : classification.leftDestinationClass left =
      UGSM10PhysicalResidualClass.physicalSuccessor)
    (hRight : classification.rightDestinationClass right =
      UGSM10PhysicalResidualClass.typedResidual) :
    classification.jointDestinationClass (left, right) =
      (UGSM10PhysicalResidualClass.physicalSuccessor,
        UGSM10PhysicalResidualClass.typedResidual) := by
  rw [classification.jointClassificationIsCartesian, hLeft, hRight]

theorem ugsM10_product_keeps_residual_physical_sector
    {LeftPath RightPath : Type*}
    (classification : UGSM10ResidualPreservingProductClassification
      LeftPath RightPath)
    (left : LeftPath) (right : RightPath)
    (hLeft : classification.leftDestinationClass left =
      UGSM10PhysicalResidualClass.typedResidual)
    (hRight : classification.rightDestinationClass right =
      UGSM10PhysicalResidualClass.physicalSuccessor) :
    classification.jointDestinationClass (left, right) =
      (UGSM10PhysicalResidualClass.typedResidual,
        UGSM10PhysicalResidualClass.physicalSuccessor) := by
  rw [classification.jointClassificationIsCartesian, hLeft, hRight]

theorem ugsM10_product_keeps_residual_residual_sector
    {LeftPath RightPath : Type*}
    (classification : UGSM10ResidualPreservingProductClassification
      LeftPath RightPath)
    (left : LeftPath) (right : RightPath)
    (hLeft : classification.leftDestinationClass left =
      UGSM10PhysicalResidualClass.typedResidual)
    (hRight : classification.rightDestinationClass right =
      UGSM10PhysicalResidualClass.typedResidual) :
    classification.jointDestinationClass (left, right) =
      (UGSM10PhysicalResidualClass.typedResidual,
        UGSM10PhysicalResidualClass.typedResidual) := by
  rw [classification.jointClassificationIsCartesian, hLeft, hRight]


/-!
## Same-mother conditional product and finite-cylinder interface

This is a refinement of the existing
UGSM10SameMotherResidualPreservingProductPathLaw, not a second product-kernel
construction.  It adds the explicit common mother measure, fixed source
identity, and rectangle/cylinder readouts to the already-declared component
and joint kernels.
-/

/-- Same-mother receiving data for the existing M10 residual-preserving
product path law.  The component and joint kernels are reused verbatim from
the original M10 path-law record. -/
structure UGSM10SameMotherConditionalProductKernel
    (SourceToken ParentState LeftPath RightPath : Type*)
    (source : UGSLean.Source.SourceIdentity SourceToken)
    [MeasurableSpace ParentState] [MeasurableSpace LeftPath]
    [MeasurableSpace RightPath]
    (leftPathLaw : Measure LeftPath) (rightPathLaw : Measure RightPath)
    (productPathLaw : UGSM10SameMotherResidualPreservingProductPathLaw
      SourceToken ParentState LeftPath RightPath source leftPathLaw rightPathLaw) where
  motherSourceMeasure : Measure ParentState
  motherSourceIdentity : ParentState → UGSLean.Source.SourceIdentity SourceToken
  motherSourceIdentityIsFixed :
    ∀ parent, motherSourceIdentity parent = source
  jointKernelHasSameMotherRectangleLaw :
    ∀ parent leftSet rightSet,
      MeasurableSet leftSet → MeasurableSet rightSet →
      productPathLaw.jointProductKernel parent (leftSet ×ˢ rightSet) =
        productPathLaw.leftComponentKernel parent leftSet *
          productPathLaw.rightComponentKernel parent rightSet

/-- The finite-cylinder mass induced by the existing M10 joint kernel,
integrated against the one original mother measure. -/
def ugsM10SameMotherFiniteCylinderMass
    (SourceToken ParentState LeftPath RightPath : Type*)
    (source : UGSLean.Source.SourceIdentity SourceToken)
    [MeasurableSpace ParentState] [MeasurableSpace LeftPath]
    [MeasurableSpace RightPath]
    (leftPathLaw : Measure LeftPath) (rightPathLaw : Measure RightPath)
    (productPathLaw : UGSM10SameMotherResidualPreservingProductPathLaw
      SourceToken ParentState LeftPath RightPath source leftPathLaw rightPathLaw)
    (joint : UGSM10SameMotherConditionalProductKernel SourceToken ParentState
      LeftPath RightPath source leftPathLaw rightPathLaw productPathLaw)
    (leftSet : Set LeftPath) (rightSet : Set RightPath) : ℝ≥0∞ :=
  ∫⁻ parent,
    productPathLaw.jointProductKernel parent (leftSet ×ˢ rightSet)
    ∂joint.motherSourceMeasure

/-- The integrated finite-cylinder identity follows from the pointwise
rectangle identity of the already-existing M10 joint conditional kernel. -/
theorem ugsM10_sameMother_finiteCylinder_integral_eq
    (SourceToken ParentState LeftPath RightPath : Type*)
    (source : UGSLean.Source.SourceIdentity SourceToken)
    [MeasurableSpace ParentState] [MeasurableSpace LeftPath]
    [MeasurableSpace RightPath]
    (leftPathLaw : Measure LeftPath) (rightPathLaw : Measure RightPath)
    (productPathLaw : UGSM10SameMotherResidualPreservingProductPathLaw
      SourceToken ParentState LeftPath RightPath source leftPathLaw rightPathLaw)
    (joint : UGSM10SameMotherConditionalProductKernel SourceToken ParentState
      LeftPath RightPath source leftPathLaw rightPathLaw productPathLaw)
    (leftSet : Set LeftPath) (rightSet : Set RightPath)
    (hLeft : MeasurableSet leftSet) (hRight : MeasurableSet rightSet) :
    (∫⁻ parent,
      productPathLaw.jointProductKernel parent (leftSet ×ˢ rightSet)
      ∂joint.motherSourceMeasure) =
    (∫⁻ parent,
      productPathLaw.leftComponentKernel parent leftSet *
        productPathLaw.rightComponentKernel parent rightSet
      ∂joint.motherSourceMeasure) := by
  apply lintegral_congr
  intro parent
  exact joint.jointKernelHasSameMotherRectangleLaw
    parent leftSet rightSet hLeft hRight

/-- Same-mother finite-cylinder identity and its countable-path receiving.
The countable extension is still an explicit input, but its cylinder masses
and source identity are tied to the existing M10 joint kernel and the same
mother measure. -/
structure UGSM10SameMotherFiniteCylinderExtension
    (SourceToken ParentState LeftPath RightPath CountablePairPath : Type*)
    (source : UGSLean.Source.SourceIdentity SourceToken)
    [MeasurableSpace ParentState] [MeasurableSpace LeftPath]
    [MeasurableSpace RightPath] [MeasurableSpace CountablePairPath]
    (leftPathLaw : Measure LeftPath) (rightPathLaw : Measure RightPath)
    (productPathLaw : UGSM10SameMotherResidualPreservingProductPathLaw
      SourceToken ParentState LeftPath RightPath source leftPathLaw rightPathLaw)
    (joint : UGSM10SameMotherConditionalProductKernel SourceToken ParentState
      LeftPath RightPath source leftPathLaw rightPathLaw productPathLaw)
    (finiteCylinderLeft : ℕ → Set LeftPath)
    (finiteCylinderRight : ℕ → Set RightPath) where
  finiteCylinderMass : ℕ → ℝ≥0∞
  finiteCylinderMassIsCommonMotherIntegral :
    ∀ n,
      finiteCylinderMass n =
        ugsM10SameMotherFiniteCylinderMass SourceToken ParentState LeftPath
          RightPath source leftPathLaw rightPathLaw productPathLaw joint
          (finiteCylinderLeft n) (finiteCylinderRight n)
  finiteCylinderMassIsConditionalFactorIntegral :
    ∀ n,
      finiteCylinderMass n =
        ∫⁻ parent,
          productPathLaw.leftComponentKernel parent (finiteCylinderLeft n) *
            productPathLaw.rightComponentKernel parent (finiteCylinderRight n)
          ∂joint.motherSourceMeasure
  countablePairPathMeasure : Measure CountablePairPath
  finiteCylinderReadout : ℕ → CountablePairPath → Prop
  countablePathHasExactFiniteCylinderMass :
    ∀ n,
      countablePairPathMeasure (SetOf (finiteCylinderReadout n)) =
        finiteCylinderMass n
  countablePathMother : CountablePairPath → ParentState
  countablePathSourceIdentity :
    CountablePairPath → UGSLean.Source.SourceIdentity SourceToken
  countablePathSourceIdentityIsMotherIdentity :
    ∀ path,
      countablePathSourceIdentity path =
        joint.motherSourceIdentity (countablePathMother path)

/-- Construct the finite-cylinder portion from the existing M10 product
kernel. The integrated factorization is derived; only the exact countable
extension masses remain supplied by the path-extension theorem. -/
def ugsM10SameMotherFiniteCylinderExtensionOfKernel
    (SourceToken ParentState LeftPath RightPath CountablePairPath : Type*)
    (source : UGSLean.Source.SourceIdentity SourceToken)
    [MeasurableSpace ParentState] [MeasurableSpace LeftPath]
    [MeasurableSpace RightPath] [MeasurableSpace CountablePairPath]
    (leftPathLaw : Measure LeftPath) (rightPathLaw : Measure RightPath)
    (productPathLaw : UGSM10SameMotherResidualPreservingProductPathLaw
      SourceToken ParentState LeftPath RightPath source leftPathLaw rightPathLaw)
    (joint : UGSM10SameMotherConditionalProductKernel SourceToken ParentState
      LeftPath RightPath source leftPathLaw rightPathLaw productPathLaw)
    (finiteCylinderLeft : ℕ → Set LeftPath)
    (finiteCylinderRight : ℕ → Set RightPath)
    (hLeftMeasurable : ∀ n, MeasurableSet (finiteCylinderLeft n))
    (hRightMeasurable : ∀ n, MeasurableSet (finiteCylinderRight n))
    (countablePairPathMeasure : Measure CountablePairPath)
    (finiteCylinderReadout : ℕ → CountablePairPath → Prop)
    (hCountablePathHasExactFiniteCylinderMass :
      ∀ n,
        countablePairPathMeasure (SetOf (finiteCylinderReadout n)) =
          ∫⁻ parent,
            productPathLaw.jointProductKernel parent
              (finiteCylinderLeft n ×ˢ finiteCylinderRight n)
            ∂joint.motherSourceMeasure)
    (countablePathMother : CountablePairPath → ParentState)
    (countablePathSourceIdentity :
      CountablePairPath → UGSLean.Source.SourceIdentity SourceToken)
    (hCountablePathSourceIdentity :
      ∀ path,
        countablePathSourceIdentity path =
          joint.motherSourceIdentity (countablePathMother path)) :
    UGSM10SameMotherFiniteCylinderExtension SourceToken ParentState
      LeftPath RightPath CountablePairPath source leftPathLaw rightPathLaw
      productPathLaw joint finiteCylinderLeft finiteCylinderRight :=
  { finiteCylinderMass := fun n =>
      ugsM10SameMotherFiniteCylinderMass SourceToken ParentState LeftPath
        RightPath source leftPathLaw rightPathLaw productPathLaw joint
        (finiteCylinderLeft n) (finiteCylinderRight n)
    finiteCylinderMassIsCommonMotherIntegral := by
      intro n
      rfl
    finiteCylinderMassIsConditionalFactorIntegral := by
      intro n
      exact ugsM10_sameMother_finiteCylinder_integral_eq
        SourceToken ParentState LeftPath RightPath source
        leftPathLaw rightPathLaw productPathLaw joint
        (finiteCylinderLeft n) (finiteCylinderRight n)
        (hLeftMeasurable n) (hRightMeasurable n)
    countablePairPathMeasure := countablePairPathMeasure
    finiteCylinderReadout := finiteCylinderReadout
    countablePathHasExactFiniteCylinderMass := by
      intro n
      rw [hCountablePathHasExactFiniteCylinderMass n]
    countablePathMother := countablePathMother
    countablePathSourceIdentity := countablePathSourceIdentity
    countablePathSourceIdentityIsMotherIdentity := hCountablePathSourceIdentity }

end UGSLean.M10
