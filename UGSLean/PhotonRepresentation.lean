import Mathlib
import UGSLean.PhotonMomentum
import UGSLean.PhotonPolarization
import UGSLean.PhotonMaxwellScreen
import UGSLean.PhotonReceiving
import UGSLean.PhotonHilbertQuotient

/-!
# Paper III — standard single-photon representation and source receiving

This module ports the standard null-cone/helicity representation, its local
Wigner cocycle, the original momentum pushforward, and the Chapter 7–8
receiving statements.  It records the exact mathematical interfaces and
their source domains.  It deliberately supplies no complete-carrier H_M6
instance, no new source measure, and no proof receipt in place of the
corresponding Books hypotheses.
-/

open MeasureTheory
open scoped ENNReal

namespace UGSLean.PhotonRepresentation

universe uLor uP uLG uChart uHil uSrc uFib uQ uOp

abbrev SpatialVector := Fin 3 → ℝ
abbrev MinkowskiVector := ℝ × SpatialVector
abbrev HelicityIndex := Fin 2
abbrev LittleGroupTranslation := Fin 2 → ℝ

/-- The (+---) convention used by the standard photon representation.
The UGS source coframe in the other chapters uses the opposite signature. -/
def minkowskiEtaPairing (a b : MinkowskiVector) : ℝ :=
  a.1 * b.1 - ∑ i : Fin 3, a.2 i * b.2 i

/-- Future nonzero null momenta in the standard (+---) convention. -/
abbrev FutureNullMomentum :=
  {p : MinkowskiVector // minkowskiEtaPairing p p = 0 ∧ 0 < p.1}

/-- The original fixed-parent/owner momentum map, embedded in the
standard (+---) future null cone without changing its source velocity. -/
def sourcePhotonMomentum
    (fiber : UGSLean.PhotonMomentum.FixedParentOwnerFiber)
    (v : UGSLean.PhotonMomentum.AdmittedPrimitiveVelocity fiber) :
    FutureNullMomentum :=
  ⟨UGSLean.PhotonMomentum.sourceMomentum fiber v, by
    have h :=
      UGSLean.PhotonMomentum.sourceMomentum_is_future_nonzero_null fiber v
    constructor
    · unfold minkowskiEtaPairing
      have hsum := h.2
      unfold UGSLean.PhotonMomentum.spatialNormSq at hsum
      nlinarith [hsum]
    · exact h.1⟩

def photonMomentumEnergy (p : FutureNullMomentum) : ℝ := p.1.1

def photonMomentumDirection (p : FutureNullMomentum) : SpatialVector :=
  fun i => p.1.2 i / p.1.1

def photonSpatialNormSq (v : SpatialVector) : ℝ :=
  ∑ i : Fin 3, (v i) ^ 2

abbrev PhotonPositiveEnergy := {omega : ℝ // 0 < omega}
abbrev PhotonDirectionSphere :=
  {n : SpatialVector // photonSpatialNormSq n = 1}
abbrev PhotonPolarCoordinate :=
  PhotonPositiveEnergy × PhotonDirectionSphere

/-- The standard null-cone measure in polar coordinates:
\(d\mu_\gamma=\frac12\omega\,d\omega\,d\Omega\).
The radial and solid-angle measures are kept explicit so their normalization
cannot be silently replaced by a source probability law. -/
structure UGSPhotonNullConePolarMeasureData where
  radialLebesgueMeasure : Measure PhotonPositiveEnergy
  radialLebesgueMeasureIntervalFormula :
    ∀ a b, 0 ≤ a → a ≤ b →
      radialLebesgueMeasure {omega | a < omega.1 ∧ omega.1 ≤ b} =
        ENNReal.ofReal (b - a)
  solidAngleMeasure : Measure PhotonDirectionSphere
  solidAngleMeasureTotalMass :
    solidAngleMeasure Set.univ = ENNReal.ofReal (4 * Real.pi)
  polarCoordinateMeasure : Measure PhotonPolarCoordinate
  polarCoordinateMeasureIsOmegaHalfProduct :
    polarCoordinateMeasure =
      (radialLebesgueMeasure.prod solidAngleMeasure).withDensity
        (fun x => ENNReal.ofReal (x.1.1 / 2))
  momentumCoordinates :
    FutureNullMomentum → PhotonPolarCoordinate
  momentumCoordinatesMeasurable : Measurable momentumCoordinates
  momentumCoordinatesEnergyIsTheNullConeEnergy :
    ∀ p, (momentumCoordinates p).1.1 = photonMomentumEnergy p
  momentumCoordinatesDirectionIsTheNullConeDirection :
    ∀ p, (momentumCoordinates p).2.1 = photonMomentumDirection p
  momentumFromCoordinates :
    PhotonPolarCoordinate → FutureNullMomentum
  momentumFromCoordinatesMeasurable : Measurable momentumFromCoordinates
  momentumCoordinatesLeftInverse :
    ∀ p, momentumFromCoordinates (momentumCoordinates p) = p
  momentumCoordinatesRightInverse :
    ∀ x, momentumCoordinates (momentumFromCoordinates x) = x
  momentumMeasure : Measure FutureNullMomentum
  momentumMeasureIsThePolarCoordinatePushforward :
    Measure.map momentumCoordinates momentumMeasure =
      polarCoordinateMeasure

/-- Lorentz action and the semidirect-product data for the Poincaré group.
The group laws are explicit fields so the
representation does not silently assume a different action convention. -/
structure UGSPhotonPoincareGroupData where
  Lorentz : Type uLor
  lorentzMultiply : Lorentz → Lorentz → Lorentz
  lorentzOne : Lorentz
  lorentzInverse : Lorentz → Lorentz
  lorentzMultiplyAssoc :
    ∀ a b c,
      lorentzMultiply (lorentzMultiply a b) c =
        lorentzMultiply a (lorentzMultiply b c)
  lorentzOneLeft : ∀ a, lorentzMultiply lorentzOne a = a
  lorentzOneRight : ∀ a, lorentzMultiply a lorentzOne = a
  lorentzInverseLeft : ∀ a,
    lorentzMultiply (lorentzInverse a) a = lorentzOne
  lorentzInverseRight : ∀ a,
    lorentzMultiply a (lorentzInverse a) = lorentzOne
  vectorAction : Lorentz → MinkowskiVector → MinkowskiVector
  vectorActionPreservesEta :
    ∀ g a b,
      minkowskiEtaPairing (vectorAction g a) (vectorAction g b) =
        minkowskiEtaPairing a b
  vectorActionOne : ∀ a, vectorAction lorentzOne a = a
  vectorActionCompose :
    ∀ g h a,
      vectorAction (lorentzMultiply g h) a =
        vectorAction g (vectorAction h a)
  momentumAction : Lorentz → FutureNullMomentum → FutureNullMomentum
  momentumActionMeasurable : ∀ g, Measurable (momentumAction g)
  momentumActionOne : ∀ p, momentumAction lorentzOne p = p
  momentumActionCompose :
    ∀ g h p,
      momentumAction (lorentzMultiply g h) p =
        momentumAction g (momentumAction h p)
  momentumActionAgreesWithVectorAction :
    ∀ g p,
      (momentumAction g p).1 = vectorAction g p.1
  Element : Type uP
  elementMultiply : Element → Element → Element
  elementOne : Element
  elementInverse : Element → Element
  translationPart : Element → MinkowskiVector
  lorentzPart : Element → Lorentz
  translationOnly : MinkowskiVector → Element
  lorentzOnly : Lorentz → Element
  elementMultiplyAssoc :
    ∀ a b c,
      elementMultiply (elementMultiply a b) c =
        elementMultiply a (elementMultiply b c)
  elementOneLeft : ∀ a, elementMultiply elementOne a = a
  elementOneRight : ∀ a, elementMultiply a elementOne = a
  elementInverseLeft : ∀ a,
    elementMultiply (elementInverse a) a = elementOne
  elementInverseRight : ∀ a,
    elementMultiply a (elementInverse a) = elementOne
  elementMultiplyTranslation :
    ∀ a b,
      translationPart (elementMultiply a b) =
        translationPart a +
          vectorAction (lorentzPart a) (translationPart b)
  elementMultiplyLorentz :
    ∀ a b,
      lorentzPart (elementMultiply a b) =
        lorentzMultiply (lorentzPart a) (lorentzPart b)
  translationOnlyHasZeroLorentz :
    ∀ a, lorentzPart (translationOnly a) = lorentzOne
  translationOnlyHasTranslation :
    ∀ a, translationPart (translationOnly a) = a
  lorentzOnlyHasLorentz :
    ∀ g, lorentzPart (lorentzOnly g) = g
  lorentzOnlyHasZeroTranslation :
    ∀ g, translationPart (lorentzOnly g) = 0
  elementReconstructsFromTranslationAndLorentz :
    ∀ g,
      g = elementMultiply (translationOnly (translationPart g))
        (lorentzOnly (lorentzPart g))

def rotateLittleGroupTranslation (rotation : ℂ) (v : LittleGroupTranslation) :
    LittleGroupTranslation :=
  fun i =>
    if i = 0 then
      rotation.re * v 0 - rotation.im * v 1
    else
      rotation.im * v 0 + rotation.re * v 1

/-- The ISO(2) little-group multiplication is the Euclidean semidirect
product: translations rotate before being added, while rotations multiply. -/
structure UGSPhotonLittleGroupData where
  LittleGroup : Type uLG
  multiply : LittleGroup → LittleGroup → LittleGroup
  identity : LittleGroup
  rotationPhase : LittleGroup → ℂ
  rotationPhaseUnit : ∀ a, Complex.normSq (rotationPhase a) = 1
  translationPart : LittleGroup → LittleGroupTranslation
  multiplyRotation :
    ∀ a b,
      rotationPhase (multiply a b) =
        rotationPhase a * rotationPhase b
  multiplyTranslation :
    ∀ a b,
      translationPart (multiply a b) =
        translationPart a +
          rotateLittleGroupTranslation (rotationPhase a) (translationPart b)
  identityRotation : rotationPhase identity = 1
  identityTranslation : translationPart identity = 0
  multiplyAssoc :
    ∀ a b c,
      multiply (multiply a b) c = multiply a (multiply b c)
  identityLeft : ∀ a, multiply identity a = a
  identityRight : ∀ a, multiply a identity = a

/-- The local Wigner element and its strict group-valued cocycle. -/
structure UGSPhotonWignerCocycle
    (poincare : UGSPhotonPoincareGroupData)
    (littleGroup : UGSPhotonLittleGroupData) where
  wigner : poincare.Lorentz → FutureNullMomentum → littleGroup.LittleGroup
  wignerCocycle :
    ∀ g h p,
      wigner (poincare.lorentzMultiply g h) p =
        littleGroup.multiply
          (wigner g (poincare.momentumAction h p))
          (wigner h p)
  wignerIdentity :
    ∀ p, wigner poincare.lorentzOne p = littleGroup.identity

def photonStandardNullVector : MinkowskiVector :=
  (1, fun i => if i = 2 then 1 else 0)

/-- The north/south Wigner standard sections used in the paper.  Their
transition is the actual Lorentz rotation \(R_z(2\\varphi)\), not an
assumed globally smooth transverse frame. -/
structure UGSPhotonStandardLorentzSections
    (poincare : UGSPhotonPoincareGroupData)
    (Chart : Type uChart)
    (bundle : UGSPhotonHelicityBundle Chart)
    [MeasurableSpace poincare.Lorentz] where
  standardBoostZ : ℝ → poincare.Lorentz
  standardRotationZ : ℝ → poincare.Lorentz
  standardRotationY : ℝ → poincare.Lorentz
  directionPolarAngles : FutureNullMomentum → ℝ × ℝ
  northSection :
    {p : FutureNullMomentum // p ∈ bundle.chartDomain bundle.northChart} →
      poincare.Lorentz
  southSection :
    {p : FutureNullMomentum // p ∈ bundle.chartDomain bundle.southChart} →
      poincare.Lorentz
  northSectionMeasurable : Measurable northSection
  southSectionMeasurable : Measurable southSection
  northSectionFormula :
    ∀ p,
      northSection p =
        poincare.lorentzMultiply
          (poincare.lorentzMultiply
            (poincare.lorentzMultiply
              (standardRotationZ (directionPolarAngles p.1).2)
              (standardRotationY (directionPolarAngles p.1).1))
            (standardRotationZ (-(directionPolarAngles p.1).2)))
          (standardBoostZ (Real.log (photonMomentumEnergy p.1)))
  southSectionFormula :
    ∀ p,
      southSection p =
        poincare.lorentzMultiply
          (poincare.lorentzMultiply
            (poincare.lorentzMultiply
              (standardRotationZ (directionPolarAngles p.1).2)
              (standardRotationY (directionPolarAngles p.1).1))
            (standardRotationZ (directionPolarAngles p.1).2))
          (standardBoostZ (Real.log (photonMomentumEnergy p.1)))
  northSectionSendsStandardNullVectorToMomentum :
    ∀ p,
      poincare.vectorAction (northSection p) photonStandardNullVector = p.1.1
  southSectionSendsStandardNullVectorToMomentum :
    ∀ p,
      poincare.vectorAction (southSection p) photonStandardNullVector = p.1.1
  northSouthTransition :
    ∀ p : {p : FutureNullMomentum //
        p ∈ bundle.chartDomain bundle.northChart ∧
        p ∈ bundle.chartDomain bundle.southChart},
      poincare.lorentzMultiply
        (poincare.lorentzInverse (northSection ⟨p.1, p.2.1⟩))
        (southSection ⟨p.1, p.2.2⟩) =
          standardRotationZ (2 * (directionPolarAngles p.1).2)

/-- The abstract Wigner cocycle is tied to the standard-section formula
on each chart, with the little group embedded as the stabilizer of the
standard future null vector. -/
structure UGSPhotonWignerCocycleOfSections
    (poincare : UGSPhotonPoincareGroupData)
    (littleGroup : UGSPhotonLittleGroupData)
    (wigner : UGSPhotonWignerCocycle poincare littleGroup)
    (Chart : Type uChart)
    (bundle : UGSPhotonHelicityBundle Chart)
    [MeasurableSpace poincare.Lorentz]
    (sections : UGSPhotonStandardLorentzSections poincare Chart bundle) where
  embedLittleGroup : littleGroup.LittleGroup → poincare.Lorentz
  embeddedLittleGroupFixesStandardNull :
    ∀ h,
      poincare.vectorAction (embedLittleGroup h) photonStandardNullVector =
        photonStandardNullVector
  northSectionCocycle :
    ∀ g (p : {p : FutureNullMomentum //
        p ∈ bundle.chartDomain bundle.northChart ∧
        poincare.momentumAction g p.1 ∈ bundle.chartDomain bundle.northChart}),
      embedLittleGroup (wigner.wigner g p.1) =
        poincare.lorentzMultiply
          (poincare.lorentzInverse
            (sections.northSection ⟨poincare.momentumAction g p.1, p.2.2⟩))
          (poincare.lorentzMultiply g (sections.northSection ⟨p.1, p.2.1⟩))
  southSectionCocycle :
    ∀ g (p : {p : FutureNullMomentum //
        p ∈ bundle.chartDomain bundle.southChart ∧
        poincare.momentumAction g p.1 ∈ bundle.chartDomain bundle.southChart}),
      embedLittleGroup (wigner.wigner g p.1) =
        poincare.lorentzMultiply
          (poincare.lorentzInverse
            (sections.southSection ⟨poincare.momentumAction g p.1, p.2.2⟩))
          (poincare.lorentzMultiply g (sections.southSection ⟨p.1, p.2.1⟩))

/-- The two physical helicity characters.  The translation coordinates of
ISO(2) do not enter the character; only the rotation angle acts. -/
def helicityMatrix (littleGroup : UGSPhotonLittleGroupData)
    (w : littleGroup.LittleGroup) : HelicityIndex → HelicityIndex → ℂ :=
  fun i j =>
    if i = j then
      if i = 0 then
        littleGroup.rotationPhase w
      else
        Complex.conj (littleGroup.rotationPhase w)
    else 0

theorem helicityMatrix_offDiagonal
    (littleGroup : UGSPhotonLittleGroupData)
    (w : littleGroup.LittleGroup) (i j : HelicityIndex) (h : i ≠ j) :
    helicityMatrix littleGroup w i j = 0 := by
  simp [helicityMatrix, h]

/-- Local north/south trivializations of the helicity bundle.  The transition
phases have winding numbers +2 and -2, so the two helicity lines are not
globally trivial even though their direct sum has vanishing first Chern class. -/
structure UGSPhotonHelicityBundle
    (Chart : Type uChart) where
  chartDomain : Chart → Set FutureNullMomentum
  northChart southChart : Chart
  northAndSouthCover :
    ∀ p, p ∈ chartDomain northChart ∨ p ∈ chartDomain southChart
  transitionAngle : FutureNullMomentum → ℝ
  plusTransitionPhase : FutureNullMomentum → ℂ
  minusTransitionPhase : FutureNullMomentum → ℂ
  plusTransitionIsWindingTwo :
    ∀ p,
      plusTransitionPhase p =
        Complex.exp (Complex.I * ((2 * transitionAngle p : ℝ) : ℂ))
  minusTransitionIsWindingMinusTwo :
    ∀ p,
      minusTransitionPhase p =
        Complex.exp (-Complex.I * ((2 * transitionAngle p : ℝ) : ℂ))
  plusFirstChernNumber : ℤ
  plusFirstChernNumberIsTwo : plusFirstChernNumber = 2
  minusFirstChernNumber : ℤ
  minusFirstChernNumberIsMinusTwo : minusFirstChernNumber = -2
  directSumFirstChernNumber :
    plusFirstChernNumber + minusFirstChernNumber = 0

/-- The standard single-photon representation on the helicity bundle.
Wavefunctions are chart-local sections; no global trivialization of the
two helicity line bundles is assumed. -/
structure UGSPhotonStandardRepresentation
    (poincare : UGSPhotonPoincareGroupData)
    (littleGroup : UGSPhotonLittleGroupData)
    (wigner : UGSPhotonWignerCocycle poincare littleGroup)
    (Chart : Type uChart)
    (bundle : UGSPhotonHelicityBundle Chart)
    (polarMeasure : UGSPhotonNullConePolarMeasureData)
    (momentumMeasure : Measure FutureNullMomentum)
    (Hilbert : Type uHil)
    [NormedAddCommGroup Hilbert] [NormedSpace ℂ Hilbert]
    [InnerProductSpace ℂ Hilbert] [CompleteSpace Hilbert] where
  momentumMeasureIsTheStandardPolarMeasure :
    momentumMeasure = polarMeasure.momentumMeasure
  wavefunction : Hilbert → Chart →
    FutureNullMomentum → HelicityIndex → ℂ
  wavefunctionMeasurable :
    ∀ f chart i, Measurable (fun p => wavefunction f chart p i)
  wavefunctionNormDensity : Hilbert → FutureNullMomentum → ℝ≥0∞
  wavefunctionNormDensityIsHelicitySum :
    ∀ f p chart, p ∈ bundle.chartDomain chart →
      wavefunctionNormDensity f p =
        ∑ i : HelicityIndex,
          ENNReal.ofReal (Complex.normSq (wavefunction f chart p i))
  hilbertNormSquared : Hilbert → ℝ≥0∞
  hilbertNormIsNullConeIntegral :
    ∀ f,
      hilbertNormSquared f =
        ∫⁻ p, wavefunctionNormDensity f p ∂momentumMeasure
  lorentzMeasureInvariant :
    ∀ g,
      Measure.map (poincare.momentumAction g) momentumMeasure =
        momentumMeasure
  action : poincare.Element → Hilbert → Hilbert
  actionLinear :
    ∀ g,
      (∀ f h, action g (f + h) = action g f + action g h) ∧
      (∀ (c : ℂ) f, action g (c • f) = c • action g f)
  actionNormPreserving :
    ∀ g f, ‖action g f‖ = ‖f‖
  actionComposition :
    ∀ g h f,
      action (poincare.elementMultiply g h) f =
        action g (action h f)
  translationFormula :
    ∀ a f chart p i,
      wavefunction (action (poincare.translationOnly a) f) chart p i =
        Complex.exp
          (-Complex.I * (minkowskiEtaPairing a p.1 : ℂ)) *
          wavefunction f chart p i
  lorentzFormula :
    ∀ g f chart p i,
      p ∈ bundle.chartDomain chart →
      poincare.momentumAction (poincare.lorentzInverse g) p ∈
        bundle.chartDomain chart →
      wavefunction (action (poincare.lorentzOnly g) f) chart p i =
        ∑ j : HelicityIndex,
          helicityMatrix littleGroup
            (wigner.wigner g
              (poincare.momentumAction (poincare.lorentzInverse g) p))
              i j *
          wavefunction f chart
            (poincare.momentumAction (poincare.lorentzInverse g) p) j
  chartTransitionCompatibility :
    ∀ f p,
      p ∈ bundle.chartDomain bundle.northChart →
      p ∈ bundle.chartDomain bundle.southChart →
      wavefunction f bundle.northChart p 0 =
        bundle.plusTransitionPhase p *
          wavefunction f bundle.southChart p 0 ∧
      wavefunction f bundle.northChart p 1 =
        bundle.minusTransitionPhase p *
          wavefunction f bundle.southChart p 1

/-- The original momentum pushforward theorem on the complete admitted
physical source carrier.  The fixed parent/owner inverse acts only on the
three-dimensional primitive-velocity coordinate; it does not invert the
complete source record or erase its conditional history multiplicity. -/
structure UGSPhotonMomentumPushforwardTheorem
    (SourceCarrier Fiber : Type uSrc)
    [MeasurableSpace SourceCarrier] [MeasurableSpace Fiber]
    (sourceMeasure : Measure SourceCarrier)
    (momentumMap : SourceCarrier → FutureNullMomentum)
    (polarMeasure : UGSPhotonNullConePolarMeasureData)
    (momentumMeasure : Measure FutureNullMomentum) where
  momentumMeasureIsTheStandardPolarMeasure :
    momentumMeasure = polarMeasure.momentumMeasure
  momentumMapMeasurable : Measurable momentumMap
  sourcePushforward : Measure FutureNullMomentum
  sourcePushforwardIsOriginalMap :
    sourcePushforward = Measure.map momentumMap sourceMeasure
  density : FutureNullMomentum → ℝ≥0∞
  densityMeasurable : Measurable density
  sourcePushforwardHasRNdensity :
    sourcePushforward = momentumMeasure.withDensity density
  rnHalfDensity : FutureNullMomentum → ℝ≥0∞
  rnHalfDensityMeasurable : Measurable rnHalfDensity
  rnHalfDensitySquaredIsTheRNdensity :
    ∀ p, rnHalfDensity p ^ 2 = density p
  densityStrictlyPositiveAlmostEverywhere :
    ∀ᵐ p ∂momentumMeasure, 0 < density p
  sourceAndInvariantMeasuresHaveSameNullSets :
    ∀ set, MeasurableSet set →
      (sourcePushforward set = 0 ↔ momentumMeasure set = 0)

  fiberParameter : SourceCarrier → Fiber
  fiberParameterMeasurable : Measurable fiberParameter
  primitiveVelocityReadout : SourceCarrier → SpatialVector
  primitiveVelocityReadoutMeasurable : Measurable primitiveVelocityReadout
  fiberVelocityDomain : Fiber → Set SpatialVector
  fiberVelocityDomainMeasurable :
    ∀ xi, MeasurableSet (fiberVelocityDomain xi)
  sourceVelocityReadoutBelongsToItsFixedFiber :
    ∀ a,
      primitiveVelocityReadout a ∈ fiberVelocityDomain (fiberParameter a)
  fixedParentOwnerData : Fiber →
    UGSLean.PhotonMomentum.FixedParentOwnerFiber
  fiberAdmittedVelocity :
    ∀ xi, {v : SpatialVector // v ∈ fiberVelocityDomain xi} →
      UGSLean.PhotonMomentum.AdmittedPrimitiveVelocity (fixedParentOwnerData xi)
  fiberAdmittedVelocityHasSamePrimitiveVelocity :
    ∀ xi v,
      UGSLean.PhotonMomentum.primitiveVelocity (fixedParentOwnerData xi)
        (fiberAdmittedVelocity xi v) = v.1
  sourceFiberMomentumMap :
    Fiber → SpatialVector → FutureNullMomentum
  sourceFiberMomentumMapIsOriginalPrimitiveKappa :
    ∀ xi (v : SpatialVector) (hv : v ∈ fiberVelocityDomain xi),
      sourceFiberMomentumMap xi v =
        sourcePhotonMomentum (fixedParentOwnerData xi)
          (fiberAdmittedVelocity xi ⟨v, hv⟩)
  sourceFiberMomentumMapMeasurable :
    ∀ xi, Measurable (sourceFiberMomentumMap xi)
  sourceMomentumIsTheSameFiberMap :
    ∀ a,
      momentumMap a =
        sourceFiberMomentumMap (fiberParameter a)
          (primitiveVelocityReadout a)
  fiberVelocityMeasure : Fiber → Measure SpatialVector
  fiberVelocityMeasureIsOriginalUnnormalizedConditionalVelocityLaw :
    ∀ xi,
      fiberVelocityMeasure xi (fiberVelocityDomain xiᶜ) = 0
  fiberMomentumImage : Fiber → Set FutureNullMomentum
  fiberInverse : Fiber → FutureNullMomentum → SpatialVector
  fiberInverseMeasurable : ∀ xi, Measurable (fiberInverse xi)
  fiberLeftInverse :
    ∀ xi v, v ∈ fiberVelocityDomain xi →
      fiberInverse xi (sourceFiberMomentumMap xi v) = v
  fiberRightInverse :
    ∀ xi p, p ∈ fiberMomentumImage xi →
      sourceFiberMomentumMap xi (fiberInverse xi p) = p

  fiberDifferential :
    Fiber → SpatialVector → SpatialVector →ₗ[ℝ] MinkowskiVector
  fiberDifferentialIsActualFrechetDerivative :
    ∀ xi v, v ∈ fiberVelocityDomain xi →
      HasFDerivAt (fun q => (sourceFiberMomentumMap xi q).1)
        (fiberDifferential xi v) v
  fiberDifferentialRankIsThree :
    ∀ xi v, v ∈ fiberVelocityDomain xi →
      Module.finrank ℝ (LinearMap.range (fiberDifferential xi v)) = 3

  fiberAtlasMeasure : Measure Fiber
  sourceConditionalMeasure : Fiber → Measure SourceCarrier
  sourceConditionalMeasureSupportedOnSameFiber :
    ∀ xi,
      sourceConditionalMeasure xi {a | fiberParameter a ≠ xi} = 0
  sourceMeasureIsTheOriginalConditionalMixture :
    ∀ A, MeasurableSet A →
      sourceMeasure A =
        ∫⁻ xi, sourceConditionalMeasure xi A ∂fiberAtlasMeasure
  fiberVelocityMeasureIsTheSameSourceVelocityReadout :
    ∀ xi,
      fiberVelocityMeasure xi =
        Measure.map primitiveVelocityReadout (sourceConditionalMeasure xi)
  fiberMomentumPushforward : Fiber → Measure FutureNullMomentum
  fiberMomentumPushforwardIsExactUnnormalizedMap :
    ∀ xi,
      fiberMomentumPushforward xi =
        Measure.map (sourceFiberMomentumMap xi)
          (Measure.restrict (fiberVelocityMeasure xi)
            (fiberVelocityDomain xi))

  fiberParentCenterVelocity : Fiber → SpatialVector
  fiberPrimitiveMass : Fiber → ℝ
  fiberPrimitiveMassPositive : ∀ xi, 0 < fiberPrimitiveMass xi
  fiberParentRadius : Fiber → ℝ
  fiberParentRadiusPositive : ∀ xi, 0 < fiberParentRadius xi
  fiberVelocityDensity : Fiber → SpatialVector → ℝ≥0∞
  fiberVelocityMeasureHasOriginalLebesgueDensity :
    ∀ᵐ xi ∂fiberAtlasMeasure,
      fiberVelocityMeasure xi =
        volume.withDensity (fiberVelocityDensity xi)
  fiberMomentumDensity : Fiber → FutureNullMomentum → ℝ≥0∞
  fiberMomentumPushforwardHasNullConeDensity :
    ∀ᵐ xi ∂fiberAtlasMeasure,
      fiberMomentumPushforward xi =
        momentumMeasure.withDensity (fiberMomentumDensity xi)
  fiberMomentumDensityIsTheOriginalJacobianFormula :
    ∀ᵐ xi ∂fiberAtlasMeasure, ∀ᵐ p ∂momentumMeasure,
      let omega := photonMomentumEnergy p
      let direction := photonMomentumDirection p
      let velocity : SpatialVector :=
        fun i =>
          fiberParentCenterVelocity xi i +
            fiberParentRadius xi * omega /
              Real.sqrt (fiberPrimitiveMass xi ^ 2 + omega ^ 2) *
              direction i
      fiberMomentumDensity xi p =
        2 * fiberVelocityDensity xi velocity *
          ENNReal.ofReal
            ((fiberPrimitiveMass xi ^ 2) *
              (fiberParentRadius xi ^ 3) * omega /
              Real.rpow (fiberPrimitiveMass xi ^ 2 + omega ^ 2) (5 / 2 : ℝ))
  globalRNdensityIsTheSameConditionalFiberMixture :
    ∀ᵐ p ∂momentumMeasure,
      density p =
        ∫⁻ xi, fiberMomentumDensity xi p ∂fiberAtlasMeasure

  sourcePushforwardIsConditionalFiberMixture :
    ∀ B, MeasurableSet B →
      sourcePushforward B =
        ∫⁻ xi, fiberMomentumPushforward xi B ∂fiberAtlasMeasure

/-- The source-side physical quotient and its standard single-photon
readout.  This is the Chapter 7 conclusion under the original H_M6
same-carrier receiving and the source-generated dense range statement. -/
structure UGSPhotonPhysicalQuotientUnitary
    (SourcePhysicalHilbert StandardPhotonHilbert : Type uHil)
    [NormedAddCommGroup SourcePhysicalHilbert]
    [NormedSpace ℂ SourcePhysicalHilbert]
    [InnerProductSpace ℂ SourcePhysicalHilbert]
    [CompleteSpace SourcePhysicalHilbert]
    [NormedAddCommGroup StandardPhotonHilbert]
    [NormedSpace ℂ StandardPhotonHilbert]
    [InnerProductSpace ℂ StandardPhotonHilbert]
    [CompleteSpace StandardPhotonHilbert] where
  photonReadout : SourcePhysicalHilbert → StandardPhotonHilbert
  canonicalLift : StandardPhotonHilbert → SourcePhysicalHilbert
  photonReadoutLinear :
    (∀ x y, photonReadout (x + y) = photonReadout x + photonReadout y) ∧
    (∀ (c : ℂ) x, photonReadout (c • x) = c • photonReadout x)
  canonicalLiftLinear :
    (∀ x y, canonicalLift (x + y) = canonicalLift x + canonicalLift y) ∧
    (∀ (c : ℂ) x, canonicalLift (c • x) = c • canonicalLift x)
  readoutAfterLift : ∀ psi, photonReadout (canonicalLift psi) = psi
  liftAfterReadout : ∀ x, canonicalLift (photonReadout x) = x
  photonReadoutIsometry : ∀ x, ‖photonReadout x‖ = ‖x‖
  canonicalLiftIsometry : ∀ psi, ‖canonicalLift psi‖ = ‖psi‖

/-- The physical photon Hilbert space is the exact range of the
conditional-expectation projection from Appendix H.1.  Its readout and
canonical lift are the actual quotient maps already defined in
PhotonHilbertQuotient, rather than a second abstractly chosen isometry. -/
structure UGSPhotonPhysicalQuotientUnitaryOfConditionalExpectation
    (SourceHilbert PhotonHilbert StandardPhotonHilbert PhysicalHilbert : Type*)
    [NormedAddCommGroup PhysicalHilbert] [NormedSpace ℂ PhysicalHilbert]
    [InnerProductSpace ℂ PhysicalHilbert] [CompleteSpace PhysicalHilbert]
    (conditionalQuotient :
      UGSLean.PhotonHilbertQuotient.UGSPhotonConditionalExpectationQuotient
        SourceHilbert PhotonHilbert StandardPhotonHilbert)
    (physicalEmbedding : PhysicalHilbert → SourceHilbert) where
  physicalEmbeddingIsometry :
    ∀ x, ‖physicalEmbedding x‖ = ‖x‖
  physicalEmbeddingIsExactlyTheConditionalExpectationRange :
    ∀ f,
      UGSLean.PhotonHilbertQuotient.conditionalExpectationProjection
        conditionalQuotient f = f ↔
      ∃ x, physicalEmbedding x = f
  physicalQuotientUnitary :
    UGSPhotonPhysicalQuotientUnitary PhysicalHilbert StandardPhotonHilbert
  readoutIsTheOriginalConditionalExpectationReadout :
    ∀ x,
      physicalQuotientUnitary.photonReadout x =
        UGSLean.PhotonHilbertQuotient.photonQuotientReadout
          conditionalQuotient (physicalEmbedding x)
  liftIsTheOriginalCanonicalPhotonLift :
    ∀ psi,
      physicalEmbedding (physicalQuotientUnitary.canonicalLift psi) =
        UGSLean.PhotonHilbertQuotient.canonicalPhotonLift
          conditionalQuotient psi

/-- Source and standard Poincaré actions intertwine on the same original
physical radiative quotient.  The Stone-time generator is kept distinct
from the photon radial momentum observable. -/
structure UGSPhotonSourcePoincareIntertwining
    (poincare : UGSPhotonPoincareGroupData)
    (littleGroup : UGSPhotonLittleGroupData)
    (wigner : UGSPhotonWignerCocycle poincare littleGroup)
    (Chart : Type uChart)
    (bundle : UGSPhotonHelicityBundle Chart)
    (polarMeasure : UGSPhotonNullConePolarMeasureData)
    (momentumMeasure : Measure FutureNullMomentum)
    (SourcePhysicalHilbert StandardPhotonHilbert : Type uHil)
    [NormedAddCommGroup SourcePhysicalHilbert]
    [NormedSpace ℂ SourcePhysicalHilbert]
    [InnerProductSpace ℂ SourcePhysicalHilbert]
    [CompleteSpace SourcePhysicalHilbert]
    [NormedAddCommGroup StandardPhotonHilbert]
    [NormedSpace ℂ StandardPhotonHilbert]
    [InnerProductSpace ℂ StandardPhotonHilbert]
    [CompleteSpace StandardPhotonHilbert] where
  standardRepresentation :
    UGSPhotonStandardRepresentation poincare littleGroup wigner Chart bundle
      polarMeasure momentumMeasure StandardPhotonHilbert
  unitaryReceiving :
    UGSPhotonPhysicalQuotientUnitary SourcePhysicalHilbert StandardPhotonHilbert
  sourceAction : poincare.Element → SourcePhysicalHilbert → SourcePhysicalHilbert
  sourceActionLinear :
    ∀ g,
      (∀ x y, sourceAction g (x + y) = sourceAction g x + sourceAction g y) ∧
      (∀ (c : ℂ) x, sourceAction g (c • x) = c • sourceAction g x)
  sourceActionNormPreserving :
    ∀ g x, ‖sourceAction g x‖ = ‖x‖
  sourceActionComposition :
    ∀ g h x,
      sourceAction (poincare.elementMultiply g h) x =
        sourceAction g (sourceAction h x)
  intertwines :
    ∀ g x,
      unitaryReceiving.photonReadout (sourceAction g x) =
        standardRepresentation.action g (unitaryReceiving.photonReadout x)

/-- Same-carrier receiving from the original complete-carrier H_M6
hypothesis into the conditional-expectation physical quotient.  The source
direction, M6 transverse response, owner/parent/history provenance and the
standard photon readout are all tied to one map; no R_star scoped datum is
promoted to a complete-carrier instance. -/
structure UGSPhotonM6ConditionalExpectationReceiving
    (SourceRaw SourceDirection SourceCoordinate PHField PhaseLine
      M6Reduced PhotonCarrier NullMomentum
      Owner Parent CompleteHistory OriginalKernel OriginalDenominator
      RNCoareaProvenance TypedResidualDestinations AdmittedLorentzArrow
      SourceHilbert PhotonHilbert StandardPhotonHilbert PhysicalHilbert : Type*)
    [NormedAddCommGroup SourceDirection] [NormedSpace ℝ SourceDirection]
    [NormedAddCommGroup SourceCoordinate] [NormedSpace ℝ SourceCoordinate]
    [NormedAddCommGroup PHField] [NormedSpace ℝ PHField]
    [NormedAddCommGroup PhaseLine] [NormedSpace ℝ PhaseLine]
    [MeasurableSpace SourceCoordinate] [MeasurableSpace PHField]
    [MeasurableSpace PhaseLine]
    [Zero M6Reduced] [Zero PhotonCarrier]
    [MeasurableSpace SourceRaw] [MeasurableSpace SourceDirection]
    [MeasurableSpace M6Reduced] [MeasurableSpace PhotonCarrier]
    [MeasurableSpace NullMomentum]
    [NormedAddCommGroup SourceHilbert] [InnerProductSpace ℂ SourceHilbert]
    [CompleteSpace SourceHilbert]
    [NormedAddCommGroup PhotonHilbert] [InnerProductSpace ℂ PhotonHilbert]
    [CompleteSpace PhotonHilbert]
    [NormedAddCommGroup StandardPhotonHilbert]
    [InnerProductSpace ℂ StandardPhotonHilbert]
    [CompleteSpace StandardPhotonHilbert]
    [NormedAddCommGroup PhysicalHilbert] [NormedSpace ℂ PhysicalHilbert]
    [InnerProductSpace ℂ PhysicalHilbert] [CompleteSpace PhysicalHilbert]
    (M6 :
      UGSLean.PhotonReceiving.UGSPhotonM6SameCarrierReceivingHypothesis
        SourceRaw SourceDirection SourceCoordinate PHField PhaseLine
        M6Reduced PhotonCarrier NullMomentum Owner Parent CompleteHistory
        OriginalKernel OriginalDenominator RNCoareaProvenance
        TypedResidualDestinations AdmittedLorentzArrow)
    (conditionalQuotient :
      UGSLean.PhotonHilbertQuotient.UGSPhotonConditionalExpectationQuotient
        SourceHilbert PhotonHilbert StandardPhotonHilbert)
    (physicalEmbedding : PhysicalHilbert → SourceHilbert)
    (unitaryReceiving :
      UGSPhotonPhysicalQuotientUnitaryOfConditionalExpectation
        SourceHilbert PhotonHilbert StandardPhotonHilbert PhysicalHilbert
        conditionalQuotient physicalEmbedding) where
  sourceDirectionToPhysicalHilbert : SourceDirection → PhysicalHilbert
  sourceDirectionToPhysicalHilbertMeasurable :
    Measurable sourceDirectionToPhysicalHilbert
  sourceDirectionHilbertRepresentative : SourceDirection → SourceHilbert
  sourceDirectionHilbertRepresentativeIsSamePhysicalEmbedding :
    ∀ c,
      sourceDirectionHilbertRepresentative c =
        physicalEmbedding (sourceDirectionToPhysicalHilbert c)
  sourceDirectionHilbertRepresentativeMeasurable :
    Measurable sourceDirectionHilbertRepresentative
  photonCarrierToStandardHilbert :
    PhotonCarrier → StandardPhotonHilbert
  photonCarrierToStandardHilbertMeasurable :
    Measurable photonCarrierToStandardHilbert
  sameCarrierTransverseReadout :
    ∀ c,
      photonCarrierToStandardHilbert (M6.sourceTransverseReadout c) =
        unitaryReceiving.physicalQuotientUnitary.photonReadout
          (sourceDirectionToPhysicalHilbert c)
  physicalHilbertOriginalProvenance :
    PhysicalHilbert →
      UGSLean.PhotonReceiving.UGSPhotonSourceProvenance
        Owner Parent CompleteHistory OriginalKernel OriginalDenominator
        RNCoareaProvenance TypedResidualDestinations
  physicalQuotientPreservesOriginalSourceProvenance :
    ∀ c,
      physicalHilbertOriginalProvenance
        (sourceDirectionToPhysicalHilbert c) =
          M6.sourceProvenance c

/-- A projection-valued measure on a Hilbert carrier, stated by its
orthogonal projection identities and strong countable additivity. -/
structure UGSPhotonProjectionValuedMeasure
    (Index Hilbert : Type*)
    [NormedAddCommGroup Hilbert] [NormedSpace ℂ Hilbert]
    [InnerProductSpace ℂ Hilbert] where
  projection : Set Index → Hilbert → Hilbert
  projectionIdempotent :
    ∀ B x, projection B (projection B x) = projection B x
  projectionIntersection :
    ∀ B C x, projection (B ∩ C) x = projection B (projection C x)
  projectionSelfAdjoint :
    ∀ B x y, inner (projection B x) y = inner x (projection B y)
  projectionOrthogonalOnDisjoint :
    ∀ B C, Disjoint B C → ∀ x, projection B (projection C x) = 0
  projectionIdentity : ∀ x, projection Set.univ x = x
  projectionCountablyAdditive :
    ∀ (sets : ℕ → Set Index),
      Pairwise (fun i j => Disjoint (sets i) (sets j)) →
      ∀ x,
        HasSum (fun n => projection (sets n) x)
          (projection (⋃ n, sets n) x)

/-- The source momentum PVM, its standard-photon receiving, and the joint
PVM with the Stone-time spectrum.  The two spectral coordinates remain
separate; their strong commutation is not an identification of generators. -/
structure UGSPhotonMomentumAndStonePVMReceiving
    (SourcePhysicalHilbert StandardPhotonHilbert : Type*)
    [NormedAddCommGroup SourcePhysicalHilbert]
    [NormedSpace ℂ SourcePhysicalHilbert]
    [InnerProductSpace ℂ SourcePhysicalHilbert]
    [NormedAddCommGroup StandardPhotonHilbert]
    [NormedSpace ℂ StandardPhotonHilbert]
    [InnerProductSpace ℂ StandardPhotonHilbert]
    (poincare : UGSPhotonPoincareGroupData)
    (sourceAction : poincare.Element → SourcePhysicalHilbert → SourcePhysicalHilbert)
    (standardAction : poincare.Element → StandardPhotonHilbert → StandardPhotonHilbert)
    (sourceReadout : SourcePhysicalHilbert → StandardPhotonHilbert) where
  standardMomentumPVM :
    UGSPhotonProjectionValuedMeasure FutureNullMomentum StandardPhotonHilbert
  sourceMomentumPVM :
    UGSPhotonProjectionValuedMeasure FutureNullMomentum SourcePhysicalHilbert
  sourceMomentumPVMIsLorentzCovariant :
    ∀ g B x,
      sourceAction (poincare.lorentzOnly g)
        (sourceMomentumPVM.projection B
          (sourceAction (poincare.lorentzOnly (poincare.lorentzInverse g)) x)) =
        sourceMomentumPVM.projection
          (Set.image (poincare.momentumAction g) B) x
  standardMomentumPVMIsLorentzCovariant :
    ∀ g B psi,
      standardAction (poincare.lorentzOnly g)
        (standardMomentumPVM.projection B
          (standardAction (poincare.lorentzOnly (poincare.lorentzInverse g)) psi)) =
        standardMomentumPVM.projection
          (Set.image (poincare.momentumAction g) B) psi
  sourceMomentumPVMIntertwinesStandard :
    ∀ B x,
      sourceReadout (sourceMomentumPVM.projection B x) =
        standardMomentumPVM.projection B (sourceReadout x)
  stoneTimePVM :
    UGSPhotonProjectionValuedMeasure ℝ SourcePhysicalHilbert
  momentumStoneStronglyCommute :
    ∀ A B x,
      stoneTimePVM.projection A (sourceMomentumPVM.projection B x) =
        sourceMomentumPVM.projection B (stoneTimePVM.projection A x)
  jointStoneMomentumPVM :
    UGSPhotonProjectionValuedMeasure (ℝ × FutureNullMomentum) SourcePhysicalHilbert
  jointPVMFirstMarginal :
    ∀ A x,
      jointStoneMomentumPVM.projection (A ×ˢ Set.univ) x =
        stoneTimePVM.projection A x
  jointPVMSecondMarginal :
    ∀ B x,
      jointStoneMomentumPVM.projection (Set.univ ×ˢ B) x =
        sourceMomentumPVM.projection B x

end UGSLean.PhotonRepresentation
