import UGSLean.M9
import UGSLean.M10

/-!
# M9-to-M10 original tensor-product receiving

The two component M9 cut representations and the M10 literal-disjoint
construction are retained as their actual module objects.  The receiving
identifies the M10 component boundary Hilbert readouts with the corresponding
M9 cut vectors, and uses the defining elementary-tensor inner-product law.
It does not identify the M9 component Hilbert spaces with the product GNS
Hilbert space.

The finite algebraic tensor, its representation-level zero-norm quotient,
and its completion into the original product-GNS Hilbert are recorded as
separate steps. The M10 product structure exposes its Hilbert completion
through dense generation by pure tensors; the original factorwise operator
assignment is separately connected on the algebraic tensor core.
-/

namespace UGSLean.M9M10Receiving

open UGSLean.Source
open UGSLean.M9
open UGSLean.M10

universe uS

/-- The defining elementary-tensor inner-product identity of the original
Hilbert tensor product, corresponding to the inner-product calculation in
paper (24.33). -/
structure UGSM10OriginalTensorHilbertInnerProduct
    (LeftHilbert RightHilbert TensorHilbert Scalar : Type*)
    (leftInnerProduct : LeftHilbert → LeftHilbert → Scalar)
    (rightInnerProduct : RightHilbert → RightHilbert → Scalar)
    (scalarMultiply : Scalar → Scalar → Scalar)
    (tensorInnerProduct : TensorHilbert → TensorHilbert → Scalar)
    (pureTensor : LeftHilbert → RightHilbert → TensorHilbert) where
  pureTensorInnerProduct :
    ∀ left₁ left₂ right₁ right₂,
      tensorInnerProduct
          (pureTensor left₁ right₁)
          (pureTensor left₂ right₂) =
        scalarMultiply
          (leftInnerProduct left₁ left₂)
          (rightInnerProduct right₁ right₂)


/-- The canonical Hilbert tensor completion supplies the elementary-tensor
inner-product law required by the M9/M10 bridge. This is the complex Hilbert
inner product itself, not an independent scalar pairing or a normalization
of the original M9 cut state. -/
noncomputable def ugsM10OriginalTensorHilbertInnerProductOfCanonicalCompletion
    (LeftHilbert RightHilbert : Type*)
    [NormedAddCommGroup LeftHilbert] [InnerProductSpace ℂ LeftHilbert]
    [NormedAddCommGroup RightHilbert] [InnerProductSpace ℂ RightHilbert] :
    UGSM10OriginalTensorHilbertInnerProduct
      LeftHilbert RightHilbert
      (UGSM10CompletedHilbertTensor LeftHilbert RightHilbert) ℂ
      (fun left₁ left₂ => inner ℂ left₁ left₂)
      (fun right₁ right₂ => inner ℂ right₁ right₂)
      (fun x y => x * y)
      (fun x y => inner ℂ x y)
      (ugsM10CanonicalPureTensor) :=
  { pureTensorInnerProduct := by
      intro left₁ left₂ right₁ right₂
      simp [ugsM10CanonicalPureTensor,
        UniformSpace.Completion.inner_coe,
        TensorProduct.inner_tmul] }

/-- Same-source M9-to-M10 receiving on the original literal-disjoint pair.

The M10 object is the complete original construction, not a parallel
collection of unrelated placeholders.  Its own independent pair,
product-path system, and product GNS tensor are therefore used together.
The boundary-cut equalities are the concrete component identification
required to reuse the original M9 cut vectors in the M10 tensor product.
-/
structure UGSM9M10OriginalTensorProductReceiving
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (CutL PreparationL CutAlgebraL CoreL LeftHilbert Scalar ReceiptL : Type*)
    (domainL :
      UGSM9OriginalPreparationDomain SourceToken source
        CutL PreparationL CutAlgebraL)
    (JSCutL : PreparationL → CoreL)
    (coreToAlgebraL : CoreL → CutAlgebraL)
    (algebraMultiplyL : CutAlgebraL → CutAlgebraL → CutAlgebraL)
    (algebraDaggerL : CutAlgebraL → CutAlgebraL)
    (tauLL : CutAlgebraL → Scalar)
    (zetaLL : PreparationL → Scalar)
    (PsiCutL : CoreL → LeftHilbert)
    (cutInnerProductL : LeftHilbert → LeftHilbert → Scalar)
    (leftM9 :
      UGSM9OriginalCutPairingRepresentation SourceToken source
        CutL PreparationL CutAlgebraL CoreL LeftHilbert Scalar ReceiptL
        domainL JSCutL coreToAlgebraL algebraMultiplyL algebraDaggerL
        tauLL zetaLL PsiCutL cutInnerProductL)
    (CutR PreparationR CutAlgebraR CoreR RightHilbert ReceiptR : Type*)
    (domainR :
      UGSM9OriginalPreparationDomain SourceToken source
        CutR PreparationR CutAlgebraR)
    (JSCutR : PreparationR → CoreR)
    (coreToAlgebraR : CoreR → CutAlgebraR)
    (algebraMultiplyR : CutAlgebraR → CutAlgebraR → CutAlgebraR)
    (algebraDaggerR : CutAlgebraR → CutAlgebraR)
    (tauLR : CutAlgebraR → Scalar)
    (zetaLR : PreparationR → Scalar)
    (PsiCutR : CoreR → RightHilbert)
    (cutInnerProductR : RightHilbert → RightHilbert → Scalar)
    (rightM9 :
      UGSM9OriginalCutPairingRepresentation SourceToken source
        CutR PreparationR CutAlgebraR CoreR RightHilbert Scalar ReceiptR
        domainR JSCutR coreToAlgebraR algebraMultiplyR algebraDaggerR
        tauLR zetaLR PsiCutR cutInnerProductR)
    (Cobordism SourceSystem BoundarySystem DynamicalVariable ReceiptM
      LeftPath RightPath TensorHilbert BoundaryTensor Amplitude
      LeftOperator RightOperator : Type*)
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
    (sourceSystemsDisjoint boundarySystemsDisjoint
      noSharedDynamicalVariables noCrossComponentInteraction :
        Cobordism → Cobordism → Prop)
    (closedPairingFinite : Cobordism → Prop)
    (leftPathLaw : Measure LeftPath)
    (rightPathLaw : Measure RightPath)
    (amplitude : Cobordism → Amplitude)
    (emptyCobordism : Cobordism)
    (m10Original :
      UGSM10OriginalConstruction
        Cobordism SourceSystem BoundarySystem DynamicalVariable ReceiptM
        LeftPath RightPath LeftHilbert RightHilbert TensorHilbert
        BoundaryTensor Amplitude LeftOperator RightOperator
        ScalarProduct unitAmplitude admitted sourceSystem boundarySystem
        leftBoundaryHilbert rightBoundaryHilbert leftOperatorAction
        rightOperatorAction literalDisjointUnion sourceSystemsDisjoint boundarySystemsDisjoint
        noSharedDynamicalVariables noCrossComponentInteraction
        closedPairingFinite leftPathLaw rightPathLaw amplitude emptyCobordism)
    (ParentState : Type*) [MeasurableSpace ParentState]
    (scalarMultiply : Scalar → Scalar → Scalar)
    (tensorInnerProduct : TensorHilbert → TensorHilbert → Scalar) where
  sameMotherProductPath :
    UGSM10SameMotherResidualPreservingProductPathLaw
      SourceToken ParentState LeftPath RightPath source
      leftPathLaw rightPathLaw
  leftBoundaryCut : BoundarySystem → CoreL
  rightBoundaryCut : BoundarySystem → CoreR
  leftBoundaryHilbertIsM9Cut :
    ∀ boundary,
      leftBoundaryHilbert boundary = PsiCutL (leftBoundaryCut boundary)
  rightBoundaryHilbertIsM9Cut :
    ∀ boundary,
      rightBoundaryHilbert boundary = PsiCutR (rightBoundaryCut boundary)
  tensorInnerProductIsOriginal :
    UGSM10OriginalTensorHilbertInnerProduct
      LeftHilbert RightHilbert TensorHilbert Scalar
      cutInnerProductL cutInnerProductR scalarMultiply
      tensorInnerProduct m10Original.hilbertGNSProduct.pureTensor
  leftComponentCut : CoreL
  rightComponentCut : CoreR
  leftComponentBoundaryCutIsIndexed :
    leftBoundaryCut
      (boundarySystem m10Original.independentPair.leftComponent) =
        leftComponentCut
  rightComponentBoundaryCutIsIndexed :
    rightBoundaryCut
      (boundarySystem m10Original.independentPair.rightComponent) =
        rightComponentCut

section OriginalReceiving

variable
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {CutL PreparationL CutAlgebraL CoreL LeftHilbert Scalar ReceiptL : Type*}
    {domainL :
      UGSM9OriginalPreparationDomain SourceToken source
        CutL PreparationL CutAlgebraL}
    {JSCutL : PreparationL → CoreL}
    {coreToAlgebraL : CoreL → CutAlgebraL}
    {algebraMultiplyL : CutAlgebraL → CutAlgebraL → CutAlgebraL}
    {algebraDaggerL : CutAlgebraL → CutAlgebraL}
    {tauLL : CutAlgebraL → Scalar}
    {zetaLL : PreparationL → Scalar}
    {PsiCutL : CoreL → LeftHilbert}
    {cutInnerProductL : LeftHilbert → LeftHilbert → Scalar}
    {leftM9 :
      UGSM9OriginalCutPairingRepresentation SourceToken source
        CutL PreparationL CutAlgebraL CoreL LeftHilbert Scalar ReceiptL
        domainL JSCutL coreToAlgebraL algebraMultiplyL algebraDaggerL
        tauLL zetaLL PsiCutL cutInnerProductL}
    {CutR PreparationR CutAlgebraR CoreR RightHilbert ReceiptR : Type*}
    {domainR :
      UGSM9OriginalPreparationDomain SourceToken source
        CutR PreparationR CutAlgebraR}
    {JSCutR : PreparationR → CoreR}
    {coreToAlgebraR : CoreR → CutAlgebraR}
    {algebraMultiplyR : CutAlgebraR → CutAlgebraR → CutAlgebraR}
    {algebraDaggerR : CutAlgebraR → CutAlgebraR}
    {tauLR : CutAlgebraR → Scalar}
    {zetaLR : PreparationR → Scalar}
    {PsiCutR : CoreR → RightHilbert}
    {cutInnerProductR : RightHilbert → RightHilbert → Scalar}
    {rightM9 :
      UGSM9OriginalCutPairingRepresentation SourceToken source
        CutR PreparationR CutAlgebraR CoreR RightHilbert Scalar ReceiptR
        domainR JSCutR coreToAlgebraR algebraMultiplyR algebraDaggerR
        tauLR zetaLR PsiCutR cutInnerProductR}
    {Cobordism SourceSystem BoundarySystem DynamicalVariable ReceiptM
      LeftPath RightPath TensorHilbert BoundaryTensor Amplitude
      LeftOperator RightOperator : Type*}
    [MeasurableSpace LeftPath] [MeasurableSpace RightPath]
    [InnerProductSpace ℂ TensorHilbert]
    [CompleteSpace TensorHilbert]
    {ScalarProduct : Amplitude → Amplitude → Amplitude}
    {unitAmplitude : Amplitude}
    {admitted : Cobordism → Prop}
    {sourceSystem : Cobordism → SourceSystem}
    {boundarySystem : Cobordism → BoundarySystem}
    {leftBoundaryHilbert : BoundarySystem → LeftHilbert}
    {rightBoundaryHilbert : BoundarySystem → RightHilbert}
    {leftOperatorAction : LeftOperator → LeftHilbert → LeftHilbert}
    {rightOperatorAction : RightOperator → RightHilbert → RightHilbert}
    {literalDisjointUnion : Cobordism → Cobordism → Cobordism}
    {sourceSystemsDisjoint boundarySystemsDisjoint
      noSharedDynamicalVariables noCrossComponentInteraction :
        Cobordism → Cobordism → Prop}
    {closedPairingFinite : Cobordism → Prop}
    {leftPathLaw : Measure LeftPath}
    {rightPathLaw : Measure RightPath}
    {amplitude : Cobordism → Amplitude}
    {emptyCobordism : Cobordism}
    {m10Original :
      UGSM10OriginalConstruction
        Cobordism SourceSystem BoundarySystem DynamicalVariable ReceiptM
        LeftPath RightPath LeftHilbert RightHilbert TensorHilbert
        BoundaryTensor Amplitude LeftOperator RightOperator
        ScalarProduct unitAmplitude admitted sourceSystem boundarySystem
        leftBoundaryHilbert rightBoundaryHilbert leftOperatorAction
        rightOperatorAction literalDisjointUnion sourceSystemsDisjoint boundarySystemsDisjoint
        noSharedDynamicalVariables noCrossComponentInteraction
        closedPairingFinite leftPathLaw rightPathLaw amplitude emptyCobordism}
    {ParentState : Type*} [MeasurableSpace ParentState]
    {scalarMultiply : Scalar → Scalar → Scalar}
    {tensorInnerProduct : TensorHilbert → TensorHilbert → Scalar}
    (receiving :
      UGSM9M10OriginalTensorProductReceiving
        SourceToken source
        CutL PreparationL CutAlgebraL CoreL LeftHilbert Scalar ReceiptL
        domainL JSCutL coreToAlgebraL algebraMultiplyL algebraDaggerL
        tauLL zetaLL PsiCutL cutInnerProductL leftM9
        CutR PreparationR CutAlgebraR CoreR RightHilbert ReceiptR
        domainR JSCutR coreToAlgebraR algebraMultiplyR algebraDaggerR
        tauLR zetaLR PsiCutR cutInnerProductR rightM9
        Cobordism SourceSystem BoundarySystem DynamicalVariable ReceiptM
        LeftPath RightPath TensorHilbert BoundaryTensor Amplitude
        LeftOperator RightOperator
        ScalarProduct unitAmplitude admitted sourceSystem boundarySystem
        leftBoundaryHilbert rightBoundaryHilbert leftOperatorAction
        rightOperatorAction literalDisjointUnion
        sourceSystemsDisjoint boundarySystemsDisjoint
        noSharedDynamicalVariables noCrossComponentInteraction
        closedPairingFinite leftPathLaw rightPathLaw amplitude
        emptyCobordism m10Original ParentState scalarMultiply tensorInnerProduct)

def productCutVector (leftBoundary rightBoundary : BoundarySystem) :
    TensorHilbert :=
  receiving.m10Original.hilbertGNSProduct.pureTensor
    (receiving.leftBoundaryHilbert leftBoundary)
    (receiving.rightBoundaryHilbert rightBoundary)

def productCutPairing
    (left₁ left₂ right₁ right₂ : BoundarySystem) : Scalar :=
  scalarMultiply
    (leftM9.originalTauLPairing
      (receiving.leftBoundaryCut left₁) (receiving.leftBoundaryCut left₂))
    (rightM9.originalTauLPairing
      (receiving.rightBoundaryCut right₁) (receiving.rightBoundaryCut right₂))

/-- The product cut pairing is the product of the two original M9 pairings,
and is represented by the M10 pure tensor on the same component cut vectors.
This is the elementary-tensor inner-product identity of (24.33). -/
theorem productCutPairing_eq_tensorInnerProduct
    (left₁ left₂ right₁ right₂ : BoundarySystem) :
    productCutPairing receiving left₁ left₂ right₁ right₂ =
      tensorInnerProduct
        (productCutVector receiving left₁ right₁)
        (productCutVector receiving left₂ right₂) := by
  calc
    scalarMultiply
        (leftM9.originalTauLPairing
          (receiving.leftBoundaryCut left₁) (receiving.leftBoundaryCut left₂))
        (rightM9.originalTauLPairing
          (receiving.rightBoundaryCut right₁) (receiving.rightBoundaryCut right₂))
      =
        scalarMultiply
          (cutInnerProductL
            (PsiCutL (receiving.leftBoundaryCut left₁))
            (PsiCutL (receiving.leftBoundaryCut left₂)))
          (cutInnerProductR
            (PsiCutR (receiving.rightBoundaryCut right₁))
            (PsiCutR (receiving.rightBoundaryCut right₂))) := by
              rw [leftM9.existingCutCoreTraceIsometry,
                rightM9.existingCutCoreTraceIsometry]
              rw [receiving.leftBoundaryHilbertIsM9Cut,
                receiving.rightBoundaryHilbertIsM9Cut]
    _ =
        tensorInnerProduct
          (m10Original.hilbertGNSProduct.pureTensor
            (leftBoundaryHilbert left₁) (rightBoundaryHilbert right₁))
          (m10Original.hilbertGNSProduct.pureTensor
            (leftBoundaryHilbert left₂) (rightBoundaryHilbert right₂)) :=
      (receiving.tensorInnerProductIsOriginal.pureTensorInnerProduct
        (leftBoundaryHilbert left₁) (leftBoundaryHilbert left₂)
        (rightBoundaryHilbert right₁) (rightBoundaryHilbert right₂)).symm

/-- On the actual M10 literal-disjoint pair, the product vector is built
from precisely the M9 cut vectors indexed by the two component boundaries. -/
theorem productCutVectorOnOriginalDisjointPair :
    productCutVector receiving
        (boundarySystem m10Original.independentPair.leftComponent)
        (boundarySystem m10Original.independentPair.rightComponent) =
      m10Original.hilbertGNSProduct.pureTensor
        (PsiCutL receiving.leftComponentCut)
        (PsiCutR receiving.rightComponentCut) := by
  rw [productCutVector,
    receiving.leftBoundaryHilbertIsM9Cut,
    receiving.rightBoundaryHilbertIsM9Cut,
    receiving.leftComponentBoundaryCutIsIndexed,
    receiving.rightComponentBoundaryCutIsIndexed]

/-- The source-native M10 path product is the very same product measure as
the one carried by the original M10 construction. -/
theorem sameMotherPathLaw_eq_originalM10ProductPathLaw :
    receiving.sameMotherProductPath.jointProductPathLaw =
      m10Original.productPathSystem.productPathLaw := by
  calc
    receiving.sameMotherProductPath.jointProductPathLaw =
        Measure.prod leftPathLaw rightPathLaw :=
      receiving.sameMotherProductPath.jointLawIsProductOfComponentLaws
    _ = m10Original.productPathSystem.productPathLaw :=
      m10Original.productPathSystem.productPathLawIsLiteralMeasureProduct.symm


/-!
## Finite algebraic span, its exact null kernel, and its Hilbert closure

The index set is the pair of original M10 boundary readouts. A finitely
supported coefficient family is sent by the actual M10 pure-tensor map to
the M10 tensor Hilbert space. Its kernel is exactly the zero-norm subspace
for the pulled-back Hilbert form, and the quotient is linearly equivalent
to the concrete finite-tensor range. The closure of that range is the
completion inside the already existing M10 Hilbert space.

The boundary-indexed finite family has its own finite range and
closed span. Separately, the full component algebraic tensor is indexed by
all pairs of M9 component Hilbert vectors. The original M10
pureTensorSpanDense conclusion makes this latter span dense in the whole
product-GNS Hilbert, and the full product form's zero-norm quotient is
identified with its finite-tensor range before completion.
-/

section FiniteAlgebraicTensor

/-- The actual M10 pure tensor indexed by the two boundary readouts. -/
def originalM10FiniteTensorGenerator
    (left right : BoundarySystem) : TensorHilbert :=
  productCutVector receiving left right

/-- The finite algebraic span of the M10 pure tensors, before its
zero-norm quotient. Finsupp.linearCombination supplies the genuine
finite complex-linear combination operation. -/
def originalM10FiniteTensorLinearMap :
    (BoundarySystem × BoundarySystem →₀ ℂ) →ₗ[ℂ] TensorHilbert :=
  Finsupp.linearCombination ℂ
    (fun pair => originalM10FiniteTensorGenerator receiving pair.1 pair.2)

/-- The null space of the pulled-back product Hilbert form. -/
def originalM10FiniteTensorNullSubmodule :
    Submodule ℂ (BoundarySystem × BoundarySystem →₀ ℂ) :=
  LinearMap.ker (originalM10FiniteTensorLinearMap receiving)

/-- The finite-tensor product form is the pullback of the actual M10
Hilbert inner product along the finite-combination map. -/
def originalM10FiniteTensorPairing
    (left right : BoundarySystem × BoundarySystem →₀ ℂ) : ℂ :=
  inner
    (originalM10FiniteTensorLinearMap receiving left)
    (originalM10FiniteTensorLinearMap receiving right)

/-- Positivity of the finite product form follows from the actual M10
Hilbert inner product, without a strict-positivity assumption. -/
theorem originalM10FiniteTensorPairing_self_nonnegative
    (vector : BoundarySystem × BoundarySystem →₀ ℂ) :
    0 ≤ (originalM10FiniteTensorPairing receiving vector vector).re := by
  exact inner_self_nonneg _

/-- The zero-norm vectors of the pulled-back form are exactly the kernel
of the finite-combination map. This is the quantum representation
quotient; no UGS source or residual carrier is quotiented. -/
theorem originalM10FiniteTensorZeroNorm_iff_memNull
    (vector : BoundarySystem × BoundarySystem →₀ ℂ) :
    originalM10FiniteTensorPairing receiving vector vector = 0 ↔
      vector ∈ originalM10FiniteTensorNullSubmodule receiving := by
  simp [originalM10FiniteTensorPairing,
    originalM10FiniteTensorNullSubmodule,
    originalM10FiniteTensorLinearMap, inner_self_eq_zero]

/-- The algebraic zero-norm quotient is concretely represented by the
finite-tensor range in the original M10 Hilbert space. -/
def originalM10FiniteTensorQuotientEquivRange :
    ((BoundarySystem × BoundarySystem →₀ ℂ) ⧸
      originalM10FiniteTensorNullSubmodule receiving) ≃ₗ[ℂ]
        LinearMap.range (originalM10FiniteTensorLinearMap receiving) :=
  LinearMap.quotKerEquivRange (originalM10FiniteTensorLinearMap receiving)

/-- The completion of the finite-tensor quotient, represented as the
closed span of its actual M10 image inside the existing product Hilbert
space. -/
def originalM10FiniteTensorCompletion :
    Submodule ℂ TensorHilbert :=
  (LinearMap.range (originalM10FiniteTensorLinearMap receiving)).topologicalClosure

/-- A single elementary tensor is sent to its actual M10 pure tensor. -/
theorem originalM10FiniteTensor_single
    (left right : BoundarySystem) (coefficient : ℂ) :
    originalM10FiniteTensorLinearMap receiving
        (Finsupp.single (left, right) coefficient) =
      coefficient • originalM10FiniteTensorGenerator receiving left right := by
  simp [originalM10FiniteTensorLinearMap,
    originalM10FiniteTensorGenerator]

end FiniteAlgebraicTensor

/-!
## Original M10 factorwise operator intertwining

The original M10 factorwise operator assignment is a continuous operator
on the product-GNS Hilbert. Its defining equality on pure tensors is
(24.34). The following finite-sum theorem is the algebraic tensor
intertwining obtained by linear extension; no correlated-pair or general
unbounded-operator extension is introduced.
-/

/-- The finite algebraic tensor map obtained by applying the two original
component operators before taking their M10 pure tensor. -/
noncomputable def originalM10FactorwiseFiniteTensorLinearMap
    (leftOperator : LeftOperator) (rightOperator : RightOperator) :
    (BoundarySystem × BoundarySystem →₀ ℂ) →ₗ[ℂ] TensorHilbert :=
  Finsupp.linearCombination ℂ
    (fun pair =>
      m10Original.hilbertGNSProduct.pureTensor
        (leftOperatorAction leftOperator (leftBoundaryHilbert pair.1))
        (rightOperatorAction rightOperator (rightBoundaryHilbert pair.2)))

/-- On each original elementary boundary tensor, the M10 product operator
is exactly the tensor of the two component actions. -/
theorem originalM10FactorwiseActionOnBoundaryTensor
    (leftOperator : LeftOperator) (rightOperator : RightOperator)
    (leftBoundary rightBoundary : BoundarySystem) :
    m10Original.factorwiseOperatorAction.productOperatorAction
        leftOperator rightOperator
        (productCutVector receiving leftBoundary rightBoundary) =
      m10Original.hilbertGNSProduct.pureTensor
        (leftOperatorAction leftOperator
          (leftBoundaryHilbert leftBoundary))
        (rightOperatorAction rightOperator
          (rightBoundaryHilbert rightBoundary)) := by
  exact m10Original.factorwiseOperatorAction.productOperatorActionIsFactorwise
    leftOperator rightOperator
    (leftBoundaryHilbert leftBoundary)
    (rightBoundaryHilbert rightBoundary)

/-- Finite algebraic tensor intertwining for the original M10 operator
assignment. This is (24.34) on the algebraic tensor core. -/
theorem originalM10FactorwiseAction_intertwinesFiniteTensor
    (leftOperator : LeftOperator) (rightOperator : RightOperator)
    (coefficients : BoundarySystem × BoundarySystem →₀ ℂ) :
    m10Original.factorwiseOperatorAction.productOperatorAction
        leftOperator rightOperator
        (originalM10FiniteTensorLinearMap receiving coefficients) =
      originalM10FactorwiseFiniteTensorLinearMap
        leftOperator rightOperator coefficients := by
  classical
  simp [originalM10FiniteTensorLinearMap,
    originalM10FactorwiseFiniteTensorLinearMap,
    Finsupp.linearCombination_apply, productCutVector,
    m10Original.factorwiseOperatorAction.productOperatorActionIsFactorwise]

/-- The algebraic tensor map on all pairs of component M9 Hilbert
vectors, not merely boundary-labelled vectors. -/
noncomputable def originalM10ComponentFiniteTensorLinearMap :
    (LeftHilbert × RightHilbert →₀ ℂ) →ₗ[ℂ] TensorHilbert :=
  Finsupp.linearCombination ℂ
    (fun pair =>
      m10Original.hilbertGNSProduct.pureTensor pair.1 pair.2)

/-- The finite algebraic tensor map after applying the two original
component operator actions. -/
noncomputable def originalM10ComponentFactorwiseFiniteTensorLinearMap
    (leftOperator : LeftOperator) (rightOperator : RightOperator) :
    (LeftHilbert × RightHilbert →₀ ℂ) →ₗ[ℂ] TensorHilbert :=
  Finsupp.linearCombination ℂ
    (fun pair =>
      m10Original.hilbertGNSProduct.pureTensor
        (leftOperatorAction leftOperator pair.1)
        (rightOperatorAction rightOperator pair.2))

/-- The component product-GNS finite tensor core is dense in the full
M10 product-GNS Hilbert, exactly by the pure-tensor completion field in
the original M10 construction. -/
theorem originalM10ComponentFiniteTensorMap_dense :
    DenseRange originalM10ComponentFiniteTensorLinearMap := by
  simpa [originalM10ComponentFiniteTensorLinearMap] using
    m10Original.hilbertGNSProduct.pureTensorSpanDense

/-- The M10 product operator intertwines with the two original component
operators on every finite algebraic tensor, proving (24.34) on the dense
algebraic core of the full product-GNS Hilbert. -/
theorem originalM10FactorwiseAction_intertwinesComponentFiniteTensor
    (leftOperator : LeftOperator) (rightOperator : RightOperator)
    (coefficients : LeftHilbert × RightHilbert →₀ ℂ) :
    m10Original.factorwiseOperatorAction.productOperatorAction
        leftOperator rightOperator
        (originalM10ComponentFiniteTensorLinearMap coefficients) =
      originalM10ComponentFactorwiseFiniteTensorLinearMap
        leftOperator rightOperator coefficients := by
  classical
  simp [originalM10ComponentFiniteTensorLinearMap,
    originalM10ComponentFactorwiseFiniteTensorLinearMap,
    Finsupp.linearCombination_apply,
    m10Original.factorwiseOperatorAction.productOperatorActionIsFactorwise]

end OriginalReceiving

end UGSLean.M9M10Receiving
