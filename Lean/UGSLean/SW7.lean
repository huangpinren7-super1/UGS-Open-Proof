import Mathlib
import UGSLean.Source
import UGSLean.D37
import UGSLean.D37Closure
import UGSLean.D37SourceClosure
import UGSLean.UGSID37Theorem31Construction

/-!
# SW7 — Books-native finite-to-countable lifting interface

Mathematical authority: UGS Special Edition Part I, §6.4
(“SW7 and countable lifting”).  SW7 uses complete probability rows,
finite-prefix projections and consistent source/history/atlas maps to lift
the declared finite-level carrier to a countable path carrier.  D37 supplies
the corresponding countable path-measure theory.

This is a statement-level Lean port only.  It creates no concrete source,
path law, atlas instance or proof.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal

namespace UGSLean.SW7

open UGSLean.Source

/-- Books §6.4: finite complete rows and consistent prefix laws on one
declared source/history/atlas carrier. -/
structure SW7BooksFiniteToCountableLift
    (SourceToken : Type*)
    (source : SourceIdentity SourceToken)
    (Path : ℕ → Type*)
    (HistoryView AtlasView : ℕ → Type*)
    (CountablePath : Type*)
    [∀ n, MeasurableSpace (Path n)]
    [∀ n, MeasurableSpace (HistoryView n)]
    [∀ n, MeasurableSpace (AtlasView n)]
    [MeasurableSpace CountablePath] where
  completeStageKernel : (n : ℕ) → Kernel (Path n) (Path (n + 1))
  completeStageKernelIsProbability :
    ∀ n, IsMarkovKernel (completeStageKernel n)
  completePhysicalAndTypedResidualRow : Prop
  initialFinitePathLaw : Measure (Path 0)
  finitePathLaw : (n : ℕ) → Measure (Path n)
  finitePathLawAtZero : finitePathLaw 0 = initialFinitePathLaw
  finitePathLawsAreProbability :
    ∀ n, finitePathLaw n Set.univ = 1
  finitePathLawIsGeneratedBySameCompleteStageKernel : Prop
  prefixProjection : (m n : ℕ) → m ≤ n → Path n → Path m
  prefixProjectionIsMeasurable :
    ∀ m n (h : m ≤ n), Measurable (prefixProjection m n h)
  finitePathLawsArePrefixConsistent :
    ∀ m n (h : m ≤ n),
      Measure.map (prefixProjection m n h) (finitePathLaw n) =
        finitePathLaw m
  countablePathMeasure : Measure CountablePath
  countablePathMeasureIsProbability : countablePathMeasure Set.univ = 1
  countablePrefixProjection : (n : ℕ) → CountablePath → Path n
  countablePrefixProjectionIsMeasurable :
    ∀ n, Measurable (countablePrefixProjection n)
  countablePathHasExactFinitePrefixLaws :
    ∀ n,
      Measure.map (countablePrefixProjection n) countablePathMeasure =
        finitePathLaw n
  countablePathMeasureIsUniqueWithTheseFiniteMarginals : Prop
  sourceIdentityAtFiniteStage : (n : ℕ) → Path n → SourceIdentity SourceToken
  sourceIdentityAtFiniteStageIsFixed :
    ∀ n path, sourceIdentityAtFiniteStage n path = source
  sourceIdentityOnCountablePath : CountablePath → SourceIdentity SourceToken
  sourceIdentityOnCountablePathIsFixed :
    ∀ path, sourceIdentityOnCountablePath path = source
  finiteHistoryView : (n : ℕ) → Path n → HistoryView n
  finiteAtlasView : (n : ℕ) → Path n → AtlasView n
  historyPrefixProjection :
    (m n : ℕ) → m ≤ n → HistoryView n → HistoryView m
  atlasPrefixProjection :
    (m n : ℕ) → m ≤ n → AtlasView n → AtlasView m
  historyViewCommutesWithPathPrefix :
    ∀ m n (h : m ≤ n),
      historyPrefixProjection m n h ∘ finiteHistoryView n =
        finiteHistoryView m ∘ prefixProjection m n h
  atlasViewCommutesWithPathPrefix :
    ∀ m n (h : m ≤ n),
      atlasPrefixProjection m n h ∘ finiteAtlasView n =
        finiteAtlasView m ∘ prefixProjection m n h
  countableHistoryView : (n : ℕ) → CountablePath → HistoryView n
  countableAtlasView : (n : ℕ) → CountablePath → AtlasView n
  countableHistoryViewIsFinitePrefixReadout :
    ∀ n, countableHistoryView n =
      finiteHistoryView n ∘ countablePrefixProjection n
  countableAtlasViewIsFinitePrefixReadout :
    ∀ n, countableAtlasView n =
      finiteAtlasView n ∘ countablePrefixProjection n
  sourceHistoryAtlasMapsUseOnePrimitiveCarrier : Prop
  finiteToCountableLiftIsRestrictedToDeclaredCarrier : Prop
  noBranchEnumerationOrNewSourceMeasureIsIntroduced : Prop

/-- The joint SW7/D37 statement: SW7's source/history/atlas lifting uses
the same complete D37 path law and its finite-prefix projections. -/
structure SW7BooksD37JointClosure
    (SourceToken : Type*)
    (source : SourceIdentity SourceToken)
    (Path : ℕ → Type*)
    (HistoryView AtlasView : ℕ → Type*)
    (CountablePath : Type*)
    [∀ n, MeasurableSpace (Path n)]
    [∀ n, MeasurableSpace (HistoryView n)]
    [∀ n, MeasurableSpace (AtlasView n)]
    [MeasurableSpace CountablePath] where
  SW7FiniteToCountable :
    SW7BooksFiniteToCountableLift SourceToken source Path
      HistoryView AtlasView CountablePath
  D37UsesSameCompleteStageKernels : Prop
  D37UsesSameFinitePrefixProjectionSystem : Prop
  D37CountablePathMeasureIsTheSW7LiftCarrier : Prop
  sourceIdentityHistoryAndAtlasNaturalityPreserved : Prop
  typedResidualDestinationsRemainInTheCountablePath : Prop


/-!
## Concrete D37/A6 history-atlas lift

This receiving layer is indexed by the already-constructed D37 countable path
measure.  History, atlas and typed-residual views are read from its exact
finite prefixes; they do not define a second path carrier or a new path law.
-/

open UGSLean.D37Closure
open UGSLean.D37SourceClosure
open UGSLean.UGSID37Theorem31Construction

/-- SW7 targetwise history/atlas/residual lifting over the actual D37/A6
countable extension.  All three readouts commute with the finite-prefix maps
of the same A6 path system. -/
structure SW7D37A6HistoryAtlasReceiving
    {NativeD37State ObservationValue SourceMark CompleteDestination : Type*}
    {PSC1SourceConditioning PSC2RecursiveInvariance
      PSC3AdmittedFamilyGeneration PSC4CompleteDestinationRow
      PSC5OwnerMeasureIntegrity PSC6BorelProjectiveRegularity : Type*}
    [MeasurableSpace NativeD37State] [MeasurableSpace ObservationValue]
    [MeasurableSpace SourceMark] [MeasurableSpace CompleteDestination]
    {admission : D37SourceNativeAdmission NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity}
    (closure : D37SourceNativePathClosure NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity admission)
    (initialStateMeasureIsProbability : closure.initialStateMeasure Set.univ = 1)
    (output : UGSI_D37Theorem31A6Output closure)
    (SourceToken : Type*) (source : SourceIdentity SourceToken)
    (HistoryView AtlasView ResidualView : ℕ → Type*)
    [∀ n, MeasurableSpace (HistoryView n)]
    [∀ n, MeasurableSpace (AtlasView n)]
    [∀ n, MeasurableSpace (ResidualView n)] where
  finiteHistoryView :
    (n : ℕ) → D37FinitePrefix NativeD37State n → HistoryView n
  finiteAtlasView :
    (n : ℕ) → D37FinitePrefix NativeD37State n → AtlasView n
  finiteTypedResidualView :
    (n : ℕ) → D37FinitePrefix NativeD37State n → ResidualView n
  finiteHistoryViewMeasurable :
    ∀ n, Measurable (finiteHistoryView n)
  finiteAtlasViewMeasurable :
    ∀ n, Measurable (finiteAtlasView n)
  finiteTypedResidualViewMeasurable :
    ∀ n, Measurable (finiteTypedResidualView n)
  historyPrefixProjection :
    (m n : ℕ) → m ≤ n → HistoryView n → HistoryView m
  atlasPrefixProjection :
    (m n : ℕ) → m ≤ n → AtlasView n → AtlasView m
  residualPrefixProjection :
    (m n : ℕ) → m ≤ n → ResidualView n → ResidualView m
  historyPrefixProjectionMeasurable :
    ∀ m n (h : m ≤ n), Measurable (historyPrefixProjection m n h)
  atlasPrefixProjectionMeasurable :
    ∀ m n (h : m ≤ n), Measurable (atlasPrefixProjection m n h)
  residualPrefixProjectionMeasurable :
    ∀ m n (h : m ≤ n), Measurable (residualPrefixProjection m n h)
  historyViewCommutesWithD37Prefix :
    ∀ m n (h : m ≤ n),
      historyPrefixProjection m n h ∘ finiteHistoryView n =
        finiteHistoryView m ∘ output.finiteStageSystem.prefixProjection m n h
  atlasViewCommutesWithD37Prefix :
    ∀ m n (h : m ≤ n),
      atlasPrefixProjection m n h ∘ finiteAtlasView n =
        finiteAtlasView m ∘ output.finiteStageSystem.prefixProjection m n h
  residualViewCommutesWithD37Prefix :
    ∀ m n (h : m ≤ n),
      residualPrefixProjection m n h ∘ finiteTypedResidualView n =
        finiteTypedResidualView m ∘ output.finiteStageSystem.prefixProjection m n h
  sourceIdentityAtFiniteStage :
    (n : ℕ) → D37FinitePrefix NativeD37State n → SourceIdentity SourceToken
  sourceIdentityAtFiniteStageIsFixed :
    ∀ n prefix, sourceIdentityAtFiniteStage n prefix = source

/-- Countable history is the finite-history readout of the canonical D37
prefix; no independently generated history path is introduced. -/
def sw7D37CountableHistoryView
    {NativeD37State ObservationValue SourceMark CompleteDestination : Type*}
    {PSC1SourceConditioning PSC2RecursiveInvariance
      PSC3AdmittedFamilyGeneration PSC4CompleteDestinationRow
      PSC5OwnerMeasureIntegrity PSC6BorelProjectiveRegularity : Type*}
    [MeasurableSpace NativeD37State] [MeasurableSpace ObservationValue]
    [MeasurableSpace SourceMark] [MeasurableSpace CompleteDestination]
    {admission : D37SourceNativeAdmission NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity}
    {closure : D37SourceNativePathClosure NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity admission}
    {hInitial : closure.initialStateMeasure Set.univ = 1}
    {output : UGSI_D37Theorem31A6Output closure}
    {SourceToken : Type*} {source : SourceIdentity SourceToken}
    {HistoryView AtlasView ResidualView : ℕ → Type*}
    [∀ n, MeasurableSpace (HistoryView n)]
    [∀ n, MeasurableSpace (AtlasView n)]
    [∀ n, MeasurableSpace (ResidualView n)]
    (receiving : SW7D37A6HistoryAtlasReceiving closure hInitial output
      SourceToken source HistoryView AtlasView ResidualView)
    (n : ℕ) : (ℕ → NativeD37State) → HistoryView n :=
  receiving.finiteHistoryView n ∘ output.countableExtension.countablePrefixProjection n

/-- Countable atlas is read from the same D37 prefix as the history view. -/
def sw7D37CountableAtlasView
    {NativeD37State ObservationValue SourceMark CompleteDestination : Type*}
    {PSC1SourceConditioning PSC2RecursiveInvariance
      PSC3AdmittedFamilyGeneration PSC4CompleteDestinationRow
      PSC5OwnerMeasureIntegrity PSC6BorelProjectiveRegularity : Type*}
    [MeasurableSpace NativeD37State] [MeasurableSpace ObservationValue]
    [MeasurableSpace SourceMark] [MeasurableSpace CompleteDestination]
    {admission : D37SourceNativeAdmission NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity}
    {closure : D37SourceNativePathClosure NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity admission}
    {hInitial : closure.initialStateMeasure Set.univ = 1}
    {output : UGSI_D37Theorem31A6Output closure}
    {SourceToken : Type*} {source : SourceIdentity SourceToken}
    {HistoryView AtlasView ResidualView : ℕ → Type*}
    [∀ n, MeasurableSpace (HistoryView n)]
    [∀ n, MeasurableSpace (AtlasView n)]
    [∀ n, MeasurableSpace (ResidualView n)]
    (receiving : SW7D37A6HistoryAtlasReceiving closure hInitial output
      SourceToken source HistoryView AtlasView ResidualView)
    (n : ℕ) : (ℕ → NativeD37State) → AtlasView n :=
  receiving.finiteAtlasView n ∘ output.countableExtension.countablePrefixProjection n

/-- Countable typed-residual readout is also taken from the same complete
D37 path, rather than being discarded when physical history is extracted. -/
def sw7D37CountableTypedResidualView
    {NativeD37State ObservationValue SourceMark CompleteDestination : Type*}
    {PSC1SourceConditioning PSC2RecursiveInvariance
      PSC3AdmittedFamilyGeneration PSC4CompleteDestinationRow
      PSC5OwnerMeasureIntegrity PSC6BorelProjectiveRegularity : Type*}
    [MeasurableSpace NativeD37State] [MeasurableSpace ObservationValue]
    [MeasurableSpace SourceMark] [MeasurableSpace CompleteDestination]
    {admission : D37SourceNativeAdmission NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity}
    {closure : D37SourceNativePathClosure NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity admission}
    {hInitial : closure.initialStateMeasure Set.univ = 1}
    {output : UGSI_D37Theorem31A6Output closure}
    {SourceToken : Type*} {source : SourceIdentity SourceToken}
    {HistoryView AtlasView ResidualView : ℕ → Type*}
    [∀ n, MeasurableSpace (HistoryView n)]
    [∀ n, MeasurableSpace (AtlasView n)]
    [∀ n, MeasurableSpace (ResidualView n)]
    (receiving : SW7D37A6HistoryAtlasReceiving closure hInitial output
      SourceToken source HistoryView AtlasView ResidualView)
    (n : ℕ) : (ℕ → NativeD37State) → ResidualView n :=
  receiving.finiteTypedResidualView n ∘ output.countableExtension.countablePrefixProjection n


/-- The countable history readout is Borel because it is the composition
of the finite Borel history map and the canonical measurable D37 prefix. -/
theorem sw7D37CountableHistoryViewMeasurable
    {NativeD37State ObservationValue SourceMark CompleteDestination : Type*}
    {PSC1SourceConditioning PSC2RecursiveInvariance
      PSC3AdmittedFamilyGeneration PSC4CompleteDestinationRow
      PSC5OwnerMeasureIntegrity PSC6BorelProjectiveRegularity : Type*}
    [MeasurableSpace NativeD37State] [MeasurableSpace ObservationValue]
    [MeasurableSpace SourceMark] [MeasurableSpace CompleteDestination]
    {admission : D37SourceNativeAdmission NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity}
    {closure : D37SourceNativePathClosure NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity admission}
    {hInitial : closure.initialStateMeasure Set.univ = 1}
    {output : UGSI_D37Theorem31A6Output closure}
    {SourceToken : Type*} {source : SourceIdentity SourceToken}
    {HistoryView AtlasView ResidualView : ℕ → Type*}
    [∀ n, MeasurableSpace (HistoryView n)]
    [∀ n, MeasurableSpace (AtlasView n)]
    [∀ n, MeasurableSpace (ResidualView n)]
    (receiving : SW7D37A6HistoryAtlasReceiving closure hInitial output
      SourceToken source HistoryView AtlasView ResidualView)
    (n : ℕ) :
    Measurable (sw7D37CountableHistoryView receiving n) :=
  (receiving.finiteHistoryViewMeasurable n).comp
    (output.countableExtension.countablePrefixProjectionMeasurable n)

/-- The countable atlas readout is Borel on the same D37 path carrier. -/
theorem sw7D37CountableAtlasViewMeasurable
    {NativeD37State ObservationValue SourceMark CompleteDestination : Type*}
    {PSC1SourceConditioning PSC2RecursiveInvariance
      PSC3AdmittedFamilyGeneration PSC4CompleteDestinationRow
      PSC5OwnerMeasureIntegrity PSC6BorelProjectiveRegularity : Type*}
    [MeasurableSpace NativeD37State] [MeasurableSpace ObservationValue]
    [MeasurableSpace SourceMark] [MeasurableSpace CompleteDestination]
    {admission : D37SourceNativeAdmission NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity}
    {closure : D37SourceNativePathClosure NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity admission}
    {hInitial : closure.initialStateMeasure Set.univ = 1}
    {output : UGSI_D37Theorem31A6Output closure}
    {SourceToken : Type*} {source : SourceIdentity SourceToken}
    {HistoryView AtlasView ResidualView : ℕ → Type*}
    [∀ n, MeasurableSpace (HistoryView n)]
    [∀ n, MeasurableSpace (AtlasView n)]
    [∀ n, MeasurableSpace (ResidualView n)]
    (receiving : SW7D37A6HistoryAtlasReceiving closure hInitial output
      SourceToken source HistoryView AtlasView ResidualView)
    (n : ℕ) :
    Measurable (sw7D37CountableAtlasView receiving n) :=
  (receiving.finiteAtlasViewMeasurable n).comp
    (output.countableExtension.countablePrefixProjectionMeasurable n)

/-- The countable typed-residual readout is Borel on the same complete path. -/
theorem sw7D37CountableTypedResidualViewMeasurable
    {NativeD37State ObservationValue SourceMark CompleteDestination : Type*}
    {PSC1SourceConditioning PSC2RecursiveInvariance
      PSC3AdmittedFamilyGeneration PSC4CompleteDestinationRow
      PSC5OwnerMeasureIntegrity PSC6BorelProjectiveRegularity : Type*}
    [MeasurableSpace NativeD37State] [MeasurableSpace ObservationValue]
    [MeasurableSpace SourceMark] [MeasurableSpace CompleteDestination]
    {admission : D37SourceNativeAdmission NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity}
    {closure : D37SourceNativePathClosure NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity admission}
    {hInitial : closure.initialStateMeasure Set.univ = 1}
    {output : UGSI_D37Theorem31A6Output closure}
    {SourceToken : Type*} {source : SourceIdentity SourceToken}
    {HistoryView AtlasView ResidualView : ℕ → Type*}
    [∀ n, MeasurableSpace (HistoryView n)]
    [∀ n, MeasurableSpace (AtlasView n)]
    [∀ n, MeasurableSpace (ResidualView n)]
    (receiving : SW7D37A6HistoryAtlasReceiving closure hInitial output
      SourceToken source HistoryView AtlasView ResidualView)
    (n : ℕ) :
    Measurable (sw7D37CountableTypedResidualView receiving n) :=
  (receiving.finiteTypedResidualViewMeasurable n).comp
    (output.countableExtension.countablePrefixProjectionMeasurable n)

/-- Every countable path retains the one source identity fixed by all its
finite D37 prefixes. -/
theorem sw7D37CountablePathSourceIdentityIsFixed
    {NativeD37State ObservationValue SourceMark CompleteDestination : Type*}
    {PSC1SourceConditioning PSC2RecursiveInvariance
      PSC3AdmittedFamilyGeneration PSC4CompleteDestinationRow
      PSC5OwnerMeasureIntegrity PSC6BorelProjectiveRegularity : Type*}
    [MeasurableSpace NativeD37State] [MeasurableSpace ObservationValue]
    [MeasurableSpace SourceMark] [MeasurableSpace CompleteDestination]
    {admission : D37SourceNativeAdmission NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity}
    {closure : D37SourceNativePathClosure NativeD37State ObservationValue
      SourceMark CompleteDestination PSC1SourceConditioning
      PSC2RecursiveInvariance PSC3AdmittedFamilyGeneration
      PSC4CompleteDestinationRow PSC5OwnerMeasureIntegrity
      PSC6BorelProjectiveRegularity admission}
    {hInitial : closure.initialStateMeasure Set.univ = 1}
    {output : UGSI_D37Theorem31A6Output closure}
    {SourceToken : Type*} {source : SourceIdentity SourceToken}
    {HistoryView AtlasView ResidualView : ℕ → Type*}
    [∀ n, MeasurableSpace (HistoryView n)]
    [∀ n, MeasurableSpace (AtlasView n)]
    [∀ n, MeasurableSpace (ResidualView n)]
    (receiving : SW7D37A6HistoryAtlasReceiving closure hInitial output
      SourceToken source HistoryView AtlasView ResidualView)
    (path : ℕ → NativeD37State) :
    receiving.sourceIdentityAtFiniteStage 0
      (output.countableExtension.countablePrefixProjection 0 path) = source :=
  receiving.sourceIdentityAtFiniteStageIsFixed 0
    (output.countableExtension.countablePrefixProjection 0 path)

end UGSLean.SW7
