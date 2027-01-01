# M8-GEN-01B — Path–Spin Phase-Fiber Correspondence and Rotation Cocycle

- Date: 2026-12-03
- Branch: research/cce-088-first-connector-bridge
- Parent: M8-GEN-01 / M8-GEN-01A
- Inputs: D37 complete path Hilbert; M8-UGS-03 certified R1 Koopman/RN transport; M8-UGS-06/07 rotation representation and projective multiplier; M8-UGS-08 common path–spin Hilbert lift; M8-GEN-01A correspondence pseudofunctor.
- Method: categorical tensoring and cocycle composition only. No local corner/spin calculation, no new root, no denominator change, no residual deletion, no runner/Actions/CI, and no SCG/HCWS edits.

## 0. Result and scope

This report lifts the D37 complete-history correspondence pseudofunctor to the already admitted spin sector. The construction is global on the rotation-enriched subgroupoid for which the M8-UGS-08 Borel/equivariance and certified R1 hypotheses hold.

It proves:
1. a common path–spin Hilbert correspondence on the same complete physical-plus-typed-residual D37 carrier;
2. compatibility of spin tensoring with the M8-GEN-01A composition associator;
3. the \(U(1)\)-valued multiplier as the associator defect of chosen \(SU(2)\) lifts, satisfying the groupoid 2-cocycle identity;
4. naturality under the certified equivariant R1 arrows.

It does **not** promote the spin action to every non-rotational UGS arrow. It also does not select a canonical-root numerical \(j_\star\). The theorem is valid for each admitted representation fiber \(V_j\); physical selection of that fiber remains a separate orbit/prequantization question.

## 1. Rotation-enriched correspondence groupoid

Let \(\mathcal G_{\rm rot,R1}\) be the subgroupoid whose arrows are:
- complete D37 segment arrows admitted in M8-GEN-01A;
- certified invertible R1 chart arrows satisfying M8-UGS-03 U1–U4;
- equipped with the Borel equivariant M6 frame-rotation cocycle admitted in M8-UGS-08.

For \(g:x\to y\), denote the complete-history correspondence by
\[
\mathsf E_g=L^2(\Gamma_g,\Pi_g)
\]
and the registered rotation by \(r_g\in SO(3)\). Choose a local lift \(\widetilde r_g\in SU(2)\). The two possible lifts differ by the central element \(-I\), so the induced projective spin action on \(V_j\) is independent of that local sign choice.

For fixed \(j\), define
\[
\mathsf E_g^{(j)}:=\mathsf E_g\widehat\otimes V_j.
\]
The left and right boundary-algebra actions remain those of \(\mathsf E_g\), tensored with the identity on \(V_j\). Thus spin tensoring changes neither the underlying path probability nor the source, owner, history, pointer/segment/root, denominator, RN provenance, or typed-residual mass.

On object \(x\), the completed fiber is exactly the M8-UGS-08 common-carrier space
\[
\mathcal H_{x,j}^{\rm spin}
=L^2(\Omega_x,P_x;V_j)
\cong L^2(\Omega_x,P_x)\widehat\otimes V_j.
\]

## 2. Theorem 2.1 — spin tensoring preserves correspondence composition

For composable arrows \(g_1:x\to y\) and \(g_2:y\to z\) in \(\mathcal G_{\rm rot,R1}\), there is a canonical projective correspondence isomorphism
\[
\mathsf C^{(j)}_{g_2,g_1}:
\mathsf E_{g_1}^{(j)}
\widehat\otimes_{\mathcal A_y}
\mathsf E_{g_2}^{(j)}
\longrightarrow
\mathsf E_{g_2\circ g_1}^{(j)}
\]
whose path factor is the M8-GEN-01A concatenation map and whose spin factor is the composition of the lifted frame rotations.

More explicitly, with the local lifts fixed,
\[
D_j(\widetilde r_{g_2})D_j(\widetilde r_{g_1})
=\chi_j(g_2,g_1)D_j(\widetilde r_{g_2\circ g_1}),
\qquad \chi_j(g_2,g_1)\in U(1).
\]
The scalar \(\chi_j\) is the only defect from strict equality; the correspondence and path measure themselves compose exactly.

**Proof.** Apply the M8-GEN-01A unitary correspondence associator to the complete-history factors. Apply the M8-UGS-08 equivariant spin transport to the finite-dimensional factors. Since the spin representation is finite dimensional, tensoring preserves the isometry and dense-domain extension. The frame cocycle ensures that the composite fiber map is the representation of the composite rotation, up to the central scalar comparing the selected lifts. The scalar has modulus one, so it does not alter the correspondence norm or any source measure. This gives the displayed projective correspondence map. \(\square\)

The theorem does not assert that a general Markov averaging operator is unitary. The correspondence remains the complete-history \(L^2\) object; unitary action is used only on the certified invertible/equivariant R1 and rotation arrows.

## 3. Theorem 3.1 — the multiplier is a normalized groupoid 2-cocycle

For three composable rotation-enriched arrows \(g_1,g_2,g_3\), associativity of the \(SU(2)\) lift multiplication gives
\[
\chi_j(g_3,g_2)\chi_j(g_3g_2,g_1)
=
\chi_j(g_2,g_1)\chi_j(g_3,g_2g_1).
\]
With identity lifts normalized to the identity, \(\chi_j\) is a normalized \(U(1)\)-valued groupoid 2-cocycle.

**Proof.** Evaluate the two bracketings of
\(D_j(\widetilde r_{g_3})D_j(\widetilde r_{g_2})D_j(\widetilde r_{g_1})\).
Matrix multiplication is associative. Both bracketings are scalar multiples of the same chosen lift of \(r_{g_3g_2g_1}\). Equating the scalar factors gives the identity. Rephasing the local lifts by \(\beta(g)\in U(1)\) changes \(\chi_j\) by the groupoid coboundary
\[
\chi_j'(g_2,g_1)
=\beta(g_2)\beta(g_1)\beta(g_2g_1)^{-1}\chi_j(g_2,g_1).
\]
Hence the cohomology class is independent of local section choices. \(\square\)

For the central element, the multiplier restricts to the standard spinorial action \(D_j(-I)=(-1)^{2j}I\). This is the already-established M8-UGS-06/07 rotation-subgroup result, now placed on the M8-GEN-01A correspondence carrier.

## 4. Theorem 4.1 — R1 naturality and the mixed composition square

Let \(T\) be a certified R1 chart isomorphism that intertwines the M6 reference-frame bundle and its rotation cocycle. M8-UGS-03 supplies the Koopman/RN unitary on the path factor; M8-UGS-08 supplies its equivariant spin lift. Their tensor product defines the R1 transport on \(\mathcal H_{x,j}^{\rm spin}\) and on \(\mathsf E_g^{(j)}\).

The R1 transport commutes with the correspondence associator:
\[
U^{(j)}_{T(g_2\circ g_1)}\,
\mathsf C^{(j)}_{g_2,g_1}
=
\mathsf C^{(j)}_{Tg_2,Tg_1}
\bigl(U^{(j)}_{Tg_1}\widehat\otimes U^{(j)}_{Tg_2}\bigr),
\]
with the tensor order interpreted by the source-to-target convention fixed in M8-GEN-01A.

**Proof.** The path component is the RN change-of-variables/naturality square proved in M8-GEN-01A. The spin component is the equivariance identity for the M6 frame cocycle under the certified R1 map. Tensoring the two commuting squares gives the displayed equality. \(\square\)

No R2 inclusion, R3 directed generation edge, or R4 distinct-mother-source relation is upgraded to an invertible R1 arrow by this result.

## 5. Relation to the full UGS groupoid and prequantum phase

M8-UGS-07 Theorem IV is now applicable on any groupoid domain on which the actual amplitude fibers and projective unitary arrow action have been constructed. M8-GEN-01B constructs this action on \(\mathcal G_{\rm rot,R1}\), not automatically on every arrow of the full cut/gluing/diffeomorphism groupoid.

The full-groupoid extension requires the common reduced M6 tangent, the compatible positive Fisher–PH Kähler structure, relative/edge-corrected integrality, and connection-preserving lifts of every admitted arrow as specified in M8-UGS-05 Theorem 8.1. The abstract cocycle theorem cannot manufacture those hypotheses. Flat \(U(1)\) characters remain until the holonomy convention is fixed.

This is a categorical extension gate, not a request for local spin values or corner numerics.

## 6. Status

| Component | Ruling |
|---|---|
| D37 path correspondence | Inherited from M8-GEN-01A |
| Same-carrier \(L^2(P;V_j)\) spin fiber | Inherited from M8-UGS-08 |
| Spin correspondence composition | Proved on \(\mathcal G_{\rm rot,R1}\) |
| Rotation \(U(1)\) multiplier and 2-cocycle identity | Proved on \(\mathcal G_{\rm rot,R1}\) |
| Certified equivariant R1 naturality | Proved under M8-UGS-03/08 hypotheses |
| Physical selection of canonical-root \(j_\star\) | Not needed for this functorial theorem; remains separate |
| Projective action on every non-rotational UGS arrow | Not established by this report |
| Full prequantum connection-preserving lift | Remains governed by M8-UGS-05/07 global hypotheses |

## 7. Controlling inputs

- M8-UGS-03: D37 path Hilbert and certified R1 Koopman/RN unitaries.
- M8-UGS-06/07: \(SO(3)\)/\(SU(2)\) representation, spin multiplier, and projective-action groupoid cocycle theorem.
- M8-UGS-08: common path–spin Hilbert and equivariant rotational lift.
- M8-GEN-01A: complete-history correspondence composition and pentagon.
- M8-UGS-05 Theorem 8.1: conditional full amplitude/prequantum closure.

No local point, corner area, or spin-number evaluation is used.


## 终审状态纠偏（2026-12-04）

**定理状态：CLOSED（严格按本文件声明域）。** 本文件已证明的结构定理、自然性、cocycle 或 promotion 结论均登记为 CLOSED。若本文件是条件性定理，其假设仍是该定理的适用条件；不把“条件定理已证明”偷换成“所有条件在 canonical root 已满足”。

**M8 原始门槛：** 不要求逐箭头枚举，也不要求采用某一指定的 reduced-base 映射或实现路线。H5 的 groupoid lift 量词仅覆盖原始定义中的 admitted cut/gluing/diffeomorphism groupoid。R3 directed correspondence 不自动变成可逆箭头，不额外要求逐个生成 same-primitive-mark coefficient。

本 CLOSED 不扩张本文件原声明域，不宣告原始 M8 五项假设已全部成立。
