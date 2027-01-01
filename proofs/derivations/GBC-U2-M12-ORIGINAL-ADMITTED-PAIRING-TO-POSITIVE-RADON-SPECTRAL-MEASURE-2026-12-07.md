# M12 — Original admitted pairing to a positive locally finite spectral measure

> **状态纠正（2026-12-12；控制依据：** `CCE test/FINAL/GBC-U2-M1-M12-ORIGINAL-DEFINITION-CROSS-INTERFACE-GLOBAL-CLOSURE-REGISTER-2026-12-11.md` **及** `CCE test/FINAL/GBC-U2-M1-M12-GLOBAL-PASS-STATUS-RECONCILIATION-AND-M10-PROMOTION-2026-12-11.md` **）：**
>
> **M1–M12 已全局闭合、条件定理已正式证明成立。** 各接口 GLOBAL_PASS 严格按原始定义、声明 carrier/admitted domain 或原始条件定理范围理解。
>
> **过时结论、废弃：** 本文中把 M12 原始接口 aggregate 判为 PARTIAL/OPEN、声称原始 LQ-5 尚未证明，或将已由后续 Stage I–III 完成的原始域恒等式说成尚无 receipt 的旧状态，均已被 2026-12-10 最终回代及 2026-12-11 控制性登记取代；不得再作为当前状态或论文待办引用。
>
> **仍然有效的内容：** 本文构造 compact-energy smearing pairing 的正局部有限 Radon measure 仍可作为 Stage II/III 的历史子证明保留；但文中“全部原始 admitted compatible-word clause 仍 OPEN”已由 2026-12-10 Stage II all-admitted-pairings finite theorem 取代。M12 原始 LQ-5 aggregate 现为 GLOBAL_PASS。 历史引理、推导与更强范围问题保留，但不再回灌为原始 M12 缺口。


- Date: 2026-12-07
- Branch: \`research/cce-088-first-connector-bridge\`
- Scope: original LQ-5 scalar spectral identity. M9 original pairing, M11 Stone functional calculus, A12 cylinder restriction, and admitted Stone-smearing closure are inherited; none is re-proved.
- Fixed data: same EXT1–W2–618D source, cut \Sigma, original \zeta_L/\tau_L, and same Stone generator \widehat H_\Sigma.
- Preservation: source, owner genealogy, complete history, mother kernel, original measure, denominator/RN provenance, and every physical/terminal/typed-residual destination remain unchanged.
- Status: proves a positive locally finite Radon measure representing the original compact-energy smearing pairing, provided the already-registered admitted smearing product/dagger readout is used on its stated domain. Does not prove lower support, all inserted compatible words, or the E.2 normal-trace projection lift. M12 remains PARTIAL / OPEN.

## 0. Why this is the correct LQ-5 step

The current original-M12 acceptance file freezes one same-source identity:
\[
\zeta_L\!\left(\operatorname{cl}_\Sigma(F_{\Sigma,g}^{*}F_{\Sigma,h})\right)
=\int\overline{g(E)}h(E)\,d\nu_\Sigma(E),
\]
with \nu_\Sigma positive and supported in a finite lower half-line. The admitted Stone-smearing report already gives finite original pairings for the compact-energy smearing class and identifies its represented action with the same M11 Stone functional calculus.

The remaining elementary functional-analysis step is to construct the **common scalar Radon measure from the original pairing itself**, rather than use one vector spectral measure and rename it. This is a measure-representation argument on the energy test-function algebra; it does not invoke another Stone theorem and does not require an operator-trace extension to be assumed at the outset.

## 1. The original scalar sesquilinear form

Write
\[
F_g:=F_{\Sigma,g},\qquad
Q(g,h):=
\zeta_L\!\left(\operatorname{cl}_\Sigma(F_g^{*}F_h)\right)
=\tau_L\!\left(J_s(F_g)^{*}J_s(F_h)\right),
\quad g,h\in C_c^\infty(\mathbb R).
\tag{1.1}
\]
The equality is the inherited M9 original-pairing identity after the admitted Stone-smearing back-substitution. The registered smearing closure supplies finiteness of these pairings and closure under the relevant products and adjoints. Hence:
\[
Q(g,g)\geq0,\qquad Q(g,h)=\overline{Q(h,g)}.
\tag{1.2}
\]
On the represented common cut carrier, M11/A12 functional calculus gives
\[
J_s(F_g)=g(\widehat H_\Sigma),\qquad
g(\widehat H_\Sigma)^*h(\widehat H_\Sigma)
=(\overline g h)(\widehat H_\Sigma).
\tag{1.3}
\]
All expressions below refer to the same original admitted product/dagger readout in (1.1); no auxiliary vector state or replacement trace is introduced.

## 2. Define a linear functional on energy test functions

For \varphi\in C_c^\infty(\mathbb R), choose \eta\in C_c^\infty(\mathbb R) with \eta=1 on an open neighborhood of \operatorname{supp}\varphi, and define
\[
L(\varphi):=Q(\eta,\varphi).
\tag{2.1}
\]
Because \overline\eta\varphi=\varphi, the Stone product identity (1.3) identifies the product in (2.1) with the original admitted readout of \varphi(\widehat H_\Sigma). If \eta_1,\eta_2\) are two such cutoffs, then
\[
(\overline{\eta_1}-\overline{\eta_2})\varphi=0.
\]
The admitted product/dagger compatibility therefore makes (2.1) independent of the cutoff. Thus L is a well-defined linear functional. It is finite because (1.1) is finite for every pair of admitted compact-energy smearings.

For arbitrary g,h\in C_c^\infty, choose \eta=1 near \operatorname{supp}(\overline g h). Then
\[
\boxed{Q(g,h)=L(\overline g h).}
\tag{2.2}
\]

## 3. Positivity of L from the original M9 pairing

Let \varphi\in C_c^\infty(\mathbb R) be real and nonnegative. Choose \chi\in C_c^\infty(\mathbb R), \chi\geq0, with \chi=1 on an open neighborhood of \operatorname{supp}\varphi. For every \epsilon>0,
\[
g_\epsilon(E):=\sqrt{\varphi(E)+\epsilon\chi(E)^2}
\tag{3.1}
\]
is a smooth compactly supported function: on a neighborhood of \operatorname{supp}\varphi the radicand is strictly positive, and outside that neighborhood \varphi=0 so g_\epsilon=\sqrt\epsilon\,\chi. Therefore
\[
\varphi+\epsilon\chi^2=|g_\epsilon|^2.
\]
Using (2.2) and the positivity of the original M9 pairing,
\[
L(\varphi)+\epsilon L(\chi^2)
=L(|g_\epsilon|^2)
=Q(g_\epsilon,g_\epsilon)\geq0.
\tag{3.2}
\]
The number L(\chi^2) is finite by (1.1). Letting \epsilon\downarrow0 in (3.2) proves
\[
\boxed{L(\varphi)\geq0\quad\text{whenever }\varphi\geq0.}
\tag{3.3}
\]
Thus positivity on squares, which is exactly what the original M9 Gram pairing supplies, extends to positivity on the full nonnegative test-function cone. No assumption that every nonnegative smooth function has a smooth square root is needed.

## 4. Local boundedness and the Radon measure

Fix a compact set K\subset\mathbb R and choose \chi\in C_c^\infty with \chi\geq0 and \chi=1 on a neighborhood of K. For real f\in C_c^\infty supported in K,
\[
-\|f\|_\infty\chi^2\leq f\leq\|f\|_\infty\chi^2.
\]
By positivity (3.3),
\[
|L(f)|\leq \|f\|_\infty L(\chi^2)<\infty.
\tag{4.1}
\]
For complex f, apply the estimate to its real and imaginary parts. Hence L is locally bounded in the uniform norm on every compact support. It extends uniquely to a positive linear functional on C_c(\mathbb R), and the Riesz–Markov representation theorem gives a unique positive Radon measure \nu_\Sigma such that
\[
L(\varphi)=\int_{\mathbb R}\varphi(E)\,d\nu_\Sigma(E),
\qquad \varphi\in C_c(\mathbb R).
\tag{4.2}
\]
For every compact K, choose \chi=1 on K. Then
\[
\nu_\Sigma(K)\leq\int\chi(E)^2\,d\nu_\Sigma(E)
=L(\chi^2)=Q(\chi,\chi)<\infty.
\tag{4.3}
\]
Thus \nu_\Sigma is locally finite. In particular, every bounded energy interval has finite \nu_\Sigma-measure.

Combining (2.2) and (4.2) gives the original LQ-5 compact-smearing identity:
\[
\boxed{
\zeta_L\!\left(\operatorname{cl}_\Sigma(F_g^*F_h)\right)
=Q(g,h)
=\int_{\mathbb R}\overline{g(E)}h(E)\,d\nu_\Sigma(E).
}
\tag{4.4}
\]
This is one common scalar measure generated by the original \zeta_L/\tau_L pairing, not a vector spectral measure \langle\xi,P(\cdot)\xi\rangle and not a D37 probability expectation.

## 5. Exact scope and remaining LQ-5 clauses

The proof above closes the following part, using the already-registered same-original-product/dagger readout of the admitted smearing class:

| LQ-5 component | Ruling |
|---|---|
| M9 original \zeta_L/\tau_L pairing | GLOBAL_PASS — inherited |
| M11 Stone group/generator and functional calculus | GLOBAL_PASS — inherited |
| A12 admitted cylinder naturality | CLOSED — inherited |
| Compact-energy Stone-smearing membership and finite base pairings | GLOBAL_PASS — inherited |
| Positive common scalar Radon measure for the base smearing pairing | **PROVED by §§2–4** |
| Local finiteness \nu_\Sigma(I)<\infty for bounded intervals | **PROVED by (4.3)** |
| Lower support \operatorname{supp}\nu_\Sigma\subseteq[E_{0,\Sigma},\infty) | OPEN |
| Every original compatible insertion word F_g\mathscr M F_h, finite sums/products/adjoints | PARTIAL / OPEN; requires the original admitted word-level closure, not merely the base pair Q(g,h) |
| Identification \nu_\Sigma(B)=\tau_L(1_B(\widehat H_\Sigma)) on Borel spectral projections | Not asserted by the Radon construction alone; this is the E.2 normal-trace/spectral-projection lift |
| Euclidean finite heat trace | Scope-dependent for the claimed Euclidean/thermal sector; requires the same-generator Euclidean cylinder readout and integrability on that declared sector |

The distinction in the last rows is important. The Radon measure (4.2) is constructed directly from the original scalar smearing pairing and is sufficient for the E.1 test-function identity. It does not, by itself, prove that every Borel spectral projection belongs to a full von Neumann algebra carrying \tau_L as a faithful normal semifinite trace. That stronger E.2 identification requires the corresponding normal-trace extension/trace-core receipt.

## 6. The remaining decisive obstruction is now lower support

The source-native finite-genealogy energy envelope gives a context-dependent \(E_{\mathfrak s}\), but the current controlling receipt does not identify its multiplication operator with the same M11 Stone generator on the full original physical carrier, and it does not give a uniform finite \(E_{0,\Sigma}\) across all original physical and typed-residual destinations.

Consequently the current proof does **not** establish
\[
\nu_\Sigma((-\infty,E_{0,\Sigma}))=0.
\]
This is the main remaining LQ-5 spectral obstruction. The minimal direct receipt is a same-source identity showing that the original scalar pairing annihilates every compact-energy test function supported below one uniform finite \(E_{0,\Sigma}\), or an equivalent full-carrier lower-bound/intertwining theorem. A pointwise genealogy-dependent envelope is not enough unless its uniformity and its exact Stone-generator readout are proved.

The compatible-word clause remains independently open at its original quantifier. It must be handled by the original admitted composition/product theorem on the actual LQ-5 word class; no new arbitrary von Neumann-algebra action is imposed merely as an extra axiom.

## 7. Final ruling

**New theorem-level progress:** the original admitted compact-smearing pairing itself defines a positive locally finite Radon measure \nu_\Sigma, and the original LQ-5 test-function identity (4.4) follows. This closes the positive-measure and bounded-energy local-finiteness part of the scalar smearing identity, subject only to the already-registered original product/dagger compatibility of the admitted smearing class.

**Still open:** the uniform lower support; the full original compatible insertion-word finiteness; and, when the E.2/thermal Euclidean conclusion is claimed, the same-original-\tau_L Borel spectral-projection and Euclidean heat-trace readout.

Therefore M12 remains \`PARTIAL / OPEN\`. Do not reopen M9, M10, M11, A12 or admitted smearing. Do not add Weyl-operator identification as an LQ-5 acceptance condition.
