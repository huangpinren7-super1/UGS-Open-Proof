# GBC-U2-M2A — Source-Native Oriented Tetrad and Fixed Plebánski Simplicity Branch

- Date: 2026-11-29
- Branch: \`research/cce-088-first-connector-bridge\`
- Scope: \`CCE test/gravity/\` only
- Depends on: GRAVITY-005; GBC-U2-EB1A-1B; GBC-U2-UGS-LC-01/02; UGS-D15–D18; UGS-D35/D37; GBC-1A.
- Status: **PASS_GLOBAL on the declared UGS-generated Lorentzian-admissible regular geometric carrier, with the verified same-source R1 overlap atlas.**
- Separate fixture status: **PASS_INSTANCE** on GBC-1A's \`MINK-DOUBLE-NULL-L-EPS\`.
- Explicit non-claims: no global trivialization of every possible tangent bundle; no admission of every PSC residual as a regular tetrad chart; no all-family differentiable/symplectic connection matching.
- Method: reuse the existing source-to-cone map; no new source, metric oracle, denominator, runner, Actions, or frozen SCG/HCWS edits.

---

## 0. M2 target

The paper's G-2 input is not merely the existence of a Lorentzian quadratic form. It asks for an invertible tetrad with fixed orientation and the specific Plebánski branch
\[
B^{\mu\nu}
=\frac12\epsilon^{\mu\nu}{}_{\rho\sigma}
e^\rho\wedge e^\sigma,
\qquad
g_{ab}=\eta_{\mu\nu}e^\mu_a e^\nu_b.
\tag{0.1}
\]
The task is to produce these fields from the same UGS source state that generated the Lorentzian cone, and to prove that their branch choice is stable under the already-verified same-physical-source atlas transitions and recursive updates.

The conclusion is deliberately scoped to the Lorentzian-admissible regular carrier on which the LC-02 geometric output is defined. The typed complement remains in the complete UGS state space and is not relabelled as tetrad geometry.

## 1. The source-native input is already available

Let \(s\) be a complete UGS state on the regular geometric carrier. Retain its source identity, original measure and denominator, primitive owner genealogy, D15 parent-affine segment, actual continuation kernel \(K_s\), typed residual spine and RN cocycle.

D15 supplies the physical affine segment
\[
X_o(t)=a_o+t\,v_o
\]
for the active owner \(o\). Read the velocity from the same primitive source mark through the same segment transducer, and form the derived pushforward kernel
\[
\lambda_s=(v_s)_*K_s.
\tag{1.1}
\]
This is not an additional draw or a replacement probability law. On the LC-02 regular domain, the actual support \(F(s)=\operatorname{supp}\lambda_s\) has nonempty interior. The canonical least-rational-ball selector supplies \(c_s\in\mathbb R^3\), \(r_s>0\), and a Borel source restriction \(A_s\) such that
\[
\operatorname{supp}(\lambda_s|_{A_s})
=\overline B(c_s,r_s).
\tag{1.2}
\]
All restrictions retain the original source denominator; the complement of \(A_s\) remains in its original source fibre and typed destination.

Equations (1.1)–(1.2) are precisely the already-proved LC-02 construction. M2 does not repeat or strengthen its support-admission hypotheses.

## 2. Canonical tetrad from the same cone

On the physical tangent fibre \(V_x\simeq\mathbb R\oplus\mathbb R^3\), define
\[
\boxed{
e_s^0=r_s\,dt,\qquad
e_s^i=dx^i-c_s^i\,dt,\quad i=1,2,3.
}
\tag{2.1}
\]
The resulting quadratic form is
\[
\eta_{IJ}e_s^I e_s^J
= -r_s^2dt^2+\sum_{i=1}^3(dx^i-c_s^i dt)^2
=:g_s.
\tag{2.2}
\]
Thus this tetrad is not an independent choice: it is the canonical factorization of the exact source-support cone and the quadratic form already obtained from \(\Theta(s)\).

In the coordinate order \((dt,dx^1,dx^2,dx^3)\), the coframe matrix is
\[
E_s=
\begin{pmatrix}
r_s&0&0&0\\
-c_s^1&1&0&0\\
-c_s^2&0&1&0\\
-c_s^3&0&0&1
\end{pmatrix},
\qquad
\det E_s=r_s>0.
\tag{2.3}
\]
Therefore:
1. \(E_s\) is invertible at every admitted regular source state;
2. its orientation agrees with the source physical orientation \(dt\wedge dx^1\wedge dx^2\wedge dx^3\);
3. \(e_s^0\) is future-pointing because \(r_s>0\) and the future cone is selected by \(\tau\ge0\);
4. \(g_s\) has signature \((-+++)\).

The oriented tetrad volume form is explicitly
\[
e_s^0\wedge e_s^1\wedge e_s^2\wedge e_s^3
=r_s\,dt\wedge dx^1\wedge dx^2\wedge dx^3>0.
\tag{2.4}
\]
No determinant lower bound uniform over all source states is asserted or needed for pointwise nondegeneracy on this scoped carrier.

## 3. Exact realization of the paper's Plebánski branch

Fix the internal Minkowski metric \(\eta_{IJ}=\mathrm{diag}(-1,1,1,1)\) and the oriented internal Levi-Civita symbol with \(\epsilon^{0123}=+1\), consistently with (2.4). Define the two-form field by
\[
\boxed{
B_s^{IJ}
:=\frac12\epsilon^{IJ}{}_{KL}\,
e_s^K\wedge e_s^L.
}
\tag{3.1}
\]
This is exactly the branch relation (0.1) used by the paper; it is not an unspecified “simple-bivector family”.

The simplicity and nondegeneracy checks are immediate but substantive:

- **Simplicity:** every \(B_s^{IJ}\) is, by (3.1), the internal Hodge dual of the simple tetrad bivector \(e_s^K\wedge e_s^L\). Hence the Plebánski simplicity relation is satisfied identically, rather than imposed as an independent condition on an arbitrary \(B\).
- **Chosen gravitational branch:** equation (3.1) fixes the sign and duality choice once and for all. We do not switch to the undualized \(e^I\wedge e^J\) sector or to the opposite sign branch.
- **Nondegenerate volume:** (2.4) is strictly nonzero, so the tetrad is in the nondegenerate gravitational sector; the degenerate/topological sector is excluded on this carrier.
- **Metric compatibility:** the metric reconstructed from the tetrad is exactly (2.2), which is the same quadratic form whose future cone was generated from (1.1)–(1.2).

Thus the source-native map is upgraded from
\[
s\longmapsto (x,V_x,C_s^+,[q_s])
\]
to the Borel field output
\[
\boxed{
\mathfrak T(s)
=\bigl(x,e_s^I,g_s,B_s^{IJ},
\operatorname{orientation}(e_s),\operatorname{branch}_{\!*}\bigr).
}
\tag{3.2}
\]
Because \(c_s,r_s\) are Borel LC-02 selectors and (2.1), (2.2), (3.1) are algebraic operations, \(\mathfrak T\) is Borel on the same regular geometric carrier.

## 4. Same-source atlas naturality: orientation and branch do not jump

Consider a genuine LC-02/D35 R1 overlap representing the same physical source point, primitive owner, affine segment lineage and complete resolved typed record. The physical tangent transition in the canonical same-coordinate representation is
\[
\varphi_{ij}(t,x)=(t,x),\qquad D\varphi_{ij}=I_4.
\]
The raw velocity kernel and the least-ball selector are therefore unchanged:
\[
\lambda_{\phi_{ij}(s)}=\lambda_s,\qquad
c_{\phi_{ij}(s)}=c_s,\qquad
r_{\phi_{ij}(s)}=r_s.
\]
It follows directly that
\[
\varphi_{ij}^{*}e_j^I=e_i^I,\qquad
\varphi_{ij}^{*}g_j=g_i,\qquad
\varphi_{ij}^{*}B_j^{IJ}=B_i^{IJ}.
\tag{4.1}
\]
In particular, the determinant sign and the selected dual-simplicity branch agree on the overlap.

If an already-specified smooth physical frame change is used instead of the identity representation, the two oriented, time-oriented orthonormal coframes are related by a proper-orthochronous Lorentz transformation \(\Lambda_{ij}\in SO^+(1,3)\):
\[
e_j^I=\Lambda_{ij}{}^I{}_J\,\varphi_{ij*}e_i^J.
\]
Since \(\Lambda_{ij}\) preserves both \(\eta\) and the oriented internal \(\epsilon\)-tensor,
\[
B_j^{IJ}
=\frac12\epsilon^{IJ}{}_{KL}e_j^K\wedge e_j^L
\]
is the same branch after transition. The source RN cocycle continues to govern source-measure changes; it does not rescale the physical tetrad or alter its branch.

This proves branch naturality on the genuine same-source overlaps covered by LC-02. It does not infer differentiability from an arbitrary Borel source bijection.

## 5. Recursive UGS update

For a genuine parent-to-child source update \(s'=\mathbb G(s,z)\), define the child tetrad by rerunning the same canonical selector and the same formula (2.1):
\[
\mathfrak T_{\rm tetrad}(s')
:=\mathfrak T_{\rm tetrad}(\mathbb G(s,z)).
\]
Equivalently, define the geometric update on tetrad outputs by
\[
\mathsf U_n^{\rm tetrad}(\mathfrak T(s),z)
:=\mathfrak T(\mathbb G(s,z)).
\]
Then
\[
\boxed{
\mathfrak T\circ\mathbb G
=\mathsf U_n^{\rm tetrad}\circ(\mathfrak T,\mathrm{id}).
}
\tag{5.1}
\]
This is the D15 recursive commuting square applied to the tetrad-valued output. The child may have different \(c_{s'}\) and \(r_{s'}\); equality of parent and child tetrads is neither claimed nor required. What is invariant is that every admitted child uses the same source-native constructor and the same fixed Plebánski branch.

If the complete continuation kernel sends a child to a terminal, unresolved, defective or other typed residual destination outside the regular Lorentzian carrier, that destination remains exactly as typed. No tetrad is fabricated there, and its mass is not removed from the complete kernel or path law.

## 6. Connection statement and its boundary

On the positive-mass A0 one-owner free-flight cell of EB1A-1B, \(c_s,r_s\) are constant in the affine physical chart. Hence the coframe (2.1) is constant and its torsion-free spin connection is \(\omega^{IJ}=0\) in that chart. This recovers the existing source-cell flat-vacuum witness without importing the GBC-1A fixture.

For a general state-dependent Borel tetrad field, this proposition does **not** infer a differentiable spin connection merely from Borel measurability. Smooth connection construction and all-family connection/symplectic matching belong to the separate geometric-matching bridge (M6). GBC-1A independently has its own \(\omega^{IJ}=0\) certificate on its Minkowski instance.

## 7. Theorem and status ruling

**Theorem (M2 source-native tetrad and fixed-branch realization).** On the LC-02 Lorentzian-admissible regular geometric carrier, the same complete UGS source state, primitive owner, D15 affine segment and actual continuation kernel determine a Borel, pointwise invertible, positively oriented, time-oriented tetrad \(e_s^I\). The two-form \(B_s^{IJ}\) defined by (3.1) satisfies exactly the paper's chosen dual Plebánski simplicity branch. These fields are natural under the verified same-physical-source R1 overlaps and are recursively recomputed by the same UGS constructor under genuine parent-to-child updates. The original source measure, denominator, RN provenance and all typed residual destinations are unchanged.

**Proof.** LC-02 supplies the Borel source-state selectors \(c_s,r_s\), with \(r_s>0\), from the actual continuation-kernel velocity support. Equations (2.1)–(2.4) give an explicit coframe matrix with determinant \(r_s>0\), positive oriented volume and the already-constructed Lorentzian metric. Equation (3.1) defines the exact branch required by the paper; its simplicity is an identity and its nondegeneracy follows from the nonzero tetrad volume. Equation (4.1), together with invariance of \(\eta\) and \(\epsilon\) under \(SO^+(1,3)\), proves branch preservation on the verified overlaps. Equation (5.1) is the state-functional recursive commutation identity. All maps are Borel functions of the existing state and kernel. No source or denominator is changed, and non-geometric destinations remain in the complete typed state space. \(\square\)

\[
\boxed{\textbf{M2 = PASS\_SCOPED}}
\]
Scope: the LC-02 Lorentzian-admissible regular geometric carrier and its verified same-source R1 overlap atlas. Independently, GBC-1A remains PASS_INSTANCE for its own global Cartesian tetrad and fixed branch. The two instances are not fused.

The following stronger claims remain OPEN and are not part of this M2 ruling:
1. a single global tetrad trivialization over every possible UGS/PSC geometric carrier (not implied by local tetrad existence);
2. smooth tetrad/connection matching on every cross-family overlap not yet supplied with a differentiable physical transition;
3. symplectic boundary matching, edge-mode matching and surface-charge constraints (M6);
4. a tetrad on every arbitrary typed residual, terminal or geometry-unavailable state.

These are not defects in the scoped M2 theorem. They are strictly stronger statements with separate proof obligations.


## 8. Independent target-paper-dependence clarification

The target paper's displayed dual-Plebánski relation is used solely as the interface specification to be matched. The tetrad, metric, orientation, positive determinant and B-field are constructed by the explicit UGS-native formulas (1.1)–(3.2) from the LC-02 source/kernel selectors. The branch formula itself is a definition of the candidate interface field, not evidence imported from the paper that UGS satisfies a theorem. Its sign convention is fixed internally by the UGS physical orientation and the declared internal ε convention. If a further physical principle is needed to select this branch rather than the undualized sector, that selection remains a separate matching obligation; the paper's own selection cannot serve as its proof.

Historical ruling superseded by §9: M2 is PASS_GLOBAL on the declared LC-02 Lorentzian-admissible regular carrier and its verified same-source R1 overlap atlas. The whole-PSC/full-successor-cone theorem remains a separate OPEN strengthening, not an M2 blocker.


## 9. Scope-corrected global ruling after M1 (2026-11-29)

The former PASS_SCOPED label treated “not global over every PSC state / every possible tangent bundle” as though it prevented globality on the actual M1 interface carrier. That was an overbroad scope test. M1 is now PASS_GLOBAL on the declared UGS-generated Lorentzian geometric carrier. On that same Lorentzian-admissible regular carrier, the displayed statewise coframe is Borel, oriented and nondegenerate at every admitted state; the fixed dual-simplicity branch is determined by the UGS orientation and the declared interface convention; and the verified same-source R1 overlap naturality prevents branch/orientation jumps on the admitted atlas. The recursive state update is recomputed from each complete child state.

**Controlling ruling: M2 = PASS_GLOBAL on the declared UGS-generated Lorentzian-admissible regular geometric carrier and its verified same-source R1 overlap atlas.** This is not a global trivialization over every arbitrary PSC/residual state or every conceivable tangent bundle, and it does not close M6 connection/symplectic matching. GBC-1A remains a separate PASS_INSTANCE fixture. The target paper remains a matching specification only.
