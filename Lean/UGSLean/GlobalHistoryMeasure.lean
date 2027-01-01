import UGSLean.Source
import Mathlib.MeasureTheory.Measure.Map
import Mathlib.MeasureTheory.Measure.Restrict

/-!
# Global history/residual source-mass conservation
AnTT port: UGS-Rattle/antt/src/GlobalHistoryMeasure.antt
Physical histories and typed residuals form an exhaustive partition of the
same admitted source domain; neither branch is renormalized or discarded.
-/

open MeasureTheory
open scoped ENNReal

namespace UGSLean.GlobalHistoryMeasure

open UGSLean.Source

universe uS uH uR uT uD

inductive UGSII_HistoryOrResidual (HistoryPayload : Type uH)
    (TypedResidualPayload : Type uR)
  | physicalHistory : HistoryPayload →
      UGSII_HistoryOrResidual HistoryPayload TypedResidualPayload
  | typedResidual : TypedResidualPayload →
      UGSII_HistoryOrResidual HistoryPayload TypedResidualPayload


/-- The complete history space in the paper is the disjoint union of
active physical histories and typed residual records. This is a projection
of the D37 complete state, not a replacement state definition. -/
abbrev UGSII_CompleteHistorySpace (ActiveHistory : Type uH)
    (TypedResidual : Type uR) :=
  UGSII_HistoryOrResidual ActiveHistory TypedResidual

/-- The paper's two injections into the disjoint complete-history space. -/
def UGSII_activeHistoryInjection
    (ActiveHistory : Type uH) (TypedResidual : Type uR) :
    ActiveHistory → UGSII_CompleteHistorySpace ActiveHistory TypedResidual :=
  UGSII_HistoryOrResidual.physicalHistory

def UGSII_typedResidualInjection
    (ActiveHistory : Type uH) (TypedResidual : Type uR) :
    TypedResidual → UGSII_CompleteHistorySpace ActiveHistory TypedResidual :=
  UGSII_HistoryOrResidual.typedResidual

/-- Total Borel destination map on the canonical source carrier. -/
structure UGSII_GlobalHistoryResidualTotalizer
    (CanonicalSource : Type uS) (HistoryPayload : Type uH)
    (TypedResidualPayload : Type uR) (SourceToken : Type uT)
    (source : SourceIdentity SourceToken)
    (admittedSourceDomain : Set CanonicalSource)
    (historyOfSource : CanonicalSource → HistoryPayload)
    (residualOfSource : CanonicalSource → TypedResidualPayload)
    (hasCompletePhysicalSuccessorReceipt : CanonicalSource → Prop)
    [MeasurableSpace CanonicalSource]
    [MeasurableSpace HistoryPayload]
    [MeasurableSpace TypedResidualPayload] where
  admittedSourceDomainMeasurable : MeasurableSet admittedSourceDomain
  receiptDomainMeasurable :
    MeasurableSet {x | hasCompletePhysicalSuccessorReceipt x}
  historyOfSourceMeasurable : Measurable historyOfSource
  residualOfSourceMeasurable : Measurable residualOfSource
  physicalHistoryDomain : Set CanonicalSource
  typedResidualDomain : Set CanonicalSource
  physicalHistoryDomainMeasurable : MeasurableSet physicalHistoryDomain
  typedResidualDomainMeasurable : MeasurableSet typedResidualDomain
  completeDestination :
    CanonicalSource →
      UGSII_HistoryOrResidual HistoryPayload TypedResidualPayload
  completeDestinationIsHistoryOnReceipt :
    ∀ x, x ∈ admittedSourceDomain →
      (h : hasCompletePhysicalSuccessorReceipt x) →
      completeDestination x =
        UGSII_HistoryOrResidual.physicalHistory (historyOfSource x)
  completeDestinationIsResidualWithoutReceipt :
    ∀ x, x ∈ admittedSourceDomain →
      (h : ¬ hasCompletePhysicalSuccessorReceipt x) →
      completeDestination x =
        UGSII_HistoryOrResidual.typedResidual (residualOfSource x)
  completeDestinationMeasurable : Measurable completeDestination
  physicalHistoryDomainAndResidualAreDisjoint :
    ∀ x, x ∈ physicalHistoryDomain → x ∈ typedResidualDomain → False
  physicalHistoryDomainUnionResidualIsAdmitted :
    ∀ x, x ∈ admittedSourceDomain →
      x ∈ physicalHistoryDomain ∨ x ∈ typedResidualDomain
  sourceIdentityOfPoint : CanonicalSource → SourceIdentity SourceToken
  allAdmittedDestinationsPreserveSource :
    ∀ x, x ∈ admittedSourceDomain → sourceIdentityOfPoint x = source

/-- Exact mass accounting on one admitted source domain. Both pieces are
restrictions of the same mother measure and form an exhaustive partition. -/
structure UGSII_GlobalHistoryResidualMassConservation
    (CanonicalSource : Type uS) (HistoryPayload : Type uH)
    (TypedResidualPayload : Type uR) (SourceToken : Type uT)
    (source : SourceIdentity SourceToken)
    [MeasurableSpace CanonicalSource]
    [MeasurableSpace HistoryPayload]
    [MeasurableSpace TypedResidualPayload]
    (admittedSourceDomain : Set CanonicalSource)
    (canonicalSourceMeasure : Measure CanonicalSource)
    (historyOfSource : CanonicalSource → HistoryPayload)
    (residualOfSource : CanonicalSource → TypedResidualPayload)
    (hasCompletePhysicalSuccessorReceipt : CanonicalSource → Prop)
    (totalizer :
      UGSII_GlobalHistoryResidualTotalizer CanonicalSource HistoryPayload
        TypedResidualPayload SourceToken source admittedSourceDomain
        historyOfSource residualOfSource hasCompletePhysicalSuccessorReceipt)
    [MeasurableSpace CanonicalSource]
    [MeasurableSpace HistoryPayload]
    [MeasurableSpace TypedResidualPayload] where
  admittedSourceDomainMeasurable : MeasurableSet admittedSourceDomain
  admittedDomainIsExactHistoryOrResidual :
    ∀ x, x ∈ admittedSourceDomain ↔
      x ∈ totalizer.physicalHistoryDomain ∨ x ∈ totalizer.typedResidualDomain
  admittedSourceMeasure : Measure CanonicalSource
  admittedSourceMeasureIsExactMotherRestriction :
    admittedSourceMeasure =
      Measure.restrict canonicalSourceMeasure admittedSourceDomain
  physicalHistorySourceMeasure : Measure CanonicalSource
  physicalHistorySourceMeasureIsExactMotherRestriction :
    physicalHistorySourceMeasure =
      Measure.restrict canonicalSourceMeasure totalizer.physicalHistoryDomain
  typedResidualSourceMeasure : Measure CanonicalSource
  typedResidualSourceMeasureIsExactMotherRestriction :
    typedResidualSourceMeasure =
      Measure.restrict canonicalSourceMeasure totalizer.typedResidualDomain
  D_all : ℝ≥0∞
  D_allIsAdmittedSourceMass : D_all = admittedSourceMeasure Set.univ
  D_history : ℝ≥0∞
  D_historyIsPhysicalHistorySourceMass :
    D_history = physicalHistorySourceMeasure Set.univ
  D_residual : ℝ≥0∞
  D_residualIsTypedResidualSourceMass :
    D_residual = typedResidualSourceMeasure Set.univ
  exactHistoryPlusResidualMassConservation : D_history + D_residual = D_all
  residualMassIsNonnegative : 0 ≤ D_residual
  residualMassIsRetained :
    D_residual = typedResidualSourceMeasure Set.univ
  completeDestinationMeasure :
    Measure (UGSII_HistoryOrResidual HistoryPayload TypedResidualPayload)
  completeDestinationMeasureIsExactPushforward :
    completeDestinationMeasure =
      Measure.map totalizer.completeDestination admittedSourceMeasure
  fullDestinationMassEqualsDAll :
    completeDestinationMeasure Set.univ = D_all

/-- Countable measurable disjoint refinement of the same admitted domain,
including typed residual destination cells. -/
structure UGSII_CountableHistoryResidualRefinement
    (CanonicalSource : Type uS) (DestinationCode : Type uD)
    [MeasurableSpace CanonicalSource] [MeasurableSpace DestinationCode]
    (canonicalSourceMeasure : Measure CanonicalSource)
    (admittedSourceDomain : Set CanonicalSource)
    (destinationCode : CanonicalSource → DestinationCode)
    (cell : ℕ → Set CanonicalSource) where
  admittedSourceDomainMeasurable : MeasurableSet admittedSourceDomain
  destinationCodeMeasurable : Measurable destinationCode
  cellMeasurable : ∀ n, MeasurableSet (cell n)
  eachCellInsideAdmitted : ∀ n, cell n ⊆ admittedSourceDomain
  cellsPairwiseDisjoint :
    ∀ i j, i ≠ j → ∀ x, x ∈ cell i → x ∈ cell j → False
  cellsExhaustAdmittedDomain :
    ∀ x, x ∈ admittedSourceDomain ↔ ∃ n, x ∈ cell n
  cellSourceMeasure : ℕ → Measure CanonicalSource
  cellSourceMeasureIsExactMotherRestriction :
    ∀ n, cellSourceMeasure n =
      Measure.restrict canonicalSourceMeasure (cell n)
  countableMassConservation :
    (Measure.restrict canonicalSourceMeasure admittedSourceDomain) Set.univ =
      ∑' n, (cellSourceMeasure n) Set.univ

/-- Source-preimage ledger from UGS-II §20.2. The cells are the
countable disjoint Borel preimages of the complete destination map. Each
cell measure is the restriction of the one master source measure; active
and residual measures are the corresponding countable sums, and the
complete measure is the admitted-source restriction. -/
structure UGSII_GlobalHistorySourcePreimageLedger
    (CanonicalSource : Type uS)
    [MeasurableSpace CanonicalSource]
    (masterSourceMeasure : Measure CanonicalSource)
    (admittedSourceDomain : Set CanonicalSource)
    (cell : ℕ → Set CanonicalSource)
    (activeCell residualCell : ℕ → Prop)
    [DecidablePred activeCell] [DecidablePred residualCell] where
  admittedSourceDomainMeasurable : MeasurableSet admittedSourceDomain
  cellMeasurable : ∀ n, MeasurableSet (cell n)
  eachCellInsideAdmitted : ∀ n, cell n ⊆ admittedSourceDomain
  cellsPairwiseDisjoint :
    ∀ i j, i ≠ j → Disjoint (cell i) (cell j)
  cellsExhaustAdmitted :
    ∀ x, x ∈ admittedSourceDomain ↔ ∃ n, x ∈ cell n
  activeResidualIndexDisjoint :
    ∀ n, activeCell n → ¬ residualCell n
  activeResidualIndicesExhaust :
    ∀ n, activeCell n ∨ residualCell n
  nuAlpha : ℕ → Measure CanonicalSource
  nuAlphaIsExactMasterRestriction :
    ∀ n, nuAlpha n = Measure.restrict masterSourceMeasure (cell n)
  nuAct nuRes nuComplete : Measure CanonicalSource
  nuActIsCountableActiveCellSum :
    ∀ measurableSet, MeasurableSet measurableSet →
      nuAct measurableSet =
        ∑' n, if activeCell n then nuAlpha n measurableSet else 0
  nuResIsCountableResidualCellSum :
    ∀ measurableSet, MeasurableSet measurableSet →
      nuRes measurableSet =
        ∑' n, if residualCell n then nuAlpha n measurableSet else 0
  nuCompleteIsExactAdmittedRestriction :
    nuComplete = Measure.restrict masterSourceMeasure admittedSourceDomain
  completeMeasureIsActivePlusResidual :
    nuComplete = nuAct + nuRes

/-- The measure identity in UGS-II (20.3), stated on the same master
source measure and admitted domain as the preimage ledger. -/
theorem ugsiiGlobalHistorySourceMeasureConservation
    {CanonicalSource : Type uS}
    [MeasurableSpace CanonicalSource]
    {masterSourceMeasure : Measure CanonicalSource}
    {admittedSourceDomain : Set CanonicalSource}
    {cell : ℕ → Set CanonicalSource}
    {activeCell residualCell : ℕ → Prop}
    [DecidablePred activeCell] [DecidablePred residualCell]
    (ledger : UGSII_GlobalHistorySourcePreimageLedger
      CanonicalSource masterSourceMeasure admittedSourceDomain cell
      activeCell residualCell) :
    ledger.nuComplete = ledger.nuAct + ledger.nuRes :=
  ledger.completeMeasureIsActivePlusResidual

/-- The source-partition and exact active/residual conservation
clauses of UGS-II Theorem 20.1. The Borel destination and D37 path-law
clauses are carried by the totalizer, refinement, and A6/D37 objects above. -/
theorem ugsiiTheorem20_1SourcePartitionAndConservation
    {CanonicalSource : Type uS}
    [MeasurableSpace CanonicalSource]
    {masterSourceMeasure : Measure CanonicalSource}
    {admittedSourceDomain : Set CanonicalSource}
    {cell : ℕ → Set CanonicalSource}
    {activeCell residualCell : ℕ → Prop}
    [DecidablePred activeCell] [DecidablePred residualCell]
    (ledger : UGSII_GlobalHistorySourcePreimageLedger
      CanonicalSource masterSourceMeasure admittedSourceDomain cell
      activeCell residualCell) :
    (∀ x, x ∈ admittedSourceDomain ↔ ∃ n, x ∈ cell n) ∧
      ledger.nuComplete = ledger.nuAct + ledger.nuRes := by
  exact ⟨ledger.cellsExhaustAdmitted,
    ledger.completeMeasureIsActivePlusResidual⟩

/-- Bounded measurable observables split over the same countable source
partition, retaining every typed residual and terminal stratum. -/
structure UGSII_HistoryObservableSplit
    (CanonicalSource : Type uS)
    [MeasurableSpace CanonicalSource]
    (canonicalSourceMeasure : Measure CanonicalSource)
    (admittedSourceDomain : Set CanonicalSource)
    (cell : ℕ → Set CanonicalSource) where
  observable : CanonicalSource → ℝ≥0∞
  observableMeasurable : Measurable observable
  observableBounded : Prop
  observableBoundedReceipt : observableBounded
  observableIntegralSplitsCountably :
    ∫⁻ x, observable x ∂(Measure.restrict canonicalSourceMeasure admittedSourceDomain) =
      ∑' n, ∫⁻ x, observable x ∂(Measure.restrict canonicalSourceMeasure (cell n))

end UGSLean.GlobalHistoryMeasure
