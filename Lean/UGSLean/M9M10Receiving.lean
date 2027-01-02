import UGSLean.M9
import UGSLean.M10

/-!
# M9-to-M10 original tensor-product receiving

This module connects the original M9 cut-pairing representations to the
original M10 literal-disjoint product construction.  The component cut
representations are indexed by the same UGS source identity.  The product
pairing is the product of the two original M9 cut pairings, and its
elementary-vector realization is the M10 pure-tensor map.

The tensor inner-product law below is the defining elementary-tensor law
of the original Hilbert tensor product (the content used in paper (24.33)).
It is kept separate from the product-GNS completion: the present M9
interfaces do not yet expose the additive/module operations on finite
linear combinations or the completed product quotient map.
-/

namespace UGSLean.M9M10Receiving

open UGSLean.Source
open UGSLean.M9
open UGSLean.M10

universe uS

/-- The elementary-tensor inner product of the original Hilbert tensor
product.  This is the concrete inner-product identity used in (24.33). -/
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

/-- M9-to-M10 receiving on the original component cut representations.

Both M9 representations are indexed by the same source identity.  M10's
literal-disjoint pair, same-mother product path law, product path law, and
canonical Hilbert-GNS tensor are retained as their actual typed objects.
No arbitrary proposition-valued conclusion slot is introduced.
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
      LeftPath RightPath TensorHilbert BoundaryTensor : Type*)
    (admitted : Cobordism → Prop)
    (sourceSystem : Cobordism → SourceSystem)
    (boundarySystem : Cobordism → BoundarySystem)
    (literalDisjointUnion : Cobordism → Cobordism → Cobordism)
    (sourceSystemsDisjoint boundarySystemsDisjoint
      noSharedDynamicalVariables noCrossComponentInteraction :
        Cobordism → Cobordism → Prop)
    (closedPairingFinite : Cobordism → Prop)
    [MeasurableSpace LeftPath] [MeasurableSpace RightPath]
    (leftPathLaw : Measure LeftPath)
    (rightPathLaw : Measure RightPath)
    (ParentState : Type*)
    [MeasurableSpace ParentState]
    (scalarMultiply : Scalar → Scalar → Scalar)
    (tensorInnerProduct : TensorHilbert → TensorHilbert → Scalar)
    (m10PureTensor :
      UGSM10OriginalHilbertGNSProduct LeftHilbert RightHilbert
        TensorHilbert BoundaryTensor ReceiptM) where
  literalDisjointPair :
    UGSM10OriginalIndependentLiteralDisjointPair
      Cobordism SourceSystem BoundarySystem DynamicalVariable ReceiptM
      admitted sourceSystem boundarySystem literalDisjointUnion
      sourceSystemsDisjoint boundarySystemsDisjoint
      noSharedDynamicalVariables noCrossComponentInteraction closedPairingFinite
  sameMotherProductPath :
    UGSM10SameMotherResidualPreservingProductPathLaw
      SourceToken ParentState LeftPath RightPath source
      leftPathLaw rightPathLaw
  originalProductPath :
    UGSM10OriginalProductPathLaw LeftPath RightPath
      leftPathLaw rightPathLaw
  tensorInnerProductIsOriginal :
    UGSM10OriginalTensorHilbertInnerProduct
      LeftHilbert RightHilbert TensorHilbert Scalar
      cutInnerProductL cutInnerProductR scalarMultiply
      tensorInnerProduct m10PureTensor.pureTensor

/-- The M9 cut vector on each component is sent to the actual M10 pure
tensor; this is the elementary part of the product GNS receiving. -/
def productCutVector
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {CutL PreparationL CutAlgebraL CoreL LeftHilbert Scalar ReceiptL : Type*}
    {domainL : UGSM9OriginalPreparationDomain SourceToken source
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
    {domainR : UGSM9OriginalPreparationDomain SourceToken source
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
      LeftPath RightPath TensorHilbert BoundaryTensor : Type*}
    {admitted : Cobordism → Prop}
    {sourceSystem : Cobordism → SourceSystem}
    {boundarySystem : Cobordism → BoundarySystem}
    {literalDisjointUnion : Cobordism → Cobordism → Cobordism}
    {sourceSystemsDisjoint boundarySystemsDisjoint
      noSharedDynamicalVariables noCrossComponentInteraction :
        Cobordism → Cobordism → Prop}
    {closedPairingFinite : Cobordism → Prop}
    [MeasurableSpace LeftPath] [MeasurableSpace RightPath]
    {leftPathLaw : Measure LeftPath}
    {rightPathLaw : Measure RightPath}
    {ParentState : Type*}
    [MeasurableSpace ParentState]
    {scalarMultiply : Scalar → Scalar → Scalar}
    {tensorInnerProduct : TensorHilbert → TensorHilbert → Scalar}
    {m10PureTensor : UGSM10OriginalHilbertGNSProduct LeftHilbert RightHilbert
      TensorHilbert BoundaryTensor ReceiptM}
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
        LeftPath RightPath TensorHilbert BoundaryTensor
        admitted sourceSystem boundarySystem literalDisjointUnion
        sourceSystemsDisjoint boundarySystemsDisjoint
        noSharedDynamicalVariables noCrossComponentInteraction
        closedPairingFinite leftPathLaw rightPathLaw ParentState
        scalarMultiply tensorInnerProduct m10PureTensor)
    (left : CoreL) (right : CoreR) : TensorHilbert :=
  receiving.m10PureTensor.pureTensor (PsiCutL left) (PsiCutR right)

/-- The product cut pairing is exactly the product of the two original M9
cut pairings; no new vacuum, cut, or component pairing is introduced. -/
def productCutPairing
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {CutL PreparationL CutAlgebraL CoreL LeftHilbert Scalar ReceiptL : Type*}
    {domainL : UGSM9OriginalPreparationDomain SourceToken source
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
    {domainR : UGSM9OriginalPreparationDomain SourceToken source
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
      LeftPath RightPath TensorHilbert BoundaryTensor : Type*}
    {admitted : Cobordism → Prop}
    {sourceSystem : Cobordism → SourceSystem}
    {boundarySystem : Cobordism → BoundarySystem}
    {literalDisjointUnion : Cobordism → Cobordism → Cobordism}
    {sourceSystemsDisjoint boundarySystemsDisjoint
      noSharedDynamicalVariables noCrossComponentInteraction :
        Cobordism → Cobordism → Prop}
    {closedPairingFinite : Cobordism → Prop}
    [MeasurableSpace LeftPath] [MeasurableSpace RightPath]
    {leftPathLaw : Measure LeftPath}
    {rightPathLaw : Measure RightPath}
    {ParentState : Type*}
    [MeasurableSpace ParentState]
    {scalarMultiply : Scalar → Scalar → Scalar}
    {tensorInnerProduct : TensorHilbert → TensorHilbert → Scalar}
    {m10PureTensor : UGSM10OriginalHilbertGNSProduct LeftHilbert RightHilbert
      TensorHilbert BoundaryTensor ReceiptM}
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
        LeftPath RightPath TensorHilbert BoundaryTensor
        admitted sourceSystem boundarySystem literalDisjointUnion
        sourceSystemsDisjoint boundarySystemsDisjoint
        noSharedDynamicalVariables noCrossComponentInteraction
        closedPairingFinite leftPathLaw rightPathLaw ParentState
        scalarMultiply tensorInnerProduct m10PureTensor)
    (left₁ left₂ : CoreL) (right₁ right₂ : CoreR) : Scalar :=
  scalarMultiply
    (leftM9.originalTauLPairing left₁ left₂)
    (rightM9.originalTauLPairing right₁ right₂)

/-- Exact M9-to-M10 elementary tensor identity: the product of the original
M9 cut pairings is the inner product of their M10 pure-tensor images.
This is the elementary-vector identity in paper (24.33). -/
theorem productCutPairing_eq_tensorInnerProduct
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {CutL PreparationL CutAlgebraL CoreL LeftHilbert Scalar ReceiptL : Type*}
    {domainL : UGSM9OriginalPreparationDomain SourceToken source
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
    {domainR : UGSM9OriginalPreparationDomain SourceToken source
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
      LeftPath RightPath TensorHilbert BoundaryTensor : Type*}
    {admitted : Cobordism → Prop}
    {sourceSystem : Cobordism → SourceSystem}
    {boundarySystem : Cobordism → BoundarySystem}
    {literalDisjointUnion : Cobordism → Cobordism → Cobordism}
    {sourceSystemsDisjoint boundarySystemsDisjoint
      noSharedDynamicalVariables noCrossComponentInteraction :
        Cobordism → Cobordism → Prop}
    {closedPairingFinite : Cobordism → Prop}
    [MeasurableSpace LeftPath] [MeasurableSpace RightPath]
    {leftPathLaw : Measure LeftPath}
    {rightPathLaw : Measure RightPath}
    {ParentState : Type*}
    [MeasurableSpace ParentState]
    {scalarMultiply : Scalar → Scalar → Scalar}
    {tensorInnerProduct : TensorHilbert → TensorHilbert → Scalar}
    {m10PureTensor : UGSM10OriginalHilbertGNSProduct LeftHilbert RightHilbert
      TensorHilbert BoundaryTensor ReceiptM}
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
        LeftPath RightPath TensorHilbert BoundaryTensor
        admitted sourceSystem boundarySystem literalDisjointUnion
        sourceSystemsDisjoint boundarySystemsDisjoint
        noSharedDynamicalVariables noCrossComponentInteraction
        closedPairingFinite leftPathLaw rightPathLaw ParentState
        scalarMultiply tensorInnerProduct m10PureTensor)
    (left₁ left₂ : CoreL) (right₁ right₂ : CoreR) :
    productCutPairing receiving left₁ left₂ right₁ right₂ =
      tensorInnerProduct
        (productCutVector receiving left₁ right₁)
        (productCutVector receiving left₂ right₂) := by
  calc
    scalarMultiply
        (leftM9.originalTauLPairing left₁ left₂)
        (rightM9.originalTauLPairing right₁ right₂)
      =
        scalarMultiply
          (cutInnerProductL (PsiCutL left₁) (PsiCutL left₂))
          (cutInnerProductR (PsiCutR right₁) (PsiCutR right₂)) := by
            rw [leftM9.existingCutCoreTraceIsometry,
              rightM9.existingCutCoreTraceIsometry]
    _ =
        tensorInnerProduct
          (m10PureTensor.pureTensor (PsiCutL left₁) (PsiCutR right₁))
          (m10PureTensor.pureTensor (PsiCutL left₂) (PsiCutR right₂)) :=
          (receiving.tensorInnerProductIsOriginal.pureTensorInnerProduct
            (PsiCutL left₁) (PsiCutL left₂)
            (PsiCutR right₁) (PsiCutR right₂)).symm

/-- The product path law used by M10 is the same literal product law supplied
by the same UGS mother source; no new component measure is introduced. -/
theorem sameMotherPathLaw_eq_originalM10ProductPathLaw
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {CutL PreparationL CutAlgebraL CoreL LeftHilbert Scalar ReceiptL : Type*}
    {domainL : UGSM9OriginalPreparationDomain SourceToken source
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
    {domainR : UGSM9OriginalPreparationDomain SourceToken source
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
      LeftPath RightPath TensorHilbert BoundaryTensor : Type*}
    {admitted : Cobordism → Prop}
    {sourceSystem : Cobordism → SourceSystem}
    {boundarySystem : Cobordism → BoundarySystem}
    {literalDisjointUnion : Cobordism → Cobordism → Cobordism}
    {sourceSystemsDisjoint boundarySystemsDisjoint
      noSharedDynamicalVariables noCrossComponentInteraction :
        Cobordism → Cobordism → Prop}
    {closedPairingFinite : Cobordism → Prop}
    [MeasurableSpace LeftPath] [MeasurableSpace RightPath]
    {leftPathLaw : Measure LeftPath}
    {rightPathLaw : Measure RightPath}
    {ParentState : Type*}
    [MeasurableSpace ParentState]
    {scalarMultiply : Scalar → Scalar → Scalar}
    {tensorInnerProduct : TensorHilbert → TensorHilbert → Scalar}
    {m10PureTensor : UGSM10OriginalHilbertGNSProduct LeftHilbert RightHilbert
      TensorHilbert BoundaryTensor ReceiptM}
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
        LeftPath RightPath TensorHilbert BoundaryTensor
        admitted sourceSystem boundarySystem literalDisjointUnion
        sourceSystemsDisjoint boundarySystemsDisjoint
        noSharedDynamicalVariables noCrossComponentInteraction
        closedPairingFinite leftPathLaw rightPathLaw ParentState
        scalarMultiply tensorInnerProduct m10PureTensor) :
    receiving.sameMotherProductPath.jointProductPathLaw =
      receiving.originalProductPath.productPathLaw := by
  calc
    receiving.sameMotherProductPath.jointProductPathLaw =
        Measure.prod leftPathLaw rightPathLaw :=
      receiving.sameMotherProductPath.jointLawIsProductOfComponentLaws
    _ = receiving.originalProductPath.productPathLaw :=
      receiving.originalProductPath.productPathLawIsLiteralMeasureProduct.symm

end UGSLean.M9M10Receiving
