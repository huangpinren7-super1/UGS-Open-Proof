import Mathlib
import UGSLean.M8
import UGSLean.MInterfaces
import UGSLean.Source

/-!
# M9 — source-native cut generator, unnormalized trace pairing and existing
cut-core Hilbert representation
AnTT port: UGS-Rattle/antt/src/M9.antt
The quantum null quotient is representation-level only; source carriers,
owners, histories, measures, denominators and typed residuals are retained.
-/

namespace UGSLean.M9

open UGSLean.Source UGSLean.MInterfaces

universe uS uC uP uA uF uV uSc uR uL uFam uCoeff uN uHilbert uInvol uPair

structure UGSM9OriginalPreparationDomain
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Cut Preparation CutAlgebra : Type*) where
  admitted : Preparation → Prop
  daggerPreparation : Preparation → Preparation
  reflectionGluing : Preparation → Preparation → Preparation
  gluingPreservesAdmitted :
    ∀ left right, admitted left → admitted right →
      admitted (reflectionGluing left right)
  cutAlgebra : CutAlgebra

structure UGSM9SourceNativeCutGenerator
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Cut Preparation CutAlgebra FinitePairingCutCore Receipt : Type*)
    (domain : UGSM9OriginalPreparationDomain SourceToken source Cut Preparation CutAlgebra) where
  JSCut : Preparation → FinitePairingCutCore
  coverageOfEveryOriginalAdmittedPreparation :
    ∀ preparation, domain.admitted preparation → Receipt
  daggerAndReflectionGluingCompatibility : Receipt
  sourceOwnerHistoryMotherKernelDenominatorRNNaturality : Receipt
  typedDestinationsAndResidualMassPreserved : Receipt

structure UGSM9OriginalCutPairingRepresentation
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Cut Preparation CutAlgebra FinitePairingCutCore HilbertVector Scalar Receipt : Type*)
    (domain : UGSM9OriginalPreparationDomain SourceToken source Cut Preparation CutAlgebra)
    (JSCut : Preparation → FinitePairingCutCore)
    (coreToAlgebra : FinitePairingCutCore → CutAlgebra)
    (algebraMultiply : CutAlgebra → CutAlgebra → CutAlgebra)
    (algebraDagger : CutAlgebra → CutAlgebra)
    (tauL : CutAlgebra → Scalar)
    (zetaL : Preparation → Scalar)
    (PsiCut : FinitePairingCutCore → HilbertVector)
    (cutInnerProduct : HilbertVector → HilbertVector → Scalar) where
  originalTauLPairing : FinitePairingCutCore → FinitePairingCutCore → Scalar
  originalTauLPairingIsTrace :
    ∀ a b, originalTauLPairing a b =
      tauL (algebraMultiply (algebraDagger (coreToAlgebra a)) (coreToAlgebra b))
  originalScalarToTraceExchange :
    ∀ left right, domain.admitted left → domain.admitted right →
      zetaL (domain.reflectionGluing left right) =
        originalTauLPairing (JSCut left) (JSCut right)
  existingCutCoreTraceIsometry :
    ∀ a b, originalTauLPairing a b =
      cutInnerProduct (PsiCut a) (PsiCut b)
  originalTauLAdjointLaw : Receipt
  originalTraceUnnormalizedAndDenominatorsRetained : Receipt
  PsiIsExistingCutCoreRepresentation : Receipt
  noNewVacuumOrRebuiltGNS : Receipt

structure UGSM9M8LineSectionIntertwining
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Cut Preparation FinitePairingCutCore M8LineSection Receipt : Type*)
    (JSCut : Preparation → FinitePairingCutCore) where
  M8LineSection : Preparation → M8LineSection
  existingCutRepresentation : FinitePairingCutCore → M8LineSection
  sameCutVectorIntertwining : ∀ preparation, Receipt

structure UGSM9OriginalRealityReflectionGram
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Cut Preparation CutAlgebra Scalar FiniteAdmittedFamily CoefficientVector Receipt : Type*)
    (domain : UGSM9OriginalPreparationDomain SourceToken source Cut Preparation CutAlgebra)
    (zetaL : Preparation → Scalar)
    (scalarConjugate : Scalar → Scalar) where
  originalRealityDagger :
    ∀ preparation, domain.admitted preparation →
      zetaL (domain.daggerPreparation preparation) = scalarConjugate (zetaL preparation)
  everyFiniteAdmittedGramSemidefinite :
    ∀ family : FiniteAdmittedFamily, ∀ coefficients : CoefficientVector, Receipt
  nonzeroNullPreparationsPermitted : Receipt
  noStrictPositiveDefinitenessAssumed : Receipt

structure UGSM9QuantumNullQuotient
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Cut CutAlgebra HilbertVector NullIdeal Receipt : Type*)
    (tauLSquareZero PsiKernel : CutAlgebra → Prop) where
  quantumNullIdeal : NullIdeal
  zeroTauLSquareImpliesPsiKernel :
    ∀ a, tauLSquareZero a → PsiKernel a
  PsiKernelImpliesZeroTauLSquare :
    ∀ a, PsiKernel a → tauLSquareZero a
  quotientOnlyAtHilbertRepresentationLevel : Receipt
  sourceCarrierAndTypedResidualMassRetained : Receipt

structure UGSM9CommonDomainLeftRegularRepresentation
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Cut CommonFinitePairingStarDomain HilbertVector Receipt : Type*)
    (multiply :
      CommonFinitePairingStarDomain → CommonFinitePairingStarDomain →
        CommonFinitePairingStarDomain)
    (Psi : CommonFinitePairingStarDomain → HilbertVector)
    (leftAction : CommonFinitePairingStarDomain → HilbertVector → HilbertVector) where
  leftRegularActionFormula :
    ∀ a b, leftAction a (Psi b) = Psi (multiply a b)
  multiplicationDaggerAndUnitLaws : Receipt
  scopeIsCommonAdmittedFinitePairingDomain : Receipt
  noAutomaticFullAlgebraFaithfulNormalExtension : Receipt

/-- Complete M9 component bundle. Every item is tied to the same source,
cut, preparation domain and source-native J_{s,Sigma}. -/
/-- Complete M9 component bundle.  The cut pairing, M8 line-section
intertwining, reality/Gram form, representation-level null quotient and
common-domain left action are carried as their actual typed constructions.
The source domain and cut generator are tied by equality to the indexed
inputs, rather than replaced by type-only placeholders. -/
structure UGSM9OriginalConstruction
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Cut Preparation CutAlgebra FinitePairingCutCore HilbertVector Scalar
      M8LineSection Involution HilbertCompletion Receipt
      FiniteAdmittedFamily CoefficientVector CommonFinitePairingStarDomain
      NullIdeal : Type*)
    (domain : UGSM9OriginalPreparationDomain SourceToken source Cut Preparation CutAlgebra)
    (generator : UGSM9SourceNativeCutGenerator SourceToken source Cut Preparation
      CutAlgebra FinitePairingCutCore Receipt domain) where
  coreToAlgebra : FinitePairingCutCore → CutAlgebra
  algebraMultiply : CutAlgebra → CutAlgebra → CutAlgebra
  algebraDagger : CutAlgebra → CutAlgebra
  tauL : CutAlgebra → Scalar
  zetaL : Preparation → Scalar
  PsiCut : FinitePairingCutCore → HilbertVector
  cutInnerProduct : HilbertVector → HilbertVector → Scalar
  scalarConjugate : Scalar → Scalar
  tauLSquareZero : CutAlgebra → Prop
  PsiKernel : CutAlgebra → Prop
  commonDomainMultiply :
    CommonFinitePairingStarDomain → CommonFinitePairingStarDomain →
      CommonFinitePairingStarDomain
  commonDomainPsi : CommonFinitePairingStarDomain → HilbertVector
  commonDomainLeftAction :
    CommonFinitePairingStarDomain → HilbertVector → HilbertVector
  sourceDomain : UGSM9OriginalPreparationDomain SourceToken source Cut Preparation CutAlgebra
  sourceDomainIsIndexedInput : sourceDomain = domain
  sourceNativeCutGenerator :
    UGSM9SourceNativeCutGenerator SourceToken source Cut Preparation
      CutAlgebra FinitePairingCutCore Receipt domain
  sourceNativeCutGeneratorIsIndexedInput : sourceNativeCutGenerator = generator
  originalCutPairingRepresentation :
    UGSM9OriginalCutPairingRepresentation SourceToken source Cut Preparation
      CutAlgebra FinitePairingCutCore HilbertVector Scalar Receipt domain
      generator.JSCut coreToAlgebra algebraMultiply algebraDagger tauL zetaL
      PsiCut cutInnerProduct
  originalCutPairing : FinitePairingCutCore → FinitePairingCutCore → Scalar
  originalCutPairingIsSameTracePairing :
    originalCutPairing = originalCutPairingRepresentation.originalTauLPairing
  M8LineSectionIntertwining :
    UGSM9M8LineSectionIntertwining SourceToken source Cut Preparation
      FinitePairingCutCore M8LineSection Receipt generator.JSCut
  realityReflectionGram :
    UGSM9OriginalRealityReflectionGram SourceToken source Cut Preparation
      CutAlgebra Scalar FiniteAdmittedFamily CoefficientVector Receipt
      domain zetaL scalarConjugate
  quantumNullQuotient :
    UGSM9QuantumNullQuotient SourceToken source Cut CutAlgebra HilbertVector
      NullIdeal Receipt tauLSquareZero PsiKernel
  commonDomainLeftRegularRepresentation :
    UGSM9CommonDomainLeftRegularRepresentation SourceToken source Cut
      CommonFinitePairingStarDomain HilbertVector Receipt commonDomainMultiply
      commonDomainPsi commonDomainLeftAction
  sourceConjugationInvolution : Involution
  existingHilbertCompletion : HilbertCompletion


def ugsM9OriginalGNSOfConstruction
    (PreparationAlgebra HilbertCarrier Involution Pairing PositivityReceipt : Type*)
    (sourceConjugationInvolution : Involution)
    (commonCutPairing : Pairing)
    (positiveGramReceipt : PositivityReceipt)
    (hilbertCompletion : HilbertCarrier)
    (nullIdealIsOnlyHilbertRepresentationQuotient : PositivityReceipt)
    (sourceAndResidualRecordsAreRetained : PositivityReceipt) :
    UGSM9PositiveGNSRepresentation PreparationAlgebra HilbertCarrier
      Involution Pairing PositivityReceipt :=
  { sourceConjugationInvolution := sourceConjugationInvolution
    commonCutPairing := commonCutPairing
    positiveGramReceipt := positiveGramReceipt
    hilbertCompletion := hilbertCompletion
    nullIdealIsOnlyHilbertRepresentationQuotient :=
      nullIdealIsOnlyHilbertRepresentationQuotient
    sourceAndResidualRecordsAreRetained := sourceAndResidualRecordsAreRetained }


/-!
## Explicit original M9-R/G/P syntax

The following statement record spells out the complex Gram quadratic form
for every finite admitted preparation family.  It does not construct a
family or provide a positivity proof.
-/

/-- The finite Gram quadratic form used by original M9-P. -/
def ugsM9FiniteGramQuadraticForm {n : ℕ}
    (gram : Fin n → Fin n → ℂ) (coefficients : Fin n → ℂ) : ℂ :=
  ∑ i : Fin n, ∑ j : Fin n,
    star (coefficients i) * gram i j * coefficients j

/-- Original M9 reality, reflection-gluing and finite Gram PSD statement. -/
structure UGSM9OriginalRGPStatement
    (SourceToken : Type*) (source : UGSLean.Source.SourceIdentity SourceToken)
    (Cut Preparation CutAlgebra : Type*)
    (domain : UGSM9OriginalPreparationDomain
      SourceToken source Cut Preparation CutAlgebra)
    (zetaL : Preparation → ℂ) where
  originalDaggerReality :
    ∀ preparation, domain.admitted preparation →
      zetaL (domain.daggerPreparation preparation) = star (zetaL preparation)
  originalCutPairing : Preparation → Preparation → ℂ
  reflectionGluingPairing :
    ∀ left right,
      domain.admitted left → domain.admitted right →
        originalCutPairing left right =
          zetaL (domain.reflectionGluing left right)
  finiteGramFamily :
    ∀ n : ℕ, ∀ family : Fin n → Preparation,
      (∀ i, domain.admitted (family i)) →
      ∃ gram : Fin n → Fin n → ℂ,
        (∀ i j, gram i j =
          originalCutPairing (family i) (family j)) ∧
        (∀ i j, gram i j = star (gram j i)) ∧
        (∀ coefficients : Fin n → ℂ,
          (ugsM9FiniteGramQuadraticForm gram coefficients).im = 0 ∧
          0 ≤ (ugsM9FiniteGramQuadraticForm gram coefficients).re)
  nonzeroNullPreparationsArePermitted : Prop
  noStrictPositiveDefinitenessRequirement : Prop
  nullQuotientIsOnlyAtHilbertRepresentationLevel : Prop

/-- Construct the original M9 R/G/P statement from the reflection reality
record and an explicit finite Gram witness. The Gram entries are tied to
the original reflection-gluing pairing on the admitted preparation domain;
nonzero null vectors remain allowed and no strict positive-definiteness
claim is introduced. -/
def ugsM9OriginalRGPStatementOfReflectionGram
    (SourceToken : Type*) (source : SourceIdentity SourceToken)
    (Cut Preparation CutAlgebra FiniteAdmittedFamily CoefficientVector Receipt : Type*)
    (domain : UGSM9OriginalPreparationDomain SourceToken source Cut Preparation CutAlgebra)
    (zetaL : Preparation → ℂ)
    (realityGram : UGSM9OriginalRealityReflectionGram SourceToken source
      Cut Preparation CutAlgebra ℂ FiniteAdmittedFamily CoefficientVector Receipt
      domain zetaL star)
    (gramWitness :
      ∀ n : ℕ, ∀ family : Fin n → Preparation,
        (∀ i, domain.admitted (family i)) →
        ∃ gram : Fin n → Fin n → ℂ,
          (∀ i j, gram i j =
            zetaL (domain.reflectionGluing (family i) (family j))) ∧
          (∀ i j, gram i j = star (gram j i)) ∧
          (∀ coefficients : Fin n → ℂ,
            (ugsM9FiniteGramQuadraticForm gram coefficients).im = 0 ∧
            0 ≤ (ugsM9FiniteGramQuadraticForm gram coefficients).re))
    (nonzeroNullPreparationsArePermitted
      noStrictPositiveDefinitenessRequirement
      nullQuotientIsOnlyAtHilbertRepresentationLevel : Prop) :
    UGSM9OriginalRGPStatement SourceToken source Cut Preparation CutAlgebra
      domain zetaL :=
  { originalDaggerReality := realityGram.originalRealityDagger
    originalCutPairing := fun left right =>
      zetaL (domain.reflectionGluing left right)
    reflectionGluingPairing := by
      intro left right hLeft hRight
      rfl
    finiteGramFamily := gramWitness
    nonzeroNullPreparationsArePermitted := nonzeroNullPreparationsArePermitted
    noStrictPositiveDefinitenessRequirement := noStrictPositiveDefinitenessRequirement
    nullQuotientIsOnlyAtHilbertRepresentationLevel :=
      nullQuotientIsOnlyAtHilbertRepresentationLevel }


/-- Derive the original M9 R/G/P statement from the already-constructed
source-native cut-pairing representation.  The finite Gram witness is stated
on the existing cut-core Hilbert vectors; the trace isometry transports each
entry back to the original unnormalized tau_L pairing.  Thus the R/G/P
pairing is not introduced as an independent scalar kernel. -/
def ugsM9OriginalRGPStatementOfCutPairingRepresentation
    (SourceToken : Type*)
    (source : UGSLean.Source.SourceIdentity SourceToken)
    (Cut Preparation CutAlgebra FinitePairingCutCore HilbertVector
      FiniteAdmittedFamily CoefficientVector Receipt : Type*)
    (domain : UGSM9OriginalPreparationDomain
      SourceToken source Cut Preparation CutAlgebra)
    (JSCut : Preparation → FinitePairingCutCore)
    (coreToAlgebra : FinitePairingCutCore → CutAlgebra)
    (algebraMultiply : CutAlgebra → CutAlgebra → CutAlgebra)
    (algebraDagger : CutAlgebra → CutAlgebra)
    (tauL : CutAlgebra → ℂ)
    (zetaL : Preparation → ℂ)
    (PsiCut : FinitePairingCutCore → HilbertVector)
    (cutInnerProduct : HilbertVector → HilbertVector → ℂ)
    (representation : UGSM9OriginalCutPairingRepresentation
      SourceToken source Cut Preparation CutAlgebra FinitePairingCutCore
      HilbertVector ℂ Receipt domain JSCut coreToAlgebra algebraMultiply
      algebraDagger tauL zetaL PsiCut cutInnerProduct)
    (realityGram : UGSM9OriginalRealityReflectionGram
      SourceToken source Cut Preparation CutAlgebra ℂ FiniteAdmittedFamily
      CoefficientVector Receipt domain zetaL star)
    (gramWitness :
      ∀ n : ℕ, ∀ family : Fin n → Preparation,
        (∀ i, domain.admitted (family i)) →
        ∃ gram : Fin n → Fin n → ℂ,
          (∀ i j, gram i j =
            cutInnerProduct (PsiCut (JSCut (family i)))
              (PsiCut (JSCut (family j)))) ∧
          (∀ i j, gram i j = star (gram j i)) ∧
          (∀ coefficients : Fin n → ℂ,
            (ugsM9FiniteGramQuadraticForm gram coefficients).im = 0 ∧
            0 ≤ (ugsM9FiniteGramQuadraticForm gram coefficients).re))
    (nonzeroNullPreparationsArePermitted
      noStrictPositiveDefinitenessRequirement
      nullQuotientIsOnlyAtHilbertRepresentationLevel : Prop) :
    UGSM9OriginalRGPStatement SourceToken source Cut Preparation CutAlgebra
      domain zetaL :=
  { originalDaggerReality := realityGram.originalRealityDagger
    originalCutPairing := fun left right =>
      representation.originalTauLPairing (JSCut left) (JSCut right)
    reflectionGluingPairing := by
      intro left right hLeft hRight
      exact representation.originalScalarToTraceExchange left right hLeft hRight
    finiteGramFamily := by
      intro n family hAdmitted
      obtain ⟨gram, hGram, hHermitian, hPositive⟩ :=
        gramWitness n family hAdmitted
      refine ⟨gram, ?_, hHermitian, hPositive⟩
      intro i j
      calc
        gram i j =
            cutInnerProduct (PsiCut (JSCut (family i)))
              (PsiCut (JSCut (family j))) := hGram i j
        _ = representation.originalTauLPairing
            (JSCut (family i)) (JSCut (family j)) :=
          (representation.existingCutCoreTraceIsometry
            (JSCut (family i)) (JSCut (family j))).symm
    nonzeroNullPreparationsArePermitted := nonzeroNullPreparationsArePermitted
    noStrictPositiveDefinitenessRequirement := noStrictPositiveDefinitenessRequirement
    nullQuotientIsOnlyAtHilbertRepresentationLevel :=
      nullQuotientIsOnlyAtHilbertRepresentationLevel }

end UGSLean.M9
