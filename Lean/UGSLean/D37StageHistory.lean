import UGSLean.History

/-!
# Stage-indexed D37 history, owner registry and residual evolution
AnTT port: UGS-Rattle/antt/src/D37StageHistory.antt
Mathematical authority: UGS-I §§2–6 and 10.1; UGS-II A3–A6,
especially A6 §§9.1–9.5.

One primitive source identity is fixed across stages. Registry, active
history and typed residual carriers may vary with the stage, with explicit
extension/restriction maps and coherence laws.
-/

namespace UGSLean.D37StageHistory

open UGSLean.Source UGSLean.Owner UGSLean.History

universe uS uG uH uR uC

structure StageHistoryOwnerBundle
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (Registry : Type uG) (ActiveHistory : Type uH) (Residual : Type uR)
    (HistoryRegistryCoherence : ActiveHistory → Registry → Type uC) where
  ownerRegistry : Registry
  activeHistory : ActiveHistory
  typedResidual : Residual
  historyRegistryCoherence :
    HistoryRegistryCoherence activeHistory ownerRegistry

/-- A source-fixed, stage-indexed system. Each of the three evolving
channels has its own extension/restriction pair. -/
structure NativeStageHistoryOwnerSystem
    (SourceToken : Type uS) (source : SourceIdentity SourceToken)
    (RegistryAt : ℕ → SourceIdentity SourceToken → Type uG)
    (HistoryAt : ℕ → SourceIdentity SourceToken → Type uH)
    (ResidualAt : ℕ → SourceIdentity SourceToken → Type uR)
    (HistoryRegistryCoherenceAt :
      (n : ℕ) → (s : SourceIdentity SourceToken) →
        HistoryAt n s → RegistryAt n s → Type uC) where
  stage : (n : ℕ) →
    StageHistoryOwnerBundle SourceToken source
      (RegistryAt n source) (HistoryAt n source) (ResidualAt n source)
      (HistoryRegistryCoherenceAt n source)
  ownerRegistryExtend : (n : ℕ) → RegistryAt n source → RegistryAt (n + 1) source
  ownerRegistryRestrict : (n : ℕ) → RegistryAt (n + 1) source → RegistryAt n source
  ownerRegistryRestrictExtend : ∀ n g,
    ownerRegistryRestrict n (ownerRegistryExtend n g) = g
  ownerRegistryExtendInjective : ∀ n {g₁ g₂},
    ownerRegistryExtend n g₁ = ownerRegistryExtend n g₂ → g₁ = g₂
  historyExtend : (n : ℕ) → HistoryAt n source → HistoryAt (n + 1) source
  historyRestrict : (n : ℕ) → HistoryAt (n + 1) source → HistoryAt n source
  historyRestrictExtend : ∀ n h, historyRestrict n (historyExtend n h) = h
  residualExtend : (n : ℕ) → ResidualAt n source → ResidualAt (n + 1) source
  residualRestrict : (n : ℕ) → ResidualAt (n + 1) source → ResidualAt n source
  residualRestrictExtend : ∀ n r, residualRestrict n (residualExtend n r) = r
  coherenceExtend : ∀ n h g,
    HistoryRegistryCoherenceAt n source h g →
      HistoryRegistryCoherenceAt (n + 1) source
        (historyExtend n h) (ownerRegistryExtend n g)
  stageOwnerSuccessor : ∀ n,
    (stage (n + 1)).ownerRegistry =
      ownerRegistryExtend n (stage n).ownerRegistry
  stageHistorySuccessor : ∀ n,
    (stage (n + 1)).activeHistory =
      historyExtend n (stage n).activeHistory
  stageResidualSuccessor : ∀ n,
    (stage (n + 1)).typedResidual =
      residualExtend n (stage n).typedResidual

theorem stageOwnerRestrictionOfSuccessor
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {RegistryAt : ℕ → SourceIdentity SourceToken → Type uG}
    {HistoryAt : ℕ → SourceIdentity SourceToken → Type uH}
    {ResidualAt : ℕ → SourceIdentity SourceToken → Type uR}
    {CoherenceAt :
      (n : ℕ) → (s : SourceIdentity SourceToken) →
        HistoryAt n s → RegistryAt n s → Type uC}
    (system : NativeStageHistoryOwnerSystem SourceToken source
      RegistryAt HistoryAt ResidualAt CoherenceAt) (n : ℕ) :
    system.ownerRegistryRestrict n (system.stage (n + 1)).ownerRegistry =
      (system.stage n).ownerRegistry := by
  rw [system.stageOwnerSuccessor]
  exact system.ownerRegistryRestrictExtend n (system.stage n).ownerRegistry

theorem stageHistoryRestrictionOfSuccessor
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {RegistryAt : ℕ → SourceIdentity SourceToken → Type uG}
    {HistoryAt : ℕ → SourceIdentity SourceToken → Type uH}
    {ResidualAt : ℕ → SourceIdentity SourceToken → Type uR}
    {CoherenceAt :
      (n : ℕ) → (s : SourceIdentity SourceToken) →
        HistoryAt n s → RegistryAt n s → Type uC}
    (system : NativeStageHistoryOwnerSystem SourceToken source
      RegistryAt HistoryAt ResidualAt CoherenceAt) (n : ℕ) :
    system.historyRestrict n (system.stage (n + 1)).activeHistory =
      (system.stage n).activeHistory := by
  rw [system.stageHistorySuccessor]
  exact system.historyRestrictExtend n (system.stage n).activeHistory

theorem stageResidualRestrictionOfSuccessor
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {RegistryAt : ℕ → SourceIdentity SourceToken → Type uG}
    {HistoryAt : ℕ → SourceIdentity SourceToken → Type uH}
    {ResidualAt : ℕ → SourceIdentity SourceToken → Type uR}
    {CoherenceAt :
      (n : ℕ) → (s : SourceIdentity SourceToken) →
        HistoryAt n s → RegistryAt n s → Type uC}
    (system : NativeStageHistoryOwnerSystem SourceToken source
      RegistryAt HistoryAt ResidualAt CoherenceAt) (n : ℕ) :
    system.residualRestrict n (system.stage (n + 1)).typedResidual =
      (system.stage n).typedResidual := by
  rw [system.stageResidualSuccessor]
  exact system.residualRestrictExtend n (system.stage n).typedResidual


/-- Realization of the H/R/Gamma stage family by one native-state carrier
at every generation. -/
structure D37NativeStageStateRealization
    (SourceToken : Type*) (source : SourceIdentity SourceToken)
    (RegistryAt : ℕ → SourceIdentity SourceToken → Type*)
    (HistoryAt : ℕ → SourceIdentity SourceToken → Type*)
    (ResidualAt : ℕ → SourceIdentity SourceToken → Type*)
    (CoherenceAt :
      (n : ℕ) → (s : SourceIdentity SourceToken) →
        HistoryAt n s → RegistryAt n s → Type*)
    (system : NativeStageHistoryOwnerSystem SourceToken source
      RegistryAt HistoryAt ResidualAt CoherenceAt)
    (NativeStateAt : ℕ → SourceIdentity SourceToken → Type*) where
  nativeState : (n : ℕ) → NativeStateAt n source
  stateSourceIdentity : (n : ℕ) → NativeStateAt n source → SourceIdentity SourceToken
  stateSourceIdentityIsSource : ∀ n x, stateSourceIdentity n x = source
  nativeStateSourceIsStage : ∀ n, stateSourceIdentity n (nativeState n) = source
  stateOwnerRegistry : (n : ℕ) → NativeStateAt n source → RegistryAt n source
  stateActiveHistory : (n : ℕ) → NativeStateAt n source → HistoryAt n source
  stateTypedResidual : (n : ℕ) → NativeStateAt n source → ResidualAt n source
  stateHistoryRegistryCoherence :
    ∀ n x, CoherenceAt n source (stateActiveHistory n x) (stateOwnerRegistry n x)
  nativeStateOwnerIsStage :
    ∀ n, stateOwnerRegistry n (nativeState n) = (system.stage n).ownerRegistry
  nativeStateHistoryIsStage :
    ∀ n, stateActiveHistory n (nativeState n) = (system.stage n).activeHistory
  nativeStateResidualIsStage :
    ∀ n, stateTypedResidual n (nativeState n) = (system.stage n).typedResidual
  stateNext : (n : ℕ) → NativeStateAt n source → NativeStateAt (n + 1) source
  nativeStateSuccessor : ∀ n, nativeState (n + 1) = stateNext n (nativeState n)
  stateNextOwnerExtension :
    ∀ n x, stateOwnerRegistry (n + 1) (stateNext n x) =
      system.ownerRegistryExtend n (stateOwnerRegistry n x)
  stateNextHistoryExtension :
    ∀ n x, stateActiveHistory (n + 1) (stateNext n x) =
      system.historyExtend n (stateActiveHistory n x)
  stateNextResidualExtension :
    ∀ n x, stateTypedResidual (n + 1) (stateNext n x) =
      system.residualExtend n (stateTypedResidual n x)

/-- Homogeneous wrapper for a generation-indexed complete native state. -/
structure D37NativeStageCompleteState
    {SourceToken : Type*} {source : SourceIdentity SourceToken}
    {RegistryAt : ℕ → SourceIdentity SourceToken → Type*}
    {HistoryAt : ℕ → SourceIdentity SourceToken → Type*}
    {ResidualAt : ℕ → SourceIdentity SourceToken → Type*}
    {CoherenceAt :
      (n : ℕ) → (s : SourceIdentity SourceToken) →
        HistoryAt n s → RegistryAt n s → Type*}
    (system : NativeStageHistoryOwnerSystem SourceToken source
      RegistryAt HistoryAt ResidualAt CoherenceAt)
    (NativeStateAt : ℕ → SourceIdentity SourceToken → Type*)
    (realization : D37NativeStageStateRealization SourceToken source
      RegistryAt HistoryAt ResidualAt CoherenceAt system NativeStateAt) where
  generation : ℕ
  value : NativeStateAt generation source

def d37NativeStageCompleteStateNext
    {SourceToken : Type*} {source : SourceIdentity SourceToken}
    {RegistryAt : ℕ → SourceIdentity SourceToken → Type*}
    {HistoryAt : ℕ → SourceIdentity SourceToken → Type*}
    {ResidualAt : ℕ → SourceIdentity SourceToken → Type*}
    {CoherenceAt :
      (n : ℕ) → (s : SourceIdentity SourceToken) →
        HistoryAt n s → RegistryAt n s → Type*}
    {system : NativeStageHistoryOwnerSystem SourceToken source
      RegistryAt HistoryAt ResidualAt CoherenceAt}
    {NativeStateAt : ℕ → SourceIdentity SourceToken → Type*}
    (realization : D37NativeStageStateRealization SourceToken source
      RegistryAt HistoryAt ResidualAt CoherenceAt system NativeStateAt)
    (state : D37NativeStageCompleteState system NativeStateAt realization) :
    D37NativeStageCompleteState system NativeStateAt realization :=
  ⟨state.generation + 1, realization.stateNext state.generation state.value⟩

def d37NativeStageCompleteStateAt
    {SourceToken : Type*} {source : SourceIdentity SourceToken}
    {RegistryAt : ℕ → SourceIdentity SourceToken → Type*}
    {HistoryAt : ℕ → SourceIdentity SourceToken → Type*}
    {ResidualAt : ℕ → SourceIdentity SourceToken → Type*}
    {CoherenceAt :
      (n : ℕ) → (s : SourceIdentity SourceToken) →
        HistoryAt n s → RegistryAt n s → Type*}
    {system : NativeStageHistoryOwnerSystem SourceToken source
      RegistryAt HistoryAt ResidualAt CoherenceAt}
    {NativeStateAt : ℕ → SourceIdentity SourceToken → Type*}
    (realization : D37NativeStageStateRealization SourceToken source
      RegistryAt HistoryAt ResidualAt CoherenceAt system NativeStateAt)
    (n : ℕ) :
    D37NativeStageCompleteState system NativeStateAt realization :=
  ⟨n, realization.nativeState n⟩


/-- Exact owner-registry projection of a complete stage state. -/
def d37NativeStageCompleteStateOwnerRegistry
    {SourceToken : Type*} {source : SourceIdentity SourceToken}
    {RegistryAt : ℕ → SourceIdentity SourceToken → Type*}
    {HistoryAt : ℕ → SourceIdentity SourceToken → Type*}
    {ResidualAt : ℕ → SourceIdentity SourceToken → Type*}
    {CoherenceAt :
      (n : ℕ) → (s : SourceIdentity SourceToken) →
        HistoryAt n s → RegistryAt n s → Type*}
    {system : NativeStageHistoryOwnerSystem SourceToken source
      RegistryAt HistoryAt ResidualAt CoherenceAt}
    {NativeStateAt : ℕ → SourceIdentity SourceToken → Type*}
    (realization : D37NativeStageStateRealization SourceToken source
      RegistryAt HistoryAt ResidualAt CoherenceAt system NativeStateAt)
    (state : D37NativeStageCompleteState system NativeStateAt realization) :
    RegistryAt state.generation source :=
  realization.stateOwnerRegistry state.generation state.value

/-- Exact active-history projection of a complete stage state. -/
def d37NativeStageCompleteStateActiveHistory
    {SourceToken : Type*} {source : SourceIdentity SourceToken}
    {RegistryAt : ℕ → SourceIdentity SourceToken → Type*}
    {HistoryAt : ℕ → SourceIdentity SourceToken → Type*}
    {ResidualAt : ℕ → SourceIdentity SourceToken → Type*}
    {CoherenceAt :
      (n : ℕ) → (s : SourceIdentity SourceToken) →
        HistoryAt n s → RegistryAt n s → Type*}
    {system : NativeStageHistoryOwnerSystem SourceToken source
      RegistryAt HistoryAt ResidualAt CoherenceAt}
    {NativeStateAt : ℕ → SourceIdentity SourceToken → Type*}
    (realization : D37NativeStageStateRealization SourceToken source
      RegistryAt HistoryAt ResidualAt CoherenceAt system NativeStateAt)
    (state : D37NativeStageCompleteState system NativeStateAt realization) :
    HistoryAt state.generation source :=
  realization.stateActiveHistory state.generation state.value

/-- Exact typed-residual projection of a complete stage state. -/
def d37NativeStageCompleteStateTypedResidual
    {SourceToken : Type*} {source : SourceIdentity SourceToken}
    {RegistryAt : ℕ → SourceIdentity SourceToken → Type*}
    {HistoryAt : ℕ → SourceIdentity SourceToken → Type*}
    {ResidualAt : ℕ → SourceIdentity SourceToken → Type*}
    {CoherenceAt :
      (n : ℕ) → (s : SourceIdentity SourceToken) →
        HistoryAt n s → RegistryAt n s → Type*}
    {system : NativeStageHistoryOwnerSystem SourceToken source
      RegistryAt HistoryAt ResidualAt CoherenceAt}
    {NativeStateAt : ℕ → SourceIdentity SourceToken → Type*}
    (realization : D37NativeStageStateRealization SourceToken source
      RegistryAt HistoryAt ResidualAt CoherenceAt system NativeStateAt)
    (state : D37NativeStageCompleteState system NativeStateAt realization) :
    ResidualAt state.generation source :=
  realization.stateTypedResidual state.generation state.value

/-- Exact history/registry coherence projection of a complete stage state. -/
def d37NativeStageCompleteStateHistoryRegistryCoherence
    {SourceToken : Type*} {source : SourceIdentity SourceToken}
    {RegistryAt : ℕ → SourceIdentity SourceToken → Type*}
    {HistoryAt : ℕ → SourceIdentity SourceToken → Type*}
    {ResidualAt : ℕ → SourceIdentity SourceToken → Type*}
    {CoherenceAt :
      (n : ℕ) → (s : SourceIdentity SourceToken) →
        HistoryAt n s → RegistryAt n s → Type*}
    {system : NativeStageHistoryOwnerSystem SourceToken source
      RegistryAt HistoryAt ResidualAt CoherenceAt}
    {NativeStateAt : ℕ → SourceIdentity SourceToken → Type*}
    (realization : D37NativeStageStateRealization SourceToken source
      RegistryAt HistoryAt ResidualAt CoherenceAt system NativeStateAt)
    (state : D37NativeStageCompleteState system NativeStateAt realization) :
    CoherenceAt state.generation source
      (d37NativeStageCompleteStateActiveHistory realization state)
      (d37NativeStageCompleteStateOwnerRegistry realization state) :=
  realization.stateHistoryRegistryCoherence state.generation state.value

/-- The successor complete-state owner registry is exactly the stage
extension of the current state's registry. -/
theorem d37NativeStageCompleteStateOwnerRegistryNext
    {SourceToken : Type*} {source : SourceIdentity SourceToken}
    {RegistryAt : ℕ → SourceIdentity SourceToken → Type*}
    {HistoryAt : ℕ → SourceIdentity SourceToken → Type*}
    {ResidualAt : ℕ → SourceIdentity SourceToken → Type*}
    {CoherenceAt :
      (n : ℕ) → (s : SourceIdentity SourceToken) →
        HistoryAt n s → RegistryAt n s → Type*}
    {system : NativeStageHistoryOwnerSystem SourceToken source
      RegistryAt HistoryAt ResidualAt CoherenceAt}
    {NativeStateAt : ℕ → SourceIdentity SourceToken → Type*}
    (realization : D37NativeStageStateRealization SourceToken source
      RegistryAt HistoryAt ResidualAt CoherenceAt system NativeStateAt)
    (state : D37NativeStageCompleteState system NativeStateAt realization) :
    d37NativeStageCompleteStateOwnerRegistry realization
      (d37NativeStageCompleteStateNext realization state) =
      system.ownerRegistryExtend state.generation
        (d37NativeStageCompleteStateOwnerRegistry realization state) :=
  realization.stateNextOwnerExtension state.generation state.value

/-- The successor complete-state history is exactly the stage extension of
the current active history. -/
theorem d37NativeStageCompleteStateActiveHistoryNext
    {SourceToken : Type*} {source : SourceIdentity SourceToken}
    {RegistryAt : ℕ → SourceIdentity SourceToken → Type*}
    {HistoryAt : ℕ → SourceIdentity SourceToken → Type*}
    {ResidualAt : ℕ → SourceIdentity SourceToken → Type*}
    {CoherenceAt :
      (n : ℕ) → (s : SourceIdentity SourceToken) →
        HistoryAt n s → RegistryAt n s → Type*}
    {system : NativeStageHistoryOwnerSystem SourceToken source
      RegistryAt HistoryAt ResidualAt CoherenceAt}
    {NativeStateAt : ℕ → SourceIdentity SourceToken → Type*}
    (realization : D37NativeStageStateRealization SourceToken source
      RegistryAt HistoryAt ResidualAt CoherenceAt system NativeStateAt)
    (state : D37NativeStageCompleteState system NativeStateAt realization) :
    d37NativeStageCompleteStateActiveHistory realization
      (d37NativeStageCompleteStateNext realization state) =
      system.historyExtend state.generation
        (d37NativeStageCompleteStateActiveHistory realization state) :=
  realization.stateNextHistoryExtension state.generation state.value

/-- The successor complete-state residual is exactly the stage extension of
the current typed residual spine. -/
theorem d37NativeStageCompleteStateTypedResidualNext
    {SourceToken : Type*} {source : SourceIdentity SourceToken}
    {RegistryAt : ℕ → SourceIdentity SourceToken → Type*}
    {HistoryAt : ℕ → SourceIdentity SourceToken → Type*}
    {ResidualAt : ℕ → SourceIdentity SourceToken → Type*}
    {CoherenceAt :
      (n : ℕ) → (s : SourceIdentity SourceToken) →
        HistoryAt n s → RegistryAt n s → Type*}
    {system : NativeStageHistoryOwnerSystem SourceToken source
      RegistryAt HistoryAt ResidualAt CoherenceAt}
    {NativeStateAt : ℕ → SourceIdentity SourceToken → Type*}
    (realization : D37NativeStageStateRealization SourceToken source
      RegistryAt HistoryAt ResidualAt CoherenceAt system NativeStateAt)
    (state : D37NativeStageCompleteState system NativeStateAt realization) :
    d37NativeStageCompleteStateTypedResidual realization
      (d37NativeStageCompleteStateNext realization state) =
      system.residualExtend state.generation
        (d37NativeStageCompleteStateTypedResidual realization state) :=
  realization.stateNextResidualExtension state.generation state.value


/-- The homogeneous complete stage state has the fixed root source identity. -/
theorem d37NativeStageCompleteStateSourceIdentity
    {SourceToken : Type*} {source : SourceIdentity SourceToken}
    {RegistryAt : ℕ → SourceIdentity SourceToken → Type*}
    {HistoryAt : ℕ → SourceIdentity SourceToken → Type*}
    {ResidualAt : ℕ → SourceIdentity SourceToken → Type*}
    {CoherenceAt :
      (n : ℕ) → (s : SourceIdentity SourceToken) →
        HistoryAt n s → RegistryAt n s → Type*}
    {system : NativeStageHistoryOwnerSystem SourceToken source
      RegistryAt HistoryAt ResidualAt CoherenceAt}
    {NativeStateAt : ℕ → SourceIdentity SourceToken → Type*}
    (realization : D37NativeStageStateRealization SourceToken source
      RegistryAt HistoryAt ResidualAt CoherenceAt system NativeStateAt)
    (state : D37NativeStageCompleteState system NativeStateAt realization) :
    realization.stateSourceIdentity state.generation state.value = source :=
  realization.stateSourceIdentityIsSource state.generation state.value

/-- Advancing the homogeneous complete state agrees with selecting the next
native state from the same realization. -/
theorem d37NativeStageCompleteStateAt_next
    {SourceToken : Type*} {source : SourceIdentity SourceToken}
    {RegistryAt : ℕ → SourceIdentity SourceToken → Type*}
    {HistoryAt : ℕ → SourceIdentity SourceToken → Type*}
    {ResidualAt : ℕ → SourceIdentity SourceToken → Type*}
    {CoherenceAt :
      (n : ℕ) → (s : SourceIdentity SourceToken) →
        HistoryAt n s → RegistryAt n s → Type*}
    {system : NativeStageHistoryOwnerSystem SourceToken source
      RegistryAt HistoryAt ResidualAt CoherenceAt}
    {NativeStateAt : ℕ → SourceIdentity SourceToken → Type*}
    (realization : D37NativeStageStateRealization SourceToken source
      RegistryAt HistoryAt ResidualAt CoherenceAt system NativeStateAt)
    (n : ℕ) :
    d37NativeStageCompleteStateNext realization
      (d37NativeStageCompleteStateAt realization n) =
      d37NativeStageCompleteStateAt realization (n+1) := by
  apply D37NativeStageCompleteState.ext
  · rfl
  · exact (realization.nativeStateSuccessor n).symm

/-- Owner-index identity lift with preservation of the complete owner record. -/
structure D37StageOwnerRegistryIdentityLift
    (SourceToken : Type*) (source : SourceIdentity SourceToken)
    (RegistryAt : ℕ → SourceIdentity SourceToken → Type*)
    (OwnerIndexAt : ℕ → SourceIdentity SourceToken → Type*)
    (OwnerRecordAt : ℕ → SourceIdentity SourceToken → Type*)
    (registryExtend :
      (n : ℕ) → RegistryAt n source → RegistryAt (n + 1) source) where
  ownerIndexExtend : (n : ℕ) → OwnerIndexAt n source → OwnerIndexAt (n + 1) source
  ownerIndexRestrict : (n : ℕ) → OwnerIndexAt (n + 1) source → OwnerIndexAt n source
  ownerIndexRestrictExtend : ∀ n i, ownerIndexRestrict n (ownerIndexExtend n i) = i
  ownerIndexExtendInjective :
    ∀ n {i j}, ownerIndexExtend n i = ownerIndexExtend n j → i = j
  ownerRecordAt :
    (n : ℕ) → RegistryAt n source → OwnerIndexAt n source → OwnerRecordAt n source
  ownerRecordPreserved :
    ∀ n registry owner,
      ownerRecordAt (n + 1) (registryExtend n registry) (ownerIndexExtend n owner) =
        ownerRecordAt n registry owner

/-- A source mark drives the single native successor; H/Gamma/R are
projections of that same generated state. -/
structure D37NativeStageMarkDrivenGenerator
    {SourceToken : Type*} {source : SourceIdentity SourceToken}
    {RegistryAt : ℕ → SourceIdentity SourceToken → Type*}
    {HistoryAt : ℕ → SourceIdentity SourceToken → Type*}
    {ResidualAt : ℕ → SourceIdentity SourceToken → Type*}
    {CoherenceAt :
      (n : ℕ) → (s : SourceIdentity SourceToken) →
        HistoryAt n s → RegistryAt n s → Type*}
    {system : NativeStageHistoryOwnerSystem SourceToken source
      RegistryAt HistoryAt ResidualAt CoherenceAt}
    {NativeStateAt : ℕ → SourceIdentity SourceToken → Type*}
    (realization : D37NativeStageStateRealization SourceToken source
      RegistryAt HistoryAt ResidualAt CoherenceAt system NativeStateAt)
    (SourceMarkAt : ℕ → Type*) where
  generate : (n : ℕ) → NativeStateAt n source → SourceMarkAt n →
    NativeStateAt (n + 1) source
  generatedOwnerRegistry :
    ∀ n x xi,
      realization.stateOwnerRegistry (n + 1) (generate n x xi) =
        system.ownerRegistryExtend n (realization.stateOwnerRegistry n x)
  generatedActiveHistory :
    ∀ n x xi,
      realization.stateActiveHistory (n + 1) (generate n x xi) =
        system.historyExtend n (realization.stateActiveHistory n x)
  generatedTypedResidual :
    ∀ n x xi,
      realization.stateTypedResidual (n + 1) (generate n x xi) =
        system.residualExtend n (realization.stateTypedResidual n x)
  generatedHistoryRegistryCoherence :
    ∀ n x xi,
      realization.stateHistoryRegistryCoherence (n + 1) (generate n x xi)

/-- Every old residual retains its exact typed entry data under the
source-native one-step residual extension. -/
structure D37NativeStageResidualEntryRetention
    {SourceToken : Type*} (source : SourceIdentity SourceToken)
    (ResidualIndex ResidualKind ResidualPayload MassPayload KernelPayload
      DenominatorPayload ProvenancePayload : Type*)
    (residualExtend :
      (n : ℕ) →
      TypedResidualSpineRecord source ResidualIndex ResidualKind ResidualPayload
        MassPayload KernelPayload DenominatorPayload ProvenancePayload →
      TypedResidualSpineRecord source ResidualIndex ResidualKind ResidualPayload
        MassPayload KernelPayload DenominatorPayload ProvenancePayload) where
  destinationClassPreserved :
    ∀ n r i, ((residualExtend n r).entries i).destinationClass =
      (r.entries i).destinationClass
  kindPreserved : ∀ n r i, ((residualExtend n r).entries i).kind = (r.entries i).kind
  payloadPreserved :
    ∀ n r i, ((residualExtend n r).entries i).payload = (r.entries i).payload
  sourceMassPreserved :
    ∀ n r i, ((residualExtend n r).entries i).sourceMass = (r.entries i).sourceMass
  continuationKernelPreserved :
    ∀ n r i, ((residualExtend n r).entries i).continuationKernelData =
      (r.entries i).continuationKernelData
  denominatorPreserved :
    ∀ n r i, ((residualExtend n r).entries i).denominatorData =
      (r.entries i).denominatorData
  provenancePreserved :
    ∀ n r i, ((residualExtend n r).entries i).provenance = (r.entries i).provenance



/-- Source-fixed binding family: the canonical stage system and the
owner-index/complete-record lift are packaged together, so the same registry
extension drives both history evolution and owner persistence. -/
structure D37NativeStageHistoryOwnerBindingFamily
    (SourceToken SourceContext SourceParameters SourceProvenance : Type*)
    (sourceRecord :
      PrimitiveSourceRecord SourceToken SourceContext SourceParameters SourceProvenance)
    (RegistryAt : ℕ → SourceIdentity SourceToken → Type*)
    (HistoryAt : ℕ → SourceIdentity SourceToken → Type*)
    (ResidualAt : ℕ → SourceIdentity SourceToken → Type*)
    (CoherenceAt :
      (n : ℕ) → (s : SourceIdentity SourceToken) →
        HistoryAt n s → RegistryAt n s → Type*)
    (OwnerIndexAt : ℕ → SourceIdentity SourceToken → Type*)
    (OwnerRecordAt : ℕ → SourceIdentity SourceToken → Type*) where
  system : NativeStageHistoryOwnerSystem SourceToken sourceRecord.identity
    RegistryAt HistoryAt ResidualAt CoherenceAt
  ownerIdentityLift : D37StageOwnerRegistryIdentityLift SourceToken
    sourceRecord.identity RegistryAt OwnerIndexAt OwnerRecordAt
    system.ownerRegistryExtend

/-- Fresh-owner disjointness and coverage are stated against the actual
successor registry and the same old-owner embedding. -/
structure D37NativeStageFreshOwnerDisjointness
    (OwnerRegistry OwnerIndex OwnerToken OwnerRecord SourceMark : Type*)
    (FreshOwner : ℕ → OwnerRegistry → SourceMark → Type*)
    (ownerIndexExtend : ℕ → OwnerIndex → OwnerIndex)
    (ownerTokenAt : OwnerRegistry → OwnerIndex → OwnerToken)
    (ownerRecordAt : OwnerRegistry → OwnerIndex → OwnerRecord)
    (ownerRegistryExtend : ℕ → OwnerRegistry → OwnerRegistry) where
  freshOwnerIndex :
    (n : ℕ) → (registry : OwnerRegistry) → (mark : SourceMark) →
      FreshOwner n registry mark → OwnerIndex
  freshOwnerRecord :
    (n : ℕ) → (registry : OwnerRegistry) → (mark : SourceMark) →
      FreshOwner n registry mark → OwnerRecord
  freshOwnerToken :
    (n : ℕ) → (registry : OwnerRegistry) → (mark : SourceMark) →
      FreshOwner n registry mark → OwnerToken
  freshOwnerIndexInjective :
    ∀ n registry mark {u v : FreshOwner n registry mark},
      freshOwnerIndex n registry mark u = freshOwnerIndex n registry mark v → u = v
  freshOwnerDisjointFromOld :
    ∀ n registry mark old fresh,
      ownerIndexExtend n old ≠ freshOwnerIndex n registry mark fresh
  freshOwnerTokenDisjointFromOld :
    ∀ n registry mark old fresh,
      ownerTokenAt registry old ≠ freshOwnerToken n registry mark fresh
  freshOwnerTokenInjective :
    ∀ n registry mark {u v : FreshOwner n registry mark},
      freshOwnerToken n registry mark u = freshOwnerToken n registry mark v → u = v
  successorOwnerIndexIsOldOrFresh :
    ∀ n registry mark i,
      (∃ old, i = ownerIndexExtend n old) ∨
      (∃ fresh, i = freshOwnerIndex n registry mark fresh)
  successorOwnerTokenInjective :
    ∀ n registry {i j},
      ownerTokenAt (ownerRegistryExtend n registry) i =
        ownerTokenAt (ownerRegistryExtend n registry) j → i = j
  freshOwnerRecordIsSuccessorEntry :
    ∀ n registry mark fresh,
      ownerRecordAt (ownerRegistryExtend n registry)
        (freshOwnerIndex n registry mark fresh) =
      freshOwnerRecord n registry mark fresh



/-! Exact AnTT declaration names. The two structures above already carry
the complete source-stage fields; these aliases preserve the original public
API names without creating a second, disconnected carrier. -/
abbrev D37StageHistoryOwnerBundle := StageHistoryOwnerBundle

abbrev D37NativeStageHistoryOwnerSystem := NativeStageHistoryOwnerSystem

theorem d37StageOwnerRestrictionOfSuccessor
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {RegistryAt : ℕ → SourceIdentity SourceToken → Type uG}
    {HistoryAt : ℕ → SourceIdentity SourceToken → Type uH}
    {ResidualAt : ℕ → SourceIdentity SourceToken → Type uR}
    {CoherenceAt :
      (n : ℕ) → (s : SourceIdentity SourceToken) →
        HistoryAt n s → RegistryAt n s → Type uC}
    (system : D37NativeStageHistoryOwnerSystem SourceToken source
      RegistryAt HistoryAt ResidualAt CoherenceAt) (n : ℕ) :
    system.ownerRegistryRestrict n (system.stage (n + 1)).ownerRegistry =
      (system.stage n).ownerRegistry :=
  stageOwnerRestrictionOfSuccessor system n

theorem d37StageHistoryRestrictionOfSuccessor
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {RegistryAt : ℕ → SourceIdentity SourceToken → Type uG}
    {HistoryAt : ℕ → SourceIdentity SourceToken → Type uH}
    {ResidualAt : ℕ → SourceIdentity SourceToken → Type uR}
    {CoherenceAt :
      (n : ℕ) → (s : SourceIdentity SourceToken) →
        HistoryAt n s → RegistryAt n s → Type uC}
    (system : D37NativeStageHistoryOwnerSystem SourceToken source
      RegistryAt HistoryAt ResidualAt CoherenceAt) (n : ℕ) :
    system.historyRestrict n (system.stage (n + 1)).activeHistory =
      (system.stage n).activeHistory :=
  stageHistoryRestrictionOfSuccessor system n

theorem d37StageResidualRestrictionOfSuccessor
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {RegistryAt : ℕ → SourceIdentity SourceToken → Type uG}
    {HistoryAt : ℕ → SourceIdentity SourceToken → Type uH}
    {ResidualAt : ℕ → SourceIdentity SourceToken → Type uR}
    {CoherenceAt :
      (n : ℕ) → (s : SourceIdentity SourceToken) →
        HistoryAt n s → RegistryAt n s → Type uC}
    (system : D37NativeStageHistoryOwnerSystem SourceToken source
      RegistryAt HistoryAt ResidualAt CoherenceAt) (n : ℕ) :
    system.residualRestrict n (system.stage (n + 1)).typedResidual =
      (system.stage n).typedResidual :=
  stageResidualRestrictionOfSuccessor system n


end UGSLean.D37StageHistory
