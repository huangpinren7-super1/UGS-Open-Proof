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
  D_allIsCountableDestinationMassSum :
    ∀ parent,
      D_all parent =
        ∑' kind, destinationSourceMeasure parent kind Set.univ
  D_allIsAdmittedSourceMass :
    ∀ parent, D_all parent =
      canonicalSourceMeasure (admittedSourceDomain parent)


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


/-- Direct SW5-to-A8 mass receiving on one selected parent fibre. The A8
quotient is the exact SW5 selector, and its disjoint cells are the same
destination preimages used by the SW5 all-source denominator. -/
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
    (cellDestinationKind : ℕ → Destination)
    (partition : UGSLean.A8.A8CanonicalCountableSourcePartition
      CanonicalSourceRecord Destination canonicalSourceMeasure
      (admittedSourceDomain parent) cell cellDestinationKind)
    (a0MotherMeasure : Measure A0GrandCanonicalSpace)
    (a0RootMajorant : ℝ≥0∞)
    (sw5AllSourceDomain : SW5AllSourceDomainAtParent CanonicalSourceRecord
      Parent Destination canonicalSourceMeasure destinationMap
      admittedSourceDomain belongsToParent destinationCode)
    (a8Closure : UGSLean.A8.A8GlobalSourceMassClosure CanonicalSourceRecord
      SourceToken sourceIdentity quotientReceiving.quotient
      canonicalSourceMeasure (admittedSourceDomain parent) cell partition
      a0MotherMeasure a0RootMajorant) where
  destinationKindCodeIsIndex :
    ∀ index, destinationCode (cellDestinationKind index) = index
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

end UGSLean.SW5
