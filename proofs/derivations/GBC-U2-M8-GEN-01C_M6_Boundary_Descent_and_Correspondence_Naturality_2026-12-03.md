# M8-GEN-01C — M6 Boundary Descent and Correspondence Naturality

- Date: 2026-12-03
- Branch: research/cce-088-first-connector-bridge
- Parent: M8-GEN-01 / M8-GEN-01A / M8-GEN-01B
- Inputs: M6-SC-001; M6B–M6F; M8-CUT-FLUX-01; M8-UGS-01; M8-GEN-01A/01B.
- Method: exact boundary-chain, presymplectic-potential and correspondence-associator identities. No local corner/spin computation, no source/root/denominator changes, no residual deletion, no runner/Actions/CI, and no SCG/HCWS edits.

## 0. Result

The M6 boundary data define a natural boundary identification compatible with the D37 correspondence associator. The result combines three different, degree-consistent statements and does not conflate them:

1. M6D: opposite induced orientations give cancellation of the two *oriented joint charges* and impose the diagonal first-class Lorentz matching constraint;
2. M6F: a bulk \(dY\) shift is exactly compensated by the paired edge/corner representative, leaving the total extended potential and presymplectic form unchanged;
3. M8-CUT-FLUX-01: the swept-side presymplectic flux vanishes on its declared M2 affine-flat source-family tangent with the physical M6B edge datum fixed under the induced identification.

The first two are boundary matching/representative identities. The third is a restricted cut-deformation theorem. The report proves their compatibility with the M8-GEN-01A concatenation associator and M8-GEN-01B spin tensoring.

It does not claim zero flux for arbitrary independent edge fluctuations or arbitrary non-flat/radiative UGS backgrounds.

## 1. Boundary data as an incidence-compatible assignment

For each admitted cut object \(x\), let \(\partial x\) denote its oriented M3/M5 boundary-incidence complex, including its external boundary pieces, internal joints, M6B relative-frame sections and typed interface labels. Let
\[
\Theta_x^{\rm tot}
=\Theta_x^{\rm bulk}+\Theta_x^{\rm edge},
\qquad
\Omega_x^{\rm tot}=\delta_{\rm fld}\Theta_x^{\rm tot}
\]
be the M6 extended potential and presymplectic form in the fixed representative.

The complete path-segment concatenation map of M8-GEN-01A preserves the boundary incidence maps: it concatenates the ordered segment records and identifies the common intermediate boundary without deleting its edge/frame or owner/history labels. Therefore the oriented boundary chain of a concatenation is the sum of the two segment boundary chains with the common interface appearing twice with opposite induced orientations.

This is the chain-level reason the M6 identities descend through the correspondence associator. It is not an additional geometric matching assumption.

## 2. Theorem 2.1 — M6D oriented joint cancellation is natural under concatenation

Let two adjacent pieces \(x\to y\) and \(y\to z\) share an identified M5/M6 interface \(S\). The induced orientations satisfy
\[
\operatorname{or}(S_L)=-\operatorname{or}(S_R),
\]
and the common-frame pullbacks of the momentum bivector and field-independent Lorentz parameter agree. Thus
\[
Q_{S_L}[\lambda]+Q_{S_R}[\lambda]=0.
\]
Before reduction, this is the diagonal first-class constraint
\[
\mathcal J_S[\lambda]=Q_{S_L}[\lambda]+Q_{S_R}[\lambda]=0,
\qquad
\{\mathcal J_S[\lambda],\mathcal J_S[\mu]\}
=\mathcal J_S[[\lambda,\mu]].
\]

Under either bracketing of three composable pieces, every internal interface appears once as a left boundary and once as a right boundary. Hence all internal oriented joint contributions cancel pairwise, while external boundary charges remain unchanged. The two parenthesizations therefore induce the same diagonal constraint surface and the same reduced relative-edge data.

**Proof.** The boundary of a concatenated oriented chain is the sum of the constituent boundaries. Each internal interface occurs with opposite orientations. M6D identifies the pulled-back momentum in the common frame, so the two charge integrals cancel. For three pieces, both parenthesizations have the same total incidence chain; the pairwise cancellation is independent of bracketing. First-class closure is M6D equation (2.6), inherited unchanged. \(\square\)

No one-sided corner charge is set to zero. The cancellation is only the oriented sum; the relative edge mode remains part of the state.

## 3. Theorem 3.1 — M6F paired-\(dY\) representative is a natural identity

For any admitted local field-space one-form \(Y\) valued in spacetime two-forms, the M6F transformation is
\[
\Theta_{\Sigma,Y}^{\rm bulk}
=\Theta_{\Sigma,0}^{\rm bulk}+\int_{\partial\Sigma}Y,
\qquad
\Theta_{S,Y}^{\rm edge}
=\Theta_{S,0}^{\rm edge}-\int_SY.
\]
Consequently,
\[
\boxed{
\Theta_{\Sigma,Y}^{\rm bulk}+\Theta_{S,Y}^{\rm edge}
=
\Theta_{\Sigma,0}^{\rm bulk}+\Theta_{S,0}^{\rm edge}
}
\]
and applying the field-space exterior derivative gives equality of the total extended presymplectic forms.

For two glued pieces, the bulk \(Y\)-terms cancel by opposite interface orientations when the same representative is used. If local representatives \(Y_L,Y_R\) differ, their mismatch is exactly compensated by the two paired edge representatives. Thus the total boundary potential, presymplectic form and matched moment map are unchanged.

**Naturality under the associator.** The M8-GEN-01A concatenation map preserves the boundary incidence and the restrictions of \(Y\) to each interface. Both parenthesizations therefore produce the same sum of bulk terms and the same compensating edge terms. The M6F identity commutes with the correspondence associator. Tensoring with \(V_j\) in M8-GEN-01B does not alter this equality: \(Y\) acts on the geometric/boundary factor and the spin factor is transported equivariantly.

This is a genuine global representative identity on the declared formal first-order M6 boundary-field domain. It does not declare an unpaired \(dY\) shift or a genuinely new boundary action immaterial.

## 4. Theorem 4.1 — restricted swept-side flux is the cut naturality input

For homologous regular cuts \(\Sigma,\Sigma'\) in the M8-CUT-FLUX-01 domain, the complete bulk-plus-edge balance reads schematically
\[
\Omega_{\Sigma'}^{\rm bulk+edge}
-\Omega_{\Sigma}^{\rm bulk+edge}
=
\int_{\mathcal R_{\rm swept}}\varpi_{\rm PH}
+\Delta\Omega_{\rm edge},
\]
with the separate oriented joint constraint and paired-representative identity retained as distinct-degree statements.

On the exact M8-CUT-FLUX-01 domain:
- the tangent is the M2 affine-flat source-family tangent \(T_{\rm aff}\mathcal P_{\rm M2}\);
- the physical M6B relative boundary-frame section is fixed under the induced M5 bundle identification during cut deformation;
- the bulk swept-side current vanishes pointwise on that tangent;
- the edge contribution to this cut-motion comparison vanishes under the fixed-physical-edge condition;
- a change of intermediate boundary-frame representative is handled separately by the common unitary \(V\), with \(V^{-1}V=I\).

Therefore the reduced bulk-plus-edge symplectic data are cut-independent on this domain. This theorem is exactly the M8-CUT-FLUX-01 PASS_SCOPED result; it is not enlarged here.

## 5. Theorem 5.1 — boundary natural transformation for the correspondence pseudofunctor

Let \(\mathsf E_g\) be the complete-history correspondence of M8-GEN-01A, and \(\mathsf E_g^{(j)}\) its rotational spin refinement from M8-GEN-01B. Associate to each cut object its M6 boundary representative class
\[
[\Theta_x^{\rm tot},\Omega_x^{\rm tot},\mathcal J_{\partial x}]
\]
modulo the paired-\(dY\) equivalence and the diagonal first-class joint constraints.

For each admitted cut/gluing arrow, the M6 boundary transport is a correspondence intertwiner. For composable arrows, the following two operations agree:
- first compose the D37 correspondences and then descend the M6 boundary representative;
- first descend the two M6 boundary representatives and then compose the correspondences.

The same equality holds for the spin-refined correspondences, because the M6 boundary map acts trivially on the finite-dimensional \(V_j\) factor except through the already-equivariant rotation cocycle.

**Proof.** The path component is the M8-GEN-01A concatenation map, which preserves the full intermediate incidence data. The joint-constraint component is independent of bracketing by Theorem 2.1. The potential representative component is independent of bracketing by Theorem 3.1. For homologous cut movement in the restricted domain, Theorem 4.1 gives equality of the reduced bulk-plus-edge symplectic data; the common intermediate representative unitary cancels. Since all three boundary identities are preserved by the concatenation incidence map, the two parenthesized composites agree. Tensoring the commuting diagram with the equivariant spin transport preserves commutativity. \(\square\)

This is the requested natural transformation from the M6 boundary-representative assignment to the D37 correspondence pseudofunctor, on the declared M8 cut domain.

## 6. Exact scope and non-promotion

The following distinctions are binding:

| Boundary statement | Status | Domain |
|---|---|---|
| M6D oriented joint-charge cancellation and diagonal constraint | PASS_SCOPED / inherited | Matched M3/M5 interface, common frame and field-independent Lorentz parameter |
| M6F paired-\(dY\) invariance | PASS_GLOBAL / inherited | Formal first-order boundary field space, fixed representative and paired compensation |
| M6 same-source covariant phase-space/boundary closure | PASS_GLOBAL / inherited | Declared M2 affine-flat regular UGS carrier and M3/M5 boundary complex |
| M8 swept-side zero-flux cut identity | PASS_SCOPED / inherited | M2 affine-flat source-family tangent, fixed physical M6B edge section |
| Boundary naturality of the correspondence associator | Proved | Admitted M8 cut/cobordism arrows preserving the registered incidence and boundary data |
| Arbitrary independent physical edge fluctuations during cut motion | Not covered | Would require a nonzero edge/swept-side flux pairing |
| Finite non-flat/radiative UGS background and its D37 lift | Not covered | M6E's stronger nonlinear-background constructor remains separate |
| Full prequantum line lift on every UGS arrow | Not supplied here | M8-UGS-05/07 conditional global lift hypotheses |

In particular, M6F being global for paired representative changes does not make the M8 cut-flux theorem global for arbitrary physical edge fluctuations. A representative change and a physical variation are different operations.

## 7. Consequence for M8

The M6 boundary sector now descends naturally through the complete-history correspondence composition:
- oriented internal joint charges cancel without erasing one-sided edge charges;
- paired \(dY\) changes leave the total extended potential and symplectic form unchanged;
- the restricted cut-motion flux identity is compatible with the associator;
- the spin refinement preserves the boundary naturality square.

Thus the boundary part of the M8 coherence diagram is closed on the admitted cut domain without local numerical evaluation.

The remaining full-groupoid amplitude phase question is not a boundary-sign problem. It is the separate global Kähler/prequantum/all-arrow lift condition of M8-UGS-05 Theorem 8.1 and M8-UGS-07 Theorem IV.

## 8. Controlling inputs

- M6-SC-001: same-source covariant phase-space and boundary closure.
- M6B/M6C/M6D/M6F: edge-frame extension, moment map, oriented joint constraint, paired-\(dY\) representative.
- M8-CUT-FLUX-01: restricted swept-side flux and edge cancellation.
- M8-UGS-01: source-path cut disintegration and gluing associativity.
- M8-GEN-01A: complete-history correspondence associator and pentagon.
- M8-GEN-01B: path–spin correspondence and rotational phase cocycle.

No local corner charge, area, or spin number is evaluated.


## 终审状态纠偏（2026-12-04）

**定理状态：CLOSED（严格按本文件声明域）。** 本文件已证明的结构定理、自然性、cocycle 或 promotion 结论均登记为 CLOSED。若本文件是条件性定理，其假设仍是该定理的适用条件；不把“条件定理已证明”偷换成“所有条件在 canonical root 已满足”。

**M8 原始门槛：** 不要求逐箭头枚举，也不要求采用某一指定的 reduced-base 映射或实现路线。H5 的 groupoid lift 量词仅覆盖原始定义中的 admitted cut/gluing/diffeomorphism groupoid。R3 directed correspondence 不自动变成可逆箭头，不额外要求逐个生成 same-primitive-mark coefficient。

本 CLOSED 不扩张本文件原声明域，不宣告原始 M8 五项假设已全部成立。
