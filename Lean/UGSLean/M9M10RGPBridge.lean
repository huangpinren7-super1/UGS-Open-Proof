import UGSLean.M9
import UGSLean.M10
import UGSLean.M9M10Receiving

/-!
# M9 R/G/P finite-Gram to M10 tensor-generator bridge

This module binds the two original M9 finite-Gram witnesses to the actual
M10 pure-tensor generator on original pair-indexed boundary occurrences.
It derives the pairwise Gram receiving, the finite-sum product-form
isometry, the exact representation-level zero-norm quotient, and the
completion of the full component algebraic tensor into the original
product-GNS Hilbert.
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
    [InnerProductSpace ℂ TensorHilbert]
    [CompleteSpace TensorHilbert]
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
    [InnerProductSpace ℂ TensorHilbert]
    [CompleteSpace TensorHilbert]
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


/-!
## Finite families indexed by original M10 pair/component occurrences

Unlike a family of bare boundary values, this family retains for each
index the actual original M10 independent literal-disjoint pair. Its left
and right preparation maps are the pair-indexed maps constructed above.
The M8 line-section carrier remains distinct from the M10 BoundarySystem
carrier. On each original pair/component occurrence, an exact readout
identity connects the M10 boundary-Hilbert readout to the Hilbert readout
of the M8 line section; paper (24.15) then gives the concrete M9 vector.
The original M9 R/G/P witness and trace isometry give the component Gram
identities, and the original M10 tensor law gives their product tensor
Gram identity.
-/

section OriginalM10PairFamily

variable
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {Cobordism SourceSystem BoundarySystem DynamicalVariable M10Receipt
      LeftHilbert RightHilbert : Type*}
    {admitted : Cobordism → Prop}
    {sourceSystem : Cobordism → SourceSystem}
    {boundarySystem : Cobordism → BoundarySystem}
    {leftBoundaryHilbert : BoundarySystem → LeftHilbert}
    {rightBoundaryHilbert : BoundarySystem → RightHilbert}
    {literalDisjointUnion : Cobordism → Cobordism → Cobordism}
    {sourceSystemsDisjoint boundarySystemsDisjoint noSharedDynamicalVariables
      noCrossComponentInteraction : Cobordism → Cobordism → Prop}
    {closedPairingFinite : Cobordism → Prop}
    {CutL CutAlgebraL CoreL ReceiptL : Type*}
    {domainL : UGSM9OriginalPreparationDomain SourceToken source
      CutL Cobordism CutAlgebraL}
    {JSCutL : Cobordism → CoreL}
    {coreToAlgebraL : CoreL → CutAlgebraL}
    {algebraMultiplyL : CutAlgebraL → CutAlgebraL → CutAlgebraL}
    {algebraDaggerL : CutAlgebraL → CutAlgebraL}
    {tauLL : CutAlgebraL → ℂ}
    {zetaLL : Cobordism → ℂ}
    {PsiCutL : CoreL → LeftHilbert}
    {cutInnerProductL : LeftHilbert → LeftHilbert → ℂ}
    {leftM9 : UGSM9OriginalCutPairingRepresentation SourceToken source
      CutL Cobordism CutAlgebraL CoreL LeftHilbert ℂ ReceiptL domainL
      JSCutL coreToAlgebraL algebraMultiplyL algebraDaggerL tauLL zetaLL
      PsiCutL cutInnerProductL}
    {leftRGP : UGSM9OriginalRGPStatement SourceToken source
      CutL Cobordism CutAlgebraL domainL zetaLL}
    {CutR CutAlgebraR CoreR ReceiptR : Type*}
    {domainR : UGSM9OriginalPreparationDomain SourceToken source
      CutR Cobordism CutAlgebraR}
    {JSCutR : Cobordism → CoreR}
    {coreToAlgebraR : CoreR → CutAlgebraR}
    {algebraMultiplyR : CutAlgebraR → CutAlgebraR → CutAlgebraR}
    {algebraDaggerR : CutAlgebraR → CutAlgebraR}
    {tauLR : CutAlgebraR → ℂ}
    {zetaLR : Cobordism → ℂ}
    {PsiCutR : CoreR → RightHilbert}
    {cutInnerProductR : RightHilbert → RightHilbert → ℂ}
    {rightM9 : UGSM9OriginalCutPairingRepresentation SourceToken source
      CutR Cobordism CutAlgebraR CoreR RightHilbert ℂ ReceiptR domainR
      JSCutR coreToAlgebraR algebraMultiplyR algebraDaggerR tauLR zetaLR
      PsiCutR cutInnerProductR}
    {rightRGP : UGSM9OriginalRGPStatement SourceToken source
      CutR Cobordism CutAlgebraR domainR zetaLR}
    {M8LineSectionL M8LineSectionR : Type*}
    {leftM8M9 : UGSM9M8LineSectionIntertwining SourceToken source
      CutL Cobordism CoreL M8LineSectionL LeftHilbert ReceiptL JSCutL PsiCutL}
    {rightM8M9 : UGSM9M8LineSectionIntertwining SourceToken source
      CutR Cobordism CoreR M8LineSectionR RightHilbert ReceiptR JSCutR PsiCutR}
    (leftDomainUsesOriginalM10AdmittedClass : domainL.admitted = admitted)
    (rightDomainUsesOriginalM10AdmittedClass : domainR.admitted = admitted)
    {n : ℕ}
    (pairFamily : Fin n →
      UGSM10OriginalIndependentLiteralDisjointPair Cobordism SourceSystem
        BoundarySystem DynamicalVariable M10Receipt admitted sourceSystem
        boundarySystem literalDisjointUnion sourceSystemsDisjoint
        boundarySystemsDisjoint noSharedDynamicalVariables
        noCrossComponentInteraction closedPairingFinite)
    (leftM10BoundaryReadoutIsM8SectionReadout :
      ∀ i : Fin n,
        leftBoundaryHilbert (boundarySystem (pairFamily i).leftComponent) =
          leftM8M9.lineSectionToHilbert
            (leftM8M9.M8LineSection (pairFamily i).leftComponent))
    (rightM10BoundaryReadoutIsM8SectionReadout :
      ∀ i : Fin n,
        rightBoundaryHilbert (boundarySystem (pairFamily i).rightComponent) =
          rightM8M9.lineSectionToHilbert
            (rightM8M9.M8LineSection (pairFamily i).rightComponent))
    {TensorHilbert BoundaryTensor M10ProductReceipt : Type*}
    [InnerProductSpace ℂ TensorHilbert]
    [CompleteSpace TensorHilbert]
    (m10Product : UGSM10OriginalHilbertGNSProduct
      LeftHilbert RightHilbert TensorHilbert BoundaryTensor M10ProductReceipt)
    (tensorInnerProduct : TensorHilbert → TensorHilbert → ℂ)
    (tensorInnerProductIsOriginal :
      UGSM10OriginalTensorHilbertInnerProduct
        LeftHilbert RightHilbert TensorHilbert ℂ
        cutInnerProductL cutInnerProductR (fun x y => x * y)
        tensorInnerProduct m10Product.pureTensor)
    (tensorInnerProductIsHilbertInner :
      ∀ x y, tensorInnerProduct x y = inner x y)

def originalPairPreparationMaps (i : Fin n) :
    UGSM9M10OriginalPairPreparationMaps SourceToken source
      Cobordism SourceSystem BoundarySystem DynamicalVariable M10Receipt
      admitted sourceSystem boundarySystem literalDisjointUnion
      sourceSystemsDisjoint boundarySystemsDisjoint noSharedDynamicalVariables
      noCrossComponentInteraction closedPairingFinite (pairFamily i)
      CutL Cobordism CutAlgebraL CoreL domainL JSCutL rfl
      CutR Cobordism CutAlgebraR CoreR domainR JSCutR rfl :=
  ugsM9M10OriginalPairPreparationMapsOfSameObjectClass
    SourceToken source Cobordism SourceSystem BoundarySystem DynamicalVariable
    M10Receipt admitted sourceSystem boundarySystem literalDisjointUnion
    sourceSystemsDisjoint boundarySystemsDisjoint noSharedDynamicalVariables
    noCrossComponentInteraction closedPairingFinite (pairFamily i)
    CutL CutAlgebraL CoreL domainL JSCutL
    CutR CutAlgebraR CoreR domainR JSCutR
    leftDomainUsesOriginalM10AdmittedClass
    rightDomainUsesOriginalM10AdmittedClass

/-- Left M10 component, transported to the M9 admitted preparation class
through the original indexed boundary occurrence. -/
def originalPairLeftPreparation (i : Fin n) : Cobordism :=
  leftBoundaryToM9Preparation
    (originalPairPreparationMaps i)
    (leftOriginalBoundaryOccurrence (originalPairPreparationMaps i))

/-- Right M10 component, transported to the M9 admitted preparation class. -/
def originalPairRightPreparation (i : Fin n) : Cobordism :=
  rightBoundaryToM9Preparation
    (originalPairPreparationMaps i)
    (rightOriginalBoundaryOccurrence (originalPairPreparationMaps i))

theorem originalPairLeftPreparation_eq_component (i : Fin n) :
    originalPairLeftPreparation pairFamily i = (pairFamily i).leftComponent := by
  simp [originalPairLeftPreparation, originalPairPreparationMaps,
    leftBoundaryToM9Preparation, leftM9Preparation,
    leftOriginalBoundaryOccurrence,
    ugsM9M10OriginalPairPreparationMapsOfSameObjectClass]

theorem originalPairRightPreparation_eq_component (i : Fin n) :
    originalPairRightPreparation pairFamily i = (pairFamily i).rightComponent := by
  simp [originalPairRightPreparation, originalPairPreparationMaps,
    rightBoundaryToM9Preparation, rightM9Preparation,
    rightOriginalBoundaryOccurrence,
    ugsM9M10OriginalPairPreparationMapsOfSameObjectClass]

theorem originalPairLeftPreparation_isAdmitted (i : Fin n) :
    domainL.admitted (originalPairLeftPreparation pairFamily i) :=
  leftBoundaryToM9Preparation_isAdmitted
    (originalPairPreparationMaps i)
    (leftOriginalBoundaryOccurrence (originalPairPreparationMaps i))

theorem originalPairRightPreparation_isAdmitted (i : Fin n) :
    domainR.admitted (originalPairRightPreparation pairFamily i) :=
  rightBoundaryToM9Preparation_isAdmitted
    (originalPairPreparationMaps i)
    (rightOriginalBoundaryOccurrence (originalPairPreparationMaps i))

/-- The M10 left boundary Hilbert readout on the original pair/component
occurrence is exactly the M9 vector generated from its admitted preparation.
This is obtained by composing the original M8/M9 line-section identity
(24.15) with the pair-indexed preparation map. -/
theorem originalPairLeftBoundaryReadout_eq_M9Vector (i : Fin n) :
    leftBoundaryHilbert (boundarySystem (pairFamily i).leftComponent) =
      PsiCutL (JSCutL (originalPairLeftPreparation pairFamily i)) := by
  calc
    leftBoundaryHilbert (boundarySystem (pairFamily i).leftComponent) =
        leftM8M9.lineSectionToHilbert
          (leftM8M9.M8LineSection (pairFamily i).leftComponent) :=
      leftM10BoundaryReadoutIsM8SectionReadout i
    _ = PsiCutL (JSCutL (originalPairLeftPreparation pairFamily i)) := by
      rw [originalPairLeftPreparation_eq_component]
      exact leftM8M9.sameCutHilbertVector (pairFamily i).leftComponent

/-- The M10 right boundary Hilbert readout on the original pair/component
occurrence is exactly its M9 cut-evaluation vector. -/
theorem originalPairRightBoundaryReadout_eq_M9Vector (i : Fin n) :
    rightBoundaryHilbert (boundarySystem (pairFamily i).rightComponent) =
      PsiCutR (JSCutR (originalPairRightPreparation pairFamily i)) := by
  calc
    rightBoundaryHilbert (boundarySystem (pairFamily i).rightComponent) =
        rightM8M9.lineSectionToHilbert
          (rightM8M9.M8LineSection (pairFamily i).rightComponent) :=
      rightM10BoundaryReadoutIsM8SectionReadout i
    _ = PsiCutR (JSCutR (originalPairRightPreparation pairFamily i)) := by
      rw [originalPairRightPreparation_eq_component]
      exact rightM8M9.sameCutHilbertVector (pairFamily i).rightComponent

/-- The left R/G/P finite Gram matrix evaluated on the left components of
one finite family of original M10 independent pairs. -/
noncomputable def originalPairLeftGram :
    Fin n → Fin n → ℂ :=
  ugsM9OriginalFiniteGram leftRGP
    (originalPairLeftPreparation pairFamily)
    (originalPairLeftPreparation_isAdmitted pairFamily)

/-- The right R/G/P finite Gram matrix on the same indexed M10 pair family. -/
noncomputable def originalPairRightGram :
    Fin n → Fin n → ℂ :=
  ugsM9OriginalFiniteGram rightRGP
    (originalPairRightPreparation pairFamily)
    (originalPairRightPreparation_isAdmitted pairFamily)

theorem originalPairLeftGram_eq_M10BoundaryInner (i j : Fin n) :
    originalPairLeftGram pairFamily i j =
      cutInnerProductL
        (leftBoundaryHilbert (boundarySystem (pairFamily i).leftComponent))
        (leftBoundaryHilbert (boundarySystem (pairFamily j).leftComponent)) := by
  calc
    originalPairLeftGram pairFamily i j =
        leftRGP.originalCutPairing
          (originalPairLeftPreparation pairFamily i)
          (originalPairLeftPreparation pairFamily j) :=
      ugsM9OriginalFiniteGram_eq_pairing leftRGP
        (originalPairLeftPreparation pairFamily)
        (originalPairLeftPreparation_isAdmitted pairFamily) i j
    _ = zetaLL (domainL.reflectionGluing
          (originalPairLeftPreparation pairFamily i)
          (originalPairLeftPreparation pairFamily j)) :=
      leftRGP.reflectionGluingPairing
        (originalPairLeftPreparation pairFamily i)
        (originalPairLeftPreparation pairFamily j)
        (originalPairLeftPreparation_isAdmitted pairFamily i)
        (originalPairLeftPreparation_isAdmitted pairFamily j)
    _ = leftM9.originalTauLPairing
          (JSCutL (originalPairLeftPreparation pairFamily i))
          (JSCutL (originalPairLeftPreparation pairFamily j)) :=
      leftM9.originalScalarToTraceExchange
        (originalPairLeftPreparation pairFamily i)
        (originalPairLeftPreparation pairFamily j)
        (originalPairLeftPreparation_isAdmitted pairFamily i)
        (originalPairLeftPreparation_isAdmitted pairFamily j)
    _ = cutInnerProductL
          (PsiCutL (JSCutL (originalPairLeftPreparation pairFamily i)))
          (PsiCutL (JSCutL (originalPairLeftPreparation pairFamily j))) :=
      leftM9.existingCutCoreTraceIsometry _ _
    _ = cutInnerProductL
          (leftBoundaryHilbert (boundarySystem (pairFamily i).leftComponent))
          (leftBoundaryHilbert (boundarySystem (pairFamily j).leftComponent)) := by
      rw [← originalPairLeftBoundaryReadout_eq_M9Vector pairFamily i,
        ← originalPairLeftBoundaryReadout_eq_M9Vector pairFamily j]

theorem originalPairRightGram_eq_M10BoundaryInner (i j : Fin n) :
    originalPairRightGram pairFamily i j =
      cutInnerProductR
        (rightBoundaryHilbert (boundarySystem (pairFamily i).rightComponent))
        (rightBoundaryHilbert (boundarySystem (pairFamily j).rightComponent)) := by
  calc
    originalPairRightGram pairFamily i j =
        rightRGP.originalCutPairing
          (originalPairRightPreparation pairFamily i)
          (originalPairRightPreparation pairFamily j) :=
      ugsM9OriginalFiniteGram_eq_pairing rightRGP
        (originalPairRightPreparation pairFamily)
        (originalPairRightPreparation_isAdmitted pairFamily) i j
    _ = zetaLR (domainR.reflectionGluing
          (originalPairRightPreparation pairFamily i)
          (originalPairRightPreparation pairFamily j)) :=
      rightRGP.reflectionGluingPairing
        (originalPairRightPreparation pairFamily i)
        (originalPairRightPreparation pairFamily j)
        (originalPairRightPreparation_isAdmitted pairFamily i)
        (originalPairRightPreparation_isAdmitted pairFamily j)
    _ = rightM9.originalTauLPairing
          (JSCutR (originalPairRightPreparation pairFamily i))
          (JSCutR (originalPairRightPreparation pairFamily j)) :=
      rightM9.originalScalarToTraceExchange
        (originalPairRightPreparation pairFamily i)
        (originalPairRightPreparation pairFamily j)
        (originalPairRightPreparation_isAdmitted pairFamily i)
        (originalPairRightPreparation_isAdmitted pairFamily j)
    _ = cutInnerProductR
          (PsiCutR (JSCutR (originalPairRightPreparation pairFamily i)))
          (PsiCutR (JSCutR (originalPairRightPreparation pairFamily j))) :=
      rightM9.existingCutCoreTraceIsometry _ _
    _ = cutInnerProductR
          (rightBoundaryHilbert (boundarySystem (pairFamily i).rightComponent))
          (rightBoundaryHilbert (boundarySystem (pairFamily j).rightComponent)) := by
      rw [← originalPairRightBoundaryReadout_eq_M9Vector pairFamily i,
        ← originalPairRightBoundaryReadout_eq_M9Vector pairFamily j]

/-- The actual M10 pure tensor generated by one original pair-indexed
component occurrence. -/
def originalPairM10TensorVector (i : Fin n) : TensorHilbert :=
  m10Product.pureTensor
    (leftBoundaryHilbert (boundarySystem (pairFamily i).leftComponent))
    (rightBoundaryHilbert (boundarySystem (pairFamily i).rightComponent))

/-- The product of the two original M9 R/G/P Gram entries is exactly the
M10 pure-tensor Gram entry for the same pair-indexed family. This is the
pairwise finite-Gram receiving, now indexed by original M10 pairs rather
than arbitrary boundary-system values. -/
theorem originalPairProductGram_eq_M10TensorGram (i j : Fin n) :
    originalPairLeftGram pairFamily i j *
        originalPairRightGram pairFamily i j =
      tensorInnerProduct
        (originalPairM10TensorVector pairFamily i)
        (originalPairM10TensorVector pairFamily j) := by
  rw [originalPairLeftGram_eq_M10BoundaryInner pairFamily i j,
    originalPairRightGram_eq_M10BoundaryInner pairFamily i j]
  exact (tensorInnerProductIsOriginal.pureTensorInnerProduct
    (leftBoundaryHilbert (boundarySystem (pairFamily i).leftComponent))
    (leftBoundaryHilbert (boundarySystem (pairFamily j).leftComponent))
    (rightBoundaryHilbert (boundarySystem (pairFamily i).rightComponent))
    (rightBoundaryHilbert (boundarySystem (pairFamily j).rightComponent))).symm

/-
## Finite algebraic tensor, product form, and its exact null quotient

This is the finite-sum identity (24.33), not just its pairwise special
case. The coefficient object is a finitely supported family on the
original M10 pair/component indices. The product form is the original
entrywise product of the two component M9 Gram pairings. Its pullback
through the M10 pure-tensor linear combination map is the actual Hilbert
inner product on the product GNS carrier.
-/

/-- The finite algebraic tensor vector associated with a finitely supported
family of original M10 independent-pair occurrences. -/
noncomputable def originalPairFiniteTensorLinearMap :
    (Fin n →₀ ℂ) →ₗ[ℂ] TensorHilbert :=
  Finsupp.linearCombination ℂ (originalPairM10TensorVector pairFamily)

/-- The original product positive form on finite sums, written exactly as
the double sum in paper (24.33). -/
def originalPairFiniteProductForm
    (left right : Fin n →₀ ℂ) : ℂ :=
  left.sum (fun i a =>
    right.sum (fun j b =>
      star a *
        (b *
          (originalPairLeftGram pairFamily i j *
            originalPairRightGram pairFamily i j))))

/-- Finite-sum sesquilinear-form isometry (24.33): the original M9 product
form equals the inner product of the corresponding finite M10 pure-tensor
sums. -/
theorem originalPairFiniteProductForm_eq_M10_inner
    (left right : Fin n →₀ ℂ) :
    originalPairFiniteProductForm pairFamily left right =
      inner
        (originalPairFiniteTensorLinearMap pairFamily left)
        (originalPairFiniteTensorLinearMap pairFamily right) := by
  classical
  simp only [originalPairFiniteProductForm,
    originalPairFiniteTensorLinearMap,
    Finsupp.linearCombination_apply]
  rw [Finsupp.sum_inner, Finsupp.inner_sum]
  simp_rw [inner_smul_left, inner_smul_right]
  simp_rw [← tensorInnerProductIsHilbertInner]
  simp_rw [← originalPairProductGram_eq_M10TensorGram pairFamily]

/-- The finite product form is positive semidefinite, with no strict
positivity assumption. -/
theorem originalPairFiniteProductForm_self_nonnegative
    (coefficients : Fin n →₀ ℂ) :
    0 ≤ (originalPairFiniteProductForm pairFamily coefficients coefficients).re := by
  rw [originalPairFiniteProductForm_eq_M10_inner]
  exact inner_self_nonneg _

/-- The exact zero-norm submodule is the kernel of the finite M10
pure-tensor sum map. -/
def originalPairFiniteTensorNullSubmodule :
    Submodule ℂ (Fin n →₀ ℂ) :=
  LinearMap.ker (originalPairFiniteTensorLinearMap pairFamily)

/-- The product positive form vanishes exactly on the finite M10 map
kernel. Thus the source finite-sum form descends to its actual
representation-level zero-norm quotient. -/
theorem originalPairFiniteProductForm_zero_iff_memNull
    (coefficients : Fin n →₀ ℂ) :
    originalPairFiniteProductForm pairFamily coefficients coefficients = 0 ↔
      coefficients ∈ originalPairFiniteTensorNullSubmodule pairFamily := by
  rw [originalPairFiniteProductForm_eq_M10_inner]
  simp [originalPairFiniteTensorNullSubmodule,
    originalPairFiniteTensorLinearMap, inner_self_eq_zero]

/-- The zero-norm quotient is linearly equivalent to the actual finite
pure-tensor range in the original M10 product Hilbert space. -/
def originalPairFiniteTensorQuotientEquivRange :
    ((Fin n →₀ ℂ) ⧸ originalPairFiniteTensorNullSubmodule pairFamily) ≃ₗ[ℂ]
      LinearMap.range (originalPairFiniteTensorLinearMap pairFamily) :=
  LinearMap.quotKerEquivRange (originalPairFiniteTensorLinearMap pairFamily)

/-- Completion of the finite algebraic tensor quotient inside the M10
product Hilbert space. This is the closed span of this finite family's
pure-tensor generators; a finite family alone is not silently promoted to
a dense set in the full product-GNS Hilbert space. -/
def originalPairFiniteTensorCompletion : Submodule ℂ TensorHilbert :=
  (LinearMap.range (originalPairFiniteTensorLinearMap pairFamily)).topologicalClosure

/-- The finite quotient map preserves the product sesquilinear form,
expressed through its concrete representative in the finite tensor range. -/
theorem originalPairFiniteProductForm_eq_inner_of_quotient_representatives
    (left right : Fin n →₀ ℂ) :
    originalPairFiniteProductForm pairFamily left right =
      inner
        (originalPairFiniteTensorLinearMap pairFamily left)
        (originalPairFiniteTensorLinearMap pairFamily right) :=
  originalPairFiniteProductForm_eq_M10_inner pairFamily left right


/-
## Full component algebraic tensor and product-GNS completion

The algebraic tensor index is the Cartesian product of the two original
M9 component Hilbert carriers. The finite-support coefficient space is
therefore the finite algebraic tensor span appearing in (24.32), rather
than the span of one fixed finite family of boundary occurrences.
-/

/-- The M10 pure tensor of arbitrary vectors in the two original component
M9 Hilbert carriers. -/
def originalM9M10ComponentPureTensor
    (pair : LeftHilbert × RightHilbert) : TensorHilbert :=
  m10Product.pureTensor pair.1 pair.2

/-- The algebraic finite-tensor map on all component Hilbert-vector pairs. -/
noncomputable def originalM9M10ComponentFiniteTensorLinearMap :
    (LeftHilbert × RightHilbert →₀ ℂ) →ₗ[ℂ] TensorHilbert :=
  Finsupp.linearCombination ℂ originalM9M10ComponentPureTensor

/-- The product cut form on finite component tensors, with the M9 left and
right cut pairings retained separately. -/
def originalM9M10ComponentFiniteProductForm
    (left right : LeftHilbert × RightHilbert →₀ ℂ) : ℂ :=
  left.sum (fun i a =>
    right.sum (fun j b =>
      star a *
        (b *
          (cutInnerProductL i.1 j.1 * cutInnerProductR i.2 j.2))))

/-- Full finite-sum inner-product identity (24.33) on the original
component Hilbert carriers. -/
theorem originalM9M10ComponentFiniteProductForm_eq_M10_inner
    (left right : LeftHilbert × RightHilbert →₀ ℂ) :
    originalM9M10ComponentFiniteProductForm left right =
      inner
        (originalM9M10ComponentFiniteTensorLinearMap left)
        (originalM9M10ComponentFiniteTensorLinearMap right) := by
  classical
  simp only [originalM9M10ComponentFiniteProductForm,
    originalM9M10ComponentFiniteTensorLinearMap,
    Finsupp.linearCombination_apply,
    originalM9M10ComponentPureTensor]
  rw [Finsupp.sum_inner, Finsupp.inner_sum]
  simp_rw [inner_smul_left, inner_smul_right,
    ← tensorInnerProductIsHilbertInner,
    ← tensorInnerProductIsOriginal.pureTensorInnerProduct]

/-- The product finite-sum form is positive semidefinite. -/
theorem originalM9M10ComponentFiniteProductForm_self_nonnegative
    (coefficients : LeftHilbert × RightHilbert →₀ ℂ) :
    0 ≤
      (originalM9M10ComponentFiniteProductForm coefficients coefficients).re := by
  rw [originalM9M10ComponentFiniteProductForm_eq_M10_inner]
  exact inner_self_nonneg _

/-- The product zero-norm submodule is exactly the kernel of the
finite-tensor map. -/
def originalM9M10ComponentFiniteTensorNullSubmodule :
    Submodule ℂ (LeftHilbert × RightHilbert →₀ ℂ) :=
  LinearMap.ker originalM9M10ComponentFiniteTensorLinearMap

theorem originalM9M10ComponentFiniteProductForm_zero_iff_memNull
    (coefficients : LeftHilbert × RightHilbert →₀ ℂ) :
    originalM9M10ComponentFiniteProductForm coefficients coefficients = 0 ↔
      coefficients ∈ originalM9M10ComponentFiniteTensorNullSubmodule := by
  rw [originalM9M10ComponentFiniteProductForm_eq_M10_inner]
  simp [originalM9M10ComponentFiniteTensorNullSubmodule,
    originalM9M10ComponentFiniteTensorLinearMap, inner_self_eq_zero]

/-- The original product zero-norm quotient is linearly represented by the
finite algebraic tensor range in the M10 product-GNS Hilbert. -/
def originalM9M10ComponentFiniteTensorQuotientEquivRange :
    ((LeftHilbert × RightHilbert →₀ ℂ) ⧸
      originalM9M10ComponentFiniteTensorNullSubmodule) ≃ₗ[ℂ]
        LinearMap.range originalM9M10ComponentFiniteTensorLinearMap :=
  LinearMap.quotKerEquivRange originalM9M10ComponentFiniteTensorLinearMap

/-- The full algebraic pure-tensor span is dense in the original M10
product-GNS Hilbert, by the concrete completion theorem carried by the
original M10 GNS product itself. -/
theorem originalM9M10ComponentFiniteTensorMap_dense :
    DenseRange originalM9M10ComponentFiniteTensorLinearMap := by
  simpa [originalM9M10ComponentFiniteTensorLinearMap,
    originalM9M10ComponentPureTensor] using
      m10Product.pureTensorSpanDense

/-- The closed span of the product zero-norm quotient is the entire
original product-GNS Hilbert space. -/
def originalM9M10ProductGNSCompletion : Submodule ℂ TensorHilbert :=
  (LinearMap.range originalM9M10ComponentFiniteTensorLinearMap).topologicalClosure

theorem originalM9M10ProductGNSCompletion_eq_top :
    originalM9M10ProductGNSCompletion = ⊤ := by
  apply Submodule.dense_iff_topologicalClosure_eq_top.mp
  simpa [originalM9M10ProductGNSCompletion,
    LinearMap.range] using originalM9M10ComponentFiniteTensorMap_dense


/-
## Full component algebraic tensor and product-GNS completion

The algebraic tensor index is the Cartesian product of the two original
M9 component Hilbert carriers. The finite-support coefficient space is
therefore the finite algebraic tensor span in (24.32), rather than the
span of one fixed finite family of boundary occurrences.
-/

/-- The M10 pure tensor of arbitrary vectors in the two original component
M9 Hilbert carriers. -/
def originalM9M10ComponentPureTensor
    (pair : LeftHilbert × RightHilbert) : TensorHilbert :=
  m10Product.pureTensor pair.1 pair.2

/-- The algebraic finite-tensor map on all component Hilbert-vector pairs. -/
noncomputable def originalM9M10ComponentFiniteTensorLinearMap :
    (LeftHilbert × RightHilbert →₀ ℂ) →ₗ[ℂ] TensorHilbert :=
  Finsupp.linearCombination ℂ originalM9M10ComponentPureTensor

/-- The product cut form on finite component tensors, with the M9 left and
right cut pairings retained separately. -/
def originalM9M10ComponentFiniteProductForm
    (left right : LeftHilbert × RightHilbert →₀ ℂ) : ℂ :=
  left.sum (fun i a =>
    right.sum (fun j b =>
      star a *
        (b *
          (cutInnerProductL i.1 j.1 * cutInnerProductR i.2 j.2))))

/-- Full finite-sum inner-product identity (24.33) on the original
component Hilbert carriers. -/
theorem originalM9M10ComponentFiniteProductForm_eq_M10_inner
    (left right : LeftHilbert × RightHilbert →₀ ℂ) :
    originalM9M10ComponentFiniteProductForm left right =
      inner
        (originalM9M10ComponentFiniteTensorLinearMap left)
        (originalM9M10ComponentFiniteTensorLinearMap right) := by
  classical
  simp only [originalM9M10ComponentFiniteProductForm,
    originalM9M10ComponentFiniteTensorLinearMap,
    Finsupp.linearCombination_apply,
    originalM9M10ComponentPureTensor]
  rw [Finsupp.sum_inner, Finsupp.inner_sum]
  simp_rw [inner_smul_left, inner_smul_right,
    ← tensorInnerProductIsHilbertInner,
    ← tensorInnerProductIsOriginal.pureTensorInnerProduct]

/-- The product finite-sum form is positive semidefinite. -/
theorem originalM9M10ComponentFiniteProductForm_self_nonnegative
    (coefficients : LeftHilbert × RightHilbert →₀ ℂ) :
    0 ≤
      (originalM9M10ComponentFiniteProductForm coefficients coefficients).re := by
  rw [originalM9M10ComponentFiniteProductForm_eq_M10_inner]
  exact inner_self_nonneg _

/-- The product zero-norm submodule is exactly the kernel of the
finite-tensor map. -/
def originalM9M10ComponentFiniteTensorNullSubmodule :
    Submodule ℂ (LeftHilbert × RightHilbert →₀ ℂ) :=
  LinearMap.ker originalM9M10ComponentFiniteTensorLinearMap

theorem originalM9M10ComponentFiniteProductForm_zero_iff_memNull
    (coefficients : LeftHilbert × RightHilbert →₀ ℂ) :
    originalM9M10ComponentFiniteProductForm coefficients coefficients = 0 ↔
      coefficients ∈ originalM9M10ComponentFiniteTensorNullSubmodule := by
  rw [originalM9M10ComponentFiniteProductForm_eq_M10_inner]
  simp [originalM9M10ComponentFiniteTensorNullSubmodule,
    originalM9M10ComponentFiniteTensorLinearMap, inner_self_eq_zero]

/-- The original product zero-norm quotient is linearly represented by the
finite algebraic tensor range in the M10 product-GNS Hilbert. -/
def originalM9M10ComponentFiniteTensorQuotientEquivRange :
    ((LeftHilbert × RightHilbert →₀ ℂ) ⧸
      originalM9M10ComponentFiniteTensorNullSubmodule) ≃ₗ[ℂ]
        LinearMap.range originalM9M10ComponentFiniteTensorLinearMap :=
  LinearMap.quotKerEquivRange originalM9M10ComponentFiniteTensorLinearMap

/-- The finite algebraic pure-tensor map has dense range in the full
product-GNS Hilbert, by the typed completion result in the original M10
GNS product object. -/
theorem originalM9M10ComponentFiniteTensorMap_dense :
    DenseRange originalM9M10ComponentFiniteTensorLinearMap := by
  simpa [originalM9M10ComponentFiniteTensorLinearMap,
    originalM9M10ComponentPureTensor] using
      m10Product.pureTensorSpanDense

/-- Completion of the product zero-norm quotient, represented by the
closed span in the original M10 product-GNS Hilbert. -/
def originalM9M10ProductGNSCompletion : Submodule ℂ TensorHilbert :=
  (LinearMap.range originalM9M10ComponentFiniteTensorLinearMap).topologicalClosure

/-- The closed span of finite algebraic tensors is the whole original M10
product-GNS Hilbert. This is the completion step of (24.32)–(24.33). -/
theorem originalM9M10ProductGNSCompletion_eq_top :
    originalM9M10ProductGNSCompletion = ⊤ := by
  apply Submodule.dense_iff_topologicalClosure_eq_top.mp
  simpa [originalM9M10ProductGNSCompletion,
    LinearMap.range] using originalM9M10ComponentFiniteTensorMap_dense


end OriginalM10PairFamily

end UGSLean.M9M10RGPBridge
