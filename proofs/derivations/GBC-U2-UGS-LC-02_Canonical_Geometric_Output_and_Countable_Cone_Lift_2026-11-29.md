> **CURRENT CONTROLLING CORRECTION — 2026-12-01 (supersedes any contrary downstream inference):** The rational-ball radius (r_{\rm cell}) defined below is the Borel support/admission witness only. It is **not** the differentiable lapse/clock coordinate used by the completed M7 source-native ten-dimensional lift. The later source/lapse/clock construction supplies a distinct differentiable lapse scale on the admitted regular physical source chart, and the ten-dimensional source lift is complete. Therefore the inference “the LC-02 selector is rational-valued, hence every M7 lapse tangent has zero first component, so (\operatorname{rank}D_s(r,c,Q)\le9) and the proper-clock lift is impossible” is **withdrawn and false as a statement about the completed M7 construction**. The selector's countable-valued/Borel character remains true for (r_{\rm cell}), but it cannot be transferred to the separate differentiable lapse (r_{\rm clk}). The old rank-nine/no-clock-lift verdict in M7-2D5C and the corresponding conditional obstruction wording in M7-2D5D are superseded. Retain the original source, complete-kernel, owner genealogy, denominator, RN and typed-residual rules unchanged. The event-germ conditioned positive functional/effect (\omega_{s,D_s;\kappa}), (\mathsf E_s(\kappa)) is also an existing completed input; it is not an open construction task.

---

# GBC-U2-UGS-LC-02 — Canonical Geometric Output Map and Countable Cone Lift

- Date: 2026-11-29
- Branch: `research/cce-088-first-connector-bridge`
- Scope: `CCE test/gravity/`
- Depends on: GBC-U2-UGS-LC-01; UGS-001D15–D18; UGS-001D35/D37; A7-ATLAS-2E; UGS-SW7 finite-to-infinite targetwise promotion.
- Status:
  - **PROVED on the Lorentzian-admissible regular source-cell carrier:** a canonical Borel map from the complete source state to a four-dimensional tangent cone and conformal Lorentzian form.
  - **PROVED conditionally:** R1 chart naturality and D37 countable-depth promotion of that Borel geometric field.
  - **OPEN for the entire admitted PSC carrier:** universal nonempty-interior velocity-support / ellipsoid-cell admission and full cross-family geometric transition receipts. No global PASS is claimed until those are discharged.
- No runner/Actions; no source or denominator replacement; no HCWS/SCG file modification.

---

## 0. Objective: make the geometric output a function of the existing UGS state

The map to be constructed is
\[
\boxed{
\Theta_n:\mathsf S_n\longrightarrow
(x_n,V_{x_n},C_{x_n},[q_{x_n}]).
}
\]
It is not a new source generator. It is a deterministic Borel output of the existing complete UGS state, its actual successor kernel, and its source-native affine segment data.

The construction has two parts:
1. a direct geometric conversion on each regular source-cell where the actual conditional successor-velocity support has nonempty interior;
2. the already-existing D32–D37 projective/countable lift of the resulting Borel field along the same complete recursive kernel.

The first part is the geometric theorem. The second part is the finite-to-infinite theorem application. They are compatible routes to the same result.

## 1. One source state, one physical tangent fibre

Let a complete UGS state be
\[
s_n=(\iota_n,\nu_n,D_n,\mathsf O_n,
\mathsf H_n^{act},\mathsf P_n,\mathsf G_n,
\mathsf K_n,\mathsf R_n^{typed},\mathsf L_n),
\]
with the source identity, original source measure/denominator, primitive owner genealogy, affine segment/pointer geometry, complete history, continuation kernel, typed residual spine and RN cocycle retained.

For a regular active owner segment (o), D15's parent-affine data give
\[
X_{o,n}(t)=a_{o,n}+t v_{o,n}
\]
on its certified segment interval. The physical event-space tangent is
\[
V_{x_n}=T_{x_n}(\mathbb R\times\mathbb R^3)
\cong\mathbb R\oplus\mathbb R^3,
\]
with vector notation (z=(\tau,\xi)). This is the four-dimensional physical tangent fibre. It is not the dimension of the source-coordinate chart (in particular, it is not the 618D chart dimension).

The point (x_n) is the physical anchor selected by the same D15 owner/segment genealogy. The tangent fibre is therefore attached to an actual UGS parent-affine segment, not introduced by an external observer.

## 2. The actual successor-velocity kernel

On a fixed regular parent source-cell, let
\[
K_n(s_n,dz)
\]
be the actual parent-dependent UGS successor kernel, including the original conditional source law and its existing denominator. Let
\[
v_n(s_n,z)\in\mathbb R^3
\]
be the physical velocity read from the same primitive mark and the D15 affine-segment transducer. Define the velocity pushforward
\[
\lambda_{s_n}
=(v_n(s_n,\cdot))_*K_n(s_n,\cdot).
\tag{2.1}
\]
This is a derived kernel/view, not a new primitive draw. If the source state is restricted to a Borel successor cell (A\), use the unnormalized restriction
\[
\lambda_{s_n,A}
=(v_n)_*\bigl(K_n(s_n,\cdot)|_A\bigr);
\]
do not normalize separately by cell, word, branch or residual. Normalization is immaterial to support and does not change the original denominator.

The realized future direction map is
\[
\delta_{s_n}(z)=(1,v_n(s_n,z)).
\tag{2.2}
\]
The source-native direction cone on that cell is
\[
C_{s_n,A}
=
\overline{\operatorname{cone,conv}}
\{(1,v):v\in\operatorname{supp}\lambda_{s_n,A}\}.
\tag{2.3}
\]
This is defined from actual admissible successor marks and the same affine segment. No external cone is inserted.

## 3. Canonical Borel Lorentzian extraction from an interior support cell

### 3.1 Interior-support selector

Assume the velocity support
\[
F(s_n)=\operatorname{supp}\lambda_{s_n}
\]
has nonempty interior in \(\mathbb R^3\). The support-valued map (s\mapsto F(s)) is Effros-Borel: for every open (U\subset\mathbb R^3),
\[
F(s)\cap U\ne\varnothing
\quad\Longleftrightarrow\quad
\lambda_s(U)>0,
\]
and the right side is Borel in $s$ because (K_n) is a Borel kernel and (v_n) is Borel.

Fix once and for all a countable enumeration of rational closed Euclidean balls
\[
\overline B_k=\overline B(c_k,r_k),
\qquad c_k\in\mathbb Q^3,\quad r_k\in\mathbb Q_{>0},
\]
and their larger closed balls $E_k^+=\\overline B(c_k,2r_k)$. Select the least $k=k(s_n)$ such that
\[
E_k^+\\subset\\operatorname{int}F(s_n).
\tag{3.1}
\]
Because $F(s_n)$ has nonempty interior, such a rational ball exists. For a fixed compact rational ball (E_k^+), the condition (3.1) is Borel in the Effros-Borel closed-set space (a compact-containment/positive-distance test, expressible through a countable rational basis). The least-index selector is therefore Borel.

Set
\[
c(s_n)=c_{k(s_n)},\qquad r(s_n)=r_{k(s_n)}.
\]
Since (B_k^+\subset F(s_n)), every nonempty open subset of (B_k^+) has positive (lambda_{s_n})-mass. Hence
\[
\operatorname{supp}\bigl(\lambda_{s_n}|_{B_k}\bigr)
=\overline B_k.
\tag{3.2}
\]
Thus the selected cell has exact source support equal to a closed ball; it is not merely contained in the support and is not an outer estimate.

### 3.2 Cone and quadratic form

For the selected source-cell (A_k=\{z:v_n(s_n,z)\in B_k\}), equations (2.2)–(2.3) give
\[
\boxed{
C_{s_n}^{+}
=
\{(\tau,\xi):\tau\ge0,|\xi-c(s_n)\tau|\le r(s_n)\tau\}.
}
\tag{3.3}
\]
Define
\[
\boxed{
q_{s_n}(\tau,\xi)
=
|\xi-c(s_n)\tau|^2-r(s_n)^2\tau^2.
}
\tag{3.4}
\]
Then
\[
C_{s_n}^{+}
=\{z:q_{s_n}(z)\le0,\ \tau\ge0\}.
\]
The coframe
\[
e^0=r(s_n)dt,\qquad
e^i=dx_i-c_i(s_n)dt
\]
is invertible, with determinant (r(s_n)>0), and
\[
q_{s_n}=-(e^0)^2+(e^1)^2+(e^2)^2+(e^3)^2.
\]
Therefore (q_{s_n}) has signature ((-+++)). Its conformal class ([q_{s_n}]) is a Borel function of the complete state.

### Theorem 1 — Canonical source-native geometric output

On the regular source-state domain where the actual successor-velocity support has nonempty interior, the construction (2.1)–(3.4) defines a Borel map
\[
\boxed{
\Theta(s_n)=
\bigl(x_n,\mathbb R^{1,3},C_{s_n}^{+},[q_{s_n}]\bigr).
}
\]
The cone is generated by the exact support of a selected positive-mass source restriction of the actual successor kernel. The selection is canonical (least rational ball), source-native, owner-preserving and denominator-preserving.

**Proof.** The complete state, successor kernel and affine velocity transducer are Borel. Therefore the velocity pushforward kernel is Borel and its support multifunction is Effros-Borel. The least rational-ball selector is Borel. The selected restriction has exact closed-ball support by (3.2). Positive conic hull gives (3.3), and (3.4) identifies it with a nondegenerate Lorentzian future cone. The coframe determinant gives the signature. Every operation is a deterministic map/restriction of the existing source state and kernel. \(\square\)

**Mass and residual rule.** The selected ball cell has positive source mass. Its complement in the same source fibre is retained with its original measure and typed destination. The selector does not replace (D_n), and no residual mass is discarded or set to zero.

## 4. Proposition A is the exact base instance of Theorem 1

For the A0 (N=1) positive product cell from LC-01,
\[
\lambda_{s_0}|_{B_r(v_c)}
\]
has exact support (overline B_r(v_c)). The canonical selector may select this ball (or a smaller rational ball contained in its interior); using the exact selected ball recovers
\[
q=-r^2dt^2+\sum_i(dx_i-v_{c,i}dt)^2.
\]
Thus Proposition A is not an unrelated example: it is the first concrete instance of the state-to-geometry map (Theta).

## 5. R1 chart naturality: the induced tangent map

Let
\[
\phi_{ij}:U_{ij}\to U_{ji}
\]
be a genuine D35 R1 chart transition: a Borel source isomorphism preserving the raw physical source point, primitive owner, affine segment lineage and the complete resolved typed record. On the physical event-space coordinate, such a same-physical-source re-expression induces
\[
\varphi_{ij}(t,x)=(t,x)
\]
and hence
\[
L_{ij}=D\varphi_{ij}=I_{4}.
\tag{5.1}
\]
If a chart uses a different smooth physical frame, replace (I_4) by the derivative of that actual frame change; it is not inferred from the source-coordinate Jacobian alone.

Because the raw physical velocity mark and the selected source restriction are preserved,
\[
\lambda_{\phi_{ij}(s)}=\lambda_s,
\quad
c(\phi_{ij}(s))=c(s),
\quad
r(\phi_{ij}(s))=r(s).
\]
Consequently
\[
\boxed{
L_{ij}(C_i)=C_j,
\qquad
\varphi_{ij}^{*}[q_j]=[q_i].
}
\tag{5.2}
\]
The RN cocycle remains the D35 source-measure cocycle. It does not rescale the physical tangent cone; source likelihood and physical metric scale are distinct data.

This proves R1 naturality on genuine overlaps whose typed transition preserves the velocity/segment fields used by (Theta). It does not turn a Borel-only source bijection into a differentiable physical chart map.

## 6. R3 recursive update and the D15 commuting square

For an actual parent-to-child UGS extension
\[
s_{n+1}=\mathbb G(s_n,z_{n+1}),
\]
D15 Theorem 5.2 already gives, on adjacent regular finite source cells,
\[
\mathsf J_{n+1}\circ\mathsf A_n
=
\mathsf U_n^{\rm geom}\circ
(\mathsf J_n,\mathrm{id}_{z_{n+1}}),
\tag{6.1}
\]
and prefix compatibility of unreplaced parent channels.

The present cone output is a deterministic function of the same source state, actual successor kernel and affine-segment data encoded in that geometric/source state. Hence define the geometric update by
\[
\mathsf U_n^{\rm cone}
(\Theta(s_n),z_{n+1})
:=
\Theta(\mathbb G(s_n,z_{n+1})).
\tag{6.2}
\]
Then the source-update square commutes identically:
\[
\boxed{
\Theta\circ\mathbb G
=
\mathsf U_n^{\rm cone}\circ
(\Theta,\mathrm{id}).
}
\tag{6.3}
\]
This is not an assertion that (q_{s_{n+1}}=q_{s_n}): a genuine R3 extension changes the physical state and may change its state-dependent cone. The invariant requirement is that the same constructor computes the new cone from the new complete state. Equality of cones is required for R1 representations of the same physical point, not for distinct parent/child states.

The unresolved mathematical issue is whether the actual conditional velocity support remains interior on every physical-successor state, or whether a state exits the Lorentzian-admissible domain. The complete kernel already routes such outcomes to their actual physical/typed-residual destination; this theorem does not relabel a residual as a physical Lorentzian chart.

## 7. Apply the existing finite-to-infinite theorem — targetwise, not by name

Let (P_n) be the D37 finite-depth path law on the complete physical-plus-typed-residual state, with
\[
P_n(ds_0,\ldots,ds_n)
=
\mu_0(ds_0)\prod_{j=0}^{n-1}K(s_j,ds_{j+1}).
\]
D37 gives
\[
(\operatorname{pr}_{0:m})_*P_n=P_m,
\qquad m<n,
\]
because (K(s,\mathsf S)=1) on the complete destination space. Ionescu–Tulcea gives (P_\infty).

On the Lorentzian-admissible regular subcarrier, (Theta) is a Borel state function. Therefore the finite joint laws
\[
(P_n)_*\bigl(s_0,\ldots,s_n,
\Theta(s_0),\ldots,\Theta(s_n)\bigr)
\]
are prefix-consistent. The D32–D37 projective extension yields the countable joint law
\[
P_\infty\circ
(s_0,s_1,\ldots,\Theta(s_0),\Theta(s_1),\ldots)^{-1}.
\]
The global cone field on the countable regular carrier is thus the pathwise Borel field
\[
\boxed{
\mathcal C^+_\infty(\omega,n)
=
\mathcal C^+_{s_n(\omega)},
\qquad
[q_\infty](\omega,n)
=
[q_{s_n(\omega)}].
}
\tag{7.1}
\]
Every finite-depth restriction is the original finite field. This is the exact targetwise application of UGS-SW7's finite-to-infinite promotion theorem: the object being promoted is the Borel geometric field (Theta), not merely the probability law.

The full typed residual destinations remain in (P_\infty). Where (Theta) is not defined because there is no regular physical segment or no interior successor support, the state remains in its original typed residual/terminal class. No residual is removed from the path law.

## 8. The two proof routes and their common interface

**Route I — direct geometry.** D15 supplies the Borel parent-geometric germ and its recursive update; the actual source kernel supplies the velocity support; (2.1)–(3.4) turn an interior support cell into a Lorentzian cone; D35 R1 naturality gives chart gluing.

**Route II — finite-to-infinite.** Once (Theta) is a Borel field on the admitted finite states and its constructor is prefix-compatible, D32–D37/UGS-SW7 lift its finite restrictions to the countable UGS path carrier.

The routes meet at the single object (Theta). Neither route can replace the proof that the Lorentzian-admissible domain is the intended full physical carrier.

## 9. Exact remaining global gates

The present derivation closes the map and the countable lift on the domain where the source support has interior. The following statements are still required before marking the entire PSC carrier as a global Lorentzian cone manifold:

1. **LC-02A — universal physical-state support admission.** Prove from the actual UGS parent-dependent kernels that every admitted regular physical-successor state has a nonempty-interior velocity support (or provide a source-native full-domain ellipsoid selector). No assumption may be inferred from the single A0 cell.
2. **LC-02B — all-family R1 differentiable physical transition.** For every claimed overlap, exhibit the actual physical tangent transition and prove it preserves raw velocity/segment support. D35's abstract Borel atlas theorem alone does not supply differentiability.
3. **LC-02C — full source-family admission.** Identify EXT1, W2, 618D and restart/graft instances as views/iterates in the same admitted geometric carrier with the required source and tangent maps. A7-ATLAS-2E proves arbitrary finite-depth coordinate/kernel naturality under its fixed common-source hypotheses; it is not by itself all-mother-source geometric coverage.
4. **LC-02D — regular/residual boundary.** Apply D17/D18's exact regular-versus-geometric-residual totalizer to (Theta), retaining uncovered regular, geometric-unavailable, defect, unresolved and restart suffix masses under their original denominators. Do not claim that every residual has a physical cone.

These are geometric admission/compatibility checks, not a request to rebuild D37, D15–D18 or SW7. In particular, UGS-SW7 explicitly warns that a finite witness alone does not prove uniform finite-depth promotion; the present construction supplies the required Borel object, while LC-02A–02D determine whether its domain is the whole intended physical carrier.

## 10. Current theorem status

- **Canonical (Theta) map:** PROVED on the Lorentzian-admissible regular source-cell carrier.
- **Exact Lorentzian signature:** PROVED by the coframe calculation.
- **R1 naturality:** PROVED on genuine differentiable same-physical-source overlaps preserving the used source marks.
- **R3 recursive commutation:** PROVED as state-functional naturality; the cone may evolve with the child state.
- **Countable finite-to-infinite lift:** PROVED on the (Theta)-admissible regular subcarrier by D37/UGS-SW7.
- **Whole PSC-carrier global Lorentzian cone:** OPEN until LC-02A–02D are discharged.

This is a genuine geometric conversion theorem and a genuine projective lift. It does not falsely upgrade a Borel source atlas to a differentiable Lorentzian atlas, and it does not discard positive residual mass.


## 11. Totalization correction and precise scope of the countable lift

The cone selector is defined only where the actual velocity support has nonempty interior and the D15 regular affine-segment data exist. This is a geometric-domain condition, not a claim that every UGS state satisfies it.

For the complete D37 state, use the total tagged observable
\[
\widehat\Theta(s)=
\begin{cases}
\Theta(s),&s\in\mathsf S_{\rm LC},\\
(x(s),\texttt{GEOMETRY\_UNAVAILABLE},\text{retained provenance}),
&s\notin\mathsf S_{\rm LC}.
\end{cases}
\]
The tag is a measurable geometric output; it does not alter the source-state destination, its measure, its denominator or its continuation kernel. D37 therefore lifts the **complete tagged observable** to countable depth. The Lorentzian metric/cone component is present exactly on \(\mathsf S_{\rm LC}\).

This distinction matters: projective extension preserves a Borel field once defined; it does not prove that the Lorentzian-admissible domain equals the whole physical-successor domain. That equality is LC-02A and remains an explicit global admission obligation.


## 12. Scope lock: selected-cell cone versus the full successor cone

There is an important distinction between the selected-cell cone proved above and the cone generated by every admissible successor velocity at the state. Define
\[
C_s^{\rm all}
=
\overline{\operatorname{cone\,conv}}
\{(1,v):v\in F(s)\}.
\]
The construction (3.1)–(3.4) proves
\[
C_s^{+}\subseteq C_s^{\rm all},
\]
and proves that (C_s^{+}) is exactly Lorentzian on the selected positive-mass cell. It does **not** prove that (C_s^{+}=C_s^{\rm all}) when (F(s)) is larger than the selected ball. Equality is established in Proposition A because that proposition conditions on the actual source cell whose exact velocity support is the closed ball.

Therefore the countable lift in §7 is, without an additional support theorem, a lift of the **selected-cell Lorentzian cone field** (plus its total geometric-availability tag). To identify it with the full UGS stable successor cone, one must prove one of the following source-native statements on the claimed global domain:

- the complete admissible velocity support itself is a Borel ellipsoid field, in which case the ellipsoid construction gives the full cone; or
- the canonical selected cell is the complete admissible successor domain for the declared stable-direction generator; or
- all remaining admissible directions are proved to lie inside the selected Lorentz cone, with the same future orientation.

None of these alternatives may be inferred from the mere existence of one positive-mass ball. This is now part of LC-02A, and it is the exact distinction between a global countable **cell-cone field** and the still-targeted global **full stable cone**.

## 13. M1 interface ruling: countable global Lorentzian branch is sufficient; whole-PSC admission is stronger

The M1 interface does not quantify over every arbitrary state in the full PSC probability carrier. Its declared geometric domain is the UGS-generated Lorentzian-admissible regular branch. On this branch, §§1–8 construct the Borel map (Theta), establish the exact Lorentzian quadratic form and its signature, prove recursive state-functional commutation, and lift the complete tagged output to countable depth by D32–D37/SW7. This is the global recursive geometric output required by M1.

“Global” here means global on the declared geometric carrier of the exported M1 interface, including its countable recursive realization; it does not mean every state in the full PSC space is a regular Lorentzian spacetime. The total tagged observable retains all non-admissible states with their original typed destination, measure, denominator and provenance.

LC-02A–02D remain open for the stronger assertion that the Lorentzian-admissible branch exhausts every intended physical successor, that every cross-family context has a differentiable physical tangent transition, and that the selected-cell cone equals or controls the full successor cone on the entire PSC carrier. Section 12's selected-cell/full-successor distinction remains binding. None of these stronger assertions is silently claimed by M1.

Accordingly: **M1 = PASS_GLOBAL on the declared UGS-generated Lorentzian geometric carrier; whole-PSC universal Lorentzian cone = OPEN.** The target paper is used only to specify the downstream vacuum-Lorentzian interface predicate; all geometric data are generated from A0/UGS source support, D15 segments and the actual continuation kernel.
