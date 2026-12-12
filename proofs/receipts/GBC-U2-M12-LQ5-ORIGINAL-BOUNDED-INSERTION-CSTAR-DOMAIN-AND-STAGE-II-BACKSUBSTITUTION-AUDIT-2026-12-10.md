# M12 LQ-5 — Original Bounded-Insertion Domain vs. Represented C*-Completion: Exact Audit

> **最终状态对齐（2026-12-12；控制依据：** `CCE test/FINAL/GBC-U2-M1-M12-ORIGINAL-DEFINITION-CROSS-INTERFACE-GLOBAL-CLOSURE-REGISTER-2026-12-11.md` **及 M12 Stage I–III 最终回代**）：
>
> **M1–M12 已全局闭合、条件定理已正式证明成立。** M12 原始 LQ-5 为 **GLOBAL_PASS**。
>
> **过时结论、废弃：** 本文第 38 行将 M12 原始 LQ-5 判为 PARTIAL/OPEN 的结论，已由同日 Stage I–III 最终回代取代。原始 admitted bounded-pairing / τ_L / Stage-II / Stage-III 量词已 GLOBAL_PASS。本文要求把 admitted domain 扩张至某个 C*-norm completion 的更强问题仍可 OPEN，但不构成原始 LQ-5 缺口。
>
> 超出原始 LQ-5 admitted domain 的辅助 extension、全 carrier 或更强 operator-map OPEN 项，继续按其自身量词保留，不得回灌为原始 M12 缺口。

- Date: 2026-12-10
- Repository: `huangpinren7-super1/SCG-HCWS-Research`
- Branch: `research/cce-088-first-connector-bridge`
- Scope: resolve whether the original M12 bounded-insertion quantifier contains the represented C*-norm completion needed to admit the Euclidean half-cylinder (G=e^{-\beta\widehat H_\Sigma/(2\hbar)}), and determine whether the original Stage-II theorem can be back-substituted at ((G,G)).
- Exclusion: no definition, lemma, or proof internal to the target gravity paper is used as a premise. No new M12 acceptance condition is introduced.
- Preservation: same `EXT1–W2–618D` source root, cut `\Sigma`, source identity, owner genealogy, complete history, mother kernel, original measure, denominator/RN provenance, and all physical, terminal, and typed-residual destinations.

---

## 0. Final ruling

[
\boxed{
G\in\overline{\mathcal A_{\Sigma,\cap}^{0}}^{\|\cdot\|_{\rm op}}
\quad\text{is established on the represented common carrier,}
}
]
but the repository does **not** currently prove
[
\boxed{
\overline{\mathcal A_{\Sigma,\cap}^{0}}^{\|\cdot\|_{\rm op}}
\subseteq \mathfrak D_{\rm admitted}^{\rm bounded\ insertion}
}
]
or an equivalent source-native continuity/trace-ideal extension.

Therefore the original Stage-II theorem cannot yet be applied to ((G,G)) without an unproved domain-identification step. The equality
[
G^*G=e^{-\beta\widehat H_\Sigma/\hbar}=C_\Sigma^E(\beta)
]
is established, but the finite original Euclidean pairing
[
\zeta_L\!\left(\operatorname{cl}_\Sigma(G^*G)\right)<\infty
]
is **not** established by the currently inspected C*-completion receipts alone.

**Status:** C*-norm approximation of (G): CLOSED on the represented carrier; extension of the original M12 bounded-insertion domain to that completion: OPEN; Stage-II back-substitution at ((G,G)): OPEN pending that exact identification. Original M12/LQ-5 remains PARTIAL / OPEN. This report does not declare M12 globally closed.

## 1. Controlling original-domain receipts

### 1.1 Stage II states the bounded-insertion clause, but does not define it as norm-closed

The controlling file is:

`GBC-U2-M12-LQ5-SECOND-STAGE-ALL-ADMITTED-PAIRINGS-FINITE-TRACE-IDEAL-COMPOSITION-2026-12-10.md`

Its §1 (line 31 in the repository version) describes the original domain as the original compact-energy smearings, finite linear combinations, compatible products and adjoints, and “the bounded insertions/closed pairings admitted by the original cut algebra.” Its §3 says that if the relevant products remain in the original admitted domain, Stage II applies to them.

The file does **not** state that “admitted by the original cut algebra” means the operator-norm closure of the represented common admitted algebra. Nor does it state that the original \\(\zeta_L\\)-pairing is continuous on that operator-norm closure, or that the closure is contained in the original finite-pairing ideal.

Consequently, the Stage-II theorem is available for its stated original domain, but its wording cannot by itself be used as a theorem identifying that domain with a new represented C*-completion.

### 1.2 M9 left-regular representation: C*-extension is conditional

The controlling file is:

`GBC-U2-M9-UGS-CUT-GNS-REPRESENTATION-02_M1-M9_Backward_Chain_Conversion_and_UGS_Left_Regular_Representation_2026-12-05.md`

Theorem 3.1 constructs the left-regular representation on the common admitted *-subalgebra. The relevant clauses are:

- the representation is `CLOSED_SCOPED` on the common admitted *-subalgebra;
- if that algebra has a C*-norm, the estimate
  [
  \|\pi_\cap(a)\|\leq\|a\|_{\mathcal A_\Sigma}
  ]
  gives a unique *-representation extension to its C*-completion;
- the faithful-normal left-regular extension requires the original faithful normal semifinite trace and trace-density of the finite-trace left ideal.

This is a valid extension theorem. Its hypothesis “if the common algebra has a C*-norm” is not a receipt that the original M12 bounded-insertion domain is already that C*-completion. The theorem also distinguishes the represented common domain from the full original cut algebra.

### 1.3 M9 full-domain extension audit explicitly retains the missing gates

The controlling file is:

`GBC-U2-M9-UGS-CUT-GNS-GLOBAL-01_FullDomain_Extension_Theorem_and_Exact_Obstruction_Audit_2026-12-05.md`

Its Theorem 2.1 assumes a bounded C*-algebra (A), a von Neumann completion (M), and a faithful normal semifinite trace \\(\tau\\). The D1–D5 conditions include trace-domain density, the original pairing identity, product/dagger/unit closure, full target density, and source/readout compatibility.

The same file's §4 records that the original trace's full Hilbert-algebra construction, trace-core density, full-domain E0, actual affiliated density/support, and M8 readout are not all established. It therefore rules the full-domain extension as conditional, not as an already-instantiated fact.

This prevents the conditional C*-extension theorem from being silently promoted into an unconditional full-domain M12 multiplier theorem.

### 1.4 Original M12 scope corrigendum rules out a hidden finite-corner shortcut

The controlling file is:

`GBC-U2-M12-ADMITTED-GLOBAL-SCOPE-CORRIGENDUM-2026-12-07.md`

It says that compact-energy is a spectral/test-function restriction, not a finite-rank or finite-dimensional assertion. It also states that the complete admitted-arrow/cylinder naturality theorem does not identify the common GNS closure with the full original physical Hilbert or manufacture the full original trace.

Thus no finite-dimensional corner or full-carrier C*-algebra identity can be inferred from compact-energy support alone.

## 2. What the Euclidean half-cylinder proof has established

The companion report:

`GBC-U2-M12-LQ5-UGS-GEOMETRIC-PREFIX-NATURALITY-AND-EUCLIDEAN-HALF-CYLINDER-MEMBERSHIP-2026-12-10.md`

constructs
[
G_m=\chi_m(\widehat H_\Sigma)
e^{-\beta\widehat H_\Sigma/(2\hbar)},\qquad
G=e^{-\beta\widehat H_\Sigma/(2\hbar)}.
]

Each (G_m) is in the registered original compact-energy Stone-smearing class. Using the full-Hilbert lower spectral bound, the spectral theorem and the exponential tail, the report proves
[
\|G_m-G\|
=\sup_{E\in\sigma(\widehat H_\Sigma)}
|1-\chi_m(E)|e^{-\beta E/(2\hbar)}
\longrightarrow0.
]
The compact part is controlled by the cutoff convergence (Dini where the nested cutoffs are continuous and increase to one); the high-energy tail is controlled uniformly by the exponential. Hence (G) belongs to the operator-norm closure of the represented compact-energy smearing algebra. Prefix naturality passes to this norm limit on the registered common carrier.

The functional-calculus identity is exact:
[
G^*G=e^{-\beta\widehat H_\Sigma/\hbar}
=C_\Sigma^E(\beta).
]

This proves operator-norm closure membership and the algebraic half-cylinder square. It does not, by itself, prove original \\(\tau_L\\)-integrability of (G^*G).

## 3. Why norm approximation alone does not give the Stage-II finite pairing

The Stage-II diagonal conclusion needed here is
[
B_\Sigma(G,G)
=\zeta_L\!\left(\operatorname{cl}_\Sigma(G^*G)\right)
=\tau_L(G^*G)<\infty.
]

From (G_m\to G) in operator norm one gets convergence in the represented operator algebra once the representation has been extended. But \\(\tau_L\\) is a potentially semifinite, unbounded functional; it is not automatically operator-norm continuous on bounded sets. In particular, the following implication is invalid without an additional trace-domain theorem:
[
G_m\to G\text{ in operator norm},\quad
\tau_L(G_m^*G_m)<\infty\ \forall m
\quad\not\Rightarrow\quad
\tau_L(G^*G)<\infty.
]

Nor does the estimate for left multiplication on the GNS Hilbert space alone imply that (G) is a finite-pairing vector: bounded left action on an (L^2(\tau_L)) vector controls (Gx) for an already finite (x), not the bare diagonal \\(\tau_L(G^*G)\\) unless the relevant source vector/ideal and trace estimate are separately supplied.

Thus Stage II's Cauchy–Schwarz theorem cannot be applied to ((G,G)) until (G) is first shown to belong to its original admitted finite-pairing domain.

## 4. Exact theorem that would close this step, without adding an M12 condition

The required result is a domain-identification theorem for the *already existing* original bounded-insertion clause. Either of the following equivalent forms would suffice.

**Route A — original-domain definition includes the represented C*-completion.**

Prove from the original M12 cut-algebra definition and its source-native representation that:
1. the original bounded cut algebra carries the represented operator C*-norm;
2. its bounded-insertion domain is, by its original definition, closed under this norm completion;
3. the original \\(\zeta_L/\tau_L\\) pairing is defined on the resulting admitted finite-pairing elements (not merely on the algebraic core).

Then (G\in\mathfrak D_{\rm admitted}), and Stage II applies directly:
[
\begin{aligned}
\zeta_L(\operatorname{cl}_\Sigma(G^*G))
&=B_\Sigma(G,G)\\
&\leq B_\Sigma(G,G)^{1/2}B_\Sigma(G,G)^{1/2}<\infty.
\end{aligned}
]
The final finiteness here is not a circular Cauchy–Schwarz proof: it is supplied by the Stage-II theorem after the independent domain-identification theorem has placed (G) in its quantifier.

**Route B — source-native trace-ideal extension.**

If the original admitted domain is algebraic rather than norm-closed, prove a source-native extension of its original finite-pairing ideal to (G). A sufficient receipt is a uniform bound
[
\sup_m\tau_L(G_m^*G_m)<\infty
]
together with the appropriate lower-semicontinuity/closedness of the original positive trace form on the same represented carrier, or a direct original trace-ideal estimate for (G). The extension must preserve the same \\(\tau_L\\), same source/readout and original domain; a new normalized functional is not acceptable.

No such uniform thermal trace bound or original-trace continuity receipt was found in the controlling files inspected for this audit.

## 5. Direct back-substitution status

| Item | Exact result | Status |
|---|---|---|
| Original compact-energy (G_m) | Registered M11/M12 Stone smearing; Stage-II pairing applies | CLOSED |
| (G_m\to G) | Operator-norm convergence by lower spectral bound and exponential tail | CLOSED |
| (G\in\overline{\pi(\mathcal A_{\Sigma,\cap}^{0})}^{\|\cdot\|}) | Represented C*-norm closure membership | CLOSED_SCOPED |
| C*-extension of the common left-regular representation | Theorem 3.1, conditional on the common algebra's C*-norm | CLOSED CONDITIONALLY |
| Original M12 bounded-insertion domain equals/contains this C*-completion | No original-definition receipt found | OPEN |
| Original \\(\tau_L\\)-pairing extends to the norm limit | No continuity or trace-ideal receipt found | OPEN |
| (G\) is an original Stage-II admitted finite-pairing element | Depends on the two preceding rows | OPEN |
| Stage-II substitution at ((G,G)) | Not licensed until (G\in\mathfrak D_{\rm admitted}) | OPEN |
| \\(\tau_L(C_\Sigma^E(\beta))<\infty\\) | Not proved by operator-norm convergence alone | OPEN |
| Original M12/LQ-5 aggregate | No premature upgrade | PARTIAL / OPEN |

## 6. Final theorem-level conclusion

The exact result obtained is:

[
\boxed{
\begin{gathered}
G_m\in\mathfrak D_{\rm admitted},\qquad
G_m\xrightarrow{\|\cdot\|}G,\\
G^*G=C_\Sigma^E(\beta),\\
G\in\overline{\pi(\mathcal A_{\Sigma,\cap}^{0})}^{\|\cdot\|}.
\end{gathered}
}
]

The missing implication is specifically:
[
\boxed{
G\in\overline{\pi(\mathcal A_{\Sigma,\cap}^{0})}^{\|\cdot\|}
\overset{\text{not yet proved}}{\Longrightarrow}
G\in\mathfrak D_{\rm admitted}^{\rm bounded\ insertion}
\text{ with finite original pairing}.
}
]

Accordingly, this audit does **not** announce original LQ-5 finite Euclidean pairing closure. It identifies the one exact domain/trace-continuity theorem still required to make the requested Stage-II back-substitution valid. It does not reopen the already-closed M3/M5 geometry, M8 phase line, M11 Stone generator, D37 prefix topology, or the (G_m\)-approximation proof.

## 7. Controlling receipts

1. `GBC-U2-M12-LQ5-SECOND-STAGE-ALL-ADMITTED-PAIRINGS-FINITE-TRACE-IDEAL-COMPOSITION-2026-12-10.md` — original Stage-II quantifier and bounded-insertion scope, §§1 and 3.
2. `GBC-U2-M9-UGS-CUT-GNS-REPRESENTATION-02_M1-M9_Backward_Chain_Conversion_and_UGS_Left_Regular_Representation_2026-12-05.md` — Theorem 3.1, common-domain left regular representation and conditional C*-completion.
3. `GBC-U2-M9-UGS-CUT-GNS-GLOBAL-01_FullDomain_Extension_Theorem_and_Exact_Obstruction_Audit_2026-12-05.md` — Theorem 2.1, D1–D5 and full-domain conditional extension.
4. `GBC-U2-M12-ADMITTED-GLOBAL-SCOPE-CORRIGENDUM-2026-12-07.md` — exact original M12 scope and prohibition on inferring finite-dimensional/full-carrier closure from compact-energy membership.
5. `GBC-U2-M12-A10_Final_Original_LQ5_Synthesis_Theorem_and_Exact_Closure_Verdict_2026-12-05.md` — S1–S5 original LQ-5 composition; conditional theorem versus unmet same-carrier premises.
6. `GBC-U2-M12-A11_SameCarrier_Lorentzian_Trace_Spectral_Projection_and_Euclidean_Identity_2026-12-05.md` — exact same-carrier trace/spectral/Euclidean implication and independent finite heat-trace premise.
7. `GBC-U2-M12-LQ5-UGS-GEOMETRIC-PREFIX-NATURALITY-AND-EUCLIDEAN-HALF-CYLINDER-MEMBERSHIP-2026-12-10.md` — (G_m\)-to-(G) operator-norm convergence and prefix naturality.

**Final status:** C*-norm approximation CLOSED_SCOPED; original bounded-insertion C*-closure identification OPEN; Stage-II ((G,G)) back-substitution OPEN; original LQ-5 finite Euclidean pairing remains PARTIAL / OPEN.
