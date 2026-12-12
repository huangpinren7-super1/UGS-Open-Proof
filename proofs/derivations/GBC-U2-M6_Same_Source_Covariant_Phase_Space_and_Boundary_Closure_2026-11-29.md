# GBC-U2-M6-SC-001 — Same-Source Palatini–Holst Covariant Phase-Space and Boundary Closure

- Date: 2026-11-29
- Branch: \`research/cce-088-first-connector-bridge\`
- Scope: \`CCE test/gravity/\` only; no runner, Actions, or frozen SCG/HCWS edits.
- Inputs: UGS-LC-01/02; M2A; M3A/B; M4A; M5A; M6A; M6B; M6C–M6F; existing D32–D37 / UGS-SW7.
- Result: **Full M6 = PASS_GLOBAL on the declared UGS-generated M2 affine-flat regular Lorentzian carrier, for same-source covariant phase-space and boundary closure.**
- No new source, metric, geometry constructor, denominator, continuation kernel, owner genealogy, RN cocycle, residual classification, or D37 theorem is introduced.

## 0. The exact claim and its boundary

Fix one admitted regular UGS state \(s\) and its already-constructed M2/M3/M4/M5 geometry and boundary complex. In its canonical M2 frame,
\[
e_s^0=r_s\,dt,\qquad e_s^i=dx^i-c_s^i\,dt,\qquad
\omega_s^{IJ}=0,\quad F_s^{IJ}=0,\quad T_s^I=0.
\tag{0.1}
\]
The same state supplies the two null sheets, two caps, common corner, induced orientations and normalized null frames. M4/M5 background shear is zero. We do not change this background or claim it is a finite radiative solution.

The phase space over this one background has two compatible layers:
1. the source-generated geometric family and its restricted M6A variations;
2. the first-order Palatini–Holst covariant tangent space at that same background, with variations satisfying the linearized field equations and the already-fixed boundary/interface conditions.

The second layer is not asserted to be a new finite UGS state. It is the standard first-order tangent phase space based at the existing UGS geometry. This distinction allows nontrivial first-order variations without falsely assigning nonzero background curvature or shear.

## 1. One tetrad, momentum and boundary incidence

Fix the existing M6 convention
\[
P_{IJ}(e)=\frac12\epsilon_{KLIJ}e^K\wedge e^L
+\frac1\gamma e_I\wedge e_J,\qquad
L_{\rm PH}=\frac1{2\kappa}P_{IJ}\wedge F^{IJ}.
\tag{1.1}
\]
Every occurrence of \(P\) is computed from the same \(e_s\). On every shared M5 interface, the common internal-frame identification gives
\[
\iota_L^*e_s=\iota_R^*e_s,\qquad
\iota_L^*P_s=\iota_R^*P_s,
\tag{1.2}
\]
while the induced orientations are opposite. No independent interface momentum or connection is selected.

The M6B relative boundary frame \(v\) lives over the M5 source-generated reference frame. Its dressed fields are
\[
\omega_s^v=v^{-1}\omega_sv+v^{-1}dv=v^{-1}dv,\qquad
P_s^v=v^{-1}P_sv,\qquad F_s^v=v^{-1}F_sv=0.
\tag{1.3}
\]
Thus the edge mode is a boundary-frame degree of freedom over the same bulk state; it does not create bulk curvature.

## 2. M6E: first-order variation and on-shell current at that background

For independent first-order fields \((e,\omega)\), the Palatini–Holst variation is
\[
\delta L_{\rm PH}
=E_I\wedge\delta e^I
-\frac1{2\kappa}DP_{IJ}\wedge\delta\omega^{IJ}
+d\theta_{\rm bulk}(\delta),
\qquad
\theta_{\rm bulk}(\delta)=\frac1{2\kappa}P_{IJ}\wedge\delta\omega^{IJ}.
\tag{2.1}
\]
The field equations are \(E_I=0\) and \(DP_{IJ}=0\). The UGS background (0.1) satisfies them.

The field-space exterior derivative gives
\[
\boxed{
\varpi_{\rm PH}(\delta_1,\delta_2)
=\frac1{2\kappa}\left(
\delta_1P_{IJ}\wedge\delta_2\omega^{IJ}
-\delta_2P_{IJ}\wedge\delta_1\omega^{IJ}
\right).
}
\tag{2.2}
\]
At the same background, linearized solutions obey
\[
\delta(DP_{IJ})=0,\qquad \delta E_I=0.
\tag{2.3}
\]
On the nondegenerate torsion-free branch the linearized Cartan equation is
\[
d(\delta e^I)+\delta\omega^I{}_J\wedge e_s^J=0,
\tag{2.4}
\]
so \(\delta\omega\) is determined by \(\delta e\) and is generally nonzero even though \(\omega_s=0\). At the background,
\[
\delta F^{IJ}=d(\delta\omega^{IJ}).
\tag{2.5}
\]
Antisymmetrizing the second variation of (2.1), for two on-shell linearized solutions,
\[
d\varpi_{\rm PH}(\delta_1,\delta_2)=0.
\tag{2.6}
\]
This is the covariant symplectic-current conservation law used below.

The restricted M6A tangent family is a proper subspace: there \(\delta\omega=0\), so (2.2) pulls back to zero, exactly as M6A states. In the larger first-order tangent space, one must retain (2.2); setting \(\delta\omega=0\) for all variations would incorrectly erase the covariant phase-space directions. These statements are restrictions of the same current, not contradictory claims.

## 3. M6B and M6C: edge potential, integrability and charge algebra

On the same M5 hypersurface \(\Sigma\), corner \(S=\partial\Sigma\), and same momentum \(P|_S\), M6B fixes
\[
\Theta_\Sigma^{\rm ext}
=\frac1{2\kappa}\int_\Sigma P_{IJ}\wedge\delta\omega^{IJ}
+\frac1{2\kappa}\int_S P_{IJ}(\delta v\,v^{-1})^{IJ}.
\tag{3.1}
\]
The second term is the relative-frame corner one-form. It is paired with the very same \(P_s|_S\) as in (1.1)–(1.2).

For field-independent \(\lambda:S\to\mathfrak{so}(1,3)\), M6C's moment map is
\[
Q_S[\lambda]=-\frac1{2\kappa}\int_S P_{IJ}\lambda^{IJ},\qquad
\delta Q_S[\lambda]=-\frac1{2\kappa}\int_S\delta P_{IJ}\lambda^{IJ}.
\tag{3.2}
\]
The variation is exact on field space, hence the charge is integrable under the fixed-embedding and fixed-orientation conditions. The cotangent-lifted Lorentz action on \(v\) and adjoint momentum \(P\) is equivariant; in the M6B sign convention,
\[
\boxed{\{Q_S[\lambda],Q_S[\mu]\}=Q_S[[\lambda,\mu]].}
\tag{3.3}
\]
Both Palatini and Holst contributions remain in \(P\). For field-dependent \(\lambda\), the additional \(P_{IJ}\delta\lambda^{IJ}\) term must be included; it is not discarded here.

## 4. M6D: same-source oriented joint constraint

At a shared M5 interface, (1.2) identifies the same pulled-back momentum, while
\[
\operatorname{or}(S_L)=-\operatorname{or}(S_R).
\tag{4.1}
\]
Therefore, for the same identified field-independent parameter,
\[
Q_{S_L}[\lambda]+Q_{S_R}[\lambda]=0.
\tag{4.2}
\]
Before gluing, the two sides may carry independent relative frames. The diagonal generator and matching constraint are
\[
\mathcal J_S[\lambda]=Q_{S_L}[\lambda]+Q_{S_R}[\lambda]=0.
\tag{4.3}
\]
Using (3.3) on both sides,
\[
\{\mathcal J_S[\lambda],\mathcal J_S[\mu]\}
=\mathcal J_S[[\lambda,\mu]],
\tag{4.4}
\]
so the constraint is first class. It is cancellation of oppositely oriented charges, not vanishing of either one-sided charge.

M5 already identifies the induced two-metrics, normalized null frame, corner orientation and common internal frame at both null-cap joints and the null-null corner. Hence (1.2) and (4.1) apply to the actual UGS boundary incidence, not to an independently invented interface.

## 5. M6F: paired \(dY\) compensation preserves the same charge system

Fix the M6F representative \(\theta_0=(2\kappa)^{-1}P_{IJ}\wedge\delta\omega^{IJ}\) and the M6B edge term (3.1). Under
\[
\theta_Y=\theta_0+dY,
\tag{5.1}
\]
Stokes' theorem changes the bulk hypersurface potential by \(+\int_S Y\). Choose the paired edge representative
\[
\Theta_{S,Y}^{\rm edge}=\Theta_{S,0}^{\rm edge}-\int_S Y.
\tag{5.2}
\]
Then
\[
\Theta_{\Sigma,Y}^{\rm bulk}+\Theta_{S,Y}^{\rm edge}
=\Theta_{\Sigma,0}^{\rm bulk}+\Theta_{S,0}^{\rm edge}.
\tag{5.3}
\]
Taking the field-space exterior derivative gives equality of the total extended presymplectic forms. The moment map (3.2), algebra (3.3), and joint constraint (4.3) are therefore unchanged. At an internal interface the bulk terms cancel by opposite orientations; if local representatives differ, (5.2) compensates exactly for their mismatch. An unpaired \(dY\) shift or a genuinely new boundary action is not declared immaterial.

### 5.1 M6F scope correction: non-flat boundary-representative identity

The M6F paired-(dY) identity is not restricted to the affine-flat tangent family. For any admitted local (Y) in the formal first-order Palatini–Holst field space, Stokes' theorem gives the bulk shift (+int_S Y), while the paired edge representative gives (-int_S Y). Their sum and its field-space exterior derivative are exactly invariant. The same argument handles nonzero (deltaomega), nonzero curvature and differing local representatives on oppositely oriented internal interfaces. It requires the fixed variational representative and paired corner compensation; it does not cover unpaired shifts or genuinely new boundary actions.

Accordingly **M6F core = PASS_GLOBAL on the declared formal non-flat first-order boundary-field domain**. The separate source-native UGS observable and countable recursive lift remain established only on the existing M2 affine-flat regular carrier. This distinction does not close the missing finite non-flat/radiative UGS background constructor in M6E.

## 6. One bulk-plus-edge conservation law

Let \(\mathcal V\) be bounded by homologous hypersurfaces \(\Sigma_1,\Sigma_2\) and the intervening M3/M5 boundary pieces. From (2.6) and Stokes' theorem,
\[
\int_{\Sigma_2}\varpi_{\rm PH}
-\int_{\Sigma_1}\varpi_{\rm PH}
+\sum_{B\subset\partial\mathcal V}\int_B\varpi_{\rm PH}=0.
\tag{6.1}
\]
The M6B corner one-form supplies the boundary-frame contribution on \(\partial\Sigma_i\); M6D cancels internal interface charges with their induced orientations; M6F cancels any representative mismatch. Thus M6B/C/D/F are compatible terms in one boundary balance law for the actual UGS boundary complex. No 3-form is integrated over a 2-dimensional corner; the corner term is the separately defined M6B 2-form potential.

## 7. Recursion and source invariants are inherited

M6 observables are evaluated from the same complete UGS state, its existing M2 tetrad, M5 embeddings, incidence orientations and M6B frame bundle. For a D37 child \(s'=\mathbb G(s,z)\), rerun the same observables on the complete child state. This is the existing complete-state recomputation convention; no autonomous Markov transition on a projected geometry or edge package is asserted, and D37 is not reproved here.

The tagged observables are deterministic Borel pushforwards of the existing complete-state path laws. Prefix consistency and countable promotion are inherited from D32–D37 / UGS-SW7. The primitive source, state-specific denominator, actual continuation kernel, owner/history, first-root, D15 segment/pointer, RN cocycle, atlas provenance, and every typed terminal/unresolved/defective/restart/nonregular/geometry-unavailable destination with its positive mass remain unchanged.

## 8. Final ruling

| Component | Ruling | Exact scope |
|---|---|---|
| M6A | **PASS_SCOPED** | M2 affine-flat background; fixed-frame restricted tangent family |
| M6B | **PASS_SCOPED** | Same background's source-generated boundary frame and relative Lorentz edge phase space |
| M6C | **PASS_SCOPED** | Same M5 corner; field-independent parameters; fixed embedding/orientation |
| M6D | **PASS_SCOPED** | Same M5 null-cap/null-null interfaces and opposite induced orientations |
| M6E | **PASS_SCOPED** | First-order covariant phase-space and on-shell linearized current conservation based at the UGS background |
| M6F core | **PASS_GLOBAL** | Formal non-flat first-order boundary field space; fixed representative; arbitrary admitted local (Y) with paired corner compensation and finite M3 incidence gluing |
| M6F UGS lift | **PASS_GLOBAL** | Borel complete-state recomputation and D37/SW7 countable lift on the declared M2 affine-flat regular UGS carrier; no non-flat UGS path law claimed |
| **Full M6** | **PASS_GLOBAL** | Declared UGS-generated M2 affine-flat regular Lorentzian carrier; same-source covariant phase-space and boundary closure over its M3/M5 boundary complex |

**Strict scope boundary.** The background remains the existing M2/M5 affine-flat geometry: \(F_s=0\) and \(\sigma_s=0\). This theorem closes the first-order covariant tangent system and its edge/charge/joint/representative interfaces at that background. It does not claim a finite non-flat/radiative UGS background state. That stronger nonlinear-background statement is separate and is not silently included in Full M6's ruling here.



## 9. Independent-audit convention precision

The following conventions are made explicit to prevent the boundary statements from being read more strongly than proved.

1. \(d\) is the spacetime exterior derivative and \(\delta\) is the field-space exterior derivative. Thus \(\theta_{\rm bulk}\) is a field-space 1-form valued in spacetime 3-forms, while \(\varpi_{\rm PH}\) is a field-space 2-form valued in spacetime 3-forms.
2. In M6F, \(Y\) is a field-space 1-form valued in spacetime 2-forms. Consequently \(dY\) is a field-space 1-form valued in spacetime 3-forms, and its hypersurface integral changes the corner potential by \(+\int_S Y\). The paired edge representative changes by \(-\int_S Y\).
3. The sign in the M6C Poisson-bracket identity is fixed by the cotangent-lifted Lorentz action and sign convention supplied by M6B. In particular, the infinitesimal action on the relative frame \(v\) and the corresponding coadjoint action on \(P\) are part of that convention. The charge formula by itself, without this action convention, does not determine the bracket sign. The stated algebra is for field-independent parameters; field-dependent parameters require the additional \(P_{IJ}\delta\lambda^{IJ}\) term already noted above.
4. Equation (6.1) is a conservation/balance identity including the symplectic flux through the intervening side-boundary pieces. It does not assert that each side-boundary flux vanishes. The separately defined M6B corner one-form is integrated over a 2-dimensional corner; the spacetime 3-form \(\varpi_{\rm PH}\) is integrated only over 3-dimensional hypersurface pieces.
5. The full first-order covariant tangent space is based at the same UGS background but is not asserted to be a finite UGS child state. The restricted M6A family remains a proper subspace and is not substituted for the full linearized solution space.

These are convention and scope clarifications only. They introduce no new source, metric, denominator, kernel, owner/history object, RN factor, residual type, or transition law. All residual destinations and their original masses remain unchanged.


## 10. Independent target-paper-dependence audit (2026-11-29)

The first-order Palatini–Holst variation, covariant symplectic current, Lorentz moment-map algebra, oriented joint cancellation and paired (dY) compensation in this file are derived by direct variation, field-space calculus, Stokes' theorem and the explicitly declared M6B edge action. They are not copied from the target paper's proof. The target paper supplies only the downstream interface to be matched. The constants κ and γ and the choice of Palatini–Holst functional are declared interface parameters/functional data; this proof does not claim to derive their numerical values or the target paper's constrained B-field identification from UGS.

The UGS-native background is the existing M2 affine-flat state. M6E proves the first-order tangent identities at that background, not existence of a finite non-flat/radiative UGS child family. The aggregate ruling is now PASS_GLOBAL on the exact M2 affine-flat regular Lorentzian carrier and M3/M5 boundary scope stated in §§0–9; the non-flat/radiative UGS constructor remains OPEN. No target-paper equation may be used to close that missing constructor.


## 11. Scope-corrected controlling ruling after M1 (2026-11-29)

The aggregate M6 constructor is evaluated from every complete UGS state in the declared M2 affine-flat regular Lorentzian carrier; its M2 tetrad, M5 embeddings, incidence orientations and M6B frame bundle are recomputed on each complete child state. The Borel tagged observables are pushforwards of the existing complete-state path laws, with prefix consistency and countable promotion inherited from D32–D37/UGS-SW7. The M6A–M6F components are combined at the same background and boundary complex, rather than stitched from unrelated geometries.

**Controlling ruling: Full M6 = PASS_GLOBAL on the declared UGS-generated M2 affine-flat regular Lorentzian carrier, for the same-source covariant phase-space and boundary-closure interface.** This precise carrier-global result retains the flat-background conditions (F=0), σ=0. A finite non-flat/radiative UGS background constructor and its countable lift remain OPEN as a stronger extension; the ruling does not claim globality over arbitrary first-order field configurations or every PSC/residual state. No target-paper action or result is used as proof evidence. Source, denominator, kernel, RN, owner/history, pointer/segment and positive residual masses remain unchanged.
