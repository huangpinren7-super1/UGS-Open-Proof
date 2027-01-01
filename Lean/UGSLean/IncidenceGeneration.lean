import UGSLean.Source
import Mathlib.Probability.Kernel.Basic
import Mathlib.MeasureTheory.Measure.Map

/-!
# Source-native incidence generation
AnTT port: UGS-Rattle/antt/src/IncidenceGeneration.antt
Incidence is an additional readout of the same complete successor. A typed
residual receives a geometric face only through a certified face receipt.
-/

open MeasureTheory ProbabilityTheory

namespace UGSLean.IncidenceGeneration

open UGSLean.Source

universe uS uR uC uSel uCl uMap uOri uDen uRN uP uF uU uN
universe uX uZ uY uJ uA uCompat uSimplex uChain uFace uPrefix

inductive UGSIncidenceStatus
  | certifiedFace
  | incidenceUnresolved
  | nonincident
  deriving DecidableEq, Repr

structure UGSCertifiedFaceReceipt
    {SourceToken : Type uS}
    (source : SourceIdentity SourceToken)
    (RegularStratum : Type uR) (ResidualStratum : Type uC)
    (SourceChart : Type uSel) (SelectorReceipt : Type uCl)
    (FaceMap : Type uMap) (Orientation : Type uOri)
    (DenominatorProvenance : Type uDen) (RNProvenance : Type uRN)
    (PrefixReceipt : Type uP) where
  sourceChart : SourceChart
  selectorAndClosure : SelectorReceipt
  regularStratum : RegularStratum
  incidentResidualStratum : ResidualStratum
  faceMap : FaceMap
  orientation : Orientation
  sourceIdentity : SourceIdentity SourceToken
  sourceIdentityIsPreserved : sourceIdentity = source
  denominatorProvenance : DenominatorProvenance
  rnProvenance : RNProvenance
  prefixCompatibility : PrefixReceipt

inductive UGSIncidenceOutput
    (FaceReceipt : Type uF) (UnresolvedPayload : Type uU)
    (NonincidentPayload : Type uN)
  | face : FaceReceipt → UGSIncidenceOutput FaceReceipt UnresolvedPayload NonincidentPayload
  | unresolved : UnresolvedPayload →
      UGSIncidenceOutput FaceReceipt UnresolvedPayload NonincidentPayload
  | nonincident : NonincidentPayload →
      UGSIncidenceOutput FaceReceipt UnresolvedPayload NonincidentPayload

/-- A deterministic incidence decoration augments the same complete
transition and leaves its first-coordinate successor unchanged. -/
structure UGSIncidenceAugmentedGenerator
    (CompleteState : Type uX) (PrimitiveMark : Type uZ)
    (CompleteSuccessor : Type uY) (IncidenceDecoration : Type uJ)
    [MeasurableSpace CompleteState] [MeasurableSpace PrimitiveMark]
    [MeasurableSpace CompleteSuccessor] [MeasurableSpace IncidenceDecoration] where
  primitiveMarkKernel : Kernel CompleteState PrimitiveMark
  primitiveMarkKernelIsMarkov : IsMarkovKernel primitiveMarkKernel
  completeTransitionKernel : Kernel CompleteState CompleteSuccessor
  completeTransitionKernelIsMarkov : IsMarkovKernel completeTransitionKernel
  augmentedTransitionKernel :
    Kernel CompleteState (CompleteSuccessor × IncidenceDecoration)
  augmentedTransitionKernelIsMarkov : IsMarkovKernel augmentedTransitionKernel
  completeGenerator : CompleteState × PrimitiveMark → CompleteSuccessor
  completeGeneratorMeasurable : Measurable completeGenerator
  incidenceReadout : CompleteState × PrimitiveMark → IncidenceDecoration
  incidenceReadoutMeasurable : Measurable incidenceReadout
  augmentedGenerator :
    CompleteState × PrimitiveMark → CompleteSuccessor × IncidenceDecoration
  augmentedGeneratorMeasurable : Measurable augmentedGenerator
  augmentedGeneratorIsSameSourcePair :
    ∀ state mark,
      augmentedGenerator (state, mark) =
        (completeGenerator (state, mark), incidenceReadout (state, mark))
  completeSuccessorProjectionIsUnchanged :
    ∀ state mark,
      (augmentedGenerator (state, mark)).1 = completeGenerator (state, mark)
  completeTransitionIsSameMarkPushforward :
    ∀ state,
      completeTransitionKernel state =
        Measure.map (fun mark => completeGenerator (state, mark))
          (primitiveMarkKernel state)
  augmentedTransitionIsSameMarkPushforward :
    ∀ state,
      augmentedTransitionKernel state =
        Measure.map (augmentedGenerator state) (primitiveMarkKernel state)
  augmentedKernelProjectionIsOriginalCompleteRow :
    ∀ state,
      Measure.map Prod.fst (augmentedTransitionKernel state) =
        completeTransitionKernel state

/-- Complete-history arrows include terminal, unresolved and residual arrows;
certified face composition requires both receipts and a compatibility witness. -/
structure UGSCompleteHistoryIncidenceCategory
    {SourceToken : Type uS}
    (source : SourceIdentity SourceToken)
    (CompleteState : Type uX)
    (Arrow : CompleteState → CompleteState → Type uA)
    (FaceReceipt : Type uR) (UnresolvedPayload : Type uU)
    (NonincidentPayload : Type uN)
    (FaceCompositionCompatibility : FaceReceipt → FaceReceipt → Type uCompat) where
  stateSourceIdentity : CompleteState → SourceIdentity SourceToken
  everyStateKeepsSamePrimitiveSource :
    ∀ state, stateSourceIdentity state = source
  identityArrow : (state : CompleteState) → Arrow state state
  composeArrow :
    (x y z : CompleteState) → Arrow x y → Arrow y z → Arrow x z
  leftIdentity : ∀ x y (arrow : Arrow x y),
    composeArrow x x y (identityArrow x) arrow = arrow
  rightIdentity : ∀ x y (arrow : Arrow x y),
    composeArrow x y y arrow (identityArrow y) = arrow
  associativeComposition :
    ∀ w x y z (f : Arrow w x) (g : Arrow x y) (h : Arrow y z),
      composeArrow w y z (composeArrow w x y f g) h =
        composeArrow w x z f (composeArrow x y z g h)
  arrowPreservesSourceIdentity :
    ∀ x y, Arrow x y → stateSourceIdentity x = stateSourceIdentity y
  incidenceDecision :
    (x y : CompleteState) → Arrow x y →
      UGSIncidenceOutput FaceReceipt UnresolvedPayload NonincidentPayload
  certifiedFaceReceiptMatchesDecision :
    ∀ x y arrow receipt,
      incidenceDecision x y arrow = UGSIncidenceOutput.face receipt
  composeCertifiedFaces :
    ∀ x y z (f : Arrow x y) (g : Arrow y z)
      (faceF faceG : FaceReceipt),
      incidenceDecision x y f = UGSIncidenceOutput.face faceF →
      incidenceDecision y z g = UGSIncidenceOutput.face faceG →
      FaceCompositionCompatibility faceF faceG → FaceReceipt

/-- Nerve data include explicit boundary maps and the boundary-square-zero
law; they are not inferred from the existence of a stochastic kernel. -/
structure UGSIncidenceNerve
    (CompleteState : Type uX)
    (Arrow : CompleteState → CompleteState → Type uA)
    (NerveSimplex : ℕ → Type uSimplex)
    (Chain : ℕ → Type uChain)
    (FaceIndex : ℕ → Type uFace) where
  simplexSource : (n : ℕ) → NerveSimplex n → CompleteState
  simplexTarget : (n : ℕ) → NerveSimplex n → CompleteState
  faceMap :
    (n : ℕ) → FaceIndex n → NerveSimplex (n + 1) → NerveSimplex n
  simplexToChain : (n : ℕ) → NerveSimplex n → Chain n
  boundary : (n : ℕ) → Chain (n + 1) → Chain n
  zeroChain : (n : ℕ) → Chain n
  boundarySquaredZero :
    ∀ n chain, boundary n (boundary (n + 1) chain) = zeroChain n

/-- Active-edge membership is admitted only when closed under every
registered face map. -/
structure UGSFaceClosedActiveSubcategory
    (NerveSimplex : ℕ → Type uSimplex)
    (FaceIndex : ℕ → Type uFace)
    (isActive : (n : ℕ) → NerveSimplex n → Prop)
    (faceMap :
      (n : ℕ) → FaceIndex n → NerveSimplex (n + 1) → NerveSimplex n) where
  activeFaceClosed :
    ∀ n i simplex, isActive (n + 1) simplex → isActive n (faceMap n i simplex)

/-- Prefix transport is a separate naturality receipt on the declared
prefix domain. -/
structure UGSIncidencePrefixNaturality
    (NerveSimplex : ℕ → Type uSimplex)
    (Chain : ℕ → Type uChain)
    (PrefixMap : ℕ → ℕ → Type uPrefix)
    (prefixSimplex :
      (m n : ℕ) → PrefixMap m n → NerveSimplex n → NerveSimplex m)
    (prefixChain :
      (m n : ℕ) → PrefixMap m n → Chain n → Chain m)
    (composePrefix :
      (l m n : ℕ) → PrefixMap l m → PrefixMap m n → PrefixMap l n)
    (liftPrefix :
      (m n : ℕ) → PrefixMap m n → PrefixMap (m + 1) (n + 1))
    (boundary : (n : ℕ) → Chain (n + 1) → Chain n) where
  prefixMapsCompose :
    ∀ l m n hLM hMN simplex,
      prefixSimplex l n (composePrefix l m n hLM hMN) simplex =
        prefixSimplex l m hLM (prefixSimplex m n hMN simplex)
  prefixChainCommutesWithBoundary :
    ∀ m n prefix chain,
      prefixChain m n prefix (boundary n chain) =
        boundary m (prefixChain (m + 1) (n + 1) (liftPrefix m n prefix) chain)

end UGSLean.IncidenceGeneration
