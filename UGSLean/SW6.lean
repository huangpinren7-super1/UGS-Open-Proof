import Mathlib
import Mathlib.Probability.Kernel.Basic
import UGSLean.Source
import UGSLean.SW1
import UGSLean.GlobalHistoryMeasure

/-!
# SW6 — W2 third-birth source, non-B3 cell and typed residual receipts

AnTT source: `UGS-Rattle/antt/src/SW6.antt`.
This module ports the source-indexed R3 subrow, positive non-B3 source cell,
transverse root-order certificate, and same-point event/pointer identity.
PG-3G and SW7B are not asserted here.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal ProbabilityTheory

namespace UGSLean.SW6

open UGSLean.Source
open UGSLean.SW1

universe uP uZ uO uS uF uR uG uK uV uH uB uST uT

/-- One source-indexed W2 Q3|1,2 kernel and its original D3 denominator. -/
structure SW6W2ThirdBirthSource
    (Parent : Type uP) (ThirdBirthMark : Type uZ) (OwnerPair : Type uO)
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    [MeasurableSpace Parent] [MeasurableSpace ThirdBirthMark] where
  W2MotherSourceId : SourceIdentity SourceToken
  contextN : ℕ
  contextNIs101 : contextN = 101
  contextP : ℕ
  contextPIsZero : contextP = 0
  R3SourceMeasure : SW1R3ConditionalSourceMeasure Parent ThirdBirthMark
  originalSourceIdentityOfPair : Parent × ThirdBirthMark → SourceIdentity SourceToken
  originalSourceIsPreserved :
    ∀ pair, originalSourceIdentityOfPair pair = source
  d3OwnerPair : OwnerPair
  ownerPairSourceIdentity : OwnerPair → SourceIdentity SourceToken
  d3OwnerPairIsSourceNative : ownerPairSourceIdentity d3OwnerPair = source
  T_e23Owner : OwnerPair
  P_e23Owner : OwnerPair
  T_PAareOnePrimitiveOwner :
    T_e23Owner = d3OwnerPair ∧ P_e23Owner = d3OwnerPair
  freshD3ChargeCount : ℕ
  d3OwnerChargedOnce : freshD3ChargeCount = 1

/-- Positive parent box and a uniform positive lower bound on the original Q3 subrow. -/
structure SW6W2PositiveNonB3Cell
    (Parent : Type uP) (ThirdBirthMark : Type uZ) (OwnerPair : Type uO)
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    [MeasurableSpace Parent] [MeasurableSpace ThirdBirthMark]
    (sourceData : SW6W2ThirdBirthSource Parent ThirdBirthMark OwnerPair SourceToken source) where
  positiveParentBox : Set Parent
  positiveParentBoxMeasurable : MeasurableSet positiveParentBox
  positiveParentBoxHasPositiveParentMass :
    sourceData.R3SourceMeasure.parentSourceMeasure positiveParentBox > 0
  D16SelectedThirdMarkBox : Set ThirdBirthMark
  D16BoxMeasurable : MeasurableSet D16SelectedThirdMarkBox
  hardCoreSupport : Set ThirdBirthMark
  scoreSupport : Set ThirdBirthMark
  hardCoreSupportMeasurable : MeasurableSet hardCoreSupport
  scoreSupportMeasurable : MeasurableSet scoreSupport
  D16BoxInsideHardCore : D16SelectedThirdMarkBox ⊆ hardCoreSupport
  D16BoxInsideScoreSupport : D16SelectedThirdMarkBox ⊆ scoreSupport
  conditionalQ3LowerBound : ℝ≥0∞
  conditionalQ3LowerBoundPositive : conditionalQ3LowerBound > 0
  conditionalQ3UniformLowerBound :
    ∀ parent, parent ∈ positiveParentBox →
      sourceData.R3SourceMeasure.Q3ConditionalKernel parent D16SelectedThirdMarkBox
        ≥ conditionalQ3LowerBound
  D16BoxInsideOriginalQ3Subrow :
    ∀ parent, D16SelectedThirdMarkBox ⊆
      sourceData.R3SourceMeasure.Q3SourceDomain parent
  jointNonB3SourceCell : Set (Parent × ThirdBirthMark)
  jointNonB3CellMeasurable : MeasurableSet jointNonB3SourceCell
  nonB3CellHasPositiveOriginalQ3Mass :
    sourceData.R3SourceMeasure.nu3SourceMeasure jointNonB3SourceCell > 0
  normalizedNonB3CellMassPositive :
    ∀ parent, parent ∈ positiveParentBox →
      (sourceData.R3SourceMeasure.D3Value parent)⁻¹ *
        conditionalQ3LowerBound > 0

/-- Certified transverse boundary between the P-sheet roots. -/
structure SW6TransverseRootOrderBoundary (Parent : Type uP) (parent : Parent) where
  FRootGap : ℝ → ℝ
  FRootGapDerivative : ℝ → ℝ
  rootDiscriminant : ℝ → ℝ
  normalXComponent : ℝ → ℝ
  incomingFlux : ℝ → ℝ
  xiLeft : ℝ
  xiRight : ℝ
  xiIntervalOrdered : xiLeft < xiRight
  FLeftNegative : FRootGap xiLeft < 0
  FRightPositive : FRootGap xiRight > 0
  derivativeLower : ℝ
  derivativeUpper : ℝ
  derivativeIntervalPositive : 0 < derivativeLower ∧ derivativeLower ≤ derivativeUpper
  derivativeStaysInInterval :
    ∀ xi, xiLeft ≤ xi → xi ≤ xiRight →
      derivativeLower ≤ FRootGapDerivative xi ∧
      FRootGapDerivative xi ≤ derivativeUpper
  xiStar : ℝ
  xiStarInBracket : xiLeft ≤ xiStar ∧ xiStar ≤ xiRight
  FVanishingAtXiStar : FRootGap xiStar = 0
  discriminantInterval :
    ∀ xi, xiLeft ≤ xi → xi ≤ xiRight →
      (8406179 : ℝ) / 100000000 ≤ rootDiscriminant xi ∧
      rootDiscriminant xi ≤ (8406181 : ℝ) / 100000000
  normalComponentInterval :
    ∀ xi, xiLeft ≤ xi → xi ≤ xiRight →
      (9952070 : ℝ) / 10000000 ≤ normalXComponent xi ∧
      normalXComponent xi ≤ (9952071 : ℝ) / 10000000
  incomingFluxInterval :
    ∀ xi, xiLeft ≤ xi → xi ≤ xiRight →
      (-28993414 : ℝ) / 100000000 ≤ incomingFlux xi ∧
      incomingFlux xi ≤ (-28993412 : ℝ) / 100000000
  B3SidePoint : ℝ
  B3SideHasOriginalRootOrder : FRootGap B3SidePoint < 0
  nonB3SidePoint : ℝ
  nonB3SideHasReversedRootOrder : FRootGap nonB3SidePoint > 0
  nonB3SideGapLowerBound :
    FRootGap nonB3SidePoint > (3955943 : ℝ) / 10000000000

inductive SW6EventAction
  | collide
  | observeOnly
  | identityQuotient
  deriving DecidableEq, Repr

/-- Same-point event, geometry, owner and pointer continuity receipts. -/
structure SW6W2SamePointEventAndPointerReceipt
    (Parent : Type uP) (OwnerPair : Type uO) (Pointer : Type uK)
    (PhysicalLine : Type uV) (RootKey : Type uR) (GeometryId : Type uG)
    (SourceToken : Type uS) (source : SourceIdentity SourceToken) where
  sourceParent : Parent
  e23TGeometryId : GeometryId
  eQ2PGeometryId : GeometryId
  e23PGeometryId : GeometryId
  d3OwnerPair : OwnerPair
  T_e23OwnerPair : OwnerPair
  P_e23OwnerPair : OwnerPair
  TPOwnerAliasIdentity :
    T_e23OwnerPair = d3OwnerPair ∧ P_e23OwnerPair = d3OwnerPair
  T_e23Action : SW6EventAction
  P_eQ2Action : SW6EventAction
  P_eQ2Quotient : SW6EventAction
  P_e23Action : SW6EventAction
  P_eQ2IncomingD2Pointer : Pointer
  P_eQ2OutgoingD2Pointer : Pointer
  P_eQ2IsPointerIdentity : P_eQ2OutgoingD2Pointer = P_eQ2IncomingD2Pointer
  P_e23IncomingD2Pointer : Pointer
  P_e23UsesUnchangedEQ2Pointer :
    P_e23IncomingD2Pointer = P_eQ2OutgoingD2Pointer
  T_e23IncomingD3Line : PhysicalLine
  P_e23IncomingD3Line : PhysicalLine
  TPShareSameD3BirthLine : T_e23IncomingD3Line = P_e23IncomingD3Line
  eQ2RootKey : RootKey
  registeredRootKey : RootKey
  eQ2ConsumesRegisteredRootKey : eQ2RootKey = registeredRootKey
  eventSourceIdentity : SourceIdentity SourceToken
  allEventRowsUseSameSource : eventSourceIdentity = source
  freshD3ChargeCount : ℕ
  TPAliasCostIsOneCharge : freshD3ChargeCount = 1


/-- Typed suffix status: an unexpanded restart suffix is retained as a
destination, not silently treated as a physical successor. -/
inductive SW6SuffixDestination
  | BRestartSuffixUnexpanded
  deriving DecidableEq, Repr

/-- Same-source/same-parent/same-owner typed Q output with unchanged Q3 and D3. -/
structure SW6TypedQOutput
    (Parent : Type uP) (ThirdBirthMark : Type uZ) (OwnerPair : Type uO)
    (Pointer : Type uK) (GeometryId : Type uG) (PhysicalRestart : Type uV)
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (sourceDerivedSuffixId :
      SourceIdentity SourceToken × Parent × OwnerPair × Pointer → GeometryId) where
  physicalTPrefixGeometry : GeometryId
  physicalPPrefixGeometry : GeometryId
  suffixStatus : SW6SuffixDestination
  suffixId : GeometryId
  sameMotherSourceId : SourceIdentity SourceToken
  sameMotherSourceIdentity : sameMotherSourceId = source
  sameParent : Parent
  sameD3OwnerPair : OwnerPair
  samePointerFrontier : Pointer
  suffixIdIsDeterministicSourceDerived :
    suffixId = sourceDerivedSuffixId
      (sameMotherSourceId, sameParent, sameD3OwnerPair, samePointerFrontier)
  originalQ3Submeasure : Measure ThirdBirthMark
  retainedQ3Submeasure : Measure ThirdBirthMark
  suffixKeepsSameQ3Submeasure :
    retainedQ3Submeasure = originalQ3Submeasure
  originalD3Value : ℝ≥0∞
  retainedD3Value : ℝ≥0∞
  suffixKeepsOriginalD3NotReplaced :
    retainedD3Value = originalD3Value
  suffixPhysicalRestart : Option PhysicalRestart
  unexpandedSuffixHasNoPhysicalRestart :
    suffixPhysicalRestart = none

/-- Total output distinguishes physical patch and typed residual. -/
inductive SW6TotalPatchOutput
    (PhysicalOutput TypedResidualOutput : Type)
  | physicalPatch : PhysicalOutput → SW6TotalPatchOutput PhysicalOutput TypedResidualOutput
  | typedResidual : TypedResidualOutput → SW6TotalPatchOutput PhysicalOutput TypedResidualOutput
  deriving Repr

/-- Global D15–D18 PatchGen: least rational patch on the regular domain,
typed residual on its complement, and R1-invariant source/parent data. -/
structure SW6GlobalPatchGen
    (AdmittedSource : Type uS) (ParentPayload : Type uP)
    (GeometricGerm : Type uG) (RationalPatch : Type uB)
    (PhysicalOutput : Type uO) (TypedResidualOutput : Type uT)
    (SourceToken : Type uST)
    (isSW1SW2Admitted : AdmittedSource → Prop)
    (leftR1Equivalent : AdmittedSource → AdmittedSource → Prop)
    (patchPrecedes : RationalPatch → RationalPatch → Prop)
    [MeasurableSpace AdmittedSource] [MeasurableSpace ParentPayload]
    [MeasurableSpace GeometricGerm] [MeasurableSpace RationalPatch] where
  admittedDomain : Set AdmittedSource
  admittedDomainMeasurable : MeasurableSet admittedDomain
  admittedDomainIsSW1SW2Admitted :
    ∀ source, source ∈ admittedDomain ↔ isSW1SW2Admitted source
  D15GeometricGerm : AdmittedSource → GeometricGerm
  D15GermMeasurable : Measurable D15GeometricGerm
  D16RationalPatchSelector : AdmittedSource → Option RationalPatch
  D16SelectorMeasurable : Measurable D16RationalPatchSelector
  D16LeastPatchPredicate : AdmittedSource → RationalPatch → Prop
  D16SelectorIsLeastAdmissiblePatch :
    ∀ source patch, D16RationalPatchSelector source = some patch →
      D16LeastPatchPredicate source patch ∧
      ∀ candidate, D16LeastPatchPredicate source candidate →
        ¬ patchPrecedes candidate patch
  regularSourceDomain : Set AdmittedSource
  typedResidualSourceDomain : Set AdmittedSource
  regularDomainMeasurable : MeasurableSet regularSourceDomain
  residualDomainMeasurable : MeasurableSet typedResidualSourceDomain
  admittedDomainIsRegularOrResidual :
    ∀ source, source ∈ admittedDomain ↔
      source ∈ regularSourceDomain ∨ source ∈ typedResidualSourceDomain
  regularResidualDisjoint :
    ∀ source, source ∈ regularSourceDomain →
      source ∈ typedResidualSourceDomain → False
  physicalOutput :
    {source : AdmittedSource // source ∈ regularSourceDomain} → PhysicalOutput
  physicalOutputMeasurable : Measurable physicalOutput
  typedResidualOutput :
    {source : AdmittedSource // source ∈ typedResidualSourceDomain} →
      TypedResidualOutput
  typedResidualOutputMeasurable : Measurable typedResidualOutput
  qOutput : AdmittedSource → SW6TotalPatchOutput PhysicalOutput TypedResidualOutput
  qOutputMeasurable : Measurable qOutput
  qOutputIsPhysicalOnRegular :
    ∀ source h, qOutput source =
      SW6TotalPatchOutput.physicalPatch (physicalOutput ⟨source,h⟩)
  qOutputIsResidualOnResidual :
    ∀ source h, qOutput source =
      SW6TotalPatchOutput.typedResidual (typedResidualOutput ⟨source,h⟩)
  sourceIdentity : AdmittedSource → SourceIdentity SourceToken
  sourceIdentityMeasurable : Measurable sourceIdentity
  sourceIdentityR1Naturality :
    ∀ left right, leftR1Equivalent left right →
      sourceIdentity left = sourceIdentity right
  parentData : AdmittedSource → ParentPayload
  parentDataMeasurable : Measurable parentData
  parentDataR1Naturality :
    ∀ left right, leftR1Equivalent left right →
      parentData left = parentData right
  totalizerScopeIsFullSW1SW2AdmittedCarrier :
    ∀ source, source ∈ admittedDomain ↔ isSW1SW2Admitted source


/-- The global history/residual tag is read from the exact PatchGen output. -/
def sw6HistoryOrResidualOfOutput
    {HistoryPayload : Type uH} {PhysicalOutput : Type uO}
    {TypedResidualOutput : Type uR}
    (historyValue : HistoryPayload) :
    SW6TotalPatchOutput PhysicalOutput TypedResidualOutput →
      UGSLean.GlobalHistoryMeasure.UGSII_HistoryOrResidual
        HistoryPayload TypedResidualOutput
  | .physicalPatch _ =>
      UGSLean.GlobalHistoryMeasure.UGSII_HistoryOrResidual.physicalHistory historyValue
  | .typedResidual residual =>
      UGSLean.GlobalHistoryMeasure.UGSII_HistoryOrResidual.typedResidual residual

end UGSLean.SW6
