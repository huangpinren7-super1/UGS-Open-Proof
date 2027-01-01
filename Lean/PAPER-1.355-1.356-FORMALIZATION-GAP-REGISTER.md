# UGS Paper v1.355–v1.356 → Lean Formalization Gap Register

**Working directory:** `Lean/`  
**Reference baseline:** `docs/UGS-Preprint-v1.356-en.md` (8,557 lines; blob `50e3a782cada16dc11f0320ade0236ee21381978`)  
**Earlier reference:** `docs/UGS论文正式发布版本v1.355.pdf` (149-page PDF; blob `c9a0fefb65847d9b5e3333e2f78693e62bc6e287`)  
**Lean snapshot audited:** 68 `.lean` files under `Lean/`; repository HEAD at audit start: `d0bd5e2181aff9300f8490a7ba8fa507cf6077da`.

> This is a formalization-coverage audit, not a mathematical-status ruling. A theorem being registered CLOSED in the research corpus does not by itself mean its full proof has been encoded in Lean. Conversely, a missing Lean proof does not reopen or downgrade the source theorem.

## 1. Audit method and limits

- Read the v1.356 English Markdown text and extracted its chapter/theorem map, especially §§2–4, 5.1–5.2, 18, Appendix A.1–A.5 and the explicit interface requirements in Appendix A.
- Read all 68 current Lean files and inventoried their imports, top-level declarations, and explicit `sorry`/`admit`/`axiom` markers. No such active markers were found in the scanned Lean source.
- Compared the Lean module/declaration inventory against the paper's theorem locations and proof obligations.
- The v1.355 source is present as a PDF in `docs/`; this pass verified its repository blob and 149-page PDF structure, but the PDF text itself was not extracted in this environment. Therefore no v1.355-v1.356 equation-level delta is asserted here. Before changing theorem numbering or formulas, the two versions must be compared at the text level.

No Lean compilation has been run. The repository currently has no `Lean/lakefile.lean` or `Lean/lean-toolchain`, so a reproducible project toolchain is not yet pinned.

## 2. Current module coverage

| Paper layer | Current Lean modules | Audit finding |
|---|---|---|
| Primitive source and A0 | `Source.lean`, `A0.lean` | Strongest foundational implementation. A0 contains concrete source/measure definitions and numerous actual lemmas. |
| A1–A8 | `A1.lean`–`A8.lean` | Mixed. A1/A3 have concrete definitions and some theorems; A2/A4/A5/A6/A7/A8 are mainly typed records/receiving interfaces. The paper's full A0–A8 mass/owner/history/denominator theorem chain is not yet uniformly derived as Lean theorems. |
| Complete-state recursion | `UGSCore.lean`, `D37.lean`, `D37Closure.lean`, `D37SourceClosure.lean`, `D37StageKernel.lean`, `D37ConcretePSC.lean`, `D37Observation.lean`, `D37StageHistory.lean`, `D37PSC.lean`, `D37Admission.lean`, `D37StageKernel.lean` | Substantial actual kernel, Markov, finite-prefix, and countable-path constructions exist. The abstract theorem-output schema and uniqueness/dual-readout conclusions still need actual constructors/back-substitution rather than being supplied as a theorem-shaped input record. |
| PSC-1–PSC-6 / UGSI | `UGSI.lean`, `UGSID37PSCReceiving.lean`, `UGSID37Receiving.lean`, `UGSID37SourceNativeReceiving.lean` | PSC-1–PSC-5 have explicit receiving constructors; PSC-6 is forwarded directly as `psc.PSC6CommonPrimitiveDraw`, not given its own named receiving wrapper. More importantly, `UGSI_D37Theorem31Statement` stores the desired conclusions as fields; the A6 receiving record accepts that statement as an input and locks identities, but does not construct the whole theorem statement from the path closure. |
| Source atlas / SW1–SW7 | `SourceRelations.lean`, `UnifiedSourceMeasure.lean`, `SW1.lean`–`SW7.lean`, `GlobalMHA.lean`, `GlobalMHAD37.lean`, `GlobalHistoryMeasure.lean` | The typed relations and receiving data are present. Several modules are still mostly proposition/receipt carriers; the full theorem-level derivations for the atlas, minimal predictive quotient, parent–suffix continuation, source-mass closure, and targetwise lift must be checked for actual proof terms. Preserve the registered SW global status; this is a formalization gap only. |
| M1–M3 | `MInterfaces.lean`, `M1.lean`, `M2.lean`, `M3.lean` | Concrete source-cell, coframe, metric, and diamond calculations exist. Remaining work is to prove the paper's full same-source/global carrier theorem chain and all regularity/measurability selectors, not merely package receipts. |
| M4–M5 | `M4.lean`, `M5.lean` | Both affine-flat and nonzero-shear branches and characteristic/cap/corner calculations are represented. The complete Raychaudhuri/Jacobi/caustic and characteristic-data reconstruction theorem packages still need a field-by-field proof audit. Do not promote the local conditional shear branch to a uniform full-source statement. |
| M6 | `M6.lean` | Extensive actual algebraic and differential identities are encoded. The original full first-order theorem still depends on abstract receipt fields for the complete boundary/edge/corner/gluing/reduction carrier; verify each receipt is discharged from the same M1–M5 source instance. |
| M7 | `M7.lean`, `PhysicalQuantities.lean`, `DRA03H.lean` | Same-root/M6 receiving structure is explicitly joined. The N3 positivity and Newton constant are currently carried as input fields in `UGSM7_N3FisherRieszNewtonCalibration`; the full paper derivation of the source-side positive response, independent geometric negative response, same-root rectangle, and ratio formula must be formalized as actual proof terms. Do not re-prove or weaken the source theorem; encode its exact same-root witness. |
| M8 | `M8.lean`, `DRA03H.lean` | Explicit gap. The module itself labels the original cut/amplitude theorem layer “declaration-only”; `UGSM8OriginalTheorem81Statement` contains proposition fields but no implication theorem or constructed witness. H1–H5, common quotient/polarization, prequantum line, admitted groupoid lifts, normalized cocycle, and the four amplitude naturalities are not yet derived together from one original source/cut. |
| M9 | `M9.lean` | The cut-pairing/GNS packaging is substantial, but source-native cut-generator coverage, original unnormalized τL, reflection/Gram positivity, null quotient and same-cut representation are mostly received as typed fields/receipts. Need a theorem-level constructor deriving the original pairing positivity and GNS map on the declared common domain. |
| M10 | `M10.lean` | Product measure `Measure.prod` is constructed, and an original-domain factorization record exists. The same-mother conditional product kernel, finite-cylinder identity, countable extension, full physical-plus-residual product, and separate Gaussian/Fock/GNS intertwiners are still declared as propositions/receipts rather than constructed proofs. |
| M11 | `M11.lean` | Current module is principally a collection of strongly-continuous-group, Stone-core, fixed-cut and Hamiltonian-reception records. The unitary group law, dense-domain matrix-coefficient continuity, strong continuity, Stone generator and M6 core identity need a concrete theorem-level derivation. |
| M12 | `M12.lean`, `M12Receiving.lean` | Explicit gap. The module labels §§12.5–12.6 a “syntax layer” and says no spectral-window instance or proof term is supplied. Lower spectral bound, original trace finiteness, Hilbert-algebra/faithful normal semifinite trace, same-Stone PVM, finite spectral windows, positive contractions, strong cutoff recovery, and D37 naturality need actual constructions and proof terms. |

## 3. Confirmed structural issues to address

1. **No pinned Lean build project.** Add a `lakefile.lean` and `lean-toolchain` only after recovering the version used by the source implementation or selecting and successfully testing a compatible Mathlib revision. Do not pin an arbitrary current Mathlib release.
2. **Theorem 3.1 output is assumed as a record.** Build the exact A0-initialized D37/A6 theorem output from the existing path-closure construction; do not accept the complete theorem conclusion record as an independent premise.
3. **PSC-6 naming/receiving asymmetry.** Add a named PSC-6 receiving wrapper if it clarifies the six-way typed bridge; it must be definitionally the same `PSC6CommonPrimitiveDraw`, not a new hypothesis.
4. **The A0–A8 theorem chain is uneven.** Turn the existing concrete records into derived theorem results where the necessary hypotheses are already present. Preserve original source measure, actual state-dependent denominator, owner-once accounting, and all typed residual mass.
5. **M8 and M12 are expressly declaration-only.** These are the clearest downstream formalization gaps and cannot be marked covered merely because their structures compile.
6. **M10/M11 are theorem-receipt heavy.** Construct the actual probability/unitary/spectral objects from the original assumptions; avoid treating proposition fields as completed proofs.
7. **All cross-interface receiving must be same-source and same-carrier.** Do not introduce second roots, replacement denominators, new instance gates, or stronger hypotheses not present in the paper.

## 4. Implementation order

The following order minimizes circularity and avoids rebuilding already existing mathematics:

- **Stage 0 — Reproducible build:** identify the original Lean/Mathlib version, add the project files, compile the unmodified 68-file snapshot, and record every error before editing theorem code.
- **Stage 1 — Foundational theorem outputs:** construct Theorems 2.1–2.2 and 3.1–3.2 and 4.1–4.3 from the current source/kernel/path modules; in particular, construct the D37 theorem statement rather than accepting it as an input.
- **Stage 2 — A0–A8 and SW receiving:** discharge typed A2/A4/A5/A6/A7/A8 and SW theorem outputs from the existing A0/A1/owner/history/source-atlas/D37 data; keep original domains and status boundaries.
- **Stage 3 — M1–M7 back-substitution:** connect existing concrete constructions to the paper's exact theorem statements, using existing same-source M6 and same-root M7 receiving rather than re-proving already-closed source theorems.
- **Stage 4 — M8–M10:** derive H1–H5 and the amplitude cocycle/naturality; then prove original-domain Lorentzian pairing/GNS and literal-disjoint factorization.
- **Stage 5 — M11–M12:** construct the fixed-cut physical-time group and Stone generator; then complete same-Hilbert PVM/trace/spectral-window/strong-recovery results.
- **Stage 6 — Full paper crosswalk:** verify every theorem/equation index in v1.355 and v1.356 has exactly one authoritative Lean realization or an explicitly recorded unformalized boundary.

## 5. Non-negotiable preservation rules

- This register records missing Lean encodings; it does not reopen any theorem status in the source corpus.
- Preserve exact hypotheses, quantifiers, source denominators, residual destinations, owner-once accounting, and same-source identity.
- Preserve the distinction between physical successors and typed residuals.
- Preserve the distinction between R1 same-source invertible chart changes, R2 disjoint restrictions, and R3 directed parent-to-child updates.
- Do not turn a local/scoped result into a global one or infer a theorem from a `Prop` field that is merely assumed.
- Do not claim formal verification until the pinned Lean project builds successfully and the relevant theorem declarations are checked.

