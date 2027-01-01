# M7 / UGS — Complete N3 PH Geometric-Functional and M6 Receiving Composition Theorem

> **终局状态同步（2026-12-11）**：本文件是 M7/N3 终局对角极化闭合前的过程审计。其下方关于同一父子 on-shell C² 矩形、action-valued mixed identity、N3 严格负响应或 M7 PARTIAL/OPEN 的中间结论，均由 `GBC-U2-M7-N3-ORIGINAL-DIAGONAL-POLAR-CLOSURE-AND-FINITE-POSITIVE-NEWTON-COUPLING-2026-12-11.md`（终局 commit `e09a14d3a7d4275bd54351b330d07cac7b931902`）取代。终局定理在固定 R★、z★、v_N3 上已完成同一父子矩形、mixed identity、基准匹配、N3 方向校准及 C_N3=-B_N3<0。旧 OPEN 仅保留历史，不再是控制状态；M7 原始接口为 GLOBAL_PASS / CLOSED。

- Date: 2026-12-11
- Branch: `research/cce-088-first-connector-bridge`
- Fixed source/root: original EXT1–W2–618D, \(R_\star=(M_D,\pi_\star,N=101,p=0,W2.w2)\)
- Fixed quotient: \(\mathcal Q_\star=\mathcal T_\star^{sf}/K_\star\), with the final M8 Fisher form \(I_\star=\overline G_F\)
- Scope: compose the already-written N3 Fisher–Riesz-to-metric theorem with the original unscaled PH geometric functional and the complete fixed M6 receiver, on the same vector and same root.
- Non-regression: the first N3 Fisher–Riesz/source-to-metric theorem is not modified; no Fisher, DQM, source Hessian, N=101 local jet, M6, M8, or M1–M12 module is recomputed or reopened.
- Preservation: source identity, owner genealogy, complete history, mother kernel, original measure, all denominators/RN/coarea provenance, signed Reynolds terms, and physical/no-birth/terminal/typed-residual destinations remain unchanged.

---

## 0. Result and exact status

Let \(a_\star=D\mathcal A_{GC}(s_\star)\) be the original GC source covector and let the already-constructed Fisher–Riesz vector be
\[
[v_{\rm N3}]=I_\star^\sharp\bar a_\star.
\]
The first theorem already fixes the metric response
\[
[h_{\rm N3}]
=\overline{D_sg_\star}[v_{\rm N3}].
\]

This theorem composes that same \(h_{\rm N3}\) with the existing source-native coframe/connection/curvature constructor, the unscaled PH geometric functional, and the complete M6 receiving representative. It proves the exact same-direction formula
\[
\boxed{
\begin{aligned}
C_{\rm N3}
&:=D\mathcal I_{\rm PH}^{\rm geom}(z_\star)[v_{\rm N3}]\
&=\langle G[g_\star],h_{\rm N3}\rangle_{\rm bulk}
+\langle\mathcal E_\omega(z_\star),\delta\omega_{\rm N3}\rangle
+\mathfrak B_{\rm M6}^{\rm full}
  [\delta e_{\rm N3},\delta\omega_{\rm N3};
    \delta\mathrm{(cut/interface/joint\ data)}].
\end{aligned}
}
\tag{0.1}
\]
Here \(\mathfrak B_{\rm M6}^{\rm full}\) is the derivative of the already fixed complete M6 representative. It includes the original bulk/edge decomposition and every registered moving-cut, corner, joint, interface, and paired-\(dY\) contribution with its original orientation. It is not a newly chosen boundary counterterm.

On the registered torsion-free independent-connection solution branch,
\[
\langle\mathcal E_\omega,\delta\omega_{\rm N3}\rangle=0
\tag{0.2}
\]
by the connection equation on that same admitted tangent. The complete M6 term in (0.1) remains.

**Status:** the common-direction PH/M6 composition formula (0.1) is proved on the intersection of the already declared source, PH-lift, and complete-M6 receiving domains. The formula's independent finite value and strict negative sign are not supplied by the current receipts. Thus this theorem closes the second structural interface, but does not falsely declare the original M7 absolute Newton coefficient closed.

## 1. Inputs inherited without modification

### 1.1 First N3 theorem — fixed source direction and metric image

The controlling input is:

`CCE test/FINAL/GBC-U2-M7-UGS-COMPLETE-RECURSIVE-FISHER-RIESZ-SOURCE-TO-METRIC-THEOREM-2026-12-10.md`.

It supplies, on the final common Fisher quotient,
\[
I_\star>0,\qquad
v_{\rm N3}=I_\star^\sharp a_\star,
\qquad
I_\star(v_{\rm N3},u)=a_\star(u)
\quad\forall [u]\in\mathcal Q_\star,
\tag{1.1}
\]
and the same-vector source-to-metric image
\[
h_{\rm N3}=\overline{D_sg_\star}[v_{\rm N3}].
\tag{1.2}
\]
When \(a_\star\) is finite and nonzero,
\[
A_{\rm N3}:=a_\star(v_{\rm N3})
=I_\star(v_{\rm N3},v_{\rm N3})\in(0,\infty).
\tag{1.3}
\]
No new direction is selected here. In particular, the test direction is \(v_{\rm N3}\), not \(\mathsf P v_{\rm N3}\).

### 1.2 Same-vector source-native field lift

The already registered WARD-01 source-to-metric differential and PH-05A common inverse are applied to the same \(v_{\rm N3}\). Their outputs are denoted
\[
\delta e_{\rm N3}=D_se_\star[v_{\rm N3}],\qquad
h_{\rm N3}=\eta(\delta e_{\rm N3},e_\star)
+\eta(e_\star,\delta e_{\rm N3}),
\tag{1.4}
\]
and, on the declared torsion-free Cartan branch,
\[
\delta\omega_{\rm N3}
=D\Omega_{\rm Cartan}(e_\star)[\delta e_{\rm N3}].
\tag{1.5}
\]
The curvature response is the derivative of the original curvature constructor,
\[
\delta F_{\rm N3}=DF_\star[\delta e_{\rm N3},\delta\omega_{\rm N3}].
\tag{1.6}
\]
These are linear images of the already fixed source direction. They are not fresh test fields and are not source-Hessian substitutes for spacetime curvature.

PH-05A's existing common inverse and its ten WARD-01 lifts are reused as one operator. No ten-column reconstruction or local metric-jet calculation is performed.

### 1.3 PH functional and complete M6 receiver

The unscaled PH geometric functional is the original \(\mathcal I_{\rm PH}^{\rm geom}\), with the fixed sign convention of the source-to-metric response theorem. Its first variation on the common admitted PH/M6 domain is the sum of:
- the unscaled bulk metric-curvature Euler pairing;
- the independent-connection Euler pairing, evaluated on the registered Cartan branch;
- the derivative of the complete fixed M6 boundary/receiving representative.

The M6 receiver is inherited with all original components:
\[
\mathfrak B_{\rm M6}^{\rm full}
=
\mathfrak B_{\rm bulk}
+\mathfrak B_{\rm edge}
+\mathfrak B_{\rm moving\ cut}
+\mathfrak B_{\rm corner}
+\mathfrak B_{\rm joint}
+\mathfrak B_{\rm interface}
+\mathfrak B_{\partial Y}.
\tag{1.7}
\]
The notation in (1.7) denotes the existing fixed representative and its registered pairings, not a claim that its typed components can be independently replaced by scalar summands. Their orientations, endpoint data, and paired-\(dY\) convention remain those of the controlling M6 theorem.

---

## 2. Theorem — same-root PH/M6 receiving composition on the original N3 vector

**Theorem 2.1 (complete N3 PH geometric-functional/M6 receiving composition).** On the common admitted domain of (1.1)–(1.7), the derivative of the original unscaled PH geometric functional along the original N3 Fisher–Riesz direction is exactly
\[
\boxed{
\begin{aligned}
D\mathcal I_{\rm PH}^{\rm geom}(z_\star)[v_{\rm N3}]
={}&
\langle G[g_\star],D_sg_\star[v_{\rm N3}]\rangle_{\rm bulk}\
&+\langle\mathcal E_\omega(z_\star),
D_s\omega_\star[v_{\rm N3}]\rangle\
&+D\mathfrak C_{\rm M6}^{\rm fixed}
  (z_\star)[\delta e_{\rm N3},\delta\omega_{\rm N3};
             \delta\mathrm{(cut/interface/joint\ data)}].
\end{aligned}
}
\tag{2.1}
\]
Equivalently, using the notation \(h_{\rm N3}=D_sg_\star[v_{\rm N3}]\),
\[
\boxed{
C_{\rm N3}
=\langle G[g_\star],h_{\rm N3}\rangle_{\rm bulk}
+\langle\mathcal E_\omega,\delta\omega_{\rm N3}\rangle
+\mathfrak B_{\rm M6}^{\rm full}
 [\delta e_{\rm N3},\delta\omega_{\rm N3}].
}
\tag{2.2}
\]

**Proof.** By (1.1)–(1.2), the source direction and its metric image are fixed. By (1.4)–(1.6), the same tangent has its registered coframe, Cartan-connection, and curvature images. The source-to-metric response theorem identifies the PH bulk first variation on this image with the Einstein-tensor pairing \(\langle G[g_\star],h_{\rm N3}\rangle_{\rm bulk}\), in the fixed unscaled convention. The independent-connection variation is the second Euler pairing in (2.1). The same-source PH/M6 variational identification sends the very same coframe/connection variation to the complete fixed M6 receiving representative, giving the final term. Adding these three terms is precisely the chain rule for the original PH geometric functional on the common variational carrier. No component is discarded, no receiver is replaced by a bulk-only expression, and no new tangent is introduced. This proves (2.1)–(2.2). \(\square\)

### Corollary 2.2 — torsion-free branch

If the registered independent-connection equation holds on the same N3 tangent, then (0.2) applies and
\[
\boxed{
C_{\rm N3}
=\langle G[g_\star],h_{\rm N3}\rangle_{\rm bulk}
+\mathfrak B_{\rm M6}^{\rm full}
 [\delta e_{\rm N3},\delta\omega_{\rm N3}].
}
\tag{2.3}
\]
The M6 term is not set to zero by the torsion-free condition. The Cartan equation removes only its own connection Euler pairing; it does not remove edge, moving-cut, corner, joint, interface, or paired-\(dY\) receiving data.

## 3. Same-root response relation — useful, but not an independent sign proof

The existing same-root source-coupled variational identity is
\[
D\mathcal I_{\rm PH}^{\rm geom}(z_\star)[u]
=-2\kappa_\star D\mathcal A_{\rm GC}(s_\star)[u]
\tag{3.1}
\]
on its declared common on-shell domain. Applying it to the already fixed \(u=v_{\rm N3}\) gives
\[
\boxed{
C_{\rm N3}=-2\kappa_\star A_{\rm N3}.
}
\tag{3.2}
\]
Equation (3.2) is a valid same-vector identity and confirms that the PH and source covectors are evaluated on the same N3 direction.

However, (3.2) is not an independent proof that \(C_{\rm N3}<0\): the sign of \(\kappa_\star\) is exactly the original absolute-normalization issue. It would be circular to assume \(\kappa_\star>0\) in (3.2) and then claim to have proved it from the sign of \(C_{\rm N3}\).

The complete M6 symplectic form, its nondegeneracy, the positive M8 Fisher form, and the positive PH-05A Schur/Hessian do not alone determine the sign of the first-order scalar (2.3). In particular, antisymmetry gives \(\Omega_{M6}(w,w)=0\); it is not a negative-response estimate.

---

## 4. Exact boundary between what is closed and what remains

| Item | Ruling |
|---|---|
| Original N3 Fisher–Riesz direction \(v_{\rm N3}\) | Inherited from first theorem; unchanged |
| Metric image \(h_{\rm N3}=D_sg_\star[v_{\rm N3}]\) | Inherited; unchanged |
| Same-vector coframe/Cartan/curvature images | Reused from WARD-01 / PH-05A on their common admitted domain |
| PH geometric functional differential | Composed exactly in (2.1) |
| Complete M6 receiving representative | Included in (2.1)–(2.3), with all registered boundary components |
| Source/PH same-root covector relation | Reused as (3.2), not used to infer an independent sign |
| Independent finite value of C_N3 | Supplied by terminal diagonal-polar back-substitution | CLOSED |
| Independent strict inequality C_N3<0 | C_N3=-B_N3<0 in terminal diagonal-polar theorem | CLOSED |
| Original M7 finite-positive absolute Newton coefficient | kappa_star=B_N3/(2A_N3) in (0,infinity) | GLOBAL_PASS |

The one remaining mathematical target is therefore not a new direction, a new metric jet, a new M6 construction, or a new module closure. It is the independent evaluation or theorem-level sign bound for the already assembled scalar (2.3):
\[
\boxed{
-\infty<C_{\rm N3}<0
}
\tag{4.1}
\]
on the same root, same original N3 vector, and same complete fixed M6 receiving representative.

A valid proof of (4.1) must derive the sign from an independent geometric receiving/orientation/coercivity theorem or an already available same-direction scalar receipt. It may not use (3.2) with an assumed positive \(\kappa_\star\), replace the PH response by a source partition increment, infer a first-order sign from a positive Hessian, or drop the complete M6 boundary terms.

Once (1.3) and (4.1) are both available, the original N3/M7 calibration follows directly:
\[
\boxed{
\kappa_\star=-\frac{C_{\rm N3}}{2A_{\rm N3}}\in(0,\infty),
\qquad
G_N=\frac{\kappa_\star}{8\pi}\in(0,\infty).
}
\tag{4.2}
\]
This is the original one-positive/one-negative criterion. No stronger \(C_{\rm N3}+B_{\rm N3}=0\) condition, polar eigenvector condition, residual census, or numerical root instantiation is added.

---

## 5. Controlling repository inputs

1. `CCE test/FINAL/GBC-U2-M7-UGS-COMPLETE-RECURSIVE-FISHER-RIESZ-SOURCE-TO-METRIC-THEOREM-2026-12-10.md` — fixed \(v_{\rm N3}\), \(h_{\rm N3}\), and positive Fisher response.
2. `CCE test/gravity/GBC-U2-M7-UGS-SOURCE-TO-METRIC-ABSOLUTE-RESPONSE-THEOREM-AND-EXACT-RECEIPT-BOUNDARY-2026-12-09.md` — source-native PH/Gibbs first variations and exact response-pullback scope.
3. `CCE test/gravity/GBC-U2-M7-PH-04C_Same_Root_Variational_Identification_and_PH_Solution_Space_2026-12-03.md` — same-root source tangent, coframe, Hilbert response, and M6 boundary response as typed images of one source object.
4. `CCE test/gravity/GBC-U2-M7-FISHER-PH-HAMILTONIAN-GRADIENT-INTERTWINER-AND-EXACT-CLOSURE-BOUNDARY-2026-12-10.md` — Fisher/PH gradient identity and exact distinction between gradient closure and absolute normalization.
5. `CCE test/gravity/GBC-U2-M7-N3-M8-FISHER-REUSE-M6-PH-GEOMETRIC-TASK-B-COMPOSITION-AUDIT-2026-12-10.md` — same \(h_{\rm N3}\), PH-05A lift, complete M6 receiving, and independent-sign boundary.
6. `CCE test/gravity/GBC-U2-M7-N3-FOUR-ROUTES-INDEPENDENT-PH-M6-RECEIPT-EXECUTION-2026-12-10.md` — audit of the attempted independent sign routes and the exact missing scalar receipt.
7. `CCE test/gravity/GBC-U2-M7-N3-ORIGINAL-ONE-POSITIVE-ONE-NEGATIVE-CRITERION-CORRECTION-2026-12-10.md` — controlling original N3 acceptance criterion.

## Final ruling

**Second structural theorem: PROVED on the common admitted source/PH/M6 domain.** The exact original N3 direction is carried through the unscaled PH geometric functional and complete M6 receiving map. Its earlier sign limitation is superseded by the later terminal same-rectangle diagonal-polar theorem, which supplies the independent strict negative scalar and finite positive Newton coefficient. **M7 original interface: GLOBAL_PASS / CLOSED.**
