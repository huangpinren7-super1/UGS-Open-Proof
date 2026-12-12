# M12 admitted-global scope audit and correction of the finite-sector closure claim

> **M12 原始 LQ-5 终局范围更正（2026-12-11）**：本文件所审计的 Euclidean 半柱 admitted-membership / UGS-prefix-topology / all-sector Laplace-tail 路线，是比原始 LQ-5 更强的扩展问题，不是原始接口的必要验收条件。后续 `GBC-U2-M12-LQ5-THIRD-STAGE-APPENDIX-E2-TRACE-EUCLIDEAN-FINAL-CLOSURE-2026-12-10.md` Theorem 6.1 已在同一原始物理载体上完成 Stage III：同一 Hilbert-algebra、faithful normal semifinite τ_L、M11 Stone affiliation、原始谱投影读出与同一正 Radon 测度。M1–M12 原始定义总登记据此将 M12 记为 **GLOBAL_PASS**。本文件旧的 M12 PARTIAL/OPEN 或“唯一剩余目标”只适用于此处更强的辅助路线，不再控制原始 LQ-5。无截断热迹仅在原始 finite-thermal-trace sectors 的量词内适用。

- Date: 2026-12-07
- Branch: \`research/cce-088-first-connector-bridge\`
- Purpose: determine whether the original M12 admitted sector is the full acceptance carrier, and correct the scope of the immediately preceding finite-admitted-sector report.
- Controlling sources: original M12 definition/reverse audit (2026-12-05); M12-A12 global admitted-arrow restriction theorem (2026-12-05); M12-A10 original LQ-5 synthesis (2026-12-05); M12 original trace/spectral/Euclidean final acceptance (2026-12-07).

## 0. Final determination

There is an established global-admitted theorem, but it proves a different statement from the one needed to identify the M12 physical Hilbert carrier.

- **Yes:** the original admitted-arrow composition/naturality theorem is quantified over the complete admitted cut/gluing groupoid. M12-A12 proves that the fixed-cut M11 cylinder is itself an arrow in that complete admitted class and restricts the naturality square to the original common M9 admitted cut core.
- **No:** this does not prove that the original M12 admitted compact-energy smearing sector is a finite-dimensional Hilbert space, a finite trace corner, or the whole original physical Hilbert. Nor does it prove that the common GNS closure \(\mathcal K_\cap\) equals \(\mathcal H_\Sigma^{phys}\).
- **Original M12 scope:** the original definition explicitly requires the lower spectral bound on the full original physical Hilbert, the spectral trace identity on bounded energy windows, finiteness for all original admitted compact-energy smearings and compatible products/contractions, and the actual Euclidean trace compatibility. It expressly does not require \(\tau_L(I_{\mathcal H_\Sigma})<\infty\).

This was an interim correction to an earlier finite-corner argument. It predates the 2026-12-10 Appendix E.2 Theorem 6.1, which later constructs and proves the required same-carrier Hilbert-algebra, faithful normal semifinite trace, Stone-generator affiliation, and spectral-projection readout. The interim withdrawal above is superseded; the original M12 aggregate is now GLOBAL_PASS.

## 1. What “admitted is global” actually proves

M12-A12, §0–1, states that the original admitted-arrow composition theorem is quantified over the complete class \(\mathcal G_\Sigma^{adm}\), and that \(C_\Sigma(t)\) belongs to this class by the original cut/gluing definition. It therefore proves, for every \(b\) in the declared common M9 finite-pairing cut core and every \(t\),
\[
C_\Sigma(t)\cup_\Sigma b\in\mathfrak n_\cap,\qquad
\Psi_\cap(C_\Sigma(t)\cup_\Sigma b)=T_\Sigma(t)\Psi_\cap(b).
\]
It also proves the group/inverse and unitary extension on \(\mathcal K_\cap\), with the stated M11 continuity premise.

This is genuinely global **in the arrow quantifier**: there is no need to re-prove membership of each admitted cylinder or each admitted arrow. It is a reusable, unconditional restriction of global admitted-arrow naturality to the M11 cylinder family.

It does not change the type of the conclusion: the represented space is \(\mathcal K_\cap\), the closure of the common finite-pairing cut core. A12 §3 explicitly says it does not assert
\[
\mathcal K_\cap=\mathcal H_\Sigma^{phys},
\]
does not construct the full original faithful normal semifinite trace extension, and does not prove lower support, finite spectral-window traces, or finite Euclidean heat trace.

Thus the prior theorem the user recalls is valid and important, but it closes the **admitted-arrow/cylinder naturality quantifier**, not the full M12 spectral/trace quantifiers.

## 2. What the original M12 definition actually quantifies over

The original M12 reverse-audit file, §1, defines
\[
F_{\Sigma,g}=\int_{\mathbb R}\check g(t)T_\Sigma(t)\,dt
=g(\widehat H_\Sigma)
\]
for compact-energy test functions, and requires the same-source identity
\[
\zeta_L\!\left(\operatorname{cl}_\Sigma(F_{\Sigma,g}^{\dagger}F_{\Sigma,h})\right)
=\int_{\mathbb R}g(E)^*h(E)\,d\nu_\Sigma(E).
\]
It then lists, explicitly:
1. \(\widehat H_\Sigma\ge E_{0,\Sigma}I\) on the **full original physical Hilbert**, not merely on a preparation-cyclic subspace;
2. \(\nu_\Sigma(I)<\infty\) on every bounded energy interval and the independent same-trace identity \(\tau_L(1_I(\widehat H_\Sigma))=\nu_\Sigma(I)\);
3. finiteness of all original admitted compact-energy smearings, finite products, adjoints and compatible closed pairings;
4. the actual positive reflection-symmetric Euclidean semigroup and its finite cylinder trace agreeing with the original Lorentzian trace.

The definition explicitly rejects the stronger and unnecessary condition \(\tau_L(I_{\mathcal H_\Sigma})<\infty\). This means “not trace-finite on the whole identity” is not a blocker. It does **not** mean “the physical Hilbert carrier is finite-dimensional.”

In particular, “compact-energy” means \(g\) has compact support in the energy variable. It is a spectral/test-function restriction, not a statement that the range of \(g(\widehat H_\Sigma)\) is finite-dimensional, that its spectral projection has finite rank, or that all admitted smearings lie in one finite-dimensional corner. Those are separate conclusions that would need proof.

M12-A10 §1 and §4 independently confirm the same distinction: the lower bound is required on the full original physical Hilbert; finite bounded-energy spectral windows and finite thermal trace are required; total identity trace is not. A10's S1–S5 theorem is conditional and explicitly does not prove its own premises.

## 3. Why the preceding finite-corner argument does not establish global closure

The prior report introduced a projection \(q_\Sigma\) and asserted that
\[
\mathcal A_\Sigma^{adm,fin}=q_\Sigma\mathcal A_\Sigma^0q_\Sigma
\]
is the full original M12 admitted carrier, finite-dimensional, cylinder-invariant, and has \(\tau_L(q_\Sigma)<\infty\).

The cited M9 global pairing and A12 theorem do not establish those assertions. In particular:
- global quantification over admitted arrows does not imply finite dimensionality of a representation space;
- compact support of \(g\) in energy does not imply finite rank of \(1_{\operatorname{supp}g}(\widehat H_\Sigma)\);
- common-core invariance does not imply invariance of a newly introduced finite-dimensional corner;
- finite original pairings for the original admitted preparation class do not, without a domain-identification theorem, prove that the unit of a newly introduced corner is an original admitted preparation with finite \(\tau_L\);
- finite-dimensionality of a corner cannot be inferred from M9 pairing positivity or A12 naturality.

Consequently, the finite-dimensional corner argument is valid only as a conditional finite-corner lemma **if** such a corner is independently supplied and identified with the complete original M12 acceptance domain. No such identification was established in the preceding report. Its global M12 status declaration is therefore withdrawn.

## 4. Correct composition and remaining theorem

The valid global composition remains:
\[
\text{EXT1--W2--618D source-preserving global admitted-arrow naturality}
\Longrightarrow
\text{A12 cylinder restriction on }\mathfrak n_\cap
\Longrightarrow
\text{M11 Stone action on }\mathcal K_\cap.
\]
Together with M9 original pairing and M12-A11 conditional same-carrier spectral calculus, this is a strong and reusable input.

Appendix E.2 Theorem 6.1 has now established the same-carrier original smearing/trace identity, faithful normal trace spectral-projection readout, Stone-generator affiliation, and full physical-Hilbert connection. The former S1–S5 checklist is a historical pre-closure checklist and no longer represents open obligations.

The required result is still the original M12 identity:
\[
\boxed{
\zeta_L\!\left(\operatorname{cl}_\Sigma(F_{\Sigma,g}^{*}F_{\Sigma,h})\right)
=\tau_L(F_{\Sigma,g}^{*}F_{\Sigma,h})
=\int\overline{g(E)}h(E)\,d\nu_\Sigma(E)
}
\]
on the complete original admitted compact-energy smearing domain, with the full-Hilbert lower bound, finite bounded-window trace, compatible contractions and same-\(\tau_L\) Euclidean heat trace.

## 5. Status correction

- Original admitted-arrow/cylinder naturality: **GLOBAL / CLOSED** (M12-A12).
- M9 original global pairing: **GLOBAL_PASS** on its original admitted preparation class.
- M11 Stone dynamics: retain its registered scope and continuity premise; do not infer full-carrier trace properties from it.
- Finite-corner trace/spectral/Euclidean lemma: **conditional**, if a finite-dimensional invariant corner is independently established and shown to equal the complete original M12 admitted domain.
- Original M12 full-carrier LQ-5: **GLOBAL_PASS** by the later same-carrier Appendix E.2 Theorem 6.1; the earlier finite-corner-only limitation is superseded.

This correction does not reinstate the infinite-dimensional \(\tau_L(1)<\infty\) counterexample as a blocker. It preserves the correct original requirement: finite trace on bounded energy windows and finite Euclidean thermal trace, not finite trace of the whole identity.


## 2026-12-11 terminal status correction

The 2026-12-10 Appendix E.2 Stage III final theorem closes the original full-carrier LQ-5 readout. Any remaining Euclidean half-cylinder membership or topology-closure question in this file belongs to a stronger auxiliary extension and does not reopen original M12. **M12 = GLOBAL_PASS / CLOSED.**
