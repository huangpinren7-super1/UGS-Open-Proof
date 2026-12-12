# UGS-001D12 — PG-3 源商因子化判据与分支不变性

**日期：** 2026-11-27  
**分支：** research/cce-088-first-connector-bridge  
**归档：** CCE test/UGS-001D12_PG3_Source_Quotient_Factorization_Criterion_and_Branch_Invariance_2026-11-27.md  
**目标：** 将 PG-3 从一个待证等式改写为可检验的精确因子化判据，并确定现有生成理论能否推出该判据。  
**范围纪律：** 不重算 D4/D5，不补 occurrence/receipt，不调用 runner/Actions，不修改 HCWS 理论文件。

---

## 0. 本轮结论

本轮直接攻 PG-3，得到一个严格的数学推进：

\[
\boxed{
\text{PG-3 holds}
\iff
\text{the patch assignment is measurable with respect to the common-source quotient}
}
\]

更具体地，令 branch-local parent states 的不交并为
\[
\mathsf X^\sqcup=\mathsf X^T\sqcup\mathsf X^P,
\]
令共同 source projection（连同事件类型与生成规则）为
\[
q(x_\sigma,\tau,\Gamma)
=
(\alpha_{\rm source}(x_\sigma),\tau,\Gamma),
\]
令 branch patch assignment 为 \(g(x_\sigma,\tau,\Gamma)\in\mathsf P\)。则存在同一个 Borel constructor
\[
\Gamma_{\rm patch}:\mathsf S_{\rm src}\times\mathsf T\times\mathsf R\to\mathsf P
\]
使
\[
g=\Gamma_{\rm patch}\circ q
\]
的充要条件，是 \(g\) 对共同-source quotient 的纤维不变，并满足相应的可测商条件。对标准 Borel 值域，这可表述为 \(g\) 对 \(\sigma(q)\) 可测。

因此，PG-3 的真正内容不是“两个 branch 的参数相等”，而是：

> **patch assignment 不读取 source quotient 之外的 branch information。**

这给出了可证明、可反驳、可递归使用的精确判据。

但现有 CCE-255、CCE-271、CCE-280 尚不能无条件推出这个纤维不变性：CCE-255 的 decorated occurrence grammar 明确保留 incoming-root branch、sheet、segment lineage、branch action 等数据；CCE-271/280 则把 \(A_i(s)\) 作为 Borel candidate patch 输入，而非由 source quotient 构造。因此本轮不能诚实地宣告 PG-3 general PASS。

**新进展：** PG-3 已从模糊的自然性目标变成一个精确的 source-quotient factorization theorem；现有理论证明了 source/history/transducer 的 Borel 结构，但还没有证明 patch map 对 branch quotient 的不变性。报告末尾给出最小的结构性补充条件及其递归推论。

---

## 1. 共同 source quotient：先把“共同父源”定义正确

不能把 \(\alpha_{\rm source}\) 仅理解成一个空间坐标 \(x_{d_2}^0\)。若 patch 的几何生成依赖 parent genealogy、ordered owner、primitive mark、source context 或 generation depth，这些信息必须全部进入 source quotient。

定义完整共同源不变量：
\[
\alpha_{\rm src}(x_\sigma)
=
\bigl(
\mathfrak c,\,
o_{\rm parent},\,
\zeta_{\rm parent},\,
\mathfrak g_{\rm owner},\,
\mathfrak p_{\rm source},\,
n
\bigr),
\]
其中：
- \(\mathfrak c\)：固定 source context / common carrier；
- \(o_{\rm parent}\)：规范 parent owner；
- \(\zeta_{\rm parent}\)：该 owner 的 primitive source mark；
- \(\mathfrak g_{\rm owner}\)：有序 owner genealogy / birth prefix；
- \(\mathfrak p_{\rm source}\)：source-native parent pointer/segment lineage 中 branch-invariant 的部分；
- \(n\)：generation depth。

事件类型 \(\tau\) 与 generation rule \(\Gamma\) 作为独立参数保留。定义
\[
q_\sigma(x_\sigma,\tau,\Gamma)
=
(\alpha_{\rm src}(x_\sigma),\tau,\Gamma).
\]

注意：\(\alpha_{\rm src}\) 不能纳入 T/P 的 branch-local post-collision position、branch-specific event time 或 branch-specific action slot；这些是待检验是否会影响 patch 的非共同数据。若未来证明其中某个 branch field 对 patch 确实不可约，则它不能被伪装成共同源不变量，必须将理论目标改为 branch-indexed generation law，而不是 paired common-patch law。

D9 的 \(x_{d_2}^0\) 是 \(\alpha_{\rm src}\) 的一个已验证坐标分量，不应把整个共同 source state 缩减为这个三维向量。

---

## 2. PG-3 的精确可测因子化判据

令
\[
\mathsf X^\sqcup
=
(\mathsf X^T\times\mathsf T\times\mathsf R)
\sqcup
(\mathsf X^P\times\mathsf T\times\mathsf R)
\]
为带 branch tag 的不交并，令
\[
q:\mathsf X^\sqcup\to\mathsf S_{\rm src}
\]
为共同-source quotient map。令
\[
g:\mathsf X^\sqcup\to\mathsf P
\]
是 branch-local patch parameter assignment，\(\mathsf P\) 是标准 Borel patch-parameter space。

### 定理 2.1（PG-3 measurable factorization criterion）

以下两项等价：

**(F1) 共同源因子化。** 存在 Borel map
\[
\Gamma_{\rm patch}:\mathsf S_{\rm src}\to\mathsf P
\]
使
\[
\boxed{g=\Gamma_{\rm patch}\circ q.}
\]

**(F2) 共同源可测性。** \(g\) 对由 \(q\) 生成的 sigma-field 可测：
\[
\boxed{g^{-1}(B)\in\sigma(q)
\quad\text{for every Borel }B\subseteq\mathsf P.}
\]

因此 PG-3 不是额外的“参数碰巧相等”条件，而是 patch map 是否只读取共同 source quotient 的可测性问题。

**证明。** 若 (F1) 成立，则对任意 Borel \(B\subseteq\mathsf P\)，
\[
g^{-1}(B)=q^{-1}(\Gamma_{\rm patch}^{-1}(B))\in\sigma(q),
\]
故 (F2) 成立。反之，\(\mathsf P\) 标准 Borel，取其可数生成的 Borel separating family；\(g\) 对 \(\sigma(q)\) 可测，故由标准 Borel 空间上的 Doob–Dynkin measurable factorization theorem，存在 Borel \(\Gamma_{\rm patch}\) 使 \(g=\Gamma_{\rm patch}\circ q\)。证毕。

### 推论 2.2（纤维不变性是必要条件）

若 PG-3 成立，则对任意 \(u,v\in\mathsf X^\sqcup\)，
\[
q(u)=q(v)\Longrightarrow g(u)=g(v).
\]
也就是说：
\[
\boxed{
\text{same primitive source + same }\tau,\Gamma
\Longrightarrow
\text{same patch parameters}.
}
\]

在把共同 source quotient 视为标准 Borel quotient、且其 Borel 结构正是 \(\sigma(q)\) 所诱导的情形，纤维不变性连同商可测性也足以推出 PG-3。

**重要：** 仅证明 anchor 相同只验证 \(g\) 的一个坐标分量；仅证明 D10 的 \(c,h\) 在一个 semantic cell 上相同，只验证该 cell 上的有限纤维。二者均不能替代整个 source quotient 上的 F2。

---

## 3. 分支自然性从因子化自动推出

设 \(x_T,x_P\) 是任意 admissible paired parent states，满足
\[
q_T(x_T,\tau,\Gamma)
=
q_P(x_P,\tau,\Gamma)
=s.
\]
若定理 2.1 的共同因子化成立，则
\[
g_T(x_T,\tau,\Gamma)
=
\Gamma_{\rm patch}(s)
=
g_P(x_P,\tau,\Gamma).
\]
故
\[
\boxed{
\mathfrak G_T=\mathfrak G_P=\Gamma_{\rm patch}\circ q.
}
\]

若 patch decoder
\[
\operatorname{Dec}:\mathsf P\to\mathsf{Patch}
\]
是规范且单射，则进一步有
\[
A_T=A_P.
\]
对于非退化轴平行盒，固定 anchor 后由闭包各坐标的 infimum/supremum 唯一恢复中心与半宽，故 canonical \((a,c,h)\) 参数也唯一。

这证明了用户提出的交换图：其交换性不是再做一遍 T/P 几何计算，而是 source quotient factorization 的直接推论。

---

## 4. 对已有生成理论的逐项裁定：它们能否推出 F2？

### 4.1 CCE-255：给出了唯一 Borel history generator，但其输出保留 branch data

CCE-255 定义的固定 source context 包含 M-skeleton、ordered births、parent genealogy、cutoff graph、owner registry 与当前 slab。其 first-root transducer 对 regular source point 唯一生成 decorated history。

然而其 occurrence 结构明确包含：
- geometry key 中的 incoming-root branch；
- T/P action slots；
- segment IDs 与 canonical physical-line pointers；
- branch-specific C/O updates；
- 不同 segment lineage 可对应不同 occurrences。

其 T/P geometry quotient 只有在 geometry key、time/normal 与 affine-line pointer consistency 全部匹配时才执行。故 CCE-255 证明的是完整 source context 上的确定性/Borel 生成，而不是“所有 patch outputs 仅依赖 \(\alpha_{\rm src},\tau,\Gamma\)”这一更强的纤维不变性。

这里必须避免一个逻辑错误：**完整状态上的确定性不等于对较粗共同 source quotient 的因子化。** 一个函数可以在完整状态上完全确定，却仍依赖 branch-local coordinates。

### 4.2 CCE-271：证明给定 patch family 的联合源分解

CCE-271 的 frontier state 明确包含每个 channel 的 Borel candidate patch \(A_i(s)\)。它证明：
- finite frontier 的 exact partial-set-partition source decomposition；
- shared owner 的多个 channel incidence 由同一 primitive owner 表示；
- 所有 atom 使用共同 residual source denominator；
- unresolved alias 与 incomplete history 保留为 residual。

它没有给出 \(A_i(s)\) 的 parent-state constructor，也没有证明 \(A_i\) 对 T/P quotient 纤维不变。因此 CCE-271 可以接收 PG-3 的结论，却不能单独证明 PG-3。

### 4.3 CCE-280：证明 joint kernel + Borel transducer 的组合定理

CCE-280 的 A1–A7 假设 parent-state、frontier、patch maps 与 successor-state maps 的标准 Borel 性，并在共同 source law/denominator 下构造行随机 kernel及条件路径律。

但它同样将 patch map 的 Borel 性作为输入假设。Borel 并不蕴含对较粗 source quotient 可测：
\[
\text{Borel}(g)\not\Rightarrow g\in\sigma(q).
\]
因此 A1–A7 不能在没有额外不变性假设时推出 PG-3。

### 4.4 A7-ATLAS-2D/2E：source-coordinate naturality 不等于 patch-parameter naturality

2D/2E 的交换关系控制共同 primitive birth marks、parent-relative coordinates、有限代条件核及其推前。它们能保证同一 primitive source mark 在 T/P branches 中不被重复积分，也能保证 ordered-birth prefix 的测度相容。

但若空间 patch 的 \(c,h\) 还依赖一个尚未证明 branch-invariant 的 geometry selector，则 source-coordinate naturality 不自动传递为 patch-parameter naturality。

**总裁定：** 现有定理证明了 source/history/kernel 层的 Borel 生成与 owner-once 自然性；PG-3 需要额外证明 patch map 对共同 source quotient 的可测因子化。

---

## 5. 一个必要的反例检验：为什么不能从“确定性生成”直接跳到 PG-3

取共同 source \(s\in[0,1]\)，同一 \(\tau,\Gamma\)，并令 branch-local event marker \(r_\sigma\in\{0,1\}\)。定义
\[
g_\sigma(s,r_\sigma)
=
(a(s),c_0+r_\sigma e_1,h_0).
\]
这个 patch map 在完整 branch state \((s,r_\sigma)\) 上是 Borel 且完全确定的；两支也有相同 source anchor \(a(s)\)。但当 \(r_T\ne r_P\) 时，
\[
g_T(s,r_T)\ne g_P(s,r_P).
\]
因此“完整状态上的确定性 + 共同 anchor + Borel 性”不足以推出 PG-3。

该反例不是对 CCE 实际生成规则的反证；它证明现有抽象假设在逻辑上不够。要排除这种 branch dependence，必须证明 patch constructor 对 \(r_\sigma\) 等 branch-local coordinates 不变，或证明这些坐标根本不进入 constructor。

---

## 6. 最小补充：Source-Quotient Sufficiency Axiom (SQSA)

为避免把 PG-3 本身循环写进定义，建议将其拆成一个可由统一生成规则证明的结构条件：

**SQSA — source-quotient sufficiency。** 存在单一 patch constructor \(\Gamma_{\rm patch}\)，其输入仅为
\[
(\alpha_{\rm src},\tau,\Gamma),
\]
并且 patch-generation stage 不读取 branch-local event time、post-collision dynamic position、branch action slot 或 occurrence ordinal。即
\[
g_\sigma(x_\sigma,\tau,\Gamma)
=
\Gamma_{\rm patch}
(\alpha_{\rm src}(x_\sigma),\tau,\Gamma).
\]

SQSA 不是“另行假设 T/P 参数相等”；它是一个关于生成器输入依赖集的结构公理。要把它变成定理，必须从统一 generation rule \(\Gamma\) 的定义证明：
1. patch constructor 的所有输入字段都属于 \(\alpha_{\rm src}\)；
2. source-preserving branch projection 保持这些字段；
3. 同一 \((\alpha_{\rm src},\tau,\Gamma)\) 只对应一个 canonical patch output；
4. constructor 为 Borel；
5. 新一代的 \(\alpha_{\rm src}\) 由前代 source state 与 fresh ordered owner slot 按同一递归规则更新。

若这五项由 A0–A8 的统一生成规则推出，SQSA 就是一个已证引理，而非新公理。若第 1 项失败，则应准确识别不可约 branch variable，不能宣称 common paired patch law。

---

## 7. 递归稳定性：PG-3 一旦成立，如何传到下一代

设 source-state update 为标准 Borel map/kernel
\[
U_n:(s,z)\mapsto s',
\]
其中 \(z\) 是由共同实际条件核揭示的 fresh ordered-birth mark。假设：
\[
\alpha_{{\rm src},n+1}(s')
=
\mathsf A_n(\alpha_{{\rm src},n}(s),z)
\]
且 \(\mathsf A_n\) 不依赖 branch tag；同时同一生成规则满足
\[
\Gamma_{{\rm patch},n+1}
\bigl(\mathsf A_n(\alpha,z),\tau',\Gamma\bigr)
=
\mathsf R_{\rm patch}
\bigl(\Gamma_{{\rm patch},n}(\alpha,\tau,\Gamma),z,\tau'\bigr)
\]
并且右侧只通过共同 source update 读取 \(z\)。

则若第 \(n\) 代 PG-3 成立，第 \(n+1\) 代仍成立。证明：两支共享同一个 \(\alpha\) 与同一个 primitive fresh mark \(z\)，故由 branch-blind 的 \(\mathsf A_n\) 得到相同 \(\alpha'\)；再由同一个 \(\Gamma_{{\rm patch},n+1}\) 得到相同下一代 patch。对 \(n\) 归纳，有限深度 PG-3 递归稳定。

这里的关键仍不是概率核的 Ionescu–Tulcea 组合本身，而是 source-state update \(\mathsf A_n\) 与 patch constructor 的 branch-blindness。CCE-244/ A7-2E 可提供 ordered-birth mark 与 prefix kernel 的递归承载，但不能替代这一几何生成条件。

---

## 8. 当前证明状态与下一步唯一目标

| 命题 | 状态 | 依据 |
|---|---|---|
| PG-3 的精确可测因子化 iff 判据 | **PROVED** | 标准 Borel measurable factorization / Doob–Dynkin |
| PG-3 推出 T/P 分支自然性 | **PROVED** | 共同 quotient factorization |
| canonical patch 参数唯一性 | **PROVED_CONDITIONAL** | patch decoder canonical/injective |
| CCE-255 完整 source context 上的 Borel first-root generator | **PASS_SCOPED** | CCE-255 定理 3.1–3.2 |
| CCE-271 joint owner-incidence source kernel | **PASS_SCOPED** | CCE-271 定理 3.1–4.1 |
| CCE-280 finite-frontier Borel stochastic transducer | **THEOREM_UNDER_A1_A7** | CCE-280 定理 4.1 |
| patch map 对共同 source quotient 的纤维不变性 | **OPEN** | 现有理论未给出 patch constructor 输入依赖证明 |
| W2 registered semantic pair 的共同 anchor/patch | **PASS / PASS_LOCAL** | D9/D10 |
| 一般 source-state PG-3 | **OPEN** | 需证明 SQSA，而非再核对 D4 点 |
| PG-3 的任意有限代递归稳定 | **CONDITIONAL THEOREM** | 需 branch-blind source update + branch-blind patch recursion |
| all-frontier / whole-B / UCL | **OPEN** | 本命题不升级这些范围 |

### 下一项数学工作（不扩散）

只做：

**PG-3A — Derive SQSA from the endogenous generation rule.**

从 A0–A8 的共同 source-state 更新与 CCE-255/294 的 occurrence grammar 中，抽取 patch-generation stage 的实际依赖字段，证明它只读取 \(\alpha_{\rm src}\)、\(\tau\)、\(\Gamma\)，不读取 branch-local coordinates。若抽取不到这样的 patch-generation stage，则应判定现有 theory 尚未定义足够的几何生成规则，并提出最小的 parent-source geometric constructor；不得用 D10 常数回填整个函数。

所有 measure 继续固定为
\[
\nu_3^Y=\nu_2^YQ^Y_{3|1,2},
\qquad D_3(Y)=D_{W2}^{(3)}(Y).
\]
所有 residual 保留在同一共同源空间，不做 branch-wise renormalization。

\[
\boxed{
\texttt{PG3\_FACTORISATION\_CRITERION: PROVED;}
\quad
\texttt{BRANCH\_NATURALITY\_FROM\_PG3: PROVED;}
\quad
\texttt{SQSA\_FROM\_CCE\_GENERATOR: OPEN.}
}
\]
