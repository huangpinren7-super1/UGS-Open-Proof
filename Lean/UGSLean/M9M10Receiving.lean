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

The finite algebraic-tensor extension and completion are deliberately kept
distinct: the current M9 interfaces expose cut-core pairings and vector
readouts, but do not yet expose the additive/module structure needed to
formalize the finite-sum quotient and its completed extension.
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
      LeftPath RightPath TensorHilbert BoundaryTensor Amplitude : Type*)
    [MeasurableSpace LeftPath] [MeasurableSpace RightPath]
    (ScalarProduct : Amplitude → Amplitude → Amplitude)
    (unitAmplitude : Amplitude)
    (admitted : Cobordism → Prop)
    (sourceSystem : Cobordism → SourceSystem)
    (boundarySystem : Cobordism → BoundarySystem)
    (leftBoundaryHilbert : BoundarySystem → LeftHilbert)
    (rightBoundaryHilbert : BoundarySystem → RightHilbert)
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
        BoundaryTensor Amplitude ScalarProduct unitAmplitude admitted
        sourceSystem boundarySystem leftBoundaryHilbert rightBoundaryHilbert
        literalDisjointUnion sourceSystemsDisjoint boundarySystemsDisjoint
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
      LeftPath RightPath TensorHilbert BoundaryTensor Amplitude : Type*}
    [MeasurableSpace LeftPath] [MeasurableSpace RightPath]
    {ScalarProduct : Amplitude → Amplitude → Amplitude}
    {unitAmplitude : Amplitude}
    {admitted : Cobordism → Prop}
    {sourceSystem : Cobordism → SourceSystem}
    {boundarySystem : Cobordism → BoundarySystem}
    {leftBoundaryHilbert : BoundarySystem → LeftHilbert}
    {rightBoundaryHilbert : BoundarySystem → RightHilbert}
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
        BoundaryTensor Amplitude ScalarProduct unitAmplitude admitted
        sourceSystem boundarySystem leftBoundaryHilbert rightBoundaryHilbert
        literalDisjointUnion sourceSystemsDisjoint boundarySystemsDisjoint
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
        ScalarProduct unitAmplitude admitted sourceSystem boundarySystem
        leftBoundaryHilbert rightBoundaryHilbert literalDisjointUnion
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

end OriginalReceiving

end UGSLean.M9M10Receiving
