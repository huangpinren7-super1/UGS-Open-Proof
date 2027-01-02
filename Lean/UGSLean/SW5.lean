import Mathlib
import UGSLean.A0
import UGSLean.A8
import UGSLean.Source

/-!
# SW5 — canonical source selector, quotient and all-source domain

AnTT source: `UGS-Rattle/antt/src/SW5.antt`.
The selector is source-native and deterministic. Every selected primitive
owner is charged once; the all-source domain retains all admitted destination
classes and is disjointified by countable destination preimages.
-/

open MeasureTheory
open scoped ENNReal

namespace UGSLean.SW5

open UGSLean.A0
open UGSLean.Source

universe uQ uS uY uD

/-- One canonical source-record selector preserving the original A0 identity. -/
structure SW5CanonicalSourceSelector
    (CanonicalSourceRecord : Type uQ) (SourceToken : Type uS)
    [MeasurableSpace CanonicalSourceRecord]
    (sourceIdentity : A0GrandCanonicalSpace → SourceIdentity SourceToken) where
  selectCanonicalRecord : A0GrandCanonicalSpace → CanonicalSourceRecord
  selectorMeasurable : Measurable selectCanonicalRecord
  selectedSourceIdentity : CanonicalSourceRecord → SourceIdentity SourceToken
  selectorPreservesSourceIdentity :
    ∀ omega,
      selectedSourceIdentity (selectCanonicalRecord omega) = sourceIdentity omega
  selectedOwner : CanonicalSourceRecord → ℕ → ℕ
  occurrenceOwnerSlot : CanonicalSourceRecord → ℕ → ℕ
  occurrenceOwnerView : CanonicalSourceRecord → ℕ → ℕ
  occurrenceOwnerViewIsSelectedOwner :
    ∀ record occurrence,
      occurrenceOwnerView record occurrence =
        selectedOwner record (occurrenceOwnerSlot record occurrence)
  ownerChargeCount : CanonicalSourceRecord → ℕ → ℕ
  everySelectedOwnerChargedOnce :
    ∀ record owner, ownerChargeCount record owner = 1

/-- Quotient of the original A0 source, with its unnormalized pushforward law. -/
structure SW5CanonicalSourceQuotient
    (CanonicalSourceRecord : Type uQ) (SourceToken : Type uS)
    [MeasurableSpace CanonicalSourceRecord]
    (sourceIdentity : A0GrandCanonicalSpace → SourceIdentity SourceToken)
    (selector : SW5CanonicalSourceSelector CanonicalSourceRecord SourceToken sourceIdentity) where
  canonicalSourceMap : A0GrandCanonicalSpace → CanonicalSourceRecord
  canonicalSourceMapMeasurable : Measurable canonicalSourceMap
  canonicalSourceMeasure :
    (epsilon : ℝ≥0) → (f0 : A0Mark → ℝ≥0∞) → A0H1 f0 →
      Measure CanonicalSourceRecord
  canonicalSourceMapIsSelector :
    canonicalSourceMap = selector.selectCanonicalRecord
  canonicalSourceMapInvariant : CanonicalSourceRecord → CanonicalSourceRecord → Prop
  quotientEquivalence : CanonicalSourceRecord → CanonicalSourceRecord → Prop
  quotientIdentifiesExactlyR1EquivalentRepresentations :
    ∀ left right,
      quotientEquivalence left right ↔ canonicalSourceMapInvariant left right

/-- The complete admitted source fibre and its countable destination refinement. -/
structure SW5AllSourceDomainAtParent
    (CanonicalSourceRecord : Type uQ) (Parent : Type uY)
    (Destination : Type uD)
    [MeasurableSpace CanonicalSourceRecord] [MeasurableSpace Parent]
    [MeasurableSpace Destination]
    (canonicalSourceMeasure : Measure CanonicalSourceRecord)
    (destinationMap : CanonicalSourceRecord → Destination)
    (admittedSourceDomain : Parent → Set CanonicalSourceRecord)
    (belongsToParent : CanonicalSourceRecord → Parent → Prop)
    (destinationCode : Destination → ℕ) where
  admittedDomainMeasurable :
    ∀ parent, MeasurableSet (admittedSourceDomain parent)
  destinationMapMeasurable : Measurable destinationMap
  parentMembershipMeasurable :
    ∀ parent, Measurable (fun record => belongsToParent record parent)
  sourceDomainIsFullAdmittedFibre :
    ∀ parent record,
      record ∈ admittedSourceDomain parent ↔ belongsToParent record parent
  fullSourceMeasure : Parent → Measure CanonicalSourceRecord
  D_all : Parent → ℝ≥0∞
  destinationCodeMeasurable : Measurable destinationCode
  destinationPreimage : Parent → ℕ → Set CanonicalSourceRecord
  destinationPreimageMeasurable :
    ∀ parent kind, MeasurableSet (destinationPreimage parent kind)
  eachPreimageInsideFullSourceDomain :
    ∀ parent kind, destinationPreimage parent kind ⊆ admittedSourceDomain parent
  destinationPreimagesPairwiseDisjoint :
    ∀ parent i j, i ≠ j → ∀ record,
      record ∈ destinationPreimage parent i →
      record ∈ destinationPreimage parent j → False
  destinationPreimagesExhaustFullSourceDomain :
    ∀ parent record,
      record ∈ admittedSourceDomain parent ↔
        ∃ kind, record ∈ destinationPreimage parent kind
  destinationSourceMeasure : Parent → ℕ → Measure CanonicalSourceRecord
  destinationSourceMeasureIsExactRestriction :
    ∀ parent kind,
      destinationSourceMeasure parent kind =
        Measure.restrict canonicalSourceMeasure (destinationPreimage parent kind)
  D_allIsAdmittedSourceMass :
    ∀ parent, D_all parent =
      canonicalSourceMeasure (admittedSourceDomain parent)


namespace SW5AllSourceDomainAtParent

variable
    {CanonicalSourceRecord : Type uQ} {Parent : Type uY}
    {Destination : Type uD}
    [MeasurableSpace CanonicalSourceRecord] [MeasurableSpace Parent]
    [MeasurableSpace Destination]
    {canonicalSourceMeasure : Measure CanonicalSourceRecord}
    {destinationMap : CanonicalSourceRecord → Destination}
    {admittedSourceDomain : Parent → Set CanonicalSourceRecord}
    {belongsToParent : CanonicalSourceRecord → Parent → Prop}
    {destinationCode : Destination → ℕ}
    (sourceDomain : SW5AllSourceDomainAtParent CanonicalSourceRecord Parent
      Destination canonicalSourceMeasure destinationMap admittedSourceDomain
      belongsToParent destinationCode)

/-- The SW5/A8 countable destination mass identity follows from the
original destination-preimage partition of one admitted parent fibre.
This is countable additivity of the canonical source measure, not a second
mass-conservation receipt. -/
theorem D_allIsCountableDestinationMassSum (parent : Parent) :
    sourceDomain.D_all parent =
      ∑' kind, sourceDomain.destinationSourceMeasure parent kind Set.univ := by
  have hUnion :
      admittedSourceDomain parent =
        ⋃ kind, sourceDomain.destinationPreimage parent kind := by
    ext record
    simp only [Set.mem_iUnion]
    exact sourceDomain.destinationPreimagesExhaustFullSourceDomain parent record
  have hPairwise :
      Pairwise (Disjoint on sourceDomain.destinationPreimage parent) := by
    intro i j hij
    exact Set.disjoint_left.mpr (fun record hLeft hRight =>
      sourceDomain.destinationPreimagesPairwiseDisjoint parent i j hij
        record hLeft hRight)
  calc
    sourceDomain.D_all parent =
        canonicalSourceMeasure (admittedSourceDomain parent) :=
      sourceDomain.D_allIsAdmittedSourceMass parent
    _ = canonicalSourceMeasure
        (⋃ kind, sourceDomain.destinationPreimage parent kind) := by
          rw [hUnion]
    _ = ∑' kind,
        canonicalSourceMeasure (sourceDomain.destinationPreimage parent kind) :=
      MeasureTheory.measure_iUnion hPairwise
        (sourceDomain.destinationPreimageMeasurable parent)
    _ = ∑' kind,
        sourceDomain.destinationSourceMeasure parent kind Set.univ := by
          apply tsum_congr
          intro kind
          rw [sourceDomain.destinationSourceMeasureIsExactRestriction parent kind]
          simp [Measure.restrict_apply_univ]

end SW5AllSourceDomainAtParent


/-- A8 quotient receiving for the same SW5 canonical source selector. -/
structure SW5A8CanonicalQuotientReceiving
    (CanonicalSourceRecord : Type uQ) (SourceToken : Type uS)
    [MeasurableSpace CanonicalSourceRecord]
    (sourceIdentity : A0GrandCanonicalSpace → SourceIdentity SourceToken)
    (selector : SW5CanonicalSourceSelector CanonicalSourceRecord SourceToken sourceIdentity)
    (sw5Quotient : SW5CanonicalSourceQuotient CanonicalSourceRecord SourceToken
      sourceIdentity selector) where
  sourceIdentityOfQuotient : CanonicalSourceRecord → SourceIdentity SourceToken
  quotient : UGSLean.A8.A8CanonicalSourceQuotient CanonicalSourceRecord
    SourceToken sourceIdentity
  quotientMapIsSameSW5Selector :
    quotient.canonicalQuotientMap = sw5Quotient.canonicalSourceMap
  quotientIdentityIsSW5Identity :
    ∀ omega,
      sourceIdentityOfQuotient (quotient.canonicalQuotientMap omega) =
        selector.selectedSourceIdentity (selector.selectCanonicalRecord omega)
  quotientSourceIdentityFunctionIsSame :
    quotient.sourceIdentityOfQuotient = sourceIdentityOfQuotient
  quotientFibreIsExactCanonicalMapEquality :
    quotient.quotientFibreEquivalence =
      fun left right =>
        sw5Quotient.canonicalSourceMap left =
          sw5Quotient.canonicalSourceMap right


/-- Direct SW5-to-A8 mass receiving on one selected parent fibre.
The A8 partition is indexed by the canonical natural destination code, exactly
as required by A8's countable-cell interface.  The destination-valued selector
is retained by SW5's source-domain record; it is not confused with the natural
cell index. -/
structure SW5A8GlobalMassClosureReceiving
    (CanonicalSourceRecord SourceToken Parent Destination : Type*)
    [MeasurableSpace CanonicalSourceRecord] [MeasurableSpace Parent]
    [MeasurableSpace Destination]
    (sourceIdentity : A0GrandCanonicalSpace → SourceIdentity SourceToken)
    (selector : SW5CanonicalSourceSelector CanonicalSourceRecord SourceToken sourceIdentity)
    (sw5Quotient : SW5CanonicalSourceQuotient CanonicalSourceRecord SourceToken
      sourceIdentity selector)
    (quotientReceiving : SW5A8CanonicalQuotientReceiving CanonicalSourceRecord
      SourceToken sourceIdentity selector sw5Quotient)
    (canonicalSourceMeasure : Measure CanonicalSourceRecord)
    (destinationMap : CanonicalSourceRecord → Destination)
    (admittedSourceDomain : Parent → Set CanonicalSourceRecord)
    (belongsToParent : CanonicalSourceRecord → Parent → Prop)
    (destinationCode : Destination → ℕ)
    (parent : Parent)
    (cell : ℕ → Set CanonicalSourceRecord)
    (partition : UGSLean.A8.A8CanonicalCountableSourcePartition
      CanonicalSourceRecord ℕ canonicalSourceMeasure
      (admittedSourceDomain parent) cell (fun i => i))
    (a0MotherMeasure : Measure A0GrandCanonicalSpace)
    (a0RootMajorant : ℝ≥0∞)
    (sw5AllSourceDomain : SW5AllSourceDomainAtParent CanonicalSourceRecord
      Parent Destination canonicalSourceMeasure destinationMap
      admittedSourceDomain belongsToParent destinationCode)
    (a8Closure : UGSLean.A8.A8GlobalSourceMassClosure CanonicalSourceRecord
      SourceToken sourceIdentity quotientReceiving.quotient
      canonicalSourceMeasure (admittedSourceDomain parent) cell partition
      a0MotherMeasure a0RootMajorant) where
  destinationCodeIsCellIndex :
    ∀ index record, record ∈ cell index →
      destinationCode (destinationMap record) = index
  partitionCellsAreExactSW5Preimages :
    ∀ index, partition.cell index =
      sw5AllSourceDomain.destinationPreimage parent index
  A8MassIsExactSW5ParentMass :
    a8Closure.D_all = sw5AllSourceDomain.D_all parent
  A8MassIsExactSW5DestinationSum :
    a8Closure.D_all =
      ∑' index,
        sw5AllSourceDomain.destinationSourceMeasure parent index Set.univ
  A8ResidualMassRemainsNonnegative :
    0 ≤ a8Closure.residualSourceMass

/-- Build the A8 canonical quotient directly from the original SW5 selector.
The quotient map is not a second selector: it is definitionally the SW5
canonical-source map, and its fibre equivalence is exactly equality of those
canonical records. -/
def sw5A8CanonicalQuotientReceivingOfSelector
    (CanonicalSourceRecord : Type uQ) (SourceToken : Type uS)
    [MeasurableSpace CanonicalSourceRecord]
    (sourceIdentity : A0GrandCanonicalSpace → SourceIdentity SourceToken)
    (selector : SW5CanonicalSourceSelector CanonicalSourceRecord SourceToken sourceIdentity)
    (sw5Quotient : SW5CanonicalSourceQuotient CanonicalSourceRecord SourceToken
      sourceIdentity selector) :
    SW5A8CanonicalQuotientReceiving CanonicalSourceRecord SourceToken
      sourceIdentity selector sw5Quotient := by
  let quotient : UGSLean.A8.A8CanonicalSourceQuotient CanonicalSourceRecord
      SourceToken sourceIdentity :=
    { canonicalQuotientMap := sw5Quotient.canonicalSourceMap
      canonicalQuotientMapMeasurable := sw5Quotient.canonicalSourceMapMeasurable
      sourceIdentityOfQuotient := selector.selectedSourceIdentity
      quotientPreservesSourceIdentity := by
        intro omega
        rw [sw5Quotient.canonicalSourceMapIsSelector]
        exact selector.selectorPreservesSourceIdentity omega
      quotientFibreEquivalence := fun left right =>
        sw5Quotient.canonicalSourceMap left = sw5Quotient.canonicalSourceMap right
      quotientMapIdentifiesExactlyEquivalentRepresentations := Iff.rfl }
  exact
    { sourceIdentityOfQuotient := selector.selectedSourceIdentity
      quotient := quotient
      quotientMapIsSameSW5Selector := rfl
      quotientIdentityIsSW5Identity := by
        intro omega
        rw [sw5Quotient.canonicalSourceMapIsSelector]
        exact selector.selectorPreservesSourceIdentity omega
      quotientSourceIdentityFunctionIsSame := rfl
      quotientFibreIsExactCanonicalMapEquality := rfl }

/-- The countable A8 partition is obtained from the already-defined SW5
destination preimages.  Each cell measure is the restriction of the one
canonical source measure, and its mass series is exactly SW5's D_all series.
No parent-local denominator is added to this global sum. -/
def a8PartitionOfSW5ParentFibre
    (CanonicalSourceRecord Parent Destination : Type*)
    [MeasurableSpace CanonicalSourceRecord] [MeasurableSpace Parent]
    [MeasurableSpace Destination]
    (canonicalSourceMeasure : Measure CanonicalSourceRecord)
    (destinationMap : CanonicalSourceRecord → Destination)
    (admittedSourceDomain : Parent → Set CanonicalSourceRecord)
    (belongsToParent : CanonicalSourceRecord → Parent → Prop)
    (destinationCode : Destination → ℕ)
    (parent : Parent)
    (sw5AllSourceDomain : SW5AllSourceDomainAtParent CanonicalSourceRecord
      Parent Destination canonicalSourceMeasure destinationMap
      admittedSourceDomain belongsToParent destinationCode)
    (cell : ℕ → Set CanonicalSourceRecord)
    (cellIsExactDestinationPreimage : ∀ index,
      cell index = sw5AllSourceDomain.destinationPreimage parent index) :
    UGSLean.A8.A8CanonicalCountableSourcePartition
      CanonicalSourceRecord ℕ canonicalSourceMeasure
      (admittedSourceDomain parent) cell (fun i => i) :=
  { admittedSourceDomainMeasurable :=
      sw5AllSourceDomain.admittedDomainMeasurable parent
    cellMeasurable := by
      intro index
      rw [cellIsExactDestinationPreimage index]
      exact sw5AllSourceDomain.destinationPreimageMeasurable parent index
    everyCellIsAdmitted := by
      intro index record hrecord
      rw [cellIsExactDestinationPreimage index] at hrecord
      exact sw5AllSourceDomain.eachPreimageInsideFullSourceDomain parent index hrecord
    cellsPairwiseDisjoint := by
      intro i j hij record hi hj
      rw [cellIsExactDestinationPreimage i] at hi
      rw [cellIsExactDestinationPreimage j] at hj
      exact sw5AllSourceDomain.destinationPreimagesPairwiseDisjoint
        parent i j hij record hi hj
    cellsExhaustAdmittedSource := by
      intro record
      constructor
      · intro hrecord
        obtain ⟨index, hcell⟩ :=
          (sw5AllSourceDomain.destinationPreimagesExhaustFullSourceDomain
            parent record).mp hrecord
        exact ⟨index, by rw [cellIsExactDestinationPreimage index]; exact hcell⟩
      · rintro ⟨index, hcell⟩
        apply (sw5AllSourceDomain.destinationPreimagesExhaustFullSourceDomain
          parent record).mpr
        exact ⟨index, by rw [cellIsExactDestinationPreimage index] at hcell; exact hcell⟩
    cellDestinationKindMeasurable := measurable_id
    cellSourceMeasure := fun index =>
      sw5AllSourceDomain.destinationSourceMeasure parent index
    admittedSourceMeasure := Measure.restrict canonicalSourceMeasure
      (admittedSourceDomain parent)
    allSourceMass := sw5AllSourceDomain.D_all parent
    countableSourceMassIsCellSum :=
      sw5AllSourceDomain.D_allIsCountableDestinationMassSum parent
    cellMeasureIsSameMasterRestriction := by
      intro index
      rw [sw5AllSourceDomain.destinationSourceMeasureIsExactRestriction
        parent index, cellIsExactDestinationPreimage index]
    admittedSourceMeasureIsSameRestriction := rfl }

/-- Construct the A8 global mass closure from the same SW5 quotient,
the SW5 countable destination partition, and the original A0 mother measure.
The nonzero, finite, root-majorant and residual-mass controls remain explicit
inputs because they are quantitative hypotheses of the original theorem. -/
def a8GlobalSourceMassClosureOfSW5
    (CanonicalSourceRecord SourceToken Parent Destination : Type*)
    [MeasurableSpace CanonicalSourceRecord] [MeasurableSpace Parent]
    [MeasurableSpace Destination]
    (sourceIdentity : A0GrandCanonicalSpace → SourceIdentity SourceToken)
    (selector : SW5CanonicalSourceSelector CanonicalSourceRecord SourceToken sourceIdentity)
    (sw5Quotient : SW5CanonicalSourceQuotient CanonicalSourceRecord SourceToken
      sourceIdentity selector)
    (quotientReceiving : SW5A8CanonicalQuotientReceiving CanonicalSourceRecord
      SourceToken sourceIdentity selector sw5Quotient)
    (canonicalSourceMeasure : Measure CanonicalSourceRecord)
    (destinationMap : CanonicalSourceRecord → Destination)
    (admittedSourceDomain : Parent → Set CanonicalSourceRecord)
    (belongsToParent : CanonicalSourceRecord → Parent → Prop)
    (destinationCode : Destination → ℕ)
    (parent : Parent)
    (cell : ℕ → Set CanonicalSourceRecord)
    (sw5AllSourceDomain : SW5AllSourceDomainAtParent CanonicalSourceRecord
      Parent Destination canonicalSourceMeasure destinationMap
      admittedSourceDomain belongsToParent destinationCode)
    (cellIsExactDestinationPreimage : ∀ index,
      cell index = sw5AllSourceDomain.destinationPreimage parent index)
    (a0MotherMeasure : Measure A0GrandCanonicalSpace)
    (hCanonicalMeasureIsSelectorPushforward :
      canonicalSourceMeasure =
        Measure.map selector.selectCanonicalRecord a0MotherMeasure)
    (a0RootMajorant : ℝ≥0∞)
    (hDAllNonzero : sw5AllSourceDomain.D_all parent ≠ 0)
    (hDAllBelowA0MotherMass :
      sw5AllSourceDomain.D_all parent ≤ a0MotherMeasure Set.univ)
    (hDAllFinite : sw5AllSourceDomain.D_all parent ≠ ∞)
    (hDAllBelowRootMajorant :
      sw5AllSourceDomain.D_all parent ≤ a0RootMajorant)
    (hA0RootMajorant : a0MotherMeasure Set.univ ≤ a0RootMajorant)
    (isTypedResidualCell : ℕ → Prop)
    (residualSourceMass : ℝ≥0∞)
    (hResidualMassNonnegative : 0 ≤ residualSourceMass)
    (localContextDenominator : ℕ → ℝ≥0∞) :
    UGSLean.A8.A8GlobalSourceMassClosure CanonicalSourceRecord SourceToken
      sourceIdentity quotientReceiving.quotient canonicalSourceMeasure
      (admittedSourceDomain parent) cell
      (a8PartitionOfSW5ParentFibre CanonicalSourceRecord Parent Destination
        canonicalSourceMeasure destinationMap admittedSourceDomain belongsToParent
        destinationCode parent sw5AllSourceDomain cell cellIsExactDestinationPreimage)
      a0MotherMeasure a0RootMajorant :=
  { canonicalSourceMeasureIsExactA0Pushforward := by
      rw [quotientReceiving.quotientMapIsSameSW5Selector,
        sw5Quotient.canonicalSourceMapIsSelector]
      exact hCanonicalMeasureIsSelectorPushforward
    D_all := sw5AllSourceDomain.D_all parent
    D_allIsAdmittedSourceMass := sw5AllSourceDomain.D_allIsAdmittedSourceMass parent
    D_allIsNonzero := hDAllNonzero
    D_allIsA0RootSourceRestriction := hDAllBelowA0MotherMass
    D_allIsCountableCellSum :=
      sw5AllSourceDomain.D_allIsCountableDestinationMassSum parent
    D_allIsFinite := hDAllFinite
    D_allA0ExponentialMajorant := hDAllBelowRootMajorant
    A0RootPartitionMajorant := hA0RootMajorant
    isTypedResidualCell := isTypedResidualCell
    residualSourceMass := residualSourceMass
    residualMassIsNonnegative := hResidualMassNonnegative
    localContextDenominator := localContextDenominator }


/-- Close the SW5/A8 receiving square once the exact destination-code
identification is supplied. Both global-mass equalities are then read from
the same restricted source measure and the same countable destination cells. -/
def sw5A8GlobalMassClosureReceivingOfSharedPartition
    (CanonicalSourceRecord SourceToken Parent Destination : Type*)
    [MeasurableSpace CanonicalSourceRecord] [MeasurableSpace Parent]
    [MeasurableSpace Destination]
    (sourceIdentity : A0GrandCanonicalSpace → SourceIdentity SourceToken)
    (selector : SW5CanonicalSourceSelector CanonicalSourceRecord SourceToken sourceIdentity)
    (sw5Quotient : SW5CanonicalSourceQuotient CanonicalSourceRecord SourceToken
      sourceIdentity selector)
    (quotientReceiving : SW5A8CanonicalQuotientReceiving CanonicalSourceRecord
      SourceToken sourceIdentity selector sw5Quotient)
    (canonicalSourceMeasure : Measure CanonicalSourceRecord)
    (destinationMap : CanonicalSourceRecord → Destination)
    (admittedSourceDomain : Parent → Set CanonicalSourceRecord)
    (belongsToParent : CanonicalSourceRecord → Parent → Prop)
    (destinationCode : Destination → ℕ)
    (parent : Parent)
    (cell : ℕ → Set CanonicalSourceRecord)
    (partition : UGSLean.A8.A8CanonicalCountableSourcePartition
      CanonicalSourceRecord ℕ canonicalSourceMeasure
      (admittedSourceDomain parent) cell (fun i => i))
    (a0MotherMeasure : Measure A0GrandCanonicalSpace)
    (a0RootMajorant : ℝ≥0∞)
    (sw5AllSourceDomain : SW5AllSourceDomainAtParent CanonicalSourceRecord
      Parent Destination canonicalSourceMeasure destinationMap
      admittedSourceDomain belongsToParent destinationCode)
    (a8Closure : UGSLean.A8.A8GlobalSourceMassClosure CanonicalSourceRecord
      SourceToken sourceIdentity quotientReceiving.quotient
      canonicalSourceMeasure (admittedSourceDomain parent) cell partition
      a0MotherMeasure a0RootMajorant)
    (hCellIsExactSW5Preimage : ∀ index,
      cell index = sw5AllSourceDomain.destinationPreimage parent index)
    (hDestinationCodeIsCellIndex :
      ∀ index record, record ∈ cell index →
        destinationCode (destinationMap record) = index) :
    SW5A8GlobalMassClosureReceiving CanonicalSourceRecord SourceToken Parent
      Destination sourceIdentity selector sw5Quotient quotientReceiving
      canonicalSourceMeasure destinationMap admittedSourceDomain belongsToParent
      destinationCode parent cell partition a0MotherMeasure a0RootMajorant
      sw5AllSourceDomain a8Closure :=
  { destinationCodeIsCellIndex := hDestinationCodeIsCellIndex
    partitionCellsAreExactSW5Preimages := hCellIsExactSW5Preimage
    A8MassIsExactSW5ParentMass := by
      calc
        a8Closure.D_all = canonicalSourceMeasure (admittedSourceDomain parent) :=
          a8Closure.D_allIsAdmittedSourceMass
        _ = sw5AllSourceDomain.D_all parent :=
          (sw5AllSourceDomain.D_allIsAdmittedSourceMass parent).symm
    A8MassIsExactSW5DestinationSum := by
      calc
        a8Closure.D_all =
            ∑' index, partition.cellSourceMeasure index Set.univ :=
          a8Closure.D_allIsCountableCellSum
        _ = ∑' index,
            sw5AllSourceDomain.destinationSourceMeasure parent index Set.univ := by
              apply tsum_congr
              intro index
              calc
                partition.cellSourceMeasure index Set.univ =
                    (Measure.restrict canonicalSourceMeasure (cell index)) Set.univ := by
                      rw [partition.cellMeasureIsSameMasterRestriction index]
                _ = (Measure.restrict canonicalSourceMeasure
                    (sw5AllSourceDomain.destinationPreimage parent index)) Set.univ := by
                      rw [hCellIsExactSW5Preimage index]
                _ = sw5AllSourceDomain.destinationSourceMeasure parent index Set.univ :=
                  (sw5AllSourceDomain.destinationSourceMeasureIsExactRestriction
                    parent index).symm
    A8ResidualMassRemainsNonnegative := a8Closure.residualMassIsNonnegative }


/-- A0-finite specialization of the SW5-to-A8 closure.  The total-mass
bound is derived from the original A0 mother measure by monotonicity of the
same pushforward measure, and finiteness is inherited from the original A0
finite-mother receipt.  Thus no independent finite-mass premise is added. -/
def a8GlobalSourceMassClosureOfSW5FiniteA0
    (CanonicalSourceRecord SourceToken Parent Destination : Type*)
    [MeasurableSpace CanonicalSourceRecord] [MeasurableSpace Parent]
    [MeasurableSpace Destination]
    (sourceIdentity : A0GrandCanonicalSpace → SourceIdentity SourceToken)
    (selector : SW5CanonicalSourceSelector CanonicalSourceRecord SourceToken sourceIdentity)
    (sw5Quotient : SW5CanonicalSourceQuotient CanonicalSourceRecord SourceToken
      sourceIdentity selector)
    (quotientReceiving : SW5A8CanonicalQuotientReceiving CanonicalSourceRecord
      SourceToken sourceIdentity selector sw5Quotient)
    (epsilon : ℝ≥0) (f0 : A0Mark → ℝ≥0∞) (h1 : A0H1 f0)
    (a0RootFinitePositive : A0RootPartitionFinitePositive epsilon f0 h1)
    (hCanonicalMeasureIsSelectorPushforward :
      sw5Quotient.canonicalSourceMeasure epsilon f0 h1 =
        Measure.map selector.selectCanonicalRecord
          (a0GrandCanonicalMeasure epsilon f0 h1))
    (destinationMap : CanonicalSourceRecord → Destination)
    (admittedSourceDomain : Parent → Set CanonicalSourceRecord)
    (belongsToParent : CanonicalSourceRecord → Parent → Prop)
    (destinationCode : Destination → ℕ)
    (parent : Parent)
    (cell : ℕ → Set CanonicalSourceRecord)
    (sw5AllSourceDomain : SW5AllSourceDomainAtParent CanonicalSourceRecord
      Parent Destination (sw5Quotient.canonicalSourceMeasure epsilon f0 h1)
      destinationMap admittedSourceDomain belongsToParent destinationCode)
    (cellIsExactDestinationPreimage : ∀ index,
      cell index = sw5AllSourceDomain.destinationPreimage parent index)
    (hDAllNonzero : sw5AllSourceDomain.D_all parent ≠ 0)
    (isTypedResidualCell : ℕ → Prop)
    (residualSourceMass : ℝ≥0∞)
    (localContextDenominator : ℕ → ℝ≥0∞) :
    UGSLean.A8.A8GlobalSourceMassClosure CanonicalSourceRecord SourceToken
      sourceIdentity quotientReceiving.quotient
      (sw5Quotient.canonicalSourceMeasure epsilon f0 h1)
      (admittedSourceDomain parent) cell
      (a8PartitionOfSW5ParentFibre CanonicalSourceRecord Parent Destination
        (sw5Quotient.canonicalSourceMeasure epsilon f0 h1)
        destinationMap admittedSourceDomain belongsToParent destinationCode
        parent sw5AllSourceDomain cell cellIsExactDestinationPreimage)
      (a0GrandCanonicalMeasure epsilon f0 h1)
      (a0GrandCanonicalMeasure epsilon f0 h1 Set.univ) := by
  let motherMeasure : Measure A0GrandCanonicalSpace :=
    a0GrandCanonicalMeasure epsilon f0 h1
  have hDAllBelowA0MotherMass :
      sw5AllSourceDomain.D_all parent ≤ motherMeasure Set.univ := by
    calc
      sw5AllSourceDomain.D_all parent =
          (sw5Quotient.canonicalSourceMeasure epsilon f0 h1)
            (admittedSourceDomain parent) :=
        sw5AllSourceDomain.D_allIsAdmittedSourceMass parent
      _ ≤ (sw5Quotient.canonicalSourceMeasure epsilon f0 h1) Set.univ :=
        measure_mono (Set.subset_univ _)
      _ = motherMeasure Set.univ := by
        rw [hCanonicalMeasureIsSelectorPushforward]
        rw [Measure.map_apply selector.selectorMeasurable MeasurableSet.univ]
        simp [motherMeasure]
  letI : IsFiniteMeasure motherMeasure := a0RootFinitePositive.motherMeasureIsFinite
  have hMotherFinite : motherMeasure Set.univ < ∞ :=
    measure_lt_top motherMeasure MeasurableSet.univ
  have hDAllFinite : sw5AllSourceDomain.D_all parent ≠ ∞ :=
    ne_of_lt (lt_of_le_of_lt hDAllBelowA0MotherMass hMotherFinite)
  exact a8GlobalSourceMassClosureOfSW5
    CanonicalSourceRecord SourceToken Parent Destination sourceIdentity
    selector sw5Quotient quotientReceiving
    (sw5Quotient.canonicalSourceMeasure epsilon f0 h1)
    destinationMap admittedSourceDomain belongsToParent destinationCode parent
    cell sw5AllSourceDomain cellIsExactDestinationPreimage motherMeasure
    hCanonicalMeasureIsSelectorPushforward
    (a0GrandCanonicalMeasure epsilon f0 h1 Set.univ)
    hDAllNonzero hDAllBelowA0MotherMass hDAllFinite
    hDAllBelowA0MotherMass le_rfl isTypedResidualCell residualSourceMass
    (zero_le residualSourceMass) localContextDenominator


/-- Fully A0-majorant-driven version: the finite-mother receipt used by the
A8 closure is constructed from the original factorial exponential-series
majorant already present in A0. -/
noncomputable def a8GlobalSourceMassClosureOfSW5FactorialMajorant
    (CanonicalSourceRecord SourceToken Parent Destination : Type*)
    [MeasurableSpace CanonicalSourceRecord] [MeasurableSpace Parent]
    [MeasurableSpace Destination]
    (sourceIdentity : A0GrandCanonicalSpace → SourceIdentity SourceToken)
    (selector : SW5CanonicalSourceSelector CanonicalSourceRecord SourceToken sourceIdentity)
    (sw5Quotient : SW5CanonicalSourceQuotient CanonicalSourceRecord SourceToken
      sourceIdentity selector)
    (quotientReceiving : SW5A8CanonicalQuotientReceiving CanonicalSourceRecord
      SourceToken sourceIdentity selector sw5Quotient)
    (epsilon : ℝ≥0) (f0 : A0Mark → ℝ≥0∞) (h1 : A0H1 f0)
    (hFactorialMajorantFinite :
      (∑' n : ℕ, (a0FactorialWeight epsilon n : ℝ≥0∞) *
        ((a0M0 f0 h1 : ℝ≥0∞) ^ n)) < ∞)
    (hCanonicalMeasureIsSelectorPushforward :
      sw5Quotient.canonicalSourceMeasure epsilon f0 h1 =
        Measure.map selector.selectCanonicalRecord
          (a0GrandCanonicalMeasure epsilon f0 h1))
    (destinationMap : CanonicalSourceRecord → Destination)
    (admittedSourceDomain : Parent → Set CanonicalSourceRecord)
    (belongsToParent : CanonicalSourceRecord → Parent → Prop)
    (destinationCode : Destination → ℕ)
    (parent : Parent)
    (cell : ℕ → Set CanonicalSourceRecord)
    (sw5AllSourceDomain : SW5AllSourceDomainAtParent CanonicalSourceRecord
      Parent Destination (sw5Quotient.canonicalSourceMeasure epsilon f0 h1)
      destinationMap admittedSourceDomain belongsToParent destinationCode)
    (cellIsExactDestinationPreimage : ∀ index,
      cell index = sw5AllSourceDomain.destinationPreimage parent index)
    (hDAllNonzero : sw5AllSourceDomain.D_all parent ≠ 0)
    (isTypedResidualCell : ℕ → Prop)
    (residualSourceMass : ℝ≥0∞)
    (localContextDenominator : ℕ → ℝ≥0∞) :
    UGSLean.A8.A8GlobalSourceMassClosure CanonicalSourceRecord SourceToken
      sourceIdentity quotientReceiving.quotient
      (sw5Quotient.canonicalSourceMeasure epsilon f0 h1)
      (admittedSourceDomain parent) cell
      (a8PartitionOfSW5ParentFibre CanonicalSourceRecord Parent Destination
        (sw5Quotient.canonicalSourceMeasure epsilon f0 h1)
        destinationMap admittedSourceDomain belongsToParent destinationCode
        parent sw5AllSourceDomain cell cellIsExactDestinationPreimage)
      (a0GrandCanonicalMeasure epsilon f0 h1)
      (a0GrandCanonicalMeasure epsilon f0 h1 Set.univ) :=
  a8GlobalSourceMassClosureOfSW5FiniteA0
    CanonicalSourceRecord SourceToken Parent Destination sourceIdentity
    selector sw5Quotient quotientReceiving epsilon f0 h1
    (a0RootFinitePositiveOfFactorialMajorant epsilon f0 h1
      hFactorialMajorantFinite)
    hCanonicalMeasureIsSelectorPushforward
    destinationMap admittedSourceDomain belongsToParent destinationCode
    parent cell sw5AllSourceDomain cellIsExactDestinationPreimage
    hDAllNonzero isTypedResidualCell residualSourceMass localContextDenominator

end UGSLean.SW5
