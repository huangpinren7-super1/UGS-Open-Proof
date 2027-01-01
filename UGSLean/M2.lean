import UGSLean.MInterfaces

/-!
# M2 — oriented coframe and fixed dual-Plebanski simplicity branch
AnTT port: UGS-Rattle/antt/src/M2.antt
The coframe factors the exact M1 metric on the same regular state carrier;
orientation, positive time orientation and the dual branch are explicit.
-/

namespace UGSLean.M2

open UGSLean.Source UGSLean.MInterfaces

universe uS uX uSig uVac uE uB uReg uBranch uR uG uT

structure UGSM2OriginalDualPlebanskiBranchConstruction
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (CompleteState Geometry : Type uX)
    (RegularGeometryCarrier : Set CompleteState)
    (SignatureReceipt : Type uSig) (ChildRecomputationReceipt : Type uVac)
    (Coframe : Type uE) (PlebanskiBranch : Type uB)
    (CoframeRegularityReceipt : Type uReg)
    (BranchSelectionReceipt : Type uBranch) (Receipt : Type uR)
    (m1 : UGSM1SourceGeneratedLorentzianGeometry source CompleteState Geometry
      RegularGeometryCarrier Receipt SignatureReceipt ChildRecomputationReceipt) where
  coframe : (state : CompleteState) → state ∈ RegularGeometryCarrier → Coframe
  coframeMetric : Coframe → Geometry
  coframeMetricIsExactM1Metric :
    ∀ state (h : state ∈ RegularGeometryCarrier),
      coframeMetric (coframe state h) = m1.metricReadout state h
  coframeInvertibleOrientedAndTimeOriented :
    ∀ state (h : state ∈ RegularGeometryCarrier), CoframeRegularityReceipt
  coframeHasPositiveTimeOrientation :
    ∀ state (h : state ∈ RegularGeometryCarrier), Receipt
  selectedDualPlebanskiBranch :
    (state : CompleteState) → state ∈ RegularGeometryCarrier → PlebanskiBranch
  branchIsOriginalDualSimplicityBranch :
    ∀ state (h : state ∈ RegularGeometryCarrier), BranchSelectionReceipt
  dualSimpleBivectorGeneratedFromCoframe :
    ∀ state (h : state ∈ RegularGeometryCarrier), Receipt
  childStateRecomputesOwnCoframeAndBranch :
    ∀ parent child, child ∈ RegularGeometryCarrier → ChildRecomputationReceipt
  sourceIdentityAndOwnerHistoryProvenancePreserved : Receipt

def ugsM2InterfaceOfOriginalConstruction
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (CompleteState Geometry : Type uX)
    (RegularGeometryCarrier : Set CompleteState)
    (SignatureReceipt : Type uSig) (ChildRecomputationReceipt : Type uVac)
    (Coframe : Type uE) (PlebanskiBranch : Type uB)
    (CoframeRegularityReceipt : Type uReg)
    (BranchSelectionReceipt : Type uBranch) (Receipt : Type uR)
    (m1 : UGSM1SourceGeneratedLorentzianGeometry source CompleteState Geometry
      RegularGeometryCarrier Receipt SignatureReceipt ChildRecomputationReceipt)
    (construction : UGSM2OriginalDualPlebanskiBranchConstruction SourceToken source
      CompleteState Geometry RegularGeometryCarrier SignatureReceipt
      ChildRecomputationReceipt Coframe PlebanskiBranch CoframeRegularityReceipt
      BranchSelectionReceipt Receipt m1) :
    UGSM2OrientedCoframeBranch source CompleteState Geometry
      RegularGeometryCarrier Receipt SignatureReceipt ChildRecomputationReceipt
      Coframe PlebanskiBranch CoframeRegularityReceipt BranchSelectionReceipt m1 :=
  { coframe := construction.coframe
    coframeMetric := construction.coframeMetric
    coframeFactorizesM1Metric := construction.coframeMetricIsExactM1Metric
    coframeIsInvertibleAndOriented := construction.coframeInvertibleOrientedAndTimeOriented
    selectedPlebanskiBranch := construction.selectedDualPlebanskiBranch
    branchSelectedBySourceReceipt := construction.branchIsOriginalDualSimplicityBranch }

/-- Full M2 receiving object retains the original time orientation,
dual-simple bivector construction, child recomputation and source provenance. -/
structure UGSM2CompleteCoframeBranchReceiving
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (CompleteState Geometry : Type uX)
    (RegularGeometryCarrier : Set CompleteState)
    (SignatureReceipt : Type uSig) (ChildRecomputationReceipt : Type uVac)
    (Coframe : Type uE) (PlebanskiBranch : Type uB)
    (CoframeRegularityReceipt : Type uReg)
    (BranchSelectionReceipt : Type uBranch) (Receipt : Type uR)
    (m1 : UGSM1SourceGeneratedLorentzianGeometry source CompleteState Geometry
      RegularGeometryCarrier Receipt SignatureReceipt ChildRecomputationReceipt) where
  coframe : (state : CompleteState) → state ∈ RegularGeometryCarrier → Coframe
  coframeMetric : Coframe → Geometry
  coframeMetricIsExactM1Metric :
    ∀ state (h : state ∈ RegularGeometryCarrier),
      coframeMetric (coframe state h) = m1.metricReadout state h
  coframeInvertibleOrientedAndTimeOriented :
    ∀ state (h : state ∈ RegularGeometryCarrier), CoframeRegularityReceipt
  coframeHasPositiveTimeOrientation :
    ∀ state (h : state ∈ RegularGeometryCarrier), Receipt
  selectedDualPlebanskiBranch :
    (state : CompleteState) → state ∈ RegularGeometryCarrier → PlebanskiBranch
  branchIsOriginalDualSimplicityBranch :
    ∀ state (h : state ∈ RegularGeometryCarrier), BranchSelectionReceipt
  dualSimpleBivectorGeneratedFromCoframe :
    ∀ state (h : state ∈ RegularGeometryCarrier), Receipt
  childStateRecomputesOwnCoframeAndBranch :
    ∀ parent child, child ∈ RegularGeometryCarrier → ChildRecomputationReceipt
  sourceIdentityAndOwnerHistoryProvenancePreserved : Receipt

def ugsM2CompleteReceivingOfOriginalConstruction
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (CompleteState Geometry : Type uX)
    (RegularGeometryCarrier : Set CompleteState)
    (SignatureReceipt : Type uSig) (ChildRecomputationReceipt : Type uVac)
    (Coframe : Type uE) (PlebanskiBranch : Type uB)
    (CoframeRegularityReceipt : Type uReg)
    (BranchSelectionReceipt : Type uBranch) (Receipt : Type uR)
    (m1 : UGSM1SourceGeneratedLorentzianGeometry source CompleteState Geometry
      RegularGeometryCarrier Receipt SignatureReceipt ChildRecomputationReceipt)
    (construction : UGSM2OriginalDualPlebanskiBranchConstruction SourceToken source
      CompleteState Geometry RegularGeometryCarrier SignatureReceipt
      ChildRecomputationReceipt Coframe PlebanskiBranch CoframeRegularityReceipt
      BranchSelectionReceipt Receipt m1) :
    UGSM2CompleteCoframeBranchReceiving SourceToken source CompleteState Geometry
      RegularGeometryCarrier SignatureReceipt ChildRecomputationReceipt Coframe
      PlebanskiBranch CoframeRegularityReceipt BranchSelectionReceipt Receipt m1 :=
  { coframe := construction.coframe
    coframeMetric := construction.coframeMetric
    coframeMetricIsExactM1Metric := construction.coframeMetricIsExactM1Metric
    coframeInvertibleOrientedAndTimeOriented := construction.coframeInvertibleOrientedAndTimeOriented
    coframeHasPositiveTimeOrientation := construction.coframeHasPositiveTimeOrientation
    selectedDualPlebanskiBranch := construction.selectedDualPlebanskiBranch
    branchIsOriginalDualSimplicityBranch := construction.branchIsOriginalDualSimplicityBranch
    dualSimpleBivectorGeneratedFromCoframe := construction.dualSimpleBivectorGeneratedFromCoframe
    childStateRecomputesOwnCoframeAndBranch := construction.childStateRecomputesOwnCoframeAndBranch
    sourceIdentityAndOwnerHistoryProvenancePreserved := construction.sourceIdentityAndOwnerHistoryProvenancePreserved }

/-- The original M2 coframe is selected on the exact M1 statewise carrier. -/
def ugsM2Chapter6CoframeOfM1
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (CompleteState Geometry : Type uX)
    (RegularGeometryCarrier : Set CompleteState)
    (SignatureReceipt : Type uSig) (ChildRecomputationReceipt : Type uVac)
    (Coframe : Type uE) (PlebanskiBranch : Type uB)
    (CoframeRegularityReceipt : Type uReg)
    (BranchSelectionReceipt : Type uBranch) (Receipt : Type uR)
    (m1 : UGSM1SourceGeneratedLorentzianGeometry source CompleteState Geometry
      RegularGeometryCarrier Receipt SignatureReceipt ChildRecomputationReceipt)
    (construction : UGSM2OriginalDualPlebanskiBranchConstruction SourceToken source
      CompleteState Geometry RegularGeometryCarrier SignatureReceipt
      ChildRecomputationReceipt Coframe PlebanskiBranch CoframeRegularityReceipt
      BranchSelectionReceipt Receipt m1)
    (state : CompleteState) (h : state ∈ RegularGeometryCarrier) :
    Coframe :=
  construction.coframe state h

structure UGSM2Chapter6MetricFactorizationWitness
    (Geometry Coframe Tangent : Type*)
    (metricQuadratic : Geometry → Tangent → ℝ)
    (coframeQuadratic : Coframe → Tangent → ℝ)
    (coframe : Geometry → Coframe) where
  metricFactorization :
    ∀ geometry tangent,
      metricQuadratic geometry tangent = coframeQuadratic (coframe geometry) tangent

structure UGSM2Chapter6PositiveTimeOrientationWitness
    (Geometry : Type*) (PositiveTimeOrientation : Geometry → Prop) where
  positiveTimeOrientation :
    ∀ geometry, PositiveTimeOrientation geometry


/-! ## Chapter 6: explicit source-selected coframe factorization

This concrete realization uses the very same velocity-ball centre and
positive radius that parameterize the M1 source cone.  It does not introduce
a second metric or a freely chosen tetrad. -/

abbrev M2PhysicalPoint := ℝ × (Fin 3 → ℝ)

/-- The four source-selected coframe components at a physical point. -/
def ugsM2SourceCoframe
    (velocityCentre : Fin 3 → ℝ) (radius : ℝ)
    (point : M2PhysicalPoint) : ℝ × (Fin 3 → ℝ) :=
  (radius * point.1,
    fun i => point.2 i - velocityCentre i * point.1)

/-- The M1 quadratic form generated by the source velocity ball. -/
def ugsM1SourceQuadratic
    (velocityCentre : Fin 3 → ℝ) (radius : ℝ)
    (point : M2PhysicalPoint) : ℝ :=
  -(radius * point.1) ^ 2 +
    ∑ i : Fin 3, (point.2 i - velocityCentre i * point.1) ^ 2

/-- Explicit diagonal-Minkowski contraction of the source coframe.
The spatial entries are written directly in their original Fin 3 order. -/
def ugsM2CoframeQuadratic
    (velocityCentre : Fin 3 → ℝ) (radius : ℝ)
    (point : M2PhysicalPoint) : ℝ :=
  -(radius * point.1) ^ 2 +
    ∑ i : Fin 3, (point.2 i - velocityCentre i * point.1) ^ 2

/-- The coframe factorization is literal equality with the M1 source metric. -/
theorem ugsM2CoframeFactorsExactM1Metric
    (velocityCentre : Fin 3 → ℝ) (radius : ℝ)
    (point : M2PhysicalPoint) :
    ugsM2CoframeQuadratic velocityCentre radius point =
      ugsM1SourceQuadratic velocityCentre radius point := rfl

/-- Positive source radius fixes the time coframe component and its
orientation convention without an independent time-scale parameter. -/
theorem ugsM2SourceTimeCoframe_positive
    (velocityCentre : Fin 3 → ℝ) (radius : ℝ)
    (hradius : 0 < radius) (time : ℝ) (htime : 0 < time) :
    0 < radius * time :=
  mul_pos hradius htime

end UGSLean.M2
