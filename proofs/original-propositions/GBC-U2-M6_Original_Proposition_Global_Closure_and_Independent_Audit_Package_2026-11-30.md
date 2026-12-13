# GBC-U2-M6 — Original Proposition: Global Closure Theorem and Independent Audit Package

> **状态纠正（2026-12-12；控制依据：** `CCE test/FINAL/GBC-U2-M1-M12-ORIGINAL-DEFINITION-CROSS-INTERFACE-GLOBAL-CLOSURE-REGISTER-2026-12-11.md` **及** `CCE test/FINAL/GBC-U2-M1-M12-GLOBAL-PASS-STATUS-RECONCILIATION-AND-M10-PROMOTION-2026-12-11.md` **）：**
>
> **M1–M12 已全局闭合、条件定理已正式证明成立。** GLOBAL_PASS 均严格按各自原始定义、声明 carrier/admitted domain 或原始条件定理范围理解。
>
> **过时结论、废弃：** 本文若把 M6 原始接口 aggregate 判为 PARTIAL/OPEN，或保留与最新总登记冲突的旧状态标签，均已被 2026-12-11 控制性登记取代；不得再作为当前接口状态或论文待办引用。
>
> **仍然有效的范围限定：** M6 原始接口现登记为 GLOBAL_PASS（declared-carrier relative）：即原始 M2 affine-flat regular Lorentzian carrier 与 M3/M5 boundary complex 上全局成立。文中将 M6 aggregate 写为 PASS_SCOPED 的旧标签已过时；non-flat/radiative UGS background constructor 仍是超出原始 M6 carrier 的强化问题，不构成原始 M6 缺口。 本文具体引理、局部计算与更强命题不因 aggregate 状态更新而删除。


- Date: 2026-11-30
- Branch: research/cce-088-first-connector-bridge
- Scope: CCE test/gravity/ only.
- Controlling theorem: GBC-U2-M6_Same_Source_Covariant_Phase_Space_and_Boundary_Closure_2026-11-29.md (M6-SC-001).
- Supporting proofs: M6A, M6B, M6C–M6F, and M6E-1B listed in §8.
- No runner, GitHub Actions, new source, new geometry constructor, or frozen SCG/HCWS edits.

## 1. Scope: the original M6 is the target

The original M6 proposition is:

**M6 — Geometric boundary matching and charge compatibility (G-6).** On the same source-covariant phase space and boundary closure, complete M6 requires M6A–M6F to share one UGS background, the M3/M5 boundary complex, first-order symplectic current, boundary frame, corner charges, oriented joint constraints, and paired representative law, with the background remaining M2 affine-flat.

The independent review has confirmed the core calculations and the same-source assembly, but requires the overall acceptance label to remain **M6 = PASS_SCOPED**. The stronger wording is permitted only with its explicit carrier-relative qualification: **M6-ORIGINAL = PASS_GLOBAL relative to the complete declared \\(S_{\\rm reg}^{\\rm aff}\\) carrier and its D37 recursive path law.** This qualified statement does not erase the scoped hypotheses of the individual parts or enlarge the quantifier to arbitrary Lorentzian geometries or every formal first-order field configuration.

A finite non-flat/radiative UGS background constructor, a nonzero-background-curvature/shear theorem, and its D37 lift are outside this audit. They are not requirements of the original M6 proposition and must not be used to downgrade, reopen, or delay its closure.

## 2. Common background and source data

Fix an admitted regular UGS state s in the declared M2 affine-flat regular Lorentzian carrier. Its canonical coframe is
\[
e_s^0=r_s\,dt,\qquad e_s^i=dx^i-c_s^i\,dt,\qquad r_s>0,
\]
where c_s and r_s are constant on the declared affine event chart. Its unique torsion-free connection, curvature and torsion are
\[
\omega_s^{IJ}=0,\qquad F_s^{IJ}=0,\qquad T_s^I=0.
\]
The same complete state supplies the M3 null sheets, caps, common corner, induced orientations, normalized null frames, and M5 boundary incidence and matching data. The M4/M5 background shear is zero.

The fixed Palatini–Holst conventions are
\[
P_{IJ}(e)=\frac12\epsilon_{KLIJ}e^K\wedge e^L
+\frac1\gamma e_I\wedge e_J,\qquad
L_{\rm PH}=\frac1{2\kappa}P_{IJ}\wedge F^{IJ}.
\]
Every boundary pullback of P is computed from this same tetrad. At a shared interface,
\[
\iota_L^*e_s=\iota_R^*e_s,\qquad
\iota_L^*P_s=\iota_R^*P_s,
\]
and the induced orientations are opposite. No independent interface metric, momentum, connection, source, denominator, or boundary incidence is introduced.

## 3. Theorem M6-SC-001 — original M6 closure (scoped acceptance; carrier-relative global strengthening)

Let S_reg^aff be the declared UGS-generated M2 affine-flat regular Lorentzian carrier, equipped with its established complete-state path law and D32–D37/UGS-SW7 recursive structure. Equip each state with the same-state M2 tetrad and M3/M5 boundary complex of §2, and use the fixed Palatini–Holst functional and M6B relative boundary-frame extension.

Then, simultaneously on this one source background and boundary complex:

1. **M6A — source-native connection and restricted bulk presymplectic matching.** The unique torsion-free spin connection determined by the M2 tetrad is omega=0, with F=T=0. On the restricted fixed-internal-frame affine-family tangent directions, delta omega=0, so the Palatini–Holst potential/current pull back as stated in M6A. The induced connection data match on the M3/M5 sheets, caps and corners.
2. **M6B — boundary Lorentz edge extension.** The M5 normal/screen data and M2 tetrad determine a patchwise source-generated reference boundary-frame bundle. Its relative Lorentz frame v has extended potential
   \[
   \Theta_\Sigma^{\rm ext}
   =\frac1{2\kappa}\int_\Sigma P_{IJ}\wedge\delta\omega^{IJ}
   +\frac1{2\kappa}\int_{\partial\Sigma}P_{IJ}(\delta v\,v^{-1})^{IJ}.
   \]
   The dressed connection is omega^v=v^{-1}dv on this flat bulk background; it is an edge-frame connection, not a new bulk curvature source.
3. **M6C — integrable corner charges and Lorentz algebra.** For field-independent boundary parameters and the declared fixed-corner embedding/orientation conditions,
   \[
   Q_S[\lambda]=-\frac1{2\kappa}\int_S P_{IJ}\lambda^{IJ},\qquad
   \delta Q_S[\lambda]=-\frac1{2\kappa}\int_S\delta P_{IJ}\lambda^{IJ},
   \]
   so the moment map is integrable and equivariant:
   \[
   \{Q_S[\lambda],Q_S[\mu]\}=Q_S[[\lambda,\mu]].
   \]
   Both Palatini and Holst terms are retained.
4. **M6D — oriented joint matching.** On every declared shared M3/M5 interface the common pulled-back momentum is identified and induced orientations are opposite. Thus
   \[
   Q_{S_L}[\lambda]+Q_{S_R}[\lambda]=0,\qquad
   \mathcal J_S[\lambda]:=Q_{S_L}[\lambda]+Q_{S_R}[\lambda]=0,
   \]
   and the diagonal constraint is first class:
   \[
   \{\mathcal J_S[\lambda],\mathcal J_S[\mu]\}
   =\mathcal J_S[[\lambda,\mu]].
   \]
5. **M6E — first-order covariant tangent phase space at the same UGS background.** Direct first-order variation gives
   \[
   \delta L_{\rm PH}
   =E_I\wedge\delta e^I-\frac1{2\kappa}DP_{IJ}\wedge\delta\omega^{IJ}
   +d\theta_{\rm bulk}(\delta),\qquad
   \theta_{\rm bulk}=\frac1{2\kappa}P_{IJ}\wedge\delta\omega^{IJ}.
   \]
   The covariant current is
   \[
   \varpi_{\rm PH}(\delta_1,\delta_2)
   =\frac1{2\kappa}\left(
   \delta_1P_{IJ}\wedge\delta_2\omega^{IJ}
   -\delta_2P_{IJ}\wedge\delta_1\omega^{IJ}\right).
   \]
   For two on-shell linearized solutions at the same background, d varpi=0. This is the full first-order tangent system based at the UGS background. It neither asserts that the restricted M6A family has nonzero current nor constructs a new finite non-flat UGS state.
6. **M6F — paired potential-representative compatibility.** Under theta_Y=theta_0+dY, Stokes' theorem adds + integral_S Y to the bulk hypersurface potential. The paired edge representative changes by minus integral_S Y. The total bulk-plus-edge potential, its field-space derivative, and the M6C/M6D charge/joint system are unchanged. This holds for admitted local Y under the fixed representative and paired compensation; it does not cover an unpaired shift or arbitrary new boundary action.
7. **Common-source recursive closure.** Tagged M6 observables are recomputed from complete child states under the existing D37 update. Their Borel/prefix-consistent path-law lift is inherited from D32–D37/UGS-SW7 on the declared regular carrier. The primitive source, state-specific denominator, actual continuation kernel, owner/history, first-root, D15 segment/pointer, RN cocycle and atlas provenance are unchanged. Every typed terminal, unresolved, defective, restart, nonregular or geometry-unavailable destination retains its original label and mass; no residual mass is set to zero or reassigned.

Therefore the acceptance ruling for the original proposition is:
\\[
\\boxed{\\textbf{M6-ORIGINAL = PASS\\_SCOPED.}}
\\]
The permitted strengthened formulation is:
\\[
\\boxed{\\textbf{M6-ORIGINAL = PASS\\_GLOBAL relative to the complete declared }
S_{\\rm reg}^{\\rm aff}\\textbf{ carrier and its D37 recursive path law.}}
\\]
**Mandatory qualification:** this GLOBAL is carrier-relative only. It quantifies over the complete declared regular affine-flat UGS carrier and its inherited complete-state recursion; it does not mean global over arbitrary UGS states, arbitrary geometries, or the entire formal first-order field space. The scoped acceptance label remains the primary ruling.

## 4. M6A–M6F: concrete proof methods and rulings

| Part | Controlling ruling | Concrete proof method actually used | Exact hypotheses and scope |
|---|---|---|---|
| **M6A** | PASS_SCOPED | Compute de^I=0 from the constant M2 coframe; solve the torsion-free Cartan equation for the unique omega=0, hence F=T=0. Directly vary the declared Palatini–Holst action and restrict its potential/current to fixed-frame affine-family tangent directions, where delta omega=0. Compare induced connection, screen and normal-frame data by pullback to actual M3/M5 pieces. | Canonical M2 affine-flat family; fixed internal frame; restricted affine-family variations; fixed boundary representative. |
| **M6B** | PASS_SCOPED | Build the reference boundary frame patchwise from the M2 tetrad, M5 normalized null/cap normals and screen dyad bundle. Use its Lorentz frame fiber as relative edge variable v. Derive the extended potential by adding the P delta-v-v-inverse corner pairing; use the Maurer–Cartan identity for its field-space derivative and verify simultaneous Lorentz invariance of dressed fields. | Same affine-flat background and actual M3/M5 boundary complex; source-generated frame bundle; no independent boundary action. |
| **M6C** | PASS_SCOPED | Differentiate the explicit moment-map functional Q_S[lambda]. For field-independent lambda the variation is exact. Use the cotangent-lifted Lorentz action, adjoint covariance of P and invariance of the Lorentz pairing to derive the equivariant moment-map algebra. Retain both Palatini and Holst pieces. | Fixed corner embedding/orientation, declared edge phase space, field-independent parameters. Field-dependent parameter correction is not included. |
| **M6D** | PASS_SCOPED | Identify the same tetrad momentum on both sides by the M5 interface pullback. Apply opposite induced orientations to show cancellation of oriented charges. Form the diagonal generator and use the M6C algebras to show the joint constraint is first class. Check null-cap and null-null incidences in the actual M3 boundary chain. | Declared shared interfaces, common internal-frame identification, matched momentum and opposite orientations. Neither one-sided charge is set to zero. |
| **M6E** | PASS_SCOPED in M6-SC-001 | Direct first-order variation of L_PH; derive connection/coframe equations, covariant current by antisymmetrized second variation, and d varpi=0 for on-shell linearized solutions. Distinguish M6A's restricted tangent subspace (delta omega=0) from the full first-order tangent space (generically delta omega nonzero) based at the same UGS background. | First-order covariant tangent phase space and linearized current conservation based at the declared M2 background. Not a finite non-flat/radiative UGS constructor. |
| **M6F core** | PASS_GLOBAL on formal first-order boundary-field domain | Apply Stokes to the exact potential ambiguity dY; define paired corner shift minus integral_S Y; show exact cancellation before and after field-space differentiation. Use opposite orientations and paired local representatives to prove internal-interface gluing. | Fixed no-extra-action representative and paired dY compensation; admitted local Y; finite M3 incidence gluing. |
| **M6F UGS lift** | PASS_GLOBAL on declared carrier | Treat boundary/charge/representative data as deterministic Borel observables of the complete UGS state; recompute on complete D37 children; invoke existing D32–D37/UGS-SW7 prefix/countable promotion. | Existing M2 affine-flat regular UGS carrier only. |

M6A–M6E are individually PASS_SCOPED because each has its own hypotheses and role. M6F's paired-dY identity is global on its stated formal boundary-field domain. The original M6 acceptance remains PASS_SCOPED. A stronger aggregate description, PASS_GLOBAL, is allowed only relative to the complete declared \\(S_{\\rm reg}^{\\rm aff}\\) carrier and its D37 recursive path law, because the components are assembled on the same state, tetrad, boundary incidence and inherited complete-state recursion.

## 5. Same-source assembly

This is not a collage of unrelated examples:

- One bulk geometry: M2 tetrad determines P, omega, F and T.
- One boundary complex: M3 null sheets, caps and corner, with M5 induced metrics, normalized null frames, orientations and interface identifications.
- One edge extension: M6B relative Lorentz frame bundle is built over that M5 boundary germ.
- One charge system: M6C uses the same P|_S; M6D uses the same pullback on opposite sides.
- One variational representative: M6F pairs each dY bulk change with its edge/corner compensation.
- One first-order tangent theory: M6E's full Palatini–Holst current is based at the same UGS background. M6A's restricted zero-current result is its restriction to a smaller tangent family, not a competing definition.
- One recursive source law: observables are recomputed on complete D37 child states, preserving source, denominator, kernel, owner/history, RN and typed residual structure.

The integrated on-shell symplectic-current balance retains flux through intervening side boundaries; it does not assert each side flux vanishes. The M6B corner term is separately defined on the two-dimensional corner; a spacetime 3-form is not integrated over that corner.

## 6. Audit qualifications and exact limits

1. **Affine-flat is the original background, not a defect.** F_s=0 and background shear sigma_s=0 are part of the declared M2/M5 setting.
2. **M6E is a first-order tangent theorem.** It proves variational and linearized-current identities at the same UGS background. It is not a finite non-flat solution theorem.
3. **M6A and M6E are consistent.** M6A restricts to fixed-frame affine-family tangent directions with delta omega=0. M6E retains the larger first-order tangent space, where delta omega is generally nonzero. The current can vanish on the former restriction and be nontrivial on the latter.
4. **M6C parameter hypotheses matter.** Integrability and the displayed algebra are for field-independent parameters and fixed-corner conditions. Field-dependent parameters require the additional P delta-lambda term and adjusted treatment.
5. **M6F is paired.** An unpaired dY changes the corner potential. Invariance is proved only with the compensating minus integral_S Y edge/corner shift. A genuinely new boundary action is not declared equivalent.
6. **GLOBAL is carrier-relative.** It quantifies over the complete declared regular UGS carrier and inherited D37/SW7 law, not arbitrary geometries, boundary actions, or formal residual states as if they were regular Lorentzian states.
7. **Residual accounting is preserved.** Typed residual destinations keep their original labels and masses. No residual is deleted, zeroed or silently reclassified.

No target-paper result is used as proof substitute: the connection follows from the M2 tetrad; the Palatini–Holst variation/current from direct variation; the charge algebra from the declared edge action and Lorentz equivariance; joint matching from pullback and orientation; representative compensation from Stokes.

## 7. Proposition for the independent review group

**Proposition M6-ORIGINAL.** On the declared UGS-generated M2 affine-flat regular Lorentzian carrier, with the same-state M3/M5 boundary complex and fixed Palatini–Holst interface functional, constructions M6A–M6F establish source-native connection matching, the Lorentz edge-mode extension, integrable field-independent corner charges and their Lorentz algebra, oriented first-class joint matching, the first-order covariant tangent symplectic-current conservation law based at the same UGS background, and paired-dY boundary-representative invariance. These constructions are compatible on one common source and are Borel/prefix-consistent under the existing complete-state D37 recursion, with source/measure/RN/owner/history/pointer invariants and typed residual masses preserved. **Acceptance: M6 = PASS_SCOPED.** The stronger wording **M6-ORIGINAL = PASS_GLOBAL** is permitted only relative to the complete declared \\(S_{\\rm reg}^{\\rm aff}\\) carrier and its D37 recursive path law, with the carrier-relative qualification stated alongside it.

Independent review checklist:
- Is the original M6 requirement correctly represented in §1?
- Do M6A–M6F share the same M2 tetrad and M3/M5 boundary complex?
- Are the Palatini–Holst variation and symplectic-current signs/conventions correct?
- Does M6B's edge potential support the M6C field-independent moment-map algebra?
- Are M6D's opposite-orientation sign and first-class property correct?
- Are M6A's restricted tangent result and M6E's full first-order tangent result compatible?
- Is the paired-dY cancellation correct with its limitations?
- Is Borel/D37 inheritance correctly invoked, preserving typed residual mass?
- Is PASS_GLOBAL quantified only over the declared carrier?

## 8. Controlling source documents

1. GBC-U2-M6_Same_Source_Covariant_Phase_Space_and_Boundary_Closure_2026-11-29.md — controlling aggregate theorem M6-SC-001.
2. GBC-U2-M6A_Source_Native_Connection_and_Boundary_Presymplectic_Matching_2026-11-29.md — M6A derivation and restricted tangent scope.
3. GBC-U2-M6B_Source_Native_Lorentz_Edge_Mode_Extension_2026-11-29.md — M6B reference frame bundle and edge potential.
4. GBC-U2-M6C_to_M6F_Corner_Charges_Joint_Matching_Nonflat_Variations_and_Boundary_Compatibility_2026-11-29.md — M6C–M6F derivations and scope.
5. GBC-U2-M6E-1B_RootJet_to_Spacetime_NoGo_and_Full_M6_Status_2026-11-29.md — exact affine-flat/zero-shear calculation and status correction, used only to distinguish the stronger non-flat extension from original M6.

## 9. Final ruling — amended after independent review

# M6 原始核心：通过

**原始 M6 = PASS_SCOPED。**

在同一个 UGS M2 仿射平坦背景和同一个 M3/M5 边界复形上，M6A–M6F 的主要几何、连接、预辛、edge-mode、角电荷、定向联合约束及成对代表律计算已经形成兼容的闭包链。

**允许的加强表述：**

\\[
\\boxed{\\textbf{M6-ORIGINAL = PASS\\_GLOBAL relative to the complete declared }
S_{\\rm reg}^{\\rm aff}\\textbf{ carrier and its D37 recursive path law.}}
\\]

**强制备注（使用加强表述时必须同时保留）：** 这里的 PASS_GLOBAL 仅表示相对于完整声明的 \\(S_{\\rm reg}^{\\rm aff}\\) 仿射平坦正则 UGS carrier 及其 D37 递归路径律全局成立；它不表示对全部 UGS 状态、任意几何或整个形式一阶引力场空间无条件成立。总体验收标签仍为 **PASS_SCOPED**，各子命题继续保留各自的适用假设与范围。

| Part | Final audited status |
|---|---|
| M6A | PASS_SCOPED |
| M6B | PASS_SCOPED |
| M6C | PASS_SCOPED |
| M6D | PASS_SCOPED |
| M6E | PASS_SCOPED — first-order covariant tangent system at the same UGS background; not every tangent direction is proved UGS-source-generated |
| M6F core | PASS_GLOBAL on its paired-\\(dY\\) formal boundary-field domain |
| M6F UGS lift | PASS_GLOBAL on the declared \\(S_{\\rm reg}^{\\rm aff}\\) carrier |
| M6-ORIGINAL aggregate | **PASS_SCOPED**; permitted strengthened wording: carrier-relative PASS_GLOBAL as qualified above |

**独立审核要求保留的限定：** (i) Palatini–Holst 泛函及其常数 \\(\\kappa,\\gamma\\) 是声明的接口数据；本证明直接变分该泛函，但没有从 UGS 推导该泛函或其参数；(ii) M6B 的 reference frame 由源生几何构造，而相对框架 \\(v\\) 是加入边界扩展相空间的坐标，不是由 UGS 生成概率律的随机场；(iii) M6E 证明同一 UGS 背景上的形式一阶切空间／电流恒等式，但没有证明每个形式切方向都是 UGS 源生方向；(iv) M6C 的显示可积性与代数使用场无关参数和固定 corner embedding/orientation；(v) M6F 不变性是配对的 \\(dY\\) 恒等式，不是任意新增边界作用量的不变性。

不包括、也不要求任何非平坦／辐射扩展来完成原始 M6。
