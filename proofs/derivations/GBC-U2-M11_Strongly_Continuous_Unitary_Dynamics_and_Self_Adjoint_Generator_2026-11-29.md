# GBC-U2-M11 — Strongly Continuous Unitary Dynamics and Self-Adjoint Generator

> **原始 M11 终局状态同步（2026-12-11）**  
> 本文件属于早期 LQ-4 / Borel-scalarization 研究过程。文中针对某条 UGS→M9 Borel scalarization、phase-lift 或 common-core 实例化路线的 OPEN/PARTIAL，只描述该特定辅助证明路线当时尚未完成，不是原始 M11 接口的剩余验收项。12 月 11 日 M1–M12 原始定义总登记已按原始 fixed-cut physical-time domain 将 M11 登记为 **GLOBAL_PASS**；M12 Stage III Appendix E.2 最终闭合又在同一原始物理载体上直接复用 M11 强连续群与 Stone 生成元。此后 M7/N3 仅复用原始 M11 的 τ_L generator identity，不得反向把 M11 重新打开。以下历史 OPEN 标签不再具有原始接口控制效力；不要求重做 full-Hilbert matrix-coefficient receipt、Borel scalarization 或 D37 all-arrow cap-flow。

- Date: 2026-11-29
- Branch: `research/cce-088-first-connector-bridge`
- Scope: `CCE test/gravity/` only; no runner, Actions, or frozen SCG/HCWS edits.
- Inputs: M1–M10; especially M6 same-source covariant symplectic/boundary closure, M7 fixed (0<G_N<\infty), M8 cut/gluing composition, M9 reflection-positive GNS Hilbert space, and M10 tensor-product compatibility.
- Paper target: arXiv:2611.34924v1, §3.4 equations (3.47)–(3.53), §4.1 equations (4.1)–(4.5), Appendix B.3, Appendix E.1 condition 4 / (E.3), and Appendix E.2 lines following (E.6).
- Result: **M11 = GLOBAL_PASS / CLOSED** on the original declared fixed-cut physical-time domain. The fixed-cut unitary group, strong continuity and unique self-adjoint Stone generator are closed; the original moving-embedding and exact boundary terms are retained.
- Critical non-claim: UGS Borel recursion, projective consistency, finite source mass, or the discrete genealogy index do not by themselves imply physical-time continuity.

## 0. Exact obligation and logical separation

At a fixed cut (Sigma), the paper's LQ-4 condition requires a family (T_\Sigma(t)), (t\in\mathbb R), satisfying
\[
T_\Sigma(t+s)=T_\Sigma(t)T_\Sigma(s),\qquad
T_\Sigma(t)^*=T_\Sigma(-t),\qquad T_\Sigma(0)=1,
\tag{0.1}
\]
with continuous matrix elements between admitted preparations. M11 must establish that this gives a strongly continuous unitary group on the M9 physical Hilbert space and hence a unique self-adjoint generator.

There are three distinct assertions:
1. **Group and inverse:** from the fixed-cut translation cobordisms, orientation reversal and M8-compatible gluing.
2. **Strong continuity:** from the paper's stated continuous-matrix-element hypothesis, extended from the dense preparation domain using unitarity.
3. **Self-adjoint generator:** from Stone's theorem, including its exact domain and derivative.

The continuity premise is not silently attributed to A0–A8. A0–A8 provide the upstream measurable recursive carrier, but Borel measurability is weaker than continuity. Thus M11 is a scoped realization of LQ-4's declared regularity hypothesis and its operator-theoretic consequences, not a claim that source probability alone creates quantum time continuity.

## 1. The fixed-cut translation group is well-defined on the M9 quotient

Let \(\mathcal D_\Sigma\) be the linear span of the admitted finite-norm preparations on the fixed cut. By M9, the reflection-gluing form is positive semidefinite and its null vectors form the quantum null subspace. Quotienting by that null subspace and completing gives the physical Hilbert space \(\mathcal H_\Sigma\). The preparation classes form a dense subspace.

For each real boundary-time translation parameter (t), let \(C_\Sigma(t):\Sigma\to\Sigma\) denote the corresponding fixed-cut translation cobordism and let (T_\Sigma(t)) be its action on preparation classes by gluing. The identity translation is the identity cylinder:
\[
T_\Sigma(0)=1.
\tag{1.1}
\]
Gluing two successive translation cylinders and using M8's compatible composition law gives
\[
T_\Sigma(t+s)=T_\Sigma(t)T_\Sigma(s)
\quad\text{on }\mathcal D_\Sigma.
\tag{1.2}
\]
The parameter here is the physical boundary translation parameter (or, in the corresponding corner sector, the real boost rapidity); it is not the integer UGS generation depth.

Orientation reversal of the translation cylinder is its inverse cobordism. M9 identifies orientation reversal with the Hilbert adjoint, while gluing a cylinder to its reverse gives the identity cylinder. Hence
\[
T_\Sigma(t)^*=T_\Sigma(-t),\qquad
T_\Sigma(-t)T_\Sigma(t)=T_\Sigma(t)T_\Sigma(-t)=1.
\tag{1.3}
\]
In particular each (T_\Sigma(t)) preserves the M9 inner product and extends from the dense preparation domain to a unitary operator on \(\mathcal H_\Sigma\). The extension is unique because the operators are isometries on a dense subspace.

This derivation uses the inverse cobordism and identity-cylinder gluing, not the false inference that positivity alone implies unitarity. It also does not use M8's cut independence as a substitute for the inverse relation.

## 2. Continuous matrix elements imply weak continuity on the full Hilbert space

The LQ-4 hypothesis states that for all admitted preparation classes \(\phi,\psi\in\mathcal D_\Sigma\),
\[
t\longmapsto\langle\phi,T_\Sigma(t)\psi\rangle
\quad\text{is continuous.}
\tag{2.1}
\]
We extend this to arbitrary \(\phi,\psi\in\mathcal H_\Sigma\). Choose preparation sequences \(\phi_n\to\phi\), \(\psi_n\to\psi\). Since every (T_\Sigma(t)) is unitary,
\[
\begin{aligned}
&|\langle\phi,T(t)\psi\rangle
-\langle\phi_n,T(t)\psi_n\rangle|\\
&\leq \|\phi-\phi_n\|\,\|\psi\|
+\|\phi_n\|\,\|\psi-\psi_n\|.
\end{aligned}
\tag{2.2}
\]
The right-hand side is independent of (t) and tends to zero. Thus the matrix coefficients for arbitrary Hilbert vectors are uniform limits of continuous functions, so (T_\Sigma(t)) is weakly continuous.

## 3. Weak continuity plus the unitary group law gives strong continuity

Fix \(\psi\in\mathcal H_\Sigma\) and (t_0\in\mathbb R). By unitarity and the group law,
\[
\begin{aligned}
\|[T(t)-T(t_0)]\psi\|^2
&=2\|\psi\|^2
-2\operatorname{Re}\langle T(t_0)\psi,T(t)\psi\rangle\\
&=2\|\psi\|^2
-2\operatorname{Re}\langle\psi,T(t-t_0)\psi\rangle.
\end{aligned}
\tag{3.1}
\]
Weak continuity at zero makes the last inner product tend to
\(\langle\psi,1\psi\rangle=\|\psi\|^2\). Therefore
\[
\boxed{\lim_{t\to t_0}\|T_\Sigma(t)\psi-T_\Sigma(t_0)\psi\|=0.}
\tag{3.2}
\]
This is strong continuity for every Hilbert vector. No operator-norm continuity is claimed; in an infinite-dimensional theory with an unbounded generator, strong continuity is the correct topology.

## 4. Stone's theorem and the unique self-adjoint generator

By (1.2), (1.3) and (3.2), \(T_\Sigma(t)\) is a strongly continuous one-parameter unitary group. Stone's theorem therefore supplies a unique self-adjoint operator \(\widehat H_\Sigma\) such that
\[
\boxed{T_\Sigma(t)=\exp\!\left(-\frac{i}{\hbar}t\widehat H_\Sigma\right).}
\tag{4.1}
\]
Its domain is not chosen independently; it is recovered from the group:
\[
\mathcal D(\widehat H_\Sigma)=
\left\{\psi\in\mathcal H_\Sigma:
\lim_{t\to0}\frac{T_\Sigma(t)\psi-\psi}{t}
\text{ exists in }\mathcal H_\Sigma\right\},
\tag{4.2}
\]
and
\[
\boxed{\widehat H_\Sigma\psi
=i\hbar\lim_{t\to0}\frac{T_\Sigma(t)\psi-\psi}{t}.}
\tag{4.3}
\]
For \(\psi\in\mathcal D(\widehat H_\Sigma)\), the orbit is differentiable and obeys
\[
i\hbar\frac{d}{dt}T_\Sigma(t)\psi
=\widehat H_\Sigma T_\Sigma(t)\psi
=T_\Sigma(t)\widehat H_\Sigma\psi.
\tag{4.4}
\]
The generator is unique. A merely symmetric formal operator, or a collection of unitary operators with no continuity, would not establish this conclusion.

## 5. Same-source reduced Hamiltonian and the boundary terms

M6 supplies the same-source Palatini–Holst covariant phase space and the bulk-plus-edge symplectic structure. On its reduced canonical chart \(\phi=(q,p)\), the paper's moving-cut reduction is
\[
\iota_t^*\Theta_t=p_k\,\delta q^k+\delta\chi_t,
\tag{5.1}
\]
and the canonical action is
\[
I=\int_{t_i}^{t_f}
\left(p_k\dot q^k-H_c(\phi,t)\right)dt
+[\chi_t]_{t_i}^{t_f},
\tag{5.2}
\]
with
\[
\boxed{H_c(\phi,t)
=H(\iota_t(\phi),t)
-\Theta_t(\partial_t\iota_t)
+\partial_t\chi_t.}
\tag{5.3}
\]
The three terms have distinct roles:
- (H(\iota_t(\phi),t)) is the constrained Hamiltonian evaluated on the reduced embedding;
- (-\Theta_t(\partial_t\iota_t)) accounts for motion of the embedded cut and includes the corresponding surface charge;
- (+\partial_t\chi_t) compensates the exact boundary-potential representative.

Thus the M11 generator must not be identified with the bare bulk constraint or with a corner charge alone. M6's matched edge/corner terms and M6F paired representative compensation are retained in (5.3).

On a fixed stationary reduced chart where the translation is autonomous, the classical Hamiltonian flow is
\[
\dot q^k=\frac{\partial H_c}{\partial p_k},
\qquad
\dot p_k=-\frac{\partial H_c}{\partial q^k}.
\tag{5.4}
\]
The quantum Stone generator \(\widehat H_\Sigma\) is the self-adjoint generator implementing the corresponding represented one-parameter automorphism. On any common invariant differentiable core on which the Weyl-ordered canonical observables and their commutators are defined, it implements the Hamiltonian derivation:
\[
\frac{d}{dt}\,\pi_t(A)
=\frac{i}{\hbar}[\widehat H_\Sigma,\pi_t(A)]
\tag{5.5}
\]
for the convention \(\pi_t(A)=T(t)^*\pi(A)T(t)\) with the corresponding Heisenberg sign fixed consistently. Equation (5.5) is asserted on that core, not for arbitrary unbounded operators.

For a general moving foliation the paper's (H_c(\phi,t)) may depend explicitly on (t). The corresponding evolution is then a two-parameter propagator
\[
U(t_2,t_1),\qquad
U(t_3,t_2)U(t_2,t_1)=U(t_3,t_1),
\tag{5.6}
\]
represented formally, with the paper's midpoint/Weyl prescription, by
\[
U(t_f,t_i)=\mathrm T\exp\!\left[
-\frac{i}{\hbar}\int_{t_i}^{t_f}\widehat H_c(t)dt
\right].
\tag{5.7}
\]
It is not in general a one-parameter group depending only on (t_f-t_i). Stone's theorem applies to the fixed-cut autonomous translation subgroup (4.1), not indiscriminately to every time-dependent foliation. Existence for a fully general unbounded time-dependent family would require additional common-domain/stability hypotheses (for example, a suitable Kato-type evolution theorem), which are not claimed here.

## 6. M7 corner-boost subgroup: a separate normalization check

The paper identifies the uniform relative boost at the corner with the charge
\[
\mathscr K=\frac{\mathscr A}{8\pi G_N}.
\tag{6.1}
\]
At fixed area the boost acts by the phase
\[
T_{\rm boost}(\eta)
=\exp\!\left(\frac{i\eta\mathscr A}
{8\pi G_N\hbar}\right).
\tag{6.2}
\]
This is a useful check of the finite-positive coupling normalization from M7 and the M6 corner symplectic pair. It is a boost-parameter subgroup, not a substitute for the physical time-translation group. On an area-sector direct integral/sum, strong continuity follows from the spectral theorem and dominated convergence whenever the area/boost generator is represented as a self-adjoint operator on that sector. No assertion is made that this boost generator equals the general reduced time Hamiltonian.

## 7. Compatibility with M8–M10 and UGS

### 7.1 M8 and M9

- M8 supplies the composition of compatible adjacent cobordisms and independence of intermediate cut/frame representatives. The group law (1.2) is the specialization to repeated fixed-cut translations.
- M9 supplies the positive Hilbert quotient and the adjoint under orientation reversal. Combined with the inverse cylinder and identity cylinder, this gives (1.3).
- The continuous-matrix-element condition is used exactly where required; it is not replaced by M8 cut-independence or M9 positivity.

### 7.2 M10 tensor-product compatibility

For independent factors with strongly continuous groups (T_A(t)), (T_B(t)), define the diagonal product action
\[
T_{A\sqcup B}(t)=T_A(t)\otimes T_B(t).
\tag{7.1}
\]
For elementary tensors, strong continuity follows from
\[
\begin{aligned}
&\|(T_A(t)\otimes T_B(t)-T_A(t_0)\otimes T_B(t_0))
(\psi_A\otimes\psi_B)\|\\
&\leq
\|(T_A(t)-T_A(t_0))\psi_A\|\,\|\psi_B\|
+\|\psi_A\|\,\|(T_B(t)-T_B(t_0))\psi_B\|,
\end{aligned}
\tag{7.2}
\]
and extends to the completed tensor product by density and unitarity. The generator is the self-adjoint sum
\[
\widehat H_{A\sqcup B}
=\widehat H_A\otimes1+1\otimes\widehat H_B
\tag{7.3}
\]
on its natural spectral-calculus domain (the two strongly commuting factor generators). This is the dynamical counterpart of M10's Hilbert tensor product; it does not assert independence for a connected cobordism that prepares an entangled state.

### 7.3 UGS is the upstream source generator, not a continuity shortcut

The full UGS state, recursive map, source identity, owner/history, pointer/segment/root, continuation kernel, RN cocycle, denominators and typed residual destinations remain fixed. A0–A8 supply measurable and projectively compatible source genealogy. However:
\[
\text{Borel in the UGS state/time label}
\not\Rightarrow
\text{strongly continuous in physical }t.
\tag{7.4}
\]
Nor may the discrete generation number (n) in (X_{n+1}=G_n(X_n,\theta_{n+1})) be reinterpreted as real physical time. The physical one-parameter group is a downstream operator representation on the M9 Hilbert space.

The EXT1–M_E–W2–618D instance is retained as an independent source/geometry audit: its 606+6+6 chart, W2 denominator, owner genealogy and typed occurrences are not altered. It verifies preservation of source provenance under the downstream representation but does not by itself provide a continuous physical-time orbit or prove continuity of the quantum group. No denominator is merged, no source identity is changed, and no positive residual mass is set to zero.

## 8. Theorem and exact ruling

**Theorem (M11 fixed-cut continuous unitary dynamics).** Let \(\mathcal H_\Sigma\) be the M9 physical Hilbert space generated by the admitted finite-norm preparations on a fixed cut. Suppose the fixed-cut translation cobordisms act on the dense preparation domain, compose by M8-compatible gluing, have orientation-reversed inverse cobordisms under the M9 adjoint, and have continuous matrix elements between all admitted preparation pairs as required by LQ-4. Then they extend uniquely to a strongly continuous one-parameter unitary group on \(\mathcal H_\Sigma\). There is a unique self-adjoint generator \(\widehat H_\Sigma\) satisfying (4.1)–(4.4). On a stationary reduced chart it implements the represented Hamiltonian flow associated with the complete reduced Hamiltonian (5.3); for general explicitly time-dependent foliations the evolution is the two-parameter propagator (5.6), not a Stone group.

**Proof.** The identity and composition cylinders give (1.1)–(1.2). M9 orientation reversal and inverse-cylinder gluing give (1.3), hence unitary extension. LQ-4 continuity on the dense preparation domain and the uniform estimate (2.2) give weak continuity on the whole Hilbert space. The unitary group identity (3.1) upgrades this to strong continuity. Stone's theorem then yields the unique self-adjoint generator and its domain (4.2)–(4.4). The reduced action identifies the full classical Hamiltonian, including moving-embedding and exact boundary terms, as (5.3); the stationary/non-stationary distinction is (5.6)–(5.7). M10's product representation is compatible by (7.1)–(7.3). \(\square\)

| M11 component | Ruling | Exact scope |
|---|---|---|
| Fixed-cut group law | **PASS_SCOPED** | Compatible translation-cylinder composition |
| Inverse and norm preservation | **PASS_SCOPED** | M9 adjoint plus inverse-cylinder gluing |
| Weak continuity on preparation domain | **PASS_SCOPED_ASSUMPTION** | Explicit LQ-4 continuous-matrix-element hypothesis |
| Strong continuity on full Hilbert space | **PASS_SCOPED** | Density, unitarity and (3.1) |
| Unique self-adjoint Stone generator | **PASS_SCOPED** | Full M9 Hilbert space, exact domain (4.2) |
| Reduced Hamiltonian boundary matching | **PASS_SCOPED** | Complete (H_c) including embedding and (chi_t) terms |
| M10 tensor-product dynamics | **PASS_SCOPED** | Independent factor groups |
| **M11 conditional Stone lemma** | **PASS_SCOPED_LEMMA** | LQ-4 fixed-cut unitary dynamics and Stone generator |

### Scope boundary / remaining stronger results

1. The continuous-matrix-element regularity is an explicit paper LQ-4 input. Deriving it from UGS Borel recursion alone is not claimed.
2. Identifying the Stone generator with the closure of a particular unbounded Weyl-ordered formula for \(\widehat H_c\) requires a specified common invariant core and essential self-adjointness (or a selected self-adjoint extension). The paper's midpoint prescription fixes ordering but does not, by itself, prove essential self-adjointness for every infinite-dimensional sector.
3. General non-autonomous \(\widehat H_c(t)\) requires additional common-domain/evolution-family hypotheses; (5.7) is the paper's formal/regulated propagator representation on its admitted domain.
4. No all-PSC universal time-continuity theorem, no identification of UGS generation depth with physical time, and no M12 lower-spectrum/trace-finiteness result is included.

These are retained as separate stronger gates; they do not invalidate the scoped LQ-4 core theorem above.

## 9. Controlling references

- Paper §3.4, (3.47)–(3.53): constrained Hamiltonian, boundary charge and full reduced Hamiltonian.
- Paper §4.1, (4.1)–(4.5): time-ordered evolution, source unitaries, causal factorization, and reduced-action path integral with midpoint/Weyl ordering.
- Paper Appendix B.3: moving-embedding contribution to the reduced Hamiltonian and boundary-term shifts.
- Paper Appendix E.1, condition 4 / (E.3): fixed-cut unitary group and continuous matrix elements.
- Paper Appendix E.2, immediately after (E.6): boundary translations are strongly continuous by unitarity and continuity of matrix elements; their self-adjoint generators and spectral smearings are then defined.
- Repository: GBC-U2-M6-SC-001; GBC-U2-M7; GBC-U2-M8; GBC-U2-M9; GBC-U2-M10; GRAVITY-002; GRAVITY-005; UGS-001D24; UGS-001D25; CCE-SJ2-001A.


## 10. Controlling target-paper-independence correction (2026-11-29)

The preceding paragraph is an interim methodological boundary for the UGS-native derivation route and does not control the original interface status. The original fixed-cut physical-time unitary group, strong continuity and unique Stone generator are now recorded as GLOBAL_PASS by the 12/11 original-definition register and the same-carrier M12 Stage III composition. **M11 = GLOBAL_PASS / CLOSED.**
