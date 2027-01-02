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

/-- Original M8/M9 same-cut line-section intertwining, with its
actual Hilbert readout made explicit. This is the vector-level form of
paper (24.15): after reading the M8 line section in the original cut
Hilbert carrier, it is the existing M9 cut-evaluation vector. The receipt
records the accompanying source/naturality compatibility; it does not stand
in for the vector equality. -/
structure UGSM9M8LineSectionIntertwining
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Cut Preparation FinitePairingCutCore M8LineSection HilbertVector Receipt : Type*)
    (JSCut : Preparation → FinitePairingCutCore)
    (PsiCut : FinitePairingCutCore → HilbertVector) where
  M8LineSection : Preparation → M8LineSection
  lineSectionToHilbert : M8LineSection → HilbertVector
  existingCutRepresentation : FinitePairingCutCore → HilbertVector
  existingCutRepresentationIsPsiCut :
    ∀ core, existingCutRepresentation core = PsiCut core
  sameCutVectorIntertwining :
    ∀ preparation,
      lineSectionToHilbert (M8LineSection preparation) =
        existingCutRepresentation (JSCut preparation)
  sameCutVectorIntertwiningReceipt : Receipt

/-- The concrete Hilbert-vector equality of the original M8/M9
intertwining, after identifying the existing cut representation with
the M9 map PsiCut. -/
theorem UGSM9M8LineSectionIntertwining.sameCutHilbertVector
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {Cut Preparation FinitePairingCutCore M8LineSection HilbertVector Receipt : Type*}
    {JSCut : Preparation → FinitePairingCutCore}
    {PsiCut : FinitePairingCutCore → HilbertVector}
    (intertwining : UGSM9M8LineSectionIntertwining SourceToken source
      Cut Preparation FinitePairingCutCore M8LineSection HilbertVector Receipt
      JSCut PsiCut)
    (preparation : Preparation) :
    intertwining.lineSectionToHilbert
      (intertwining.M8LineSection preparation) =
        PsiCut (JSCut preparation) := by
  rw [intertwining.sameCutVectorIntertwining,
    intertwining.existingCutRepresentationIsPsiCut]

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
      FinitePairingCutCore M8LineSection HilbertVector Receipt generator.JSCut
      PsiCut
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

/-- The finite Gram quadratic form of vectors in a complex Hilbert
space is exactly the squared Hilbert norm of their finite linear
combination, written as its self-inner-product. This is the analytic
identity used by the original M9-P proof. -/
theorem ugsM9HilbertFiniteGramQuadraticForm_eq_inner
    {HilbertVector : Type*}
    [NormedAddCommGroup HilbertVector]
    [InnerProductSpace ℂ HilbertVector]
    {n : ℕ}
    (vectors : Fin n → HilbertVector)
    (coefficients : Fin n → ℂ) :
    ugsM9FiniteGramQuadraticForm
        (fun i j => inner ℂ (vectors i) (vectors j)) coefficients =
      inner ℂ
        (∑ i : Fin n, coefficients i • vectors i)
        (∑ j : Fin n, coefficients j • vectors j) := by
  unfold ugsM9FiniteGramQuadraticForm
  calc
    (∑ i : Fin n, ∑ j : Fin n,
        star (coefficients i) *
          inner ℂ (vectors i) (vectors j) * coefficients j) =
      ∑ i : Fin n, ∑ j : Fin n,
        inner ℂ (coefficients i • vectors i)
          (coefficients j • vectors j) := by
        apply Finset.sum_congr rfl
        intro i hi
        apply Finset.sum_congr rfl
        intro j hj
        rw [inner_smul_left, inner_smul_right]
        ring
    _ = inner ℂ
          (∑ i : Fin n, coefficients i • vectors i)
          (∑ j : Fin n, coefficients j • vectors j) := by
        simp only [sum_inner, inner_sum]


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


/-- Derive the universal original M9 R/G/P statement from the
source-native cut-pairing representation.

The only Hilbert-space identification made explicit here is that the
existing cut-core pairing is the Hilbert inner product on the already named
cut-core carrier.  With that identity, finite Gram positivity is proved
directly as the norm-square of the finite linear combination of the
existing cut vectors.  No Gram witness or concrete preparation family is
assumed. -/
def ugsM9OriginalRGPStatementOfCutPairingRepresentation
    (SourceToken : Type*)
    (source : UGSLean.Source.SourceIdentity SourceToken)
    (Cut Preparation CutAlgebra FinitePairingCutCore HilbertVector
      FiniteAdmittedFamily CoefficientVector Receipt : Type*)
    [NormedAddCommGroup HilbertVector]
    [InnerProductSpace ℂ HilbertVector]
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
    (cutInnerProductIsExistingHilbertInner :
      ∀ x y, cutInnerProduct x y = inner ℂ x y)
    (realityGram : UGSM9OriginalRealityReflectionGram
      SourceToken source Cut Preparation CutAlgebra ℂ FiniteAdmittedFamily
      CoefficientVector Receipt domain zetaL star)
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
      let vectors : Fin n → HilbertVector :=
        fun i => PsiCut (JSCut (family i))
      let gram : Fin n → Fin n → ℂ :=
        fun i j => inner ℂ (vectors i) (vectors j)
      refine ⟨gram, ?_, ?_, ?_⟩
      · intro i j
        calc
          gram i j = inner ℂ (vectors i) (vectors j) := rfl
          _ = cutInnerProduct (vectors i) (vectors j) :=
            (cutInnerProductIsExistingHilbertInner (vectors i) (vectors j)).symm
          _ = representation.originalTauLPairing
              (JSCut (family i)) (JSCut (family j)) :=
            (representation.existingCutCoreTraceIsometry
              (JSCut (family i)) (JSCut (family j))).symm
      · intro i j
        exact (inner_conj_symm (vectors i) (vectors j)).symm
      · intro coefficients
        let vector : HilbertVector :=
          ∑ i : Fin n, coefficients i • vectors i
        have hQuadratic :
            ugsM9FiniteGramQuadraticForm gram coefficients =
              inner ℂ vector vector := by
          simpa [gram, vector] using
            ugsM9HilbertFiniteGramQuadraticForm_eq_inner
              vectors coefficients
        constructor
        · have hImaginary : (inner ℂ vector vector).im = 0 :=
            inner_self_im vector
          simpa [hQuadratic] using hImaginary
        · have hNonnegative : 0 ≤ (inner ℂ vector vector).re :=
            inner_self_nonneg
          simpa [hQuadratic] using hNonnegative
    nonzeroNullPreparationsArePermitted := nonzeroNullPreparationsArePermitted
    noStrictPositiveDefinitenessRequirement := noStrictPositiveDefinitenessRequirement
    nullQuotientIsOnlyAtHilbertRepresentationLevel :=
      nullQuotientIsOnlyAtHilbertRepresentationLevel }


/-!
## Finite-family Gram form and its algebraic kernel quotient

This construction starts from the original R/G/P finite-Gram witness. It
keeps the family fixed and admitted, and uses the exact Gram entries supplied
by the original cut-pairing statement. The algebraic kernel quotient below
is not identified with a zero-norm quotient unless the reverse
positive-semidefinite null implication is separately established.
-/

/-- The exact finite Gram matrix selected by the original M9 R/G/P
statement for one admitted preparation family. -/
noncomputable def ugsM9OriginalFiniteGram
    {SourceToken : Type*} {source : SourceIdentity SourceToken}
    {Cut Preparation CutAlgebra : Type*}
    {domain : UGSM9OriginalPreparationDomain SourceToken source
      Cut Preparation CutAlgebra}
    {zetaL : Preparation → ℂ}
    (rgp : UGSM9OriginalRGPStatement SourceToken source
      Cut Preparation CutAlgebra domain zetaL)
    {n : ℕ} (family : Fin n → Preparation)
    (admittedFamily : ∀ i, domain.admitted (family i)) :
    Fin n → Fin n → ℂ :=
  Classical.choose (rgp.finiteGramFamily n family admittedFamily)

/-- Every selected Gram entry is the original R/G/P cut pairing. -/
theorem ugsM9OriginalFiniteGram_eq_pairing
    {SourceToken : Type*} {source : SourceIdentity SourceToken}
    {Cut Preparation CutAlgebra : Type*}
    {domain : UGSM9OriginalPreparationDomain SourceToken source
      Cut Preparation CutAlgebra}
    {zetaL : Preparation → ℂ}
    (rgp : UGSM9OriginalRGPStatement SourceToken source
      Cut Preparation CutAlgebra domain zetaL)
    {n : ℕ} (family : Fin n → Preparation)
    (admittedFamily : ∀ i, domain.admitted (family i))
    (i j : Fin n) :
    ugsM9OriginalFiniteGram rgp family admittedFamily i j =
      rgp.originalCutPairing (family i) (family j) :=
  (Classical.choose_spec
    (rgp.finiteGramFamily n family admittedFamily)).1 i j

/-- The original R/G/P witness supplies Hermiticity of the selected
finite Gram matrix. -/
theorem ugsM9OriginalFiniteGram_hermitian
    {SourceToken : Type*} {source : SourceIdentity SourceToken}
    {Cut Preparation CutAlgebra : Type*}
    {domain : UGSM9OriginalPreparationDomain SourceToken source
      Cut Preparation CutAlgebra}
    {zetaL : Preparation → ℂ}
    (rgp : UGSM9OriginalRGPStatement SourceToken source
      Cut Preparation CutAlgebra domain zetaL)
    {n : ℕ} (family : Fin n → Preparation)
    (admittedFamily : ∀ i, domain.admitted (family i))
    (i j : Fin n) :
    ugsM9OriginalFiniteGram rgp family admittedFamily i j =
      star (ugsM9OriginalFiniteGram rgp family admittedFamily j i) :=
  (Classical.choose_spec
    (rgp.finiteGramFamily n family admittedFamily)).2.1 i j

/-- The finite quadratic form of the selected original Gram matrix is
real and nonnegative, exactly as required by M9-P. -/
theorem ugsM9OriginalFiniteGram_positive
    {SourceToken : Type*} {source : SourceIdentity SourceToken}
    {Cut Preparation CutAlgebra : Type*}
    {domain : UGSM9OriginalPreparationDomain SourceToken source
      Cut Preparation CutAlgebra}
    {zetaL : Preparation → ℂ}
    (rgp : UGSM9OriginalRGPStatement SourceToken source
      Cut Preparation CutAlgebra domain zetaL)
    {n : ℕ} (family : Fin n → Preparation)
    (admittedFamily : ∀ i, domain.admitted (family i))
    (coefficients : Fin n → ℂ) :
    (ugsM9FiniteGramQuadraticForm
      (ugsM9OriginalFiniteGram rgp family admittedFamily)
      coefficients).im = 0 ∧
    0 ≤ (ugsM9FiniteGramQuadraticForm
      (ugsM9OriginalFiniteGram rgp family admittedFamily)
      coefficients).re :=
  (Classical.choose_spec
    (rgp.finiteGramFamily n family admittedFamily)).2.2 coefficients

/-- The Gram action on the finite coefficient space. -/
def ugsM9FiniteGramAction {n : ℕ}
    (gram : Fin n → Fin n → ℂ) (coefficients : Fin n → ℂ) :
    Fin n → ℂ :=
  fun i => ∑ j : Fin n, gram i j * coefficients j

/-- The exact algebraic null submodule of the finite Gram action. -/
def ugsM9FiniteGramKernel {n : ℕ}
    (gram : Fin n → Fin n → ℂ) :
    Submodule ℂ (Fin n → ℂ) where
  carrier := {coefficients | ∀ i,
    ugsM9FiniteGramAction gram coefficients i = 0}
  zero_mem' := by
    intro i
    simp [ugsM9FiniteGramAction]
  add_mem' := by
    intro x y hx hy i
    simp [ugsM9FiniteGramAction, Finset.sum_add_distrib, hx i, hy i]
  smul_mem' := by
    intro c x hx i
    calc
      (∑ j : Fin n, gram i j * (c * x j)) =
          ∑ j : Fin n, c * (gram i j * x j) := by
        apply Finset.sum_congr rfl
        intro j hj
        ring
      _ = c * (∑ j : Fin n, gram i j * x j) := by
        rw [Finset.mul_sum]
      _ = 0 := by
        simp [ugsM9FiniteGramAction, hx i]

/-- The algebraic quotient by the finite Gram-action kernel. The M9
positive witness proves this kernel is contained in the zero set of the
quadratic form; the converse is not silently assumed here. -/
abbrev UGSM9FiniteGramAlgebraicQuotient {n : ℕ}
    (gram : Fin n → Fin n → ℂ) :=
  (Fin n → ℂ) ⧸ ugsM9FiniteGramKernel gram

/-- Every vector in the Gram-action kernel has zero original Gram
quadratic form. -/
theorem ugsM9FiniteGramKernel_quadratic_eq_zero {n : ℕ}
    (gram : Fin n → Fin n → ℂ) (coefficients : Fin n → ℂ)
    (hNull : coefficients ∈ ugsM9FiniteGramKernel gram) :
    ugsM9FiniteGramQuadraticForm gram coefficients = 0 := by
  unfold ugsM9FiniteGramQuadraticForm
  calc
    (∑ i : Fin n, ∑ j : Fin n,
        star (coefficients i) * gram i j * coefficients j)
      =
        ∑ i : Fin n,
          star (coefficients i) *
            (∑ j : Fin n, gram i j * coefficients j) := by
          apply Finset.sum_congr rfl
          intro i hi
          rw [Finset.mul_sum]
          apply Finset.sum_congr rfl
          intro j hj
          ring
    _ = 0 := by
      simp [ugsM9FiniteGramAction, hNull]

end UGSLean.M9
