import Mathlib
import UGSLean.MInterfaces
import UGSLean.M7

/-!
# M11 — original Stone theorem for continuous physical time
AnTT port: UGS-Rattle/antt/src/M11.antt
The continuous physical-time unitary group and its self-adjoint generator
remain distinct from the discrete D37 generation index.
-/

namespace UGSLean.M11

/-- The exact output of UGS-II/Special Edition Theorem 12.1:
a strongly continuous one-parameter unitary group on the existing
complex Hilbert space. The parameter is real physical time, not the
discrete D37 generation index. -/
structure UGSM11StronglyContinuousOneParameterUnitaryGroup
    (HilbertSpace : Type*)
    [NormedAddCommGroup HilbertSpace]
    [InnerProductSpace ℂ HilbertSpace]
    [CompleteSpace HilbertSpace] where
  U : ℝ → HilbertSpace →L[ℂ] HilbertSpace
  identityLaw : ∀ ψ, U 0 ψ = ψ
  groupLaw : ∀ s t ψ, U (s + t) ψ = U s (U t ψ)
  inverseLawLeft : ∀ t ψ, U (-t) (U t ψ) = ψ
  inverseLawRight : ∀ t ψ, U t (U (-t) ψ) = ψ
  unitaryIsometry : ∀ t ψ, ‖U t ψ‖ = ‖ψ‖
  strongContinuity : ∀ ψ, Continuous (fun t : ℝ => U t ψ)

/-- The exact M11/M6 back-substitution on the cylinder core.
The M6 reduced Hamiltonian is the restriction of the unique Stone
generator, and the admitted cylinder domain is a core for that generator. -/
structure UGSM11StoneGeneratorCoreIdentification
    (HilbertSpace : Type*)
    [NormedAddCommGroup HilbertSpace]
    [InnerProductSpace ℂ HilbertSpace]
    [CompleteSpace HilbertSpace]
    (group : UGSM11StronglyContinuousOneParameterUnitaryGroup HilbertSpace) where
  hbar : ℝ
  hbarNonzero : hbar ≠ 0
  stoneDomain : Submodule ℂ HilbertSpace
  stoneGenerator : stoneDomain →ₗ[ℂ] HilbertSpace
  stoneDerivative : HilbertSpace → ℝ → HilbertSpace
  stoneDerivativeIsDifferenceQuotient :
    ∀ ψ t, stoneDerivative ψ t =
      (((t⁻¹ : ℝ) : ℂ) • (group.U t ψ - ψ))
  stoneDomainIsExactDerivativeDomain :
    ∀ ψ : HilbertSpace,
      ψ ∈ stoneDomain ↔
        ∃ limit : HilbertSpace,
          Filter.Tendsto (stoneDerivative ψ)
            (nhdsWithin 0 {t : ℝ | t ≠ 0}) (nhds limit)
  stoneGeneratorIsTheOriginalStoneDerivative :
    ∀ ψ (h : ψ ∈ stoneDomain),
      ∃ limit : HilbertSpace,
        Filter.Tendsto (stoneDerivative ψ)
          (nhdsWithin 0 {t : ℝ | t ≠ 0}) (nhds limit) ∧
        stoneGenerator ⟨ψ, h⟩ = (Complex.I * (hbar : ℂ)) • limit
  cylinderCore : Submodule ℂ HilbertSpace
  cylinderCoreIncludedInStoneDomain : cylinderCore ≤ stoneDomain
  M6ReducedHamiltonian : cylinderCore →ₗ[ℂ] HilbertSpace
  M6HamiltonianEqualsStoneGeneratorOnCylinderCore :
    ∀ ψ : cylinderCore,
      stoneGenerator ⟨ψ.1, cylinderCoreIncludedInStoneDomain ψ.2⟩ =
        M6ReducedHamiltonian ψ
  cylinderCoreIsGraphCore : Prop
  cylinderCoreGraphCoreReceipt : cylinderCoreIsGraphCore


/-- Exact same-root M11 receiving.  The Stone generator is read from
the original strongly continuous group and its cylinder-core identification,
while the M6 Hamiltonian is read from the very M7 physical-zero object. -/
structure UGSM11SameRootStoneCoreReceiving
    (HilbertSpace : Type*)
    [NormedAddCommGroup HilbertSpace]
    [InnerProductSpace ℂ HilbertSpace]
    [CompleteSpace HilbertSpace]
    (SelfAdjointGenerator M6CapHamiltonian M7PhysicalZero : Type*)
    (group : UGSM11StronglyContinuousOneParameterUnitaryGroup HilbertSpace)
    (stoneCore : UGSM11StoneGeneratorCoreIdentification HilbertSpace group)
    (stoneGeneratorOfCore :
      UGSM11StoneGeneratorCoreIdentification HilbertSpace group →
        SelfAdjointGenerator)
    (M7PhysicalZeroToM6CapHamiltonian :
      M7PhysicalZero → M6CapHamiltonian)
    (M6CapHamiltonianToStoneGenerator :
      M6CapHamiltonian → SelfAdjointGenerator)
    (m7Zero : M7PhysicalZero)
    (m6Hamiltonian : M6CapHamiltonian)
    (stoneGenerator : SelfAdjointGenerator) where
  M6HamiltonianIsSameM7PhysicalZero :
    m6Hamiltonian = M7PhysicalZeroToM6CapHamiltonian m7Zero
  StoneGeneratorIsOriginalStoneCoreReadout :
    stoneGenerator = stoneGeneratorOfCore stoneCore
  StoneGeneratorIsSameM6HamiltonianReadout :
    stoneGenerator = M6CapHamiltonianToStoneGenerator m6Hamiltonian

open UGSLean.MInterfaces

universe uH uT uU uG uM6 uM7 uR uS

structure UGSM11OriginalStonePhysicalTimeEvolution
    (HilbertSpace PhysicalTime UnitaryOperator SelfAdjointGenerator
      M6CapHamiltonian M7PhysicalZero Receipt : Type*) where
  hilbertSpace : HilbertSpace
  physicalTimeParameter : PhysicalTime
  unitaryGroup : PhysicalTime → UnitaryOperator
  groupIdentity : UnitaryOperator
  groupComposition : UnitaryOperator → UnitaryOperator → UnitaryOperator
  groupLaw : Receipt
  inverseAndAdjointLaw : Receipt
  stronglyContinuous : Receipt
  StoneGenerator : SelfAdjointGenerator
  StoneTheoremReceipt : Receipt
  M7SameRootPhysicalZero : M7PhysicalZero
  M7PhysicalZeroToM6CapHamiltonian : M7PhysicalZero → M6CapHamiltonian
  M6CapHamiltonianToStoneGenerator : M6CapHamiltonian → SelfAdjointGenerator
  generatorIsM6CapHamiltonian : M6CapHamiltonian
  M6HamiltonianIsExactM7PhysicalZeroReadout :
    generatorIsM6CapHamiltonian =
      M7PhysicalZeroToM6CapHamiltonian M7SameRootPhysicalZero
  M6HamiltonianMatchesStoneGenerator :
    StoneGenerator =
      M6CapHamiltonianToStoneGenerator generatorIsM6CapHamiltonian
  physicalTimeScaleFixedByOriginalSourceCalibration : Receipt
  discreteD37GenerationIndexIsNotPhysicalTime : Receipt
  noIndependentTimeGeneratorIntroduced : Receipt

structure UGSM11OriginalConstruction
    (HilbertSpace PhysicalTime UnitaryOperator SelfAdjointGenerator
      M6CapHamiltonian M7PhysicalZero Receipt : Type*) where
  originalStoneEvolution :
    UGSM11OriginalStonePhysicalTimeEvolution HilbertSpace PhysicalTime
      UnitaryOperator SelfAdjointGenerator M6CapHamiltonian M7PhysicalZero Receipt
  M6OriginalCapHamiltonianIsStoneGenerator : Receipt
  M6HamiltonianIsSameM7PhysicalZeroReadout :
    originalStoneEvolution.generatorIsM6CapHamiltonian =
      originalStoneEvolution.M7PhysicalZeroToM6CapHamiltonian
        originalStoneEvolution.M7SameRootPhysicalZero
  M7PhysicalZeroUsesSameSourceRoot : Receipt
  continuousTimeGroupActsOnExistingPhysicalHilbertSpace : Receipt
  discreteGenerationIndexRemainsSeparate : Receipt

def ugsM11StonePhysicalTimeEvolutionOfOriginalConstruction
    (HilbertSpace PhysicalTime UnitaryOperator SelfAdjointGenerator
      M6CapHamiltonian M7PhysicalZero Receipt : Type*)
    (construction : UGSM11OriginalConstruction HilbertSpace PhysicalTime
      UnitaryOperator SelfAdjointGenerator M6CapHamiltonian M7PhysicalZero Receipt) :
    UGSM11StonePhysicalTimeEvolution HilbertSpace PhysicalTime UnitaryOperator
      SelfAdjointGenerator Receipt :=
  { timeGroup := construction.originalStoneEvolution.unitaryGroup
    groupLawReceipt := construction.originalStoneEvolution.groupLaw
    inverseAndAdjointReceipt := construction.originalStoneEvolution.inverseAndAdjointLaw
    strongContinuityReceipt := construction.originalStoneEvolution.stronglyContinuous
    selfAdjointStoneGenerator := construction.originalStoneEvolution.StoneGenerator
    generatorIsM6CapHamiltonian := construction.M6OriginalCapHamiltonianIsStoneGenerator
    discreteGenerationIndexIsNotPhysicalTime :=
      construction.discreteGenerationIndexRemainsSeparate }


/-!
## Original fixed-cut cylinder and moving-boundary syntax

These declarations expose the exact source objects used in §§12.1–12.3 and
the controlling 12.8A revision.  They add no cylinder instance and contain
no proof construction.
-/

/-- M3/M5 cylinder evolution bound to one UGS source root and one cut. -/
structure UGSM11FixedCutCylinderReceiving
    (SourceToken : Type*) (source : UGSLean.Source.SourceIdentity SourceToken)
    (Cut : Type*) (cut : Cut) (HilbertSpace : Type*)
    [NormedAddCommGroup HilbertSpace]
    [InnerProductSpace ℂ HilbertSpace]
    [CompleteSpace HilbertSpace]
    (CylinderCarrier : Type*) (BoundaryRepresentative : Type*) where
  cylinderCarrier : CylinderCarrier
  boundaryRepresentative : BoundaryRepresentative
  physicalTimeEvolution :
    UGSM11StronglyContinuousOneParameterUnitaryGroup HilbertSpace
  stoneCore :
    UGSM11StoneGeneratorCoreIdentification HilbertSpace physicalTimeEvolution
  fixedCutCylinderComposition : Prop
  commonCapIdentity : Prop
  orientationReversalUsesSameBoundaryRepresentative : Prop
  forwardBackwardCylinderComposition : Prop
  fixedCutHamiltonianDerivativeIdentity : Prop
  capSweepIsHilbertNormContinuousOnCylinderCore : Prop
  localCylinderIntervalsAdmitFiniteSubdivision : Prop
  subdivisionChoiceIndependence : Prop
  d37AdmittedContinuationCompatibility : Prop
  sameM3M5CutAndCylinderCarrier : Prop
  sameM6ReducedHamiltonianAndEdgeCornerReceiving : Prop

/-- Exact M11 physical-Hamiltonian terms retained by revision 1.3. -/
structure UGSM11OriginalMovingEmbeddingHamiltonianTerms
    (SourceRoot TimeParameter MovingEmbeddingData PotentialData : Type*) where
  sourceRoot : SourceRoot
  movingEmbeddingData : MovingEmbeddingData
  geometricExpansionTheta : TimeParameter → ℝ
  movingEmbeddingVelocity : TimeParameter → ℝ
  potentialData : TimeParameter → PotentialData
  movingEmbeddingVelocityIsOriginalTimeDerivative : Prop
  potentialTimeDerivative : TimeParameter → ℝ
  potentialTimeDerivativeIsOriginalTimeDerivative : Prop
  baseHamiltonian : TimeParameter → ℝ
  completePhysicalHamiltonian : TimeParameter → ℝ
  movingEmbeddingCorrection : TimeParameter → ℝ
  movingEmbeddingCorrectionIsNegativeThetaVelocity :
    ∀ t,
      movingEmbeddingCorrection t =
        -(geometricExpansionTheta t * movingEmbeddingVelocity t)
  completeHamiltonianRetainsBothTerms :
    ∀ t,
      completePhysicalHamiltonian t =
        baseHamiltonian t + movingEmbeddingCorrection t +
          potentialTimeDerivative t
  potentialDerivativeIsIndependentTerm : Prop
  sameOriginalM6BoundaryHamiltonian : Prop
  noIndependentTimeGeneratorIntroduced : Prop
  discreteGenerationDepthIsNotPhysicalTime : Prop

end UGSLean.M11
