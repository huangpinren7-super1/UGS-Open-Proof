# GBC-U2-M3A — Source-Native Finite Causal Diamond on the UGS Lorentzian Carrier

- Date: 2026-11-29
- Branch: `research/cce-088-first-connector-bridge`
- Scope: `CCE test/gravity/` only
- Depends on: GBC-U2-UGS-LC-02; GBC-U2-M2A; UGS-001D15 (PG-3C); UGS-001D16 (PG-3D); GBC-U2-EB1A-0C §2; D37 complete recursive state.
- Ruling: **M3 = PASS_SCOPED_INSTANCE** on the same UGS source state and its registered regular D15/D16 event-germ chart.
- No GBC-1A Minkowski data are imported. No second source, external metric, or independent tetrad is introduced.
- Scope exclusions: not a theorem that every UGS state admits a finite diamond; not an all-M-base/restart/all-residual atlas; not a general global hyperbolicity theorem.

---

## 0. Target and construction principle

M3 asks for a finite causal diamond generated inside the same UGS Lorentzian geometry used for M1 and M2. The construction must therefore use, on one complete state \(s\), the already established objects:
\[
s\mapsto
\bigl(K_s,\ v_s,\ c_s,\ r_s,\ e_s,\ g_s\bigr),
\]
together with its D15 parent-affine owner segment and D16 chart-carried regular source-cell patch.

The M2 coframe and metric are reused without modification:
\[
e_s^0=r_sdt,\qquad e_s^i=dx^i-c_s^i dt,
\]
\[
g_s=-(e_s^0)^2+\sum_i(e_s^i)^2
=-r_s^2dt^2+|dx-c_sdt|^2.
\tag{0.1}
\]
The future orientation is the one already selected by \(\tau=dt>0\). The construction below chooses two timelike-separated events on the central line of this exact cone and takes their chronological diamond. It does not use the Minkowski fixture's parameters \(L,\delta\), its Cartesian coordinates, or its boundary data.

## 1. The same source state supplies the event chart and its spatial carrier

Fix one complete UGS state \(s\) in the intersection of:
1. the LC-02 Lorentzian-admissible regular carrier, where \(c_s\in\mathbb R^3\) and \(r_s>0\) are the Borel selectors from the actual continuation-kernel velocity support;
2. a registered D15 regular parent-affine owner-segment stratum, with owner \(o\), segment
   \[
   L_o(t)=x_o+t\,v_o,\qquad t\in I_o,
   \tag{1.1}
   \]
   and anchor time \(t_0\in\operatorname{int}I_o\);
3. a D16 chart-carried regular source-cell with canonical rational compact box
   \[
   Q_s=\prod_{j=1}^3[a_j,b_j]\Subset C_s\subset\mathbb R^3.
   \tag{1.2}
   \]

All entries in (0.1)–(1.2) are views/selectors of the same complete source state, primitive owner genealogy, actual continuation kernel, segment lineage and source-cell provenance. The D15/EB1A-0C event chart is
\[
\chi_s(t,u)=
\bigl(t,\ x_o+t v_o+\epsilon E_o u\bigr),
\qquad t\in I_o,\ u\in C_s,
\tag{1.3}
\]
where \(E_o\) is the registered orthogonal parent-geometric frame, or the fixed ambient orthogonal frame when no parent frame is registered. This is a chart on the physical event-germ carrier; it is not the unfinished projective Hilbert embedding \(\iota_{\rm ev}\).

Let \(u_s\) be the center of \(Q_s\), and let
\[
m_s=\frac12\min_j(b_j-a_j)>0
\tag{1.4}
\]
be its Euclidean inradius. The entire closed ball \(\overline B(u_s,m_s)\) is contained in \(Q_s\), hence in the registered source-cell chart.

The chart's owner velocity \(v_o\) need not equal the cone-center velocity \(c_s\). We do not assume that it does. We instead choose the diamond small enough that its central line, which is determined by \(c_s\), remains inside the same D16 source-cell chart.


### 1.1 Non-vacuity: one already registered common source cell

The joint carrier in §1 is nonempty; it is not a formal intersection of unrelated existence statements. Use the original A0 \(N=1\) positive product source cell from LC-01 Proposition A. On this cell the actual source density is strictly positive on a product neighbourhood, the velocity support contains the exact positive-radius ball used by LC-02 §4, and the one-particle history is a genuine one-owner collision-free affine segment. Thus the LC-02 \(c_s,r_s\) selectors and the D15 owner/segment data are read from the same complete source state and same original A0 denominator.

The spatial position factor of that same product cell has nonempty interior. D15 therefore supplies its parent-geometric spatial germ, D16's fixed rational-box selector supplies \(Q_s\Subset C_s\), and EB1A-0C §2 adjoins the actual segment parameter to form exactly the event chart (1.3). This is the same source-cell/event-germ route, not a splice of the A0 cone with the independent GBC-1A Minkowski diamond. The positive-mass complement of the selected cone/patch cell remains in the original A0 source measure. On the A0 positive product neighbourhood, if \(f_0\ge c_0>0\), the selected position box and velocity ball have the explicit lower bound
\[
\nu_{\rm A0}(Q_s\times B(c_s,r_s))
\ \ge\
\frac{\mu c_0\,\epsilon^3|Q_s|\,(4\pi r_s^3/3)}
{\mathcal Z_\epsilon(\varnothing)}
>0,
\]
with the same original A0 partition denominator. This verifies that the joint geometric carrier is represented by a positive-mass source cell, not only by a nonempty formal chart.


## 2. A canonical positive time width from the same chart

Let \((q_k)_{k\ge1}\) be one fixed enumeration of the positive rational numbers. Choose the least \(k=k(s)\) for which \(T_s=q_k\) satisfies both
\[
[t_0-T_s/2,\ t_0+T_s/2]\subset I_o
\tag{2.1}
\]
and
\[
\frac{T_s}{2\epsilon}
\bigl(|c_s-v_o|+r_s\bigr)<m_s.
\tag{2.2}
\]
Such a rational \(T_s>0\) exists: \(t_0\) is an interior point of \(I_o\), \(m_s>0\), \(\epsilon>0\), and \(c_s,v_o,r_s\) are finite with \(r_s>0\). The least-index rule makes \(T_s\) a deterministic Borel function of the complete state. Define
\[
t_-=t_0-T_s/2,\qquad
t_+=t_0+T_s/2,\qquad
\delta_s=T_s/4.
\tag{2.3}
\]
This is a finite, strictly positive time slab, chosen from the actual segment interval and actual source-cell margin, not an externally prescribed spacetime scale.

Set the diamond's central event at
\[
z_0=(t_0,x_0),\qquad
x_0=x_o+t_0v_o+\epsilon E_ou_s,
\tag{2.4}
\]
and its central line
\[
x_c(t)=x_0+c_s(t-t_0).
\tag{2.5}
\]
The line (2.5) is the central timelike axis of the source-generated cone. It is a derived geometric reference line, not a claim that a single owner has velocity \(c_s\).

For \(t\in[t_-,t_+]\), its event-chart coordinate is
\[
u_c(t)
=u_s+\epsilon^{-1}E_o^{-1}(c_s-v_o)(t-t_0).
\tag{2.6}
\]
Since \(E_o\) is orthogonal,
\[
|u_c(t)-u_s|
\le \frac{T_s}{2\epsilon}|c_s-v_o|.
\]
The largest spatial radius of the causal diamond is \(r_sT_s/2\). Thus (2.2) gives
\[
|u-u_s|
\le |u_c(t)-u_s|+\epsilon^{-1}r_sT_s/2
<m_s
\tag{2.7}
\]
for every event in the closed diamond. Consequently the entire diamond lies inside the one D15/D16 event chart (1.3), not merely in an abstract tangent fibre.

## 3. Endpoints and exact finite causal diamond

Define the two endpoint events by
\[
p_s=(t_-,x_c(t_-)),\qquad
q_s=(t_+,x_c(t_+)).
\tag{3.1}
\]
They are timelike separated in the M2 metric. Indeed, along the central line,
\[
(dx-c_sdt)=0,\qquad
g_s(\dot x_c,\dot x_c)=-r_s^2<0,
\]
and \(t_+-t_-=T_s>0\).

Introduce the translated spatial coordinate
\[
y=x-c_st-(x_0-c_st_0).
\tag{3.2}
\]
Then
\[
g_s=-r_s^2dt^2+|dy|^2.
\tag{3.3}
\]
The exact closed causal diamond between \(p_s\) and \(q_s\) is
\[
\boxed{
\overline{\mathcal D}_s
=
\left\{(t,x):
t_-\le t\le t_+,\quad
|y|\le r_s\min(t-t_-,\,t_+-t)
\right\}.
}
\tag{3.4}
\]
Equivalently,
\[
\overline{\mathcal D}_s
=J^+(p_s)\cap J^-(q_s)
\tag{3.5}
\]
inside the registered event chart. Its chronological interior is obtained by making the time and radial inequalities strict.

The finite boundary carrier with the two spacelike truncation faces is exactly
\[
\boxed{
\overline{\mathcal D}^{\,\delta}_s
=
J^+(p_s)\cap J^-(q_s)
\cap\{t_-+\delta_s\le t\le t_+-\delta_s\}.
}
\tag{3.6}
\]
Thus the full causal diamond is the parent region, while the M3 finite carrier is its closed interior time-slab truncation. The finite boundary carrier used for M3 is the truncated diamond \(\overline{\mathcal D}^{\,\delta}_s\); the full causal diamond is retained as the parent region, while the two caps are the actual truncation faces.

**Why (3.4) is exactly the causal diamond.** By (3.3), a future-directed causal displacement from \(p_s\) satisfies
\[
t\ge t_-,\qquad |y|\le r_s(t-t_-).
\]
A past-directed causal displacement to \(q_s\) satisfies
\[
t\le t_+,\qquad |y|\le r_s(t_+-t).
\]
Their intersection is precisely (3.4). Conversely, each point satisfying both inequalities belongs to both causal sets, because the metric (3.3) is constant on this affine chart and the straight segment from either endpoint is causal. Thus there is no merely schematic or outer-envelope inclusion: equality (3.5) holds.

The endpoint separation is finite and strictly timelike; the diamond has nonempty four-dimensional interior because \(T_s>0\) and \(r_s>0\).

## 4. The two null sheets, caps and common corner

Write \(n\in S^2\), and put \(L_s=r_sT_s/2\). The two null boundary sheets are parameterized by
\[
\mathcal H^{-,\delta}_s:
\quad
X^-_s(t,n)=
\bigl(t,\ x_c(t)+r_s(t-t_-)n\bigr),
\quad t_-+\delta_s\le t\le t_0,
\tag{4.1}
\]
and
\[
\mathcal H^{+,\delta}_s:
\quad
X^+_s(t,n)=
\bigl(t,\ x_c(t)+r_s(t_+-t)n\bigr),
\quad t_0\le t\le t_+-\delta_s.
\tag{4.2}
\]
They are null because their generator tangents are
\[
k_-=(1,c_s+r_sn),\qquad
k_+=(1,c_s-r_sn),
\]
and
\[
g_s(k_\pm,k_\pm)
=-r_s^2+|(\,c_s\pm r_sn\,)-c_s|^2=0.
\tag{4.3}
\]

For the finite truncation \(\delta_s=T_s/4\), define the past and future spacelike caps:
\[
\Sigma^-_s=
\left\{
t=t_-+\delta_s,\quad
|x-x_c(t)|\le r_s\delta_s
\right\},
\tag{4.4}
\]
\[
\Sigma^+_s=
\left\{
t=t_+-\delta_s,\quad
|x-x_c(t)|\le r_s\delta_s
\right\}.
\tag{4.5}
\]
On each cap, \(dt=0\), so
\[
g_s|_{\Sigma^\pm_s}=|dx|^2,
\tag{4.6}
\]
which is positive definite. Hence both caps are spacelike 3-balls. Their boundary spheres are
\[
S^-_s=\partial\Sigma^-_s
=\mathcal H^{-,\delta}_s\cap\Sigma^-_s,
\qquad
S^+_s=\partial\Sigma^+_s
=\mathcal H^{+,\delta}_s\cap\Sigma^+_s.
\tag{4.7}
\]

The two null sheets meet at the common corner
\[
\boxed{
S_s=\mathcal H^{-,\delta}_s\cap\mathcal H^{+,\delta}_s
=
\left\{t=t_0,\ |x-x_0|=L_s\right\}
\simeq S^2.
}
\tag{4.8}
\]

The induced corner metric is
\[
q_{AB}(S_s)=L_s^2\gamma_{AB},
\]
so \(S_s\) is a spacelike 2-sphere with strictly positive area \(4\pi L_s^2\).

The remaining pairwise incidences are empty:
\[
\mathcal H^{-,\delta}_s\cap\Sigma^+_s=\varnothing,\quad
\mathcal H^{+,\delta}_s\cap\Sigma^-_s=\varnothing,\quad
\Sigma^-_s\cap\Sigma^+_s=\varnothing.
\tag{4.9}
\]
Thus the boundary incidence is completely determined by one source state:
\[
\partial\overline{\mathcal D}^{\,\delta}_s
=
\mathcal H^{-,\delta}_s\cup\mathcal H^{+,\delta}_s
\cup\Sigma^-_s\cup\Sigma^+_s,
\]
with the two null sheets sharing the corner \(S_s\), and each sheet meeting its corresponding cap along its own 2-sphere.

The cap radius is \(r_s\delta_s\), and the corner radius is \(L_s=r_sT_s/2\). Their areas are therefore
\[
A(S_s)=4\pi L_s^2,\qquad
A(S^\pm_s)=4\pi(r_s\delta_s)^2.
\tag{4.10}
\]
No regulator-area identity from GBC-1A is imported; (4.10) follows directly from the M2 source-generated metric and the present canonical truncation.

## 5. Embedding and Borel dependence

The endpoint maps, null-sheet embeddings, cap embeddings and corner embedding are explicit in (3.1), (4.1), (4.2), (4.4) and (4.8). They are all Borel functions of the same complete state because:
- \(c_s,r_s\) are the LC-02 Borel selectors from the actual continuation kernel;
- \(o,x_o,v_o,I_o,t_0\) are the D15 owner/segment/anchor fields;
- \(Q_s,u_s,m_s,E_o\) are the D16/EB1A-0C chart-carrier fields;
- \(T_s\) is a least-index selector over a fixed countable rational family.

The containment estimate (2.7) proves that these embeddings take values in the actual event-germ chart. The metric on the image is the already established M2 metric; no independent metric is pulled back from an external spacetime.

For a genuine same-physical-source R1 re-expression, all raw source, owner, segment, kernel and chart-carrier data are preserved. Hence the least-rational time selector, endpoints and boundary embeddings are unchanged in the canonical physical coordinates. Under an already specified smooth physical frame change, the entire boundary complex is transported by that same chart transition. No differentiability is inferred from an abstract Borel source bijection.

## 6. Recursive compatibility and complete residual rule

For a genuine UGS parent-to-child update \(s'=\mathbb G(s,z)\), define the child diamond by rerunning exactly the same construction:
\[
\mathfrak D(s'):=\mathfrak D(\mathbb G(s,z)).
\]
Equivalently,
\[
\mathsf U_n^{\rm diamond}(\mathfrak D(s),z)
:=\mathfrak D(\mathbb G(s,z)),
\]
so
\[
\boxed{
\mathfrak D\circ\mathbb G
=
\mathsf U_n^{\rm diamond}\circ(\mathfrak D,\mathrm{id}).
}
\tag{6.1}
\]
The parent and child diamonds need not be equal; they are generated by the same source-native rule from their respective complete states.

The domain of this construction is exactly the intersection of the LC-02 Lorentzian-admissible regular carrier with the D15/D16 chart-admissible event-germ carrier and the positive time-margin condition \(t_0\in\operatorname{int}I_o\). If any required owner, segment, source-cell, frame, nonempty interior, or positive time margin is absent, the complete state is sent to its already existing typed geometric-unavailable/regular-unmaterialized/defect destination. Its source measure, denominator, RN provenance and continuation kernel are unchanged. Such states are not assigned fictitious endpoints or caps, and their residual mass is not set to zero.

The theorem therefore gives a source-native finite diamond on a genuine regular UGS event-germ chart, not a diamond on every arbitrary UGS state.

## 7. Theorem and ruling

**Theorem (M3 source-native finite causal diamond).** For every complete UGS state in the declared joint LC-02/D15/D16 regular event-germ carrier with positive segment-time margin, the same state determines the full causal diamond \(\overline{\mathcal D}_s=J^+(p_s)\cap J^-(q_s)\) and its finite truncation \(\overline{\mathcal D}^{\,\delta}_s\), embedded in its own source-native event chart. Its boundary consists of two explicitly embedded null hypersurface segments, two spacelike 3-ball caps, their two cap-boundary spheres, and the common null-null corner \(S_s\simeq S^2\). The construction is Borel, same-source natural on the verified R1 overlaps, and recursively recomputed by the same UGS constructor.

**Proof.** M2 supplies the exact metric (0.1) and \(r_s>0\). D15 and EB1A-0C supply the physical event chart (1.3), and D16 supplies a compact box with positive inradius. The least-rational selector (2.1)–(2.2) gives a positive time width and the containment estimate (2.7), so the full closed diamond lies in that one chart. In the translated coordinates (3.2), the metric is the constant Lorentzian form (3.3), and the intersection of the future cone of \(p_s\) with the past cone of \(q_s\) is exactly (3.4)–(3.5). Equations (4.1)–(4.3) prove that the two side boundaries are null; (4.4)–(4.6) prove that the caps are spacelike; (4.7)–(4.9) give every boundary incidence. Borel dependence and recursive naturality follow from the Borel input maps and the fixed least-rational selector. All non-admitted states remain in their original typed destinations with their original mass. \(\square\)

\[
\boxed{\textbf{M3 = PASS\_SCOPED\_INSTANCE}}
\]

The instance is UGS-source-native and uses the same \(s,K_s,c_s,r_s,e_s,g_s\) as M1/M2. It is not GBC-1A's independent Minkowski instance. The theorem does not claim all-state diamond availability, universal all-family boundary gluing, or a global hyperbolicity theorem.


## Independent target-paper-independence audit (2026-11-29)

The finite diamond is computed directly from the source-native M2 metric, the same D15/D16 event germ and the actual positive segment-time margin. No target-paper diamond, endpoint selector, null embedding or causal-existence result is used. The paper's causal-diamond requirement is only the interface predicate. This is a PASS_SCOPED_INSTANCE witness, not a universal global geometry theorem.
