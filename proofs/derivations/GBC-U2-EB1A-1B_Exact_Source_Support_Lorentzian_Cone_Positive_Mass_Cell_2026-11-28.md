# GBC-U2-EB1A-1B — Positive-Mass Source Cell with an Exact Lorentzian Support Cone

- Date: 2026-11-28
- Branch: `research/cce-088-first-connector-bridge`
- Parent: GBC-U2-EB1A-1; A0; CCE-073; RA-001; UGS-D15/D37; SW1/SW2
- Status: **PASS_SCOPED — EXACT SOURCE-SUPPORT LORENTZIAN CONE ON A POSITIVE-MASS ONE-OWNER FREE-FLIGHT CELL**
- Scope: one-particle grand-canonical stratum; one source-native positive phase-space patch; collision-free finite physical-time interval
- Method: analytic construction from the original (f_0) source law; no Gaussian-envelope substitution; no runner/Actions; no frozen SCG/HCWS edits.

---

## 0. Main result

The energy-envelope cone in EB1A-1 gives a general outer bound. A stronger exact local result is available from the actual A0 source density.

CCE-073 supplies a point (z_*=(x_*,v_*)) with (f_0(z_*)>0), and continuity of (f_0) on a neighbourhood gives a compact positive patch on which (f_0ge c_0>0). Restrict the original grand-canonical source to its one-particle sector and choose a source-native rational product subcell
\[
Q_x\times B_r(v_c)
\Subset\{(x,v):f_0(x,v)>0\}.
\]
On this positive-mass cell, the exact supported velocity set is the closed ball \(\overline B_r(v_c)\). Its positive cone is exactly Lorentzian:
\[
\boxed{
\mathcal C_{v_c,r}^+
=
\{(\tau,\xi):\tau\ge0,\ |\xi-v_c\tau|\le r\tau\},
}
\]
with source-derived metric
\[
\boxed{
g_{v_c,r}
=
-r^2dt^2+\sum_{i=1}^3(dx_i-v_{c,i}dt)^2.
}
\]
This is an exact support cone on the selected source cell, not merely an outer energy estimate. It yields a non-vacuous flat vacuum Lorentzian chart from the original UGS mother source.

It does **not** assert that this one selected cone is the unique/global cone for all (f_0)-support, all M-bases, or all restart genealogies. The complement remains in the same source measure.

## 1. Exact source evidence

### 1.1 A0 root source

A0 defines the original grand-canonical root measure
\[
\mathbb G_\epsilon
=
\sum_{N\ge0}\frac{\mu^N}{N!}
\mathbf1_{\mathcal D_N^\epsilon}
\prod_{j=1}^N f_0(x_j,v_j)\,dx_j\,dv_j,
\qquad \mu=\epsilon^{-2},
\]
with finite positive partition \(\mathcal Z_\epsilon(\varnothing)\). In the one-particle sector, the hard-core indicator is vacuous and
\[
d\mathbb G_{\epsilon,1}(x,v)=\mu f_0(x,v)\,dx\,dv.
\tag{1.1}
\]
The one-particle sector is an actual Borel stratum of the same grand-canonical source; it is not a newly introduced source.

### 1.2 Positive phase-space patch

CCE-073 §1 selects \(z_*=(x_*,v_*)\) with \(f_0(z_*)>0\) and uses continuity to choose a compact neighbourhood \(U\) and \(c_0>0\) such that
\[
f_0(x,v)\ge c_0>0\quad\text{on }U.
\tag{1.2}
\]
RA-001 independently records that the original source support is only known locally: the numerical radius and lower bound are not frozen, and no global strict positivity of \(f_0\) is assumed.

Choose a rational position cube \(Q_x\Subset\mathbb R^3\), a rational velocity centre \(v_c\in\mathbb Q^3\), and a rational radius \(r>0\), with
\[
\overline{Q_x}\times\overline B_r(v_c)\subset U.
\tag{1.3}
\]
Such a product cylinder exists because \(U\) is open. It can be selected from a fixed countable rational product-box basis by taking the first member whose closure lies in the positive patch. Thus the selector is deterministic and introduces no new primitive mark. No numerical value for \(c_0\), the patch radius, \(v_c\), or \(r\) is invented; the proof is existential exactly as CCE-073/RA-001 allow.

## 2. Positive source mass with the original denominator

Define the selected source cell
\[
\Omega_{\rm cone}
=
\{N=1,\ x\in Q_x,\ v\in B_r(v_c)\}.
\tag{2.1}
\]
By (1.1)–(1.3),
\[
\mathbb G_\epsilon(\Omega_{\rm cone})
=
\mu\int_{Q_x\times B_r(v_c)}f_0(x,v)\,dx\,dv
\ge
\mu c_0 |Q_x|\frac{4\pi r^3}{3}
>0.
\tag{2.2}
\]
Under the normalized original grand-canonical source,
\[
\boxed{
\mathbb P_\epsilon(\Omega_{\rm cone})
=
\frac{\mathbb G_\epsilon(\Omega_{\rm cone})}
{\mathcal Z_\epsilon(\varnothing)}
>0.
}
\tag{2.3}
\]
The denominator is exactly the A0 root partition. There is no new local normalizer and no separate renormalization of the selected cone cell.

The full source remains partitioned as
\[
\Omega_{\rm GC}
=
\Omega_{\rm cone}
\sqcup
\Omega_{\rm cone}^{c},
\qquad
\mathbb G_\epsilon
=
\mathbb G_\epsilon|_{\Omega_{\rm cone}}
+
\mathbb G_\epsilon|_{\Omega_{\rm cone}^{c}}.
\tag{2.4}
\]
The complement includes all other one-particle marks and every \(N\ne1\) sector. It is retained with its full original mass, source IDs and provenance. Equation (2.4) is a restriction identity, not a claim that the complement vanishes.

## 3. Exact velocity support on the selected cell

For every fixed \(x\in Q_x\), (1.2)–(1.3) imply that the restricted velocity density
\[
v\longmapsto f_0(x,v)\mathbf1_{B_r(v_c)}(v)
\]
is strictly positive throughout \(B_r(v_c)\). Hence its support is exactly
\[
\boxed{
\operatorname{supp}\bigl(
\mathcal L(v\mid x,\Omega_{\rm cone})
\bigr)
=
\overline B_r(v_c).
}
\tag{3.1}
\]
The equality uses the actual \(f_0\), not a Gaussian upper envelope. Boundary points are in the support as limits of interior points; they need not carry positive boundary measure.

## 4. Source-native trajectory and exact cone

On the one-particle sector there are no pair collisions, no C-events and no O-events. The source-native physical segment is exactly
\[
X(t)=x_0+t v,
\qquad x_0\in Q_x,\quad v\in B_r(v_c).
\tag{4.1}
\]
This is a valid one-owner, collision-free branch of the original source dynamics. Its owner is the unique primitive mark in the \(N=1\) sector; the UGS source/history state carries that mark and its segment lineage. T/P readouts coincide on this no-event path.

The set of supported future tangent directions is
\[
\{(\tau,\xi):\tau>0,\ \xi/\tau\in B_r(v_c)\}.
\]
Taking its closed conic hull gives
\[
\boxed{
\mathcal C_{v_c,r}^+
=
\{(\tau,\xi):\tau\ge0,\ |\xi-v_c\tau|\le r\tau\}.
\tag{4.2}
\]
This is the exact support-generated cone on the selected source cell.

### Theorem 4.1 — Exact Lorentzian support-cone realization

The cone (4.2) is exactly the future causal cone of
\[
\boxed{
g_{v_c,r}
=
-r^2dt^2+
(dx_1-v_{c,1}dt)^2+
(dx_2-v_{c,2}dt)^2+
(dx_3-v_{c,3}dt)^2.
}
\tag{4.3}
\]
The metric is nondegenerate with signature \((-+++ )\), and its null boundary is
\[
|dx/dt-v_c|=r.
\]

**Proof.** For \(z=(\tau,\xi)\),
\[
g_{v_c,r}(z,z)
=
|\xi-v_c\tau|^2-r^2\tau^2.
\]
Thus \(g(z,z)\le0\) and \(\tau\ge0\) are precisely (4.2). The coframe
\[
e^0=r\,dt,\qquad e^i=dx_i-v_{c,i}dt
\]
has determinant \(r>0\), so it is invertible and oriented after fixing the source orientation \(dt\wedge dx_1\wedge dx_2\wedge dx_3\). The metric is \(- (e^0)^2+\sum_i(e^i)^2\). Its coefficients are constant, hence its Levi-Civita curvature and Ricci tensor vanish. \(\square\)

Thus this selected UGS source cell generates:
- an exact four-dimensional Lorentzian cone;
- an oriented invertible tetrad/coframe;
- a flat vacuum metric \(R_{ab}=0\);
- null directions that are in the support closure of the actual source velocity law.

The coframe yields the elementary simple bivector family \(B^{IJ}=e^I\wedge e^J\). Whether this is exactly the paper's chosen Plebanski/self-dual simplicity branch and its boundary convention must still be checked; no paper-specific branch closure is claimed here.

## 5. Borel/naturality and source recursion

The selected product cell is Borel. Its velocity-support map is the constant compact-valued map \(x\mapsto\overline B_r(v_c)\), hence Borel. The cone and metric are constant on the selected cell, so their source-state maps are Borel.

The one-particle no-event path is a finite source-native history. Its segment map (4.1) is the D15 parent-affine form with one owner and one segment. The cone is therefore a derived geometric view of the original primitive source mark, not an independent metric oracle. T/P equality is immediate because both views use the same sole owner and no branch-specific event update.

This theorem is local to the selected source cell. It does not claim that all SW2 R1 overlaps or all M-base/restart charts have already been lifted to the same differentiable Lorentzian atlas. That master-source naturality remains an explicit next gate.

## 6. Residual and scope discipline

The selected cell has positive source mass, but it is not the whole source. Keep the complement \(\Omega_{\rm cone}^c\) in (2.4). Other velocity regions may generate other cones, non-Lorentzian support bodies, or unresolved geometry; none is discarded or relabelled as zero.

The following remain outside this local PASS:
- all-particle / all-M-base / all-restart common cone gluing;
- global support of \(f_0\) in velocity;
- non-flat Einstein solutions and gravitational radiation;
- paper-specific Plebanski branch, connection and boundary symplectic matching;
- finite diamond and characteristic boundary data.

All source restrictions use the original \(\mathbb G_\epsilon\) and \(\mathcal Z_\epsilon(\varnothing)\). No new denominator is introduced.

## 7. M1/M2 progress — strictly scoped

| Assumption | New result | Exact status |
|---|---|---|
| M1: four-dimensional Lorentzian vacuum GR | Exact source-support Lorentzian metric with \(R_{ab}=0\) on a positive-mass one-owner free-flight cell | **PASS_SCOPED_EXISTENCE_INSTANCE; full solution-space/global-domain claim OPEN** |
| M2: invertible tetrad/simplicity | Oriented invertible coframe \(e^0=r dt, e^i=dx_i-v_{c,i}dt\); simple bivectors exist | **PASS_SCOPED_COFRAME; paper-specific simplicity branch OPEN** |
| M3: finite causal diamond | Exact cone now supplies null directions | **OPEN: source-derived endpoint pair, caps/corner and finite-domain incidence** |
| M4: null regularity | Null boundary of this metric is smooth | **OPEN: full generated null sheets, positive area, no-caustic and nonintersection proof** |
| M5–M12 | No automatic upgrade | **OPEN as in the GBC-U2 ledger** |

## 8. Immediate next theorem

**GBC-U2-EB1A-2 — Source-Generated Finite Causal Diamond and Null Boundary.**

Use the same positive-mass source cell and the same metric (4.3). Choose two events from the actual free-flight source trajectory with a timelike separation, then construct the finite causal diamond from their future/past cones. Derive both null boundary sheets, their caps and corner from the same metric and source chart. Prove the exact incidence, smoothness, positive cross-sectional area and absence of generator intersections away from the tips. The construction must remain source-native; GBC-1A's externally specified Minkowski fixture is not used as the generator.

After that local construction, the next master-source task is to connect this positive-mass cell to the complete UGS owner/restart genealogy via the existing Borel atlas, keeping the complement residual and all original denominators intact.
