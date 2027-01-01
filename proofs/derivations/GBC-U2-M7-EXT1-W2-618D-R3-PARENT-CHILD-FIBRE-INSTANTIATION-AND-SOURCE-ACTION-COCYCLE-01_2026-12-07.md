# M7–EXT1–W2–618D：R3 parent-child fibre instantiation and exact source-action cocycle

- Date: 2026-12-07
- Branch: research/cce-088-first-connector-bridge
- Fixed source identity: MotherID sha256:40aaf8e4c7a1a2f34668caf7101e5a3bbc63cbb4910e549fa480d476def1e51f
- Canonical M7 root: \(R_\star=(M_D,\pi_\star,N=101,p=0,W2.w2)\)
- Instance tested: the registered EXT1–W2–618D common-source component and its ordered parent-dependent \(d_2\) conditional fibre, with scope restricted to the certified 618D D-star parent patch and the registered common-source/owner-coordinate crosswalk.
- Method: exact theorem back-substitution and symbolic instance evaluation; no new source, mark, kernel, denominator, RN factor, local numerical reconstruction, residual deletion/renormalization, Actions/CI/runner, or frozen SCG/HCWS edits.

---

## 0. Result

This report performs the requested parent-child fibre-diagram test on the actual EXT1–W2–618D insertion instance.

**A concrete result is obtained:** on the registered \(d_2\) parent-child fibre, the original source action has an exact, strictly positive parent-to-child increment
\[
\boxed{\Delta_{\rm src}(h,d_2)
=\mathcal A_{\rm GC}(h\!\cdot\!d_2)-\mathcal A_{\rm GC}(h)
=-\log R_{2|1}(h;d_2)>0.}
\]
This is not an abstract possible defect. It is the actual conditional partition-ratio cocycle of the 618D parent-dependent second insertion.

Composing the already-proved statewise intrinsic B/P equivalence gives a canonical B/P fibre identification that holds the P-field, independent connection and registered M6 boundary representative fixed. On this map the PH/M6 contribution is unchanged, while the source action changes by \(-\log R_{2|1}>0\). Therefore **the statewise B/P fibre equivalence alone is not an action-natural parent-to-child map for the full source-coupled M7 action.**

The actual UGS geometric child map is a different candidate: it recomputes the child coframe from the complete child state. Its PH/M6 action increment has not been evaluated in the controlling files. The exact compensation it would have to supply is now identified:
\[
\boxed{
\Delta_{\rm PH+M6}^{R3}(h,d_2)
=\log R_{2|1}(h;d_2)
}
\]
up to the already fixed M6F paired boundary representative, with the corresponding first-variation identity. No inspected theorem proves this compensation. Consequently the source-action cocycle theorem and the failure of the naive B/P lift are CLOSED on the tested fibre; the full geometric R3 PH/M6/ADM lift remains OPEN.

This is a useful instance-level discriminator: it tells us precisely what the actual geometric lift must cancel, and rules out simply identifying the parent and child through the statewise B/P isomorphisms.

## 1. The actual parent-child fibre used

The 618D D-star parent-fibre crosswalk theorem fixes
\[
Y=(a_0,\ldots,a_{99},b),\qquad
Y_E=Y\cup\{d_1\},
\]
and the ordered second insertion \(d_2\). Its native chart is
\[
618=606+6+6,
\]
with the last six coordinates the \(d_2\) conditional fibre. The parent-dependent insertion measure and full same-parent normalizer are
\[
\mathsf I_{2|1}(h,dz)
=\mu\,\mathbf1_{\mathsf A_E(h)}(z)f_0(z)
R_{2|1}(h;z)\,dz,
\]
\[
R_{2|1}(h;z)
=\frac{\mathcal Z_\epsilon(F_{Y_E}\cup Q_z)}
{\mathcal Z_\epsilon(F_{Y_E})},
\qquad
\lambda_E(h)=\mathsf I_{2|1}(h,\mathsf X).
\]
Only \(\mathsf I_{2|1}/\lambda_E\) is the Palm probability kernel. The insertion intensity itself is not normalized a second time.

On the certified nonempty \(H_*\times D_{*,2}^{\delta_z}\) patch, the crosswalk theorem proves:
- \(d_2\) is an actual hard-core-admissible child of the same parent \(h=(Y,d_1)\);
- the six-dimensional \(d_2\) source fibre is nonempty and has strictly positive ordered factorial insertion mass;
- the full same-parent \(\lambda_E(h)\) is strictly positive and finite;
- the original ordered convention has no \(1/2!\);
- the complete parent denominator and its RN provenance are retained.

The 2026-12-06 EXT1–W2–618D same-source generator-output theorem identifies the registered 618D native chart, EXT1 ordered physical marks and W2 adjacent-offset coordinates as coordinate views/restrictions of the same registered physical source record. It places the complete child constructor and its parent-dependent kernel in the same D37 generator, preserving owner, history, denominator/RN provenance and typed physical/terminal/residual destinations. This is the common-source domain used here; no claim is made beyond its registered overlap.

## 2. The source-action increment is an exact 618D identity

The original M7 source action is
\[
\mathcal A_{\rm GC}(s)=-\log\mathcal Z_\epsilon(F_s).
\]
For the actual \(d_2\) child,
\[
F_{h\cdot d_2}=F_{Y_E}\cup Q_{d_2}.
\]
Therefore, with no change of source or normalizer,
\[
\begin{aligned}
\Delta_{\rm src}(h,d_2)
&=-\log\mathcal Z_\epsilon(F_{Y_E}\cup Q_{d_2})
+\log\mathcal Z_\epsilon(F_{Y_E})\\
&=-\log\left(
\frac{\mathcal Z_\epsilon(F_{Y_E}\cup Q_{d_2})}
{\mathcal Z_\epsilon(F_{Y_E})}
\right)\\
&=-\log R_{2|1}(h;d_2).
\end{aligned}
\tag{2.1}
\]

### Strict positivity on the registered positive-source fibre

The \(d_2\) patch is an open subset of the hard-core-admissible domain, and \(f_0\) is strictly positive on the registered source patch. Since \(d_2\) is strictly outside every existing forbidden exclusion ball, there is a nonempty open neighbourhood \(W\) of the inserted phase-space point contained in the newly forbidden part \(Q_{d_2}\setminus F_{Y_E}\), after shrinking the neighbourhood if needed. The original residual grand-canonical source law assigns positive mass to configurations with at least one residual point in \(W\). Hence
\[
\mathbb P_{F_{Y_E}}\{N(Q_{d_2}\setminus F_{Y_E})>0\}>0,
\]
and the void-ratio identity gives
\[
0<R_{2|1}(h;d_2)<1.
\]
The registered partition-ratio bound also gives \(R_{2|1}\ge e^{-\mu}>0\). Thus
\[
\boxed{0<\Delta_{\rm src}(h,d_2)\le\mu<\infty.}
\tag{2.2}
\]
The strict inequality uses the positive-source, open admissible \(d_2\) patch; it is not inferred merely from \(R\le1\).

This is exactly the one-owner insertion cocycle already identified by 2D6E-A/D, now evaluated on the actual 618D \(d_2\) parent-child fibre. It does not replace \(\lambda_E\), \(Z_\epsilon(F_{Y_E})\), the W2 denominator, or any Palm normalizer.

## 3. Put the B/P fibre diagram on the same parent and child

For each registered regular branch \(\sigma\), the intrinsic UGS theorem supplies the statewise invertible map
\[
L_{\sigma,s}:B_\sigma(s)\longrightarrow P_\sigma(s),
\qquad P=L_{\sigma,s}B.
\]
For the parent \(h\) and child \(h'=h\cdot d_2\), the canonical common-P fibre identification is
\[
\boxed{
\Phi^{BP}_{h,h'}
=L_{\sigma,h'}^{-1}\circ L_{\sigma,h}.
}
\tag{3.1}
\]
On the common regular branch it is a differentiable fibre isomorphism. By construction,
\[
L_{\sigma,h'}\bigl(\Phi^{BP}_{h,h'}B\bigr)
=L_{\sigma,h}B=P.
\]
Keep the independent connection \(\omega\), the M6 relative boundary frame, orientation and paired-\(dY\) representative fixed on the common boundary overlap. Then the M6 Palatini–Holst bulk functional and its registered boundary/presymplectic representative are the same on the two sides of this identification.

The full action comparison on this particular B/P identification is consequently
\[
\boxed{
S_{h'}^{\rm tot}[\Phi^{BP}_{h,h'}(B,\omega)]
-S_h^{\rm tot}[B,\omega]
=-\log R_{2|1}(h;d_2)\ne0.
}
\tag{3.2}
\]

**Instance test outcome:** the canonical B/P parent-child fibre identification is not a natural transformation of the full source-coupled M7 action. It preserves the PH/M6 variables by construction, but the original source free energy changes by the strictly positive insertion cost. This does not contradict the already-proved B/P theorem: that theorem is an equivalence between B and P descriptions *within each fixed state fibre*, not an invariance theorem between different source states.

No ADM conclusion is inferred from (3.1) alone. In particular, the common-P identification is not silently identified with the actual UGS child-coframe recomputation.

## 4. The actual UGS geometric child map and the exact compensation test

The actual R3 map is
\[
h'=\mathbb G(h,d_2),
\]
with child geometry recomputed from the complete child state. The same-source generator-output theorem supplies, on its admitted differentiable stratum,
\[
D_u\mathbb E[\Psi(\mathbb G_n)]
=
\mathbb E[D\Psi(\mathbb G_n)[D_u\mathbb G_n]]
+\operatorname{Cov}_{\Lambda_{n,s}}(\Psi\circ\mathbb G_n,S_u)
+\beta_{u,n}[\Psi\circ\mathbb G_n].
\]
The source-to-coframe/M6 output is also already explicit:
\[
D_u e=D\mathfrak e(X_n)[D_uX_n],
\qquad
D_uP_{IJ}=D(P_{IJ})(e)[D_ue],
\]
with the registered M6 moment-map response.

These identities are real parent-to-child output differentials. They do not, by themselves, give a map on the independent connection variable or prove the PH/M6/ADM action identity. On the actual 618D \(d_2\) edge, the missing scalar action comparison is now concrete. If \(\Phi^{geom}_{h,d_2}\) denotes a lift agreeing with the actual child coframe and extending to the connection and full boundary/initial-data complex, it must satisfy
\[
\begin{aligned}
0
&=S_{h'}^{\rm tot}[\Phi^{geom}z]-S_h^{\rm tot}[z]
-C_{\partial}^{M6}(h,d_2;z)\\
&=\Delta_{\rm PH+M6}^{R3}(h,d_2;z)
-\log R_{2|1}(h;d_2)
-C_{\partial}^{M6}(h,d_2;z),
\end{aligned}
\tag{4.1}
\]
where \(\Delta_{\rm PH+M6}^{R3}\) is the actual parent-to-child increment of the PH bulk plus the already registered M6 boundary representative, and \(D_zC_{\partial}^{M6}\) must be exactly the M6F paired edge/corner/interface first-variation representative. In the strict total-action equality convention \(C_{\partial}^{M6}=0\), this reduces to
\[
\boxed{\Delta_{\rm PH+M6}^{R3}(h,d_2;z)=\log R_{2|1}(h;d_2).}
\tag{4.2}
\]

Thus the source insertion cost is the exact amount the PH/M6 sector must compensate. Since \(0<R_{2|1}<1\), the required PH/M6 increment is strictly negative. This is the direct instance-level test equation; it is not a freely selectable counterterm.

The current repository supplies the statewise M6 recomputation and the M6F paired-\(dY\) representative, but it does not evaluate \(\Delta_{\rm PH+M6}^{R3}\) for the actual 618D child coframe/connection map or show (4.1). Nor does the source-output differential theorem identify its score-plus-boundary response with this action increment. Accordingly the actual geometric-lift test returns **OPEN**, with its exact target now exposed.

## 5. Defect-level form of the result

On a common differentiable field chart, let
\[
\mathfrak D_s=D S_s^{\rm tot}
\]
be the complete PH/M6 variational covector, with ADM constraints separately transported. For any candidate child lift \(\Phi\), the exact defect mismatch is
\[
\boxed{
D\Phi^*\mathfrak D_{h'}(\Phi z)-\mathfrak D_h(z)
=
D_z\!\left[
\Delta_{\rm PH+M6}^{R3}(h,d_2;z)
-\log R_{2|1}(h;d_2)
\right],
}
\tag{5.1}
\]
when the source action is evaluated on the same registered common field chart. If the M6 boundary representative is kept separately, its prescribed M6F term is included on the right and must not be dropped.

For the canonical common-P B/P identification, the PH/M6 increment is zero, so the source-action term in (5.1) is the explicit insertion cocycle. Hence this candidate does not establish the full parent-child defect intertwiner. For the actual geometric lift, (5.1) reduces the test to the exact PH/M6 compensation and boundary matching in (4.1).

The same-mark output-response theorem remains useful: once the geometric field map is identified, its direct child-output derivative, centered score covariance and signed moving-boundary term must be evaluated as one source-native derivative. The signed boundary channel and every terminal/typed-residual destination remain intact.

## 6. What this test closes—and what it does not

| Statement | Status after this instance test |
|---|---|
| Registered EXT1–W2–618D same-source/owner-coordinate common component | PASS_SCOPED |
| Actual 618D \(d_2\) parent-dependent source fibre and complete same-parent normalizer | PASS_SCOPED |
| Exact parent-to-child source-action increment \(-\log R_{2|1}\) | PROVED on the registered \(d_2\) fibre |
| Strict positivity and finiteness of that insertion action increment | PROVED on the positive-source admissible patch |
| Statewise intrinsic B/P action and solution-fibre equivalence | PASS_SCOPED, each fixed state/branch |
| Canonical common-P parent-child B/P identification | PROVED as a fibre isomorphism |
| Full source-coupled action naturality of that B/P identification | REFUTED on the tested fibre by (3.2) |
| Actual UGS child coframe output differential | PASS_SCOPED on its declared differentiable regular stratum |
| Actual R3 map on independent PH connection plus full M6/ADM complex | OPEN |
| PH/M6 compensation equation (4.1)/(4.2) on the actual 618D geometric child map | OPEN |
| Complete parent-child PH/M6/ADM defect intertwining | OPEN as an instantiated identity |
| On-shell parent-to-child transfer for the actual M7 source-coupled branch | OPEN pending that identity and the original on-shell parent witness |
| D37 countable promotion once the complete-kernel on-shell invariance is proved | PROVED_CONDITIONAL; inherited |

This report does not infer that no action-natural lift can exist. It proves that the statewise B/P identification is not that lift and computes the exact source cocycle that any successful geometric lift must compensate.

## 7. Controlling repository results

1. EXT1/CCE-093E 618D D-star parent-fibre crosswalk theorem, 2026-11-26: actual \(606+6+6\) parent/first-birth/\(d_2\) fibre, ordered insertion intensity, same-parent denominator and positive D-star subfibre.
2. EXT1/CCE-093E 618D source-measure positive-mass theorem, 2026-11-26: strict positivity of the registered ordered factorial source measure and full hard-core second-birth intensity.
3. GBC-U2-M7-2D6E-A, 2026-11-30: exact one-owner insertion identity and strict non-descent of the original partition functional through a local metric-only germ quotient.
4. GBC-U2-M7-2D6E-D/E/F: original source free energy, owner-once covector, Hilbert tensor and source-coupled PH action/operator.
5. GBC-U2-M7-UGS-BP-OnShell-Intrinsic-Constrained-Closure, 2026-12-03: branchwise invertible intrinsic B/P action, first-variation, presymplectic and M6 boundary equivalence on each fixed state fibre; explicit distinction between M6 pure-PH on-shell and M7 source-coupled on-shell.
6. EXT1–W2–618D UGS same-source generator-output trace, 2026-12-06: same primitive mark, same mother kernel, child-output differential, score covariance and signed moving-boundary response; H4 actual same-root on-shell PH lift remains open.
7. M7-PH-04D, Theorem 5.1: conditional R3 action/boundary naturality theorem; actual R3 field lift and action identity not instantiated.
8. M6-SC-001 and M6-BASE-IDENTITY-02: M6 boundary/presymplectic structures and the exact limitation between the affine-flat M6 carrier, local canonical-root boundary charts and the full canonical-root reduced PH tangent.

## 8. Final ruling

The requested instance-level fibre test has produced a concrete theorem-level result: **the 618D parent-to-child \(d_2\) transition carries a strictly positive source-action cocycle \(-\log R_{2|1}\), and the canonical statewise B/P fibre identification fails to preserve the full source-coupled M7 action by exactly this amount.**

The actual UGS geometric child map may in principle supply a compensating PH/M6 increment, but the repository has not evaluated that increment. The next operation is therefore no longer to search abstractly for a parent-child fibre relation. That relation and its source cocycle are now instantiated. The only remaining instance test is to evaluate the actual child-coframe/connection/M6/ADM map against (4.1), preserving the original source and complete typed carrier.

No unconditional on-shell transfer or M7 global closure is claimed. No source, owner, mark, kernel, measure, denominator, RN provenance, history or typed residual is changed.


## 9. Back-substitution of the latest six-face / e23 / receiving receipts

The 2026-12-06 H2-R reports were checked against the instance test:

1. The six-face EXT1 source incidence and the e23 two-centre pair incidence compose into a prefix-natural source/pair-incidence object on the registered common-source branch. Its codomain is explicitly **source/pair incidence**, not an M6 spacetime boundary.
2. PH-04C-R1 identifies the same-root source/Hilbert/coframe/M6 variational objects on their common admitted domain, and M6 supplies the bulk Noether functional and paired-\(dY\) representative.
3. PH-03F supplies the endpoint-distribution formula; the PH-03D quadratic-dual theorem supplies the momentum formula where its occupation/RN/Gram hypotheses hold.
4. The actual pair-to-M6 spacetime boundary morphism, M6 matter normal trace, canonical-root one-sided endpoint trace, and equality of the two signed receiving distributions remain OPEN. The D15/M5 diamond is specifically a NO-GO for the actual \(e_{23}\) two-centre contact pair; the full Q2 frontier is also not an M6 boundary.

The 2026-12-06 same-primitive-mark joint differential receipt narrows the differential gap further. R3 weak continuity/support composition is closed on fixed finite regular \((q,w,\kappa)\) strata, and finite selector switching has a scoped theorem. But the repository still lacks one original primitive-mark tangent whose derivatives simultaneously instantiate:
\[
D\Xi[u_m],\quad Dp_e[u_m],\quad
\text{one-sided endpoint/receiving measures},\quad
D\mathbb G[u_m]\text{ and the prefix/R3 differential square}.
\]
The receipt explicitly says that the full-carrier identity is OPEN and that Borel child recomputation, weak continuity, or a local component jet cannot replace this joint differential receipt.

**Consequence for the present theorem:** the \(d_2\) source-action cocycle in (2.1)–(2.2) is fully instantiated; the six-face/pair incidence is also closed on its declared source-incidence scope. Neither supplies the scalar PH/M6 compensation (4.1), the event-centred matter receiving map, or the full differential commutator. The remaining task is therefore now a single concrete compatibility test on the same \(d_2\) primitive mark, not a search for a new parent-child fibre theorem.

