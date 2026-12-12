# M11–M12–M3/M5 affine cap-cylinder source realization audit

- Date: 2026-12-07
- Branch: \`research/cce-088-first-connector-bridge\`
- Scope: reuse M3A/M5A and M6-BASE-IDENTITY-04 to construct the affine cap-sweep cylinder on their common regular source stratum; compare its exact type with the original M11 fixed-cut cylinder.
- Method: symbolic theorem composition from existing source records; no local root calculation, no new source/owner/kernel/measure, no CI/Actions, no frozen SCG/HCWS edits.
- Preservation: same complete source state, primitive owner genealogy, history, continuation kernel, original source measure and denominator/RN provenance; all nonregular, terminal and typed-residual destinations remain unchanged.

## 0. Ruling

A genuine source-native **spacetime embedding flow and product cap-sweep cobordism** can be constructed on the common M3/M5 affine regular event-germ carrier. It is not merely a guessed vector field:

- M5A already gives the future unit normal of its M3 caps;
- multiplying that normal by the M2 lapse \(r_s\) gives the M3 central-coordinate translation field;
- its flow transports the already-defined lower cap to the already-defined upper cap;
- it preserves the original M2 coframe and metric.

This proves a scoped geometric cylinder realization for the selected M3 cap. It does **not** yet prove equality with the original M11 arrow \(C_\Sigma(\tau)\), because the original M11 fixed-cut boundary identification \(\chi_\tau\), boundary-field matching and gluing action have not been identified with this particular flow-induced identification. It also does not create a nonzero ten-dimensional source-parameter tangent: the affine coefficients are invariant under this isometry.

## 1. Reused source geometry

On the same admitted regular M3/M5 state \(s\), M2/M6 supplies
\[
e^0=r_s\,dt,\qquad e^i=dx^i-c_s^i\,dt,
\]
\[
g_s=-r_s^2dt^2+|dx-c_sdt|^2,
\]
with \(r_s>0\) and \(c_s\) constant on the declared affine event chart.

M3A supplies
\[
t_\pm=t_0\pm T_s/2,\qquad
\delta_s=T_s/4,\qquad
x_c(t)=x_0+c_s(t-t_0),
\]
and the two existing spacelike caps
\[
\Sigma^-_s=
\{t=t_-+\delta_s,\ |x-x_c(t)|\le r_s\delta_s\},
\]
\[
\Sigma^+_s=
\{t=t_+-\delta_s,\ |x-x_c(t)|\le r_s\delta_s\}.
\]
Their time coordinates are \(t_0-T_s/4\) and \(t_0+T_s/4\), respectively, and their radii are both \(r_sT_s/4\).

M5A gives their common future unit normal
\[
u_s=r_s^{-1}(\partial_t+c_s^i\partial_{x^i}).
\]
Consequently the coordinate-time translation field is fixed by the existing geometry:
\[
\boxed{X_s=r_su_s=\partial_t+c_s^i\partial_{x^i}.}
\tag{1.1}
\]
No M7 proper-time clock is used to define this field.

## 2. Exact flow, cap embeddings and swept region

The flow equation \(\partial_\tau\phi_\tau=X_s\circ\phi_\tau\), \(\phi_0=\mathrm{id}\), has the explicit solution
\[
\boxed{\phi_\tau(t,x)=(t+\tau,x+c_s\tau).}
\tag{2.1}
\]

Take the already-existing lower cap as the fixed initial cut \(\Sigma:=\Sigma^-_s\). Let
\[
\iota_0(y)=
(t_0-T_s/4,\ x_c(t_0-T_s/4)+y),
\qquad |y|\le r_sT_s/4.
\]
Define, without changing the abstract cap or its source:
\[
\iota_\tau=\phi_\tau\circ\iota_0,
\]
so
\[
\iota_\tau(y)=
(t_0-T_s/4+\tau,\ x_c(t_0-T_s/4+\tau)+y).
\tag{2.2}
\]
At \(\tau=T_s/2\), equation (2.2) is exactly the pre-existing upper-cap embedding \(\iota_+\). Thus
\[
\boxed{\iota_{T_s/2}(\Sigma)=\Sigma_s^+.}
\tag{2.3}
\]

The swept region is the actual product worldtube
\[
\boxed{
W_\tau=
\left\{
(t_0-T_s/4+\lambda,\,
x_c(t_0-T_s/4+\lambda)+y):
0\le\lambda\le\tau,\ |y|\le r_sT_s/4
\right\}.
}
\tag{2.4}
\]
Its two cap boundaries are \(\iota_0(\Sigma)\) and \(\iota_\tau(\Sigma)\). Its lateral boundary is the sweep of the already-existing cap sphere:
\[
\mathcal L_\tau=
\left\{
(t_0-T_s/4+\lambda,\,
x_c(t_0-T_s/4+\lambda)+r_sT_s n/4):
0\le\lambda\le\tau,\ n\in S^2
\right\}.
\tag{2.5}
\]
This lateral boundary is retained; it is not discarded or identified with either M3 null sheet.

The flow-induced boundary identification is
\[
\widehat\chi_\tau
=\phi_{-\tau}\big|_{\iota_\tau(\Sigma)},
\qquad
\widehat\chi_\tau\circ\iota_\tau=\iota_0.
\tag{2.6}
\]
This is an explicit geometric identification, not yet the original M11 \(\chi_\tau\).

The induced metric on the lateral cylinder, in coordinates \((\lambda,n)\), is
\[
g|_{\mathcal L_\tau}
=-r_s^2\,d\lambda^2+
(r_sT_s/4)^2\,d\Omega_2^2.
\tag{2.7}
\]
Hence the sweep is a timelike product cylinder with the prescribed cap boundary, on the declared affine chart and for those \(\tau\) for which the swept region remains in that chart.

## 3. Exact coframe and metric invariance

From (2.1),
\[
\phi_\tau^*dt=dt,\qquad
\phi_\tau^*(dx^i-c_s^i dt)=dx^i-c_s^i dt.
\]
Therefore
\[
\boxed{\phi_\tau^*e^I=e^I,\qquad
\phi_\tau^*g_s=g_s.}
\tag{3.1}
\]
Equivalently,
\[
\mathcal L_{X_s}e^I=0,\qquad
\mathcal L_{X_s}g_s=0.
\tag{3.2}
\]
The cap intrinsic metric, \(K_{ij}=0\), cap boundary sphere metric, and the M5 null-cap normal matching are transported by the same isometry. No new tetrad or metric is introduced.

## 4. The important tangent-type distinction

The source chart in M6-BASE-IDENTITY-04/BP-01E is
\[
\Theta(s)=(r_{clk},c^1,c^2,c^3,Q_{11},Q_{22},Q_{33},Q_{12},Q_{13},Q_{23}).
\]
The affine flow (2.1) preserves all these coefficients. Thus for the induced pullback/re-expression of the affine source geometry,
\[
\boxed{v_{\rm affine}
=\left.\frac{d}{d\tau}\right|_0\Theta(\phi_\tau^*s)=0.}
\tag{4.1}
\]
BP-01E consequently gives the zero tangent in its ten-dimensional source-parameter chart. This is correct and does not contradict the nonzero embedding velocity:
\[
\boxed{\left.\partial_\tau\iota_\tau\right|_0
=X_s\circ\iota_0\ne0.}
\tag{4.2}
\]

Equations (4.1) and (4.2) are different tangent types:
- \(v_{\rm affine}\) varies the ten source/coframe coefficients;
- \(\partial_\tau\iota_\tau\) moves the embedded cut in the same spacetime geometry.

Therefore the geometric cylinder has been constructed, but it must not be misreported as a nonzero BP-01E source-parameter tangent. A complete-record action capable of carrying the moving embedding as part of the source record would require its own explicit receipt; BP-01E's ten-coordinate exhaustion alone does not identify these two tangent spaces.

## 5. Physical-time normalization and M11 Hamiltonian matching

The flow parameter \(\tau\) in (2.1) is the affine event-chart coordinate-time parameter. Along its orbit,
\[
g_s(X_s,X_s)=-r_s^2,
\]
so proper time is \(r_s\,d\tau\). M11 explicitly distinguishes its real physical boundary-translation parameter from the D37 integer generation depth; the M7 proper-time parameter is also a separate object.

Accordingly, this construction does not silently identify M11 physical boundary time with M7 proper time. To identify the parameter \(\tau\) with the original M11 group parameter \(t\), the original M11 boundary-clock normalization must be checked on this same cut.

There is a useful exact interface with the M11 moving-cut Hamiltonian:
\[
H_c=H(\iota_\tau,t)
-\Theta_t(\partial_t\iota_\tau)
+\partial_t\chi_t.
\]
The constructed embedding velocity supplies the geometric input
\[
\partial_\tau\iota_\tau=X_s\circ\iota_\tau.
\]
But the M11 Hamiltonian equality additionally requires the original M11 boundary potential \(\chi_t\), its representative compensation, and the M6 matched edge/corner terms. The existence of \(\widehat\chi_\tau\) in (2.6) does not prove it equals that original \(\chi_t\).

## 6. What is now proved, and what is not

**Proved on the common M3/M5 affine regular carrier:**
1. The source-native field \(X_s=r_su_s\) is already fixed by the M5 cap normal.
2. Its exact flow is (2.1).
3. It transports the existing M3 lower cap to the existing upper cap at \(\tau=T_s/2\).
4. The swept region (2.4), both cap embeddings, lateral boundary and flow-induced identification are explicit.
5. The flow preserves the original M2/M6 coframe and metric.
6. The affine ten-coordinate source-chart derivative is zero, while the embedding derivative is nonzero.

**Not proved:**
1. \(\widehat\chi_\tau=\chi_\tau^{M11}\) for the original M11 fixed-cut identification, including pointwise boundary fields, orientation and gluing action.
2. The M11 physical boundary-time parameter equals the affine event coordinate parameter \(\tau\) with the required normalization.
3. The complete source constructor carries this moving-embedding action as an admitted complete-record flow \(\Phi_\tau^{cyl}\) on the F089 carrier.
4. The F089 e23 object lies in the original M8 admitted phase-line domain. This is a separate domain-inclusion gate; it is not implied by the cap flow or by coframe invariance.
5. The M8 connection-covariant direct-output/cylinder commutator and hence unconditional F089 UG-3.

The product cylinder (2.4) is the sweep of one M3 cap. It is not the full M3 truncated causal diamond: its timelike lateral wall is the sweep of the cap's boundary sphere, while the M3 diamond also has its two null sheets and its central null-null corner. No such identification is asserted.

## 7. Updated status and exact next composition

| Object | Status |
|---|---|
| M3/M5 source-native cap geometry and matching | PASS_SCOPED / inherited |
| \(X_s=r_su_s\) on the M3/M5 affine regular carrier | CLOSED_SCOPED |
| Exact affine flow and cap-to-cap map | CLOSED_SCOPED |
| Product swept region and induced lateral boundary | CLOSED_SCOPED |
| M2/M6 coframe and metric invariance | CLOSED_SCOPED |
| Ten-dimensional affine source-chart derivative | \(v_{\rm affine}=0\), exact |
| Nonzero source-parameter generator from this isometry | Not supplied; not inferred |
| Equality of \(\widehat\chi_\tau\) with original M11 \(\chi_\tau\) and full cobordism action | OPEN |
| M11 physical-time normalization on this same cut | OPEN |
| F089 complete-record source flow | OPEN |
| F089 e23 inclusion in original M8 phase-line domain | OPEN, separate |
| UG-3 covariant direct-output exchange | CONDITIONAL / OPEN |

**Next exact operation:** compare the constructed \((\iota_0,\iota_\tau,\widehat\chi_\tau,W_\tau)\) against the original M11 fixed-cut definition and its M6 boundary-potential/edge-corner representative on this same M3/M5 cap. If the original M11 cut is exactly this cap and its prescribed boundary identification is the flow identification, the geometric arrow equality can be back-substituted directly. If not, the discrepancy is the precise missing boundary-data morphism; do not manufacture a ten-dimensional nonzero tangent from the isometry.

Only after that same-arrow receipt should the complete-record source action and the separate F089 M8 phase-line inclusion be composed with the already closed B3 three-channel derivative.

**Final ruling:** M12's proposed route has produced an explicit, nontrivial source-native geometric cylinder on the existing M3/M5 regular carrier. It advances the construction beyond an abstract candidate vector field, while preserving the distinction between moving an embedded cut and varying the ten source coefficients. The original M11 equality and F089 UG-3 remain open pending the exact same-cut boundary identification and phase-line domain receipts.
