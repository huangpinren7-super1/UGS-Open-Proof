# GBC-U2-M5A — Global Characteristic, Cap and Corner Data Closure

- Date: 2026-11-29
- Branch: \`research/cce-088-first-connector-bridge\`
- Scope: \`CCE test/gravity/\` only
- Depends on: GRAVITY-005; GBC-U2-M2A; GBC-U2-M3A/M3B; GBC-U2-M4A; D32–D37 / UGS-SW7.
- Method: exact statewise reconstruction from the already generated M2 metric and M3 boundary complex; no new source, metric, diamond, endpoint, chart, or continuation kernel.
- Ruling: **M5 = PASS_GLOBAL on the declared UGS-generated regular Lorentzian event-germ carrier, in the canonical M2 affine-flat solution class and on the exact M3-truncated boundary complex.**
- Explicit non-claim: this is not a general characteristic-existence/uniqueness theorem for arbitrary nonlinear vacuum metrics or arbitrary freely prescribed radiative data.

---

## 0. Target and scope lock

M5 asks for a complete compatible characteristic package on the two null sheets, the two spacelike caps, and their common null-null corner, with enough data to determine the development in the declared solution class.

The construction below reuses, without modification:

1. the M2 source-native metric and oriented tetrad;
2. the M3B statewise finite diamond, its two truncated null sheets, its two caps and its common \(S^2\) corner;
3. the M4 screen metrics, area densities, expansions, shears and caustic exclusion;
4. the same complete UGS state, actual continuation kernel, source measure, denominator, owner genealogy and typed residual spine.

The exact class being closed is the M2 affine-flat class on the UGS-generated regular event-germ carrier:
\[
g_s=-r_s^2dt^2+|dx-c_sdt|^2,\qquad r_s>0,
\]
with \(c_s,r_s\) constant on the state’s declared affine event chart. This is the metric already constructed by M2, not a new ansatz introduced for M5.

No conclusion is made for arbitrary PSC states, nonregular residuals, or generic radiative Einstein data outside this generated class.

## 1. Reused M3 boundary complex

Fix any complete state \(s\in\mathsf G_{\rm reg}\), the exact regular carrier of M3B/M4A. Keep its M3 values \(c_s,r_s,T_s,t_0,t_\pm,\delta_s,x_c(t)\), where
\[
t_\pm=t_0\pm T_s/2,\qquad \delta_s=T_s/4,\qquad
x_c(t)=x_0+c_s(t-t_0).
\]
Write \(r=r_s\), \(c=c_s\), \(T=T_s\), \(\delta=\delta_s\) within the statewise calculation.

The null sheets are exactly the M3 embeddings
\[
X^-(t,n)=(t,x_c(t)+r(t-t_-)n),
\quad t_-+\delta\le t\le t_0,
\]
\[
X^+(t,n)=(t,x_c(t)+r(t_+-t)n),
\quad t_0\le t\le t_+-\delta,
\qquad n\in S^2.
\]
Their future affine generators are
\[
k_-=(1,c+rn),\qquad k_+=(1,c-rn).
\]
The caps and corner are exactly
\[
\Sigma^-=\{t=t_-+\delta,\ |x-x_c(t)|\le r\delta\},
\]
\[
\Sigma^+=\{t=t_+-\delta,\ |x-x_c(t)|\le r\delta\},
\]
\[
S=\{t=t_0,\ |x-x_0|=L\},\qquad L=rT/2.
\]
No endpoint, cut, or incidence relation is changed.

Introduce translated spatial coordinates \(y=x-x_c(t)\). Then the already existing M2 metric becomes
\[
g=-r^2dt^2+|dy|^2.
\tag{1.1}
\]

## 2. Complete null characteristic data

Put
\[
R_-(t)=r(t-t_-),\qquad R_+(t)=r(t_+-t).
\]
The M4 screen metrics and area densities are
\[
q^-_{AB}=R_-^2\gamma_{AB},\quad \rho_-=R_-^2,
\qquad
q^+_{AB}=R_+^2\gamma_{AB},\quad \rho_+=R_+^2.
\tag{2.1}
\]
The null second fundamental forms, expansions and shears are
\[
\chi^-_{AB}=\frac1{t-t_-}q^-_{AB},\qquad
\theta_-=\frac2{t-t_-},\qquad \sigma^-_{AB}=0,
\tag{2.2}
\]
\[
\chi^+_{AB}=-\frac1{t_+-t}q^+_{AB},\qquad
\theta_+=-\frac2{t_+-t},\qquad \sigma^+_{AB}=0.
\tag{2.3}
\]
Thus the two conformal-cut metrics are both the same unit round metric:
\[
[q^-_{AB}]=[q^+_{AB}]=[\gamma_{AB}].
\tag{2.4}
\]
The two radiative polarizations are not omitted: their values are exactly zero on this generated affine-flat class.

The affine normalization is fixed by the M3 parameter \(t\), with \(k_\pm(t)=1\). Since the coefficients in (1.1) are constant and each generator has fixed \(n\),
\[
\nabla_{k_-}k_-=0,\qquad \nabla_{k_+}k_+=0.
\tag{2.5}
\]
The null inaffinities are therefore zero.

For the full null connection data, define the opposite future null direction as the transverse null normal on each sheet. The two normalized null fields are
\[
\ell_-:=k_-/r,\qquad \ell_+:=k_+/r,
\qquad g(\ell_-,\ell_+)=-2.
\tag{2.6}
\]
The normal-bundle connection one-form vanishes:
\[
\zeta_A^\pm=-\tfrac12g(\ell_{\rm transverse},\nabla_A\ell_{\rm tangent})=0,
\tag{2.7}
\]
because \(n\cdot\partial_A n=0\) and the connection of (1.1) is flat. The transverse null second fundamental form is also fixed, not free or omitted: on the minus sheet its trace is \(-2/R_-\), and on the plus sheet its trace is \(+2/R_+\), with the corresponding pure-trace tensors obtained by differentiating the opposite null direction. All null data are therefore fixed by the same \(r,c\), the M3 embeddings and the unit-sphere chart.

The Raychaudhuri constraints hold identically:
\[
\frac{d\theta_-}{dt}=-\frac12\theta_-^2=-\frac2{(t-t_-)^2},
\qquad
\frac{d\theta_+}{dt}=-\frac12\theta_+^2=-\frac2{(t_+-t)^2}.
\tag{2.8}
\]
Here \(R_{ab}k_\pm^ak_\pm^b=0\) and both shears vanish. The remaining null Gauss/Codazzi and cross-null curvature constraints hold because (1.1) has identically zero Riemann tensor; the induced cut curvature is \(^{(2)}R=2/R_\pm^2\), exactly that of the round cut in (2.1).

This gives the full null characteristic bundle: conformal-cut geometry, area scale, expansion, shear/radiative data, affine parameter and normalization, generator labels, null connection/inaffinity, transverse null data, and the constraint identities.

## 3. Spacelike cap data and null-cap matching

The future unit normal to each \(t=\mathrm{constant}\) cap and its outward spatial unit normal at the boundary are
\[
u=r^{-1}(\partial_t+c^i\partial_{x^i}),\qquad
\nu=n^i\partial_{x^i}.
\tag{3.1}
\]
They satisfy \(g(u,u)=-1\), \(g(\nu,\nu)=1\), and \(g(u,\nu)=0\). The cap tangent metric and second fundamental form are
\[
h^\pm_{ij}=\delta_{ij},\qquad K^\pm_{ij}=0.
\tag{3.2}
\]
The cap embeddings, orientations, future normal and boundary orientation are inherited from the same M2 tetrad and M3 chart.

At the lower cap boundary \(R_-=r\delta\), and at the upper cap boundary \(R_+=r\delta\). Their induced two-metrics are
\[
q_{\partial\Sigma^-}=r^2\delta^2\gamma=q^-|_{t=t_-+\delta},
\qquad
q_{\partial\Sigma^+}=r^2\delta^2\gamma=q^+|_{t=t_+-\delta}.
\tag{3.3}
\]
Thus the null and cap first fundamental forms agree exactly, pointwise under the M3 angular identification.

The null generators match the cap normal frame:
\[
k_-=r(u+\nu)\quad\text{on }\partial\Sigma^-,
\qquad
k_+=r(u-\nu)\quad\text{on }\partial\Sigma^+.
\tag{3.4}
\]
The cap boundary mean curvature is \(H=2/(r\delta)\) with outward \(\nu\). Its outward/inward null expansions under (3.4) are respectively
\[
rH=2/\delta=\theta_-|_{\partial\Sigma^-},
\qquad
-rH=-2/\delta=\theta_+|_{\partial\Sigma^+}.
\tag{3.5}
\]
Equations (3.3)–(3.5) give both metric and extrinsic/normal matching at each null-cap joint. The cap intrinsic curvature is zero and \(K^\pm=0\); the boundary sphere has its ordinary Euclidean mean curvature \(2/(r\delta)\). No cap datum is inferred from area alone.

## 4. Common-corner data and null-null matching

At the common M3 corner \(S\), both null sheets induce
\[
q^-_{AB}|_S=q^+_{AB}|_S=L^2\gamma_{AB},
\qquad A(S)=4\pi L^2.
\tag{4.1}
\]
The embedding is the already fixed \(X_S(n)=(t_0,x_0+Ln)\). The two future null normals are the normalized fields (2.6), and
\[
g(\ell_-,\ell_+)=-2.
\tag{4.2}
\]
This fixes the corner boost normalization; it is retained as boundary data and is not quotiented out. The angular frame is induced from the same M2 spatial frame. Both sheets therefore agree on the corner two-metric, orientation, embedding and normal-frame normalization.

The cap-boundary to corner scale is also fixed by the M3 truncation:
\[
\frac{A(\partial\Sigma^\pm)}{A(S)}
=\frac{(r\delta)^2}{(rT/2)^2}
=\frac14.
\tag{4.3}
\]
This is a derived M3 ratio, not an imported regulator identity from the independent Minkowski fixture.

## 5. Completeness in the declared solution class

Completeness must be stated relative to a solution class. Here the class is the M2 affine-flat family (1.1), not the space of all nonlinear vacuum metrics.

The characteristic package contains the two full affine generator fields. In the common \((t,x)\) chart their spatial velocities are
\[
\vec k_-=c+rn,\qquad \vec k_+=c-rn.
\]
Consequently the source-native parameters are recoverable from the paired characteristic fields:
\[
c=\frac12(\vec k_-+\vec k_+),\qquad
rn=\frac12(\vec k_--\vec k_+),\qquad
r=\left|\frac12(\vec k_--\vec k_+\right|.
\tag{5.1}
\]
The last equality holds for every unit generator label \(n\), and \(r>0\) fixes the time orientation. Thus the complete pair of normalized null characteristic families uniquely determines \(c,r\). Substitution into
\[
g=-r^2dt^2+|dx-cdt|^2
\tag{5.2}
\]
recovers the unique M2 metric in the declared affine-flat class. The cap and corner records then uniquely recover the already fixed truncation, boundary incidence, orientations and frame/boost labels.

This is a genuine completeness statement for the generated class: no independent radiative function is left unspecified, because the shear/conformal data are fixed to their exact zero/round values by the same source-generated metric. It is not a claim that arbitrary nonzero radiative free data are determined by geometry alone, nor a general characteristic well-posedness theorem for all vacuum Einstein solutions.

Equivalently, if two M2 affine-flat states have identical complete M5 boundary package (including affine generator normalization, embeddings and labels), (5.1) gives the same \(c,r\), and (5.2) gives the same metric; (3.1)–(4.2) give the same cap/corner data. Hence the reconstruction is injective in the declared class.

## 6. One Borel characteristic-package constructor on the full regular carrier

Define
\[
\mathfrak C_5(s)=
\bigl(
\mathcal H^-_s,\mathcal H^+_s,\Sigma^-_s,\Sigma^+_s,S_s;\
q^\pm,\rho_\pm,\chi^\pm,\theta_\pm,\sigma^\pm,
\kappa_\pm,\zeta^\pm,\underline\chi^\pm;\
h^\pm,K^\pm,u,\nu;\
q_S,\ell_-,\ell_+,\text{frame},\text{incidence}
\bigr).
\tag{6.1}
\]
Every entry is an explicit algebraic or smooth-in-chart expression in the already established M2/M3/M4 state fields \(c_s,r_s,T_s,t_0\), the M3 embeddings and the fixed round-sphere chart. The least-rational selector \(T_s\) is Borel by M3B. Therefore (6.1) is a Borel statewise observable on the entire M3/M4 regular carrier.

No new source, denominator, owner, endpoint, metric, chart or kernel is introduced. M5 is an extension of the already existing boundary complex by its induced characteristic/cap/corner fields.

## 7. Recursive commutation and finite-to-infinite promotion

For a genuine D37 parent-to-child update \(s'=\mathbb G(s,z)\), recompute the complete M5 package from the complete child state by the same formulas:
\[
\mathfrak C_5(s')=\mathfrak C_5(\mathbb G(s,z)).
\]
The induced update is therefore defined on the **complete UGS state**, not on the characteristic package alone:
\[
\boxed{
\mathsf U_n^{\rm char}(s,z)
:=\mathfrak C_5(\mathbb G(s,z)),
\qquad
\mathfrak C_5(\mathbb G(s,z))
=\mathsf U_n^{\rm char}(s,z).
}
\tag{7.1}
\]
This is exact full-state recursive naturality. No factorization
\(\mathsf U_n^{\rm char}(\mathfrak C_5(s),z)\)
is asserted: the proof does not establish that \(\mathfrak C_5(s)\) is a sufficient statistic for the complete D37 transition, nor that the characteristic package alone carries an autonomous Markov kernel. Parent and child numerical data need not coincide; the same canonical constructor is rerun on each complete child state.

On terminal, unresolved, defective, restart, nonregular or geometry-unavailable destinations, the tagged M5 observable carries the original typed destination. It does not manufacture characteristic data there, and it does not remove or renormalize any such mass. The augmented finite-depth path laws are prefix-consistent because \(\mathfrak C_5\) is a deterministic Borel observable of each complete state; this argument uses the existing complete-state D37 path laws and does not require an autonomous characteristic-only transition.

Apply the existing D32–D37 / UGS-SW7 finite-to-infinite targetwise promotion theorem to this tagged Borel observable. Its countable extension is the pushforward of the existing UGS countable path law by \(\mathfrak C_5\) at every generation. Thus every regular Lorentzian event-germ state in every finite generation of every countable UGS genealogy carries the complete compatible M5 package in the declared affine-flat class.

## 8. Source, measure and residual invariants

The M5 constructor leaves unchanged:
- the primitive A0 source measure and every context-specific denominator;
- the actual LC-02 continuation kernel and its conditional law;
- source identity, owner-once lineage, first-root/history and D15 segment/pointer;
- the M2 tetrad, metric and fixed Plebánski branch;
- the M3 endpoints, caps, corner, chart and boundary incidence;
- the M4 optical fields and caustic-free truncated segments;
- the original RN cocycle, atlas provenance and complete D37 path law.

All terminal, unresolved, defective, restart, nonregular and geometry-unavailable destinations retain their original type and positive mass. No residual is set to zero, deleted, or relabelled as physical geometry.

## 9. Final ruling and strict non-claims

For the entire UGS-generated regular Lorentzian event-germ carrier, the M3 boundary complex has a Borel, complete and mutually compatible characteristic/cap/corner data package in the canonical M2 affine-flat solution class. The package is uniquely reconstructive in that class, commutes exactly with the UGS recursion, and is promoted to the countable genealogy by the already established D32–D37 / UGS-SW7 theorem.

Therefore
\[
\boxed{\textbf{M5 = PASS\_SCOPED}}
\]
with the exact scope: **UGS-generated regular Lorentzian event-germ carrier; M2 affine-flat class; M3-truncated null sheets, spacelike caps and common corner.**

This does not claim arbitrary nonlinear vacuum-solution completeness, arbitrary nonzero radiative-data existence, generic characteristic well-posedness, global hyperbolicity, or regular geometry on arbitrary PSC/residual states. The independent GBC-1A Minkowski fixture remains a separate instance-level verification and is not imported into this proof.

The M1–M4 constructions are unchanged and are not re-proved here.

---

The independent formula-level audit and controlling status ruling are recorded in [GBC-U2-M5 mathematical audit](GBC-U2-M5_Mathematical_Audit_and_Global_Status_2026-11-29.md).


## Independent target-paper-independence audit (2026-11-29)

The constructor and its displayed geometric identities are derived from the UGS-native M2 metric, D15/D16 event-germ data and the complete-state recursion. The target paper is used only to identify the downstream interface predicates; no paper-provided diamond, null embedding, optical solution, characteristic data or completeness theorem is used as a proof premise. Standard geometric calculations are applied directly to the constructed fields.

Historical scope note superseded by §10: M5 is PASS_GLOBAL on the declared regular event-germ carrier in the M2 affine-flat class and exact M3-truncated boundary complex. The whole-PSC/full-successor-cone theorem remains OPEN but is not an M5 acceptance gate.


## 10. Scope-corrected controlling ruling after M1 (2026-11-29)

The statewise Borel characteristic-package constructor in §6 is defined for every state in the declared regular Lorentzian event-germ carrier; §§7–8 prove complete-child recomputation, prefix consistency, countable UGS genealogy promotion and preservation of all typed destinations. The affine-flat qualifier is the canonical solution class generated by the M2 source-native metric on this carrier; it is an exact theorem domain, not an isolated point witness.

**Controlling ruling: M5 = PASS_GLOBAL on the entire declared UGS-generated regular Lorentzian event-germ carrier, in the canonical M2 affine-flat solution class and on the exact M3-truncated null/cap/corner boundary complex.** This is not a general nonlinear characteristic existence/uniqueness theorem for arbitrary radiative data or arbitrary PSC/residual states. The target paper supplies only the interface predicates. All residual masses and source provenance remain unchanged.
