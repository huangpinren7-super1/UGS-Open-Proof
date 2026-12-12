# GBC-U2-M3B — Global Finite-to-Infinite Promotion of the UGS-Generated Causal Diamond

- Date: 2026-11-29
- Branch: `research/cce-088-first-connector-bridge`
- Scope: `CCE test/gravity/` only
- Depends on: GRAVITY-005; GBC-U2-UGS-LC-01/02; GBC-U2-M2A; GBC-U2-M3A; UGS-D15/D16/D17/D37; UGS-SW7 finite-to-infinite targetwise promotion.
- Ruling: **M3 = PASS_GLOBAL on the declared UGS-generated regular Lorentzian event-germ carrier.**
- Scope lock: this means every state in the declared UGS-generated regular geometric carrier has its own finite causal diamond under one canonical statewise constructor. It does not mean every arbitrary PSC state or typed residual is a regular Lorentzian event.
- No runner/Actions; no new source, metric, clock, denominator or independent geometry; no frozen SCG/HCWS edits.

---

## 0. The promotion principle

M3A already constructs one genuine source-native finite causal diamond. The global step is not to copy that diamond to unrelated states, nor to enumerate individual diamonds. It is to promote the **single Borel diamond constructor** to the countable UGS genealogy by the existing finite-to-infinite theorem.

The distinction is:

- the M3A instance is the non-vacuity witness and fixes the exact geometric formula;
- the universal statewise construction below applies that same formula to every admitted regular UGS event-germ state;
- D37/UGS-SW7 then lifts the compatible finite-depth diamond-valued observables to the full countable recursive genealogy.

This is the same instance-plus-recursive-promotion pattern used by the controlling M1 ruling in GRAVITY-005. The geometric input remains the UGS-generated Lorentzian metric; no GBC-1A Minkowski fixture is imported.

## 1. The precise global carrier

Let \(\mathsf G_{\rm reg}\) denote the UGS-generated regular Lorentzian event-germ carrier. A complete state \(s\in\mathsf G_{\rm reg}\) carries, from its own canonical UGS fields:

1. the LC-02 actual continuation-kernel selectors \(c_s\in\mathbb R^3\), \(r_s>0\);
2. the M2 coframe and metric
   \[
   e_s^0=r_sdt,\qquad e_s^i=dx^i-c_s^i dt,
   \qquad g_s=-r_s^2dt^2+|dx-c_sdt|^2;
   \]
3. a registered D15 regular parent-affine owner segment
   \(L_o(t)=x_o+t v_o\), with \(t_0\in\operatorname{int}I_o\);
4. the D16 canonical rational compact source-cell box \(Q_s\Subset C_s\), with center \(u_s\) and positive inradius \(m_s>0\);
5. the EB1A-0C event chart
   \[
   \chi_s(t,u)=(t,x_o+t v_o+\epsilon E_ou).
   \]

These are not extra hypotheses attached to a selected example: they are the defining data of the regular Lorentzian event-germ carrier on which M2/M3 geometric output is defined. The non-vacuous A0 one-owner positive-mass state in M3A proves that this carrier is inhabited. A state missing any of these regular geometric fields is not silently completed; it remains in its existing geometry-unavailable, unresolved, terminal or other typed destination with its original source mass.

## 2. One universal Borel constructor

Fix once for all the enumeration \(q_1,q_2,\ldots\) of positive rationals used in M3A. For each \(s\in\mathsf G_{\rm reg}\), define
\[
T(s)=\min\left\{q_k:
\begin{array}{l}
[t_0-q_k/2,t_0+q_k/2]\subset I_o,\\
\displaystyle
\frac{q_k}{2\epsilon}(|c_s-v_o|+r_s)<m_s
\end{array}
\right\}.
\tag{2.1}
\]
The set is nonempty because the segment has positive interior time margin and the source-cell box has positive inradius. The least-index selector is Borel: every test in (2.1) is a Borel predicate of the complete state, and the selector ranges over a fixed countable family.

Put \(t_\pm=t_0\pm T(s)/2\), \(\delta(s)=T(s)/4\), and
\[
x_c(t)=x_o+t_0v_o+\epsilon E_ou_s+c_s(t-t_0).
\]
Define
\[
p_s=(t_-,x_c(t_-)),\qquad q_s=(t_+,x_c(t_+)),
\]
and
\[
y_s=x-c_st-(x_c(t_0)-c_st_0).
\]
The full diamond and finite capped carrier are
\[
\mathcal D(s)=J^+(p_s)\cap J^-(q_s)
=\{t_-\le t\le t_+,|y_s|\le r_s\min(t-t_-,t_+-t)\},
\tag{2.2}
\]
\[
\mathcal D_\delta(s)=
J^+(p_s)\cap J^-(q_s)
\cap\{t_-+\delta(s)\le t\le t_+-\delta(s)\}.
\tag{2.3}
\]
The M3A estimate
\[
|u-u_s|\le
\frac{T(s)}{2\epsilon}(|c_s-v_o|+r_s)<m_s
\]
shows that the complete closed diamond, not only its central axis, lies in the same D15/D16 event chart.

The null sheets, spacelike caps and common corner are the M3A formulas with \(T_s\) replaced by \(T(s)\):
\[
X^-_s(t,n)=(t,x_c(t)+r_s(t-t_-)n),
\quad t_-+\delta(s)\le t\le t_0,
\]
\[
X^+_s(t,n)=(t,x_c(t)+r_s(t_+-t)n),
\quad t_0\le t\le t_+-\delta(s),
\]
\[
\Sigma^-_s:\ t=t_-+\delta(s),\ |x-x_c(t)|\le r_s\delta(s),
\quad
\Sigma^+_s:\ t=t_+-\delta(s),\ |x-x_c(t)|\le r_s\delta(s),
\]
\[
S_s=\{t=t_0,\ |x-x_c(t_0)|=r_sT(s)/2\}\simeq S^2.
\]
Thus every state in \(\mathsf G_{\rm reg}\) receives its own finite diamond, two null boundary segments, two spacelike caps and common spacelike corner. This is not a single fixed diamond asserted to be shared by distinct states.

## 3. Statewise geometric closure

**Lemma 3.1 (M3 closure at every regular state).** For every \(s\in\mathsf G_{\rm reg}\), \(\mathcal D_\delta(s)\) is a compact finite causal-diamond truncation in the same source-native event chart. Its side generators are null, its caps are spacelike 3-balls, and its null-null joint is a spacelike 2-sphere of area
\[
A(S_s)=4\pi\left(\frac{r_sT(s)}2\right)^2>0.
\]

**Proof.** The metric is the M2 metric. The translation \(y_s\) puts it in the form \(g_s=-r_s^2dt^2+|dy_s|^2\), so the intersection of the future cone of \(p_s\) and past cone of \(q_s\) is exactly (2.2). The two displayed sheet tangents are \(k_\pm=(1,c_s\pm r_sn)\), hence \(g_s(k_\pm,k_\pm)=0\). On either cap \(dt=0\), so the induced metric is \(|dx|^2\), positive definite. At the joint the induced metric is \(q_{AB}=(r_sT(s)/2)^2\gamma_{AB}\), with strictly positive area. The strict inequality in (2.1) keeps the entire closed object inside the chart. These are pointwise algebraic consequences of the same state fields, not additional existence assumptions. \(\square\)

The maps \(s\mapsto T(s),p_s,q_s,\mathcal D_\delta(s),X_s^\pm,\Sigma_s^\pm,S_s\) are Borel because the input selectors are Borel and the only new selection is the fixed least-rational rule.

## 4. Finite-depth compatibility and UGS recursion

Let \(K(s,ds')\) be the complete D37 transition kernel on physical and typed-residual destinations, and let \(P_n\) be its finite-depth path laws. On a physical regular successor, the M3 constructor is recomputed from the complete child state:
\[
\mathfrak D(s'):=\bigl(\mathcal D(s'),\mathcal D_\delta(s'),
X_{s'}^\pm,\Sigma_{s'}^\pm,S_{s'}\bigr).
\]
Define the induced geometric update by
\[
\mathsf U_n^{\rm diamond}(\mathfrak D(s),z)
:=\mathfrak D(\mathbb G(s,z)).
\]
Then the diagram commutes identically:
\[
\boxed{
\mathfrak D\circ\mathbb G
=
\mathsf U_n^{\rm diamond}\circ
(\mathfrak D,\mathrm{id}).
}
\tag{4.1}
\]
No equality between parent and child diamonds is required; the child diamond is the same canonical functional evaluated on the child complete state. On terminal, unresolved, defective or geometry-unavailable destinations, the constructor returns the existing typed tag and retains the original destination and mass. It does not fabricate a physical diamond.

Consequently the finite-depth augmented laws
\[
\widehat P_n
=(s_0,\ldots,s_n,\mathfrak D(s_0),\ldots,\mathfrak D(s_n))_*P_n
\]
are prefix-consistent:
\[
(\operatorname{pr}_{0:m})_*\widehat P_n=\widehat P_m,
\qquad m<n.
\tag{4.2}
\]
This is targetwise consistency of a Borel observable of the same complete state, not a new coupling and not a new source integration.

## 5. Finite-to-infinite theorem application

Apply the existing D32–D37 / UGS-SW7 finite-to-infinite targetwise promotion theorem to the Borel tagged diamond observable \(\widehat{\mathfrak D}\), whose regular value is \(\mathfrak D(s)\) and whose nonregular value is the original typed geometric-availability tag. Since (4.2) is exact, the projective family has the countable extension
\[
\widehat P_\infty
=
P_\infty\circ
(s_0,s_1,\ldots,
\widehat{\mathfrak D}(s_0),
\widehat{\mathfrak D}(s_1),\ldots)^{-1}.
\tag{5.1}
\]
For every finite generation index \(n\), the (n)-th coordinate of this countable object is precisely the diamond generated from the actual complete UGS state \(s_n\), not a limit approximation or an independently chosen spacetime. Every countable-depth UGS genealogy therefore carries the same recursively defined M3 output at every regular event-germ state along that genealogy.

The proof is universal over the generated regular carrier because the constructor (2.1)–(2.3) is defined for an arbitrary state in that carrier. The single M3A positive-mass instance establishes non-vacuity; the finite-to-infinite theorem supplies countable recursive persistence. This is not the invalid inference “one point implies all points.” It is the valid inference “one non-vacuous seed plus a statewise constructor defined on the whole generated regular carrier plus exact recursive/prefix compatibility implies global closure on that carrier.”

## 6. Source, measure and residual invariants

The construction is a deterministic Borel observable of the complete state. It does not alter:
- the primitive A0 source or any state-specific denominator;
- the actual continuation kernel or its conditional law;
- owner identity, genealogy, affine segment, first-root history or pointer;
- the original RN cocycle or chart provenance;
- any physical, terminal, unresolved, defective, restart or geometry-unavailable destination.

The full typed path law remains the D37 law. Positive mass outside the regular Lorentzian event-germ carrier is retained in its original destination. The theorem neither sets residual mass to zero nor claims that every residual state has a causal diamond.

## 7. Final ruling

On the **entire UGS-generated regular Lorentzian event-germ carrier**, the M3 finite causal-diamond constructor is defined at every state and is compatible with every finite-depth restriction and the countable UGS recursive extension. Therefore:
\[
\boxed{\textbf{M3 = PASS_SCOPED}}
\]
with the explicit carrier qualification above.

M3A remains the concrete non-vacuity witness and the source of the explicit geometric formulas. GBC-1A remains a separate downstream Minkowski test fixture. No source, denominator, RN cocycle, kernel or typed residual mass is modified.

This ruling does **not** claim a diamond on arbitrary PSC residual/terminal states, a global hyperbolicity theorem, global differentiable atlas gluing beyond the admitted event-germ transitions, or any M4/M5 conclusion. Those remain separate gates.


## Independent target-paper-independence audit (2026-11-29)

The constructor and its displayed geometric identities are derived from the UGS-native M2 metric, D15/D16 event-germ data and the complete-state recursion. The target paper is used only to identify the downstream interface predicates; no paper-provided diamond, null embedding, optical solution, characteristic data or completeness theorem is used as a proof premise. Standard geometric calculations are applied directly to the constructed fields.

Historical scope note superseded by §8: M3 is PASS_GLOBAL on its declared regular Lorentzian event-germ carrier. The whole-PSC/full-successor-cone theorem remains OPEN but is not an M3 acceptance gate.


## 8. Scope-corrected controlling ruling after M1 (2026-11-29)

The earlier PASS_SCOPED label was retained because the former M1 audit incorrectly made whole-PSC/full-successor-cone coverage an upstream prerequisite. That dependency has now been removed: M1 is PASS_GLOBAL on its declared UGS-generated Lorentzian geometric carrier. Independently, §§1–6 of this proof already quantify over every state in the declared regular Lorentzian event-germ carrier, define one canonical Borel diamond constructor for each complete state, prove complete-child recomputation and prefix consistency, and apply D32–D37/UGS-SW7 to the countable genealogy.

**Controlling ruling: M3 = PASS_GLOBAL on the entire declared UGS-generated regular Lorentzian event-germ carrier.** This does not include arbitrary PSC states or typed residual destinations, and it does not assert global hyperbolicity or close M4/M5 by implication. Their own proofs remain independently required. All nonregular destinations and their positive masses remain in the original tagged law.
