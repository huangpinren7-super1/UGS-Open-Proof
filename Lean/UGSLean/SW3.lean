import Mathlib
import Mathlib.Probability.Kernel.Basic
import UGSLean.D38
import UGSLean.D37Closure

/-!
# SW3 — whole-B complete kernel and minimal predictive quotient

AnTT source: `UGS-Rattle/antt/src/SW3.antt`.
The third-birth row remains its original subrow. The complete kernel retains
physical, no-birth, terminal, stopped and typed-residual destinations.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal ProbabilityTheory

namespace UGSLean.SW3

universe uP uZ uA uS uD uR uH uV uL uQ

/-- The third-birth sector is a subrow of the original parent-conditioned Q. -/
structure SW3WholeBThirdBirthSubrow
    (Parent : Type uP) (ThirdBirthFibre : Type uZ) (HistoryAtom : Type uA)
    [MeasurableSpace Parent] [MeasurableSpace ThirdBirthFibre]
    (conditionalQ : Kernel Parent ThirdBirthFibre)
    (sector : ThirdBirthFibre → ℕ)
    (historyOrResidualCell : Parent → ℕ → Set ThirdBirthFibre) where
  thirdBirthDomain : Parent → Set ThirdBirthFibre
  thirdBirthDomainMeasurable : ∀ parent, MeasurableSet (thirdBirthDomain parent)
  thirdBirthConditionalMass : Parent → ℝ≥0∞
  conditionalMassIsActualQRestriction :
    ∀ parent,
      thirdBirthConditionalMass parent =
        conditionalQ parent (thirdBirthDomain parent)
  fiveSectorPartition :
    ∀ parent point, point ∈ thirdBirthDomain parent ↔
      sector point = 0 ∨ sector point = 1 ∨ sector point = 2 ∨
      sector point = 3 ∨ sector point = 4
  sectorMeasurable : Measurable sector
  withinSectorCellMeasurable :
    ∀ parent index, MeasurableSet (historyOrResidualCell parent index)
  withinSectorCellsPairwiseDisjoint :
    ∀ i j, i ≠ j → ∀ parent point,
      point ∈ historyOrResidualCell parent i →
      point ∈ historyOrResidualCell parent j → False
  withinSectorCellsExhaustive :
    ∀ parent point, point ∈ thirdBirthDomain parent ↔
      ∃ index, point ∈ historyOrResidualCell parent index
  historyAtomKernel : Kernel Parent HistoryAtom
  residualAtomKernel : Kernel Parent HistoryAtom
  historyPlusResidualMassIsQMass :
    ∀ parent,
      historyAtomKernel parent Set.univ +
        residualAtomKernel parent Set.univ =
        thirdBirthConditionalMass parent
  thirdBirthMassNotReplacedByOne :
    ∀ parent,
      thirdBirthConditionalMass parent =
        conditionalQ parent (thirdBirthDomain parent)

/-- All physical successor fields must carry their own source receipts. -/
structure SW3PhysicalSuccessorReceipt
    (SourceState : Type uS) (NextParent : Type uP)
    (PrimitiveOwner : Type uA) (PointerFrontier : Type uV)
    (Root : Type uR) (Segment : Type uH) (COState : Type uL)
    (Suffix : Type uQ) where
  sourceState : SourceState
  nextParent : NextParent
  primitiveOwner : PrimitiveOwner
  pointerFrontier : PointerFrontier
  root : Root
  segment : Segment
  coState : COState
  restartParent : NextParent
  suffix : Suffix
  parentReceipt : SourceState → Option NextParent
  parentReceiptIsSourceBound : parentReceipt sourceState = some nextParent
  ownerReceipt : SourceState → Option PrimitiveOwner
  ownerReceiptIsSourceBound : ownerReceipt sourceState = some primitiveOwner
  pointerFrontierReceipt : SourceState → Option PointerFrontier
  pointerFrontierReceiptIsSourceBound :
    pointerFrontierReceipt sourceState = some pointerFrontier
  rootReceipt : SourceState → Option Root
  rootReceiptIsSourceBound : rootReceipt sourceState = some root
  segmentReceipt : SourceState → Option Segment
  segmentReceiptIsSourceBound : segmentReceipt sourceState = some segment
  coReceipt : SourceState → Option COState
  coReceiptIsSourceBound : coReceipt sourceState = some coState
  restartParentReceipt : SourceState → Option NextParent
  restartParentReceiptIsSourceBound :
    restartParentReceipt sourceState = some restartParent
  suffixReceipt : SourceState → Option Suffix
  suffixReceiptIsSourceBound : suffixReceipt sourceState = some suffix
  allPhysicalFieldsHaveReceipts :
    parentReceipt sourceState = some nextParent ∧
    ownerReceipt sourceState = some primitiveOwner ∧
    pointerFrontierReceipt sourceState = some pointerFrontier ∧
    rootReceipt sourceState = some root ∧
    segmentReceipt sourceState = some segment ∧
    coReceipt sourceState = some coState ∧
    restartParentReceipt sourceState = some restartParent ∧
    suffixReceipt sourceState = some suffix

/-- Whole-domain totalization into physical destinations or typed residuals. -/
structure SW3PhysicalResidualTotalization
    (CompleteState : Type uS) (Destination : Type uD)
    (PhysicalPayload : Type uR) (ResidualPayload : Type uH)
    [MeasurableSpace CompleteState] [MeasurableSpace Destination]
    (isPhysicalReceipt : CompleteState → Prop)
    (physicalMap : {s : CompleteState // isPhysicalReceipt s} → PhysicalPayload)
    (residualMap : CompleteState → ResidualPayload)
    (destinationOfPhysical : PhysicalPayload → Destination)
    (destinationOfResidual : ResidualPayload → Destination) where
  physicalReceiptDomain : Set CompleteState
  physicalReceiptDomainMeasurable : MeasurableSet physicalReceiptDomain
  physicalMapMeasurable : Measurable physicalMap
  residualMapMeasurable : Measurable residualMap
  physicalDestinationMeasurable : Measurable destinationOfPhysical
  residualDestinationMeasurable : Measurable destinationOfResidual
  completeDestinationMap : CompleteState → Destination
  completeDestinationMapMeasurable : Measurable completeDestinationMap
  completeMapIsPhysicalOnReceipt :
    ∀ s h, completeDestinationMap s = destinationOfPhysical (physicalMap ⟨s,h⟩)
  completeMapIsResidualOffReceipt :
    ∀ s, ¬ isPhysicalReceipt s →
      completeDestinationMap s = destinationOfResidual (residualMap s)

/-- One complete endogenous whole-B probability kernel and its physical restriction. -/
structure SW3WholeBCompleteKernel
    (CompleteState : Type uS) (Observation : Type uV)
    (PrimitiveMark : Type uZ) (Destination : Type uD)
    [MeasurableSpace CompleteState] [MeasurableSpace Observation]
    [MeasurableSpace PrimitiveMark] [MeasurableSpace Destination] where
  internalObservation : CompleteState → Observation
  internalObservationMeasurable : Measurable internalObservation
  primitiveEntrance : Kernel Observation PrimitiveMark
  primitiveEntranceMarkov : IsMarkovKernel primitiveEntrance
  completeBorelTransducer : CompleteState × PrimitiveMark → Destination
  completeBorelTransducerMeasurable : Measurable completeBorelTransducer
  completeKernel : Kernel CompleteState Destination
  completeKernelIsExactEntrancePushforward :
    ∀ state,
      completeKernel state =
        Measure.map (fun mark => completeBorelTransducer (state,mark))
          (primitiveEntrance (internalObservation state))
  completeKernelIsProbability : IsMarkovKernel completeKernel
  physicalDestinationSet : Set Destination
  physicalDestinationSetMeasurable : MeasurableSet physicalDestinationSet
  physicalSubkernel : CompleteState → Measure Destination
  physicalSubkernelMassAtMostOne :
    ∀ state, physicalSubkernel state Set.univ ≤ 1
  physicalSubkernelIsExactRestriction :
    ∀ state,
      physicalSubkernel state =
        Measure.restrict (completeKernel state) physicalDestinationSet
  completeRowKeepsResidualComplement :
    ∀ state, completeKernel state Set.univ = 1

/-- Encode the future law by the actual D37 countable path measure
generated from the same complete one-step kernel. The encoder is injective,
so the predictive signature cannot discard distinctions between path laws. -/
structure SW3D37FuturePathLawEncoding
    (CompleteState FuturePathLaw : Type*)
    [MeasurableSpace CompleteState] [MeasurableSpace FuturePathLaw]
    [MeasurableSpace (D37FinitePrefix CompleteState 0)]
    [MeasurableSpace (ℕ → CompleteState)]
    (completeKernel : Kernel CompleteState CompleteState)
    (completeKernelMarkov : IsMarkovKernel completeKernel)
    (futurePathLaw : CompleteState → FuturePathLaw) where
  endIndex : (n : ℕ) → D37PrefixEndIndex n
  lastStateMeasurable :
    (n : ℕ) → Measurable (d37PrefixLastState n (endIndex n))
  initialPrefix : CompleteState → D37FinitePrefix CompleteState 0
  initialPrefixMeasurable : Measurable initialPrefix
  futurePathLawEncoder : Measure (ℕ → CompleteState) → FuturePathLaw
  futurePathLawEncoderInjective : Function.Injective futurePathLawEncoder
  futurePathLawGeneratedByCompleteKernel :
    ∀ state,
      futurePathLaw state =
        letI : IsMarkovKernel completeKernel := completeKernelMarkov
        futurePathLawEncoder
          (d37CountablePathKernel endIndex lastStateMeasurable
            completeKernel 0 (initialPrefix state))

/-- Minimal predictive signature contains current observables and the full future law. -/
structure SW3MinimalPredictiveQuotient
    (CompleteState : Type uS) (RequiredPhysicalObservable : Type uR)
    (FuturePathLaw : Type uL) (PredictiveCarrier : Type uQ)
    [MeasurableSpace CompleteState]
    [MeasurableSpace RequiredPhysicalObservable]
    [MeasurableSpace FuturePathLaw] [MeasurableSpace PredictiveCarrier]
    (completeKernel : Kernel CompleteState CompleteState)
    (futurePathLaw : CompleteState → FuturePathLaw)
    (physicalObservable : CompleteState → RequiredPhysicalObservable)
    (predictiveSignature : CompleteState → PredictiveCarrier) where
  completeKernelMarkov : IsMarkovKernel completeKernel
  futurePathLawMeasurable : Measurable futurePathLaw
  futurePathLawGeneration :
    SW3D37FuturePathLawEncoding CompleteState FuturePathLaw
      completeKernel completeKernelMarkov futurePathLaw
  currentPhysicalObservableMeasurable : Measurable physicalObservable
  predictiveSignatureMeasurable : Measurable predictiveSignature
  signatureFirstComponent : CompleteState → RequiredPhysicalObservable
  signatureFirstComponentIsExactObservable :
    signatureFirstComponent = physicalObservable
  signatureFutureLawComponent : CompleteState → FuturePathLaw
  signatureFutureLawIsExact : signatureFutureLawComponent = futurePathLaw
  predictiveEquivalence : CompleteState → CompleteState → Prop
  predictiveEquivalenceIsBorel :
    MeasurableSet {pair : CompleteState × CompleteState |
      predictiveEquivalence pair.1 pair.2}
  predictiveEquivalenceReflexive : ∀ state, predictiveEquivalence state state
  predictiveEquivalenceSymmetric :
    ∀ left right, predictiveEquivalence left right →
      predictiveEquivalence right left
  predictiveEquivalenceTransitive :
    ∀ left middle right,
      predictiveEquivalence left middle →
      predictiveEquivalence middle right →
      predictiveEquivalence left right
  predictiveCarrierAmbientStandardBorel : StandardBorelSpace PredictiveCarrier
  projectedKernel : Kernel PredictiveCarrier PredictiveCarrier
  projectedKernelMarkov : IsMarkovKernel projectedKernel
  strongLumpability :
    ∀ state,
      Measure.map predictiveSignature (completeKernel state) =
        projectedKernel (predictiveSignature state)


/-- D38 receiving of the same SW3 minimal predictive quotient and complete
kernel, without changing the quotient map or transition law. -/
structure SW3D38StrongLumpabilityReceiving
    (CompleteState : Type uS) (RequiredPhysicalObservable : Type uR)
    (FuturePathLaw : Type uL) (PredictiveCarrier : Type uQ)
    [MeasurableSpace CompleteState]
    [MeasurableSpace RequiredPhysicalObservable]
    [MeasurableSpace FuturePathLaw] [MeasurableSpace PredictiveCarrier]
    (completeKernel : Kernel CompleteState CompleteState)
    (futurePathLaw : CompleteState → FuturePathLaw)
    (physicalObservable : CompleteState → RequiredPhysicalObservable)
    (predictiveSignature : CompleteState → PredictiveCarrier)
    (quotient : SW3MinimalPredictiveQuotient CompleteState
      RequiredPhysicalObservable FuturePathLaw PredictiveCarrier
      completeKernel futurePathLaw physicalObservable predictiveSignature) where
  d38Criterion : UGSLean.D38.D38StrongLumpabilityCriterion
    CompleteState PredictiveCarrier completeKernel predictiveSignature
    quotient.projectedKernel
  criterionUsesSameCompleteKernel :
    d38Criterion.completeKernel = completeKernel
  criterionUsesSamePredictiveSignature :
    d38Criterion.quotientMap = predictiveSignature
  criterionUsesSameProjectedKernel :
    d38Criterion.quotientKernel = quotient.projectedKernel


/-- D38's whole-B receiving of the exact SW3 minimal predictive quotient.
This bridge lives beside SW3 to preserve the acyclic Lean dependency:
D38 supplies the criterion, while SW3 supplies the quotient receipt. -/
structure D38WholeBMinimalPredictiveQuotientReceiving
    {CompleteState RequiredPhysicalObservable FuturePathLaw PredictiveCarrier : Type*}
    [MeasurableSpace CompleteState]
    [MeasurableSpace RequiredPhysicalObservable]
    [MeasurableSpace FuturePathLaw] [MeasurableSpace PredictiveCarrier]
    (completeKernel : Kernel CompleteState CompleteState)
    (futurePathLaw : CompleteState → FuturePathLaw)
    (physicalObservable : CompleteState → RequiredPhysicalObservable)
    (predictiveSignature : CompleteState → PredictiveCarrier)
    (wholeBScope sw1AdmittedCCEUniverse : Set CompleteState)
    (sw3Receipt : SW3MinimalPredictiveQuotient
      CompleteState RequiredPhysicalObservable FuturePathLaw PredictiveCarrier
      completeKernel futurePathLaw physicalObservable predictiveSignature) where
  wholeBScopeIsExactSW1AdmittedCCEUniverse :
    wholeBScope = sw1AdmittedCCEUniverse
  exactD37CompleteKernel : Kernel CompleteState CompleteState := completeKernel
  exactSW3MinimalPredictiveQuotient := sw3Receipt
  predictiveSignatureIsMeasurable : Measurable predictiveSignature :=
    sw3Receipt.predictiveSignatureMeasurable
  predictiveCarrierIsStandardBorel :
    StandardBorelSpace PredictiveCarrier :=
      sw3Receipt.predictiveCarrierAmbientStandardBorel
  projectedKernel : Kernel PredictiveCarrier PredictiveCarrier :=
    sw3Receipt.projectedKernel
  projectedKernelIsMarkov : IsMarkovKernel projectedKernel :=
    sw3Receipt.projectedKernelMarkov
  exactWholeBStrongLumpability :
    ∀ state,
      Measure.map predictiveSignature (completeKernel state) =
        projectedKernel (predictiveSignature state) :=
    sw3Receipt.strongLumpability
  minimalityAgainstEveryContinuationSufficientRelation :
    ∀ left right,
      sw3Receipt.anyContinuationSufficientRelation left right →
        predictiveSignature left = predictiveSignature right :=
    sw3Receipt.continuationSufficiencyImpliesSignatureEquality
  scopeIsExactSW1AdmittedCCEUniverse :=
    wholeBScopeIsExactSW1AdmittedCCEUniverse


end UGSLean.SW3
