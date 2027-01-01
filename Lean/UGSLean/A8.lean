import Mathlib
import UGSLean.A0
import UGSLean.Source

/-!
# A8 — countable additivity and canonical source-mass closure

AnTT source: `UGS-Rattle/antt/src/A8.antt`.
The partition is formed on the canonical source quotient. Countable cells
are disjoint restrictions of one mother measure; residual mass is retained,
and local context denominators are not added to the global source mass.
-/

open MeasureTheory
open scoped ENNReal

namespace UGSLean.A8

open UGSLean.A0
open UGSLean.Source

universe uQ uD uS uI

/-- Countable disjoint Borel partition of the admitted canonical source. -/
structure A8CanonicalCountableSourcePartition
    (CanonicalSourceQuotient : Type uQ) (DestinationKind : Type uD)
    [MeasurableSpace CanonicalSourceQuotient] [MeasurableSpace DestinationKind]
    (canonicalSourceMeasure : Measure CanonicalSourceQuotient)
    (admittedSourceDomain : Set CanonicalSourceQuotient)
    (cell : ℕ → Set CanonicalSourceQuotient)
    (cellDestinationKind : ℕ → DestinationKind) where
  admittedSourceDomainMeasurable : MeasurableSet admittedSourceDomain
  cellMeasurable : ∀ index, MeasurableSet (cell index)
  everyCellIsAdmitted : ∀ index, cell index ⊆ admittedSourceDomain
  cellsPairwiseDisjoint :
    ∀ i j, i ≠ j → ∀ x, x ∈ cell i → x ∈ cell j → False
  cellsExhaustAdmittedSource :
    ∀ x, x ∈ admittedSourceDomain ↔ ∃ index, x ∈ cell index
  cellDestinationKindMeasurable : Measurable cellDestinationKind
  cellSourceMeasure : ℕ → Measure CanonicalSourceQuotient
  admittedSourceMeasure : Measure CanonicalSourceQuotient
  allSourceMass : ℝ≥0∞
  countableSourceMassIsCellSum :
    allSourceMass = ∑' index, cellSourceMeasure index Set.univ
  cellMeasureIsSameMasterRestriction :
    ∀ index,
      cellSourceMeasure index =
        Measure.restrict canonicalSourceMeasure (cell index)
  admittedSourceMeasureIsSameRestriction :
    admittedSourceMeasure =
      Measure.restrict canonicalSourceMeasure admittedSourceDomain

/-- Quotient map from the original ordered A0 mother carrier. -/
structure A8CanonicalSourceQuotient
    (CanonicalSourceQuotient : Type uQ) (SourceToken : Type uS)
    [MeasurableSpace CanonicalSourceQuotient]
    (sourceIdentity : A0GrandCanonicalSpace → SourceIdentity SourceToken) where
  canonicalQuotientMap : A0GrandCanonicalSpace → CanonicalSourceQuotient
  canonicalQuotientMapMeasurable : Measurable canonicalQuotientMap
  sourceIdentityOfQuotient : CanonicalSourceQuotient → SourceIdentity SourceToken
  quotientPreservesSourceIdentity :
    ∀ omega,
      sourceIdentityOfQuotient (canonicalQuotientMap omega) = sourceIdentity omega
  quotientFibreEquivalence : A0GrandCanonicalSpace → A0GrandCanonicalSpace → Prop
  quotientMapIdentifiesExactlyEquivalentRepresentations :
    ∀ left right,
      canonicalQuotientMap left = canonicalQuotientMap right ↔
        quotientFibreEquivalence left right

/-- Global mass closure data on one canonical quotient measure. -/
structure A8GlobalSourceMassClosure
    (CanonicalSourceQuotient : Type uQ) (SourceToken : Type uS)
    [MeasurableSpace CanonicalSourceQuotient]
    (sourceIdentity : A0GrandCanonicalSpace → SourceIdentity SourceToken)
    (sourceQuotient : A8CanonicalSourceQuotient CanonicalSourceQuotient
      SourceToken sourceIdentity)
    (canonicalSourceMeasure : Measure CanonicalSourceQuotient)
    (admittedSourceDomain : Set CanonicalSourceQuotient)
    (cell : ℕ → Set CanonicalSourceQuotient)
    (partition : A8CanonicalCountableSourcePartition
      CanonicalSourceQuotient ℕ canonicalSourceMeasure admittedSourceDomain
      cell (fun i => i))
    (a0MotherMeasure : Measure A0GrandCanonicalSpace)
    (a0RootMajorant : ℝ≥0∞) where
  canonicalSourceMeasureIsExactA0Pushforward :
    canonicalSourceMeasure =
      Measure.map sourceQuotient.canonicalQuotientMap a0MotherMeasure
  D_all : ℝ≥0∞
  D_allIsAdmittedSourceMass :
    D_all = canonicalSourceMeasure admittedSourceDomain
  D_allIsNonzero : D_all ≠ 0
  D_allIsA0RootSourceRestriction :
    D_all ≤ a0MotherMeasure Set.univ
  D_allIsCountableCellSum :
    D_all = ∑' index, partition.cellSourceMeasure index Set.univ
  D_allIsFinite : D_all ≠ ∞
  D_allA0ExponentialMajorant : D_all ≤ a0RootMajorant
  A0RootPartitionMajorant : a0MotherMeasure Set.univ ≤ a0RootMajorant
  isTypedResidualCell : ℕ → Prop
  residualSourceMass : ℝ≥0∞
  residualMassIsNonnegative : 0 ≤ residualSourceMass
  localContextDenominator : ℕ → ℝ≥0∞

end UGSLean.A8
