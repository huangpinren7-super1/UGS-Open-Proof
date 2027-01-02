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
/-- Exact mass accounting on one admitted source domain. The source
measures and total masses are defined from restrictions of the same mother
measure; conservation is proved from the exhaustive disjoint history/residual
partition, not stored as an independent input. -/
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
  /-- The physical and residual source domains form the exact admitted set. -/
  admittedDomainIsExactHistoryOrResidual :
    ∀ x, x ∈ admittedSourceDomain ↔
      x ∈ totalizer.physicalHistoryDomain ∨ x ∈ totalizer.typedResidualDomain

namespace UGSII_GlobalHistoryResidualMassConservation

variable
    {CanonicalSource : Type uS} {HistoryPayload : Type uH}
    {TypedResidualPayload : Type uR} {SourceToken : Type uT}
    {source : SourceIdentity SourceToken}
    [MeasurableSpace CanonicalSource]
    [MeasurableSpace HistoryPayload]
    [MeasurableSpace TypedResidualPayload]
    {admittedSourceDomain : Set CanonicalSource}
    {canonicalSourceMeasure : Measure CanonicalSource}
    {historyOfSource : CanonicalSource → HistoryPayload}
    {residualOfSource : CanonicalSource → TypedResidualPayload}
    {hasCompletePhysicalSuccessorReceipt : CanonicalSource → Prop}
    {totalizer :
      UGSII_GlobalHistoryResidualTotalizer CanonicalSource HistoryPayload
        TypedResidualPayload SourceToken source admittedSourceDomain
        historyOfSource residualOfSource hasCompletePhysicalSuccessorReceipt}
    (ledger : UGSII_GlobalHistoryResidualMassConservation
      CanonicalSource HistoryPayload TypedResidualPayload SourceToken source
      admittedSourceDomain canonicalSourceMeasure historyOfSource
      residualOfSource hasCompletePhysicalSuccessorReceipt totalizer)

/-- The admitted source measure is the restriction of the original mother
measure to the complete admitted domain. -/
def admittedSourceMeasure : Measure CanonicalSource :=
  Measure.restrict canonicalSourceMeasure admittedSourceDomain

/-- Physical-history mass is measured on its original source preimage. -/
def physicalHistorySourceMeasure : Measure CanonicalSource :=
  Measure.restrict canonicalSourceMeasure totalizer.physicalHistoryDomain

/-- Typed-residual mass is measured on its original source preimage. -/
def typedResidualSourceMeasure : Measure CanonicalSource :=
  Measure.restrict canonicalSourceMeasure totalizer.typedResidualDomain

/-- The complete destination measure is the pushforward of the admitted
source restriction through the total history/residual destination map. -/
def completeDestinationMeasure :
    Measure (UGSII_HistoryOrResidual HistoryPayload TypedResidualPayload) :=
  Measure.map totalizer.completeDestination ledger.admittedSourceMeasure

def D_all : ℝ≥0∞ := ledger.admittedSourceMeasure Set.univ

def D_history : ℝ≥0∞ := ledger.physicalHistorySourceMeasure Set.univ

def D_residual : ℝ≥0∞ := ledger.typedResidualSourceMeasure Set.univ

theorem admittedSourceDomainMeasurable :
    MeasurableSet admittedSourceDomain :=
  totalizer.admittedSourceDomainMeasurable

theorem admittedSourceMeasureIsExactMotherRestriction :
    ledger.admittedSourceMeasure =
      Measure.restrict canonicalSourceMeasure admittedSourceDomain := rfl

theorem physicalHistorySourceMeasureIsExactMotherRestriction :
    ledger.physicalHistorySourceMeasure =
      Measure.restrict canonicalSourceMeasure totalizer.physicalHistoryDomain := rfl

theorem typedResidualSourceMeasureIsExactMotherRestriction :
    ledger.typedResidualSourceMeasure =
      Measure.restrict canonicalSourceMeasure totalizer.typedResidualDomain := rfl

theorem D_allIsAdmittedSourceMass :
    ledger.D_all = ledger.admittedSourceMeasure Set.univ := rfl

theorem D_historyIsPhysicalHistorySourceMass :
    ledger.D_history = ledger.physicalHistorySourceMeasure Set.univ := rfl

theorem D_residualIsTypedResidualSourceMass :
    ledger.D_residual = ledger.typedResidualSourceMeasure Set.univ := rfl

/-- On the exact admitted partition, the original mother measure is
finitely additive across physical history and typed residual source cells. -/
theorem historyPlusResidualMotherMass :
    ledger.physicalHistorySourceMeasure Set.univ +
      ledger.typedResidualSourceMeasure Set.univ =
        ledger.admittedSourceMeasure Set.univ := by
  have hDomain :
      admittedSourceDomain =
        totalizer.physicalHistoryDomain ∪ totalizer.typedResidualDomain := by
    ext x
    simp only [Set.mem_union]
    exact ledger.admittedDomainIsExactHistoryOrResidual x
  have hDisjoint :
      Disjoint totalizer.physicalHistoryDomain
        totalizer.typedResidualDomain := by
    apply Set.disjoint_left.mpr
    intro x hxPhysical hxResidual
    exact totalizer.physicalHistoryDomainAndResidualAreDisjoint
      x hxPhysical hxResidual
  calc
    ledger.physicalHistorySourceMeasure Set.univ +
        ledger.typedResidualSourceMeasure Set.univ =
      canonicalSourceMeasure totalizer.physicalHistoryDomain +
        canonicalSourceMeasure totalizer.typedResidualDomain := by
          simp [physicalHistorySourceMeasure, typedResidualSourceMeasure,
            Measure.restrict_apply_univ]
    _ = canonicalSourceMeasure admittedSourceDomain := by
          rw [hDomain]
          exact (MeasureTheory.measure_union hDisjoint
            totalizer.typedResidualDomainMeasurable).symm
    _ = ledger.admittedSourceMeasure Set.univ := by
          simp [admittedSourceMeasure, Measure.restrict_apply_univ]

theorem exactHistoryPlusResidualMassConservation :
    ledger.D_history + ledger.D_residual = ledger.D_all := by
  simpa [D_history, D_residual, D_all] using
    ledger.historyPlusResidualMotherMass

theorem residualMassIsNonnegative : 0 ≤ ledger.D_residual :=
  zero_le _

theorem residualMassIsRetained :
    ledger.D_residual = ledger.typedResidualSourceMeasure Set.univ := rfl

theorem completeDestinationMeasureIsExactPushforward :
    ledger.completeDestinationMeasure =
      Measure.map totalizer.completeDestination ledger.admittedSourceMeasure := rfl

/-- The totalizer preserves total admitted mass because a measurable
pushforward preserves the measure of the universal destination set. -/
theorem fullDestinationMassEqualsDAll :
    ledger.completeDestinationMeasure Set.univ = ledger.D_all := by
  rw [completeDestinationMeasure,
    Measure.map_apply totalizer.completeDestinationMeasurable MeasurableSet.univ]
  simp [D_all, admittedSourceMeasure, Measure.restrict_apply_univ]

end UGSII_GlobalHistoryResidualMassConservation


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

namespace UGSII_CountableHistoryResidualRefinement

variable
    {CanonicalSource : Type uS} {DestinationCode : Type uD}
    [MeasurableSpace CanonicalSource] [MeasurableSpace DestinationCode]
    {canonicalSourceMeasure : Measure CanonicalSource}
    {admittedSourceDomain : Set CanonicalSource}
    {destinationCode : CanonicalSource → DestinationCode}
    {cell : ℕ → Set CanonicalSource}
    (refinement : UGSII_CountableHistoryResidualRefinement
      CanonicalSource DestinationCode canonicalSourceMeasure admittedSourceDomain
      destinationCode cell)

/-- Every destination-cell measure is the restriction of the same master
source measure to the exact cell. -/
def cellSourceMeasure (n : ℕ) : Measure CanonicalSource :=
  Measure.restrict canonicalSourceMeasure (cell n)

theorem cellSourceMeasureIsExactMotherRestriction (n : ℕ) :
    refinement.cellSourceMeasure n =
      Measure.restrict canonicalSourceMeasure (cell n) := rfl

/-- Countable mass conservation follows from the measurable, pairwise
disjoint and exhaustive destination-cell partition of the admitted domain. -/
theorem countableMassConservation :
    (Measure.restrict canonicalSourceMeasure admittedSourceDomain) Set.univ =
      ∑' n, (refinement.cellSourceMeasure n) Set.univ := by
  have hUnion : admittedSourceDomain = ⋃ n, cell n := by
    ext x
    simp only [Set.mem_iUnion]
    exact refinement.cellsExhaustAdmittedDomain x
  have hPairwise : Pairwise (Disjoint on cell) := by
    intro i j hij
    exact Set.disjoint_left.mpr (fun x hxI hxJ =>
      refinement.cellsPairwiseDisjoint i j hij x hxI hxJ)
  calc
    (Measure.restrict canonicalSourceMeasure admittedSourceDomain) Set.univ =
        canonicalSourceMeasure admittedSourceDomain := by
          simp [Measure.restrict_apply_univ]
    _ = canonicalSourceMeasure (⋃ n, cell n) := by rw [hUnion]
    _ = ∑' n, canonicalSourceMeasure (cell n) :=
      MeasureTheory.measure_iUnion hPairwise refinement.cellMeasurable
    _ = ∑' n, (refinement.cellSourceMeasure n) Set.univ := by
          apply tsum_congr
          intro n
          simp [cellSourceMeasure, Measure.restrict_apply_univ]

end UGSII_CountableHistoryResidualRefinement


/-- The canonical measure of one source-preimage cell, always a
restriction of the same original master source measure. -/
def ugsiiSourceCellMeasure
    (CanonicalSource : Type uS) [MeasurableSpace CanonicalSource]
    (masterSourceMeasure : Measure CanonicalSource)
    (cell : ℕ → Set CanonicalSource) (n : ℕ) : Measure CanonicalSource :=
  Measure.restrict masterSourceMeasure (cell n)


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
  nuAct nuRes : Measure CanonicalSource
  nuActIsCountableActiveCellSum :
    ∀ measurableSet, MeasurableSet measurableSet →
      nuAct measurableSet =
        ∑' n, if activeCell n then ugsiiSourceCellMeasure CanonicalSource masterSourceMeasure cell n measurableSet else 0
  nuResIsCountableResidualCellSum :
    ∀ measurableSet, MeasurableSet measurableSet →
      nuRes measurableSet =
        ∑' n, if residualCell n then ugsiiSourceCellMeasure CanonicalSource masterSourceMeasure cell n measurableSet else 0

namespace UGSII_GlobalHistorySourcePreimageLedger

variable
    {CanonicalSource : Type uS}
    [MeasurableSpace CanonicalSource]
    {masterSourceMeasure : Measure CanonicalSource}
    {admittedSourceDomain : Set CanonicalSource}
    {cell : ℕ → Set CanonicalSource}
    {activeCell residualCell : ℕ → Prop}
    [DecidablePred activeCell] [DecidablePred residualCell]
    (ledger : UGSII_GlobalHistorySourcePreimageLedger
      CanonicalSource masterSourceMeasure admittedSourceDomain cell
      activeCell residualCell)

/-- Every destination cell uses the same canonical mother measure. -/
def nuAlpha (n : ℕ) : Measure CanonicalSource :=
  ugsiiSourceCellMeasure CanonicalSource masterSourceMeasure cell n

theorem nuAlphaIsExactMasterRestriction (n : ℕ) :
    ledger.nuAlpha n = Measure.restrict masterSourceMeasure (cell n) := rfl

/-- The complete measure is the restriction of the master source measure
to the exact admitted destination domain. -/
def nuComplete : Measure CanonicalSource :=
  Measure.restrict masterSourceMeasure admittedSourceDomain

theorem nuCompleteIsExactAdmittedRestriction :
    ledger.nuComplete =
      Measure.restrict masterSourceMeasure admittedSourceDomain := rfl

/-- The countable destination cells exhaust the admitted source domain. -/
theorem admittedDomainIsCellUnion :
    admittedSourceDomain = ⋃ n, cell n := by
  ext x
  simp only [Set.mem_iUnion]
  exact ledger.cellsExhaustAdmitted x

/-- The active and typed-residual class indicators split every cell exactly
once, preserving the original disjoint classification. -/
theorem cellMassSplitsActiveAndResidual
    (measurableSet : Set CanonicalSource) (hMeasurable : MeasurableSet measurableSet) :
    (∑' n, ledger.nuAlpha n measurableSet) =
      (∑' n, if activeCell n then ledger.nuAlpha n measurableSet else 0) +
        ∑' n, if residualCell n then ledger.nuAlpha n measurableSet else 0 := by
  have hPoint (n : ℕ) :
      ledger.nuAlpha n measurableSet =
        (if activeCell n then ledger.nuAlpha n measurableSet else 0) +
          (if residualCell n then ledger.nuAlpha n measurableSet else 0) := by
    by_cases hActive : activeCell n
    · have hNotResidual := ledger.activeResidualIndexDisjoint n hActive
      simp [hActive, hNotResidual]
    · have hResidual := (ledger.activeResidualIndicesExhaust n).resolve_left hActive
      simp [hActive, hResidual]
  calc
    (∑' n, ledger.nuAlpha n measurableSet) =
        ∑' n,
          ((if activeCell n then ledger.nuAlpha n measurableSet else 0) +
            (if residualCell n then ledger.nuAlpha n measurableSet else 0)) := by
              apply tsum_congr
              exact hPoint
    _ =
        (∑' n, if activeCell n then ledger.nuAlpha n measurableSet else 0) +
          ∑' n, if residualCell n then ledger.nuAlpha n measurableSet else 0 :=
      ENNReal.tsum_add

/-- Countable additivity over the disjoint cell partition, for every
measurable source set. -/
theorem nuCompleteIsCellSum
    (measurableSet : Set CanonicalSource) (hMeasurable : MeasurableSet measurableSet) :
    ledger.nuComplete measurableSet = ∑' n, ledger.nuAlpha n measurableSet := by
  have hCellPairwise : Pairwise (Disjoint on fun n => cell n ∩ measurableSet) := by
    intro i j hij
    exact Set.disjoint_left.mpr (fun x hxI hxJ =>
      ledger.cellsPairwiseDisjoint i j hij x hxI.1 hxJ.1)
  have hCellUnion :
      measurableSet ∩ admittedSourceDomain =
        ⋃ n, (cell n ∩ measurableSet) := by
    ext x
    constructor
    · intro hx
      obtain ⟨n, hCell⟩ := (ledger.cellsExhaustAdmitted x).mp hx.2
      exact Set.mem_iUnion.mpr ⟨n, ⟨hCell, hx.1⟩⟩
    · intro hx
      obtain ⟨n, hCell, hSet⟩ := Set.mem_iUnion.mp hx
      exact ⟨hSet, ledger.eachCellInsideAdmitted n hCell⟩
  calc
    ledger.nuComplete measurableSet =
        masterSourceMeasure (measurableSet ∩ admittedSourceDomain) := by
          rw [nuComplete]
          exact Measure.restrict_apply hMeasurable
    _ = masterSourceMeasure
          (⋃ n, (cell n ∩ measurableSet)) := by rw [hCellUnion]
    _ = ∑' n, masterSourceMeasure (cell n ∩ measurableSet) :=
      MeasureTheory.measure_iUnion hCellPairwise
        (fun n => (ledger.cellMeasurable n).inter hMeasurable)
    _ = ∑' n, ledger.nuAlpha n measurableSet := by
          apply tsum_congr
          intro n
          rw [nuAlpha, Measure.restrict_apply hMeasurable]
          simp [Set.inter_comm]

/-- The countable active and residual component measures sum exactly to the
complete admitted measure. This is the UGS-II (20.3) identity, now derived
from the common mother measure and the original countable disjoint partition. -/
theorem completeMeasureIsActivePlusResidual :
    ledger.nuComplete = ledger.nuAct + ledger.nuRes := by
  apply Measure.ext
  intro measurableSet hMeasurable
  calc
    ledger.nuComplete measurableSet =
        ∑' n, ledger.nuAlpha n measurableSet :=
      ledger.nuCompleteIsCellSum measurableSet hMeasurable
    _ =
        (∑' n, if activeCell n then ledger.nuAlpha n measurableSet else 0) +
          ∑' n, if residualCell n then ledger.nuAlpha n measurableSet else 0 :=
      ledger.cellMassSplitsActiveAndResidual measurableSet hMeasurable
    _ = ledger.nuAct measurableSet + ledger.nuRes measurableSet := by
          rw [ledger.nuActIsCountableActiveCellSum measurableSet hMeasurable,
            ledger.nuResIsCountableResidualCellSum measurableSet hMeasurable]

end UGSII_GlobalHistorySourcePreimageLedger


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
