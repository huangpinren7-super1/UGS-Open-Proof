import UGSLean.D37

/-!
# D37 native observation receiving
AnTT port: UGS-Rattle/antt/src/D37Observation.antt
Mathematical authority: UGS-I PSC-1 and UGS-II SW3/SW4 observation
receiving on the same native state.
-/

namespace UGSLean.D37Observation

open UGSLean.D37

universe uS uA uV uC

structure NativeObservationStageProjection
    (NativeStateAt : ℕ → Type uS)
    (AdmissionState : Type uA)
    (ObservationValue : Type uV)
    (ObservationSufficientContext : Type uC)
    (stageStateToAdmission : (n : ℕ) → NativeStateAt n → AdmissionState)
    (nativeObservationField :
      (n : ℕ) → NativeStateAt n →
        InternalObservationRecord ObservationValue ObservationSufficientContext)
    (admissionObservation : AdmissionState → ObservationValue) where
  admissionObservationIsNativeFieldValue :
    ∀ n state,
      admissionObservation (stageStateToAdmission n state) =
        (nativeObservationField n state).value

def nativeObservationStageProjectionFromAdmission
    {NativeStateAt : ℕ → Type uS} {AdmissionState : Type uA}
    {ObservationValue : Type uV} {ObservationSufficientContext : Type uC}
    (stageStateToAdmission : (n : ℕ) → NativeStateAt n → AdmissionState)
    (nativeObservationRecord :
      AdmissionState → InternalObservationRecord ObservationValue ObservationSufficientContext)
    (admissionObservation : AdmissionState → ObservationValue)
    (pscObservationIsNativeFieldValue :
      ∀ state, admissionObservation state = (nativeObservationRecord state).value) :
    NativeObservationStageProjection NativeStateAt AdmissionState ObservationValue
      ObservationSufficientContext stageStateToAdmission
      (fun n state => nativeObservationRecord (stageStateToAdmission n state))
      admissionObservation :=
  ⟨fun n state => pscObservationIsNativeFieldValue (stageStateToAdmission n state)⟩

def nativeObservationStageValue
    {NativeStateAt : ℕ → Type uS} {AdmissionState : Type uA}
    {ObservationValue : Type uV} {ObservationSufficientContext : Type uC}
    {stageStateToAdmission : (n : ℕ) → NativeStateAt n → AdmissionState}
    {nativeObservationField :
      (n : ℕ) → NativeStateAt n →
        InternalObservationRecord ObservationValue ObservationSufficientContext}
    {admissionObservation : AdmissionState → ObservationValue}
    (_projection : NativeObservationStageProjection NativeStateAt AdmissionState
      ObservationValue ObservationSufficientContext stageStateToAdmission
      nativeObservationField admissionObservation)
    (n : ℕ) (state : NativeStateAt n) : ObservationValue :=
  (nativeObservationField n state).value

def nativeObservationStageSufficientContext
    {NativeStateAt : ℕ → Type uS} {AdmissionState : Type uA}
    {ObservationValue : Type uV} {ObservationSufficientContext : Type uC}
    {stageStateToAdmission : (n : ℕ) → NativeStateAt n → AdmissionState}
    {nativeObservationField :
      (n : ℕ) → NativeStateAt n →
        InternalObservationRecord ObservationValue ObservationSufficientContext}
    {admissionObservation : AdmissionState → ObservationValue}
    (_projection : NativeObservationStageProjection NativeStateAt AdmissionState
      ObservationValue ObservationSufficientContext stageStateToAdmission
      nativeObservationField admissionObservation)
    (n : ℕ) (state : NativeStateAt n) : ObservationSufficientContext :=
  (nativeObservationField n state).sufficientContext

theorem nativeObservationStageValueMatchesAdmission
    {NativeStateAt : ℕ → Type uS} {AdmissionState : Type uA}
    {ObservationValue : Type uV} {ObservationSufficientContext : Type uC}
    {stageStateToAdmission : (n : ℕ) → NativeStateAt n → AdmissionState}
    {nativeObservationField :
      (n : ℕ) → NativeStateAt n →
        InternalObservationRecord ObservationValue ObservationSufficientContext}
    {admissionObservation : AdmissionState → ObservationValue}
    (projection : NativeObservationStageProjection NativeStateAt AdmissionState
      ObservationValue ObservationSufficientContext stageStateToAdmission
      nativeObservationField admissionObservation)
    (n : ℕ) (state : NativeStateAt n) :
    admissionObservation (stageStateToAdmission n state) =
      nativeObservationStageValue projection n state :=
  projection.admissionObservationIsNativeFieldValue n state

theorem nativeObservationStageSW3Receiving
    {NativeStateAt : ℕ → Type uS} {AdmissionState : Type uA}
    {ObservationValue : Type uV} {ObservationSufficientContext : Type uC}
    {stageStateToAdmission : (n : ℕ) → NativeStateAt n → AdmissionState}
    {nativeObservationField :
      (n : ℕ) → NativeStateAt n →
        InternalObservationRecord ObservationValue ObservationSufficientContext}
    {admissionObservation : AdmissionState → ObservationValue}
    (projection : NativeObservationStageProjection NativeStateAt AdmissionState
      ObservationValue ObservationSufficientContext stageStateToAdmission
      nativeObservationField admissionObservation)
    (sw3Observation : (n : ℕ) → NativeStateAt n → ObservationValue)
    (sw3ObservationIsAdmissionObservation :
      ∀ n state, sw3Observation n state =
        admissionObservation (stageStateToAdmission n state))
    (n : ℕ) (state : NativeStateAt n) :
    sw3Observation n state = nativeObservationStageValue projection n state := by
  calc
    sw3Observation n state =
        admissionObservation (stageStateToAdmission n state) :=
      sw3ObservationIsAdmissionObservation n state
    _ = (nativeObservationField n state).value :=
      projection.admissionObservationIsNativeFieldValue n state
    _ = nativeObservationStageValue projection n state := rfl

end UGSLean.D37Observation
