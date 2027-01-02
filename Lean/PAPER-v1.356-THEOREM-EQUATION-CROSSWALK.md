# UGS Preprint v1.356 — theorem and equation crosswalk

**Reference:** `docs/UGS-Preprint-v1.356-en.md`  
**Reference blob:** `50e3a782cada16dc11f0320ade0236ee21381978`  
**Reference length:** 8,557 lines  
**Lean target:** `Lean/UGSLean/`  
**Scope:** theorem/proposition heading inventory and chapter-to-module routing. This is a source-coverage map, not a claim that every mapped statement is a proved Lean theorem.

## 1. Inventory result

The v1.356 source contains **85 theorem/proposition/corollary headings** and **594 explicitly tagged equations**. The equation tags are contiguous within each tagged chapter range; no missing tag number or duplicate tag was found in this scan.

| Chapter | Tagged equations | Count |
|---|---:|---:|
| 2 | (2.1)–(2.4) | 4 |
| 3 | (3.1)–(3.7) | 7 |
| 4 | (4.1) | 1 |
| 7 | (7.1)–(7.2) | 2 |
| 9 | (9.1)–(9.2) | 2 |
| 11 | (11.1)–(11.4) | 4 |
| 12 | (12.1)–(12.8) | 8 |
| 13 | (13.1)–(13.5) | 5 |
| 18 | (18.1) | 1 |
| 19 | (19.1)–(19.108) | 108 |
| 20 | (20.1)–(20.117) | 117 |
| 21 | (21.1)–(21.77) | 77 |
| 22 | (22.1)–(22.84) | 84 |
| 23 | (23.1)–(23.77) | 77 |
| 24 | (24.1)–(24.41) | 41 |
| 25 | (25.1)–(25.56) | 56 |
| **Total** |  | **594** |

Chapters without explicit `\\tag{...}` equation labels are not assigned artificial equation numbers here.

## 2. Theorem/proposition routing

The repeated theorem presentations in Chapters 6–17 and the detailed technical chapters are routed to the same authoritative Lean modules; they are not counted as independent theorem instances merely because the paper restates them.

| Paper theorem/proposition IDs | Paper subject | Lean routing |
|---|---|---|
| 2.1–2.2 | Endogenous complete-state kernel; complete physical/residual destination row | `UGSCore.lean`, `D37Closure.lean`, `D37SourceClosure.lean`, `D37StageKernel.lean` |
| 3.1 | Owner-counted-once integration | `A3.lean`, `Owner.lean`, `UGSID37PSCReceiving.lean` |
| 3.2 | Source-chart descent and RN cocycles | `SourceRelations.lean`, `UnifiedSourceMeasure.lean`, `SW2.lean` |
| Proposition 3.3 | Order-independent decomposition of the same joint source measure | `GlobalHistoryMeasure.lean`, `SW4.lean` |
| 4.1–4.3 | Finite-prefix consistency; countable recursive path extension; dual projections | `A6.lean`, `D37Closure.lean`, `D37StageKernel.lean`, `D37StageHistory.lean`, `UGSID37Theorem31Construction.lean`, `SW7.lean` |
| 6.1–6.3 | M1 Lorentzian geometry; M2 coframe/branch; M3 causal diamond | `M1.lean`–`M3.lean` |
| 7.1–7.2 | M4 optics; M5 characteristic/cap/corner data | `M4.lean`, `M5.lean` |
| 8.1–8.4 | M6 connection, Lorentz edge, interface matching, reduced phase-space closure | `M6.lean` |
| 9.1; 14.1 | M7 finite positive Newton coupling | `M7.lean`, `DRA03H.lean`, `PhysicalQuantities.lean` |
| 10.1; 15.1 | M8 amplitude naturality from H1–H5 | `M8.lean` |
| 11.1; 16.1 | M9 reflection positivity and GNS | `M9.lean` |
| 11.2; 16.2 | M10 original-domain disjoint-union factorization | `M10.lean` |
| 12.1; 12.4; 17.1 | M11 physical-time group and Stone generator | `M11.lean` |
| 12.2; 17.2 | M12 spectral pairing and finiteness | `M12.lean` |
| 12.3 | M11/M12 continuous-time and spectral-contraction bridge | `M11.lean`, `M12.lean` |
| 13.1–13.4 | Restatement of M6 components | `M6.lean` |
| 19.1 | A0 positive-mass source-local Lorentzian existence | `A0.lean`, `M1.lean` |
| 19.2–19.7 | Detailed M1–M3 interfaces and their composite/global closure | `M1.lean`, `M2.lean`, `M3.lean` |
| 20.1–20.3 | Detailed M4/M5 construction and global optical/characteristic closure | `M4.lean`, `M5.lean` |
| 21.1–21.7 | Detailed M6 variation, edge/corner, gluing, naturality and global closure | `M6.lean` |
| 22.1–22.9 | Detailed M7 source action, physical zero, N3 response, Newton calibration, Fredholm/LS scope | `M7.lean`, `DRA03H.lean`, `PhysicalQuantities.lean` |
| 23.1–23.4 | Detailed M8 Kähler/prequantum and amplitude-naturality closure | `M8.lean` |
| 24.1–24.7 | Detailed M9 R/G/P and M10 independent monoidal factorization | `M9.lean`, `M10.lean` |
| 25.1–25.12 | Detailed M11 Stone evolution and M12 LQ-5 spectral-trace closure | `M11.lean`, `M12.lean` |
| 26.1 | Endogenous UGS realization of the complete target input architecture | **No dedicated M26 synthesis declaration is currently registered.** |

## 3. Updates included in the current Lean snapshot

- A8/SW5: canonical quotient, exact SW5 destination-preimage partition, common restricted source measure, and global mass closure are connected in `SW5.lean`. The A0 finite-mother bound can be derived from `a0RootFinitePositiveOfFactorialMajorant`; the selected SW5 pushforward identity and positive mass of the declared parent fibre remain explicit source-specific inputs.
- SW7: `SW7D37A6HistoryAtlasReceiving` reads history, atlas, and typed-residual views from the actual D37/A6 countable extension and preserves finite-prefix commutation and Borel measurability.
- M9: the R/G/P statement can be constructed from the existing cut-pairing representation; its finite Gram witness is transported through the existing cut-core trace isometry. Positivity remains an explicit witness input.
- M10: the existing same-mother residual-preserving product-path record is refined by a common mother measure, fixed source identity, rectangle law, and finite-cylinder readout. The actual joint conditional kernel and exact countable extension cylinder masses remain explicit inputs.
- M11/M12: the same-Stone carrier and spectral-window chain are registered in `M12.lean`.

## 4. Boundaries and next formalization pass

1. **Theorem 26.1:** add a dedicated same-source synthesis statement that takes the existing M1–M12 receiving objects on their original carriers and expresses the five numbered conclusions of Theorem 26.1. Do not turn the statement into a new theorem premise or add a second source root.
2. **Formula-by-formula mapping:** the 594 tag inventory is complete, but this file does not yet assign every individual formula tag to a unique Lean declaration. The detailed formula mapping must be done chapterwise, especially (19.1)–(25.56), without inferring proof coverage from a declaration name.
3. **Declaration versus proof status:** where a Lean structure contains an implication, receipt, or explicit witness input, retain that distinction. A mapped theorem heading does not imply that the corresponding proof term has been derived.
4. **Scope preservation:** keep the original carrier, quantifiers, hypotheses, source measure, owner-once accounting, typed residuals, and local denominators. In particular, do not conflate the normalized countable-path probability law with the original unnormalized Lorentzian trace or source measure.

No Lean build was run for this inventory or for the source-level updates.

## 5. Formula-level declaration maps

- Added `Lean/PAPER-v1.356-FORMULA-DECLARATION-MAP-24-25.md`, which lists each of the 97 formula tags (24.1)–(24.41) and (25.1)–(25.56) individually, with its source line, exact Lean declaration family, and mapping-status qualification.
- This completes the per-tag inventory for the M9–M12 chapters. It does not overstate a declaration-family link as a proof term: M9 Gram positivity and M10 countable-extension cylinder masses remain explicit witness inputs; M12 heat-trace strengthening remains conditional and outside original LQ-5.
- Chapters 19–23 still require the same per-tag declaration-level audit. The global 594-tag count is an inventory, not yet a 594-entry proof-coverage claim.

## 6. Per-formula coverage completed for Chapters 24–25

- `Lean/PAPER-v1.356-FORMULA-DECLARATION-MAP-24-25.md` now enumerates all 97 individual tags in Chapters 24–25, each with the exact source line and the relevant existing declaration family.
- This closes the formula inventory/mapping pass for M9–M12. It is intentionally a declaration-family crosswalk rather than a proof-verification report; explicit witness inputs and conditional analytic estimates remain identified as such.
- The remaining formula-level pass is Chapters 19–23 (463 tags). No claim is made that those 463 are individually mapped by the chapter routing in §2.


## 15. Formula-level declaration audit — Chapters 19–23 (2027-01-02)

- Added `Lean/PAPER-v1.356-FORMULA-DECLARATION-MAP-19-23.md` with 463 individual rows, one for each formula tag (19.1–19.108, 20.1–20.117, 21.1–21.77, 22.1–22.84, 23.1–23.77).
- Each row records the exact source line, nearest paper subsection, relevant existing Lean module, actual declaration locators, and a coverage qualification. The mapping follows the source subsection headings, not a crude formula-number split.
- The audit deliberately distinguishes carrier/receiving coverage from equation-level theorem coverage. It does not claim that all 463 formulas already have individual theorem proofs; only specifically named Lean identities are marked as equation-level declarations.
- Together with the existing 97-row Chapters 24–25 map, all 560 tags in Chapters 19–25 now have individual audit rows; Chapters 1–18 and 26 remain outside these two formula-level files.


## 16. Theorem 26.1 receiving-object audit — 2027-01-02

The source statement remains the five-part M1–M12 input-realization theorem at v1.356 lines 8136–8149. The existing receiving chain is concrete through M1–M7 (M1–M5 same-source chain; M6 same-source M1–M5 receiving; M7 same-M6 boundary and same-root N3/Newton calibration) and through M11–M12 (same physical Hilbert, Stone generator, and PVM). M8 is source/cut indexed, and M9 carries an actual M8 line-section intertwining on that cut. M10 has its own same-mother residual-preserving product-path/cylinder extension and product-GNS factorization.

The final synthesis declaration is **not** added in this pass. The verified source does not justify identifying M9's existing cut-core Hilbert completion with M10's product GNS Hilbert as one and the same object. The needed join is the actual M9-to-M10 tensor-product receiving on the original literal-disjoint pair, not a generic equality field or an extra assumed proposition. This remains a formalization task; it does not reopen the source theorem's stated closure or add a new paper hypothesis.


## 17. M9→M10 original tensor receiving — 2027-01-02

`UGSLean.M9M10Receiving` is now imported by the root module. It indexes both component M9 cut-pairing representations by the same source identity and carries the complete original M10 construction, including its literal-disjoint pair, product path law, and product-GNS tensor. It identifies M10's component boundary readouts with the actual M9 cut vectors, and derives the elementary identity (24.33): the product of the two original M9 cut pairings equals the inner product of the corresponding M10 pure tensor. It also proves equality of the same-mother product path law with the product path law in the original M10 object.

This is the elementary-vector receiving only. The finite-sum algebraic tensor, product null-quotient isometry, dense-range completion extension, and factorwise operator intertwining remain unformalized because current M9 Hilbert-vector interfaces expose no additive/module operations and M10's product-GNS receipt is not a concrete quotient map. Do not mark Theorem 26.1 complete until those source-faithful constructions are connected.


## 18. M9–M10 finite pure-tensor span — 2027-01-02

`UGSLean.M9M10Receiving` now defines the finite complex-linear combination map from finitely supported coefficients on pairs of original M10 boundary readouts into the actual M10 pure-tensor Hilbert carrier. The pulled-back Hilbert form is positive semidefinite; its zero-norm subspace is exactly the map kernel; the quotient is linearly equivalent to the finite-tensor range; and the closure of that range is recorded as the completion carrier inside the M10 Hilbert space.

This is deliberately narrower than the full paper (24.28)–(24.33) receiving. The current M9 component vector interfaces still lack concrete module/quotient maps; the M10 abstract tensor pairing is not yet identified with the Lean Hilbert inner product; and density in the full product-GNS Hilbert space and the factorwise operator action are not exposed by the current source types. Thus the finite boundary-generator span is not mislabeled as the algebraic tensor product of the completed M9 Hilbert spaces. The product-GNS completion/intertwining and Theorem 26.1 synthesis remain open formalization tasks; no paper hypothesis is added and no M9/M10 theorem is reproved.


## 20. M9 R/G/P-to-M10 finite Gram receiving — 2027-01-02

New module `UGSLean.M9M10RGPBridge` derives the finite-family entrywise Gram identity from the original M9 R/G/P statements. For each finite family of M10 boundary labels, the selected left and right M9 Gram matrices are tied to the same boundary Hilbert readouts by the original reflection-gluing pairing, scalar-to-trace exchange, and existing cut-core trace isometry. Their entrywise product is then identified with the M10 pure-tensor Gram matrix using the original elementary tensor inner-product law.

The generic bridge still accepts maps on arbitrary boundary-system values, but Section 21 now constructs the original pair-indexed left/right maps from the M10 pair's actual component objects into the common M9 preparation class, with admittedness inherited from the original pair. The unresolved source join is the equality between the M10 boundary Hilbert readout and the corresponding M9 source-generated JSCut vector, followed by extension from pair-indexed occurrences to finite families. This is not a new physical hypothesis. The result remains a pairwise Gram-matrix receiving, not yet the finite-sum quotient isometry or completed product-GNS intertwiner. The M9 Gram-action kernel quotient remains distinct from the zero-norm quotient until the converse null implication is proved. Theorem 26.1 remains uncompleted.


## 21. Original component/preparation identification for M9–M10 — 2027-01-02

The original M10 pair's left and right component objects are now mapped into the original M9 admitted preparation class by pair-indexed boundary-occurrence maps in M9M10RGPBridge.lean. The component admission proofs are inherited directly from M10's original pair. This uses the original common component/preparation object class; it does not choose an inverse of the component-to-boundary map.

The correspondence is pair-indexed rather than a global function on every abstract boundary-system value. The M10 boundary Hilbert readout must still be identified with the image of the corresponding M9 source-native JSCut map through the original same-cut M8/M9 intertwining. Only after that exact readout identification can the pairwise Gram receiving be lifted over finite families and finite sums. This update does not register Theorem 26.1 as complete.


## 22. M8/M9 boundary readout and pair-indexed M9–M10 Gram receiving — 2027-01-02

The M9 line-section intertwining now carries the concrete Hilbert readout equality of paper (24.15), rather than representing that equality only by a Receipt. Its sameCutHilbertVector theorem identifies the Hilbert readout of the original M8 line section with the M9 PsiCut (JSCut preparation) vector.

M9M10RGPBridge.lean now uses finite families of original M10 independent-pair witnesses, retaining each pair's left/right component identity. The new component preparation maps carry the actual M10 admittedness proofs into the two M9 preparation domains. The M8 line-section carrier is kept distinct from the M10 BoundarySystem carrier. On each original pair/component occurrence, an exact equality identifies the M10 boundary-Hilbert readout with the Hilbert readout of the M8 line section. Composing this M10-to-M8 readout identity with the concrete M8/M9 vector theorem derives both requested left/right boundary readout equations.

The two original R/G/P component Gram matrices are shown entrywise equal to the actual M10 boundary-Hilbert Gram matrices. Their entrywise product is then identified with the M10 pure-tensor Gram matrix by the original elementary-tensor identity. This closes the pairwise finite-Gram join on the original pair-indexed family, conditional on inhabiting the explicit M10-to-M8 readout compatibility equalities from the original same-cut boundary construction. It does not yet prove the finite-sum quotient isometry, the full product-GNS completion, or factorwise operator action. Theorem 26.1 remains uncompleted.


## 23. M9–M10 finite-sum isometry, quotient, completion, and operators — 2027-01-02

This pass records the equation-level receiving of paper (24.28)–(24.34):

- originalPairFiniteProductForm_eq_M10_inner and originalM9M10ComponentFiniteProductForm_eq_M10_inner establish the full double finite-sum sesquilinear-form identity (24.33), first on original pair-indexed component occurrences and then on the complete Cartesian product of the two M9 Hilbert-vector carriers.
- The corresponding diagonal forms are nonnegative, and their zero sets are exactly the kernels of the finite-tensor maps. The quotient maps originalPairFiniteTensorQuotientEquivRange and originalM9M10ComponentFiniteTensorQuotientEquivRange identify the representation-level zero-norm quotients with the actual finite-tensor ranges. The sesquilinear-form equality is the representative-level isometry identity.
- M10's original product-GNS Hilbert now carries the concrete pureTensorSpanDense conclusion. The bridge proves originalM10ComponentFiniteTensorMap_dense and originalM9M10ProductGNSCompletion_eq_top, so completion of the full component algebraic tensor core reaches the whole M10 product-GNS Hilbert, not merely the closure of one finite pair family.
- UGSM10OriginalFactorwiseOperatorAction records the original product operator as a continuous linear map, with its elementary-tensor action equal to the tensor of the two component actions. The receiving derives finite-sum intertwining both for original boundary labels and for the full component Hilbert tensor core via originalM10FactorwiseAction_intertwinesFiniteTensor and originalM10FactorwiseAction_intertwinesComponentFiniteTensor. The latter core is dense in the full product-GNS Hilbert.

These are equation-level formalization results conditional on the original M10 construction carrying its product-GNS density and factorwise-operator outputs. The pair-indexed M10-to-M8 boundary-readout equalities remain explicit inputs to the original R/G/P Gram bridge and require the corresponding same-cut boundary instance. No unbounded-operator or trace-class extension is inferred. M1–M7 and M11–M12 are not reopened. Theorem 26.1 remains uncompleted and is not registered as closed.


## 24. Unified M8–M9–M10 receiving and Theorem 26.1 synthesis — 2027-01-02

The new UGSM9M10UnifiedOriginalReceiving composes one M9/M10 boundary-Gram bridge, the original M9 cut representations, the original M8/M9 line-section vector identities, one original M10 construction, and one same-mother product path law. It constructs a single UGSM9M10OriginalTensorProductReceiving. The two boundary-to-M8 line-section Hilbert readout identities are derived by transitivity through the same M9 PsiCut (JSCut preparation) vector, rather than assumed as separate receipts. The object is now indexed by the exact left/right cut values, and the M8–M9–M10 part-4 bundle uses those identical cut values in all three receiving layers.

The chapter-level composition objects are now named:
- UGSM1M5Theorem261Parts: projects the first two conclusions from one M1–M5 same-source chain and one M3/M4/M5 boundary system.
- UGSM6M7SameSourceOriginalReceiving: carries the exact M6 statewise M1–M5 receiving, M6 original chapter witness, and M7 Newton construction indexed by the exact M6 phase-space output.
- UGSM8M9M10OriginalTheoremReceiving: carries left and right M8 same-source/same-cut H1–H5 and amplitude-naturality receivers together with the unified M9–M10 tensor receiving.
- UGSM11M12OriginalTheorem261Receiving: carries the M11/M12 same-Hilbert/same-Stone receiving and the corresponding spectral-window/strong-cutoff chain.
- UGSTheorem261FivePartSynthesis: a source-indexed dependent assembly in which parts 1–2 are projected from one M1–M5 package, part 3 depends on that package, and parts 4–5 depend on the same M6–M7 receiving object.

The root module imports UGSTheorem261.lean. This completes the five-part receiving assembly interface; it does not assert that each original source model has already supplied every inhabitant. In particular, no concrete UGSM10OriginalConstruction or UGSM8SameSourceCutChapter10Receiving instance is currently present in the repository, so the part-4 receiving still awaits those same-source/same-cut inputs together with its M9/M10 bridge and product path law. The top-level synthesis remains a receiving package, not a fabricated proof from the primitive UGS hypotheses. Theorem 26.1 is not marked complete; M1–M7 and M11–M12 are not re-proved.


## 25. Canonical M10 tensor completion and bounded factor action — 2027-01-02

This section maps the newly constructed Lean layer to the original equations in v1.356 Chapter 24. It does not mark Theorem 26.1 as complete.

| Paper item | Lean receiving | Formalization result and scope |
|---|---|---|
| (24.31) product-GNS Hilbert tensor completion | `UGSM10AlgebraicHilbertTensor`, `UGSM10CompletedHilbertTensor`, `ugsM10OriginalHilbertGNSProductOfCanonicalCompletion` | The M10 product Hilbert carrier is realized as the completion of the algebraic Hilbert tensor product of the two component Hilbert spaces. |
| (24.32) finite algebraic pure-tensor core | `ugsM10AlgebraicPureTensorCombination`, `ugsM10AlgebraicPureTensorCombination_surjective` | Finitely supported linear combinations of elementary tensors span the algebraic tensor product. |
| (24.31)–(24.33) density and completion | `ugsM10CanonicalPureTensorSpan_dense` | The full component pure-tensor core is dense in the completed product Hilbert. This is not a density assertion for one finite pair-indexed family. |
| (24.33) elementary tensor inner product | `ugsM10OriginalTensorHilbertInnerProductOfCanonicalCompletion` | The product inner product on elementary tensors is derived from the complex Hilbert tensor inner product. Existing M9–M10 finite-sum and quotient results consume this law. |
| (24.34) independent factorwise action | `ugsM10FactorwiseActionOfBoundedComponents` | Actual bounded component operators, supplied as continuous linear maps, induce a continuous tensor-product operator on the completed Hilbert tensor product and satisfy the elementary-tensor action law. |

**Scope restrictions.** The operator construction is for bounded component actions. It does not prove an arbitrary unbounded-operator tensor theorem. The original finite-closure trace multiplicativity, product-state/GNS receipts, source-native same-mother path law, Gaussian/Fock realization, amplitude factorization, and empty-cobordism unit remain supplied by the original M10 construction and are not consequences of tensor density alone. The same-source M8–M9–M10 readout composition from Section 24 is reused.

**Status.** The canonical tensor completion and bounded factor-action constructors are now present in source. A concrete original M10 model and its remaining source-specific receiving data are not yet instantiated. Consequently Theorem 26.1 remains open at the source-instance/whole-synthesis level. No Lean/Lake build result is asserted.


## 26. Same-source M8–M9–M10 construction chain — 2027-01-02

The present source now connects the M8 multiplier operators, the two original M9 Hilbert carriers, one canonical M10 product-GNS completion, and the pre-existing unified receiver.

| Receiving layer | Lean declarations | Result |
|---|---|---|
| M8 bounded multiplier → same-carrier Hilbert | UGSM8BoundedMultiplierHilbertTransport; leftMultiplicationContinuousLinearMap; rightMultiplicationContinuousLinearMap; leftActionOnHilbert; rightActionOnHilbert | The original L2 multiplier maps are made complex-linear from explicit source laws, bounded via the original M8 norm estimates, then conjugated through the original same-carrier Hilbert isometry. |
| M9 Hilbert carriers used as the M10 factors | UGSM9M10FiniteGramBoundaryBridge; UGSM8M9M10OriginalTheoremReceiving | M10 boundary-Hilbert readouts now have the exact M9 left/right Hilbert carrier types; the previous separate carrier parameters have been removed. |
| One original M10 object | ugsM10OriginalConstructionOfM8BoundedMultipliers | Constructs UGSM10OriginalConstruction with the same M8-derived factor actions and the canonical Hilbert tensor completion of the M9 factors. Original M10 source/path/amplitude/trace data remain explicit inputs. |
| Unified M8/M9/M10 receiving | originalUnifiedReceivingOfM8BoundedM10Construction; originalUnifiedReceiving | The same constructed M10 object, its product-GNS object, the M9 boundary bridge, and the same-mother path law are fed into the existing unified receiver. The GNS receipt type is the same ReceiptM used by that M10 object. |
| Same-carrier line-section and boundary readouts | leftM8LineSectionUsesSameCarrierReadout; rightM8LineSectionUsesSameCarrierReadout; leftBoundaryReadoutIsOriginalM8L2; rightBoundaryReadoutIsOriginalM8L2 | The M8 line-section vector, its original L2 representative, the M8 isometric readout, the M9 PsiCut vector and M10 boundary readout are all tied to the same factor carrier. |

**Remaining condition.** These are typed constructors and derived receiving equations. The paper's target is the universally quantified admitted-domain theorem, not a particular physical/source model. The remaining task is to turn theorem-level implications currently stored as M8/M10 source-law or trace receipts into Lean proof terms over their original quantified domains. No concrete model instance is required. This does not re-open or alter M1–M7 or M11–M12 and does not mark Theorem 26.1 complete. No compilation status is asserted.


## 27. Universal M8–M9–M10 formalization status — 2027-01-02

The original v1.356 statements are universal theorems on the declared admitted domains. The Lean target is the corresponding universal theorem and its proof; a selected source model, independent pair inhabitant, or concrete Hilbert carrier is not required.

**M9 finite Gram proof.**
- `ugsM9HilbertFiniteGramQuadraticForm_eq_inner` proves the finite Gram quadratic identity for every finite family of vectors in any complex Hilbert space.
- `ugsM9OriginalRGPStatementOfCutPairingRepresentation` now derives the Gram entries from the existing cut-core trace/Hilbert identity, proves Hermiticity by conjugate symmetry, and proves reality/nonnegativity as a norm-square.
- The previous `gramWitness` input has been removed from this primary construction. The same-cut trace isometry and the identification of `cutInnerProduct` with the existing Hilbert inner product remain theorem premises, exactly as in the paper. The alternative reflection-only adapter is retained separately.

**M10 product path proof.**
- `ugsM10OriginalProductPathLaw_rectangle` derives the rectangle identity from `Measure.prod_prod`.
- `ugsM10SameMotherJointKernelRectangleLaw` derives the pointwise conditional rectangle identity from the same-mother product-kernel equation at every parent.
- `ugsM10_sameMother_finiteCylinder_integral_eq` integrates that pointwise theorem against the original mother measure. The parallel rectangle-law receipt and redundant measurability arguments have been removed.
- The countable-path extension measure and the exact finite-dimensional marginals still belong to the countable extension theorem. They are not inferred solely from the one-step kernel identity.

**Boundary of the current M8 and M10 declarations.**
The M8 transport adapter still receives complex linearity, same-carrier isometry/norm identification and line-section representative laws. These are not concrete-model obligations; they are universal analytic facts to derive from the original M8 algebra/Hilbert definitions when those definitions expose sufficient structure. The M10 construction still carries the original product-state/GNS, operator-tensor, amplitude, empty-unit and finite-trace conclusions in its universal admitted-pair domain. Those fields must be replaced by direct theorem derivations where the paper supplies the proof; they must not be filled by arbitrary instances or extra assumptions.

No whole M8–M10 theorem or Theorem 26.1 part-4 closure is claimed at this stage. The present edits prove the named universal sub-results above. No Lean/Lake compilation is claimed.


## 28. A2 and A8/SW5 universal source-mass identities — 2027-01-02

**A2 / Theorem 2.2.** The Lean declaration `a2DisjointBorelSourcePartitionOfExactPreimages` builds the two-class admitted-source partition from measurable disjoint preimages of the same mother measure. It derives active-history plus typed-residual mass conservation by finite additivity on their disjoint union and derives total-mass preservation of the destination pushforward by `Measure.map_apply`. The preimage classification/exhaustion remains the original A2 theorem premise; the two mass equations are now proofs.

**A8 / SW5.** `a8CanonicalCountableSourcePartitionOfExactCells` derives countable source-mass conservation from measurable, pairwise-disjoint destination cells exhausting the admitted source domain, using `MeasureTheory.measure_iUnion`. `SW5AllSourceDomainAtParent.D_allIsCountableDestinationMassSum` is now a theorem, not a structure field: it follows from the admitted-fibre mass identity and the exact destination-preimage partition. The A0 finite-mother and root-majorant controls remain separate quantitative conclusions and are not inferred from countable additivity alone.

These are universal measure-theoretic results and require no selected source model. No additional destination class, denominator identification, residual deletion or normalization is introduced. No Lean/Lake compilation is claimed.

## 29. A5 row normalization and A7 source-chart RN chain rule — 2027-01-02

**A5 / complete probability row.** The D37 conditional-kernel Markov property supplies the normalized parent-source mass directly. `a5ActualParentSourceFibreOfSW1D37R3` now derives the mass-one statement instead of accepting a duplicate premise. For the complete row, pushforward of the normalized source fibre gives Markovness and total mass one; the finite measurable disjoint exhaustive destination partition gives the sum of destination-class masses; restricting the complete row to the physical subset gives the unnormalized physical mass bound and exact non-conditioning identity. These are theorem proofs in `A5.lean`, not new model instances.

**A7 / equation (3.4).** The original statement is an almost-everywhere identity on a genuine triple common-source overlap. `A7RNTripleCocycle` now carries the three pairwise RN density identities and mutual absolute-continuity conditions on the same common-reference restriction. `A7RNTripleCocycle.sourceRNTripleCocycle` derives the multiplicative density law using `MeasureTheory.withDensity_mul₀` and uniqueness of RN densities under a sigma-finite reference measure. It deliberately states `=ᵐ`, not pointwise equality, and excludes directed R3 transitions.

These formalizations target the universal theorem and its exact measure-theoretic domain. They do not instantiate a particular source or chart. No Lean/Lake build is claimed.
## 30. A6 finite-stage path measure consequences — 2027-01-02

`A6FiniteStagePathSystem.pathExtensionKernelMarkov` is derived from the exact full-row pushforward formula and the complete-stage Markov kernel. `everyFinitePathLawIsProbability` follows inductively from the initial probability law, the extension integral formula and the lifted kernel's Markov property.

The finite-history prefix maps now carry their defining identity, append-restriction and composition laws. `oneStepPrefixMarginal` proves that a one-stage extension pushes back to the previous finite law. `finitePathProjectiveCompatibility` derives every finite-depth projection equality by induction and `Measure.map_map`, rather than taking projective compatibility as a theorem input.

The generic countable-path measure with exact finite marginals remains a separate Ionescu–Tulcea extension output. This A6 proof does not claim to construct it for arbitrary unrelated `Path n` types; the existing D37/UGSCore kernel construction is on the canonical dependent-product path carrier. No Lean/Lake compilation is claimed.
## 31. A0 H1 finite-root bound and A1 primitive marginal — 2027-01-02

**A0.** `a0FactorialMajorantSeries_lt_top` identifies the original stratum majorant with the nonnegative exponential series \\(\\sum_n (M_0\\epsilon^{-2})^n/n!\\), proves summability through `Real.summable_pow_div_factorial`, and concludes the ENNReal sum is finite. `a0RootFinitePositiveOfH1` therefore derives finiteness of the original grand-canonical mother measure from A0 H1 without an additional root-bound input.

**A1.** The exact marked-source measure is a pushforward of the A0 mother measure and the primitive projection retracts the mark-lift. `a1MarkedSourceMeasureFrom_primitiveMarginal` derives the original primitive marginal by `Measure.map_map` and `Measure.map_id`. The generic and fixed A1 source structures no longer store primitive-marginal receipts; the equations are derived namespace theorems. The fixed A1 structure also no longer takes a separate root-bounds field and uses A0's H1-derived finite-root theorem.

The original A0.3 factorial-insertion identity is not replaced by this marginal argument; it remains a separate theorem input. No concrete source density or source instance is required. No Lean/Lake compilation is claimed.
## 32. A3 owner-once and same-mother measure definitions — 2027-01-02

`A3OwnerOnceSourceIntegration.sourceIntegrationCount` is now the definition that assigns one first-insertion charge to each registered owner; `everyPrimitiveOwnerIntegratedExactlyOnce` is proved by `rfl`. `freshOwnerSourceMeasure` is defined as restriction of the one owner-source measure to the first-insertion generation domain, so its former equality receipt is now a definitional theorem. Registry chronology, disjoint/exhaustive fresh-owner domains, occurrence-owner and alias incidence, source identity, and primitive-mark measurability remain the substantive A3 inputs.

The A3 original-source joint factorial receiving no longer accepts a separate A0 root-finiteness parameter. It uses the A0 H1-derived `a0RootFinitePositiveOfH1` result. The original test-function factorial-insertion identity remains separate and is not inferred from the finite-root bound.
## 33. A4 measurable physical/residual source partition — 2027-01-02

`A4BorelHistoryTotalization.physicalSourceDomain` is defined by the physical-successor receipt, while `exceptionalSourceDomain` is the admitted-domain complement of that receipt set. Under the original Borel measurability of the admitted and receipt sets and the condition that receipt implies admittedness, Lean now derives the physical/exceptional measurability, subset, disjointness, and exhaustive decomposition statements. Actual physical destination follows from the existing receipt-to-destination equivalence. Exceptional typed-residual status and exact class/payload preservation remain explicit source semantics.

`A4CompleteBorelHistoryTransport.completeSourceToDestinationMeasurable` is derived by measurable composition of the complete-state generator and destination readout.
## 34. D37 R2 and UGS-II countable/global history mass proofs — 2027-01-02

`D37R2DisjointBorelPartition.cellMeasure` is a definition of the original mother-measure restriction; its former equality receipt is now an `rfl` theorem.

`UGSII_CountableHistoryResidualRefinement` defines each cell measure by the master-source restriction and proves countable mass conservation from the Borel disjoint exhaustive partition. `UGSII_GlobalHistorySourcePreimageLedger` defines `nuAlpha` and `nuComplete` canonically and proves `completeMeasureIsActivePlusResidual` on every measurable source set by countable additivity and the active/residual index partition.

`UGSII_GlobalHistoryResidualMassConservation` now derives the two-channel source mass identity and full destination pushforward mass from one mother measure and the exact history/residual partition. Its source and destination measures are not independent input objects.
## 35. A0 residual partition ratio — 2027-01-02

`a0ResidualPartition_ratio` derives the original residual partition divided by the root partition as the normalized grand-canonical probability of the forbidden event. The proof uses the exact mother-measure restriction identity, the root mass identity, vacuum-stratum positivity, and `FiniteMeasure.normalize_eq_of_ne_zero`. It is universal over every measurable forbidden set.

The A0.3 factorial insertion identity remains a separate unproved universal proposition. The current theorem formalizes its normalized residual-partition input but does not claim the ordered-embedding/Fubini/factorial insertion expansion itself.