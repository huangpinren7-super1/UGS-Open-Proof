# GBC-U2-M12-A10 — Final Original-LQ-5 Synthesis Theorem and Exact Closure Verdict

> **状态纠正（2026-12-12；控制依据：** `CCE test/FINAL/GBC-U2-M1-M12-ORIGINAL-DEFINITION-CROSS-INTERFACE-GLOBAL-CLOSURE-REGISTER-2026-12-11.md` **及** `CCE test/FINAL/GBC-U2-M1-M12-GLOBAL-PASS-STATUS-RECONCILIATION-AND-M10-PROMOTION-2026-12-11.md` **）：**
>
> **M1–M12 已全局闭合、条件定理已正式证明成立。** 各接口 GLOBAL_PASS 严格按各自原始定义、声明 carrier/admitted domain 或条件定理范围理解。
>
> **过时结论、废弃：** 本文中将 M12 原始接口 aggregate 判为 PARTIAL/OPEN、声称尚未 GLOBAL_PASS，或将已证明的条件性定理说成尚未证明的旧状态，均已被 2026-12-11 控制性登记及其后续原始域回代取代；不得再作为当前状态或论文待办引用。
>
> **仍然有效的范围限定：** M12 原始 LQ-5 已由 2026-12-10 Stage I + Stage II + Stage III 在原始 admitted domain 上正式 GLOBAL_PASS。本文的旧 PARTIAL/OPEN aggregate verdict 已被 2026-12-10 三阶段最终回代及 2026-12-11 总登记取代。 超出原始接口量词的强化问题仍可保留为独立研究记录，不构成原始接口缺口。


- Date: 2026-12-05
- Branch: `research/cce-088-first-connector-bridge`
- Base HEAD: `4bf0001ab9b0f263fdb54525d99754ed798599f5`
- Scope: M12 original LQ-5 only. This report composes the existing M10, M11, M9, UGS and M12 receipts; it does not reopen or redefine those interfaces.
- No Actions/CI/runner; no frozen SCG/HCWS edits.
- Source identity, owner genealogy, complete history, mother kernel, original measure, denominator/RN provenance, and all physical/terminal/typed-residual destinations are preserved. No residual is deleted, zeroed, or renormalized.

## 0. Final verdict

The maximum theorem-level composition is stated below. It includes the cylinder-core restriction result as an input, derives the M12 spectral representation on the represented cut space under its exact hypotheses, and composes the existing finite-window, contraction, and Euclidean functional-calculus lemmas.

**The original M12/LQ-5 global theorem is not proved by the current repository receipts. Status: PARTIAL / OPEN.**

This verdict is specific to M12's original equation (0.2), not a reopening of M9, M11, or UGS. Even granting the actual core intertwining identity
\[
J_{\Sigma,s_*}(t)\Psi_\cap(b)
=\Psi_\cap(C_\Sigma(t)\cup_\Sigma b),
\qquad J_\Sigma(t)=T_\Sigma(t)|_{N_\cap},
\]
the current receipts do not establish the remaining LQ-5 conclusions: a lower-supported positive **trace** spectral measure, finite original trace on every bounded spectral window, and equality of the actual Euclidean cylinder trace with the original Lorentzian trace.

## 0A. A12 back-substitution

M12-A12 is now proved as an unconditional restriction theorem on the existing M9 common admitted cut core. It establishes
\[
\Psi_\cap(C_\Sigma(t)\cup_\Sigma b)=T_\Sigma(t)\Psi_\cap(b),
\qquad J_\Sigma(t)=T_\Sigma(t)|_{N_\cap},
\]
including invariance under both time directions, the group/inverse law, and the unitary extension to \(\mathcal K_\cap\). Thus Theorem A10.1 is no longer conditional on a separately instantiated cylinder square: its cylinder/core premise is supplied by A12.

The remaining LQ-5 issue is not cylinder membership or core naturality. It is the independent same-original-carrier trace/spectral/Euclidean realization set out in S1–S5 below. A12 does not identify \(\mathcal K_\cap\) with the full original physical Hilbert and does not manufacture the original faithful normal semifinite trace or finite heat trace.

## 1. Original M12 statement being closed

At a fixed cut \(\Sigma\), M11 supplies
\[
T_\Sigma(t)=e^{-it\widehat H_\Sigma/\hbar}
\]
on its declared Hilbert space, subject to the stated strong-continuity/Stone premise. For \(g\in C_c^\infty(\mathbb R)\),
\[
F_{\Sigma,g}=\int_{\mathbb R}\check g(t)T_\Sigma(t)\,dt
=g(\widehat H_\Sigma).
\]

The original LQ-5 identity is
\[
\boxed{
\zeta_L\!\left(
\operatorname{cl}_\Sigma(F_{\Sigma,g}^{\dagger}F_{\Sigma,h})
\right)
=\int_{\mathbb R}\overline{g(E)}h(E)\,d\nu_\Sigma(E)
}
\tag{LQ-5}
\]
for the original Lorentzian closure functional \(\zeta_L\), with
\[
\nu_\Sigma\geq0,\qquad
\operatorname{supp}\nu_\Sigma\subseteq[E_{0,\Sigma},\infty).
\]

The original definition further requires:
1. \(\widehat H_\Sigma\geq E_{0,\Sigma}I\) on the full original physical Hilbert;
2. \(\nu_\Sigma(I)<\infty\) for every bounded energy interval \(I\), with
   \(\tau_L(1_I(\widehat H_\Sigma))=\nu_\Sigma(I)\);
3. finiteness of all original admitted compact-energy smearings, compatible finite products, adjoints and bounded-insertion contractions;
4. a positive reflection-symmetric Euclidean semigroup whose actual finite cylinder trace agrees with the original Lorentzian trace.

No condition \(\tau_L(I_{\mathcal H_\Sigma})<\infty\) is added; finite energy windows and the required finite thermal-cylinder trace are the relevant finiteness statements.

## 2. Theorem A10.1 — cylinder restriction and Stone dynamics on the common cut space

Let
\[
N_\cap=\Psi_\cap(\mathfrak n_\cap),\qquad
\mathcal K_\cap=\overline{N_\cap}.
\]
By the unconditional admitted-arrow restriction theorem A12, the same-source cylinder-core square is already established:
\[
J_\Sigma(t)\Psi_\cap(b)
:=\Psi_\cap(C_\Sigma(t)\cup_\Sigma b)
=T_\Sigma(t)\Psi_\cap(b),
\quad b\in\mathfrak n_\cap,
\tag{2.1}
\]
with invariance under both \\(t\\) and \\(-t\\). If the M11 LQ-4 strong-continuity premise holds on this same represented cut space, the group is strongly continuous.

Then:
- \(J_\Sigma(t)\) is well-defined on \(N_\cap\);
- \(J_\Sigma(t+s)=J_\Sigma(t)J_\Sigma(s)\), \(J_\Sigma(0)=I\), and \(J_\Sigma(t)^*=J_\Sigma(-t)\);
- it extends uniquely to a unitary group on \\(\\mathcal K_\\cap\\);
- under the M11 LQ-4 strong-continuity premise on this same space, the extended group is strongly continuous and by Stone's theorem has a self-adjoint operator
  \[
  J_\Sigma(t)=e^{-itH_\cap/\hbar}.
  \]

**Proof.** The actual square identifies \(J_\Sigma(t)\) with the restriction of the M11 unitary \(T_\Sigma(t)\). Core invariance for both signs gives invariance and inverse. The group, adjoint and norm identities are inherited from M11. Under the stated LQ-4 continuity premise, strong continuity passes to the invariant closure and Stone's theorem gives \(H_\cap\). \(\square\)

**Type limitation.** This theorem gives the generator on \(\mathcal K_\cap\). To identify it with the full original M12 physical Hilbert generator and its original Lorentzian trace representation, one still needs the corresponding same-space identification and trace-domain receipt. Density in \(\mathcal K_\cap\) alone does not prove \(\mathcal K_\cap=\mathcal H_\Sigma^{phys}\).

## 3. Theorem A10.2 — what the cylinder identity gives spectrally without extra trace assumptions

For \(H_\cap\) from Theorem A10.1, let \(P_\cap\) be its projection-valued spectral measure. For each \(\xi\in\mathcal K_\cap\), define
\[
\mu_\xi(B)=\langle\xi,P_\cap(B)\xi\rangle.
\]
Then \(\mu_\xi\) is a finite positive Borel measure, with
\[
\mu_\xi(\mathbb R)=\|\xi\|^2,
\qquad
\langle\xi,J_\Sigma(t)\xi\rangle
=\int_{\mathbb R}e^{-itE/\hbar}\,d\mu_\xi(E).
\]
For \(\xi,\eta\in\mathcal K_\cap\), polarization gives the corresponding complex matrix-coefficient spectral measures.

**Proof.** This is the scalar spectral theorem for the strongly continuous unitary group. Positivity and total mass follow from \(P_\cap(\mathbb R)=I\). \(\square\)

This is a genuine consequence of the cylinder action. It is a **vector spectral measure**, not yet the LQ-5 measure \(\nu_\Sigma\): it does not equal \(\tau_L(P_\cap(\cdot))\) without an established original trace and trace/spectral-measure identity. It also supplies no lower support bound.

## 4. Theorem A10.3 — maximal conditional LQ-5 composition

Assume, in addition to Theorem A10.1, the following same-original-carrier hypotheses:

**(S1) Original smearing/trace realization.** For every \(g,h\in C_c^\infty(\mathbb R)\), the Bochner or equivalent quadratic-form integral defining \(F_{\Sigma,g}=g(\widehat H_\Sigma)\) exists in the original M10/M9 Lorentzian pairing completion, and
\[
\Lambda_\Sigma(g,h)
:=\tau_L(F_{\Sigma,g}^{*}F_{\Sigma,h})
=\zeta_L(\operatorname{cl}_\Sigma(F_{\Sigma,g}^{*}F_{\Sigma,h}))
\]
is finite, positive, and continuous in the test-function topology. The realization is the same M11 generator and original source, not a D37 probability expectation or a replacement trace.

**(S2) Trace/spectral identification and faithfulness.** The same \(\tau_L\) is a faithful normal semifinite trace on a von Neumann algebra containing the spectral projections of \(\widehat H_\Sigma\), and
\[
\nu_\Sigma(B)=\tau_L(P_\Sigma(B))
\]
on trace-measurable spectral sets.

**(S3) Lower support.** The positive measure obtained from (S1) is supported in \([E_{0,\Sigma},\infty)\) for some finite \(E_{0,\Sigma}\).

**(S4) Original trace-core and compatible-domain closure.** The original M9 cut core is a trace core for this same \(\tau_L\), and the original admitted compact-smearing products, adjoints and bounded insertions belong to the corresponding finite trace ideals with the required source-preserving pairing identities.

**(S5) Euclidean trace compatibility.** The Euclidean cylinder obtained from the same \(\widehat H_\Sigma\) has the required finite trace on the original domain and its trace agrees with the analytic/functional-calculus continuation of the original Lorentzian \(\tau_L\).

Then all original LQ-5 conclusions hold:
\[
\widehat H_\Sigma\geq E_{0,\Sigma}I,
\qquad
\nu_\Sigma(I)=\tau_L(1_I(\widehat H_\Sigma))<\infty
\]
for every bounded interval \(I\); every original compatible compact-energy contraction is finite; and the Euclidean semigroup is positive, reflection symmetric, and has the required Lorentzian trace.

**Proof.**
1. By (S1), \(\Lambda_\Sigma\) is a positive continuous quadratic form on \(C_c^\infty\). The spectral representation for the same self-adjoint generator gives a positive Radon measure \(\nu_\Sigma\) and exactly the original LQ-5 identity.
2. For compact \(I\), choose \(g_I\in C_c^\infty\) with \(g_I=1\) on \(I\). Then
   \[
   \nu_\Sigma(I)\leq\int|g_I|^2\,d\nu_\Sigma
   =\tau_L(F_{\Sigma,g_I}^*F_{\Sigma,g_I})<\infty.
   \]
3. By (S2) and (S3), faithfulness detects every spectral projection below \(E_{0,\Sigma}\). Thus \(P_\Sigma((-\infty,E_{0,\Sigma}))=0\) on the full original physical Hilbert, so \(\widehat H_\Sigma\geq E_{0,\Sigma}I\).
4. The spectral-projection identity in (S2) gives finite spectral-window trace. The trace-ideal inequalities applied to these finite projections and (S4) give the original finite compatible contraction bounds.
5. Functional calculus for the lower-bounded self-adjoint generator gives
   \[
   C_E(s)=e^{-s\widehat H_\Sigma/\hbar}\geq0,\quad
   C_E(s+t)=C_E(s)C_E(t),\quad
   C_E(s)=C_E(s/2)^*C_E(s/2).
   \]
   The actual finite trace and its equality to the original Lorentzian trace are exactly (S5). \(\square\)

The theorem is a complete implication from S1–S5 to the original LQ-5 conclusions. It is not an unconditional proof of S1–S5.

## 5. Exact composition of the existing M12 receipts

| Existing result | What can be composed into M12 | What it does not establish |
|---|---|---|
| M11 cylinder group/inverse and Stone theorem | \(T(t)^*T(s)=T(s-t)\); generator on its declared strongly continuous Hilbert space | Lower spectrum bound; trace finiteness |
| UGS/D37 complete-history arrow composition | Associative complete-history correspondence composition for admitted arrows | Trace-classness of M11 cylinders or their smearing integrals |
| M9 cut evaluation and common cut-GNS | Original pairing, product and dagger on the declared common finite-pairing core | Full original \(\tau_L\)-trace ideal or spectral-projection trace |
| M9/M12-A12 cylinder-core restriction theorem | A12 proves (2.1) directly by restricting the global admitted-arrow naturality theorem; \(J=T|_{N_\cap}\) and the represented cut-space group are established | Equality of \(\mathcal K_\cap\) with the full original physical Hilbert; lower support; trace |
| M10 original-domain theorem | Multiplicativity for admitted independent finite-closed-pairing factors | Closure under arbitrary Schwartz/time smearing; one-factor lower bound or finite spectral windows |
| M12 Bochner transfer theorem | If \(T(t)\in L^2(\tau_L)\) with weighted integrability and same-realization closability, then \(F_g\) is finite in the original pairing completion | Those cylinder \(L^2(\tau_L)\) estimates and the actual closable same-source map |
| M12 faithful-detection theorem | A faithful normal semifinite \(\tau_L\) detects full-Hilbert spectral projections | Existence of that full original trace representation |
| M12 functional-calculus lemmas | Lower bound implies positive Euclidean semigroup; finite spectral windows imply finite compatible contractions | Actual lower bound and equality of Euclidean/Lorentzian traces |

## 6. Exact source receipts and their current status at base HEAD

The latest branch includes M12-A1 through A9. Their conclusions, read against the original LQ-5 definition, are:

| M12 obligation | Status in controlling receipts |
|---|---|
| M11 cylinder group/inverse on its declared domain | CLOSED_SCOPED |
| UGS/D37 admitted-arrow composition | GLOBAL_PASS on admitted D37 arrows |
| M9 cut evaluation and left-regular action | CLOSED_SCOPED on common admitted finite-pairing domain |
| Conditional restriction \(J=T|_{N_\cap}\) | PROVED |
| Actual EXT1 cylinder-core square without additional premises | CLOSED by M12-A12: direct restriction of the original global admitted-arrow and M9 naturality theorems |
| Same-original \(L^2(\tau_L)\) membership / weighted Bochner estimate for the M11 cylinder | OPEN |
| Same-realization closability identifying the Bochner integral with \(g(\widehat H_\Sigma)\) in the original trace completion | OPEN |
| Full-original-Hilbert faithful normal semifinite \(\tau_L\) and trace-core exhaustion | OPEN |
| Positive LQ-5 trace spectral measure with lower support | OPEN (conditional representation theorem proved) |
| Full physical-space lower bound | OPEN |
| \(\tau_L(1_I(\widehat H_\Sigma))=\nu_\Sigma(I)<\infty\) | OPEN |
| All original compatible contractions | CLOSED CONDITIONALLY after finite spectral-window trace and domain inclusion |
| Positive Euclidean semigroup | CLOSED CONDITIONALLY after lower bound |
| Actual finite Euclidean cylinder trace equals original Lorentzian trace | OPEN |
| **Original M12/LQ-5 aggregate** | **PARTIAL / OPEN** |

### Controlling files

- `GBC-U2-M12_Lower_Bounded_Spectrum_Finite_Trace_and_Compatible_Contractions_2026-11-29.md`
- `GBC-U2-M12_ORIGINAL_DEFINITION_AND_M1-M11_LATEST_CHAIN_AUDIT_2026-12-05.md`
- `GBC-U2-M12-A1_FOUR_OBJECT_SOURCE_RECEIPT_AND_MAXIMAL_COMPOSITION_2026-12-05.md`
- `GBC-U2-M12-A2_M10_FinitePairing_to_CompactSmearing_SpectralDetection_Bridge_2026-12-05.md`
- `GBC-U2-M12-A3_Bochner_Smearing_Transfer_and_Faithful_Spectral_Detection_Receipt_2026-12-05.md`
- `GBC-U2-M12-A4_Original_Cylinder_Quadratic_Kernel_Reduction_and_M9_M11_Domain_Gate_2026-12-05.md`
- `GBC-U2-M12-A5_EXT1_Actual_Cut_Representation_Backsubstitution_and_Cylinder_Trace_Domain_Ruling_2026-12-05.md`
- `GBC-U2-M12-A6_EXT1_M11_Cylinder_LeftMultiplier_Domain_Dagger_and_Original_Pairing_Closure_2026-12-05.md`
- `GBC-U2-M12-A7_EXT1_M11_Cylinder_Core_Intertwining_Theorem_and_Exact_Domain_Ruling_2026-12-05.md`
- `GBC-U2-M12-A8_Existing_M11_M8_UGS_Cylinder_Arrow_Identification_Reverse_Audit_2026-12-05.md`
- `GBC-U2-M12-A9_Global_Admitted_Naturality_Restriction_to_M11_Cylinder_and_M9_CutCore_2026-12-05.md`
- `GBC-U2-M12-M10-REUSE_PRODUCT_SPECTRAL_TRACE_THEOREM_AND_ORIGINAL_LQ5_VERDICT_2026-12-05.md`

## 7. Final ruling

The M12 proof composition is complete at the theorem/implication level:
- A12 unconditionally supplies the cylinder restriction on the M9 common cut core, yielding the represented cut-space Stone dynamics;
- the spectral theorem yields finite positive **vector** spectral measures on the represented cut space;
- the M12 Bochner, faithful-detection, finite-window and contraction theorems give all stated consequences once their original-trace premises hold;
- M10 contributes exactly its original finite-pairing product law and no larger smearing closure.

But the original LQ-5 is not an implication of those results alone. The missing inputs S1–S5 are substantive parts of LQ-5's source-native realization, not optional extra closure conditions. In particular, a unitary action on a Hilbert space does not imply that its operators are trace-class, that its generator is bounded below, or that its Euclidean semigroup has finite trace.

Therefore the only mathematically valid aggregate status at this HEAD is **M12 PARTIAL / OPEN**. The report does not mark M12 globally closed by replacing the original Lorentzian trace with a vector measure, D37 probability expectation, M7 information trace, or a scoped cut-GNS pairing.
