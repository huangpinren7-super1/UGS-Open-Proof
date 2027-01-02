import UGSLean.Source
import UGSLean.A0
import Mathlib.MeasureTheory.Measure.Map
import Mathlib.MeasureTheory.Constructions.Polish.Basic

/-!
# A1 — canonical marked-source lift of the original A0 mother carrier
AnTT port: UGS-Rattle/antt/src/A1.antt
The raw A0 configuration remains a literal coordinate of each marked record;
the marked law is the pushforward of the same unnormalized A0 mother measure.
-/

open MeasureTheory
open scoped ENNReal

namespace UGSLean.A1

open UGSLean.Source UGSLean.A0

universe uS uM uO uP uC uF uQ uD uA0 uDatum uFin uR

structure A1MarkedSourceRecord
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (A0Space : Type uA0)
    (MarkPayload : Type uM) (OwnerProvenance : Type uO)
    (ParentPayload : Type uP) (ContextPayload : Type uC)
    (PhaseSpaceFibre : Type uF) (SourceCoordinateFibre : Type uQ)
    (DenominatorPayload : Type uD) where
  primitiveConfiguration : A0Space
  primitiveMarkPayload : MarkPayload
  sourceIdentity : SourceIdentity SourceToken
  sourceIdentityIsPrimitive : sourceIdentity = source
  ownerProvenance : OwnerProvenance
  parentData : ParentPayload
  contextData : ContextPayload
  phaseSpaceFibre : PhaseSpaceFibre
  sourceCoordinateFibre : SourceCoordinateFibre
  contextWeight : ℝ≥0∞
  contextDenominator : DenominatorPayload

def a1CanonicalMarkedSourceRecordOfA0
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (A0Space : Type uA0)
    (MarkPayload : Type uM) (OwnerProvenance : Type uO)
    (ParentPayload : Type uP) (ContextPayload : Type uC)
    (PhaseSpaceFibre : Type uF) (SourceCoordinateFibre : Type uQ)
    (DenominatorPayload : Type uD)
    (markPayload : A0Space → MarkPayload)
    (ownerProvenance : A0Space → OwnerProvenance)
    (parentData : A0Space → ParentPayload)
    (contextData : A0Space → ContextPayload)
    (phaseSpaceFibre : A0Space → PhaseSpaceFibre)
    (sourceCoordinateFibre : A0Space → SourceCoordinateFibre)
    (contextWeight : A0Space → ℝ≥0∞)
    (contextDenominator : A0Space → DenominatorPayload) :
    A0Space → A1MarkedSourceRecord SourceToken source A0Space MarkPayload
      OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
      SourceCoordinateFibre DenominatorPayload :=
  fun omega =>
    { primitiveConfiguration := omega
      primitiveMarkPayload := markPayload omega
      sourceIdentity := source
      sourceIdentityIsPrimitive := rfl
      ownerProvenance := ownerProvenance omega
      parentData := parentData omega
      contextData := contextData omega
      phaseSpaceFibre := phaseSpaceFibre omega
      sourceCoordinateFibre := sourceCoordinateFibre omega
      contextWeight := contextWeight omega
      contextDenominator := contextDenominator omega }

theorem a1CanonicalMarkedSourceRecordOfA0PreservesRawSource
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (A0Space : Type uA0)
    (MarkPayload : Type uM) (OwnerProvenance : Type uO)
    (ParentPayload : Type uP) (ContextPayload : Type uC)
    (PhaseSpaceFibre : Type uF) (SourceCoordinateFibre : Type uQ)
    (DenominatorPayload : Type uD)
    (markPayload : A0Space → MarkPayload)
    (ownerProvenance : A0Space → OwnerProvenance)
    (parentData : A0Space → ParentPayload)
    (contextData : A0Space → ContextPayload)
    (phaseSpaceFibre : A0Space → PhaseSpaceFibre)
    (sourceCoordinateFibre : A0Space → SourceCoordinateFibre)
    (contextWeight : A0Space → ℝ≥0∞)
    (contextDenominator : A0Space → DenominatorPayload)
    (omega : A0Space) :
    (a1CanonicalMarkedSourceRecordOfA0 SourceToken source A0Space
      MarkPayload OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
      SourceCoordinateFibre DenominatorPayload markPayload ownerProvenance
      parentData contextData phaseSpaceFibre sourceCoordinateFibre contextWeight
      contextDenominator omega).primitiveConfiguration = omega := rfl

theorem a1CanonicalMarkedSourceRecordOfA0PreservesIdentity
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (A0Space : Type uA0)
    (MarkPayload : Type uM) (OwnerProvenance : Type uO)
    (ParentPayload : Type uP) (ContextPayload : Type uC)
    (PhaseSpaceFibre : Type uF) (SourceCoordinateFibre : Type uQ)
    (DenominatorPayload : Type uD)
    (markPayload : A0Space → MarkPayload)
    (ownerProvenance : A0Space → OwnerProvenance)
    (parentData : A0Space → ParentPayload)
    (contextData : A0Space → ContextPayload)
    (phaseSpaceFibre : A0Space → PhaseSpaceFibre)
    (sourceCoordinateFibre : A0Space → SourceCoordinateFibre)
    (contextWeight : A0Space → ℝ≥0∞)
    (contextDenominator : A0Space → DenominatorPayload)
    (omega : A0Space) :
    (a1CanonicalMarkedSourceRecordOfA0 SourceToken source A0Space
      MarkPayload OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
      SourceCoordinateFibre DenominatorPayload markPayload ownerProvenance
      parentData contextData phaseSpaceFibre sourceCoordinateFibre contextWeight
      contextDenominator omega).sourceIdentity = source := rfl

def a1MarkedSourceMeasureFrom
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {A0Space : Type uA0} {MarkPayload : Type uM}
    {OwnerProvenance : Type uO} {ParentPayload : Type uP}
    {ContextPayload : Type uC} {PhaseSpaceFibre : Type uF}
    {SourceCoordinateFibre : Type uQ} {DenominatorPayload : Type uD}
    [MeasurableSpace A0Space]
    [MeasurableSpace
      (A1MarkedSourceRecord SourceToken source A0Space MarkPayload
        OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
        SourceCoordinateFibre DenominatorPayload)]
    (lift : A0Space →
      A1MarkedSourceRecord SourceToken source A0Space MarkPayload
        OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
        SourceCoordinateFibre DenominatorPayload)
    (a0MotherMeasure : Measure A0Space) :
    Measure (A1MarkedSourceRecord SourceToken source A0Space MarkPayload
      OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
      SourceCoordinateFibre DenominatorPayload) :=
  Measure.map lift a0MotherMeasure

/-- A source-preserving marked lift automatically has the original A0
measure as its primitive marginal. This follows from the pushforward
definition and exact retraction of the lift by the primitive projection. -/
theorem a1MarkedSourceMeasureFrom_primitiveMarginal
    {A0Space MarkedRecord : Type*}
    [MeasurableSpace A0Space] [MeasurableSpace MarkedRecord]
    (lift : A0Space → MarkedRecord) (primitiveProjection : MarkedRecord → A0Space)
    (a0MotherMeasure : Measure A0Space)
    (liftMeasurable : Measurable lift)
    (primitiveProjectionMeasurable : Measurable primitiveProjection)
    (primitiveProjectionIsRetraction :
      ∀ omega, primitiveProjection (lift omega) = omega) :
    Measure.map primitiveProjection
        (a1MarkedSourceMeasureFrom lift a0MotherMeasure) =
      a0MotherMeasure := by
  rw [a1MarkedSourceMeasureFrom]
  rw [← Measure.map_map primitiveProjectionMeasurable liftMeasurable]
  have hComposition :
      primitiveProjection ∘ lift = id := by
    funext omega
    exact primitiveProjectionIsRetraction omega
  rw [hComposition, Measure.map_id]



/-- Full marked-source lift, retaining the exact A0 marginal and factorial
insertion law as explicit source-native receipts. -/
structure A1CanonicalMarkedSourceLiftGeneric
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (A0Space A0Datum : Type*)
    (MarkPayload : Type uM) (OwnerProvenance : Type uO)
    (ParentPayload : Type uP) (ContextPayload : Type uC)
    (PhaseSpaceFibre : Type uF) (SourceCoordinateFibre : Type uQ)
    (DenominatorPayload : Type uD)
    (epsilon : ℝ≥0) (primitiveSource : A0Datum)
    (a0MotherMeasure : A0Datum → Measure A0Space)
    (FiniteConfiguration : ℕ → Type uFin)
    (rawFiniteConfiguration : (n : ℕ) → FiniteConfiguration n → A0Space)
    (FactorialInsertionReceipt : ℕ → Type uR)
    [MeasurableSpace A0Space]
    [MeasurableSpace
      (A1MarkedSourceRecord SourceToken source A0Space MarkPayload
        OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
        SourceCoordinateFibre DenominatorPayload)] where
  primitiveSourceStandardBorel : StandardBorelSpace A0Space
  markedSourceStandardBorel :
    StandardBorelSpace
      (A1MarkedSourceRecord SourceToken source A0Space MarkPayload
        OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
        SourceCoordinateFibre DenominatorPayload)
  markedSourceLift : A0Space →
    A1MarkedSourceRecord SourceToken source A0Space MarkPayload
      OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
      SourceCoordinateFibre DenominatorPayload
  markedSourceLiftMeasurable : Measurable markedSourceLift
  primitiveProjection :
    A1MarkedSourceRecord SourceToken source A0Space MarkPayload
      OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
      SourceCoordinateFibre DenominatorPayload → A0Space
  primitiveProjectionMeasurable : Measurable primitiveProjection
  primitiveProjectionIsRecordCoordinate :
    ∀ record, primitiveProjection record = record.primitiveConfiguration
  liftPreservesPrimitiveSource :
    ∀ omega, primitiveProjection (markedSourceLift omega) = omega
  liftPreservesSourceIdentity :
    ∀ omega, (markedSourceLift omega).sourceIdentity = source
  markedSourceMeasure :
    Measure (A1MarkedSourceRecord SourceToken source A0Space MarkPayload
      OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
      SourceCoordinateFibre DenominatorPayload)
  markedSourceMeasureIsOriginalA0Pushforward :
    markedSourceMeasure =
      a1MarkedSourceMeasureFrom markedSourceLift (a0MotherMeasure primitiveSource)
  factorialInsertedRecord :
    (n : ℕ) → FiniteConfiguration n →
      A1MarkedSourceRecord SourceToken source A0Space MarkPayload
        OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
        SourceCoordinateFibre DenominatorPayload
  factorialInsertedRecordUsesSameLift :
    ∀ n config,
      factorialInsertedRecord n config =
        markedSourceLift (rawFiniteConfiguration n config)
  factorialInsertedRecordRawSource :
    ∀ n config,
      (factorialInsertedRecord n config).primitiveConfiguration =
        rawFiniteConfiguration n config
  factorialInsertionLaw :
    (n : ℕ) → FactorialInsertionReceipt n

def a1CanonicalMarkedSourceLiftOfMaps
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (A0Space A0Datum : Type*)
    (MarkPayload : Type uM) (OwnerProvenance : Type uO)
    (ParentPayload : Type uP) (ContextPayload : Type uC)
    (PhaseSpaceFibre : Type uF) (SourceCoordinateFibre : Type uQ)
    (DenominatorPayload : Type uD)
    (epsilon : ℝ≥0) (primitiveSource : A0Datum)
    (a0MotherMeasure : A0Datum → Measure A0Space)
    (FiniteConfiguration : ℕ → Type uFin)
    (rawFiniteConfiguration : (n : ℕ) → FiniteConfiguration n → A0Space)
    (FactorialInsertionReceipt : ℕ → Type uR)
    [MeasurableSpace A0Space]
    [MeasurableSpace
      (A1MarkedSourceRecord SourceToken source A0Space MarkPayload
        OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
        SourceCoordinateFibre DenominatorPayload)]
    (markPayload : A0Space → MarkPayload)
    (ownerProvenance : A0Space → OwnerProvenance)
    (parentData : A0Space → ParentPayload)
    (contextData : A0Space → ContextPayload)
    (phaseSpaceFibre : A0Space → PhaseSpaceFibre)
    (sourceCoordinateFibre : A0Space → SourceCoordinateFibre)
    (contextWeight : A0Space → ℝ≥0∞)
    (contextDenominator : A0Space → DenominatorPayload)
    (liftMeasurable :
      Measurable (a1CanonicalMarkedSourceRecordOfA0 SourceToken source A0Space
        MarkPayload OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
        SourceCoordinateFibre DenominatorPayload markPayload ownerProvenance
        parentData contextData phaseSpaceFibre sourceCoordinateFibre contextWeight
        contextDenominator))
    (primitiveProjectionMeasurable :
      Measurable (fun record :
        A1MarkedSourceRecord SourceToken source A0Space MarkPayload
          OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
          SourceCoordinateFibre DenominatorPayload =>
        record.primitiveConfiguration))
    (primitiveSourceStandardBorel : StandardBorelSpace A0Space)
    (markedSourceStandardBorel :
      StandardBorelSpace
        (A1MarkedSourceRecord SourceToken source A0Space MarkPayload
          OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
          SourceCoordinateFibre DenominatorPayload))
    (factorialInsertionLaw : (n : ℕ) → FactorialInsertionReceipt n) :
    A1CanonicalMarkedSourceLiftGeneric SourceToken source A0Space A0Datum
      MarkPayload OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
      SourceCoordinateFibre DenominatorPayload epsilon primitiveSource
      a0MotherMeasure FiniteConfiguration rawFiniteConfiguration
      FactorialInsertionReceipt :=
  let lift := a1CanonicalMarkedSourceRecordOfA0 SourceToken source A0Space
    MarkPayload OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
    SourceCoordinateFibre DenominatorPayload markPayload ownerProvenance
    parentData contextData phaseSpaceFibre sourceCoordinateFibre contextWeight
    contextDenominator
  { primitiveSourceStandardBorel := primitiveSourceStandardBorel
    markedSourceStandardBorel := markedSourceStandardBorel
    markedSourceLift := lift
    markedSourceLiftMeasurable := liftMeasurable
    primitiveProjection := fun record => record.primitiveConfiguration
    primitiveProjectionMeasurable := primitiveProjectionMeasurable
    primitiveProjectionIsRecordCoordinate := fun record => rfl
    liftPreservesPrimitiveSource := fun omega => rfl
    liftPreservesSourceIdentity := fun omega => rfl
    markedSourceMeasure := a1MarkedSourceMeasureFrom lift (a0MotherMeasure primitiveSource)
    markedSourceMeasureIsOriginalA0Pushforward := rfl
    factorialInsertedRecord := fun n config => lift (rawFiniteConfiguration n config)
    factorialInsertedRecordUsesSameLift := fun n config => rfl
    factorialInsertedRecordRawSource := fun n config => rfl
    factorialInsertionLaw := factorialInsertionLaw }


namespace A1CanonicalMarkedSourceLiftGeneric

variable
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {A0Space A0Datum : Type*}
    {MarkPayload : Type uM} {OwnerProvenance : Type uO}
    {ParentPayload : Type uP} {ContextPayload : Type uC}
    {PhaseSpaceFibre : Type uF} {SourceCoordinateFibre : Type uQ}
    {DenominatorPayload : Type uD}
    {epsilon : ℝ≥0} {primitiveSource : A0Datum}
    {a0MotherMeasure : A0Datum → Measure A0Space}
    {FiniteConfiguration : ℕ → Type uFin}
    {rawFiniteConfiguration : (n : ℕ) → FiniteConfiguration n → A0Space}
    {FactorialInsertionReceipt : ℕ → Type uR}
    [MeasurableSpace A0Space]
    [MeasurableSpace
      (A1MarkedSourceRecord SourceToken source A0Space MarkPayload
        OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
        SourceCoordinateFibre DenominatorPayload)]
    (lift : A1CanonicalMarkedSourceLiftGeneric SourceToken source A0Space
      A0Datum MarkPayload OwnerProvenance ParentPayload ContextPayload
      PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload epsilon
      primitiveSource a0MotherMeasure FiniteConfiguration rawFiniteConfiguration
      FactorialInsertionReceipt)

/-- The primitive marginal is the original A0 mother measure. -/
theorem primitiveMarginalPreserved :
    Measure.map lift.primitiveProjection lift.markedSourceMeasure =
      a0MotherMeasure primitiveSource := by
  rw [lift.markedSourceMeasureIsOriginalA0Pushforward]
  exact a1MarkedSourceMeasureFrom_primitiveMarginal
    lift.markedSourceLift lift.primitiveProjection
    (a0MotherMeasure primitiveSource) lift.markedSourceLiftMeasurable
    lift.primitiveProjectionMeasurable lift.liftPreservesPrimitiveSource

end A1CanonicalMarkedSourceLiftGeneric

/-- A1 specialization whose mother source is the original A0 grand-canonical
measure and whose factorial receipt is the A0 restricted insertion measure. -/
abbrev A1OriginalMarkedSourceLift
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (MarkPayload : Type uM) (OwnerProvenance : Type uO)
    (ParentPayload : Type uP) (ContextPayload : Type uC)
    (PhaseSpaceFibre : Type uF) (SourceCoordinateFibre : Type uQ)
    (DenominatorPayload : Type uD) (epsilon : ℝ≥0)
    (primitiveSource : A0OriginalSourceDatum) :=
  A1CanonicalMarkedSourceLiftGeneric SourceToken source A0GrandCanonicalSpace
    A0OriginalSourceDatum MarkPayload OwnerProvenance ParentPayload
    ContextPayload PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload
    epsilon primitiveSource (fun datum => a0OriginalGrandCanonicalMeasure epsilon datum)
    A0FiniteConfiguration (fun n configuration => Sigma.mk n configuration)
    (fun n => Measure (A0FiniteConfiguration n))

/-- The specialized A1 marked law is exactly the pushforward law stored in
the lift, with the original A0 mother source as its input. -/
def a1OriginalMarkedSourceMeasure
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {MarkPayload : Type uM} {OwnerProvenance : Type uO}
    {ParentPayload : Type uP} {ContextPayload : Type uC}
    {PhaseSpaceFibre : Type uF} {SourceCoordinateFibre : Type uQ}
    {DenominatorPayload : Type uD} {epsilon : ℝ≥0}
    {primitiveSource : A0OriginalSourceDatum}
    (lift : A1OriginalMarkedSourceLift SourceToken source MarkPayload
      OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
      SourceCoordinateFibre DenominatorPayload epsilon primitiveSource) :
    Measure (A1MarkedSourceRecord SourceToken source A0GrandCanonicalSpace
      MarkPayload OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
      SourceCoordinateFibre DenominatorPayload) :=
  lift.markedSourceMeasure

/-- The A1 factorial-insertion receipt is the A0 source-restricted measure
for the same ordered insertion count. -/
def a1OriginalFactorialInsertionMeasureReceipt
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {MarkPayload : Type uM} {OwnerProvenance : Type uO}
    {ParentPayload : Type uP} {ContextPayload : Type uC}
    {PhaseSpaceFibre : Type uF} {SourceCoordinateFibre : Type uQ}
    {DenominatorPayload : Type uD} {epsilon : ℝ≥0}
    {primitiveSource : A0OriginalSourceDatum}
    (lift : A1OriginalMarkedSourceLift SourceToken source MarkPayload
      OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
      SourceCoordinateFibre DenominatorPayload epsilon primitiveSource)
    (n : ℕ) : Measure (A0FiniteConfiguration n) :=
  lift.factorialInsertionLaw n


/-- Source-specific A1 constructor from component maps. The marked law is
pushed forward from the original A0 grand-canonical mother measure, and
the insertion receipt is the same A0 hard-core-restricted measure. -/
noncomputable def a1OriginalMarkedSourceLiftOfMaps
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (MarkPayload : Type uM) (OwnerProvenance : Type uO)
    (ParentPayload : Type uP) (ContextPayload : Type uC)
    (PhaseSpaceFibre : Type uF) (SourceCoordinateFibre : Type uQ)
    (DenominatorPayload : Type uD) (epsilon : ℝ≥0)
    (primitiveSource : A0OriginalSourceDatum)
    [MeasurableSpace A0GrandCanonicalSpace]
    [MeasurableSpace
      (A1MarkedSourceRecord SourceToken source A0GrandCanonicalSpace
        MarkPayload OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
        SourceCoordinateFibre DenominatorPayload)]
    (markPayload : A0GrandCanonicalSpace → MarkPayload)
    (ownerProvenance : A0GrandCanonicalSpace → OwnerProvenance)
    (parentData : A0GrandCanonicalSpace → ParentPayload)
    (contextData : A0GrandCanonicalSpace → ContextPayload)
    (phaseSpaceFibre : A0GrandCanonicalSpace → PhaseSpaceFibre)
    (sourceCoordinateFibre : A0GrandCanonicalSpace → SourceCoordinateFibre)
    (contextWeight : A0GrandCanonicalSpace → ℝ≥0∞)
    (contextDenominator : A0GrandCanonicalSpace → DenominatorPayload)
    (liftMeasurable :
      Measurable (a1CanonicalMarkedSourceRecordOfA0 SourceToken source
        A0GrandCanonicalSpace MarkPayload OwnerProvenance ParentPayload
        ContextPayload PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload
        markPayload ownerProvenance parentData contextData phaseSpaceFibre
        sourceCoordinateFibre contextWeight contextDenominator))
    (primitiveProjectionMeasurable :
      Measurable (fun record :
        A1MarkedSourceRecord SourceToken source A0GrandCanonicalSpace
          MarkPayload OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
          SourceCoordinateFibre DenominatorPayload =>
        record.primitiveConfiguration))
    (primitiveSourceStandardBorel : StandardBorelSpace A0GrandCanonicalSpace)
    (markedSourceStandardBorel :
      StandardBorelSpace
        (A1MarkedSourceRecord SourceToken source A0GrandCanonicalSpace
          MarkPayload OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
          SourceCoordinateFibre DenominatorPayload))
    :
    A1OriginalMarkedSourceLift SourceToken source MarkPayload OwnerProvenance
      ParentPayload ContextPayload PhaseSpaceFibre SourceCoordinateFibre
      DenominatorPayload epsilon primitiveSource :=
  a1CanonicalMarkedSourceLiftOfMaps SourceToken source A0GrandCanonicalSpace
    A0OriginalSourceDatum MarkPayload OwnerProvenance ParentPayload ContextPayload
    PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload epsilon primitiveSource
    (fun datum => a0OriginalGrandCanonicalMeasure epsilon datum)
    A0FiniteConfiguration (fun n configuration => Sigma.mk n configuration)
    (fun n => Measure (A0FiniteConfiguration n))
    markPayload ownerProvenance parentData contextData phaseSpaceFibre
    sourceCoordinateFibre contextWeight contextDenominator
    liftMeasurable primitiveProjectionMeasurable
    primitiveSourceStandardBorel markedSourceStandardBorel
    (fun n => a0FactorialInsertionMeasure epsilon
      primitiveSource.density primitiveSource.density_h1 n)


/-! ## AnTT source-spelling projections -/

/-- Source-spelling projection: the canonical record preserves the raw A0
configuration literally. -/
theorem a1CanonicalMarkedSourceRecordOfA0_preserves_raw_source
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (A0Space : Type uA0) (MarkPayload : Type uM)
    (OwnerProvenance : Type uO) (ParentPayload : Type uP)
    (ContextPayload : Type uC) (PhaseSpaceFibre : Type uF)
    (SourceCoordinateFibre : Type uQ) (DenominatorPayload : Type uD)
    (markPayload : A0Space → MarkPayload)
    (ownerProvenance : A0Space → OwnerProvenance)
    (parentData : A0Space → ParentPayload)
    (contextData : A0Space → ContextPayload)
    (phaseSpaceFibre : A0Space → PhaseSpaceFibre)
    (sourceCoordinateFibre : A0Space → SourceCoordinateFibre)
    (contextWeight : A0Space → ℝ≥0∞)
    (contextDenominator : A0Space → DenominatorPayload)
    (omega : A0Space) :
    (a1CanonicalMarkedSourceRecordOfA0 SourceToken source A0Space
      MarkPayload OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
      SourceCoordinateFibre DenominatorPayload markPayload ownerProvenance
      parentData contextData phaseSpaceFibre sourceCoordinateFibre contextWeight
      contextDenominator omega).primitiveConfiguration = omega :=
  a1CanonicalMarkedSourceRecordOfA0PreservesRawSource
    SourceToken source A0Space MarkPayload OwnerProvenance ParentPayload
    ContextPayload PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload
    markPayload ownerProvenance parentData contextData phaseSpaceFibre
    sourceCoordinateFibre contextWeight contextDenominator omega

/-- Source-spelling projection: the canonical record preserves the immutable
source identity. -/
theorem a1CanonicalMarkedSourceRecordOfA0_preserves_identity
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (A0Space : Type uA0) (MarkPayload : Type uM)
    (OwnerProvenance : Type uO) (ParentPayload : Type uP)
    (ContextPayload : Type uC) (PhaseSpaceFibre : Type uF)
    (SourceCoordinateFibre : Type uQ) (DenominatorPayload : Type uD)
    (markPayload : A0Space → MarkPayload)
    (ownerProvenance : A0Space → OwnerProvenance)
    (parentData : A0Space → ParentPayload)
    (contextData : A0Space → ContextPayload)
    (phaseSpaceFibre : A0Space → PhaseSpaceFibre)
    (sourceCoordinateFibre : A0Space → SourceCoordinateFibre)
    (contextWeight : A0Space → ℝ≥0∞)
    (contextDenominator : A0Space → DenominatorPayload)
    (omega : A0Space) :
    (a1CanonicalMarkedSourceRecordOfA0 SourceToken source A0Space
      MarkPayload OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
      SourceCoordinateFibre DenominatorPayload markPayload ownerProvenance
      parentData contextData phaseSpaceFibre sourceCoordinateFibre contextWeight
      contextDenominator omega).sourceIdentity = source :=
  a1CanonicalMarkedSourceRecordOfA0PreservesIdentity
    SourceToken source A0Space MarkPayload OwnerProvenance ParentPayload
    ContextPayload PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload
    markPayload ownerProvenance parentData contextData phaseSpaceFibre
    sourceCoordinateFibre contextWeight contextDenominator omega

/-- The AnTT constructor spelling points to the same component-map constructor. -/
abbrev a1CanonicalMarkedSourceLiftOfA0Maps :=
  a1CanonicalMarkedSourceLiftOfMaps


/-- Exact AnTT projection of the raw A0 configuration carried by an
A1 factorial-insertion record. This uses the A0-specialized lift, not the
generic carrier's independently chosen raw-configuration map. -/
theorem a1FactorialInsertionRawSource
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {MarkPayload : Type uM} {OwnerProvenance : Type uO}
    {ParentPayload : Type uP} {ContextPayload : Type uC}
    {PhaseSpaceFibre : Type uF} {SourceCoordinateFibre : Type uQ}
    {DenominatorPayload : Type uD} {epsilon : ℝ≥0}
    {primitiveSource : A0OriginalSourceDatum}
    (lift : A1OriginalMarkedSourceLift SourceToken source MarkPayload
      OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
      SourceCoordinateFibre DenominatorPayload epsilon primitiveSource)
    (h : ℕ) (Z : A0FiniteConfiguration h) :
    (lift.factorialInsertedRecord h Z).primitiveConfiguration =
      Sigma.mk h Z :=
  lift.factorialInsertedRecordRawSource h Z


/-! ## Exact A1 source record: fixed A0 mother measure and radius -/

/-- Faithful fixed-source A1 record. The A0 carrier, source datum, radius,
and positive-radius witness are fixed parameters, rather than independently
selectable mother measures or generic configuration families.

The explicit `rootBounds` parameter records the finite-root input currently
required by the Lean probability-measure normalization. It is not an
additional mathematical hypothesis in the AnTT source interface; it exposes
the dependency that the A0 port still has to eliminate by completing A0.1. -/
structure A1CanonicalMarkedSourceLift
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (MarkPayload : Type uM) (OwnerProvenance : Type uO)
    (ParentPayload : Type uP) (ContextPayload : Type uC)
    (PhaseSpaceFibre : Type uF) (SourceCoordinateFibre : Type uQ)
    (DenominatorPayload : Type uD)
    (epsilon : ℝ≥0) (hepsilon : epsilon ≠ 0)
    (primitiveSource : A0OriginalSourceDatum)
    [MeasurableSpace A0GrandCanonicalSpace]
    [MeasurableSpace
      (A1MarkedSourceRecord SourceToken source A0GrandCanonicalSpace
        MarkPayload OwnerProvenance ParentPayload ContextPayload
        PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload)] where
  /-- Lean-side finite-root normalization dependency. The AnTT source
  record has no independent root-bounds parameter; this field is discharged
  when the A0 exponential-series source bound is ported. -/
  rootBounds : A0RootPartitionFinitePositive epsilon
    primitiveSource.density primitiveSource.density_h1
  primitive_source_standard_borel :
    StandardBorelSpace A0GrandCanonicalSpace
  marked_source_standard_borel :
    StandardBorelSpace
      (A1MarkedSourceRecord SourceToken source A0GrandCanonicalSpace
        MarkPayload OwnerProvenance ParentPayload ContextPayload
        PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload)
  marked_source_lift : A0GrandCanonicalSpace →
    A1MarkedSourceRecord SourceToken source A0GrandCanonicalSpace
      MarkPayload OwnerProvenance ParentPayload ContextPayload
      PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload
  marked_source_lift_measurable : Measurable marked_source_lift
  primitive_projection :
    A1MarkedSourceRecord SourceToken source A0GrandCanonicalSpace
      MarkPayload OwnerProvenance ParentPayload ContextPayload
      PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload →
      A0GrandCanonicalSpace
  primitive_projection_measurable : Measurable primitive_projection
  primitive_projection_is_record_coordinate :
    ∀ r, primitive_projection r = r.primitiveConfiguration
  lift_preserves_primitive_source :
    ∀ omega, primitive_projection (marked_source_lift omega) = omega
  lift_preserves_source_identity :
    ∀ omega, (marked_source_lift omega).sourceIdentity = source
  marked_source_measure :
    Measure (A1MarkedSourceRecord SourceToken source A0GrandCanonicalSpace
      MarkPayload OwnerProvenance ParentPayload ContextPayload
      PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload)
  marked_source_measure_is_original_A0_pushforward :
    marked_source_measure =
      a1MarkedSourceMeasureFrom marked_source_lift
        (a0OriginalGrandCanonicalMeasure epsilon primitiveSource)
  factorial_inserted_record :
    (h : ℕ) → A0FiniteConfiguration h →
      A1MarkedSourceRecord SourceToken source A0GrandCanonicalSpace
        MarkPayload OwnerProvenance ParentPayload ContextPayload
        PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload
  factorial_inserted_record_uses_same_lift :
    ∀ h Z, factorial_inserted_record h Z = marked_source_lift (Sigma.mk h Z)
  factorial_inserted_record_raw_source :
    ∀ h Z, (factorial_inserted_record h Z).primitiveConfiguration = Sigma.mk h Z
  factorial_insertion_law :
    ∀ (h : ℕ) (Phi : A0FiniteConfiguration h → ℝ≥0∞),
      Measurable Phi →
      (↑ℝ≥0∞ ((a0Activity epsilon) ^ h)⁻¹) *
        a0OrderedInsertionExpectation epsilon primitiveSource.density
          primitiveSource.density_h1 rootBounds h Phi =
      ∫⁻ Z, Phi Z * a0FactorialInsertionDensity epsilon hepsilon
        primitiveSource.density primitiveSource.density_h1 h Z
        ∂(a0MarkTupleVolume h)

namespace A1CanonicalMarkedSourceLift

variable
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {MarkPayload : Type uM} {OwnerProvenance : Type uO}
    {ParentPayload : Type uP} {ContextPayload : Type uC}
    {PhaseSpaceFibre : Type uF} {SourceCoordinateFibre : Type uQ}
    {DenominatorPayload : Type uD} {epsilon : ℝ≥0}
    {hepsilon : epsilon ≠ 0} {primitiveSource : A0OriginalSourceDatum}
    [MeasurableSpace A0GrandCanonicalSpace]
    [MeasurableSpace
      (A1MarkedSourceRecord SourceToken source A0GrandCanonicalSpace
        MarkPayload OwnerProvenance ParentPayload ContextPayload
        PhaseSpaceFibre SourceCoordinateFibre DenominatorPayload)]
    (lift : A1CanonicalMarkedSourceLift SourceToken source MarkPayload
      OwnerProvenance ParentPayload ContextPayload PhaseSpaceFibre
      SourceCoordinateFibre DenominatorPayload epsilon hepsilon primitiveSource)

/-- The fixed A1 marked-source lift preserves its original A0 marginal,
derived from the pushforward and primitive-coordinate retraction. -/
theorem primitive_marginal_preserved :
    Measure.map lift.primitive_projection lift.marked_source_measure =
      a0OriginalGrandCanonicalMeasure epsilon primitiveSource := by
  rw [lift.marked_source_measure_is_original_A0_pushforward]
  exact a1MarkedSourceMeasureFrom_primitiveMarginal
    lift.marked_source_lift lift.primitive_projection
    (a0OriginalGrandCanonicalMeasure epsilon primitiveSource)
    lift.marked_source_lift_measurable
    lift.primitive_projection_measurable
    lift.lift_preserves_primitive_source

end A1CanonicalMarkedSourceLift


/-- Original-source specialization of the migrated fixed-parameter
A1 primary record. -/
abbrev A1OriginalMarkedSourceLiftFixed
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (MarkPayload : Type uM) (OwnerProvenance : Type uO)
    (ParentPayload : Type uP) (ContextPayload : Type uC)
    (PhaseSpaceFibre : Type uF) (SourceCoordinateFibre : Type uQ)
    (DenominatorPayload : Type uD) (epsilon : ℝ≥0)
    (hepsilon : epsilon ≠ 0) (primitiveSource : A0OriginalSourceDatum) :=
  A1CanonicalMarkedSourceLift SourceToken source MarkPayload OwnerProvenance
    ParentPayload ContextPayload PhaseSpaceFibre SourceCoordinateFibre
    DenominatorPayload epsilon hepsilon primitiveSource


end UGSLean.A1
