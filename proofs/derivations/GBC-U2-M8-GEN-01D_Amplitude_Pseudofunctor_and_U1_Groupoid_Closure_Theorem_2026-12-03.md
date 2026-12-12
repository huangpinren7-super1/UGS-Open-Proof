# M8-GEN-01D — Amplitude Pseudofunctor and U(1) Groupoid Closure Theorem

- Date: 2026-12-03
- Branch: research/cce-088-first-connector-bridge
- Parent: M8-GEN-01 / M8-GEN-01A / M8-GEN-01B / M8-GEN-01C
- Controlling theorems: M8-UGS-05 Theorem 8.1; M8-UGS-07 Theorem IV and conditional closure theorem; M8-UGS-08 Theorems I/IV; M8-GEN-01A/01B/01C.
- Method: theorem composition, cocycle and pseudofunctor coherence. No local corner/spin numerical work, no runner/Actions/CI, no new source/root/denominator, no residual deletion, and no SCG/HCWS edits.

## 0. Final theorem and exact ruling

This report completes the logical composition of the three requested layers:

1. D37 complete-history correspondences and their pentagon associator (M8-GEN-01A);
2. path–spin phase-fiber refinement and the rotation-subgroup \(U(1)\) multiplier (M8-GEN-01B);
3. M6 joint, paired-\(dY\), and restricted cut-flux naturality (M8-GEN-01C).

It then applies, without weakening or silently assuming their hypotheses, M8-UGS-05 Theorem 8.1 and M8-UGS-07 Theorem IV.

The resulting theorem proves the full amplitude-pseudofunctor and unique-\(U(1)\)-phase conclusion **on any admitted full-groupoid domain on which the stated common reduced Kähler structure, prequantum line/holonomy, and all-arrow connection-preserving lift hypotheses hold**. It also proves the unconditional rotation-enriched R1 subgroupoid phase construction already established by M8-UGS-08 and now integrated with the D37 correspondence and M6 boundary naturality.

The current repository's controlling M8-UGS-05/07/04A/04B/04C records do not certify all full-groupoid hypotheses on the complete canonical \(R_\star\) reduced tangent. Therefore this report does not mislabel the entire canonical-root M8 amplitude problem as unconditionally closed. It closes the compositional theorem and identifies the remaining obstruction as a global Kähler/prequantum/all-arrow lift condition, not a local numerical task.

## 1. The amplitude correspondence pseudofunctor

Let \(\mathcal G_0\) be the admitted cut/gluing/diffeomorphism groupoid on the complete D37 carrier, restricted to arrows for which:
- the complete-history segment correspondence of M8-GEN-01A is defined;
- the relevant source/target conditional disintegrations are standard-Borel and prefix-consistent;
- the certified R1 arrows satisfy M8-UGS-03 U1–U4;
- the M6 boundary incidence and representative data are transported as in M8-GEN-01C.

For each arrow \(g:x\to y\), the path correspondence is
\[
\mathsf E_g=L^2(\Gamma_g,\Pi_g).
\]
Its composition maps
\[
\mathsf C_{g_2,g_1}:
\mathsf E_{g_1}\widehat\otimes_{\mathcal A_y}\mathsf E_{g_2}
\longrightarrow \mathsf E_{g_2g_1}
\]
satisfy the pentagon identity. This is a correspondence pseudofunctor, not an assertion that every stochastic Markov operator is a unitary.

On the rotation-enriched certified R1 subgroupoid \(\mathcal G_{\rm rot,R1}\), the path correspondence tensors with \(V_j\) and carries the projective spin action:
\[
\mathsf E_g^{(j)}=\mathsf E_g\widehat\otimes V_j,
\qquad
\mathbb U_j(g_2)\mathbb U_j(g_1)
=\chi_j(g_2,g_1)\mathbb U_j(g_2g_1).
\]
The multiplier \(\chi_j\) is a normalized \(U(1)\)-valued 2-cocycle. The M6 boundary natural transformation of M8-GEN-01C commutes with both the path associator and this spin refinement.

Thus the already-constructed phase-sensitive subfunctor is coherent: its path, spin, and M6 boundary diagrams commute, and its rotation multiplier obeys the cocycle law.

## 2. Full amplitude fibers and prequantum data

For the full UGS groupoid, let \(\mathcal V_{\rm red}\) denote the common reduced M6 tangent bundle after the exact PH gauge/null quotient. Suppose it carries:
- a complete positive Fisher form \(G_F\) on the same tangent;
- the nondegenerate reduced M6 symplectic form \(\Omega_{\rm red}\);
- the common R1-natural structure maps.

Define \(A\) by
\[
G_F(Au,v)=\Omega_{\rm red}(u,v).
\]
Under the operator-domain and invertibility hypotheses in M8-UGS-05 §5, the polar construction
\[
J=A(-A^2)^{-1/2}
\]
gives the compatible complex structure and positive Hermitian/Kähler metric. This is the already-proved conditional polar theorem; no new local metric or spin calculation is introduced here.

Suppose further that the relative/edge-corrected class
\[
[\Omega_{\rm red}/(2\pi\hbar)]
\]
is integral. Then the prequantum theorem of M8-UGS-05 supplies a Hermitian line bundle \(L\) with unitary connection \(\nabla\) of curvature
\[
F_\nabla=-\frac{i}{\hbar}\Omega_{\rm red}.
\]
For each admitted full-groupoid arrow \(g:x\to y\), suppose there is a Borel connection-preserving unitary lift
\[
\widetilde U_g:L_x\longrightarrow L_y
\]
compatible with the path correspondence, M6 boundary natural transformation, source identity, owner/history/RN provenance and typed residual destinations.

These are precisely the structural hypotheses of M8-UGS-05 Theorem 8.1 and M8-UGS-07 §6(D)–(E). They are not consequences of the rotation subgroup alone.

## 3. Theorem 3.1 — full-groupoid amplitude pseudofunctor and \(U(1)\) central extension

Under the hypotheses in §2, the amplitude fibers \(\mathcal H_x^{\rm amp}\) carry projective unitary arrow maps
\[
\bar\rho(g):\mathcal H_x^{\rm amp}\to PU(\mathcal H_y^{\rm amp})
\]
covering the complete-history correspondence and preserving the prequantum connection.

Choose local unitary lifts \(U_g\). For composable arrows define
\[
U_{g_2}U_{g_1}
=\chi(g_2,g_1)U_{g_2g_1},
\qquad \chi(g_2,g_1)\in U(1).
\]
Then:
1. \(\chi\) is a normalized groupoid 2-cocycle;
2. the arrow lifts form a \(U(1)\)-central extension of the admitted full UGS groupoid;
3. the amplitude assignment is a projective functor, with its associator given by \(\chi\);
4. its restriction to the rotation subgroup agrees with the spin cocycle \([\chi_j]\) when the selected orbit/spin sector is the one used in M8-GEN-01B;
5. after fixing the prequantum flat holonomy/character data, different local lift choices change \(\chi\) only by a groupoid coboundary;
6. the amplitude is invariant under admissible simultaneous diffeomorphism, homologous cut movement in the admitted cut domain, intermediate boundary representative change, and gluing reparenthesization, with physical causal insertion order unchanged.

**Proof.** The D37 path correspondences compose by M8-GEN-01A and satisfy the pentagon. The spin refinement and its rotation cocycle are M8-GEN-01B. M6 joint and paired-representative descent, together with the exact restricted cut-flux result, commute with these associators by M8-GEN-01C. The positive common reduced tangent and nondegenerate \(\Omega_{\rm red}\) give \(J\) by the polar theorem. Integrality gives the prequantum line and connection. The assumed all-arrow connection-preserving lifts define \(U_g\). Comparing \(U_{g_2}U_{g_1}\) with \(U_{g_2g_1}\) gives a unit-modulus scalar. Associativity of the operators gives
\[
\chi(g_3,g_2g_1)\chi(g_2,g_1)
=\chi(g_3,g_2)\chi(g_3g_2,g_1),
\]
which is exactly M8-UGS-07 Theorem IV. Rephasing the lifts changes \(\chi\) by a coboundary. Fixing flat holonomies removes the remaining character ambiguity. Since the boundary natural transformation and the correspondence associator commute, the same amplitude is obtained under the allowed cut and gluing reparenthesizations. The ordered arrows are never permuted, so causal insertion order is preserved. This is M8-UGS-05 Theorem 8.1 with the new functorial coherence and M6 boundary naturality supplied by M8-GEN-01A/B/C. \(\square\)

## 4. Theorem 4.1 — unconditional subgroupoid closure already available

Without adding the full-groupoid hypotheses of §2, M8-GEN-01A/B/C already give a phase-sensitive coherent construction on \(\mathcal G_{\rm rot,R1}\), on the declared admitted domain:
- complete-history D37 correspondence composition and pentagon;
- common path–spin Hilbert fiber \(L^2(P;V_j)\);
- Koopman/RN times equivariant spin unitary for certified R1 arrows;
- \(SU(2)\) central multiplier and its normalized \(U(1)\) cocycle;
- M6 joint and paired-\(dY\) boundary naturality;
- restricted homologous-cut independence when the M8-CUT-FLUX-01 fixed-edge/tangent hypotheses hold.

This is a genuine phase-sensitive pseudofunctor on the specified subgroupoid. It is not the whole non-rotational cut/gluing/diffeomorphism groupoid and does not by itself construct the prequantum line over the complete reduced M6 phase space.

## 5. Global obstruction theorem — why the remaining hypotheses cannot be inferred from the real path/boundary data alone

Two independent non-implication results in the existing repository remain controlling.

### 5.1 The complex-polarization obstruction

M8-UGS-04 Theorem 2.1 exhibits, on the same real symplectic plane \((\mathbb R^2,dq\wedge dp)\), a continuum of distinct positive compatible complex structures \(J_a\). Thus the real M6 symplectic form and its naturality do not determine a unique \(J\). M8-UGS-05 further shows that the M7 real tensor observable, D37 path Hilbert and M7 variational operator do not automatically produce the same positive Fisher form on the reduced M6 tangent.

M8-UGS-04A/04B and 04C-R1 identify the precise outstanding equality: the full score-null kernel must equal the source-to-M6 PH gauge/null kernel on the same common tangent, with the full moving-boundary score in the required \(L^2\) space. The existing local positive Gram block is not that global identity.

### 5.2 The phase/holonomy obstruction

M8-UGS-02 proves that every measurable \(\vartheta\) gives another norm-preserving lift
\[
U_T^\vartheta f=e^{i\vartheta}f\circ T
\]
of the same measure-preserving source chart map. Thus positive RN transport and real frame transport do not determine a unique \(U(1)\) phase. M8-UGS-05 shows that even curvature leaves flat unitary twists/characters; uniqueness requires fixed holonomy/character data. M8-UGS-07 Theorem IV converts an already-existing all-arrow projective action into a cocycle, but does not construct that action.

These are global structural obstructions. No local spin value, corner area, or finite-cell numerical substitution can resolve them.

## 6. Exact hypothesis audit against the current controlling receipts

| Full M8 hypothesis | Controlling source | Current ruling |
|---|---|---|
| Complete D37 physical-plus-typed-residual path law and R1 Hilbert transport | D32–D37 / M8-UGS-03 | GLOBAL_PASS on admitted carrier |
| Kernel/cut associativity and correspondence pentagon | M8-UGS-01 / M8-GEN-01A | Proved on admitted standard-Borel complete-history arrows |
| Spin fiber and rotation \(U(1)\) multiplier | M8-UGS-06/07/08 / M8-GEN-01B | Proved on rotation-enriched certified R1 subgroupoid |
| M6 oriented joint and paired-\(dY\) naturality | M6-SC-001 / M6D/M6F / M8-GEN-01C | Proved on declared M6 boundary domain |
| Zero swept-side flux for cut motion | M8-CUT-FLUX-01 | PASS_SCOPED: affine-flat source-family tangent, fixed physical edge datum |
| Full same-tangent Fisher positivity and exact PH gauge/null quotient | M8-UGS-04A/04B/04C-R1 | OPEN |
| Full same-root PH-02 edge/current/endpoint/M6 receiving equality and on-shell solution lift | M7-PH-01/02/03 and M8-UGS-05/07 | OPEN in the controlling M8 receipts |
| Relative/edge-corrected prequantum integrality and fixed holonomies | M8-UGS-05/07 | Conditional theorem; not instantiated as a full reduced-groupoid line |
| Connection-preserving projective action on every admitted UGS arrow | M8-UGS-05/07 | Conditional theorem; rotation/R1 subgroup only constructed |
| Unique full-groupoid phase | M8-UGS-05/07 | Conditional on the preceding global data and fixed flat characters |

The table is a theorem-dependency audit, not a request to redo local numerical work. In particular, the local \(N=101\) corner selector and spin value are not premises of the correspondence pentagon or the rotation-subgroup cocycle.

## 7. Final M8 ruling

The completed result is:

\[
\boxed{
\begin{aligned}
&\text{D37 correspondence pseudofunctor + pentagon: CLOSED},\\
&\text{path–spin rotation phase pseudofunctor: CLOSED on }\mathcal G_{\rm rot,R1},\\
&\text{M6 boundary naturality: CLOSED on its declared M8 cut domain},\\
&\text{full-groupoid amplitude and unique }U(1)\text{ phase:}\\
&\qquad\text{PROVED CONDITIONALLY by M8-UGS-05 Theorem 8.1 / M8-UGS-07 Theorem IV.}
\end{aligned}}
\]

**Unconditional full canonical-root M8 closure is not claimed.** The repository's own controlling records establish that the missing step is the global common reduced Kähler/prequantum structure and the connection-preserving action on every admitted arrow. This is not a local numerical obstruction, and it must not be disguised as one.

No source identity, owner genealogy, pointer/segment/root, denominator, conditional kernel, RN provenance, or typed residual mass is changed. No residual mass is set to zero. The complete physical-plus-residual D37 carrier remains the underlying path object.

## 8. Controlling theorem sources

- M8-UGS-05 Theorem 8.1: conditional endogenous amplitude closure.
- M8-UGS-07 Theorem IV: all-arrow projective unitary action implies groupoid \(U(1)\) cocycle.
- M8-UGS-07 §6(A)–(E): exact canonical-root conditional closure hypotheses.
- M8-UGS-08 Theorems I/IV: common path–spin Hilbert and endogenous rotation phase.
- M8-UGS-04 Theorem 2.1: symplectic non-uniqueness of compatible complex structures.
- M8-UGS-02: arbitrary phase-twist non-uniqueness of positive RN transport.
- M8-UGS-01: source-law cut disintegration and gluing associativity.
- M8-CUT-FLUX-01: restricted swept-side flux theorem.
- M6-SC-001 and M6B–M6F: same-source M6 boundary closure.
- M8-GEN-01A/B/C: correspondence, spin-phase and boundary-natural transformations.

No local corner, area, or spin-number evaluation is used.


## 终审状态纠偏（2026-12-04）

**定理状态：CLOSED（严格按本文件声明域）。** 本文件已证明的结构定理、自然性、cocycle 或 promotion 结论均登记为 CLOSED。若本文件是条件性定理，其假设仍是该定理的适用条件；不把“条件定理已证明”偷换成“所有条件在 canonical root 已满足”。

**M8 原始门槛：** 不要求逐箭头枚举，也不要求采用某一指定的 reduced-base 映射或实现路线。H5 的 groupoid lift 量词仅覆盖原始定义中的 admitted cut/gluing/diffeomorphism groupoid。R3 directed correspondence 不自动变成可逆箭头，不额外要求逐个生成 same-primitive-mark coefficient。

本 CLOSED 不扩张本文件原声明域，不宣告原始 M8 五项假设已全部成立。
