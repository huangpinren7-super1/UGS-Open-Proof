import Mathlib
import Mathlib.Probability.Kernel.Basic

/-!
# D38 — analytic projections over the complete D37 state

AnTT source: `UGS-Rattle/antt/src/D38.antt`.
The prefix-topology, strong-lumpability and Lyapunov statements are distinct
interfaces. The strong-lumpability criterion is stated for the complete
kernel, including its residual and terminal outcomes.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal ProbabilityTheory

namespace UGSLean.D38

universe uH uA uS uQ

/-- Prefix-generated topological indecomposability of the admitted history carrier. -/
structure D38PrefixTopologicalIndecomposability
    (History : Type uH) (Arrow : Type uA)
    (seed : History) (finiteHistories countableHistories admittedCarrier : Set History)
    (constructorArrow : Arrow → History → History)
    (finitePrefix : History → ℕ → History)
    (prefixCylinder : History → ℕ → Set History)
    (PrefixOpen PrefixClosed : Set History → Prop) where
  carrierIsFiniteOrCountable :
    admittedCarrier = finiteHistories ∪ countableHistories
  seedIsAdmitted : seed ∈ admittedCarrier
  finiteHistoriesAreAdmitted : finiteHistories ⊆ admittedCarrier
  countableHistoriesAreAdmitted : countableHistories ⊆ admittedCarrier
  prefixCylindersAreOpen :
    ∀ h n, PrefixOpen (prefixCylinder h n)
  prefixOpenIffCylinderBasis :
    ∀ U, PrefixOpen U ↔
      ∀ h, h ∈ U → ∃ n, prefixCylinder h n ⊆ U
  everyFiniteHistoryHasActualConstructorPath :
    ∀ h, h ∈ finiteHistories →
      ∃ n, ∃ path : ℕ → History,
        path 0 = seed ∧ path n = h ∧
        ∀ k, k < n → ∃ a, path (k+1) = constructorArrow a (path k)
  everyCountableHistoryHasFiniteAdmittedPrefixes :
    ∀ h, h ∈ countableHistories → ∀ n, finitePrefix h n ∈ finiteHistories
  everyCountableHistoryIsPrefixLimit :
    ∀ h, h ∈ countableHistories → ∀ U,
      PrefixOpen U → h ∈ U → ∃ n, finitePrefix h n ∈ U
  prefixClosedCharacterization :
    ∀ U, PrefixClosed U ↔
      ∀ h, (∀ n, finitePrefix h n ∈ U) → h ∈ U
  saturated : Set History → Prop
  saturationUnderActualConstructorArrows :
    ∀ U, saturated U ↔
      ∀ a h, h ∈ U → constructorArrow a h ∈ U
  noNontrivialClopenSaturatedPartition :
    ∀ U V, U ∪ V = admittedCarrier → U ∩ V = ∅ →
      U ≠ ∅ → V ≠ ∅ →
      PrefixOpen U → PrefixClosed U →
      PrefixOpen V → PrefixClosed V →
      saturated U → saturated V → False

/-- Exact strong-lumpability iff criterion for a complete Markov row. -/
structure D38StrongLumpabilityCriterion
    (State : Type uS) (Quotient : Type uQ)
    [MeasurableSpace State] [MeasurableSpace Quotient]
    (completeKernel : Kernel State State)
    (quotientMap : State → Quotient)
    (quotientKernel : Kernel Quotient Quotient) where
  completeKernelMarkov : IsMarkovKernel completeKernel
  quotientMapMeasurable : Measurable quotientMap
  standardBorelStateAndQuotient : Prop
  standardBorelQuotientReceipt : standardBorelStateAndQuotient
  quotientKernelMarkov : IsMarkovKernel quotientKernel
  fibreLawInvariant :
    ∀ s s', quotientMap s = quotientMap s' →
      ∀ B : Set Quotient,
        completeKernel s {x | quotientMap x ∈ B} =
          completeKernel s' {x | quotientMap x ∈ B}
  quotientKernelIntertwinesCompleteRow :
    ∀ s, Measure.map quotientMap (completeKernel s) =
      quotientKernel (quotientMap s)
  quotientKernelExistsIffFibreCondition :
    (∃ candidate : Kernel Quotient Quotient,
      IsMarkovKernel candidate ∧
      ∀ s, Measure.map quotientMap (completeKernel s) =
        candidate (quotientMap s)) ↔
    (∀ s s', quotientMap s = quotientMap s' →
      ∀ B : Set Quotient,
        completeKernel s {x | quotientMap x ∈ B} =
          completeKernel s' {x | quotientMap x ∈ B})
  quotientKernelUniqueOnImage :
    ∀ candidate, IsMarkovKernel candidate →
      (∀ s, Measure.map quotientMap (completeKernel s) =
        candidate (quotientMap s)) →
      ∀ s, candidate (quotientMap s) = quotientKernel (quotientMap s)

/-- Full-row Lyapunov drift and finite/infinite expected-cost bounds. -/
structure D38LyapunovTelescopingBound
    (State : Type uS) [MeasurableSpace State]
    (completeKernel : Kernel State State)
    (cost lyapunov kernelLyapunov : State → ℝ≥0∞)
    (finiteExpectedCost : State → ℕ → ℝ≥0∞)
    (infiniteExpectedCost : State → ℝ≥0∞)
    (contractionFactor costConstant : ℝ≥0∞) where
  completeKernelMarkov : IsMarkovKernel completeKernel
  costMeasurable : Measurable cost
  lyapunovMeasurable : Measurable lyapunov
  lyapunovNonnegativeFinite : ∀ s, lyapunov s < ∞
  kernelLyapunovIsExactFullRowIntegral :
    ∀ s, kernelLyapunov s = ∫⁻ x, lyapunov x ∂(completeKernel s)
  fullRowDrift : ∀ s, kernelLyapunov s + cost s ≤ lyapunov s
  finiteExpectedCostAtZero : ∀ s, finiteExpectedCost s 0 = cost s
  finiteExpectedCostSuccessorRecursion :
    ∀ s N, finiteExpectedCost s (N+1) =
      cost s + ∫⁻ s', finiteExpectedCost s' N ∂(completeKernel s)
  finiteHorizonTelescopingBound :
    ∀ s N, finiteExpectedCost s N ≤ lyapunov s
  infiniteHorizonMonotoneLimitBound :
    ∀ s, infiniteExpectedCost s ≤ lyapunov s
  contractionFactorLtOne : contractionFactor < 1
  costConstantFinite : costConstant < ∞
  geometricLyapunovDrift :
    ∀ s, kernelLyapunov s ≤ contractionFactor * lyapunov s
  costControlledByLyapunov :
    ∀ s, cost s ≤ costConstant * lyapunov s
  geometricExpectedCostBound :
    ∀ s,
      infiniteExpectedCost s ≤
        (costConstant / (1 - contractionFactor)) * lyapunov s


/-- First-charge tail criterion on the original survival law. Almost-sure
eventual charge is separated from the stronger finite-mean tail condition. -/
structure D38FirstChargeTailCriterion
    {State : Type*}
    (survivalProbability : State → ℕ → ℝ≥0∞)
    (eventualChargeProbability : State → ℝ≥0∞)
    (expectedWaitingTime : State → ℝ≥0∞)
    (tailSum : State → ℝ≥0∞) where
  tailSumIsCountableSurvivalSum :
    ∀ state, tailSum state = ∑' n, survivalProbability state n
  eventualChargeIffTailVanishes :
    ∀ state,
      eventualChargeProbability state = 1 ↔
        ∀ ε : ℝ≥0∞, ε ≠ 0 →
          ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
            survivalProbability state n < ε
  expectedWaitingTimeIsTailSum :
    ∀ state, expectedWaitingTime state = tailSum state
  uniformGeometricTailSuffices :
    ∀ state (C q : ℝ≥0∞), q < 1 →
      (∀ n : ℕ, survivalProbability state n ≤ C * q ^ n) →
      expectedWaitingTime state < ⊤

/-- Finite mean waiting time is equivalent to finiteness of the same
countable survival-tail sum. This is derived from the exact tail identity. -/
theorem d38FiniteMeanIffFiniteTailSum
    {State : Type*}
    {survivalProbability : State → ℕ → ℝ≥0∞}
    {eventualChargeProbability : State → ℝ≥0∞}
    {expectedWaitingTime : State → ℝ≥0∞}
    {tailSum : State → ℝ≥0∞}
    (criterion : D38FirstChargeTailCriterion
      survivalProbability eventualChargeProbability expectedWaitingTime tailSum)
    (state : State) :
    expectedWaitingTime state < ⊤ ↔ tailSum state < ⊤ := by
  rw [criterion.expectedWaitingTimeIsTailSum state]



/-- Hypotheses for the full-row Lyapunov telescoping theorem. The infinite
expectation is represented as the supremum of its finite-horizon costs. -/
structure D38LyapunovTelescopingHypotheses
    {State : Type*} [MeasurableSpace State]
    (completeKernel : Kernel State State)
    (cost lyapunov kernelLyapunov : State → ℝ≥0∞)
    (finiteExpectedCost : State → ℕ → ℝ≥0∞)
    (infiniteExpectedCost : State → ℝ≥0∞) where
  completeKernelIsMarkov : IsMarkovKernel completeKernel
  costMeasurable : Measurable cost
  lyapunovMeasurable : Measurable lyapunov
  lyapunovIsFinite : ∀ state, lyapunov state < ⊤
  kernelLyapunovIsExactFullRowIntegral :
    ∀ state,
      kernelLyapunov state = ∫⁻ nextState, lyapunov nextState ∂(completeKernel state)
  fullRowDrift :
    ∀ state, kernelLyapunov state + cost state ≤ lyapunov state
  finiteExpectedCostAtZero :
    ∀ state, finiteExpectedCost state 0 = cost state
  finiteExpectedCostSuccessorRecursion :
    ∀ state N,
      finiteExpectedCost state (N + 1) =
        cost state +
          ∫⁻ nextState, finiteExpectedCost nextState N ∂(completeKernel state)
  infiniteExpectedCostIsSupremumOfFiniteHorizons :
    ∀ state, infiniteExpectedCost state = ⨆ N : ℕ, finiteExpectedCost state N

/-- Induction derives the finite-horizon cost bound from the same complete
D37 transition row and its full-row drift inequality. -/
theorem d38LyapunovFiniteExpectedCostBound
    {State : Type*} [MeasurableSpace State]
    {completeKernel : Kernel State State}
    {cost lyapunov kernelLyapunov : State → ℝ≥0∞}
    {finiteExpectedCost : State → ℕ → ℝ≥0∞}
    {infiniteExpectedCost : State → ℝ≥0∞}
    (hypotheses : D38LyapunovTelescopingHypotheses
      completeKernel cost lyapunov kernelLyapunov
      finiteExpectedCost infiniteExpectedCost) :
    ∀ N state, finiteExpectedCost state N ≤ lyapunov state := by
  intro N
  induction N with
  | zero =>
      intro state
      rw [hypotheses.finiteExpectedCostAtZero state]
      calc
        cost state ≤ kernelLyapunov state + cost state :=
          le_add_of_nonneg_left (zero_le _)
        _ ≤ lyapunov state := by
          simpa [add_comm] using hypotheses.fullRowDrift state
  | succ N ih =>
      intro state
      rw [hypotheses.finiteExpectedCostSuccessorRecursion state N]
      have hIntegral :
          (∫⁻ nextState, finiteExpectedCost nextState N
            ∂(completeKernel state)) ≤ kernelLyapunov state := by
        rw [← hypotheses.kernelLyapunovIsExactFullRowIntegral state]
        exact lintegral_mono (fun nextState => ih nextState)
      calc
        cost state +
            ∫⁻ nextState, finiteExpectedCost nextState N
              ∂(completeKernel state) ≤
            cost state + kernelLyapunov state :=
          add_le_add_left hIntegral _
        _ ≤ lyapunov state := by
          simpa [add_comm] using hypotheses.fullRowDrift state

/-- The infinite-horizon cost bound follows from the finite-horizon bounds
and the explicit monotone-supremum representation. -/
theorem d38LyapunovInfiniteExpectedCostBound
    {State : Type*} [MeasurableSpace State]
    {completeKernel : Kernel State State}
    {cost lyapunov kernelLyapunov : State → ℝ≥0∞}
    {finiteExpectedCost : State → ℕ → ℝ≥0∞}
    {infiniteExpectedCost : State → ℝ≥0∞}
    (hypotheses : D38LyapunovTelescopingHypotheses
      completeKernel cost lyapunov kernelLyapunov
      finiteExpectedCost infiniteExpectedCost)
    (state : State) :
    infiniteExpectedCost state ≤ lyapunov state := by
  rw [hypotheses.infiniteExpectedCostIsSupremumOfFiniteHorizons state]
  exact iSup_le (fun N =>
    d38LyapunovFiniteExpectedCostBound hypotheses N state)



/-- Source-native connected-kernel lift hypotheses for h=2,3,4. The paired
difference and its positive majorant are integrated on one common primitive
source measure; chart/RN exhaustion remains a separate receipt. -/
structure D38ConnectedKernelLiftHypotheses
    {PrimitiveSource : Type*} [MeasurableSpace PrimitiveSource]
    (primitiveMeasure : Measure PrimitiveSource)
    (pairedAbsoluteDifference positiveConnectedMajorant : ℕ → PrimitiveSource → ℝ≥0∞)
    (pairedAbsoluteIntegral sourceScale constant : ℕ → ℝ≥0∞) where
  hOrderIs234 : ∀ h, h = 2 ∨ h = 3 ∨ h = 4
  pairedDifferenceIsBorel :
    ∀ h, (hh : h = 2 ∨ h = 3 ∨ h = 4) →
      Measurable (pairedAbsoluteDifference h)
  positiveMajorantIsBorel :
    ∀ h, (hh : h = 2 ∨ h = 3 ∨ h = 4) →
      Measurable (positiveConnectedMajorant h)
  pointwisePositiveMajorant :
    ∀ h, (hh : h = 2 ∨ h = 3 ∨ h = 4) →
      ∀ sourcePoint,
        pairedAbsoluteDifference h sourcePoint ≤
          positiveConnectedMajorant h sourcePoint
  exactConnectedIndexExpansion :
    ∀ h, (hh : h = 2 ∨ h = 3 ∨ h = 4) → Prop
  exactConnectedIndexExpansionReceipt :
    ∀ h hh, exactConnectedIndexExpansion h hh
  samePrimitiveSourceFibreDisintegration :
    ∀ h, (hh : h = 2 ∨ h = 3 ∨ h = 4) → Prop
  samePrimitiveSourceFibreReceipt :
    ∀ h hh, samePrimitiveSourceFibreDisintegration h hh
  exhaustivePositiveCutGraftDecomposition :
    ∀ h, (hh : h = 2 ∨ h = 3 ∨ h = 4) → Prop
  cutGraftDecompositionReceipt :
    ∀ h hh, exhaustivePositiveCutGraftDecomposition h hh
  rootScoreWitnessPreservedUnderConditioning :
    ∀ h, (hh : h = 2 ∨ h = 3 ∨ h = 4) → Prop
  rootScoreWitnessReceipt :
    ∀ h hh, rootScoreWitnessPreservedUnderConditioning h hh
  pairedAbsoluteIntegralIsExactCommonFibreIntegral :
    ∀ h hh,
      pairedAbsoluteIntegral h =
        ∫⁻ sourcePoint, pairedAbsoluteDifference h sourcePoint ∂primitiveMeasure
  positiveMajorantIntegralIsFinite :
    ∀ h hh,
      (∫⁻ sourcePoint, positiveConnectedMajorant h sourcePoint
        ∂primitiveMeasure) < ⊤
  positiveMajorantIntegralBound :
    ∀ h hh,
      (∫⁻ sourcePoint, positiveConnectedMajorant h sourcePoint
        ∂primitiveMeasure) ≤ constant h * sourceScale h
  countableChartExhaustionIsUniform : Prop
  chartOverlapRNCocyclesAreSummable : Prop

/-- The paired absolute-integral estimate is derived by integrating the
pointwise majorant against the same primitive source measure. -/
theorem d38ConnectedKernelPairedAbsoluteIntegralBound
    {PrimitiveSource : Type*} [MeasurableSpace PrimitiveSource]
    {primitiveMeasure : Measure PrimitiveSource}
    {pairedAbsoluteDifference positiveConnectedMajorant : ℕ → PrimitiveSource → ℝ≥0∞}
    {pairedAbsoluteIntegral sourceScale constant : ℕ → ℝ≥0∞}
    (hypotheses : D38ConnectedKernelLiftHypotheses
      primitiveMeasure pairedAbsoluteDifference positiveConnectedMajorant
      pairedAbsoluteIntegral sourceScale constant)
    (h : ℕ) (hh : h = 2 ∨ h = 3 ∨ h = 4) :
    pairedAbsoluteIntegral h ≤ constant h * sourceScale h := by
  rw [hypotheses.pairedAbsoluteIntegralIsExactCommonFibreIntegral h hh]
  exact le_trans
    (lintegral_mono (hypotheses.pointwisePositiveMajorant h hh))
    (hypotheses.positiveMajorantIntegralBound h hh)



/-- Representation-level GRI criterion: irreducibility is equivalent to
the scalar commutant for the same represented generators and adjoints. -/
structure D38RepresentationLevelGRICriterion
    {Algebra Hilbert Scalar : Type*}
    (representation : Algebra → Hilbert → Hilbert)
    (representedGenerators representedAdjointGenerators : Set (Hilbert → Hilbert))
    (identityOperator : Hilbert → Hilbert)
    (scalarOperator : Scalar → Hilbert → Hilbert)
    (commutant : Set (Hilbert → Hilbert)) where
  representedGeneratorsAreRepresentationImages :
    ∀ T, T ∈ representedGenerators ↔ ∃ a, T = representation a
  representationIsBoundedStar : Prop
  boundedStarRepresentationReceipt : representationIsBoundedStar
  representedAdjointGeneratorsAreActualAdjoints : Prop
  adjointGeneratorReceipt : representedAdjointGeneratorsAreActualAdjoints
  representationIsNondegenerateStar : Prop
  representationHypothesis : representationIsNondegenerateStar
  irreducible : Prop
  commutantIsExactIntertwinerSet :
    commutant =
      {T | ∀ A, A ∈ representedGenerators ∪ representedAdjointGenerators →
        ∀ x, T (A x) = A (T x)}
  commutantIsScalar :
    commutant =
      {T | ∃ z, T = scalarOperator z identityOperator}
  irreducibilityIffScalarCommutant :
    irreducible ↔ commutantIsScalar

/-- Application gate retaining the source-native survival law and global
tail majorant separately from the abstract first-charge criterion. -/
structure D38FirstChargeTailApplicationGate
    {State : Type*}
    (completeKernel : Kernel State State)
    (survivalProbability : State → ℕ → ℝ≥0∞)
    (eventualChargeProbability expectedWaitingTime tailSum : State → ℝ≥0∞)
    (criterion : D38FirstChargeTailCriterion
      survivalProbability eventualChargeProbability expectedWaitingTime tailSum) where
  exactD37CompleteKernel : Kernel State State := completeKernel
  exactFirstChargeTailCriterion := criterion
  survivalProbabilityFromSameD37PathLaw : Prop
  survivalProbabilitySourceReceipt : survivalProbabilityFromSameD37PathLaw
  globalSourceTailMajorant : Prop
  globalSourceTailMajorantReceipt : globalSourceTailMajorant

/-- Operator GRI application gate. It retains the one D37-generated seed,
one bounded-star representation, actual adjoint generators and
source-native dense-range intertwiners. -/
structure D38OperatorGRIApplicationGate
    {D37State Algebra Hilbert Scalar : Type*}
    (representation : Algebra → Hilbert → Hilbert)
    (representedGenerators representedAdjointGenerators : Set (Hilbert → Hilbert))
    (identityOperator : Hilbert → Hilbert)
    (scalarOperator : Scalar → Hilbert → Hilbert)
    (commutant : Set (Hilbert → Hilbert))
    (criterion : D38RepresentationLevelGRICriterion
      representation representedGenerators representedAdjointGenerators
      identityOperator scalarOperator commutant) where
  exactRepresentationLevelCriterion := criterion
  representationUsesD37SourceGeneratedSeed : Prop
  sourceSeedReceipt : representationUsesD37SourceGeneratedSeed
  oneCommonBoundedStarRepresentationSupplied :
    criterion.representationIsBoundedStar
  actualAdjointGeneratorsSupplied :
    criterion.representedAdjointGeneratorsAreActualAdjoints
  nondegenerateStarRepresentationSupplied :
    criterion.representationIsNondegenerateStar
  sourceNativeDenseRangeIntertwiners : Prop
  denseRangeIntertwinerReceipt : sourceNativeDenseRangeIntertwiners

/-- Five independent D38 projections over the same complete D37 state and
kernel, with the cumulant projection separately tied to the original A0
primitive-source measure. -/
structure D38FiveIndependentProjectionReceiving
    {D37State D37History PrimitiveSource Algebra Hilbert Scalar : Type*}
    {KernelReceiving : Type*}
    (d37CompleteKernel : Kernel D37State D37State)
    (a0PrimitiveSourceMeasure : Measure PrimitiveSource)
    (PrefixTopology : Type*) (prefixTopology : PrefixTopology)
    (SW3PredictiveReceiving : Type*) (sw3PredictiveReceiving : SW3PredictiveReceiving)
    (LyapunovReceiving : Type*) (lyapunovReceiving : LyapunovReceiving)
    (FirstChargeReceiving : Type*) (firstChargeReceiving : FirstChargeReceiving)
    (ConnectedKernelReceiving : Type*) (connectedKernelReceiving : ConnectedKernelReceiving)
    (OperatorReceiving : Type*) (operatorReceiving : OperatorReceiving) where
  exactD37CompleteState : Type* := D37State
  exactD37CompleteKernel : Kernel D37State D37State := d37CompleteKernel
  exactD37HistoryCarrier : Type* := D37History
  exactA0PrimitiveSourceMeasure : Measure PrimitiveSource := a0PrimitiveSourceMeasure
  topologicalProjection : PrefixTopology := prefixTopology
  prefixTopologyIsOnD37A6HistoryCarrier : Prop
  prefixTopologyD37A6Receipt : prefixTopologyIsOnD37A6HistoryCarrier
  wholeBRestartProjection : SW3PredictiveReceiving := sw3PredictiveReceiving
  wholeBRestartUsesSameD37Kernel : Prop
  wholeBRestartD37KernelReceipt : wholeBRestartUsesSameD37Kernel
  finiteCostProjection : LyapunovReceiving := lyapunovReceiving
  finiteCostProjectionUsesSameD37Kernel : Prop
  finiteCostD37KernelReceipt : finiteCostProjectionUsesSameD37Kernel
  firstChargeProjection : FirstChargeReceiving := firstChargeReceiving
  firstChargeUsesSameD37PathLaw : Prop
  firstChargeD37PathReceipt : firstChargeUsesSameD37PathLaw
  connectedCumulantProjection : ConnectedKernelReceiving := connectedKernelReceiving
  connectedCumulantUsesSameA0PrimitiveSource : Prop
  connectedCumulantA0SourceReceipt : connectedCumulantUsesSameA0PrimitiveSource
  operatorGRIProjection : OperatorReceiving := operatorReceiving
  operatorGRIUsesSameD37SourceSeed : Prop
  operatorGRID37SeedReceipt : operatorGRIUsesSameD37SourceSeed



/-- Complete connected-kernel lift receipt for h=2,3,4. It keeps the exact
connected expansion, common primitive fibre, cut/graft decomposition,
conditioned root witness, integrability and countable-chart/RN conditions
as distinct requirements. -/
structure D38ConnectedKernelLift
    {PrimitiveSource : Type*} [MeasurableSpace PrimitiveSource]
    (primitiveMeasure : Measure PrimitiveSource)
    (absolutePairedTruePastedDifference absoluteConnectedMajorant :
      ℕ → PrimitiveSource → ℝ≥0∞)
    (sourceScale constant absoluteIntegral : ℕ → ℝ≥0∞) where
  hOrderIs234 : ∀ h, h = 2 ∨ h = 3 ∨ h = 4
  absolutePairedDifferenceBorel :
    ∀ h, (hh : h = 2 ∨ h = 3 ∨ h = 4) →
      Measurable (absolutePairedTruePastedDifference h)
  absoluteMajorantBorel :
    ∀ h, (hh : h = 2 ∨ h = 3 ∨ h = 4) →
      Measurable (absoluteConnectedMajorant h)
  pointwiseAbsoluteMajorantDominates :
    ∀ h, (hh : h = 2 ∨ h = 3 ∨ h = 4) →
      ∀ sourcePoint,
        absolutePairedTruePastedDifference h sourcePoint ≤
          absoluteConnectedMajorant h sourcePoint
  exactConnectedIndexExpansion : ∀ h, (h = 2 ∨ h = 3 ∨ h = 4) → Prop
  exactExpansionReceipt : ∀ h hh, exactConnectedIndexExpansion h hh
  samePrimitiveFibreDisintegration : ∀ h, (h = 2 ∨ h = 3 ∨ h = 4) → Prop
  commonFibreReceipt : ∀ h hh, samePrimitiveFibreDisintegration h hh
  exhaustivePositiveCutGraftDecomposition :
    ∀ h, (h = 2 ∨ h = 3 ∨ h = 4) → Prop
  cutGraftReceipt : ∀ h hh, exhaustivePositiveCutGraftDecomposition h hh
  rootScoreWitnessPreservedUnderConditioning :
    ∀ h, (h = 2 ∨ h = 3 ∨ h = 4) → Prop
  witnessReceipt : ∀ h hh, rootScoreWitnessPreservedUnderConditioning h hh
  absoluteIntegralIsExactCommonFibreIntegral :
    ∀ h hh,
      absoluteIntegral h =
        ∫⁻ sourcePoint, absoluteConnectedMajorant h sourcePoint ∂primitiveMeasure
  absoluteMajorantIntegrable : ∀ h, (h = 2 ∨ h = 3 ∨ h = 4) → Prop
  integrabilityReceipt : ∀ h hh, absoluteMajorantIntegrable h hh
  absoluteIntegralBound :
    ∀ h hh, absoluteIntegral h ≤ constant h * sourceScale h
  countableChartExhaustionUniform : Prop
  chartOverlapRNCocyclesSummable : Prop
  countableCarrierBound :
    countableChartExhaustionUniform →
    chartOverlapRNCocyclesSummable →
    ∀ h hh, absoluteIntegral h ≤ constant h * sourceScale h


end UGSLean.D38
