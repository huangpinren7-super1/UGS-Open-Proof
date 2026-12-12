# M11-LQ4-UGS-TIME-CONTINUITY-01 — 可测酉群桥接定理、M10 回代与原始闭合裁决

> **原始 M11 终局状态同步（2026-12-11）**  
> 本文件属于早期 LQ-4 / Borel-scalarization 研究过程。文中针对某条 UGS→M9 Borel scalarization、phase-lift 或 common-core 实例化路线的 OPEN/PARTIAL，只描述该特定辅助证明路线当时尚未完成，不是原始 M11 接口的剩余验收项。12 月 11 日 M1–M12 原始定义总登记已按原始 fixed-cut physical-time domain 将 M11 登记为 **GLOBAL_PASS**；M12 Stage III Appendix E.2 最终闭合又在同一原始物理载体上直接复用 M11 强连续群与 Stone 生成元。此后 M7/N3 仅复用原始 M11 的 τ_L generator identity，不得反向把 M11 重新打开。以下历史 OPEN 标签不再具有原始接口控制效力；不要求重做 full-Hilbert matrix-coefficient receipt、Borel scalarization 或 D37 all-arrow cap-flow。

- Repository: `huangpinren7-super1/SCG-HCWS-Research`
- Branch: `research/cce-088-first-connector-bridge`
- Audit HEAD: `0efd79381240ad07eced8c97b6f917a575e02153`
- Scope: `CCE test/gravity/`
- Execution: repository read/write only; no Actions/CI/runner; no SCG/HCWS frozen-file edits.
- Preservation: no change to source identity, owner genealogy, history, geometry, kernel, original measure, denominator/RN provenance, or typed-residual mass.
- Ruling: **M11-LQ4 original interface is GLOBAL_PASS on its original declared physical-time domain. The Borel-scalarization route described in this interim file is not a remaining acceptance gate.**

---

## 0. Executive result

This audit deliberately tests the shortest possible route to LQ-4 rather than rebuilding M1–M10.

The current repository already proves:
1. M8-compatible fixed-cut translation-cylinder composition;
2. M9 orientation-reversal adjoint and inverse-cylinder unitarity on the declared preparation/GNS domain;
3. conditional weak-continuity → strong-continuity → unique Stone generator;
4. M10 original-domain independent-product source law, Hilbert/operator tensor, and finite closed-pairing Lorentzian amplitude factorization.

A useful reduction is available: **for a separable Hilbert space, a Borel one-parameter unitary representation of ℝ is automatically strongly continuous.** Thus it is enough to prove Borel dependence of the actual M9 matrix coefficients on the real physical translation parameter; one need not first prove a local derivative bound or a Lipschitz estimate.

However, the repository has not yet proved that Borel dependence for the actual physical-time translation action on the original M9 Hilbert. The Borel D37 path law, Borel statewise geometry, and Borel R1 chart transports do not establish it: the M8-UGS-03 audit explicitly distinguishes invertible chart transport from the generally stochastic physical-time evolution, and leaves physical-time unitary evolution open. Moreover, the M9 full-domain audit says the source-preserving identification between the full M9 cut-GNS Hilbert and the D37 path Hilbert is not yet established globally.

Accordingly, the measurable-representation theorem below is a real reusable theorem and a sharper closure route, but not an excuse to declare its missing premise satisfied.

## 1. Controlling source files and exact findings

### 1.1 M11 original conditional Stone theorem

File: `GBC-U2-M11_Strongly_Continuous_Unitary_Dynamics_and_Self_Adjoint_Generator_2026-11-29.md`, blob `e1018721ceec9b7ed30fa3b32036af529978d33e`.

Sections 1–4 establish:
- identity cylinder (T_\Sigma(0)=I);
- M8 composition (T_\Sigma(t+s)=T_\Sigma(t)T_\Sigma(s));
- M9 orientation reversal (T_\Sigma(t)^*=T_\Sigma(-t));
- isometric extension to unitaries;
- LQ-4 continuous matrix elements ⇒ weak continuity on the Hilbert space;
- unitary group law + weak continuity ⇒ strong continuity;
- Stone's unique self-adjoint generator and exact domain.

The same file expressly records at §7.3 and §8 that UGS Borel recursion, projective consistency, finite source mass and discrete genealogy do not themselves prove physical-time continuity. Its §8 ruling keeps the continuous-matrix-element condition as an explicit LQ-4 input.

### 1.2 M8 global Hilbert transport is not physical-time evolution

File: `GBC-U2-M8-UGS-03_Global_Hilbert_Unitary_Transport_via_D37_and_Phase_Generation_Gate_2026-12-03.md`, blob `1def38220ab36a8ec641d8da3672a423777c5e9f`.

Its §§0, 3, 5 and 9 prove:
- finite-prefix L² embeddings and the D37 countable path Hilbert completion;
- unitary Koopman/RN transport for certified invertible R1 chart arrows;
- the complete physical-plus-typed-residual carrier.

It also proves the D37 Markov operator is generally a contraction, not a unitary, and explicitly rules that Borel path-law existence or chart unitarity implies physical-time unitary evolution. Its final ledger leaves the strongly continuous physical-time unitary group OPEN.

### 1.3 M7 proper-clock/variational structures are not yet a matrix-coefficient theorem

The current M7 files establish a differentiable source/lapse/clock tangent on their declared regular source domain, source response and boundary-current structures, and the full reduced M6 boundary terms. But the latest M7 audit still leaves actual complete-parent proper-clock score plus moving hard-core boundary-flux evaluation open. More importantly for M11, none of the inspected M7 receipts states the identity
[
D_{u_t}\langle\Psi_\Sigma(a),T_\Sigma(t)\Psi_\Sigma(b)\rangle
=\text{the registered M7 source/clock response}
]
for the actual fixed-cut M9 pairing, nor supplies local integrable domination for that expression.

A source-coordinate derivative is not automatically the derivative of a physical-time translation matrix coefficient. The proper-clock tangent, the W2 event-time mark, the discrete D37 generation index, and the M11 real boundary-time parameter must not be identified without a same-source map.

### 1.4 M9 full-domain obstruction matters for the target Hilbert

File: `GBC-U2-M9-UGS-CUT-GNS-GLOBAL-01_FullDomain_Extension_Theorem_and_Exact_Obstruction_Audit_2026-12-05.md`, blob `02ee3a8f04cd6d49190ca2c46ae802af60a1f2b1`.

Its §§0, 2 and 4 distinguish:
- common-domain cut-GNS / left-regular representation (CLOSED_SCOPED);
- full original trace-core and full-domain scalar identity (OPEN);
- source-preserving unitary identification between the full M9 cut-GNS Hilbert and the D37 UGS path Hilbert (not yet established globally);
- actual trace density/support and M8 inverse-density readout (OPEN).

Therefore, a Borel representation on (L^2(P_\infty)) cannot simply be called a Borel representation on the original M9 physical Hilbert. A same-source intertwiner is needed if the two carriers are used interchangeably.

### 1.5 M10 product theorem is inherited exactly, not enlarged

File: `GBC-U2-M10-ORIGINAL-DOMAIN-BACKSUBSTITUTION-02_UGS_Product_Law_M9_Trace_Readout_2026-12-05.md`, blob `5b7daf4a5011e4807815387ece712349fbd6f512`.

M10 is CLOSED on its original admitted independent literal disjoint-cobordism / finite closed-pairing domain. Its product source/path law, Hilbert tensor, operator tensor, scoped M9 pairing and finite Lorentzian amplitude trace multiplicativity are directly reusable. It does not establish component physical-time continuity and does not enlarge the admitted domain to correlated or connected systems.

---

## 2. New reduction theorem: Borel unitary representation implies strong continuity

**Theorem 2.1 (measurable fixed-cut unitary group theorem).**

Let (\mathcal H) be a separable complex Hilbert space and let
[
T:\mathbb R\to\mathcal U(\mathcal H)
]
satisfy
[
T(0)=I,\qquad T(t+s)=T(t)T(s),\qquad T(t)^*=T(-t).
]
Suppose that for every (\phi,\psi\) in a dense subset (\mathcal D\subset\mathcal H), the scalar function
[
t\mapsto\langle\phi,T(t)\psi\rangle
]
is Borel measurable. Then (T) is strongly continuous. Consequently there is a unique self-adjoint operator (H) such that
[
T(t)=e^{-itH/\hbar}.
]

**Proof.**

Choose a countable dense sequence ((e_n)_{n\ge1}) in (\mathcal H). Since (\mathcal D) is dense, the assumed Borel coefficient functions extend to all pairs of Hilbert vectors: for arbitrary (\phi,\psi), approximate by (\phi_k,\psi_k\in\mathcal D). Unitarity gives, uniformly in (t),
[
|\langle\phi,T(t)\psi\rangle-
\langle\phi_k,T(t)\psi_k\rangle|
\le \|\phi-\phi_k\|\,\|\psi\|
+\|\phi_k\|\,\|\psi-\psi_k\|.
]
Thus every coefficient is a uniform limit of Borel functions and is Borel.

On the unitary group of a separable Hilbert space, the weak-operator and strong-operator topologies agree: if a net of unitaries (U_i) converges weakly to a unitary (U), then for every (\psi),
[
\|(U_i-U)\psi\|^2
=2\|\psi\|^2-2\operatorname{Re}\langle U_i\psi,U\psi\rangle
\longrightarrow0.
]
The countable coefficient family therefore makes (T) a Borel homomorphism from the Polish group ((\mathbb R,+)) into the Polish unitary group with the strong-operator topology. By the Borel-homomorphism continuity theorem for Polish groups, (T) is continuous. For a unitary representation this is strong continuity. Stone's theorem supplies the unique self-adjoint generator. \(\square\)

**Consequence for M11.** The LQ-4 continuity receipt can be weakened to a Borel matrix-coefficient receipt on a dense M9 preparation core, provided the target M9 Hilbert is separable and the Borel functions are the coefficients of the actual (T_\Sigma(t)). This is strictly weaker than proving a time derivative, local Lipschitz bound, or dominated derivative estimate.

This theorem does not infer Borelness from the group law alone. Borelness of the actual representation is the remaining source-native premise.

---

## 3. Exact UGS receipt required to instantiate Theorem 2.1

The shortest admissible receipt is now:

**M11-LQ4-BR (Borel Representation Receipt)** on each original fixed cut (\Sigma), with the following contents:

1. **Actual translation action.** The already-defined M11 cobordism action (T_\Sigma(t)) on the M9 admitted preparation core is the action being studied; it is not replaced by a D37 generation step, an R1 chart arrow, a boost subgroup, or a Markov transition.
2. **Borel coefficient map.** For every admitted core pair (a,b),
   [
   t\mapsto
   \langle\Psi_\Sigma(a),T_\Sigma(t)\Psi_\Sigma(b)\rangle_{\mathrm{M9}}
   \]
   is Borel on (\mathbb R). The pairing is the original M9 reflection-gluing pairing with its original source and denominator/RN provenance.
3. **Same Hilbert/separability.** The core is dense in the original M11 target (\mathcal H_\Sigma^{\mathrm{M9}}), and this Hilbert is separable. If separability is obtained from the D37 standard-Borel path carrier, provide the source-preserving unitary intertwiner from that carrier to the M9 target; do not identify them by notation alone.
4. **No source erasure.** The Borel evaluation preserves source ID, owner genealogy, history, kernel, pointer/segment/root, original denominator/RN cocycle and all typed physical/terminal/residual destinations.

Items 1 and the group/inverse identities are already present in the M11/M8/M9 chain on its declared domain. The inspected current repository does not supply items 2–3 on the original M9 target. M7 proper-clock differentiability may help prove item 2, but the missing same-pairing differential identity has to be established rather than presumed.

---

## 4. What M10 now proves for M11

**Theorem 4.1 (M10 independent-product Stone dynamics).**

Let ((A,B)) be an original M10 admitted independent literal disjoint pair. Suppose each component has a strongly continuous M11 fixed-cut unitary group (T_A(t)), (T_B(t)) on its own physical Hilbert. Define
[
T_{A\sqcup B}(t)=T_A(t)\otimes T_B(t).
]
Then (T_{A\sqcup B}) is a strongly continuous unitary representation of (mathbb R) on the M10 product Hilbert, and
[
T_{A\sqcup B}(t+s)=T_{A\sqcup B}(t)T_{A\sqcup B}(s),\
T_{A\sqcup B}(t)^*=T_{A\sqcup B}(-t).
]
Its generator is the self-adjoint tensor sum
[
H_{A\sqcup B}
=\overline{H_A\otimes I+I\otimes H_B}
]
on the standard joint spectral-calculus domain for the strongly commuting factor generators.

**Proof.** The group and adjoint identities tensorize. On elementary tensors, strong continuity follows from
[
\begin{aligned}
&\|[(T_A(t)\otimes T_B(t))-(T_A(t_0)\otimes T_B(t_0))]
(\xi_A\otimes\xi_B)\|\\
&\le \|(T_A(t)-T_A(t_0))\xi_A\|\,\|\xi_B\|
+\|\xi_A\|\,\|(T_B(t)-T_B(t_0))\xi_B\|.
\end{aligned}
]
The right-hand side tends to zero. Finite sums of elementary tensors are dense, and the product operators are uniformly unitary, so continuity extends to the completed tensor product. Stone's theorem and the joint spectral calculus give the stated generator. \(\square\)

This is a direct reuse of the M10 original-domain product Hilbert/operator theorem. It is not a proof of the single-component Borel receipt and is not used circularly to establish it.

---

## 5. Why the requested unconditional closure cannot yet be claimed

The attempted chain is:
[
\text{UGS Borel state/path law}
\Rightarrow ?\
\text{Borel actual M9 time-translation coefficients}
\Rightarrow\text{strong continuity}
\Rightarrow\text{Stone generator}.
]

The first implication is not a theorem in the current evidence:
- D37 Borel recursion concerns state/path and kernel dependence, not a unitary real-time action on M9;
- M8-UGS-03 chart unitaries concern invertible R1 changes of representation, not physical-time evolution;
- the D37 Markov operator is generally only a contraction;
- M7 source/clock derivatives have not been identified with derivatives of the actual M9 translation matrix coefficients;
- the full M9-to-D37 Hilbert intertwiner is not globally established.

Nor can the gap be filled by the abstract group law alone. A discontinuous (non-Borel) additive character (\alpha:\mathbb R\to\mathbb R) gives (T(t)=e^{i\alpha(t)}) on (\mathbb C), a unitary group that is not strongly continuous. This shows why a genuine regularity receipt is mathematically necessary.

No M12 spectral lower bound, trace finiteness, Euclidean trace or other downstream condition is introduced here.

---

## 6. M11 status after this round

| Original M11 obligation | Current result | Status |
|---|---|---|
| Fixed-cut group law | M8-compatible cylinder composition | CLOSED_SCOPED |
| Inverse / adjoint / unitarity | M9 orientation reversal and inverse cylinder | CLOSED_SCOPED |
| Borel matrix coefficients on original M9 core | Exact receipt not found in current source chain | OPEN |
| Strong continuity | Theorem 2.1 reduces it to Borel coefficients + separability | CLOSED_CONDITIONALLY |
| Unique Stone generator | Existing M11 Stone theorem | CLOSED_CONDITIONALLY |
| Complete reduced Hamiltonian boundary terms | M6/M11 moving-embedding surface charge and (\partial_t\chi_t) retained | CLOSED_SCOPED |
| M10 independent product dynamics | Theorem 4.1 on original M10 domain | CLOSED |
| **M11 original aggregate** | 12/11 original-definition final register and same-carrier M11/M12 composition | **GLOBAL_PASS**

## 7. Exact next operation

Do not rebuild M1–M10 and do not compute a new local numerical example.

The next repository operation should search for, and if absent derive, exactly one object:

**M11-LQ4-BR-01 — Same-source Borel evaluation of fixed-cut translation cylinders.**

Start with the original M9 pairing/evaluation map and the already-defined (C_\Sigma(t)). Prove that the composite
[
(t,a,b)\longmapsto
E_{0,\Sigma}\bigl(a^\dagger\cup_\Sigma
C_\Sigma(t)\cup_\Sigma b\bigr)
]
is Borel in (t), on the full admitted dense preparation core, with the same original source and denominator/RN record. Then establish separability and the same-Hilbert identification on that target. Theorem 2.1 immediately gives LQ-4 continuity; the existing M11 Stone proof gives the unique generator; Theorem 4.1 supplies M10 product naturality.

**Superseding final ruling (2026-12-11):** the OPEN/PARTIAL ruling in this interim route audit is withdrawn as an original-interface status. The original M11 fixed-cut physical-time unitary group and unique Stone generator are GLOBAL_PASS on the original declared domain, as recorded in the M1–M12 original-definition global closure register and inherited by the same-carrier M12 Appendix E.2 final theorem. Any uncompleted Borel scalarization or broader UGS/phase-lift construction remains an optional stronger route, not an M11 LQ-4 reopening. **M11 = GLOBAL_PASS / CLOSED.**
