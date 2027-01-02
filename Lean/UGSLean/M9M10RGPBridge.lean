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

/-
## Original M10 boundary-occurrence maps into the M9 admitted class

An M10 boundary system is an output of the component-to-boundary map; that
map need not be injective and therefore has no generally defined inverse.
The original M10 pair nevertheless carries the two component objects
themselves. On the indexed occurrences of the left and right boundaries of
that pair, the M9 preparation maps are the original component
identifications, not a chosen inverse of the boundary-system map.

The preparation type equalities below express the original identification
of the M9 preparation object with the M10 cobordism/component object. The
admissibility equalities identify the same original admitted class. No
extra positivity, factorization, or physical-domain assumption is added.
-/

section OriginalPairPreparationMaps

/-- The two original M10 components, viewed as M9 preparations. -/
structure UGSM9M10OriginalPairPreparationMaps
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Cobordism SourceSystem BoundarySystem DynamicalVariable M10Receipt : Type*)
    (admitted : Cobordism → Prop)
    (sourceSystem : Cobordism → SourceSystem)
    (boundarySystem : Cobordism → BoundarySystem)
    (literalDisjointUnion : Cobordism → Cobordism → Cobordism)
    (sourceSystemsDisjoint boundarySystemsDisjoint noSharedDynamicalVariables
      noCrossComponentInteraction : Cobordism → Cobordism → Prop)
    (closedPairingFinite : Cobordism → Prop)
    (m10Pair : UGSM10OriginalIndependentLiteralDisjointPair Cobordism
      SourceSystem BoundarySystem DynamicalVariable M10Receipt admitted
      sourceSystem boundarySystem literalDisjointUnion sourceSystemsDisjoint
      boundarySystemsDisjoint noSharedDynamicalVariables
      noCrossComponentInteraction closedPairingFinite)
    (CutL PreparationL CutAlgebraL CoreL : Type*)
    (domainL : UGSM9OriginalPreparationDomain SourceToken source
      CutL PreparationL CutAlgebraL)
    (JSCutL : PreparationL → CoreL)
    (preparationLIsCobordism : PreparationL = Cobordism)
    (CutR PreparationR CutAlgebraR CoreR : Type*)
    (domainR : UGSM9OriginalPreparationDomain SourceToken source
      CutR PreparationR CutAlgebraR)
    (JSCutR : PreparationR → CoreR)
    (preparationRIsCobordism : PreparationR = Cobordism) where
  leftM9AdmissibleClassIsTheOriginalM10Class :
    domainL.admitted =
      (fun preparation => admitted (cast preparationLIsCobordism preparation))
  rightM9AdmissibleClassIsTheOriginalM10Class :
    domainR.admitted =
      (fun preparation => admitted (cast preparationRIsCobordism preparation))

/-- Construct both source maps directly when the original M9
preparation class is the very same cobordism type used by M10. The two
admissibility equalities merely record that both modules use the same
original admitted predicate; when the domain is defined with that predicate,
they are reflexive. -/
def ugsM9M10OriginalPairPreparationMapsOfSameObjectClass
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Cobordism SourceSystem BoundarySystem DynamicalVariable M10Receipt : Type*)
    (admitted : Cobordism → Prop)
    (sourceSystem : Cobordism → SourceSystem)
    (boundarySystem : Cobordism → BoundarySystem)
    (literalDisjointUnion : Cobordism → Cobordism → Cobordism)
    (sourceSystemsDisjoint boundarySystemsDisjoint noSharedDynamicalVariables
      noCrossComponentInteraction : Cobordism → Cobordism → Prop)
    (closedPairingFinite : Cobordism → Prop)
    (m10Pair : UGSM10OriginalIndependentLiteralDisjointPair Cobordism
      SourceSystem BoundarySystem DynamicalVariable M10Receipt admitted
      sourceSystem boundarySystem literalDisjointUnion sourceSystemsDisjoint
      boundarySystemsDisjoint noSharedDynamicalVariables
      noCrossComponentInteraction closedPairingFinite)
    (CutL CutAlgebraL CoreL : Type*)
    (domainL : UGSM9OriginalPreparationDomain SourceToken source
      CutL Cobordism CutAlgebraL)
    (JSCutL : Cobordism → CoreL)
    (CutR CutAlgebraR CoreR : Type*)
    (domainR : UGSM9OriginalPreparationDomain SourceToken source
      CutR Cobordism CutAlgebraR)
    (JSCutR : Cobordism → CoreR)
    (leftDomainUsesOriginalAdmittedClass : domainL.admitted = admitted)
    (rightDomainUsesOriginalAdmittedClass : domainR.admitted = admitted) :
    UGSM9M10OriginalPairPreparationMaps SourceToken source
      Cobordism SourceSystem BoundarySystem DynamicalVariable M10Receipt
      admitted sourceSystem boundarySystem literalDisjointUnion
      sourceSystemsDisjoint boundarySystemsDisjoint noSharedDynamicalVariables
      noCrossComponentInteraction closedPairingFinite m10Pair
      CutL Cobordism CutAlgebraL CoreL domainL JSCutL rfl
      CutR Cobordism CutAlgebraR CoreR domainR JSCutR rfl :=
  { leftM9AdmissibleClassIsTheOriginalM10Class := by
      simpa using leftDomainUsesOriginalAdmittedClass
    rightM9AdmissibleClassIsTheOriginalM10Class := by
      simpa using rightDomainUsesOriginalAdmittedClass }

variable
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {Cobordism SourceSystem BoundarySystem DynamicalVariable M10Receipt : Type*}
    {admitted : Cobordism → Prop}
    {sourceSystem : Cobordism → SourceSystem}
    {boundarySystem : Cobordism → BoundarySystem}
    {literalDisjointUnion : Cobordism → Cobordism → Cobordism}
    {sourceSystemsDisjoint boundarySystemsDisjoint noSharedDynamicalVariables
      noCrossComponentInteraction : Cobordism → Cobordism → Prop}
    {closedPairingFinite : Cobordism → Prop}
    {m10Pair : UGSM10OriginalIndependentLiteralDisjointPair Cobordism
      SourceSystem BoundarySystem DynamicalVariable M10Receipt admitted
      sourceSystem boundarySystem literalDisjointUnion sourceSystemsDisjoint
      boundarySystemsDisjoint noSharedDynamicalVariables
      noCrossComponentInteraction closedPairingFinite}
    {CutL PreparationL CutAlgebraL CoreL : Type*}
    {domainL : UGSM9OriginalPreparationDomain SourceToken source
      CutL PreparationL CutAlgebraL}
    {JSCutL : PreparationL → CoreL}
    {preparationLIsCobordism : PreparationL = Cobordism}
    {CutR PreparationR CutAlgebraR CoreR : Type*}
    {domainR : UGSM9OriginalPreparationDomain SourceToken source
      CutR PreparationR CutAlgebraR}
    {JSCutR : PreparationR → CoreR}
    {preparationRIsCobordism : PreparationR = Cobordism}
    (maps : UGSM9M10OriginalPairPreparationMaps SourceToken source
      Cobordism SourceSystem BoundarySystem DynamicalVariable M10Receipt
      admitted sourceSystem boundarySystem literalDisjointUnion
      sourceSystemsDisjoint boundarySystemsDisjoint noSharedDynamicalVariables
      noCrossComponentInteraction closedPairingFinite m10Pair
      CutL PreparationL CutAlgebraL CoreL domainL JSCutL
      preparationLIsCobordism
      CutR PreparationR CutAlgebraR CoreR domainR JSCutR
      preparationRIsCobordism)

/-- The left M10 component is the left M9 preparation under the original
object-class identification. -/
def leftM9Preparation : PreparationL :=
  cast preparationLIsCobordism.symm m10Pair.leftComponent

/-- The right M10 component is the right M9 preparation under the original
object-class identification. -/
def rightM9Preparation : PreparationR :=
  cast preparationRIsCobordism.symm m10Pair.rightComponent

theorem leftM9Preparation_isAdmitted :
    domainL.admitted (leftM9Preparation) := by
  rw [maps.leftM9AdmissibleClassIsTheOriginalM10Class]
  simpa [leftM9Preparation] using m10Pair.leftIsAdmitted

theorem rightM9Preparation_isAdmitted :
    domainR.admitted (rightM9Preparation) := by
  rw [maps.rightM9AdmissibleClassIsTheOriginalM10Class]
  simpa [rightM9Preparation] using m10Pair.rightIsAdmitted

/-- The exact left-boundary occurrence belonging to the original M10 pair.
This is intentionally an indexed occurrence, not an inverse of the
possibly non-injective component-to-boundary map. -/
abbrev LeftOriginalBoundaryOccurrence :=
  { boundary : BoundarySystem //
      boundary = boundarySystem m10Pair.leftComponent }

/-- The exact right-boundary occurrence belonging to the original M10 pair. -/
abbrev RightOriginalBoundaryOccurrence :=
  { boundary : BoundarySystem //
      boundary = boundarySystem m10Pair.rightComponent }

def leftOriginalBoundaryOccurrence : LeftOriginalBoundaryOccurrence :=
  ⟨boundarySystem m10Pair.leftComponent, rfl⟩

def rightOriginalBoundaryOccurrence : RightOriginalBoundaryOccurrence :=
  ⟨boundarySystem m10Pair.rightComponent, rfl⟩

/-- Original left boundary occurrence to its M9 admitted preparation. -/
def leftBoundaryToM9Preparation
    (_boundary : LeftOriginalBoundaryOccurrence) : PreparationL :=
  leftM9Preparation

theorem leftBoundaryToM9Preparation_isAdmitted
    (boundary : LeftOriginalBoundaryOccurrence) :
    domainL.admitted (leftBoundaryToM9Preparation boundary) :=
  leftM9Preparation_isAdmitted maps

/-- Original right boundary occurrence to its M9 admitted preparation. -/
def rightBoundaryToM9Preparation
    (_boundary : RightOriginalBoundaryOccurrence) : PreparationR :=
  rightM9Preparation

theorem rightBoundaryToM9Preparation_isAdmitted
    (boundary : RightOriginalBoundaryOccurrence) :
    domainR.admitted (rightBoundaryToM9Preparation boundary) :=
  rightM9Preparation_isAdmitted maps

/-- The boundary-indexed maps feed the original M9 source-local cut
generators, without selecting a preimage of the component-to-boundary map. -/
def leftBoundaryToM9Cut (boundary : LeftOriginalBoundaryOccurrence) :
    CoreL :=
  JSCutL (leftBoundaryToM9Preparation boundary)

def rightBoundaryToM9Cut (boundary : RightOriginalBoundaryOccurrence) :
    CoreR :=
  JSCutR (rightBoundaryToM9Preparation boundary)

theorem leftBoundaryToM9Cut_isOriginalGeneratorImage
    (boundary : LeftOriginalBoundaryOccurrence) :
    leftBoundaryToM9Cut boundary =
      JSCutL (leftM9Preparation) := rfl

theorem rightBoundaryToM9Cut_isOriginalGeneratorImage
    (boundary : RightOriginalBoundaryOccurrence) :
    rightBoundaryToM9Cut boundary =
      JSCutR (rightM9Preparation) := rfl

end OriginalPairPreparationMaps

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

def leftBoundaryGram {n : ℕ} (leftFamily : Fin n → BoundarySystem) :
    Fin n → Fin n → ℂ :=
  ugsM9OriginalFiniteGram leftRGP
    (fun i => bridge.leftBoundaryPreparation (leftFamily i))
    (fun i => bridge.leftBoundaryPreparationAdmitted (leftFamily i))

def rightBoundaryGram {n : ℕ} (rightFamily : Fin n → BoundarySystem) :
    Fin n → Fin n → ℂ :=
  ugsM9OriginalFiniteGram rightRGP
    (fun i => bridge.rightBoundaryPreparation (rightFamily i))
    (fun i => bridge.rightBoundaryPreparationAdmitted (rightFamily i))

theorem leftBoundaryGram_eq_M9_inner {n : ℕ}
    (leftFamily : Fin n → BoundarySystem) (i j : Fin n) :
    leftBoundaryGram bridge leftFamily i j =
      cutInnerProductL
        (leftBoundaryHilbert (leftFamily i))
        (leftBoundaryHilbert (leftFamily j)) := by
  calc
    leftBoundaryGram bridge leftFamily i j =
        leftRGP.originalCutPairing
          (bridge.leftBoundaryPreparation (leftFamily i))
          (bridge.leftBoundaryPreparation (leftFamily j)) :=
      ugsM9OriginalFiniteGram_eq_pairing leftRGP
        (fun k => bridge.leftBoundaryPreparation (leftFamily k))
        (fun k => bridge.leftBoundaryPreparationAdmitted (leftFamily k)) i j
    _ = zetaLL (domainL.reflectionGluing
          (bridge.leftBoundaryPreparation (leftFamily i))
          (bridge.leftBoundaryPreparation (leftFamily j))) :=
      leftRGP.reflectionGluingPairing
        (bridge.leftBoundaryPreparation (leftFamily i))
        (bridge.leftBoundaryPreparation (leftFamily j))
        (bridge.leftBoundaryPreparationAdmitted (leftFamily i))
        (bridge.leftBoundaryPreparationAdmitted (leftFamily j))
    _ = leftM9.originalTauLPairing
          (JSCutL (bridge.leftBoundaryPreparation (leftFamily i)))
          (JSCutL (bridge.leftBoundaryPreparation (leftFamily j))) :=
      leftM9.originalScalarToTraceExchange
        (bridge.leftBoundaryPreparation (leftFamily i))
        (bridge.leftBoundaryPreparation (leftFamily j))
        (bridge.leftBoundaryPreparationAdmitted (leftFamily i))
        (bridge.leftBoundaryPreparationAdmitted (leftFamily j))
    _ = cutInnerProductL
          (PsiCutL (JSCutL (bridge.leftBoundaryPreparation (leftFamily i))))
          (PsiCutL (JSCutL (bridge.leftBoundaryPreparation (leftFamily j)))) :=
      leftM9.existingCutCoreTraceIsometry _ _
    _ = cutInnerProductL
          (leftBoundaryHilbert (leftFamily i))
          (leftBoundaryHilbert (leftFamily j)) := by
      rw [bridge.leftBoundaryHilbertIsM9Preparation (leftFamily i),
        bridge.leftBoundaryHilbertIsM9Preparation (leftFamily j)]

theorem rightBoundaryGram_eq_M9_inner {n : ℕ}
    (rightFamily : Fin n → BoundarySystem) (i j : Fin n) :
    rightBoundaryGram bridge rightFamily i j =
      cutInnerProductR
        (rightBoundaryHilbert (rightFamily i))
        (rightBoundaryHilbert (rightFamily j)) := by
  calc
    rightBoundaryGram bridge rightFamily i j =
        rightRGP.originalCutPairing
          (bridge.rightBoundaryPreparation (rightFamily i))
          (bridge.rightBoundaryPreparation (rightFamily j)) :=
      ugsM9OriginalFiniteGram_eq_pairing rightRGP
        (fun k => bridge.rightBoundaryPreparation (rightFamily k))
        (fun k => bridge.rightBoundaryPreparationAdmitted (rightFamily k)) i j
    _ = zetaLR (domainR.reflectionGluing
          (bridge.rightBoundaryPreparation (rightFamily i))
          (bridge.rightBoundaryPreparation (rightFamily j))) :=
      rightRGP.reflectionGluingPairing
        (bridge.rightBoundaryPreparation (rightFamily i))
        (bridge.rightBoundaryPreparation (rightFamily j))
        (bridge.rightBoundaryPreparationAdmitted (rightFamily i))
        (bridge.rightBoundaryPreparationAdmitted (rightFamily j))
    _ = rightM9.originalTauLPairing
          (JSCutR (bridge.rightBoundaryPreparation (rightFamily i)))
          (JSCutR (bridge.rightBoundaryPreparation (rightFamily j))) :=
      rightM9.originalScalarToTraceExchange
        (bridge.rightBoundaryPreparation (rightFamily i))
        (bridge.rightBoundaryPreparation (rightFamily j))
        (bridge.rightBoundaryPreparationAdmitted (rightFamily i))
        (bridge.rightBoundaryPreparationAdmitted (rightFamily j))
    _ = cutInnerProductR
          (PsiCutR (JSCutR (bridge.rightBoundaryPreparation (rightFamily i))))
          (PsiCutR (JSCutR (bridge.rightBoundaryPreparation (rightFamily j)))) :=
      rightM9.existingCutCoreTraceIsometry _ _
    _ = cutInnerProductR
          (rightBoundaryHilbert (rightFamily i))
          (rightBoundaryHilbert (rightFamily j)) := by
      rw [bridge.rightBoundaryHilbertIsM9Preparation (rightFamily i),
        bridge.rightBoundaryHilbertIsM9Preparation (rightFamily j)]

/-- For every finite boundary family, the entrywise product of the two
original M9 R/G/P Gram matrices is exactly the M10 pure-tensor Gram matrix.
This is the finite-family Gram-level M9-to-M10 receiving, before the
linear-combination and zero-norm quotient steps. -/
theorem productGram_eq_M10_tensorGram {n : ℕ}
    (leftFamily rightFamily : Fin n → BoundarySystem) (i j : Fin n) :
    leftBoundaryGram bridge leftFamily i j *
        rightBoundaryGram bridge rightFamily i j =
      tensorInnerProduct
        (m10Product.pureTensor
          (leftBoundaryHilbert (leftFamily i))
          (rightBoundaryHilbert (rightFamily i)))
        (m10Product.pureTensor
          (leftBoundaryHilbert (leftFamily j))
          (rightBoundaryHilbert (rightFamily j))) := by
  rw [leftBoundaryGram_eq_M9_inner bridge leftFamily i j,
    rightBoundaryGram_eq_M9_inner bridge rightFamily i j]
  exact (bridge.tensorInnerProductIsOriginal.pureTensorInnerProduct
    (leftBoundaryHilbert (leftFamily i))
    (leftBoundaryHilbert (leftFamily j))
    (rightBoundaryHilbert (rightFamily i))
    (rightBoundaryHilbert (rightFamily j))).symm

end FiniteGram

end UGSLean.M9M10RGPBridge
