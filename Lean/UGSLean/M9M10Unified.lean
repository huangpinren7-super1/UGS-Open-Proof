import UGSLean.M8
import UGSLean.M9
import UGSLean.M10
import UGSLean.M9M10Receiving
import UGSLean.M9M10RGPBridge

/-!
# M9–M10 unified original receiving

This module connects the original M8/M9 same-cut line-section vector
identity to the original M10 boundary readout through the already typed
M9/M10 finite-Gram boundary bridge. It then constructs the single M9–M10
tensor-product receiving object using the very same M10 original
construction, product-GNS Hilbert, independent pair, and same-mother path
law.

No second Hilbert space, new source, correlated-pair extension, or
independent boundary inverse is introduced.
-/

namespace UGSLean.M9M10Unified

open UGSLean.Source
open UGSLean.M8
open UGSLean.M9
open UGSLean.M10
open UGSLean.M9M10Receiving
open UGSLean.M9M10RGPBridge

universe uS

section OriginalUnifiedReceiving

variable
    {SourceToken : Type uS} {source : SourceIdentity SourceToken}
    {CutL PreparationL CutAlgebraL CoreL LeftHilbert ReceiptL : Type*}
    {domainL : UGSM9OriginalPreparationDomain SourceToken source
      CutL PreparationL CutAlgebraL}
    {JSCutL : PreparationL → CoreL}
    {coreToAlgebraL : CoreL → CutAlgebraL}
    {algebraMultiplyL : CutAlgebraL → CutAlgebraL → CutAlgebraL}
    {algebraDaggerL : CutAlgebraL → CutAlgebraL}
    {tauLL : CutAlgebraL → ℂ}
    {zetaLL : PreparationL → ℂ}
    {PsiCutL : CoreL → LeftHilbert}
    {cutInnerProductL : LeftHilbert → LeftHilbert → ℂ}
    {leftM9 : UGSM9OriginalCutPairingRepresentation SourceToken source
      CutL PreparationL CutAlgebraL CoreL LeftHilbert ℂ ReceiptL domainL
      JSCutL coreToAlgebraL algebraMultiplyL algebraDaggerL tauLL zetaLL
      PsiCutL cutInnerProductL}
    {leftRGP : UGSM9OriginalRGPStatement SourceToken source
      CutL PreparationL CutAlgebraL domainL zetaLL}
    {CutR PreparationR CutAlgebraR CoreR RightHilbert ReceiptR : Type*}
    {domainR : UGSM9OriginalPreparationDomain SourceToken source
      CutR PreparationR CutAlgebraR}
    {JSCutR : PreparationR → CoreR}
    {coreToAlgebraR : CoreR → CutAlgebraR}
    {algebraMultiplyR : CutAlgebraR → CutAlgebraR → CutAlgebraR}
    {algebraDaggerR : CutAlgebraR → CutAlgebraR}
    {tauLR : CutAlgebraR → ℂ}
    {zetaLR : PreparationR → ℂ}
    {PsiCutR : CoreR → RightHilbert}
    {cutInnerProductR : RightHilbert → RightHilbert → ℂ}
    {rightM9 : UGSM9OriginalCutPairingRepresentation SourceToken source
      CutR PreparationR CutAlgebraR CoreR RightHilbert ℂ ReceiptR domainR
      JSCutR coreToAlgebraR algebraMultiplyR algebraDaggerR tauLR zetaLR
      PsiCutR cutInnerProductR}
    {rightRGP : UGSM9OriginalRGPStatement SourceToken source
      CutR PreparationR CutAlgebraR domainR zetaLR}
    {BoundarySystem TensorHilbert BoundaryTensor M10Receipt : Type*}
    [InnerProductSpace ℂ TensorHilbert]
    [CompleteSpace TensorHilbert]
    {Cobordism SourceSystem DynamicalVariable ReceiptM
      LeftPath RightPath Amplitude LeftOperator RightOperator : Type*}
    [MeasurableSpace LeftPath] [MeasurableSpace RightPath]
    {ScalarProduct : Amplitude → Amplitude → Amplitude}
    {unitAmplitude : Amplitude}
    {admitted : Cobordism → Prop}
    {sourceSystem : Cobordism → SourceSystem}
    {boundarySystem : Cobordism → BoundarySystem}
    {leftBoundaryHilbert : BoundarySystem → LeftHilbert}
    {rightBoundaryHilbert : BoundarySystem → RightHilbert}
    {leftOperatorAction : LeftOperator → LeftHilbert → LeftHilbert}
    {rightOperatorAction : RightOperator → RightHilbert → RightHilbert}
    {literalDisjointUnion : Cobordism → Cobordism → Cobordism}
    {sourceSystemsDisjoint boundarySystemsDisjoint noSharedDynamicalVariables
      noCrossComponentInteraction : Cobordism → Cobordism → Prop}
    {closedPairingFinite : Cobordism → Prop}
    {leftPathLaw : Measure LeftPath}
    {rightPathLaw : Measure RightPath}
    {amplitude : Cobordism → Amplitude}
    {emptyCobordism : Cobordism}
    {m10Original : UGSM10OriginalConstruction
      Cobordism SourceSystem BoundarySystem DynamicalVariable ReceiptM
      LeftPath RightPath LeftHilbert RightHilbert TensorHilbert
      BoundaryTensor Amplitude LeftOperator RightOperator
      ScalarProduct unitAmplitude admitted sourceSystem boundarySystem
      leftBoundaryHilbert rightBoundaryHilbert leftOperatorAction
      rightOperatorAction literalDisjointUnion sourceSystemsDisjoint
      boundarySystemsDisjoint noSharedDynamicalVariables
      noCrossComponentInteraction closedPairingFinite leftPathLaw
      rightPathLaw amplitude emptyCobordism}
    {ParentState : Type*} [MeasurableSpace ParentState]
    {tensorInnerProduct : TensorHilbert → TensorHilbert → ℂ}
    {bridge : UGSM9M10FiniteGramBoundaryBridge
      SourceToken source
      CutL PreparationL CutAlgebraL CoreL LeftHilbert ReceiptL
      domainL JSCutL coreToAlgebraL algebraMultiplyL algebraDaggerL
      tauLL zetaLL PsiCutL cutInnerProductL leftM9 leftRGP
      CutR PreparationR CutAlgebraR CoreR RightHilbert ReceiptR
      domainR JSCutR coreToAlgebraR algebraMultiplyR algebraDaggerR
      tauLR zetaLR PsiCutR cutInnerProductR rightM9 rightRGP
      BoundarySystem LeftHilbert RightHilbert
      TensorHilbert BoundaryTensor M10Receipt m10Original.hilbertGNSProduct
      leftBoundaryHilbert rightBoundaryHilbert tensorInnerProduct}
    {M8LineSectionL M8LineSectionR : Type*}
    {leftM8M9 : UGSM9M8LineSectionIntertwining SourceToken source
      CutL PreparationL CoreL M8LineSectionL LeftHilbert ReceiptL
      JSCutL PsiCutL}
    {rightM8M9 : UGSM9M8LineSectionIntertwining SourceToken source
      CutR PreparationR CoreR M8LineSectionR RightHilbert ReceiptR
      JSCutR PsiCutR}
    {sameMotherProductPath :
      UGSM10SameMotherResidualPreservingProductPathLaw
        SourceToken ParentState LeftPath RightPath source leftPathLaw rightPathLaw}

/-- The original M10 boundary Hilbert readout is the M8 same-cut
line-section readout. This is derived by composing the M9/M10 boundary
bridge with the actual M8/M9 vector identity (24.15); it is not a second
readout-alignment receipt. -/
theorem leftBoundaryReadoutIsOriginalM8LineSection
    (boundary : BoundarySystem) :
    leftBoundaryHilbert boundary =
      leftM8M9.lineSectionToHilbert
        (leftM8M9.M8LineSection (bridge.leftBoundaryPreparation boundary)) := by
  calc
    leftBoundaryHilbert boundary =
        PsiCutL (JSCutL (bridge.leftBoundaryPreparation boundary)) :=
      bridge.leftBoundaryHilbertIsM9Preparation boundary
    _ = leftM8M9.lineSectionToHilbert
          (leftM8M9.M8LineSection (bridge.leftBoundaryPreparation boundary)) :=
      (leftM8M9.sameCutHilbertVector
        (bridge.leftBoundaryPreparation boundary)).symm

/-- The right factor has the same original M8/M9/M10 readout connection. -/
theorem rightBoundaryReadoutIsOriginalM8LineSection
    (boundary : BoundarySystem) :
    rightBoundaryHilbert boundary =
      rightM8M9.lineSectionToHilbert
        (rightM8M9.M8LineSection (bridge.rightBoundaryPreparation boundary)) := by
  calc
    rightBoundaryHilbert boundary =
        PsiCutR (JSCutR (bridge.rightBoundaryPreparation boundary)) :=
      bridge.rightBoundaryHilbertIsM9Preparation boundary
    _ = rightM8M9.lineSectionToHilbert
          (rightM8M9.M8LineSection (bridge.rightBoundaryPreparation boundary)) :=
      (rightM8M9.sameCutHilbertVector
        (bridge.rightBoundaryPreparation boundary)).symm

/-- Build the original M9–M10 tensor receiving from the one original M10
construction and its M9 finite-Gram boundary bridge. The M10 product-GNS
object is definitionally the same object in both inputs. The cut maps are
the M9 source-native JSCut maps applied to the bridge's original boundary
preparations. -/
def originalTensorProductReceivingOfBoundaryBridge :
    UGSM9M10OriginalTensorProductReceiving
      SourceToken source
      CutL PreparationL CutAlgebraL CoreL LeftHilbert ℂ ReceiptL
      domainL JSCutL coreToAlgebraL algebraMultiplyL algebraDaggerL
      tauLL zetaLL PsiCutL cutInnerProductL leftM9
      CutR PreparationR CutAlgebraR CoreR RightHilbert ReceiptR
      domainR JSCutR coreToAlgebraR algebraMultiplyR algebraDaggerR
      tauLR zetaLR PsiCutR cutInnerProductR rightM9
      Cobordism SourceSystem BoundarySystem DynamicalVariable ReceiptM
      LeftPath RightPath TensorHilbert BoundaryTensor Amplitude
      LeftOperator RightOperator
      ScalarProduct unitAmplitude admitted sourceSystem boundarySystem
      leftBoundaryHilbert rightBoundaryHilbert leftOperatorAction
      rightOperatorAction literalDisjointUnion sourceSystemsDisjoint
      boundarySystemsDisjoint noSharedDynamicalVariables
      noCrossComponentInteraction closedPairingFinite leftPathLaw
      rightPathLaw amplitude emptyCobordism m10Original ParentState
      (fun x y => x * y) tensorInnerProduct :=
  { sameMotherProductPath := sameMotherProductPath
    leftBoundaryCut := fun boundary =>
      JSCutL (bridge.leftBoundaryPreparation boundary)
    rightBoundaryCut := fun boundary =>
      JSCutR (bridge.rightBoundaryPreparation boundary)
    leftBoundaryHilbertIsM9Cut := bridge.leftBoundaryHilbertIsM9Preparation
    rightBoundaryHilbertIsM9Cut := bridge.rightBoundaryHilbertIsM9Preparation
    tensorInnerProductIsOriginal := bridge.tensorInnerProductIsOriginal
    leftComponentCut :=
      JSCutL (bridge.leftBoundaryPreparation
        (boundarySystem m10Original.independentPair.leftComponent))
    rightComponentCut :=
      JSCutR (bridge.rightBoundaryPreparation
        (boundarySystem m10Original.independentPair.rightComponent))
    leftComponentBoundaryCutIsIndexed := rfl
    rightComponentBoundaryCutIsIndexed := rfl }

/-- Named form of the single original M8/M9/M10 receiving. Its tensor
product object is constructed from the same M10 original construction and
the same M9/M10 boundary bridge; its two line-section readout identities
are derived from those bridge equations and M9's same-cut vector theorem. -/
structure UGSM9M10UnifiedOriginalReceiving
    (leftM8Cut : CutL) (rightM8Cut : CutR) where
  tensorProductReceiving :
    UGSM9M10OriginalTensorProductReceiving
      SourceToken source
      CutL PreparationL CutAlgebraL CoreL LeftHilbert ℂ ReceiptL
      domainL JSCutL coreToAlgebraL algebraMultiplyL algebraDaggerL
      tauLL zetaLL PsiCutL cutInnerProductL leftM9
      CutR PreparationR CutAlgebraR CoreR RightHilbert ReceiptR
      domainR JSCutR coreToAlgebraR algebraMultiplyR algebraDaggerR
      tauLR zetaLR PsiCutR cutInnerProductR rightM9
      Cobordism SourceSystem BoundarySystem DynamicalVariable ReceiptM
      LeftPath RightPath TensorHilbert BoundaryTensor Amplitude
      LeftOperator RightOperator
      ScalarProduct unitAmplitude admitted sourceSystem boundarySystem
      leftBoundaryHilbert rightBoundaryHilbert leftOperatorAction
      rightOperatorAction literalDisjointUnion sourceSystemsDisjoint
      boundarySystemsDisjoint noSharedDynamicalVariables
      noCrossComponentInteraction closedPairingFinite leftPathLaw
      rightPathLaw amplitude emptyCobordism m10Original ParentState
      (fun x y => x * y) tensorInnerProduct
  leftBoundaryReadoutIsOriginalM8LineSection :
    ∀ boundary : BoundarySystem,
      leftBoundaryHilbert boundary =
        leftM8M9.lineSectionToHilbert
          (leftM8M9.M8LineSection (bridge.leftBoundaryPreparation boundary))
  rightBoundaryReadoutIsOriginalM8LineSection :
    ∀ boundary : BoundarySystem,
      rightBoundaryHilbert boundary =
        rightM8M9.lineSectionToHilbert
          (rightM8M9.M8LineSection (bridge.rightBoundaryPreparation boundary))

/-- Construct the named unified M9/M10 receiver from one boundary bridge
and the same-cut M8/M9 intertwining already carried by the two original
M9 component representations. -/
def originalUnifiedReceiving (leftM8Cut : CutL) (rightM8Cut : CutR) :
    UGSM9M10UnifiedOriginalReceiving leftM8Cut rightM8Cut :=
  { tensorProductReceiving := originalTensorProductReceivingOfBoundaryBridge
    leftBoundaryReadoutIsOriginalM8LineSection :=
      leftBoundaryReadoutIsOriginalM8LineSection
    rightBoundaryReadoutIsOriginalM8LineSection :=
      rightBoundaryReadoutIsOriginalM8LineSection }



/-- Connect the M10 source constructor to the existing M8/M9/M10 unified
receiver.  The supplied M10 witness must use the two continuous-linear
operators obtained from the original same-source M8 bounded multipliers,
and its Hilbert factor must be the completion of the very M9 Hilbert
carriers used by the bridge.  The boundary bridge and same-mother path law
are indexed by this exact M10 object. -/
def originalUnifiedReceivingOfM8BoundedM10Construction
    {LeftAdmittedCutStarAlgebra LeftL2TauCompletion LeftMultiplierReceipt
      : Type*}
    {leftL2Norm : LeftL2TauCompletion → ℝ}
    {leftMultiply : LeftAdmittedCutStarAlgebra →
      LeftAdmittedCutStarAlgebra → LeftAdmittedCutStarAlgebra}
    {leftDagger : LeftAdmittedCutStarAlgebra → LeftAdmittedCutStarAlgebra}
    {leftUnit : LeftAdmittedCutStarAlgebra}
    {leftCoreEmbedding : LeftAdmittedCutStarAlgebra → LeftL2TauCompletion}
    {leftM8Multipliers :
      UGSM8OriginalBoundedMultiplierAction SourceToken source CutL leftCut
        LeftAdmittedCutStarAlgebra LeftL2TauCompletion leftL2Norm
        LeftMultiplierReceipt leftMultiply leftDagger leftUnit leftCoreEmbedding}
    {leftM8Readout :
      UGSM8SameCarrierHilbertReadout SourceToken source CutL leftCut
        LeftL2TauCompletion LeftHilbert LeftHilbertReadoutReceipt}
    (leftM8Transport :
      UGSM8BoundedMultiplierHilbertTransport SourceToken source CutL leftCut
        LeftAdmittedCutStarAlgebra LeftL2TauCompletion leftL2Norm
        LeftMultiplierReceipt leftMultiply leftDagger leftUnit leftCoreEmbedding
        LeftHilbert LeftHilbertReadoutReceipt leftM8Multipliers leftM8Readout)
    {RightAdmittedCutStarAlgebra RightL2TauCompletion RightMultiplierReceipt
      : Type*}
    {rightL2Norm : RightL2TauCompletion → ℝ}
    {rightMultiply : RightAdmittedCutStarAlgebra →
      RightAdmittedCutStarAlgebra → RightAdmittedCutStarAlgebra}
    {rightDagger : RightAdmittedCutStarAlgebra → RightAdmittedCutStarAlgebra}
    {rightUnit : RightAdmittedCutStarAlgebra}
    {rightCoreEmbedding : RightAdmittedCutStarAlgebra → RightL2TauCompletion}
    {rightM8Multipliers :
      UGSM8OriginalBoundedMultiplierAction SourceToken source CutR rightCut
        RightAdmittedCutStarAlgebra RightL2TauCompletion rightL2Norm
        RightMultiplierReceipt rightMultiply rightDagger rightUnit
        rightCoreEmbedding}
    {rightM8Readout :
      UGSM8SameCarrierHilbertReadout SourceToken source CutR rightCut
        RightL2TauCompletion RightHilbert RightHilbertReadoutReceipt}
    (rightM8Transport :
      UGSM8BoundedMultiplierHilbertTransport SourceToken source CutR rightCut
        RightAdmittedCutStarAlgebra RightL2TauCompletion rightL2Norm
        RightMultiplierReceipt rightMultiply rightDagger rightUnit
        rightCoreEmbedding RightHilbert RightHilbertReadoutReceipt
        rightM8Multipliers rightM8Readout)
    (m10Source :
      UGSM10OriginalConstruction
        Cobordism SourceSystem BoundarySystem DynamicalVariable ReceiptM
        LeftPath RightPath LeftHilbert RightHilbert
        (UGSM10CompletedHilbertTensor LeftHilbert RightHilbert)
        BoundaryTensor Amplitude LeftAdmittedCutStarAlgebra
        RightAdmittedCutStarAlgebra
        ScalarProduct unitAmplitude admitted sourceSystem boundarySystem
        leftBoundaryHilbert rightBoundaryHilbert
        (fun operator vector => leftM8Transport.leftActionOnHilbert operator vector)
        (fun operator vector => rightM8Transport.rightActionOnHilbert operator vector)
        literalDisjointUnion sourceSystemsDisjoint boundarySystemsDisjoint
        noSharedDynamicalVariables noCrossComponentInteraction closedPairingFinite
        leftPathLaw rightPathLaw amplitude emptyCobordism)
    (bridgeSource :
      UGSM9M10FiniteGramBoundaryBridge
        SourceToken source
        CutL PreparationL CutAlgebraL CoreL LeftHilbert ReceiptL
        domainL JSCutL coreToAlgebraL algebraMultiplyL algebraDaggerL
        tauLL zetaLL PsiCutL cutInnerProductL leftM9 leftRGP
        CutR PreparationR CutAlgebraR CoreR RightHilbert ReceiptR
        domainR JSCutR coreToAlgebraR algebraMultiplyR algebraDaggerR
        tauLR zetaLR PsiCutR cutInnerProductR rightM9 rightRGP
        BoundarySystem
        (UGSM10CompletedHilbertTensor LeftHilbert RightHilbert)
        BoundaryTensor M10Receipt m10Source.hilbertGNSProduct
        leftBoundaryHilbert rightBoundaryHilbert (fun x y => inner x y))
    (sameMotherProductPathSource :
      UGSM10SameMotherResidualPreservingProductPathLaw
        SourceToken ParentState LeftPath RightPath source leftPathLaw rightPathLaw)
    (leftM8Cut : CutL) (rightM8Cut : CutR) :
    UGSM9M10UnifiedOriginalReceiving
      (LeftOperator := LeftAdmittedCutStarAlgebra)
      (RightOperator := RightAdmittedCutStarAlgebra)
      (leftOperatorAction := fun operator vector =>
        leftM8Transport.leftActionOnHilbert operator vector)
      (rightOperatorAction := fun operator vector =>
        rightM8Transport.rightActionOnHilbert operator vector)
      (TensorHilbert := UGSM10CompletedHilbertTensor LeftHilbert RightHilbert)
      (m10Original := m10Source)
      (tensorInnerProduct := fun x y => inner x y)
      (bridge := bridgeSource)
      (sameMotherProductPath := sameMotherProductPathSource)
      leftM8Cut rightM8Cut :=
  originalUnifiedReceiving
    (LeftOperator := LeftAdmittedCutStarAlgebra)
    (RightOperator := RightAdmittedCutStarAlgebra)
    (leftOperatorAction := fun operator vector =>
      leftM8Transport.leftActionOnHilbert operator vector)
    (rightOperatorAction := fun operator vector =>
      rightM8Transport.rightActionOnHilbert operator vector)
    (TensorHilbert := UGSM10CompletedHilbertTensor LeftHilbert RightHilbert)
    (m10Original := m10Source)
    (tensorInnerProduct := fun x y => inner x y)
    (bridge := bridgeSource)
    (sameMotherProductPath := sameMotherProductPathSource)
    leftM8Cut rightM8Cut


/-- The full fourth interface of Theorem 26.1: left/right M8 Chapter-10
receivers are source-indexed on the corresponding original M9 cuts, and
the M9/M10 tensor receiver is the unified object constructed above. Both
M8 amplitude conclusions are obtained from the original Theorem 8.1
contracts on their H1--H5 premises. -/
structure UGSM8M9M10OriginalTheoremReceiving
    (LeftCommonReducedBase LeftCommonReducedTangent LeftFisherForm
      LeftM6ReducedSymplecticForm LeftCompatiblePolarization LeftPrequantumLine
      LeftPrequantumConnection LeftAdmittedArrow LeftConnectionPreservingLift
      LeftM8Receipt : Type*)
    (LeftAdmittedCutStarAlgebra LeftL2TauCompletion : Type*)
    (leftL2Norm : LeftL2TauCompletion → ℝ) (LeftMultiplierReceipt : Type*)
    (leftMultiply :
      LeftAdmittedCutStarAlgebra → LeftAdmittedCutStarAlgebra → LeftAdmittedCutStarAlgebra)
    (leftDagger : LeftAdmittedCutStarAlgebra → LeftAdmittedCutStarAlgebra)
    (leftUnit : LeftAdmittedCutStarAlgebra)
    (leftCoreEmbedding : LeftAdmittedCutStarAlgebra → LeftL2TauCompletion)
    (LeftHilbertReadoutReceipt : Type*)
    [NormedAddCommGroup LeftHilbert] [InnerProductSpace ℂ LeftHilbert]
    [CompleteSpace LeftHilbert]
    (leftCut : CutL)
    (RightCommonReducedBase RightCommonReducedTangent RightFisherForm
      RightM6ReducedSymplecticForm RightCompatiblePolarization RightPrequantumLine
      RightPrequantumConnection RightAdmittedArrow RightConnectionPreservingLift
      RightM8Receipt : Type*)
    (RightAdmittedCutStarAlgebra RightL2TauCompletion : Type*)
    (rightL2Norm : RightL2TauCompletion → ℝ) (RightMultiplierReceipt : Type*)
    (rightMultiply :
      RightAdmittedCutStarAlgebra → RightAdmittedCutStarAlgebra → RightAdmittedCutStarAlgebra)
    (rightDagger : RightAdmittedCutStarAlgebra → RightAdmittedCutStarAlgebra)
    (rightUnit : RightAdmittedCutStarAlgebra)
    (rightCoreEmbedding : RightAdmittedCutStarAlgebra → RightL2TauCompletion)
    (RightHilbertReadoutReceipt : Type*)
    [NormedAddCommGroup RightHilbert] [InnerProductSpace ℂ RightHilbert]
    [CompleteSpace RightHilbert]
    (rightCut : CutR)
    (CompleteState : Type uX)
    (LeftRotationR1Arrow RightRotationR1Arrow :
      CompleteState → CompleteState → Type uRR)
    (LeftPhaseLine LeftUnitaryMap LeftAmplitude LeftAmplitudeReceipt
      LeftPhaseScalar RightPhaseLine RightUnitaryMap RightAmplitude
      RightAmplitudeReceipt RightPhaseScalar : Type*)
    (LeftPentagonCoherence :
      (x y z w v : CompleteState) →
      LeftAdmittedArrow x y → LeftAdmittedArrow y z →
      LeftAdmittedArrow z w → LeftAdmittedArrow w v → Type uPentagon)
    (RightPentagonCoherence :
      (x y z w v : CompleteState) →
      RightAdmittedArrow x y → RightAdmittedArrow y z →
      RightAdmittedArrow z w → RightAdmittedArrow w v → Type uPentagon)
    (leftHistoryCorrespondence :
      UGSCompleteHistoryCorrespondenceSystem CompleteState LeftAdmittedArrow
        LeftPentagonCoherence)
    (rightHistoryCorrespondence :
      UGSCompleteHistoryCorrespondenceSystem CompleteState RightAdmittedArrow
        RightPentagonCoherence)
    (leftRotationR1Phase :
      UGSRotationR1PhaseInterface CompleteState LeftRotationR1Arrow
        LeftPhaseLine LeftPhaseScalar)
    (rightRotationR1Phase :
      UGSRotationR1PhaseInterface CompleteState RightRotationR1Arrow
        RightPhaseLine RightPhaseScalar)
    (LeftAdmittedDiffeomorphism LeftAdmittedCutChange LeftAdmittedGluing
      LeftAdmittedBoundaryChartFrame LeftIdentityResolution LeftMultiCutError
      RightAdmittedDiffeomorphism RightAdmittedCutChange RightAdmittedGluing
      RightAdmittedBoundaryChartFrame RightIdentityResolution RightMultiCutError
      : Type*) where
  leftM8Chapter10 :
    UGSM8SameSourceCutChapter10Receiving SourceToken source CutL
      leftCut
      LeftCommonReducedBase LeftCommonReducedTangent LeftFisherForm
      LeftM6ReducedSymplecticForm LeftCompatiblePolarization LeftPrequantumLine
      LeftPrequantumConnection LeftAdmittedArrow LeftConnectionPreservingLift
      LeftM8Receipt LeftAdmittedCutStarAlgebra LeftL2TauCompletion leftL2Norm
      LeftMultiplierReceipt leftMultiply leftDagger leftUnit leftCoreEmbedding
      LeftHilbert LeftHilbertReadoutReceipt CompleteState LeftRotationR1Arrow
      LeftPhaseLine LeftUnitaryMap LeftAmplitude LeftAmplitudeReceipt
      LeftPhaseScalar LeftPentagonCoherence leftHistoryCorrespondence
      leftRotationR1Phase LeftAdmittedDiffeomorphism LeftAdmittedCutChange LeftAdmittedGluing
      LeftAdmittedBoundaryChartFrame LeftIdentityResolution LeftMultiCutError
  rightM8Chapter10 :
    UGSM8SameSourceCutChapter10Receiving SourceToken source CutR
      rightCut
      RightCommonReducedBase RightCommonReducedTangent RightFisherForm
      RightM6ReducedSymplecticForm RightCompatiblePolarization RightPrequantumLine
      RightPrequantumConnection RightAdmittedArrow RightConnectionPreservingLift
      RightM8Receipt RightAdmittedCutStarAlgebra RightL2TauCompletion rightL2Norm
      RightMultiplierReceipt rightMultiply rightDagger rightUnit rightCoreEmbedding
      RightHilbert RightHilbertReadoutReceipt CompleteState RightRotationR1Arrow
      RightPhaseLine RightUnitaryMap RightAmplitude RightAmplitudeReceipt
      RightPhaseScalar RightPentagonCoherence rightHistoryCorrespondence
      rightRotationR1Phase RightAdmittedDiffeomorphism RightAdmittedCutChange RightAdmittedGluing
      RightAdmittedBoundaryChartFrame RightIdentityResolution RightMultiCutError
  /-- The original M8 left multiplier is transported to the exact M9 left
  Hilbert carrier used by this same M9/M10 receiver. -/
  leftM8MultiplierHilbertTransport :
    UGSM8BoundedMultiplierHilbertTransport SourceToken source CutL leftCut
      LeftAdmittedCutStarAlgebra LeftL2TauCompletion leftL2Norm
      LeftMultiplierReceipt leftMultiply leftDagger leftUnit leftCoreEmbedding
      LeftHilbert LeftHilbertReadoutReceipt
      leftM8Chapter10.originalBoundedMultiplierAction
      leftM8Chapter10.sameCarrierPhysicalHilbertReadout
  /-- The original M8 right multiplier is transported to the exact M9 right
  Hilbert carrier used by this same M9/M10 receiver. -/
  rightM8MultiplierHilbertTransport :
    UGSM8BoundedMultiplierHilbertTransport SourceToken source CutR rightCut
      RightAdmittedCutStarAlgebra RightL2TauCompletion rightL2Norm
      RightMultiplierReceipt rightMultiply rightDagger rightUnit rightCoreEmbedding
      RightHilbert RightHilbertReadoutReceipt
      rightM8Chapter10.originalBoundedMultiplierAction
      rightM8Chapter10.sameCarrierPhysicalHilbertReadout
  /-- The M8 line-section carrier is mapped into the same original L2
  completion on which the bounded M8 multipliers act. -/
  leftM8LineSectionToOriginalL2 : M8LineSectionL → LeftL2TauCompletion
  rightM8LineSectionToOriginalL2 : M8LineSectionR → RightL2TauCompletion
  /-- The M8/M9 line-section Hilbert vector is the faithful same-carrier
  readout of that exact L2 line-section vector. -/
  leftM8LineSectionUsesSameCarrierReadout :
    ∀ section,
      leftM8M9.lineSectionToHilbert section =
        leftM8MultiplierHilbertTransport.readoutIsometry
          (leftM8LineSectionToOriginalL2 section)
  rightM8LineSectionUsesSameCarrierReadout :
    ∀ section,
      rightM8M9.lineSectionToHilbert section =
        rightM8MultiplierHilbertTransport.readoutIsometry
          (rightM8LineSectionToOriginalL2 section)
  /-- Operator labels in the M10 witness are exactly the original M8
  admitted multiplier algebras, up to the displayed type equivalences. -/
  leftOperatorEquiv : LeftAdmittedCutStarAlgebra ≃ LeftOperator
  rightOperatorEquiv : RightAdmittedCutStarAlgebra ≃ RightOperator
  /-- The M10 operator actions used by the unified tensor receiving are the
  transported M8 bounded multiplier actions, not separately chosen maps. -/
  leftM10ActionIsOriginalM8Multiplier :
    ∀ operator vector,
      leftOperatorAction (leftOperatorEquiv operator) vector =
        leftM8MultiplierHilbertTransport.leftActionOnHilbert operator vector
  rightM10ActionIsOriginalM8Multiplier :
    ∀ operator vector,
      rightOperatorAction (rightOperatorEquiv operator) vector =
        rightM8MultiplierHilbertTransport.rightActionOnHilbert operator vector
  /-- The product Hilbert in the same M10 witness is the canonical
  completion of these two M9 Hilbert carriers. -/
  m10TensorHilbertIsCanonicalM9Completion :
    TensorHilbert = UGSM10CompletedHilbertTensor LeftHilbert RightHilbert
  unifiedM9M10Receiving :
    UGSM9M10UnifiedOriginalReceiving leftCut rightCut
  /-- Derived same-carrier equation: the M10 left boundary readout is the
  actual M8 line-section vector, then the same-carrier L2-to-Hilbert readout
  used by the bounded multiplier action. -/
  leftBoundaryReadoutIsOriginalM8L2 :
    ∀ boundary : BoundarySystem,
      leftBoundaryHilbert boundary =
        leftM8MultiplierHilbertTransport.readoutIsometry
          (leftM8LineSectionToOriginalL2
            (leftM8M9.M8LineSection
              (bridge.leftBoundaryPreparation boundary))) := by
    intro boundary
    calc
      leftBoundaryHilbert boundary =
          leftM8M9.lineSectionToHilbert
            (leftM8M9.M8LineSection
              (bridge.leftBoundaryPreparation boundary)) :=
        unifiedM9M10Receiving.leftBoundaryReadoutIsOriginalM8LineSection
          boundary
      _ = leftM8MultiplierHilbertTransport.readoutIsometry
            (leftM8LineSectionToOriginalL2
              (leftM8M9.M8LineSection
                (bridge.leftBoundaryPreparation boundary))) :=
        leftM8LineSectionUsesSameCarrierReadout _
  /-- The corresponding right-factor same-carrier receiving equation. -/
  rightBoundaryReadoutIsOriginalM8L2 :
    ∀ boundary : BoundarySystem,
      rightBoundaryHilbert boundary =
        rightM8MultiplierHilbertTransport.readoutIsometry
          (rightM8LineSectionToOriginalL2
            (rightM8M9.M8LineSection
              (bridge.rightBoundaryPreparation boundary))) := by
    intro boundary
    calc
      rightBoundaryHilbert boundary =
          rightM8M9.lineSectionToHilbert
            (rightM8M9.M8LineSection
              (bridge.rightBoundaryPreparation boundary)) :=
        unifiedM9M10Receiving.rightBoundaryReadoutIsOriginalM8LineSection
          boundary
      _ = rightM8MultiplierHilbertTransport.readoutIsometry
            (rightM8LineSectionToOriginalL2
              (rightM8M9.M8LineSection
                (bridge.rightBoundaryPreparation boundary))) :=
        rightM8LineSectionUsesSameCarrierReadout _
  leftOriginalAmplitudeNaturality :
    UGSM8OriginalAmplitudeNaturalityConclusion
      leftM8Chapter10.originalAmplitudeNaturality
  rightOriginalAmplitudeNaturality :
    UGSM8OriginalAmplitudeNaturalityConclusion
      rightM8Chapter10.originalAmplitudeNaturality


end OriginalUnifiedReceiving

end UGSLean.M9M10Unified
