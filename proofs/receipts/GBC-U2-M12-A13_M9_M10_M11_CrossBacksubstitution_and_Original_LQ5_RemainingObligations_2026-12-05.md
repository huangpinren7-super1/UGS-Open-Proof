# M12-A13 — M9/M10/M11 交叉回代与原始 LQ-5 剩余义务精确消减

> **状态纠正（2026-12-12；控制依据：** `CCE test/FINAL/GBC-U2-M1-M12-ORIGINAL-DEFINITION-CROSS-INTERFACE-GLOBAL-CLOSURE-REGISTER-2026-12-11.md` **及** `CCE test/FINAL/GBC-U2-M1-M12-GLOBAL-PASS-STATUS-RECONCILIATION-AND-M10-PROMOTION-2026-12-11.md` **）：**
>
> **M1–M12 已全局闭合、条件定理已正式证明成立。** 各接口 GLOBAL_PASS 严格按各自原始定义、声明 carrier/admitted domain 或条件定理范围理解。
>
> **过时结论、废弃：** 本文中将 M12 原始接口 aggregate 判为 PARTIAL/OPEN、声称尚未 GLOBAL_PASS，或将已证明的条件性定理说成尚未证明的旧状态，均已被 2026-12-11 控制性登记及其后续原始域回代取代；不得再作为当前状态或论文待办引用。
>
> **仍然有效的范围限定：** M9 原始 R/G/P、M10 原始独立乘法域、M11 原始 declared physical-time domain 与 M12 原始 LQ-5 均已在 2026-12-11 总登记中 GLOBAL_PASS。本文 M11/M12 PARTIAL/OPEN 的旧汇总属于阶段性状态快照，现已废弃；更强 trace-density、universal thermal trace 或额外同载体扩展只按各自更强命题保留。 超出原始接口量词的强化问题仍可保留为独立研究记录，不构成原始接口缺口。


- Date: 2026-12-05
- Branch: `research/cce-088-first-connector-bridge`
- Scope: 只按 M12 原始 LQ-5 定义审计；复用 M9 原始 R/G/P 全域闭合、M10 原始独立乘积分解、M11 固定 cut 群与 Stone 条件定理、M12-A12/A10/A11。
- Method: 定理回代与类型/定义域核对；不重建 GNS，不重做 M9 Gram，不引入新的 canonical-root/逐点实例化/残余清零要求，不运行 Actions/CI/runner，不修改冻结 SCG/HCWS 文件。
- Preservation: source identity、owner genealogy、完整 history、mother kernel、original measure、denominator/RN provenance、physical/terminal/typed-residual destinations 全部保持；不删除、归零、重归一化 residual。

---

## 0. 最终裁定

本次把 M9 的最新独立反向审计更正作为权威输入：该报告开头明确撤销其文末保留的旧历史审计结论，并确认 **M9 原始 R/G/P 在原始 admitted preparation class 上为 GLOBAL_PASS/CLOSED**。本报告不再把旧审计段落中的 M9 PARTIAL/OPEN 当作当前状态。

但 M9 的原始 R/G/P 全域闭合，不等于原始 Lorentzian trace 已经在包含 M11 全部谱投影的完整物理 Hilbert 上获得 faithful normal semifinite von Neumann 实现。M9 自身的 R/G/P 量词和 M12 的 LQ-5 trace/spectral 量词不同。M10 的独立乘积定理也不把有限闭合振幅乘法扩张成单分量任意谱投影的 trace-class 性质。M11 的群律/酉性及条件 Stone 定理则不自动给出 LQ-4 的全原始域连续性、谱下界或热迹。

**M12 原始 LQ-5 仍为 PARTIAL / OPEN，但其待证内容已经精确收缩。** 本次可无条件消去的是重复的上游证明任务和若干抽象算子论步骤；不能消去的只剩同一原始 carrier 上的实际迹实现、全空间谱支撑和 Euclidean 有限热迹 receipt。

## 1. 采用的权威输入与定义域

### 1.1 M9：原始 R/G/P 全域闭合

权威文件：
- `GBC-U2-M9-ORIGINAL-GLOBAL-CLOSURE-01_INDEPENDENT-REVERSE-AUDIT_2026-12-05.md`
- `GBC-U2-M9-ORIGINAL-GLOBAL-CLOSURE-01_SourceNative_CutGenerator_M8LineSection_and_OriginalTauL_Theorem_2026-12-05.md`

独立审计报告 §A–E 的后续更正优先于同一文件后面保留的历史审计正文。其原始定义验收边界只有：
- M9-R：reality/dagger；
- M9-G：reflection gluing；
- M9-P：任意有限 admitted family 的 Gram positive-semidefiniteness。

该报告明确判定三项在原始 admitted class 上 GLOBAL_PASS/CLOSED；不要求另行把 E0 probability-expectation 公式、operator-field/trace-density、某条 M8 标量化路线的内部接口升格为 M9 公理。UGS 信息—历史路径与 receipt-certified 几何—关联路径仍是不同读出；仅在真实共同 cut 上比较，不要求二者全域相等，也不几何化 information-only residual。

**本报告据此完整继承 M9 原始 R/G/P，不再要求任何 M9 Gram/GNS 重建或原始 R/G/P 补证。**

同时严格保留边界：M9-R/G/P 的全域闭合不单独推出 M12 所需的 full-carrier normal semifinite trace、谱投影可测性、trace-core exhaustion 或有限热迹。那些是 M12 对原始 LQ-5 的额外结论，不是重新打开 M9。

### 1.2 M10：原始乘积分解闭合

权威文件：
- `GBC-U2-M10-ORIGINAL-DOMAIN-BACKSUBSTITUTION-02_UGS_Product_Law_M9_Trace_Readout_2026-12-05.md`

M10 在原始 admitted independent literal-disjoint cobordisms、disjoint source systems、无 cross-interaction、finite closed-pairing domain 上已经 CLOSED：
\[
\zeta_L(\mathcal M\sqcup\mathcal N)
=\zeta_L(\mathcal M)\zeta_L(\mathcal N),
\qquad \zeta_L(\varnothing)=1.
\]
其 UGS product law、Hilbert/Fock tensor、operator tensor 与有限闭合振幅 trace multiplicativity 全部直接继承。

M10 的原始定义不包含任意单分量谱投影、任意时间 smearings、faithful normal semifinite extension 或 heat trace。因此这些不得由乘法公式越域推出，也不得反过来作为 M10 的缺陷。

### 1.3 M11 与 M12-A12：群结构和 core restriction

权威文件：
- `GBC-U2-M11-LQ4-UGS-TIME-CONTINUITY-01_Measurable-Representation-Bridge_and_Exact_Closure_Ruling_2026-12-05.md`
- `GBC-U2-M11-INDEPENDENT-ORIGINAL-DEFINITION-REVERSE-AUDIT_2026-12-05.md`
- `GBC-U2-M12-A12_Unconditional_Global_Admitted_Cylinder_Core_Restriction_Theorem_2026-12-05.md`

已经证明：
\[
T_\Sigma(t+s)=T_\Sigma(t)T_\Sigma(s),\quad
T_\Sigma(0)=I,\quad
T_\Sigma(t)^*=T_\Sigma(-t),
\]
以及声明域上的 pairing preservation/unitarity。M12-A12 又无条件把实际 M11 cylinder restriction 到 M9 common admitted cut core，得到
\[
\Psi_\cap(C_\Sigma(t)\cup_\Sigma b)
=T_\Sigma(t)\Psi_\cap(b),
\qquad b\in\mathfrak n_\cap,
\]
并得到共同 cut closure \(\mathcal K_\cap\) 上的 unitary extension。

M11 原始 LQ-4 的全原始 admitted-pair matrix-coefficient continuity/Borel receipt 仍未证明。因此 Stone generator 在 M11 原始完整目标空间上的结论仍须保留 LQ-4 的条件；A12 不得被误读为已经解决全域时间连续性。A12 也没有证明 \(\mathcal K_\cap=\mathcal H_\Sigma^{phys}\)。

## 2. 逐项交叉消减 M12 原始 LQ-5

M12 原始目标保持不变：
\[
\zeta_L\!\left(
\operatorname{cl}_\Sigma(F_{\Sigma,g}^{\dagger}F_{\Sigma,h})
\right)
=\int_{\mathbb R}\overline{g(E)}h(E)\,d\nu_\Sigma(E),
\]
并要求正谱测度、全物理 Hilbert 下界、bounded spectral windows 有限原始迹、全部原始 admitted compatible contractions 有限，以及同源 Euclidean cylinder 的有限 trace 与原始 Lorentzian trace 一致。

### 2.1 Smearing：拆成“算子积分”与“原始迹有限性”

**可消去的重复项（算子层）：** 一旦 M11 的 LQ-4 在目标 Hilbert 上成立，\(T_\Sigma(t)\) 强连续，且对 \(g\in C_c^\infty(\mathbb R)\)，其 Fourier kernel \(\check g\in L^1(\mathbb R)\)。于是对每个 Hilbert 向量，向量值 Bochner 积分
\[
F_{\Sigma,g}\xi
=\int_{\mathbb R}\check g(t)T_\Sigma(t)\xi\,dt
\]
存在，并满足
\[
\|F_{\Sigma,g}\|\leq\|\check g\|_{L^1}.
\]
由 Stone 谱演算与 Fourier inversion，该有界算子就是 \(g(\widehat H_\Sigma)\)。因此不需要再单独构造一个新的 operator-valued smearing，也不需要把 Bochner 算子存在性列为独立 OPEN 项。

**仍不能消去的迹层：** 上述 Hilbert-space Bochner 积分不推出
\[
F_{\Sigma,g}\in L^2(\tau_L),\qquad
\tau_L(F_{\Sigma,g}^*F_{\Sigma,h})<\infty,
\]
也不推出该算子积分在原始 Lorentzian trace/pairing completion 中收敛、原始闭合泛函连续，或同一 source map 在该 trace norm 下 closable。单位算子范数估计不是 trace-norm 或 Hilbert–Schmidt 估计。

**消减结果：** S1 中“构造 \(g(H)\) 的算子积分”被 M11+Stone+Fourier inversion 消去；S1 真正剩下的是同一原始 \(\tau_L\) 上的 L²/有限性/连续性/closability receipt。

### 2.2 Trace/spectral identification：M9、M10 不能替代 normal semifinite trace receipt

M9 原始 R/G/P 现在全域闭合；M10 的有限 closed-pairing product law 也全域闭合于 M10 自己的 admitted domain。二者已经完全继承，不得重复证明。

但是从 R/G/P 或有限乘积公式，不能推出：
1. 一个包含完整 M11 Stone 谱投影 \(P_{\widehat H_\Sigma}(B)\) 的 von Neumann algebra \(\mathcal M_\Sigma\)；
2. 原始未归一化 \(\tau_L\) 在该代数上的 faithful normal semifinite trace 性质；
3. \(\widehat H_\Sigma\) 对该代数的 affiliation；
4. \(\nu_\Sigma(B)=\tau_L(P_{\widehat H_\Sigma}(B))\) 的同一载体识别；
5. M9 cut core 对该同一 \(\tau_L\) 的 trace-core exhaustion。

这不是否定 M9 全域闭合，而是两层原始量词不同：M9 证明原始反射配对的 reality/gluing/Gram positivity；M12 还要求该配对成为包含 Stone 谱投影的同源 normal semifinite operator trace。正性本身并不自动给出 normality、semifiniteness、faithfulness 或谱投影的 trace 值。

**消减结果：** M9-R/G/P、M9 原始 pairing/gluing 的证明任务全部删除；M10 独立乘积 trace law 全部删除。M12 仅保留“原始 \(\tau_L\) 的 full-carrier operator-algebra 实现及 trace-core”这一项。

### 2.3 全空间谱下界：没有从 M9 positivity 或 M11 unitarity 自动推出

Stone 定理给出自伴 \(\widehat H_\Sigma\)，但任意自伴生成元都可能无下界。M9 Gram positivity 保证的是原始反射配对的正性，不是 \(\operatorname{supp}\nu_\Sigma\) 位于某个半轴。M10 tensor/product law 也不提供单分量谱下界。

因此仍需在**完整原始物理 Hilbert**上取得某个有限 \(E_{0,\Sigma}\)，使
\[
P_{\widehat H_\Sigma}(( -\infty,E_{0,\Sigma}))=0,
\qquad
\widehat H_\Sigma\ge E_{0,\Sigma}I.
\]
若先在 \(\mathcal K_\cap\) 上得到下界，必须另有同载体/全空间识别才能提升到 \(\mathcal H_\Sigma^{phys}\)。

**消减结果：** M11 generator 的存在性与群律不再重做；S3 的全空间 lower-support receipt 仍 OPEN。

### 2.4 Trace-core 与 compatible contractions：只保留原始 trace ideal 部分

M9 全域 R/G/P 及其 admitted pairing 已闭合，M10 原始独立乘积域的有限振幅与乘法已闭合，M12-A12 又给出共同 cut core 的 cylinder invariance。由此不再要求：
- 重新证明 M9 cut-core 的 dagger/乘法/Gram positivity；
- 重新证明 M10 literal-disjoint product factorization；
- 重新证明 M11 cylinder 在 M9 common core 上的 restriction/invariance。

但 A12 的 \(\mathcal K_\cap\)-core invariance 不等于该 core 是 full physical-space \(\tau_L\)-trace core。M12 仍需证明同一原始 trace 下的 trace-density/exhaustion，以及所有原始 admitted compact-energy smearings、有限乘积、adjoints、bounded insertions 的 finite trace-ideal membership。不能只凭 M9 finite pairing 就把所有 operator products 判为 trace-class。

**消减结果：** S4 的代数闭合和 cylinder-core invariance 部分删除；仅保留 full-carrier trace-core 与全部原始 compatible contractions 的 trace-ideal 控制。

### 2.5 Euclidean/Lorentzian：抽象半群代数可消去，实际有限热迹不可消去

在同一自伴生成元已有下界 \(\widehat H_\Sigma\ge E_0I\) 的条件下，函数演算直接给出
\[
C_\Sigma^E(\beta)=e^{-\beta\widehat H_\Sigma/\hbar}\ge0,
\]
\[
C_\Sigma^E(\beta_1+\beta_2)
=C_\Sigma^E(\beta_1)C_\Sigma^E(\beta_2),
\qquad
C_\Sigma^E(\beta)
=C_\Sigma^E(\beta/2)^*C_\Sigma^E(\beta/2).
\]
所以 Euclidean 半群的正性、乘法律、reflection factorization 不需再独立构造；它们是同一 lower-bounded Stone generator 的函数演算结果。

但下界与局部有限谱窗并不推出
\[
\tau_L(e^{-\beta\widehat H_\Sigma/\hbar})<\infty.
\]
高能谱测度可能增长得足够快，使 Laplace 积分发散。此外，UGS/source-native Euclidean cylinder 必须被证明就是这个同一函数演算算子，而不是另一个 Hilbert/carrier 上的正半群。

因此仍需同源识别与某个 \(\beta>0\) 的有限热迹估计：
\[
C_{\Sigma,UGS}^E(\beta)
=e^{-\beta\widehat H_\Sigma/\hbar}
\quad\text{on }\mathcal H_\Sigma^{phys},
\]
\[
\tau_L(C_{\Sigma,UGS}^E(\beta))
=\int e^{-\beta E/\hbar}\,d\nu_\Sigma(E)<\infty.
\]

**消减结果：** S5 中 Euclidean positivity/semigroup/reflection algebra 全部作为条件性函数演算结论消去；保留 actual UGS cylinder same-carrier identification 与 finite heat-trace/Lorentzian equality。

## 3. 消减后的精确矩阵

| M12 原始义务 | M9/M10/M11 可继承并消去的部分 | 当前真正剩余 |
|---|---|---|
| S1 smearing | M11 强连续成立时，Fourier-Bochner 算子积分存在且等于 \(g(H)\) | 原始 \(\tau_L\)-L² 有限性、pairing 连续性、trace-completion closability |
| S2 trace/spectral | M9 原始 R/G/P + M10 原始有限乘积律 | full-carrier faithful normal semifinite \(\tau_L\)、谱投影 affiliation、\(\nu=\tau_L(P_H)\)、同一 trace-core |
| S3 lower support | M11 自伴生成元及谱定理 | 完整原始物理 Hilbert 上 \(H\ge E_0I\) |
| S4 trace core/contractions | M9 cut algebra dagger/product/positivity；M10 disjoint product；A12 common-core cylinder invariance | full-carrier trace-core exhaustion；所有原始 admitted compatible contractions 的 finite trace-ideal bound |
| S5 Euclidean | lower bound 给出正 Euclidean 函数演算半群及反射因子分解 | UGS Euclidean cylinder 与同一 \(e^{-\beta H/\hbar}\) 的实际识别；有限原始 heat trace 及 Lorentzian equality |
| M11 prerequisite | 群律、逆元、unitarity、A12 common-core restriction | 原始 LQ-4 的全原始 admitted-pair Borel/continuity receipt，方可无条件调用 Stone |

**计数解释：** 原 A10 的 S1–S5 不应继续按五个互不相关的“重建任务”处理。代数层已经被上游闭合消去；真正剩余的是三组同载体 receipt：
- **R1 — Stone/trace carrier bridge：** 原始 LQ-4 在目标 Hilbert 的实际实例化，并将同一 M11 generator、M9 原始 \(\tau_L\) 与 full physical Hilbert/von Neumann algebra 统一；
- **R2 — spectral trace and lower-support receipt：** R1 的同一 carrier 上证明 \(\tau_L(P_H(B))\) 的局部有限性、faithful detection、全空间下界及 trace-core/compatible contraction 域；
- **R3 — Euclidean finite-trace receipt：** 同源 UGS Euclidean cylinder 等于 \(e^{-\beta H/\hbar}\)，并有有限 Laplace/heat-trace 估计。

R1–R3 是对原始 LQ-5 的实际化，不是新加的原始定义条件。

## 4. 不得再次列为 OPEN 的重复任务

以下项目已经证明，后续 M12 证明不得重新要求：
1. M9 原始 R/G/P 全域闭合及有限 admitted family Gram positivity；
2. M9 reflection-gluing/dagger/reality 的重新证明；
3. M9 Gram 或 cut-GNS 的重建；
4. M10 原始 independent literal-disjoint product law 与 empty unit；
5. M10 finite closed-pairing trace multiplicativity（限原始 M10 域）；
6. M11 fixed-cut cylinder 的群律、逆元、adjoint/unitarity（限其已声明域）；
7. M12-A12 的 cylinder 对 M9 common admitted cut core 的自然限制与双向 invariance；
8. Stone 谱定理、Hilbert-space Fourier-Bochner smearing 存在性（在 M11 LQ-4/Stone 前提成立后）；
9. lower-bounded self-adjoint operator 的 Euclidean positivity、semigroup law 与 reflection factorization（在 lower bound 前提成立后）。

## 5. 最终定理（当前可严格宣告的最大结论）

**定理（M12 上游闭合回代与 LQ-5 剩余义务约化）。** 假设 M9 原始 R/G/P 全域闭合、M10 原始独立有限闭合振幅乘积分解、M11 固定 cut cylinder 群/逆元/酉性，以及 M12-A12 的共同 cut-core restriction。则：
1. M9 原始 reflection pairing 的 reality、gluing、finite Gram positivity 不再是 M12 的待证义务；
2. M10 原始 independent literal-disjoint product amplitude law 不再是 M12 的待证义务；
3. M11 cylinder group/inverse/unitarity 与其在 M9 common cut core 上的 restriction/invariance 不再是 M12 的待证义务；
4. 在 M11 LQ-4 已实例化并得到 Stone generator 后，所有 \(g\in C_c^\infty\) 的 Hilbert-space Fourier-Bochner smearing 存在且等于 \(g(\widehat H)\)；
5. 在同一 generator 已有全空间下界后，Euclidean 正半群及其代数/反射恒等式由函数演算自动成立。

这些结论**不**推出原始 \(\tau_L\) 的 full-carrier faithful normal semifinite trace、有限谱窗迹、全空间下界、全部 compatible contraction 的有限性或有限 Euclidean heat trace。因此原始 M12/LQ-5 aggregate 目前仍为 **PARTIAL / OPEN**，但待证工作已经收缩为 §3 的 R1–R3 三组同载体 receipt。

\(\square\)

## 6. 控制来源

- M9 独立反向审计（开头当前更正优先）：`GBC-U2-M9-ORIGINAL-GLOBAL-CLOSURE-01_INDEPENDENT-REVERSE-AUDIT_2026-12-05.md`
- M9 原始全域定理：`GBC-U2-M9-ORIGINAL-GLOBAL-CLOSURE-01_SourceNative_CutGenerator_M8LineSection_and_OriginalTauL_Theorem_2026-12-05.md`
- M10 原始域闭合：`GBC-U2-M10-ORIGINAL-DOMAIN-BACKSUBSTITUTION-02_UGS_Product_Law_M9_Trace_Readout_2026-12-05.md`
- M11 LQ-4 可测酉群审计：`GBC-U2-M11-LQ4-UGS-TIME-CONTINUITY-01_Measurable-Representation-Bridge_and_Exact_Closure_Ruling_2026-12-05.md`
- M12-A10：`GBC-U2-M12-A10_Final_Original_LQ5_Synthesis_Theorem_and_Exact_Closure_Verdict_2026-12-05.md`
- M12-A11：`GBC-U2-M12-A11_SameCarrier_Lorentzian_Trace_Spectral_Projection_and_Euclidean_Identity_2026-12-05.md`
- M12-A12：`GBC-U2-M12-A12_Unconditional_Global_Admitted_Cylinder_Core_Restriction_Theorem_2026-12-05.md`

**Final status:** M9 = GLOBAL_PASS/CLOSED（原始 R/G/P）；M10 = CLOSED（原始 admitted independent finite closed-pairing 域）；M11 = PARTIAL/OPEN（LQ-4 原始全域连续性/Borel receipt）；M12 = PARTIAL/OPEN（R1–R3 同载体实际化仍待完成）。所有状态均按各自原始量词，不互相越域。
