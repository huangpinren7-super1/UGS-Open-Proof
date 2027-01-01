import UGSLean.Source
import Mathlib.MeasureTheory.Measure.Map
import Mathlib.MeasureTheory.Measure.Restrict
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.Probability.Kernel.Basic

/-!
# UGS-II typed source relations R1–R4
AnTT port: UGS-Rattle/antt/src/SourceRelations.antt
R1 overlap equivalence, R2 mother-source restriction, R3 directed extension
and R4 external admission remain distinct witness structures.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal

namespace UGSLean.SourceRelations

open UGSLean.Source

universe uX uY uR uS uP uO uM uI uD uC uE uRN uDen uRec

inductive UGSII_SourceRelationKind
  | R1_sameSourceRepresentation
  | R2_disjointMotherSourceRestriction
  | R3_parentDependentDirectedExtension
  | R4_externalNotYetAdmitted
  deriving DecidableEq, Repr

/-- R1 is a Borel coordinate isomorphism only on the actual common-source
overlap, with the Radon–Nikodym overlap identity. -/
structure UGSII_R1Witness
    (ChartLeft : Type uX) (ChartRight : Type uY)
    (CompleteSourceRecord : Type uR) (SourceToken : Type uS)
    (source : SourceIdentity SourceToken)
    (tauLeft : ChartLeft → CompleteSourceRecord)
    (tauRight : ChartRight → CompleteSourceRecord)
    (chi : ChartLeft → ChartRight) (chiInverse : ChartRight → ChartLeft)
    (leftOverlap : Set ChartLeft) (rightOverlap : Set ChartRight)
    (rho : ChartRight → ℝ≥0∞)
    (leftSourceIdentity : ChartLeft → SourceIdentity SourceToken)
    (rightSourceIdentity : ChartRight → SourceIdentity SourceToken)
    [MeasurableSpace ChartLeft] [MeasurableSpace ChartRight]
    [MeasurableSpace CompleteSourceRecord] where
  leftOverlapMeasurable : MeasurableSet leftOverlap
  rightOverlapMeasurable : MeasurableSet rightOverlap
  tauLeftMeasurable : Measurable tauLeft
  tauRightMeasurable : Measurable tauRight
  chiMeasurable : Measurable chi
  chiInverseMeasurable : Measurable chiInverse
  actualCommonRecordEquality :
    ∀ x, x ∈ leftOverlap → tauLeft x = tauRight (chi x)
  chiInverseLeft :
    ∀ x, x ∈ leftOverlap → chiInverse (chi x) = x
  chiInverseRight :
    ∀ y, y ∈ rightOverlap → chi (chiInverse y) = y
  sourceIdentityLeft :
    ∀ x, x ∈ leftOverlap → leftSourceIdentity x = source
  sourceIdentityRight :
    ∀ y, y ∈ rightOverlap → rightSourceIdentity y = source
  sourceIdentityPreservedByChi :
    ∀ x, x ∈ leftOverlap →
      rightSourceIdentity (chi x) = leftSourceIdentity x
  leftSourceMeasure : Measure ChartLeft
  rightSourceMeasure : Measure ChartRight
  leftOverlapMeasure : Measure ChartLeft
  leftOverlapMeasureIsExactSourceRestriction :
    leftOverlapMeasure = Measure.restrict leftSourceMeasure leftOverlap
  rightOverlapMeasure : Measure ChartRight
  rightOverlapMeasureIsExactSourceRestriction :
    rightOverlapMeasure = Measure.restrict rightSourceMeasure rightOverlap
  rnDensityMeasurable : Measurable rho
  actualRNOverlapIdentity :
    Measure.map chi leftOverlapMeasure =
      Measure.withDensity rightOverlapMeasure rho

/-- R1 triple-overlap coordinate and RN cocycles are path-independent on
the actual triple common-source domain. -/
structure UGSII_R1TripleCocycle
    (ChartX : Type uX) (ChartY : Type uY) (ChartZ : Type uR)
    (tripleDomain : Set ChartX)
    (yzCommonDomain : Set ChartY) (xzCommonDomain : Set ChartX)
    (chiXY : ChartX → ChartY) (chiYZ : ChartY → ChartZ)
    (chiXZ : ChartX → ChartZ)
    (rhoXY : ChartX → ℝ≥0∞) (rhoYZ : ChartY → ℝ≥0∞)
    (rhoXZ : ChartX → ℝ≥0∞)
    [MeasurableSpace ChartX] [MeasurableSpace ChartY] where
  tripleDomainMeasurable : MeasurableSet tripleDomain
  yzCommonDomainMeasurable : MeasurableSet yzCommonDomain
  xzCommonDomainMeasurable : MeasurableSet xzCommonDomain
  chiXYMapsTripleDomainIntoYZCommonDomain :
    ∀ x, x ∈ tripleDomain → chiXY x ∈ yzCommonDomain
  tripleDomainLiesInXZCommonDomain :
    ∀ x, x ∈ tripleDomain → x ∈ xzCommonDomain
  coordinatePathIndependence :
    ∀ x, x ∈ tripleDomain → chiYZ (chiXY x) = chiXZ x
  allRNDensitiesMeasurable :
    Measurable rhoXY ∧ Measurable rhoYZ ∧ Measurable rhoXZ
  rnChainRule :
    ∀ x, x ∈ tripleDomain → rhoXZ x = rhoXY x * rhoYZ (chiXY x)

/-- R2 is a disjoint restriction partition of one mother-source law; it
does not identify points across cells or introduce chart inverses. -/
structure UGSII_R2MotherPartition
    (MotherSource : Type uX) (Index : Type uI)
    [MeasurableSpace MotherSource] [Countable Index]
    (motherMeasure : Measure MotherSource)
    (parentDomain : Set MotherSource)
    (cell : Index → Set MotherSource) where
  parentDomainMeasurable : MeasurableSet parentDomain
  cellMeasurable : ∀ i, MeasurableSet (cell i)
  cellsInsideParent : ∀ i, cell i ⊆ parentDomain
  cellsPairwiseDisjoint :
    ∀ i j, i ≠ j → ∀ x, x ∈ cell i → x ∈ cell j → False
  cellsExhaustParent :
    ∀ x, x ∈ parentDomain ↔ ∃ i, x ∈ cell i
  parentMassIsSumOfExactMotherRestrictions :
    (Measure.restrict motherMeasure parentDomain) Set.univ =
      ∑' i, (Measure.restrict motherMeasure (cell i)) Set.univ

/-- R3 is a directed parent-to-child construction using the actual
source-native conditional kernel and its actual parent-fibre denominator. -/
structure UGSII_R3DirectedExtension
    (Parent : Type uP) (Child : Type uC) (DenominatorPayload : Type uD)
    [MeasurableSpace Parent] [MeasurableSpace Child]
    (parentMeasure : Measure Parent) where
  parentProjection : Child → Parent
  parentProjectionMeasurable : Measurable parentProjection
  parentFibreMeasurable :
    ∀ parent, MeasurableSet {child | parentProjection child = parent}
  actualChildConditionalKernel : Kernel Parent Child
  childKernelIsMarkov : IsMarkovKernel actualChildConditionalKernel
  childSourceMeasure : Measure Child
  childMeasureIsParentKernelExtension :
    ∀ event, childSourceMeasure event =
      ∫⁻ parent, (actualChildConditionalKernel parent) event ∂parentMeasure
  childMeasureParentMarginalIsExact :
    Measure.map parentProjection childSourceMeasure = parentMeasure
  parentFibreMeasure : Parent → Measure Child
  denominatorPayload : Parent → DenominatorPayload
  denominatorValue : DenominatorPayload → ℝ≥0∞
  denominatorIsActualParentFibreMass :
    ∀ parent,
      denominatorValue (denominatorPayload parent) =
        (parentFibreMeasure parent) Set.univ
  denominatorNonzeroOnAdmittedParent :
    ∀ parent, denominatorValue (denominatorPayload parent) ≠ 0
  actualChildKernelIsNormalizedParentFibre :
    ∀ parent,
      actualChildConditionalKernel parent =
        (denominatorValue (denominatorPayload parent))⁻¹ •
          parentFibreMeasure parent
  actualChildKernelIsSupportedOnItsParentFibre :
    ∀ parent,
      actualChildConditionalKernel parent
        {child | parentProjection child = parent} = 1
  childKernelIsNormalizedActualFibre :
    ∀ parent,
      actualChildConditionalKernel parent =
        (denominatorValue (denominatorPayload parent))⁻¹ •
          parentFibreMeasure parent

/-- R4 denotes an external object not yet admitted by the SW1 source
context universe. -/
structure UGSII_R4ExternalSourceObject
    (ExternalObject : Type uX)
    (isAdmittedBySW1 : ExternalObject → Prop) where
  object : ExternalObject
  objectIsNotYetAdmitted : ¬ isAdmittedBySW1 object

/-- R4 admission requires a measurable embedding, source identity and
separate owner/pointer/root and measure-denominator provenance receipts. -/
structure UGSII_R4AdmissionGate
    (ExternalObject : Type uX) (CompleteRecord : Type uR)
    (SourceToken : Type uS)
    (OwnerOccurrencePointerRootProvenance : Type uO)
    (MeasureDenominatorProvenance : Type uP)
    (AdmissionMeasure : Type uM)
    (externalSourceIdentity : ExternalObject → SourceIdentity SourceToken)
    (provenanceMeasurability denominatorMeasurability : Prop)
    [MeasurableSpace ExternalObject] [MeasurableSpace CompleteRecord] where
  admissionMap : ExternalObject → CompleteRecord
  admissionMapMeasurable : Measurable admissionMap
  sourceIdentityOfRecord : CompleteRecord → SourceIdentity SourceToken
  sourceIdentityIsPreserved :
    ∀ x, sourceIdentityOfRecord (admissionMap x) = externalSourceIdentity x
  provenance : ExternalObject → OwnerOccurrencePointerRootProvenance
  provenanceMeasurabilityProof : provenanceMeasurability
  measureDenominatorProvenance : ExternalObject → MeasureDenominatorProvenance
  denominatorMeasurabilityProof : denominatorMeasurability
  admittedSourceMeasure : AdmissionMeasure
  actualRelationAfterAdmission : UGSII_SourceRelationKind
  admittedRelationIsR1R2OrR3 :
    actualRelationAfterAdmission ≠
      UGSII_SourceRelationKind.R4_externalNotYetAdmitted

/-- The four relation obligations remain non-collapsible and carry
separate witnesses. -/
structure UGSII_SourceRelationNonCollapse
    (ChartLeft : Type uX) (ChartRight : Type uY) where
  R1ActualCommonOverlap : Set ChartLeft
  R1BorelTransitionExistsOnOverlap : Prop
  R1RNCocycleExistsOnTripleOverlaps : Prop
  R2DisjointMotherCells : Set ChartLeft
  R2MotherRestrictionLawExists : Prop
  R3ParentSource : Type uX
  R3ChildSource : Type uY
  R3DirectedParentKernelExists : Prop
  R4ExternalObject : Type uX
  R4NotInSW1AdmittedUniverse : Prop
  admittedResidualStaysInsideSW1Universe : Prop
  admittedResidualIsNotR4 : Prop

/-- Non-vacuous source-classification examples from the SW1/SW2 atlas. -/
structure UGSII_SourceRelationExamples
    (MDomain : Type uX) (MEDomain : Type uY)
    (W2Point : Type uR) (AdmittedSourcePoint : Type uS) where
  MD_ME_ShareA0MotherSource : Prop
  MD_ME_FullDomainNotR1 : Prop
  MD_ME_FullDomainNonR1Receipt : MD_ME_FullDomainNotR1
  D23_D24_CommonOrderedParentFibreSize : ℕ
  D23_D24_FibreSizeIs101 : D23_D24_CommonOrderedParentFibreSize = 101
  D23_D24HaveGenuineR1OnThatFibre : Prop
  D23_D24R1FibreReceipt : D23_D24HaveGenuineR1OnThatFibre
  W2FiveSectorCellsAreR2 : Prop
  W2FiveSectorR2Receipt : W2FiveSectorCellsAreR2
  W2BirthTowersAreR3 : Prop
  W2BirthTowerR3Receipt : W2BirthTowersAreR3
  MEParentSuffixExtensionIsR3 : Prop
  MEParentSuffixR3Receipt : MEParentSuffixExtensionIsR3
  admittedUnmaterializedSuffixIsTypedResidual : Prop
  admittedUnmaterializedSuffixStaysInAdmittedUniverse :
    admittedUnmaterializedSuffixIsTypedResidual → Prop
  admittedUnmaterializedSuffixIsNotR4 :
    admittedUnmaterializedSuffixIsTypedResidual →
      admittedUnmaterializedSuffixStaysInAdmittedUniverse

end UGSLean.SourceRelations
