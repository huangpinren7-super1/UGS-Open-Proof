import UGSLean.M9
import UGSLean.M10
import UGSLean.M9M10Receiving

/-!
# M9 R/G/P finite-Gram to M10 tensor-generator bridge

This module binds the two original M9 finite-Gram witnesses to the actual
M10 pure-tensor generator on one common boundary-pair index.  It proves
equality of the complete finite Gram matrices entry by entry.  It does not
claim the finite-sum quotient isometry or the product-GNS completion.
-/

namespace UGSLean.M9M10RGPBridge

open UGSLean.Source
open UGSLean.M9
open UGSLean.M10
open UGSLean.M9M10Receiving

universe uS uCutL uPrepL uAlgL uCoreL uHilL uRecL
  uCutR uPrepR uAlgR uCoreR uHilR uRecR
  uBoundary uTensor uBoundaryTensor uM10Rec

/-- The source-faithful boundary/preparation bridge.  Both component R/G/P
statements and cut representations are on the same UGS source identity.
The boundary preparation maps are explicit because the current M9/M10
modules do not yet expose them as derived functions. -/
structure UGSM9M10FiniteGramBoundaryBridge
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (CutL PreparationL CutAlgebraL CoreL LeftHilbert ReceiptL : Type*)
    (domainL : UGSM9OriginalPreparationDomain SourceToken source
      CutL PreparationL CutAlgebraL)
    (JSCutL : PreparationL → CoreL)
    (coreToAlgebraL : CoreL → CutAlgebraL)
    (algebraMultiplyL : CutAlgebraL → CutAlgebraL → CutAlgebraL)
    (algebraDaggerL : CutAlgebraL → CutAlgebraL)
    (tauLL : CutAlgebraL → ℂ)
    (zetaLL : PreparationL → ℂ)
    (PsiCutL : CoreL → LeftHilbert)
    (cutInnerProductL : LeftHilbert → LeftHilbert → ℂ)
    (leftM9 : UGSM9OriginalCutPairingRepresentation
      SourceToken source CutL PreparationL CutAlgebraL CoreL LeftHilbert
      ℂ ReceiptL domainL JSCutL coreToAlgebraL algebraMultiplyL
      algebraDaggerL tauLL zetaLL PsiCutL cutInnerProductL)
    (leftRGP : UGSM9OriginalRGPStatement SourceToken source
      CutL PreparationL CutAlgebraL domainL zetaLL)
    (CutR PreparationR CutAlgebraR CoreR RightHilbert ReceiptR : Type*)
    (domainR : UGSM9OriginalPreparationDomain SourceToken source
      CutR PreparationR CutAlgebraR)
    (JSCutR : PreparationR → CoreR)
    (coreToAlgebraR : CoreR → CutAlgebraR)
    (algebraMultiplyR : CutAlgebraR → CutAlgebraR → CutAlgebraR)
    (algebraDaggerR : CutAlgebraR → CutAlgebraR)
    (tauLR : CutAlgebraR → ℂ)
    (zetaLR : PreparationR → ℂ)
    (PsiCutR : CoreR → RightHilbert)
    (cutInnerProductR : RightHilbert → RightHilbert → ℂ)
    (rightM9 : UGSM9OriginalCutPairingRepresentation
      SourceToken source CutR PreparationR CutAlgebraR CoreR RightHilbert
      ℂ ReceiptR domainR JSCutR coreToAlgebraR algebraMultiplyR
      algebraDaggerR tauLR zetaLR PsiCutR cutInnerProductR)
    (rightRGP : UGSM9OriginalRGPStatement SourceToken source
      CutR PreparationR CutAlgebraR domainR zetaLR)
    (BoundarySystem LeftBoundaryHilbert RightBoundaryHilbert
      TensorHilbert BoundaryTensor M10Receipt : Type*)
    (m10Product : UGSM10OriginalHilbertGNSProduct
      LeftBoundaryHilbert RightBoundaryHilbert TensorHilbert BoundaryTensor
      M10Receipt)
    (leftBoundaryHilbert : BoundarySystem → LeftBoundaryHilbert)
    (rightBoundaryHilbert : BoundarySystem → RightBoundaryHilbert)
    (tensorInnerProduct : TensorHilbert → TensorHilbert → ℂ) where
  leftBoundaryPreparation : BoundarySystem → PreparationL
  rightBoundaryPreparation : BoundarySystem → PreparationR
  leftBoundaryPreparationAdmitted :
    ∀ boundary, domainL.admitted (leftBoundaryPreparation boundary)
  rightBoundaryPreparationAdmitted :
    ∀ boundary, domainR.admitted (rightBoundaryPreparation boundary)
  leftBoundaryHilbertIsM9Preparation :
    ∀ boundary,
      leftBoundaryHilbert boundary =
        PsiCutL (JSCutL (leftBoundaryPreparation boundary))
  rightBoundaryHilbertIsM9Preparation :
    ∀ boundary,
      rightBoundaryHilbert boundary =
        PsiCutR (JSCutR (rightBoundaryPreparation boundary))
  tensorInnerProductIsOriginal :
    UGSM10OriginalTensorHilbertInnerProduct
      LeftBoundaryHilbert RightBoundaryHilbert TensorHilbert ℂ
      cutInnerProductL cutInnerProductR (fun x y => x * y)
      tensorInnerProduct m10Product.pureTensor

section FiniteGram

variable
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {CutL PreparationL CutAlgebraL CoreL LeftHilbert ReceiptL : Type*}
    {domainL : UGSM9OriginalPreparationDomain SourceToken source
      CutL PreparationL CutAlgebraL}
    {JSCutL : PreparationL → CoreL}
    {coreToAlgebraL : CoreL → CutAlgebraL}
    {algebraMultiplyL : CutAlgebraL → CutAlgebraL → CutAlgebraL}
    {algebraDaggerL : CutAlgebraL → CutAlgebraL}
    {tauLL : CutAlgebraL → ℂ} {zetaLL : PreparationL → ℂ}
    {PsiCutL : CoreL → LeftHilbert}
    {cutInnerProductL : LeftHilbert → LeftHilbert → ℂ}
    {leftM9 : UGSM9OriginalCutPairingRepresentation
      SourceToken source CutL PreparationL CutAlgebraL CoreL LeftHilbert
      ℂ ReceiptL domainL JSCutL coreToAlgebraL algebraMultiplyL
      algebraDaggerL tauLL zetaLL PsiCutL cutInnerProductL}
    {leftRGP : UGSM9OriginalRGPStatement SourceToken source
      CutL PreparationL CutAlgebraL domainL zetaLL}
    {CutR PreparationR CutAlgebraR CoreR RightHilbert ReceiptR : Type*}
    {domainR : UGSM9OriginalPreparationDomain SourceToken source
      CutR PreparationR CutAlgebraR}
    {JSCutR : PreparationR → CoreR}
    {coreToAlgebraR : CoreR → CutAlgebraR}
    {algebraMultiplyR : CutAlgebraR → CutAlgebraR → CutAlgebraR}
    {algebraDaggerR : CutAlgebraR → CutAlgebraR}
    {tauLR : CutAlgebraR → ℂ} {zetaLR : PreparationR → ℂ}
    {PsiCutR : CoreR → RightHilbert}
    {cutInnerProductR : RightHilbert → RightHilbert → ℂ}
    {rightM9 : UGSM9OriginalCutPairingRepresentation
      SourceToken source CutR PreparationR CutAlgebraR CoreR RightHilbert
      ℂ ReceiptR domainR JSCutR coreToAlgebraR algebraMultiplyR
      algebraDaggerR tauLR zetaLR PsiCutR cutInnerProductR}
    {rightRGP : UGSM9OriginalRGPStatement SourceToken source
      CutR PreparationR CutAlgebraR domainR zetaLR}
    {BoundarySystem LeftBoundaryHilbert RightBoundaryHilbert
      TensorHilbert BoundaryTensor M10Receipt : Type*}
    {m10Product : UGSM10OriginalHilbertGNSProduct
      LeftBoundaryHilbert RightBoundaryHilbert TensorHilbert BoundaryTensor
      M10Receipt}
    {leftBoundaryHilbert : BoundarySystem → LeftBoundaryHilbert}
    {rightBoundaryHilbert : BoundarySystem → RightBoundaryHilbert}
    {tensorInnerProduct : TensorHilbert → TensorHilbert → ℂ}
    (bridge : UGSM9M10FiniteGramBoundaryBridge
      SourceToken source
      CutL PreparationL CutAlgebraL CoreL LeftHilbert ReceiptL
      domainL JSCutL coreToAlgebraL algebraMultiplyL algebraDaggerL
      tauLL zetaLL PsiCutL cutInnerProductL leftM9 leftRGP
      CutR PreparationR CutAlgebraR CoreR RightHilbert ReceiptR
      domainR JSCutR coreToAlgebraR algebraMultiplyR algebraDaggerR
      tauLR zetaLR PsiCutR cutInnerProductR rightM9 rightRGP
      BoundarySystem LeftBoundaryHilbert RightBoundaryHilbert
      TensorHilbert BoundaryTensor M10Receipt m10Product
      leftBoundaryHilbert rightBoundaryHilbert tensorInnerProduct)

def leftBoundaryGram {n : ℕ} (family : Fin n → BoundarySystem) :
    Fin n → Fin n → ℂ :=
  ugsM9OriginalFiniteGram leftRGP
    (fun i => bridge.leftBoundaryPreparation (family i))
    (fun i => bridge.leftBoundaryPreparationAdmitted (family i))

def rightBoundaryGram {n : ℕ} (family : Fin n → BoundarySystem) :
    Fin n → Fin n → ℂ :=
  ugsM9OriginalFiniteGram rightRGP
    (fun i => bridge.rightBoundaryPreparation (family i))
    (fun i => bridge.rightBoundaryPreparationAdmitted (family i))

theorem leftBoundaryGram_eq_M9_inner {n : ℕ}
    (family : Fin n → BoundarySystem) (i j : Fin n) :
    leftBoundaryGram bridge family i j =
      cutInnerProductL
        (leftBoundaryHilbert (family i))
        (leftBoundaryHilbert (family j)) := by
  calc
    leftBoundaryGram bridge family i j =
        leftRGP.originalCutPairing
          (bridge.leftBoundaryPreparation (family i))
          (bridge.leftBoundaryPreparation (family j)) :=
      ugsM9OriginalFiniteGram_eq_pairing leftRGP
        (fun k => bridge.leftBoundaryPreparation (family k))
        (fun k => bridge.leftBoundaryPreparationAdmitted (family k)) i j
    _ = zetaLL (domainL.reflectionGluing
          (bridge.leftBoundaryPreparation (family i))
          (bridge.leftBoundaryPreparation (family j))) :=
      leftRGP.reflectionGluingPairing
        (bridge.leftBoundaryPreparation (family i))
        (bridge.leftBoundaryPreparation (family j))
        (bridge.leftBoundaryPreparationAdmitted (family i))
        (bridge.leftBoundaryPreparationAdmitted (family j))
    _ = leftM9.originalTauLPairing
          (JSCutL (bridge.leftBoundaryPreparation (family i)))
          (JSCutL (bridge.leftBoundaryPreparation (family j))) :=
      leftM9.originalScalarToTraceExchange
        (bridge.leftBoundaryPreparation (family i))
        (bridge.leftBoundaryPreparation (family j))
        (bridge.leftBoundaryPreparationAdmitted (family i))
        (bridge.leftBoundaryPreparationAdmitted (family j))
    _ = cutInnerProductL
          (PsiCutL (JSCutL (bridge.leftBoundaryPreparation (family i))))
          (PsiCutL (JSCutL (bridge.leftBoundaryPreparation (family j)))) :=
      leftM9.existingCutCoreTraceIsometry _ _
    _ = cutInnerProductL
          (leftBoundaryHilbert (family i))
          (leftBoundaryHilbert (family j)) := by
      rw [bridge.leftBoundaryHilbertIsM9Preparation (family i),
        bridge.leftBoundaryHilbertIsM9Preparation (family j)]

theorem rightBoundaryGram_eq_M9_inner {n : ℕ}
    (family : Fin n → BoundarySystem) (i j : Fin n) :
    rightBoundaryGram bridge family i j =
      cutInnerProductR
        (rightBoundaryHilbert (family i))
        (rightBoundaryHilbert (family j)) := by
  calc
    rightBoundaryGram bridge family i j =
        rightRGP.originalCutPairing
          (bridge.rightBoundaryPreparation (family i))
          (bridge.rightBoundaryPreparation (family j)) :=
      ugsM9OriginalFiniteGram_eq_pairing rightRGP
        (fun k => bridge.rightBoundaryPreparation (family k))
        (fun k => bridge.rightBoundaryPreparationAdmitted (family k)) i j
    _ = zetaLR (domainR.reflectionGluing
          (bridge.rightBoundaryPreparation (family i))
          (bridge.rightBoundaryPreparation (family j))) :=
      rightRGP.reflectionGluingPairing
        (bridge.rightBoundaryPreparation (family i))
        (bridge.rightBoundaryPreparation (family j))
        (bridge.rightBoundaryPreparationAdmitted (family i))
        (bridge.rightBoundaryPreparationAdmitted (family j))
    _ = rightM9.originalTauLPairing
          (JSCutR (bridge.rightBoundaryPreparation (family i)))
          (JSCutR (bridge.rightBoundaryPreparation (family j))) :=
      rightM9.originalScalarToTraceExchange
        (bridge.rightBoundaryPreparation (family i))
        (bridge.rightBoundaryPreparation (family j))
        (bridge.rightBoundaryPreparationAdmitted (family i))
        (bridge.rightBoundaryPreparationAdmitted (family j))
    _ = cutInnerProductR
          (PsiCutR (JSCutR (bridge.rightBoundaryPreparation (family i))))
          (PsiCutR (JSCutR (bridge.rightBoundaryPreparation (family j)))) :=
      rightM9.existingCutCoreTraceIsometry _ _
    _ = cutInnerProductR
          (rightBoundaryHilbert (family i))
          (rightBoundaryHilbert (family j)) := by
      rw [bridge.rightBoundaryHilbertIsM9Preparation (family i),
        bridge.rightBoundaryHilbertIsM9Preparation (family j)]

/-- For every finite boundary family, the entrywise product of the two
original M9 R/G/P Gram matrices is exactly the M10 pure-tensor Gram matrix.
This is the finite-family Gram-level M9-to-M10 receiving, before the
linear-combination and zero-norm quotient steps. -/
theorem productGram_eq_M10_tensorGram {n : ℕ}
    (family : Fin n → BoundarySystem) (i j : Fin n) :
    leftBoundaryGram bridge family i j *
        rightBoundaryGram bridge family i j =
      tensorInnerProduct
        (m10Product.pureTensor
          (leftBoundaryHilbert (family i))
          (rightBoundaryHilbert (family i)))
        (m10Product.pureTensor
          (leftBoundaryHilbert (family j))
          (rightBoundaryHilbert (family j))) := by
  rw [leftBoundaryGram_eq_M9_inner bridge family i j,
    rightBoundaryGram_eq_M9_inner bridge family i j]
  exact (bridge.tensorInnerProductIsOriginal.pureTensorInnerProduct
    (leftBoundaryHilbert (family i))
    (leftBoundaryHilbert (family j))
    (rightBoundaryHilbert (family i))
    (rightBoundaryHilbert (family j))).symm

end FiniteGram

end UGSLean.M9M10RGPBridge
