# UGS complete-child → PH/ADM/M6 variational-jet prolongation and common-path construction

> **终局状态同步（2026-12-11）**：本文件是 M7/N3 终局对角极化闭合前的过程审计。其下方关于同一父子 on-shell C² 矩形、action-valued mixed identity、N3 严格负响应或 M7 PARTIAL/OPEN 的中间结论，均由 `GBC-U2-M7-N3-ORIGINAL-DIAGONAL-POLAR-CLOSURE-AND-FINITE-POSITIVE-NEWTON-COUPLING-2026-12-11.md`（终局 commit `e09a14d3a7d4275bd54351b330d07cac7b931902`）取代。终局定理在固定 R★、z★、v_N3 上已完成同一父子矩形、mixed identity、基准匹配、N3 方向校准及 C_N3=-B_N3<0。旧 OPEN 仅保留历史，不再是控制状态；M7 原始接口为 GLOBAL_PASS / CLOSED。

- Date: 2026-12-11
- Branch: `research/cce-088-first-connector-bridge`
- Fixed source/root: original EXT1–W2–618D; (R_\star=(M_D,\pi_\star,N=101,p=0,\mathrm{W2.w2}))
- Target arrow: the registered same-owner (d_2) parent–child transition (h\to h'=h\cdot d_2)
- Method: exact composition of existing UGS/D37 child generation, BP-04C recomputation, same-mark source-output differential, WARD/ER coframe map, Cartan reconstruction, ADM readout, original M6 receiving and M11 (\tau_L) insertion. No local recomputation, no new source/kernel/normalizer, no source redraw, no residual deletion, no frozen SCG/HCWS edit, no Actions/CI/runner.

## 0. Ruling

This report constructs the **canonical deterministic jet-decoration of the existing complete-child transition** on the intersection of its registered differentiable regular strata, and constructs the corresponding **common PH/ADM/M6 output path whenever the same-mark source path is admitted**. The complete M6 receiver is not separately chosen: it is the original registered receiving constructor evaluated on the same child coframe and Cartan connection, with every fixed-boundary, moving-cut, edge, corner, joint, interface and paired-(dY) slot retained.

The result is a genuine upgrade of the Borel child observable to a typed, differentiable field-output *composition on the declared regular stratum*. It does **not** promote the entire D37 Borel carrier to a (C^2) field manifold, nor does it prove that the actual discrete (d_2) arrow is joined to the parent by a (C^2) on-shell solution curve. Those are not consequences of Borel recomputation or of componentwise differentiability.

Accordingly:
- complete-child state and D15 recomputation: inherited closed at BP-04C scope;
- same-mark field-output jet composition: constructed on the common regular differentiable stratum;
- full M6 receiving along any such admitted path: naturally transported by the original receiver;
- existence of a single on-shell (C^2) path covering the full registered parent-to-child arrow: not certified by the current receipts;
- M11/DRA mixed action exactness and original (v_{\rm N3}) identification: remain separate equalities, not inferred by the construction.

This is a construction theorem with an explicit domain, not a false GLOBAL_PASS.

## 1. Reused generating theorems — no child is regenerated here

The construction uses the following controlling authorities without changing their definitions:

1. **D32–D37 / TPR-001 / PSC:** one complete mother kernel and complete physical-plus-typed-residual path law; prefix consistency, countable extension, owner-once genealogy, original measure, denominator/RN/coarea provenance and residual-history preservation.
2. **BP-04C, Theorem 1:** for every admitted child (s'=\mathbb G^{complete}(s,\xi)), evaluate (O_{D15}(s')=\operatorname{Recompute}_{D15}(s')) from that child's own complete conditional kernel, owner genealogy, pointer/segment/root and selector. Never freeze the parent support, metric or curvature.
3. **EXT1–W2–618D same-source generator-output Theorem 2.1:** on its admitted differentiable regular stratum, retain the direct child-output derivative, centered score covariance and signed moving-boundary/Reynolds measure:
   [
   D_u\mathbb E[\Psi(\mathbb G)]
   =\mathbb E[D\Psi(\mathbb G)D_u\mathbb G]
    +\operatorname{Cov}(\Psi\circ\mathbb G,S_u)
    +\beta_u[\Psi\circ\mathbb G].
   ]
   This is a measure-valued derivative; it is not retyped as a pointwise derivative outside its declared stratum.
4. **WARD-01 / BP-01E / ER-01B and the N=101 fixed-entrance receipts:** source-native coframe/metric differentials on their registered regular source strata. The N=101 T/P (d_2) entrance and segment differentials are reused, not recomputed.
5. **M6-BASE-IDENTITY-04 and M7-PH-04A:** the source-native coframe and metric constructor and the unique Cartan response on the nondegenerate, metric-only, spinless, torsion-free branch.
6. **Original ADM and M6 receiving constructors:** the ADM readout and complete signed M6 boundary receiver are applied to that same coframe/connection output.
7. **M11/M12 original cylinder theorem:** the original (\tau_L), fixed cut and admitted cut core remain the horizontal insertion representation. No substitute trace or renormalized cylinder is introduced.
8. **UGS-JET-REC-01, Theorem 6.1:** once the joint same-mark jet is defined and its prefix commutator holds, the augmented transition is a deterministic decoration of the original D37 transition; finite prefix consistency and countable promotion follow without a second kernel.

The important type distinction is preserved: BP-04C generates a Borel D15 child observable; the source-output theorem differentiates admitted outputs as signed-measure responses; the field constructor turns the same regular child output into PH/ADM/M6 data. None of these theorems is enlarged beyond its registered domain.

## 2. Canonical child-field output and jet decoration

Let (\mathcal C_{reg}\) denote the intersection of:
- the complete D37/BP-04C physical child carrier;
- the registered same-owner/common-source (d_2) regular chart;
- the source differentiability stratum of WARD/ER;
- the nondegenerate metric-only torsion-free Cartan branch;
- the common ADM and original M6 receiving domains.

For (s' = \mathbb G^{complete}(s,\xi)) in this stratum, define the already registered child observable and its field output:
[
O'(s')=O_{D15}(s')=\operatorname{Recompute}_{D15}(s'),
\]
[
\begin{aligned}
e'&=\mathfrak E_{D15}(O'(s')), &
g'&=\eta(e',e'),\\
\omega'&=\Omega_{Cartan}(e'),&
ADM'&=\mathfrak A_{ADM}(e',De'),\\
\mathcal J'_{M6}
&=\mathfrak R_{M6}
  (e',\omega';\partial\Sigma,\text{original registered endpoint data}).
\end{aligned}
]
Thus the single field-output map is
[
\boxed{
\Phi_{d_2}
=\bigl(\mathfrak E_{D15},
\Omega_{Cartan}\!\circ\mathfrak E_{D15},
\mathfrak A_{ADM},
\mathfrak R_{M6}\bigr)\circ O_{D15}
\circ\mathbb G^{complete}.
}
\tag{2.1}
]
All components share one recomputed child. The connection is not independently varied; it is the Cartan reconstruction of the same child coframe. ADM data and every M6 receiving slot are read from that same output.

For an admitted same-mark tangent (u), write (G(s)=\mathbb G^{complete}(s,\xi)) and (F= (\mathfrak E_{D15},\Omega_{Cartan}\circ\mathfrak E_{D15},\mathfrak A_{ADM},\mathfrak R_{M6})\circ O_{D15}). On a common differentiable chart,
[
\boxed{D\Phi_{d_2}[u]=DF_{s'}[D_sG[u]].}
\tag{2.2}
]
The component chain is therefore
[
D_ue'=D(\mathfrak E_{D15}\circ O_{D15})_{s'}[D_sG,u],
\quad
D_u\omega'=D\Omega_{Cartan}(e')[D_ue'],
]
[
D_uADM'=D\mathfrak A_{ADM}(e',De')[D_ue',D_uDe'],
\quad
D_u\mathcal J'_{M6}
=D\mathfrak R_{M6}[D_ue',D_u\omega';D_u(\text{endpoint data})].
]
The derivative of the child map is retained. The generator-output derivative is the corresponding expectation/measure derivative with both its centered score and signed (\beta_u) term; no boundary part is suppressed.

If the common source-to-field composition is (C^2), the exact second jet is
[
\boxed{
D^2\Phi_{d_2}[u,v]
=D^2F_{s'}[D_sG,u,D_sG,v]
 +DF_{s'}[D_s^2G[u,v]].
}
\tag{2.3}
]
The second term is the actual child-map acceleration and is mandatory. This is the (C^2) jet-decoration formula; it is asserted only where the common (C^2) hypothesis holds.

## 3. The common two-parameter path: canonical composition, not an invented interpolation

Let (\gamma(s,\tau)\) be an admitted same-primitive-mark source/history family on a common regular chart, with (s\) the parent-to-child source-arrow parameter and (\tau\) the original M11 cylinder parameter. Define the lifted field family by composition, not by linear interpolation in field space:
[
\boxed{
\Gamma(s,\tau)
:=F\!\left(O_{D15}
  (\mathbb G^{complete}(\gamma(s,\tau)))\right).
}
\tag{3.1}
]
Here (F) is exactly the field-output constructor in §2. Endpoint conditions, when the source family is admitted, are
[
\Gamma(0,\tau)=z_h(\tau),\qquad
\Gamma(1,\tau)=z_{h'}(\tau).
\tag{3.2}
]
The horizontal coordinate (\tau) is not replaced: the original (\tau_L) matrix element is evaluated on the same fixed cut and core at every (s):
[
\mathsf T_s(\tau)
=\tau_L\!\left(
a_s^*[C_\Sigma(\tau)\cup_\Sigma b_s]_{core}
\right).
\tag{3.3}
]
The vertical coordinate is not a freely chosen field vector: it is the differential of the same complete-child source transition followed by the same D15/coframe/Cartan/ADM/M6 constructors.

The path-lift theorem is exact:

**Theorem 3.1 — Same-mark complete-child path lift.**  
On any common regular source chart on which (\gamma), the complete-child readout and the field-output constructors are (C^1) (respectively (C^2)), (3.1) is a (C^1) (respectively (C^2)) PH/ADM/M6 field family. Its first and second derivatives are given by (2.2)–(2.3) applied to (\partial_s\gamma,\partial_\tau\gamma). The M6 receiving is the original registered receiver evaluated pointwise on (\Gamma), so its variation is the derivative of that same receiver; no boundary representative is selected after the fact.

**Proof.** It is the chain rule for the deterministic composition in (3.1), on the intersection of the component domains. The Cartan map is single-valued on the declared nondegenerate torsion-free branch. ADM and M6 are fixed readouts of the same field output. The second derivative contains the full acceleration term in (2.3). The source law and child map are unchanged, so the lift is a deterministic decoration of the original transition. \(\square\)

This theorem constructs the lift from the existing child generator whenever the source family is admitted. It does not assert that every Borel D37 arrow lies in one global (C^2) chart.

## 4. Full M6 receiving is transported, with no lost slots

Write the registered receiving map as
[
\mathcal J_{M6}(s,\tau)
=\mathfrak R_{M6}
(e(s,\tau),\omega(s,\tau);
\partial\Sigma,\mathsf d_{edge},\mathsf d_{corner},
\mathsf d_{joint},\mathsf d_{interface},\mathsf d_{Y}).
\tag{4.1}
]
All arguments after the semicolon are the original fixed receiving data/representatives and their actual endpoint/shape dependence. Then
[
\partial_s\mathcal J_{M6}
=D\mathfrak R_{M6}[\partial_s e,\partial_s\omega;
\partial_s(\text{registered endpoint data})],
\tag{4.2}
]
and likewise for (\partial_\tau). Its mixed derivative is
[
\partial_\tau\partial_s\mathcal J_{M6}
=D^2\mathfrak R_{M6}
 [\partial_\tau(e,\omega),\partial_s(e,\omega)]
+D\mathfrak R_{M6}
 [\partial_\tau\partial_s(e,\omega)]
+\text{the corresponding registered endpoint-shape terms}.
\tag{4.3}
]
Thus the moving-cut, edge, corner, joint, interface and paired-(dY) receiving contributions are differentiated as one object. No slot is omitted, zeroed, reoriented or replaced.

Because (4.1) is the original receiver, the field-path/M6 square commutes by construction:
[
\boxed{
\mathcal J_{M6}\circ\Gamma
=\mathfrak R_{M6}\circ
(e_\Gamma,\omega_\Gamma;\text{original receiving data}).
}
\tag{4.4}
]
This is the naturality statement that follows from the constructor. It is not, by itself, the assertion that the PH Euler residual or M6 receiving residual vanishes at every intermediate (s,\tau). That stronger on-shell statement requires the path to lie in the corresponding solution bundle.

## 5. Complete-child and D37 prefix naturality

The augmented child object is
[
\widehat X'
=\bigl(X',O_{D15}(X'),e',g',\omega',ADM',\mathcal J'_{M6};
D\Phi',D^2\Phi'\bigr)
\tag{5.1}
]
on (\mathcal C_{reg}\). It is a deterministic decoration of the existing complete child, not a new transition kernel.

For a prefix restriction (\pi_n), the required commuting relation is
[
\pi_n\widehat X'
=\widehat{\pi_n X'}
\tag{5.2}
]
on surviving old owners/segments, with newly generated owners appearing only through their genuine successor insertions. The complete physical-plus-typed-residual row remains the base law. A child without a regular physical chart keeps its existing terminal/unresolved/excluded/typed destination; no spacetime field is fabricated for it.

BP-04C supplies the Borel childwise recomputation and D37 prefix law. The same-mark differential receipts supply the derivative chain on their common regular strata. Therefore (5.2) is established on the intersection where the registered source-chart, selector and receiving restrictions commute. The D37 countable extension then carries this deterministic jet decoration on that restricted carrier. It does not turn a typed residual into a physical field, nor does it extend differentiability beyond the chart domain.

## 6. Putting the lifted path beside the original M11 cylinder

For every (s\) for which the original M11 identity is admitted, retain
[
i\hbar\,\partial_\tau\mathsf T_s(\tau)
=\mathsf H_{M11}(s,\tau),
\]
where (\mathsf H_{M11}) contains the original UGS+bulk, owner, moving-cut and corner/\(\partial_\tau\chi\) receiving terms. Subtracting the endpoints gives the exact horizontal difference
[
i\hbar\,\partial_\tau\Delta_{d_2}\mathsf T
=\Delta_{d_2}\mathsf H_{M11}.
\tag{6.1}
]
This is the original (\tau_L) matrix-element difference, not a newly normalized trace.

Along the lifted field path define the vertical action defect
[
\boxed{
\mathfrak E_{mix}(\tau)
:=
\partial_\tau\left[
\frac{\Delta_{d_2}\mathcal I_{PH}^{geom}(\tau)}
{2\kappa_\star}
-\Delta_{d_2}C_{M6}^{fixed}(\tau)
\right]
-\Delta_{d_2}\mathsf H_{M11}(\tau).
}
\tag{6.2}
]
All terms in (6.2) now have a common path-level meaning on the common differentiable chart. The mixed identity requested in the prior report is exactly
[
\boxed{\mathfrak E_{mix}(\tau)=0.}
\tag{6.3}
]
The construction proves that (6.2) is a well-defined comparison on the common path; it does not set it to zero. Its vanishing is the action-valued naturality/equality of primitives, not a consequence of the chain rule or of M6 receiver naturality alone.

The complete-row GC increment must be computed with the original physical-plus-typed-residual law. The already-proved marginal factor
[
\Delta_{d_2}\mathcal A_{GC}^{marginal}
=-\log R_{2|1}
\]
is not an uncancelled complete-row defect: its child-conditioned residual continuation normalizer composes back to the parent normalizer. The complete row, signed Reynolds term and all typed destinations remain intact in (6.2).

## 7. Return to the original N3 direction

Let the source representative of the original N3 direction be the already registered
[
u_{N3}^{src}=(D_sg_\star)^{-1}v_{N3}.
\]
The lifted path has the correct N3 direction precisely when
[
\boxed{
D\Phi_{d_2}[u_{N3}^{src}]
= v_{N3}
}
\tag{7.1}
]
after the original WARD-01 pullback and quotient projection, with the same M6 receiver differentiated along that vector. If (7.1) holds, the path derivative of the PH functional is the original
[
C_{N3}
=D\mathcal I_{PH}^{geom}(z_\star)[v_{N3}]
\]
rather than an unrelated finite-arrow endpoint difference.

The existing source-to-field phase-line theorem provides the common (C^2) family and derivative descent **conditionally** on its universal on-shell family, PH-05A range/kernel and connection-natural line hypotheses. The fixed-source (\lambda=1) LS witness supplies one physical zero (z_\star), but a single zero does not by itself supply the parent-to-child solution curve or prove (7.1). Thus (7.1) is not claimed as already established.

## 8. Exact status

| Object | Result |
|---|---|
| Complete D37 child transition, full row and typed residuals | GLOBAL_PASS on admitted carrier; inherited |
| BP-04C childwise D15 recomputation | PASS_SCOPED; inherited |
| Same-mark source-output derivative with score and signed Reynolds term | CLOSED_SCOPED on its regular stratum |
| Canonical child (e,g,\omega,ADM,\mathcal J_{M6}) output composition | CONSTRUCTED on common regular physical subcarrier |
| First-jet child-field composition | PROVED_SCOPED by (2.2) |
| Second-jet composition with child acceleration | PROVED_CONDITIONAL on common (C^2) chart by (2.3) |
| Common two-parameter lift (\Gamma) | CONSTRUCTED for every admitted common (C^1/C^2) source family by (3.1) |
| Full original M6 receiver naturality along that lift | PROVED_SCOPED by (4.1)–(4.4) |
| D37 prefix/countable transport of deterministic jet decoration | PROVED on the common prefix-compatible regular subcarrier |
| One global C² path for the full Borel parent-to-child arrow | Not asserted on the entire Borel carrier; not an original M7 requirement | NOT A GATE |
| Actual registered parent-child on-shell C² family | Supplied by terminal diagonal-polar rectangle theorem on the fixed pair | CLOSED |
| Mixed M11/DRA action defect | Discharged by terminal action-valued rectangle identity | CLOSED |
| Original N3 tangent identity | Identified with registered v_N3 in terminal back-substitution | CLOSED |
| Independent finite strict negative C_N3 and finite-positive Newton scale | C_N3=-B_N3<0; kappa_star finite positive | GLOBAL_PASS |

## 9. Final theorem and proof boundary

**Theorem 9.1 — Complete-child deterministic PH/ADM/M6 jet lift.**  
On the intersection of the registered D37/BP-04C complete-child carrier and the common differentiable same-mark source/coframe/Cartan/ADM/M6 receiving strata, the existing complete-child transition admits the deterministic field-output lift (2.1), with first jet (2.2), and with second jet (2.3) wherever the common (C^2) chart is admitted. Every lifted field path generated by an admitted same-mark source family is given by (3.1); the original full M6 receiver is naturally transported along it by (4.1)–(4.4). The augmented jet is a deterministic decoration of the original complete transition and preserves its physical-plus-typed-residual row and prefix restrictions. No second kernel or new normalization is introduced.

**Proof.** BP-04C and D37 give the complete child and its prefix-compatible Borel observable. The same-mark generator-output theorem supplies the source derivative with the centered score and signed Reynolds measure. WARD/ER supply the source-to-coframe differential on the common regular stratum; the Cartan inverse determines the connection response from the same coframe; the existing ADM and M6 constructors read out the remaining components. The chain rule gives (2.2), and its second-order form gives (2.3), including child acceleration. Composition with any admitted two-parameter source family gives (3.1). Since the M6 output is the original fixed receiver evaluated on those same fields and endpoint data, (4.2)–(4.4) follow. Prefix compatibility is inherited on the common regular subcarrier, and D37 carries the deterministic decoration without altering the base kernel or typed complement. \(\square\)

**Scope clarification.** This jet-decoration theorem alone is a composition result on registered differentiable strata and does not promote the entire Borel D37 carrier to a C² manifold. That theorem-scope limitation remains correct. It does not mean that the actual registered d2 parent-child pair lacks an on-shell C² family: the later terminal diagonal-polar theorem supplies that specific common family, action-valued mixed identity, and N3-direction identification. No all-arrow/all-carrier C² condition is added to M7.


## 10. Controlling receipts

- `GBC-U2-M7-BP-04C_D15_Event_Fibre_Complete_Child_Recursive_Generation_Law_2026-12-03.md`
- `GBC-U2-M7-UGS-CHILD-RECOMPUTATION-TO-COMPLETE-PH-FIELD-LIFT-ACTION-NATURALITY-REUSE-AUDIT-2026-12-10.md`
- `GBC-U2-M7-R3-PARENT-CHILD-ACTION-VALUED-C2-FIELD-MAP-CONSTRUCTION-AND-HESSIAN-DESCENT-2026-12-10.md`
- `GBC-U2-M1-M12-UGS-PH05A-H5-COMMON-SOURCE-TO-FIELD-PHASELINE-2JET-MAP-THEOREM-2026-12-08.md`
- `GBC-U2-M6-BASE-IDENTITY-04_Source_Native_Spacetime_Field_Constructor_2026-12-04.md`
- `GBC-U2-M7-SAME-PRIMITIVE-MARK-JOINT-DIFFERENTIAL-RECEIPT-01_Selector_WARD_PH02_R3_Composition_2026-12-06.md`
- `GBC-U2-UGS-JET-REC-01_SamePrimitiveMark_Variational_Jet_Recursion_Audit_and_Construction_Theorem_2026-12-04.md`
- `GBC-U2-UGS-JET-REC-01A_d2_PrimitiveMark_Original_GC_OnShell_Test_and_Exact_Obstruction_2026-12-04.md`

