# M11–M12–M3/M5：原始固定截面的精确 cylinder 识别与完整 Hamiltonian 回代

- Date: 2026-12-08
- Branch: research/cce-088-first-connector-bridge
- Fixed source/root: same M2/M3/M5 regular affine Lorentzian source; EXT1 specialization R_star=(M_D,pi_star,N=101,p=0,W2.w2), with registered T/P branch selectors
- Reused inputs: M11 fixed-cut translation action and original Hamiltonian formula; M3A/M3B least-rational cap selector; M5A cap normal; M6A–M6F fixed boundary representative/orientation rules; M3/M5 fixed-cap cylinder theorem; oriented cap-sweep receipt; SW2–SW5/D32–D37 global typed cap-flow naturality
- Method: instantiate the original M11 fixed-cut translation on the already existing M3 lower cap and compose existing theorems. No new cut, flow, source, owner, kernel, measure, denominator, RN factor, or residual destination is introduced.

## 0. Result and type discipline

This report specializes the original M11 fixed-cut translation to the already existing M3 lower cap. It does not search for another cap or define a replacement M11 action.

Two distinct objects must not be conflated:

1. the geometric boundary identification
   \[
   \chi^{geom}_t:\iota_t(\Sigma)\longrightarrow\iota_0(\Sigma),
   \]
   which is a spacetime map;
2. the M11 exact boundary-potential functional \(\chi^{pot}_t\) appearing in
   \[
   H_c=H(\iota_t,t)-\Theta_t(\partial_t\iota_t)
       +\partial_t\chi^{pot}_t,
   \]
   which is a phase-space scalar/generating functional (up to the original fixed representative).

The geometric equality \(\widehat\chi_t=\chi^{geom}_t\) is proved below. It does not set \(\partial_t\chi^{pot}_t\) to zero or identify a map with a scalar functional. The latter remains the original M11 boundary term and is retained verbatim in the Hamiltonian.

## 1. Fix the M11 cut to the existing M3 lower cap

Fix one registered regular branch \(\sigma\in\{T,P\}\) on the canonical root \(R_\star\). M3A/M3B and M8-UGS-10 already give the original least-rational selector \(T_\sigma\), branch chart, anchor and strict containment bounds. Write its existing lower cap as
\[
\Sigma_\sigma^-=
\left\{t=t_{0,\sigma}-T_\sigma/4,\quad
|x-x_{c,\sigma}(t)|\le r_\star T_\sigma/4\right\}.
\]
Its already constructed embedding is
\[
\iota^{M3}_0(y)=
\left(t_{0,\sigma}-T_\sigma/4,\,
x_{c,\sigma}(t_{0,\sigma}-T_\sigma/4)+y\right).
\tag{1.1}
\]

Instantiate the original M11 fixed-cut construction at this very cut:
\[
\boxed{\Sigma^{M11}:=\Sigma_\sigma^-,
\qquad \iota^{M11}_0:=\iota^{M3}_0.}
\tag{1.2}
\]
This is a specialization of the M11 fixed-cut theorem to an already admitted compact spacelike cut; it does not change the cut after the M11 action has been defined.

The same-source M2 coframe and metric are
\[
e^0=r_\star dt,\qquad e^i=dx^i-c_\star^i dt,
\qquad
g=-r_\star^2dt^2+|dx-c_\star dt|^2.
\tag{1.3}
\]
The existing M5 future unit normal fixes the boundary-time translation vector
\[
X_\star=r_\star u_\star
=\partial_t+c_\star^i\partial_{x^i}.
\tag{1.4}
\]
Its flow, already proved by the M3/M5 fixed-cap theorem, is
\[
\phi_\tau(t,x)=(t+\tau,x+c_\star\tau).
\tag{1.5}
\]

## 2. Exact M11 physical-time parameter and moving embedding

The original M11 group parameter is the physical boundary-coordinate-time translation. On the source chart (1.3), the time coordinate changes by exactly \(\tau\) under (1.5). Therefore
\[
\boxed{t_{\rm M11}=\tau.}
\tag{2.1}
\]
The proper-time increment along the unit normal is instead
\[
d\tau_{\rm proper}=r_\star\,d\tau.
\tag{2.2}
\]
Equation (2.2) is a lapse conversion, not a redefinition of the M11 group parameter. Thus no condition \(t_{\rm M11}=r_\star\tau\) is imposed.

The M11 translated embedding is the original fixed-cut translation of (1.2):
\[
\iota^{M11}_t:=\phi_t\circ\iota^{M11}_0.
\tag{2.3}
\]
By (1.2) and the M3/M5 cap theorem,
\[
\boxed{\iota^{M11}_t=\iota^{M3}_t=\phi_t\circ\iota_0^{M3}.}
\tag{2.4}
\]
Differentiating the affine flow gives the actual nonzero moving-cut tangent
\[
\boxed{
\partial_t\iota^{M11}_t
=X_\star\circ\iota^{M11}_t
=(\partial_t+c_\star^i\partial_{x^i})\circ\iota^{M11}_t
\ne0.
}
\tag{2.5}
\]
This is an embedding-space tangent, not a tangent in the ten-dimensional affine coefficient chart. The latter remains zero under this isometry, as already proved in the fixed-cap theorem.

## 3. Exact swept cobordism and both boundary embeddings

The M11 translation cobordism of the selected cut is the swept image of its original fixed embedding:
\[
W^{M11}_t
=\{\phi_\lambda(\iota^{M11}_0(y)):
0\le\lambda\le t,\ y\in\Sigma_\sigma\},
\qquad t\ge0,
\tag{3.1}
\]
with the orientation-reversed region for \(t<0\).

Substituting (1.1) and (1.5) into (3.1) gives exactly the existing M3/M5 swept product region:
\[
\boxed{W^{M11}_t=W^{M3/M5}_t=W_t.}
\tag{3.2}
\]
Its two cap boundaries are
\[
\boxed{
\partial_-W^{M11}_t=\iota^{M11}_0(\Sigma_\sigma),
\qquad
\partial_+W^{M11}_t=\iota^{M11}_t(\Sigma_\sigma).
}
\tag{3.3}
\]
Its lateral wall is the already retained timelike cylinder
\[
\mathcal L_t=
\left\{
(t_0-T_\sigma/4+\lambda,\,
x_c(t_0-T_\sigma/4+\lambda)
 +(r_\star T_\sigma/4)n):
0\le\lambda\le t,\ n\in S^2
\right\}.
\tag{3.4}
\]
No lateral boundary is discarded or replaced by either M3 null sheet.

## 4. Original M11 geometric boundary identification

The M11 fixed-cut translation identifies each point of the translated cut with the point obtained by transporting it back along the same translation cobordism. Its map is therefore the inverse of the translation restricted to the outgoing boundary:
\[
\chi^{geom,M11}_t
:=\phi_{-t}\big|_{\iota^{M11}_t(\Sigma_\sigma)}.
\tag{4.1}
\]
The M3/M5 cap theorem already defines
\[
\widehat\chi_t
:=\phi_{-t}\big|_{\iota^{M3}_t(\Sigma_\sigma)},
\qquad
\widehat\chi_t\circ\iota^{M3}_t=\iota^{M3}_0.
\tag{4.2}
\]
Using the exact embedding identity (2.4) gives the pointwise equality
\[
\boxed{
\widehat\chi_t=\chi^{geom,M11}_t,
\qquad
\widehat\chi_t\circ\iota^{M11}_t=\iota^{M11}_0.
}
\tag{4.3}
\]
This is equality of the original fixed-cut boundary maps, not merely equality of endpoint labels.

The full geometric tuple identity is consequently
\[
\boxed{
(\iota^{M3}_0,\iota^{M3}_t,\widehat\chi_t,W^{M3/M5}_t,
\text{M3/M5 induced boundary fields and orientations})
=
(\iota^{M11}_0,\iota^{M11}_t,\chi^{geom,M11}_t,W^{M11}_t,
\text{M11 fixed-cut boundary fields and orientations})
}
\tag{4.4}
\]
on the common registered regular cap carrier.

## 5. Orientation, boundary fields and the M6 representative

The oriented cap-sweep receipt gives
\[
\det D\phi_t=+1,\quad
\phi_t^*e^I=e^I,\quad
\phi_t^*g=g.
\tag{5.1}
\]
It transports the future cap normal, outward spatial normal, induced cap metric/area form, M5 internal frame, and product orientation of the two end caps and lateral wall. The lower and upper end caps have the opposite induced cobordism orientations required by the oriented cylinder.

M6A–M6F's fixed representative and paired-\(dY\) rule are transported by the same isometry. The M6 representative-covariance receipt therefore gives the same bulk-plus-edge representative on both sides, with no unpaired \(dY\), new corner action or counterterm. This is the required boundary-field/orientation compatibility for the geometric cylinder.

This does not erase the moving-cut charge. The M6 fixed-frame covariance concerns the representative and its transported fields; (2.5) is still nonzero. The M11 moving-embedding term must be retained.

## 6. Full original M11 Hamiltonian: exact back-substitution

Substitute the proved embedding velocity (2.5) into the original M11 reduced Hamiltonian, without dropping or redefining any term:
\[
\boxed{
H^{M11}_c(\phi,t)
=
H(\iota^{M11}_t(\phi),t)
-\Theta_t\!\left(X_\star\circ\iota^{M11}_t\right)
+\partial_t\chi^{pot,M11}_t.
}
\tag{6.1}
\]
The second term is the genuine moving-embedding surface-charge contribution. The third term is the original M11 exact boundary-potential contribution. The geometric identification (4.3) does not imply that the third term vanishes.

Because (3.2)–(4.4) identify the actual cobordism and its original boundary maps, the M11 gluing action is acting on this same \(W_t\), not on an independently relabelled slab. The M11 group law, inverse/adjoint, unitary action, Stone generator and its already established Hamiltonian matching are inherited on the original M11 domain. No new operator or alternative generator is defined.

## 7. Composition with the global source-history arrow

Let \(F_t\) denote the already closed SW2–SW5/D32–D37 source-native cap-flow arrow. It transports the complete source record, all parent/suffix/interacting first-root candidates, the full \(\Lambda_E\) transition mark, every physical and typed-residual destination, the original source law, each context-specific denominator and RN provenance.

The source-history arrow and the geometric cylinder are the same source-native flow (1.5). Hence the geometric realization square commutes pointwise:
\[
\mathrm{Geom}_{M3/M5}\circ F_t
=
\mathrm{Geom}_{M3/M5}
\]
when the right-hand geometric record is read in the transported source chart. At the preparation level, M11's original action is gluing by this same \(C_{\Sigma^{M11}}(t)\). Therefore the global source-history transport is a natural realization of the already existing M11 fixed-cut arrow; it does not replace its phase or its Hilbert-space action.

The complete path-law identity
\[
(F_t^{(\infty)})_*\mathbb P_\infty=\mathbb P_\infty^t
\tag{7.1}
\]
is inherited from the SW2 G3/G4 + SW4 + SW5 + D32–D37 composition theorem. It is not reproved here, and it is not used as a substitute for M11's operator-theoretic continuity premise.

## 8. Status and exact scope

| Object | Ruling |
|---|---|
| Original M3 least-rational selector on registered \(R_\star\) T/P branches | PASS_SCOPED_INSTANCE |
| M3/M5 lower-cap embedding and nonzero moving embedding velocity | CLOSED_SCOPED |
| M11 fixed cut specialized to the same M3 lower cap | CLOSED by (1.2) |
| M11 boundary-time parameter versus affine flow parameter | CLOSED: \(t_{\rm M11}=\tau\); proper time is \(r_\star\tau\) |
| Both M11/M3 cap embeddings | Exact equality (2.4) |
| Swept region and both boundary components | Exact equality (3.2)–(3.3) |
| Geometric M11 boundary identification versus flow-induced map | Exact equality (4.3) |
| Induced orientation, normal, M5 frame and M6 fixed representative | CLOSED_SCOPED |
| Original moving-embedding Hamiltonian slot | Exact back-substitution (6.1), nonzero term retained |
| Original exact boundary-potential term | Retained as \(\partial_t\chi^{pot,M11}_t\); not conflated with the geometric map |
| SW2–SW5/D32–D37 complete typed source-history naturality | GLOBAL_PASS inherited on SW1-admitted affine source-chart carrier |
| M11 fixed-cut unitary/Stone/Hamiltonian theorem | Inherited on its original admitted fixed-cut domain; not re-proved |
| Arbitrary non-affine/non-stationary foliations | Not claimed; retain the original two-parameter propagator domain |
| Non-rotational M8 Hermitian line-connection lift | Separate M8 arrow-level obligation; not manufactured by a positive source-law arrow |

The cap-geometric conclusion is global on the common registered M3/M5 regular cap carrier and the same-root T/P instance; the source-history theorem retains its own SW1-admitted affine carrier. Their composition is asserted on the intersection of these declared carriers, not on typed residual states that have no geometric cap. Such states remain present, unchanged, in the complete D37 law.

## 9. Controlling receipts

1. GBC-U2-M11-M12-M3M5-FIXED-CAP-CYLINDER-GEOMETRIC-REALIZATION-THEOREM-2026-12-08.md
2. GBC-U2-M11-M12-M3M5-ORIENTED-CAP-SWEEP-M6-REPRESENTATIVE-COVARIANCE-RECEIPT-2026-12-08.md
3. GBC-U2-M11-M12-F089-SAME-ROOT-M3-SELECTOR-SYMBOLIC-INSTANTIATION-AND-SW4-CAP-FLOW-COMPOSITION-2026-12-08.md
4. GBC-U2-M8-M11-M12-SW2-SW4-SW5-GLOBAL-CAP-FLOW-COMPLETE-TYPED-CONTINUATION-THEOREM-2026-12-08.md
5. GBC-U2-M11_Strongly_Continuous_Unitary_Dynamics_and_Self_Adjoint_Generator_2026-11-29.md
6. GBC-U2-M11-EXT1-FIXED-CUT-BOUNDARY-IDENTIFICATION-02_2026-12-06.md
7. GBC-U2-M12-A12_Unconditional_Global_Admitted_Cylinder_Core_Restriction_Theorem_2026-12-05.md
8. GBC-U2-M6_Same_Source_Covariant_Phase_Space_and_Boundary_Closure_2026-11-29.md

**Conclusion.** The original M11 fixed-cut translation has been instantiated on the already existing M3 lower cap. Its physical boundary-time parameter is the affine flow parameter; its two embeddings, swept cobordism, geometric boundary identification, orientations and M6 representative agree with the M3/M5 cap cylinder. The full moving-embedding term is inserted into the original M11 Hamiltonian and the original exact boundary-potential term is retained. This is theorem composition on the common declared carrier, not a new M11 action and not a reopening of SW or M11's accepted operator theorem.
