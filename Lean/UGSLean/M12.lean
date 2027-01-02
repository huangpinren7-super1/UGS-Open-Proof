import UGSLean.MInterfaces
import UGSLean.M11
import UGSLean.Source

/-!
# M12 / LQ-5 — three-stage same-carrier spectral contraction
AnTT port: UGS-Rattle/antt/src/M12.antt
Stage I lower spectrum, Stage II finiteness on the complete admitted pairing
domain, and Stage III the same-trace Hilbert-algebra/PVM realization remain
distinct stages on one source, cut, Hilbert space and Stone generator.
-/

open scoped ENNReal

namespace UGSLean.M12

open UGSLean.Source UGSLean.MInterfaces

universe uS uC uH uG uP uN uA uL uV uT uR uPair uB

def ugsM12SpectralMeasureOfPVMTrace
    (BorelEvent Projection : Type*)
    (stonePVM : BorelEvent → Projection)
    (normalLorentzianTrace : Projection → ℝ≥0∞) :
    BorelEvent → ℝ≥0∞ :=
  fun event => normalLorentzianTrace (stonePVM event)

theorem ugsM12SpectralMeasureOfPVMTraceAtEvent
    (BorelEvent Projection : Type*)
    (stonePVM : BorelEvent → Projection)
    (normalLorentzianTrace : Projection → ℝ≥0∞)
    (event : BorelEvent) :
    ugsM12SpectralMeasureOfPVMTrace BorelEvent Projection
      stonePVM normalLorentzianTrace event =
        normalLorentzianTrace (stonePVM event) := rfl

structure UGSM12SameTracePVMMeasure
    (BorelEvent Projection : Type*)
    (stonePVM : BorelEvent → Projection)
    (normalLorentzianTrace : Projection → ℝ≥0∞) where
  pvmIsCountablyAdditive : Prop
  pvmCountableAdditivityReceipt : pvmIsCountablyAdditive
  traceIsPositive : Prop
  tracePositivityReceipt : traceIsPositive
  traceIsNormal : Prop
  traceNormalityReceipt : traceIsNormal
  traceSpectralMeasure : BorelEvent → ℝ≥0∞
  traceSpectralMeasureIsSamePVMTrace :
    ∀ event,
      traceSpectralMeasure event =
        ugsM12SpectralMeasureOfPVMTrace BorelEvent Projection
          stonePVM normalLorentzianTrace event
  spectralMeasureIsPositive : Prop
  spectralMeasurePositivityReceipt : spectralMeasureIsPositive
  pvmNullImpliesSpectralTraceNull : Prop
  pvmNullDominationReceipt : pvmNullImpliesSpectralTraceNull

structure UGSM12StageIPhysicalLowerSpectrum
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Cut : Type uC) (cut : Cut)
    (PhysicalHilbert : Type uH) (StoneGenerator : Type uG)
    (ProjectionValuedMeasure : Type uP)
    (HilbertSpectralMeasure : Type uN) where
  physicalHilbert : PhysicalHilbert
  stoneGenerator : StoneGenerator
  spectralPVM : ProjectionValuedMeasure
  scalarSpectralMeasure : HilbertSpectralMeasure
  lowerEnergyBound : ℝ
  stoneQuadraticFormLowerBound : Prop
  lowerBoundReceipt : stoneQuadraticFormLowerBound
  spectralSupportIsAboveLowerBound : Prop
  spectralSupportReceipt : spectralSupportIsAboveLowerBound
  physicalHilbertCutoffExhaustion : Prop
  cutoffExhaustionReceipt : physicalHilbertCutoffExhaustion

structure UGSM12StageIIAllAdmittedPairingsFinite
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Cut : Type uC) (cut : Cut)
    (PhysicalHilbert : Type uH) (StoneGenerator : Type uG)
    (AdmittedCompatiblePairing : Type uPair) where
  physicalHilbert : PhysicalHilbert
  stoneGenerator : StoneGenerator
  lorentzianTracePairing : AdmittedCompatiblePairing → ℝ≥0∞
  everyOriginalAdmittedPairingIsFinite :
    ∀ pair, lorentzianTracePairing pair < ⊤
  admittedFiniteLinearCombinationsProductsAndAdjoints : Prop
  admittedClosureReceipt : admittedFiniteLinearCombinationsProductsAndAdjoints
  boundedInsertionsPreserveOriginalPairingDomain : Prop
  boundedInsertionReceipt : boundedInsertionsPreserveOriginalPairingDomain

structure UGSM12StageIIIUGSHilbertAlgebraPVM
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Cut : Type uC) (cut : Cut)
    (PhysicalHilbert : Type uH) (StoneGenerator : Type uG)
    (ProjectionValuedMeasure : Type uP)
    (HilbertSpectralMeasure : Type uN)
    (AdmittedCutStarAlgebra : Type uA) (L2CutCompletion : Type uL)
    (LeftVonNeumannClosure : Type uV) (LorentzianTrace : Type uT)
    (TraceReceipt : Type uR) where
  physicalHilbert : PhysicalHilbert
  stoneGenerator : StoneGenerator
  spectralPVM : ProjectionValuedMeasure
  scalarSpectralMeasure : HilbertSpectralMeasure
  admittedCutAlgebra : AdmittedCutStarAlgebra
  originalLorentzianTrace : LorentzianTrace
  l2Completion : L2CutCompletion
  leftVonNeumannClosure : LeftVonNeumannClosure
  cutoffNet : ℕ → AdmittedCutStarAlgebra
  cutoffNetIsPositiveContractiveApproximateLocalUnit : Prop
  cutoffNetReceipt : cutoffNetIsPositiveContractiveApproximateLocalUnit
  m8BoundedLeftAndRightMultiplierActions : Prop
  m8MultiplierReceipt : m8BoundedLeftAndRightMultiplierActions
  m9PositiveTraceAndDaggerGluingCompatibility : Prop
  m9TraceReceipt : m9PositiveTraceAndDaggerGluingCompatibility
  admittedAlgebraIsHilbertAlgebraCore : Prop
  hilbertAlgebraCoreReceipt : admittedAlgebraIsHilbertAlgebraCore
  faithfulNormalSemifiniteExtension : LorentzianTrace
  faithfulNormalSemifiniteTraceReceipt : TraceReceipt
  extensionAgreesWithOriginalTraceOnFiniteCore : TraceReceipt
  stoneGroupAffiliatedWithSameLeftClosure : TraceReceipt
  sameStonePVMInLeftClosure : TraceReceipt
  scalarSpectralMeasureIsSameTraceReadout : TraceReceipt
  pvmNullSetsAreTraceNull : TraceReceipt
  originalCompactEnergySmearingPairingIdentity : TraceReceipt
  everyAdmittedBoundedEnergyWindowHasFiniteOriginalTrace : TraceReceipt
  M8M9M11StageIIReceiving : TraceReceipt
  M8LineSectionMultiplierIntertwining : TraceReceipt
  M9SameCutLineSectionIntertwining : TraceReceipt
  M9CutCoreIsometricallyReadOutToSamePhysicalHilbert : TraceReceipt
  M9OriginalTauLIsTraceExtensionRestriction : TraceReceipt
  M11PVMAndCompactCutoffsUseSameStoneGenerator : TraceReceipt
  stageIIFinitenessUsesOriginalAdmittedPairingDomain : TraceReceipt
  M8L2CompletionIsSameTraceHilbertCompletion : TraceReceipt
  M9TauLIsSameOriginalTraceFunction : TraceReceipt
  stageIIAndStageIIIUseSameLorentzianTrace : TraceReceipt
  spectralMeasureIsNotA0SourceMeasure : TraceReceipt
  noUntruncatedHeatTraceRequirement : TraceReceipt

structure UGSM12OriginalLQ5Construction
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Cut : Type uC) (cut : Cut)
    (PhysicalHilbert : Type uH) (StoneGenerator : Type uG)
    (ProjectionValuedMeasure : Type uP) (HilbertSpectralMeasure : Type uN)
    (AdmittedCutStarAlgebra : Type uA) (L2CutCompletion : Type uL)
    (LeftVonNeumannClosure : Type uV) (LorentzianTrace : Type uT)
    (TraceReceipt : Type uR) (AdmittedCompatiblePairing : Type uPair) where
  stageI : UGSM12StageIPhysicalLowerSpectrum source Cut cut PhysicalHilbert
    StoneGenerator ProjectionValuedMeasure HilbertSpectralMeasure
  stageII : UGSM12StageIIAllAdmittedPairingsFinite source Cut cut
    PhysicalHilbert StoneGenerator AdmittedCompatiblePairing
  stageIII : UGSM12StageIIIUGSHilbertAlgebraPVM source Cut cut PhysicalHilbert
    StoneGenerator ProjectionValuedMeasure HilbertSpectralMeasure
    AdmittedCutStarAlgebra L2CutCompletion LeftVonNeumannClosure
    LorentzianTrace TraceReceipt
  tracePairingOf : LorentzianTrace → AdmittedCompatiblePairing → ℝ≥0∞
  stageIIAndStageIIIUseSameLorentzianTrace :
    ∀ pair,
      stageII.lorentzianTracePairing pair =
        tracePairingOf stageIII.originalLorentzianTrace pair
  spectralMeasureIsNotA0SourceMeasure : TraceReceipt
  noUntruncatedHeatTraceRequirement : TraceReceipt
  stageIAndStageIISamePhysicalHilbert :
    stageI.physicalHilbert = stageII.physicalHilbert
  stageIIAndStageIIISamePhysicalHilbert :
    stageII.physicalHilbert = stageIII.physicalHilbert
  stageIAndStageIISameStoneGenerator :
    stageI.stoneGenerator = stageII.stoneGenerator
  stageIIAndStageIIISameStoneGenerator :
    stageII.stoneGenerator = stageIII.stoneGenerator
  stageIAndStageIIISameStonePVM :
    stageI.spectralPVM = stageIII.spectralPVM
  stageIAndStageIIISameHilbertSpectralMeasure :
    stageI.scalarSpectralMeasure = stageIII.scalarSpectralMeasure

structure UGSM12OriginalLQ5Receipt
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Cut : Type uC) (cut : Cut)
    (PhysicalHilbert : Type uH) (StoneGenerator : Type uG)
    (ProjectionValuedMeasure : Type uP) (HilbertSpectralMeasure : Type uN)
    (AdmittedCutStarAlgebra : Type uA) (L2CutCompletion : Type uL)
    (LeftVonNeumannClosure : Type uV) (LorentzianTrace : Type uT)
    (TraceReceipt : Type uR) (AdmittedCompatiblePairing : Type uPair)
    (construction : UGSM12OriginalLQ5Construction source Cut cut PhysicalHilbert
      StoneGenerator ProjectionValuedMeasure HilbertSpectralMeasure
      AdmittedCutStarAlgebra L2CutCompletion LeftVonNeumannClosure
      LorentzianTrace TraceReceipt AdmittedCompatiblePairing) where
  lowerBound : Prop
  lowerBoundReceipt : lowerBound
  spectralSupport : Prop
  spectralSupportReceipt : spectralSupport
  physicalHilbertCutoffExhaustion : Prop
  cutoffExhaustionReceipt : physicalHilbertCutoffExhaustion
  everyOriginalAdmittedPairingIsFinite :
    ∀ pair, construction.stageII.lorentzianTracePairing pair < ⊤
  admittedProductsAndAdjointsAreClosed : Prop
  admittedClosureReceipt : admittedProductsAndAdjointsAreClosed
  boundedInsertionsPreserveAdmittedPairings : Prop
  boundedInsertionReceipt : boundedInsertionsPreserveAdmittedPairings
  hilbertAlgebraCore : Prop
  hilbertAlgebraCoreReceipt : hilbertAlgebraCore
  sameOriginalTraceExtension : TraceReceipt
  sameStoneGroupAffiliation : TraceReceipt
  sameStonePVMTraceReadout : TraceReceipt
  pvmNullDomination : TraceReceipt
  compactEnergySmearingIdentity : TraceReceipt
  everyAdmittedBoundedEnergyWindowIsFinite : TraceReceipt
  stageIIAndStageIIISameTrace :
    ∀ pair,
      construction.stageII.lorentzianTracePairing pair =
        construction.tracePairingOf construction.stageIII.originalLorentzianTrace pair
  stageIAndStageIIISamePVM :
    construction.stageI.spectralPVM = construction.stageIII.spectralPVM
  allStagesSamePhysicalHilbert :
    construction.stageI.physicalHilbert = construction.stageIII.physicalHilbert
  spectralMeasureIsNotA0SourceMeasure : TraceReceipt
  noUntruncatedHeatTraceRequirement : TraceReceipt

def ugsM12OriginalLQ5ConstructionOfStages
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Cut : Type uC) (cut : Cut)
    (PhysicalHilbert : Type uH) (StoneGenerator : Type uG)
    (ProjectionValuedMeasure : Type uP) (HilbertSpectralMeasure : Type uN)
    (AdmittedCutStarAlgebra : Type uA) (L2CutCompletion : Type uL)
    (LeftVonNeumannClosure : Type uV) (LorentzianTrace : Type uT)
    (TraceReceipt : Type uR) (AdmittedCompatiblePairing : Type uPair)
    (stageI : UGSM12StageIPhysicalLowerSpectrum source Cut cut PhysicalHilbert
      StoneGenerator ProjectionValuedMeasure HilbertSpectralMeasure)
    (stageII : UGSM12StageIIAllAdmittedPairingsFinite source Cut cut
      PhysicalHilbert StoneGenerator AdmittedCompatiblePairing)
    (stageIII : UGSM12StageIIIUGSHilbertAlgebraPVM source Cut cut PhysicalHilbert
      StoneGenerator ProjectionValuedMeasure HilbertSpectralMeasure
      AdmittedCutStarAlgebra L2CutCompletion LeftVonNeumannClosure
      LorentzianTrace TraceReceipt)
    (tracePairingOf : LorentzianTrace → AdmittedCompatiblePairing → ℝ≥0∞)
    (stageIIAndStageIIISameLorentzianTrace :
      ∀ pair,
        stageII.lorentzianTracePairing pair =
          tracePairingOf stageIII.originalLorentzianTrace pair)
    (spectralMeasureIsNotA0SourceMeasure : TraceReceipt)
    (noUntruncatedHeatTraceRequirement : TraceReceipt)
    (sameHilbertI_II : stageI.physicalHilbert = stageII.physicalHilbert)
    (sameHilbertII_III : stageII.physicalHilbert = stageIII.physicalHilbert)
    (sameGeneratorI_II : stageI.stoneGenerator = stageII.stoneGenerator)
    (sameGeneratorII_III : stageII.stoneGenerator = stageIII.stoneGenerator)
    (samePVMI_III : stageI.spectralPVM = stageIII.spectralPVM)
    (sameMeasureI_III : stageI.scalarSpectralMeasure = stageIII.scalarSpectralMeasure) :
    UGSM12OriginalLQ5Construction source Cut cut PhysicalHilbert StoneGenerator
      ProjectionValuedMeasure HilbertSpectralMeasure AdmittedCutStarAlgebra
      L2CutCompletion LeftVonNeumannClosure LorentzianTrace TraceReceipt
      AdmittedCompatiblePairing :=
  { stageI := stageI
    stageII := stageII
    stageIII := stageIII
    tracePairingOf := tracePairingOf
    stageIIAndStageIIIUseSameLorentzianTrace := stageIIAndStageIIISameLorentzianTrace
    spectralMeasureIsNotA0SourceMeasure := spectralMeasureIsNotA0SourceMeasure
    noUntruncatedHeatTraceRequirement := noUntruncatedHeatTraceRequirement
    stageIAndStageIISamePhysicalHilbert := sameHilbertI_II
    stageIIAndStageIIISamePhysicalHilbert := sameHilbertII_III
    stageIAndStageIISameStoneGenerator := sameGeneratorI_II
    stageIIAndStageIIISameStoneGenerator := sameGeneratorII_III
    stageIAndStageIIISameStonePVM := samePVMI_III
    stageIAndStageIIISameHilbertSpectralMeasure := sameMeasureI_III }

def ugsM12OriginalLQ5ReceiptOfStages
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Cut : Type uC) (cut : Cut)
    (PhysicalHilbert : Type uH) (StoneGenerator : Type uG)
    (ProjectionValuedMeasure : Type uP) (HilbertSpectralMeasure : Type uN)
    (AdmittedCutStarAlgebra : Type uA) (L2CutCompletion : Type uL)
    (LeftVonNeumannClosure : Type uV) (LorentzianTrace : Type uT)
    (TraceReceipt : Type uR) (AdmittedCompatiblePairing : Type uPair)
    (construction : UGSM12OriginalLQ5Construction source Cut cut PhysicalHilbert
      StoneGenerator ProjectionValuedMeasure HilbertSpectralMeasure
      AdmittedCutStarAlgebra L2CutCompletion LeftVonNeumannClosure
      LorentzianTrace TraceReceipt AdmittedCompatiblePairing)
    (lowerBound : construction.stageI.stoneQuadraticFormLowerBound)
    (spectralSupport : construction.stageI.spectralSupportIsAboveLowerBound)
    (cutoffExhaustion : construction.stageI.physicalHilbertCutoffExhaustion)
    (admittedClosure : construction.stageII.admittedFiniteLinearCombinationsProductsAndAdjoints)
    (boundedInsertion : construction.stageII.boundedInsertionsPreserveOriginalPairingDomain)
    (hilbertCore : construction.stageIII.admittedAlgebraIsHilbertAlgebraCore) :
    UGSM12OriginalLQ5Receipt source Cut cut PhysicalHilbert StoneGenerator
      ProjectionValuedMeasure HilbertSpectralMeasure AdmittedCutStarAlgebra
      L2CutCompletion LeftVonNeumannClosure LorentzianTrace TraceReceipt
      AdmittedCompatiblePairing construction :=
  { lowerBound := construction.stageI.stoneQuadraticFormLowerBound
    lowerBoundReceipt := lowerBound
    spectralSupport := construction.stageI.spectralSupportIsAboveLowerBound
    spectralSupportReceipt := spectralSupport
    physicalHilbertCutoffExhaustion := construction.stageI.physicalHilbertCutoffExhaustion
    cutoffExhaustionReceipt := cutoffExhaustion
    everyOriginalAdmittedPairingIsFinite := construction.stageII.everyOriginalAdmittedPairingIsFinite
    admittedProductsAndAdjointsAreClosed := construction.stageII.admittedFiniteLinearCombinationsProductsAndAdjoints
    admittedClosureReceipt := admittedClosure
    boundedInsertionsPreserveAdmittedPairings := construction.stageII.boundedInsertionsPreserveOriginalPairingDomain
    boundedInsertionReceipt := boundedInsertion
    hilbertAlgebraCore := construction.stageIII.admittedAlgebraIsHilbertAlgebraCore
    hilbertAlgebraCoreReceipt := hilbertCore
    sameOriginalTraceExtension := construction.stageIII.extensionAgreesWithOriginalTraceOnFiniteCore
    sameStoneGroupAffiliation := construction.stageIII.stoneGroupAffiliatedWithSameLeftClosure
    sameStonePVMTraceReadout := construction.stageIII.scalarSpectralMeasureIsSameTraceReadout
    pvmNullDomination := construction.stageIII.pvmNullSetsAreTraceNull
    compactEnergySmearingIdentity := construction.stageIII.originalCompactEnergySmearingPairingIdentity
    everyAdmittedBoundedEnergyWindowIsFinite := construction.stageIII.everyAdmittedBoundedEnergyWindowHasFiniteOriginalTrace
    stageIIAndStageIIISameTrace := construction.stageIIAndStageIIIUseSameLorentzianTrace
    stageIAndStageIIISamePVM := construction.stageIAndStageIIISameStonePVM
    allStagesSamePhysicalHilbert :=
      Eq.trans construction.stageIAndStageIISamePhysicalHilbert
        construction.stageIIAndStageIIISamePhysicalHilbert
    spectralMeasureIsNotA0SourceMeasure := construction.spectralMeasureIsNotA0SourceMeasure
    noUntruncatedHeatTraceRequirement := construction.noUntruncatedHeatTraceRequirement }

def ugsM12InterfaceOfOriginalConstruction
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Cut : Type uC) (cut : Cut)
    (PhysicalHilbert : Type uH) (StoneGenerator : Type uG)
    (ProjectionValuedMeasure : Type uP) (HilbertSpectralMeasure : Type uN)
    (AdmittedCutStarAlgebra : Type uA) (L2CutCompletion : Type uL)
    (LeftVonNeumannClosure : Type uV) (LorentzianTrace : Type uT)
    (TraceReceipt : Type uR) (AdmittedCompatiblePairing : Type uPair)
    (construction : UGSM12OriginalLQ5Construction source Cut cut PhysicalHilbert
      StoneGenerator ProjectionValuedMeasure HilbertSpectralMeasure
      AdmittedCutStarAlgebra L2CutCompletion LeftVonNeumannClosure
      LorentzianTrace TraceReceipt AdmittedCompatiblePairing) :
    UGSM12FiniteSpectralContraction PhysicalHilbert StoneGenerator
      ProjectionValuedMeasure HilbertSpectralMeasure TraceReceipt :=
  { selfAdjointGenerator := construction.stageI.stoneGenerator
    spectralProjectionValuedMeasure := construction.stageIII.spectralPVM
    positiveHilbertSpectralMeasure := construction.stageIII.scalarSpectralMeasure
    lowerSpectralSupportReceipt := construction.stageI.spectralSupportReceipt
    compactEnergySmearingFiniteness := construction.stageIII.originalCompactEnergySmearingPairingIdentity
    finiteCompatibleContractionIdentity := construction.stageIII.everyAdmittedBoundedEnergyWindowHasFiniteOriginalTrace
    spectralMeasureIsNotA0SourceMeasure := construction.stageIII.spectralMeasureIsNotA0SourceMeasure }


/-!
## Original-definition syntax layer: §§12.5–12.6

These records transcribe the positive semigroup, finite-window truncation,
strong-limit and complete-D37 naturality statements.  They are declarations
only: no spectral-window instance or proof term is supplied here.
-/

/-- The shifted positive contraction semigroup of the same Stone generator. -/
structure UGSM12ShiftedPositiveContractionSemigroup
    (PhysicalHilbert : Type uH) (StoneGenerator : Type uG)
    (PositiveContractionOperator : Type uB) where
  stoneGenerator : StoneGenerator
  lowerEnergyBound : ℝ
  identityOperator : PositiveContractionOperator
  operatorCompose :
    PositiveContractionOperator → PositiveContractionOperator →
      PositiveContractionOperator
  operatorIsPositive : PositiveContractionOperator → Prop
  operatorIsSelfAdjoint : PositiveContractionOperator → Prop
  operatorNormIsAtMostOne : PositiveContractionOperator → Prop
  shiftedSemigroup : ℝ → PositiveContractionOperator
  shiftedSemigroupIsStoneFunctionalCalculus : Prop
  positivity :
    ∀ β, 0 ≤ β → operatorIsPositive (shiftedSemigroup β)
  selfAdjointness :
    ∀ β, 0 ≤ β → operatorIsSelfAdjoint (shiftedSemigroup β)
  operatorNormAtMostOne :
    ∀ β, 0 ≤ β → operatorNormIsAtMostOne (shiftedSemigroup β)
  semigroupComposition :
    ∀ β₁ β₂, 0 ≤ β₁ → 0 ≤ β₂ →
      operatorCompose (shiftedSemigroup β₁) (shiftedSemigroup β₂) =
        shiftedSemigroup (β₁ + β₂)
  zeroParameterIsIdentity :
    shiftedSemigroup 0 = identityOperator
  semigroupStatement : Prop
  isDistinctFromLorentzianUnitaryGroup : Prop

/-- A finite admitted energy window and its finite-rank spectral projection. -/
structure UGSM12FiniteEnergyWindowSpectralProjection
    (PhysicalHilbert : Type uH) (StoneGenerator : Type uG)
    (ProjectionValuedMeasure : Type uP) (WindowProjection : Type uB) where
  stoneGenerator : StoneGenerator
  spectralPVM : ProjectionValuedMeasure
  lowerEnergyBound : ℝ
  upperEnergyCutoff : ℝ
  cutoffAboveLowerBound : lowerEnergyBound < upperEnergyCutoff
  spectralWindowProjection : WindowProjection
  projectionIsPVMWindow : Prop
  projectionRank : WindowProjection → ℕ
  finiteDiamondMultiplicity : ℕ
  rankBoundByFiniteDiamondMultiplicity :
    projectionRank spectralWindowProjection ≤ finiteDiamondMultiplicity
  finiteDimensionalRange : Prop

/-- Strong recovery of the full Hilbert evolution from finite spectral cutoffs. -/
structure UGSM12StrongSpectralCutoffRecovery
    (PhysicalHilbert : Type uH) (StoneGenerator : Type uG)
    (ProjectionValuedMeasure : Type uP) (WindowProjection : Type uB)
    (ContractionOperator : Type uN) where
  stoneGenerator : StoneGenerator
  spectralPVM : ProjectionValuedMeasure
  cutoffSequence : ℕ → ℝ
  cutoffSequenceIsMonotone :
    ∀ n, cutoffSequence n ≤ cutoffSequence (n + 1)
  cutoffSequenceTendsToInfinity : Tendsto cutoffSequence atTop atTop
  finiteSpectralProjection : ℕ → WindowProjection
  projectionsIncreaseToIdentityStrongly : Prop
  truncatedPositiveContraction : ℕ → ContractionOperator
  contractionsConvergeStronglyToFullSemigroup : Prop
  truncatedLorentzianEvolutionConvergesStrongly : Prop
  allCutoffsUseSameStoneGenerator : Prop

/-- Source-native child recomputation and prefix naturality for M11/M12. -/
structure UGSM12CompleteD37SpectralNaturality
    (CompleteState : Type uS) (Input : Type uC)
    (Observable : Type uN) where
  childUpdate : CompleteState → Input → CompleteState
  M11M12ChildAssignment : CompleteState → Observable
  prefixProjection : CompleteState → CompleteState
  childAssignmentIsRecomputed : Prop
  boundedCylinderObservableCommutesWithPrefix : Prop
  unitaryGroupCommutesWithPrefix : Prop
  boundedSpectralFunctionsCommuteWithPrefix : Prop
  finiteEnergyTruncationsLiftAlongCountableDepth : Prop
  sourceIdentityPreserved : Prop
  ownerGenealogyPreserved : Prop
  activeAndTypedHistoryPreserved : Prop
  nativeContinuationKernelPreserved : Prop
  originalDenominatorAndRNProvenancePreserved : Prop
  typedResidualMassPreserved : Prop
  unboundedGeneratorUsesSpectralOrResolventControl : Prop

/-- The original LQ-5 theorem statement, separated from any witness instance. -/
structure UGSM12OriginalLQ5TheoremStatement
    (PhysicalHilbert : Type uH) (StoneGenerator : Type uG)
    (ProjectionValuedMeasure : Type uP) (HilbertSpectralMeasure : Type uN)
    (AdmittedCompatiblePairing : Type uPair) where
  selfAdjointStoneGenerator : StoneGenerator
  sameGeneratorProjectionValuedMeasure : ProjectionValuedMeasure
  positiveHilbertSpectralMeasure : HilbertSpectralMeasure
  spectrumOfStoneGenerator : Set ℝ
  lowerSpectralBound : ℝ
  spectrumIsBoundedBelow :
    ∀ λ, λ ∈ spectrumOfStoneGenerator → lowerSpectralBound ≤ λ
  originalPairingTrace : AdmittedCompatiblePairing → ℝ≥0∞
  everyOriginalAdmittedCompatiblePairingIsFinite :
    ∀ pair : AdmittedCompatiblePairing, originalPairingTrace pair < ⊤
  pairingFinitenessStatement : Prop
  everyAdmittedBoundedEnergyWindowHasFiniteOriginalTrace : Prop
  sameOriginalLorentzianTraceProducesPVMReadout : Prop
  noUntruncatedHeatTraceFinitenessClaim : Prop
  finiteWindowStatementIsRestrictedToDeclaredCarrier : Prop


/-- M11-to-M12 same-source/same-cut receiving: the continuous physical-time
Stone evolution, the Stage-I lower-spectrum object and the Stage-III PVM
all use one Hilbert space and one Stone generator. -/
structure UGSM11M12SameStoneEvolutionReceiving
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Cut : Type uC) (cut : Cut)
    (PhysicalHilbert PhysicalTime UnitaryOperator StoneGenerator
      M6CapHamiltonian M7PhysicalZero M11Receipt : Type*)
    (ProjectionValuedMeasure HilbertSpectralMeasure AdmittedCutStarAlgebra
      L2CutCompletion LeftVonNeumannClosure LorentzianTrace TraceReceipt
      AdmittedCompatiblePairing : Type*)
    (m11 : UGSLean.M11.UGSM11OriginalConstruction PhysicalHilbert
      PhysicalTime UnitaryOperator StoneGenerator M6CapHamiltonian
      M7PhysicalZero M11Receipt)
    (m12 : UGSM12OriginalLQ5Construction source Cut cut PhysicalHilbert
      StoneGenerator ProjectionValuedMeasure HilbertSpectralMeasure
      AdmittedCutStarAlgebra L2CutCompletion LeftVonNeumannClosure
      LorentzianTrace TraceReceipt AdmittedCompatiblePairing)
    (stonePVMOf : StoneGenerator → ProjectionValuedMeasure) where
  M11AndM12UseSamePhysicalHilbert :
    m11.originalStoneEvolution.hilbertSpace = m12.stageI.physicalHilbert
  M11StoneGeneratorIsM12StageIReadout :
    m11.originalStoneEvolution.StoneGenerator = m12.stageI.stoneGenerator
  M12StagesUseSameStoneGenerator :
    m12.stageI.stoneGenerator = m12.stageIII.stoneGenerator
  M11StoneGeneratorDefinesTheSameStageIPVM :
    m12.stageI.spectralPVM = stonePVMOf m11.originalStoneEvolution.StoneGenerator
  StageIAndStageIIISamePVMIsRetained :
    m12.stageIAndStageIIISameStonePVM
  continuousPhysicalTimeIsNotD37GenerationIndex : M11Receipt
  noIndependentTimeGeneratorIsIntroduced : M11Receipt

/-- Same-Stone spectral-window chain for the positive contraction semigroup,
finite energy windows and strong cutoff recovery. Every window is indexed
by the same M12 three-stage source/cut/Hilbert/Stone/PVM construction. -/
structure UGSM12SameStoneSpectralWindowChain
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Cut : Type uC) (cut : Cut)
    (PhysicalHilbert : Type uH) (StoneGenerator : Type uG)
    (ProjectionValuedMeasure : Type uP) (HilbertSpectralMeasure : Type uN)
    (AdmittedCutStarAlgebra : Type uA) (L2CutCompletion : Type uL)
    (LeftVonNeumannClosure : Type uV) (LorentzianTrace : Type uT)
    (TraceReceipt : Type uR) (AdmittedCompatiblePairing : Type uPair)
    (PositiveContractionOperator WindowProjection ContractionOperator : Type*)
    (construction : UGSM12OriginalLQ5Construction source Cut cut PhysicalHilbert
      StoneGenerator ProjectionValuedMeasure HilbertSpectralMeasure
      AdmittedCutStarAlgebra L2CutCompletion LeftVonNeumannClosure
      LorentzianTrace TraceReceipt AdmittedCompatiblePairing)
    (semigroup : UGSM12ShiftedPositiveContractionSemigroup PhysicalHilbert
      StoneGenerator PositiveContractionOperator)
    (window : ℕ → UGSM12FiniteEnergyWindowSpectralProjection PhysicalHilbert
      StoneGenerator ProjectionValuedMeasure WindowProjection)
    (recovery : UGSM12StrongSpectralCutoffRecovery PhysicalHilbert
      StoneGenerator ProjectionValuedMeasure WindowProjection
      ContractionOperator) where
  semigroupUsesStageIStoneGenerator :
    semigroup.stoneGenerator = construction.stageI.stoneGenerator
  everyWindowUsesStageIStoneGenerator :
    ∀ n, (window n).stoneGenerator = construction.stageI.stoneGenerator
  recoveryUsesStageIStoneGenerator :
    recovery.stoneGenerator = construction.stageI.stoneGenerator
  everyWindowUsesStageIIISamePVM :
    ∀ n, (window n).spectralPVM = construction.stageIII.spectralPVM
  recoveryUsesStageIIISamePVM :
    recovery.spectralPVM = construction.stageIII.spectralPVM
  everyWindowUsesStageILowerBound :
    ∀ n, (window n).lowerEnergyBound = construction.stageI.lowerEnergyBound
  recoveryCutoffMatchesWindowUpperBound :
    ∀ n, recovery.cutoffSequence n = (window n).upperEnergyCutoff
  recoveryProjectionIsTheSameFiniteWindow :
    ∀ n, recovery.finiteSpectralProjection n =
      (window n).spectralWindowProjection
  everyWindowIsThePVMWindow :
    ∀ n, (window n).projectionIsPVMWindow
  everyWindowHasFiniteDimensionalRange :
    ∀ n, (window n).finiteDimensionalRange
  everyWindowRankRespectsFiniteDiamondMultiplicity :
    ∀ n, (window n).rankBoundByFiniteDiamondMultiplicity
  cutoffProjectionsIncreaseStronglyToIdentity :
    recovery.projectionsIncreaseToIdentityStrongly
  truncatedContractionsConvergeToFullSemigroup :
    recovery.contractionsConvergeStronglyToFullSemigroup
  truncatedLorentzianEvolutionConvergesStrongly :
    recovery.truncatedLorentzianEvolutionConvergesStrongly
  allCutoffsUseTheSameStoneGenerator :
    recovery.allCutoffsUseSameStoneGenerator


/-- The original M11--M12 source/cut receiving for Theorem 26.1 part 5.
It keeps the M11 Stone evolution and M12 three-stage LQ5 construction on
one physical Hilbert and Stone generator, and adds the existing same-Stone
finite-window/strong-cutoff chain. -/
structure UGSM11M12OriginalTheorem261Receiving
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Cut : Type uC) (cut : Cut)
    (PhysicalHilbert PhysicalTime UnitaryOperator StoneGenerator
      M6CapHamiltonian M7PhysicalZero M11Receipt : Type*)
    (ProjectionValuedMeasure HilbertSpectralMeasure AdmittedCutStarAlgebra
      L2CutCompletion LeftVonNeumannClosure LorentzianTrace TraceReceipt
      AdmittedCompatiblePairing : Type*)
    (m11 : UGSLean.M11.UGSM11OriginalConstruction PhysicalHilbert
      PhysicalTime UnitaryOperator StoneGenerator M6CapHamiltonian
      M7PhysicalZero M11Receipt)
    (m12 : UGSM12OriginalLQ5Construction source Cut cut PhysicalHilbert
      StoneGenerator ProjectionValuedMeasure HilbertSpectralMeasure
      AdmittedCutStarAlgebra L2CutCompletion LeftVonNeumannClosure
      LorentzianTrace TraceReceipt AdmittedCompatiblePairing)
    (stonePVMOf : StoneGenerator → ProjectionValuedMeasure)
    (PositiveContractionOperator WindowProjection ContractionOperator : Type*)
    (semigroup :
      UGSM12ShiftedPositiveContractionSemigroup PhysicalHilbert StoneGenerator
        PositiveContractionOperator)
    (window :
      ℕ → UGSM12FiniteEnergyWindowSpectralProjection PhysicalHilbert
        StoneGenerator ProjectionValuedMeasure WindowProjection)
    (recovery :
      UGSM12StrongSpectralCutoffRecovery PhysicalHilbert StoneGenerator
        ProjectionValuedMeasure WindowProjection ContractionOperator) where
  sameStoneEvolutionReceiving :
    UGSM11M12SameStoneEvolutionReceiving SourceToken source Cut cut
      PhysicalHilbert PhysicalTime UnitaryOperator StoneGenerator
      M6CapHamiltonian M7PhysicalZero M11Receipt ProjectionValuedMeasure
      HilbertSpectralMeasure AdmittedCutStarAlgebra L2CutCompletion
      LeftVonNeumannClosure LorentzianTrace TraceReceipt
      AdmittedCompatiblePairing m11 m12 stonePVMOf
  sameStoneSpectralWindowChain :
    UGSM12SameStoneSpectralWindowChain SourceToken source Cut cut
      PhysicalHilbert StoneGenerator ProjectionValuedMeasure
      HilbertSpectralMeasure AdmittedCutStarAlgebra L2CutCompletion
      LeftVonNeumannClosure LorentzianTrace TraceReceipt
      AdmittedCompatiblePairing PositiveContractionOperator WindowProjection
      ContractionOperator m12 semigroup window recovery


end UGSLean.M12
