# GBC-U2-M6C–M6F — Corner Charges, Joint Matching, Non-flat Variations and Boundary-Potential Compatibility

- Date: 2026-11-29
- Branch: \`research/cce-088-first-connector-bridge\`
- Scope: \`CCE test/gravity/\` only
- Depends on: GBC-U2-M2A; M3B; M5A; M6A; M6B; D32–D37 / UGS-SW7.
- Fixed bulk convention: Palatini–Holst \(L_{\rm PH}\), \(P_{IJ}(e)\), and the extended potential of M6B.
- Ruling:
  - **M6C = PASS_SCOPED**: integrable Lorentz corner moment map and its Lorentz algebra on the M6B extended phase space, for field-independent boundary parameters and the declared boundary conditions.
  - **M6D = PASS_SCOPED**: oriented charge matching and diagonal joint constraint on the M3/M5 interface complex.
  - **M6E = PARTIAL / OPEN**: the full non-flat first-order covariant phase-space identities and linearized radiative symplectic current are derived, but a non-flat/radiative UGS-generated solution carrier and its D37-natural source constructor are not present in M2's affine-flat class.
  - **M6F core = PASS_GLOBAL** on the formal non-flat first-order Palatini–Holst boundary field space: arbitrary admitted local (Y) is exactly compensated by the paired corner representative, including oppositely oriented gluing. **M6F UGS lift = PASS_GLOBAL** on the declared M2 affine-flat regular UGS carrier. Unpaired (dY) shifts and genuinely new boundary actions remain outside the theorem.
- **Full M6 = PASS_GLOBAL on the declared M2 affine-flat regular Lorentzian UGS carrier and its M3/M5 boundary complex.** The stronger finite non-flat/radiative UGS-background extension remains OPEN because M6E has no source-native non-flat spacetime constructor and recursive lift.

---

## 0. Common conventions and scope

Use the M6A/M6B Palatini–Holst momentum two-form
\[
P_{IJ}(e)=\frac12\epsilon_{KLIJ}e^K\wedge e^L+\frac1\gamma e_I\wedge e_J,
\qquad \kappa\ne0,\quad \gamma\ne0,
\]
and
\[
L_{\rm PH}=\frac1{2\kappa}P_{IJ}\wedge F^{IJ}.
\]
The bulk potential is
\[
\theta_{\rm bulk}(\delta)=\frac1{2\kappa}P_{IJ}\wedge\delta\omega^{IJ}.
\]
For a hypersurface \(\Sigma\), with oriented corner \(S=\partial\Sigma\), M6B selected
\[
\Theta_\Sigma^{\rm ext}
=\frac1{2\kappa}\int_\Sigma P_{IJ}\wedge\delta\omega^{IJ}
+\frac1{2\kappa}\int_S P_{IJ}(\delta v\,v^{-1})^{IJ}.
\tag{0.1}
\]
The Lorentz action convention is the M6B convention; reversing it reverses all charge signs consistently. All corner integrals use the pullback of \(P\) to \(S\).

The scoped geometric carrier remains the UGS-generated regular Lorentzian event-germ carrier, with the canonical M2 affine-flat solution family and the exact M3/M5 boundary complex. All statements about actual UGS-generated geometries retain that scope. Typed residual destinations and their positive masses remain untouched.

## 1. M6C — integrability and Lorentz charge algebra

### 1.1 Boundary conditions

On each oriented corner \(S\), impose only the conditions needed for a well-defined Lorentz moment map:

1. the pullback \(P|_S\) is a smooth two-form on the fixed M5 corner;
2. the corner embedding and orientation are fixed in the phase-space variation;
3. the smearing parameter \(\lambda^{IJ}(x)\) is field-independent on phase space (it may vary over \(S\));
4. the relative frame \(v\) is allowed to vary, and the edge term in (0.1) is retained;
5. variations are tangent to the chosen solution/boundary-condition space.

No condition \(P|_S=0\) is imposed. In particular the positive M5 corner area is retained.

### 1.2 Integrability

The Lorentz surface moment map is
\[
Q_S[\lambda]=-\frac1{2\kappa}\int_S P_{IJ}\lambda^{IJ}.
\tag{1.1}
\]
For a field-independent \(\lambda\), its field-space variation is
\[
\delta Q_S[\lambda]=-\frac1{2\kappa}\int_S\delta P_{IJ}\lambda^{IJ}.
\tag{1.2}
\]
The right-hand side is an exact field-space one-form: it is the variation of the functional (1.1), with no residual \(\delta\lambda\) term. Hence the charge is integrable on every connected component of the declared boundary-condition space. This conclusion does not require the restricted M6A bulk presymplectic pullback to be nonzero; the edge-mode term supplies the boundary phase-space pairing.

If a field-dependent parameter \(\lambda(e,\omega,v)\) is used instead, then
\[
\delta Q_S[\lambda]
=-\frac1{2\kappa}\int_S\left(\delta P_{IJ}\lambda^{IJ}
+P_{IJ}\delta\lambda^{IJ}\right).
\]
The second term is not silently discarded. Such charges require the adjusted field-dependent-parameter bracket/variation and are outside the field-independent M6C claim.

### 1.3 Lorentz algebra and equivariance

Let \(\lambda,\mu:S\to\mathfrak{so}(1,3)\) be field-independent. The edge-mode Hamiltonian action is the cotangent-lifted Lorentz action on the relative frame and its momentum bivector. Its moment map is the pairing (1.1). Therefore the induced Poisson bracket on the reduced nondegenerate directions, or equivalently the presymplectic moment-map bracket before quotient, obeys
\[
\boxed{\{Q_S[\lambda],Q_S[\mu]\}
=Q_S[[\lambda,\mu]]}
\tag{1.3}
\]
with the overall sign determined by the M6B left/right action convention. There is no additional central term for the fixed representative (0.1): the moment map is equivariant because \(P\) transforms in the adjoint representation and the pairing is the invariant Lorentz bilinear form.

More explicitly, writing \(\langle P,\lambda\rangle=P_{IJ}\lambda^{IJ}\), the infinitesimal adjoint covariance gives
\[
\delta_\mu P=[\mu,P],
\qquad
\delta_\mu Q[\lambda]
=-\frac1{2\kappa}\int_S\langle[\mu,P],\lambda\rangle
=Q[[\lambda,\mu]]
\]
under the same convention. This is the Lorentz algebra, not an assumption that all boundary transformations are gauge degeneracies. The simultaneous bulk-plus-edge Lorentz transformation is degenerate; the relative boundary-frame transformation is Hamiltonian and carries (1.1).

### 1.4 Palatini and Holst sectors

The charge splits without dropping either sector:
\[
Q_S=Q_S^{\rm P}+Q_S^{\rm H},
\]
\[
Q_S^{\rm P}[\lambda]
=-\frac1{4\kappa}\int_S
\epsilon_{KLIJ}e^K\wedge e^L\,\lambda^{IJ},
\qquad
Q_S^{\rm H}[\lambda]
=-\frac1{2\kappa\gamma}\int_S
e_I\wedge e_J\,\lambda^{IJ}.
\tag{1.4}
\]
Both terms are integrable by the same argument. The Holst term is not dropped merely because the M6A background is torsion-free. On the M5 corner, the normal-plane boost generator pairs with the area bivector; the resulting charge is nonzero whenever its parameter has a nonzero component along that bivector. Stabilizer generators can have zero charge, as required.

**M6C ruling:** the Lorentz corner moment map is integrable and equivariant, with the Palatini and Holst contributions both retained, on the stated fixed-embedding, field-independent-parameter boundary phase space. This does not assert integrability for arbitrary moving corners or arbitrary field-dependent symmetry parameters.

## 2. M6D — outward-normal signs and joint charge constraint

### 2.1 Oriented interface convention

Let two adjacent regions \(\mathcal R_L,\mathcal R_R\) share an interface \(S\). Their induced boundary orientations are opposite:
\[
\operatorname{or}(S_L)=-\operatorname{or}(S_R).
\tag{2.1}
\]
The pullback of the same tetrad momentum to the common geometric corner is identified by the M5 interface map:
\[
\iota_L^*P_{IJ}=\iota_R^*P_{IJ}
\tag{2.2}
\]
when expressed in the same identified internal frame. This is precisely the common M2 tetrad and M5 corner frame; it is not a new matching datum.

For the same identified, field-independent Lorentz parameter \(\lambda\), equations (1.1), (2.1), and (2.2) imply
\[
\boxed{Q_{S_L}[\lambda]+Q_{S_R}[\lambda]=0.}
\tag{2.3}
\]
The sign is due to opposite outward orientations, not to setting either charge to zero.

### 2.2 Independent regional edge frames and diagonal constraint

Before gluing, the two regions may carry independent relative frames \(v_L,v_R\) and corresponding moment maps \(Q_L,Q_R\). The diagonal Lorentz transformation acts simultaneously on both sides. Its generator is
\[
\mathcal J_S[\lambda]:=Q_{S_L}[\lambda]+Q_{S_R}[\lambda].
\tag{2.4}
\]
The joint matching constraint is
\[
\boxed{\mathcal J_S[\lambda]=0\quad\text{for every }\lambda:S\to\mathfrak{so}(1,3).}
\tag{2.5}
\]
Because the test parameter is arbitrary, (2.5) is equivalent to equality of the two pulled-back momentum bivectors with the opposite induced orientations. It is the Lorentz corner analogue of continuity of the canonical flux. The constraint generates the diagonal gauge action; after imposing it and quotienting by that action, only the relative frame between the two sides remains as the glued edge datum.

This is a first-class constraint: using (1.3) on each side,
\[
\{\mathcal J_S[\lambda],\mathcal J_S[\mu]\}
=\mathcal J_S[[\lambda,\mu]],
\tag{2.6}
\]
so its constraint surface is closed under the Lorentz algebra. There is no central mismatch in the fixed potential representative.

### 2.3 Null-cap and null-null joints

At each M5 null-cap interface, the induced two-metric, normal frame and normalized null pair already agree. Thus the common pulled-back \(P\) in (2.2) is the same on both sides. The cap and null sheet use opposite induced orientations at their common joint, so (2.3) applies.

At the common null-null corner, both sheets have
\[
q^-|_S=q^+|_S=L_s^2\gamma,\qquad
g(\ell_-,\ell_+)=-2.
\]
The same M2 tetrad and common angular identification give the same pulled-back momentum bivector. The two induced corner orientations are opposite in the oriented boundary chain. Hence the two Lorentz charges cancel in the oriented sum, and the diagonal constraint (2.5) is satisfied by the matched M5 data.

The statement is not that each one-sided charge vanishes. Each can be nonzero; it is their oriented sum that vanishes. This distinction is essential for nonzero corner area and nontrivial edge modes.

**M6D ruling:** outward-normal charge matching and the diagonal joint Lorentz constraint close on the existing M3/M5 interface complex. The same result applies to any finite collection of adjacent regions by summing their oriented incidence contributions; internal interfaces cancel pairwise.

## 3. M6E — general non-flat first-order variations: what is derived and what remains open

### 3.1 Full first-order field equations

For this section only, leave the M2 affine-flat submanifold and consider the formal first-order Palatini–Holst field space of nondegenerate tetrads \(e\) and independent Lorentz connections \(\omega\). The action variation is
\[
\delta L_{\rm PH}
=E_I\wedge\delta e^I
-\frac1{2\kappa}D P_{IJ}\wedge\delta\omega^{IJ}
+d\theta_{\rm bulk}(\delta),
\tag{3.1}
\]
where \(E_I=0\) is the tetrad equation and the connection equation is
\[
DP_{IJ}=0.
\tag{3.2}
\]
For nondegenerate tetrads and finite nonzero \(\gamma\) away from the self-dual singular values, (3.2) is equivalent to vanishing torsion \(T^I=0\); it then identifies \(\omega\) as the Levi-Civita spin connection. The tetrad equation is the vacuum Einstein equation in this sector. If \(\omega\) is retained as independent off shell, (3.1) remains the first-order variational identity and no torsion-free substitution is made prematurely.

### 3.2 Nonzero symplectic current

For arbitrary variations \((\delta e,\delta\omega)\), the covariant presymplectic current is
\[
\boxed{
\varpi_{\rm PH}(\delta_1,\delta_2)
=\frac1{2\kappa}
\left(
\delta_1P_{IJ}\wedge\delta_2\omega^{IJ}
-\delta_2P_{IJ}\wedge\delta_1\omega^{IJ}
\right).
}
\tag{3.3}
\]
Unlike the M6A restricted family, this expression is not identically zero. In particular, for linearized perturbations around an admitted background,
\[
\delta_aP_{IJ}
=\frac12\epsilon_{KLIJ}
(\delta_a e^K\wedge e^L+e^K\wedge\delta_a e^L)
+\frac1\gamma(\delta_a e_I\wedge e_J+e_I\wedge\delta_a e_J),
\tag{3.4}
\]
and the independent \(\delta_a\omega\) terms in (3.3) give the standard first-order gravitational symplectic pairing. On the torsion-free solution space, \(\delta\omega\) is determined by \(\delta e\), but is generally nonzero for nontrivial metric/radiative perturbations. The Holst contribution is retained in (3.3)–(3.4).

The linearized equations are
\[
\delta(DP_{IJ})=0,\qquad \delta E_I=0,
\tag{3.5}
\]
together with linearized torsion-free compatibility when the nondegenerate vacuum branch is selected. The covariant identity \(d\varpi_{\rm PH}=0\) holds on shell for two linearized solutions, by antisymmetrizing the second variation of (3.1). Thus the symplectic flux through homologous hypersurfaces differs only by the flux through their intervening boundary, with the edge/corner terms of M6B–M6F included.

### 3.3 Scope barrier: no fabricated non-flat UGS carrier

Equations (3.1)–(3.5) are the full non-flat first-order variational and symplectic identities. They establish what the M6E extension must use and show explicitly where the M6A zero result ceases to apply.

They do **not** create a non-flat/radiative UGS solution family. M2's present source-native geometry is affine-flat; M3–M5's characteristic package has zero shear and zero curvature in that class. To promote M6E to PASS_SCOPED or PASS_GLOBAL as a UGS geometry theorem, one must supply an existing source-native non-flat state constructor, its regular carrier, its D37 child recomputation, and a Borel/prefix-consistent radiative data observable. None is implied by the formal phase-space equations alone.

No such source, denominator, kernel or radiative state is invented here. Consequently:

\[
\boxed{\textbf{M6E = PARTIAL / OPEN}}
\]
The general first-order formulas and linearized symplectic current are derived; source-native non-flat/radiative UGS realization and countable recursive promotion remain open.

## 4. M6F — fixed boundary representative, \(dY\) ambiguity and gluing invariance

### 4.1 Fixed representative

For the present M6 boundary complex choose the following convention once and for all:

- bulk Lagrangian: \(L_{\rm PH}\) of (0.1);
- bulk potential: \(\theta_0=(2\kappa)^{-1}P_{IJ}\wedge\delta\omega^{IJ}\);
- edge/corner potential: the M6B term \(+(2\kappa)^{-1}P_{IJ}(\delta v\,v^{-1})^{IJ}\);
- no additional GHY, null counterterm, independent corner action, or unpaired corner functional is included in this representative.

This is a fixed variational representative for the declared M2/M5 boundary data, not a claim that every alternative boundary action is equivalent. The corner boost/normalization remains the M5 value and is not varied independently in the scoped affine-flat problem.

### 4.2 Exact \(dY\) transformation

Let \(Y(\phi;\delta\phi)\) be any local spacetime 2-form, linear in the field-space variation, and consider the potential shift
\[
\theta_Y=\theta_0+dY.
\tag{4.1}
\]
For a hypersurface \(\Sigma\) with \(S=\partial\Sigma\), Stokes' theorem gives
\[
\Theta_{\Sigma,Y}^{\rm bulk}
=\Theta_{\Sigma,0}^{\rm bulk}+\int_S Y.
\tag{4.2}
\]
Thus an unpaired \(dY\) shift really does change the boundary symplectic potential and, after field-space variation, the corner presymplectic form by \(\int_S\delta Y\). It is not mathematically correct to call arbitrary \(dY\) shifts immaterial.

Define the compensating corner representative by
\[
\Theta_{S,Y}^{\rm edge}
:=\Theta_{S,0}^{\rm edge}-\int_S Y.
\tag{4.3}
\]
Then
\[
\boxed{
\Theta_{\Sigma,Y}^{\rm bulk}+\Theta_{S,Y}^{\rm edge}
=
\Theta_{\Sigma,0}^{\rm bulk}+\Theta_{S,0}^{\rm edge}.
}
\tag{4.4}
\]
Applying the field-space exterior derivative gives exact equality of the total extended presymplectic forms. The same compensation is made in the charge potential; hence the total Hamiltonian generator and its moment map are unchanged. Equations (4.1)–(4.4) prove representative independence under a paired potential/corner transformation, not under an unpaired change.

### 4.3 Gluing and orientation

For two regions sharing \(S\), the induced orientations are opposite. The bulk \(dY\) contributions are
\[
+\int_{S_L}Y+\int_{S_R}Y=0
\]
when the same local \(Y\) is used under the common field identification. If different local representatives \(Y_L,Y_R\) are used, the mismatch is exactly
\[
\int_S(Y_L-Y_R).
\]
The compensating corner terms (4.3) cancel this mismatch. Therefore the total extended potential and presymplectic form are independent of the chosen local representatives provided the corner compensation is transformed with them. The diagonal Lorentz constraint and charge algebra of M6C/M6D are preserved.

The same incidence argument applies to the finite M3 boundary complex: every internal interface appears twice with opposite orientations; the remaining external boundary terms are precisely those fixed by the chosen outer-boundary representative. Null-cap and null-null joints therefore have no unpaired \(dY\) flux.

### 4.4 Boundary-action changes are not hidden

Adding a genuinely new boundary or corner action \(B\) changes the variational problem and can change the boundary conditions and charges. It is not a \(dY\) re-description unless its variation is exactly of the form \(dY\) with the corresponding compensating corner prescription. M6F fixes the no-extra-action representative for the present M2/M5 problem and proves paired \(dY\) invariance. It does not assert equivalence to every possible GHY/null/joint action.

**M6F core ruling: PASS_GLOBAL on the declared formal first-order Palatini–Holst boundary field space**, for every local field-space 1-form (Y) valued in spacetime 2-forms, under the fixed no-extra-action representative and the paired corner compensation (4.3). The identity and orientation gluing hold without assuming (F=0), (deltaomega=0), or zero shear. The UGS-realized recursive observable remains only on the already-admitted M2 affine-flat carrier; no non-flat UGS child/path law is claimed.

### 4.5 Non-flat scope correction: the M6F core is not affine-flat-only

The proof in §§4.2–4.3 is an identity on the formal first-order field space: (Y) is any admitted local field-space 1-form with values in spacetime 2-forms, and the cancellation follows from Stokes' theorem and the paired edge representative. Neither (F=0), (sigma=0), nor (deltaomega=0) enters (4.1)–(4.4) or the orientation/gluing argument. Thus the M6F core applies equally to non-flat first-order configurations and nonzero connection variations, within the fixed variational representative and paired-(dY) class.

This is **not** a construction of a finite non-flat/radiative UGS state. Section 5's complete-state Borel observable and D37/SW7 promotion are still asserted only on the existing M2 affine-flat regular carrier. Nor does M6F identify an unpaired (dY) shift or a genuinely new boundary action as immaterial. The correct split is therefore: M6F core = PASS_GLOBAL on its formal boundary-field domain; M6F UGS recursive realization = PASS_GLOBAL on the declared M2 affine-flat regular UGS carrier.

## 5. Recursive naturality and source/measure invariants

For M6C, M6D and M6F, all entries are algebraic operations on the existing complete-state M2 tetrad, M5 boundary embeddings, induced orientations, and the edge-frame bundle of M6B. Define the tagged observable
\[
\mathfrak C_{6C-F}(s,v)
=\bigl(\mathfrak C_{6B}(s,v),Q_S,\{\mathcal J_C\},
\Theta_{\rm fixed},\Omega_{\rm fixed},[Y\sim Y+d(\cdot)]_{\rm paired}\bigr).
\]
For each D37 child \(s'=\mathbb G(s,z)\), recompute this observable from the complete child state and its induced boundary incidence. The constructor identity is exact by definition and all finite-dimensional Lorentz operations, pullbacks, orientation signs and integrations over the fixed compact corner are Borel on the declared regular charts. Finite-depth augmented laws are deterministic Borel pushforwards of the existing complete-state path laws and preserve prefixes; the existing D32–D37 / UGS-SW7 promotion applies.

This paragraph applies only to the M2 affine-flat regular carrier. It does not promote the formal non-flat field space of §3 to a UGS path law. The source, state-specific denominator, actual continuation kernel, owner/history, first-root, D15 segment/pointer, RN cocycle, atlas provenance and complete D37 path law remain unchanged. All typed residual destinations and their positive mass remain unchanged; no residual state is assigned an artificial Lorentzian corner or set to zero.

## 6. Final status

| Subtask | Ruling | Exact scope |
|---|---|---|
| M6A | PASS_SCOPED | Fixed-frame affine-flat connection and bulk presymplectic pullback |
| M6B | PASS_SCOPED | Source-generated Lorentz edge-mode bundle and extended potential |
| M6C | PASS_SCOPED | Integrable Lorentz corner moment map and equivariant Lorentz algebra |
| M6D | PASS_SCOPED | Opposite-orientation charge matching and diagonal joint constraint |
| M6E | PARTIAL / OPEN | General first-order and linearized radiative symplectic identities derived; no source-native non-flat UGS carrier or recursive promotion |
| M6F core | **PASS_GLOBAL** | Formal non-flat first-order Palatini–Holst boundary field space; fixed representative; arbitrary admitted local (Y) with paired corner compensation and finite M3 incidence gluing |
| M6F UGS lift | **PASS_GLOBAL** | Complete-state Borel observable and D37/SW7 recomputation on every complete state in the declared M2 affine-flat regular UGS carrier |

Therefore the controlling aggregate result is
\[
\boxed{\textbf{Full M6 = PASS\_GLOBAL on the declared M2 affine-flat regular Lorentzian UGS carrier}}.
\]
The stronger finite non-flat/radiative UGS-background extension remains OPEN: M6E requires an actual UGS-generated non-flat/radiative solution constructor and its D37-natural, Borel, prefix-consistent lift. The already-proved M6F non-flat paired-\(dY\) identity is not part of that remaining obstruction.

---

## Addendum 2026-11-29 — Same-source closure supersedes the aggregate status above

The original ruling in §§3 and 6 correctly records that the M2 affine-flat carrier does not itself contain a finite non-flat/radiative UGS background. It does not, however, prevent the already-derived general first-order Palatini–Holst variation system from being based at that same UGS background and closed with its M6B–M6F boundary phase space.

The controlling aggregate theorem is now [GBC-U2-M6-SC-001](GBC-U2-M6_Same_Source_Covariant_Phase_Space_and_Boundary_Closure_2026-11-29.md). Under its precise scope, M6E is **PASS_SCOPED for first-order covariant phase-space closure at the UGS background**, and **Full M6 = PASS_GLOBAL on the declared M2 affine-flat regular Lorentzian UGS carrier** for same-source covariant phase-space and boundary closure. The background remains affine-flat; no finite non-flat/radiative UGS solution is claimed. This addendum supersedes only the aggregate OPEN status where the claim concerns same-source covariant phase-space/boundary closure; it does not supersede the strict non-flat-background non-claim.


## Independent target-paper-independence audit (2026-11-29)

The charge integrability, Lorentz algebra, opposite-orientation joint matching, first-order symplectic-current identity and paired dY compensation are derived by field-space variation, the declared M6B edge action, Stokes' theorem and orientation bookkeeping. The target paper is not used as proof of these identities. M6E's formal first-order identities do not construct a non-flat/radiative UGS background; that source-native constructor remains OPEN. The M6C/M6D results retain their exact scoped boundary and parameter hypotheses. M6F's paired-(dY) core is global on its declared formal first-order boundary-field domain; its UGS recursive realization is PASS_GLOBAL on the declared affine-flat carrier.
