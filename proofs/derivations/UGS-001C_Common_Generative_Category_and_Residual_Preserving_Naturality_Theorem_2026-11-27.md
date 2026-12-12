# UGS-001C — 统一生成范畴与残差保持自然性定理

日期：2026-11-27  
分支：research/cce-088-first-connector-bridge  
写入范围：仅 CCE test/  
前置文件：UGS-001、UGS-001A、UGS-001B；A7-ATLAS-2E/2F/2G  
理论对齐：main/test 中 HCWS 1.0、HCWS 1.6、SCG–HCWS Unified Interface 1.0、SCG–HCWS–Q3 2.0  
性质：统一有限深度生成机制的类型化定理；不宣称全源 UCL、无限深度极限或全局 CCE 闭合  
执行纪律：未运行 Actions、runner 或 interval engine；未修改 main/test 与冻结 HCWS/SCG 文件。

---

## 0. 本轮结论

UGS-001C 将 UGS-P1 至 UGS-P7 合并为一个共同的递归机制。其关键不是把七项结论放进同一个公式，而是确定它们在一个完整状态转移中的位置：

\[
\boxed{
\text{完整历史状态}
\to
\text{内部观察}
\to
\text{共同源候选前沿}
\to
\text{约束选择}
\to
\text{active/residual 联合更新}
\to
\text{下一代完整历史状态}.
}
\]

本轮形成的核心判断：

1. **唯一递归原子不是事件词，而是完整 typed history state。** active history、residual spine、source ID、owner genealogy、C/O state、pointer/segment、chronology、continuation kernel 和 typed terminal/defect tags 必须属于同一个状态。
2. **随机性只在共同源候选核中进入一次。** selector、ordered-birth extension、C/O transducer、pointer update 与 residual routing 随后作用于同一候选批次；不能为每个 branch/occurrence 单独重新抽源。
3. **残差必须参与下一轮。** 下一代 observation 与 conditional kernel 的定义域是完整状态，而不是 active word 的投影。若一个 quotient 删除了会改变未来条件律的 residual information，它就不满足生成下降条件。
4. **自然性是同一个机制跨 context、chart、depth 和 quotient 的一致性。** 它不是“不同局部结果看起来相似”，而是可测映射/Markov kernel 的交换关系。
5. **完整概率行带来有限深度 prefix consistency。** birth-only 子核则按 CCE-267 的精确 \(h_{n+1}\) 公式倾斜 parent law，不能混称为 projective path law。
6. **owner-once 是递归代价的 cocycle。** fresh primitive owner 每代计费一次；aliases、occurrences、branches 和 pointers 是同源推前，不增加 source integration。
7. **有限深度统一不自动给出无限深度。** 无限层需要 projective limit、可数延拓、统一质量/尾界与 RN/cost 可和性。

因此，本文件给出的是一个**条件性有限深度统一生成定理**。其抽象数学结构可以严格证明；将全部假设落实到真实全域 CCE source family，仍受 A0–A8/UCL 的既有 OPEN 门控约束。

---

## 1. 从 HCWS 到 UGS：理论角色与边界

### 1.1 HCWS 1.0 提供的两项硬判据

main/test 中 HCWS 1.0 的冻结原件为 HCWS_正式冻结版1.0_2026.1010.docx；本轮对其提取型正式材料作了正文读取，包括 HCWS-1.0-core-lemmas.md、HCWS-1.0-core-04-formalization.md、HCWS-1.0-claim-register.md、scope 修订与 theorem 6.2 repair 等。

HCWS 1.0 给出：

\[
h\sim_T h'
\iff F_T(h)=F_T(h'),
\qquad
I_{\min}^{T}=\mathscr H/\!\sim_T.
\]

这是任务相对的历史商。它不是对完整历史树的无条件删除许可。

其次，商动力学下降有严格充要条件。在线性情形，存在 \(\bar K\) 使

\[
\Pi_TK=\bar K\Pi_T
\]

当且仅当 \(\ker\Pi_T\) 对 \(K\) 不变。一般任务权重 \(W\) 能下降到商，当且仅当它在每个任务等价类上恒定。

由此得到 UGS 的第一条硬约束：

> **一个历史 quotient 只有在它对后继生成核满足 descent/lumpability 时，才可以替代完整历史状态。**

HCWS 1.0 的核心引理还给出 \(A\oplus D_{\min}=C_T(A)\) 的最小线性闭包恒等式；但它不自动推出乘法闭包、动力闭合或稳定。冻结稿定理 6.2 的“非零且乘法封闭即分划代数”写法有反例，修正版需要含单位假设。UGS 不能省略类似的类型和完备性条件。

### 1.2 HCWS 1.6 对 UGS 的直接贡献

main/test 的 SCG-HCWS 基于1.6冻结260929.txt 本轮通过 GitHub API 正文读取，约 1.47 MB、123,322 行。与 UGS 最相关的正式冻结部分是：

\[
\text{History}
\to
\text{Declared Target Family}
\to
\text{Task Quotient}
\to
\text{Effective Closure}.
\]

1.6 相比 1.0 的关键加强：

- quotient 前必须声明完整目标族 \(\mathfrak T=\{(Y_\alpha,F_\alpha)\}_{\alpha\in A}\)，避免 Target Blindness；
- 目标族要对指定动力 pullback 做 typed closure；
- Observable Closure / State Core / Galois bridge 只在声明的函数型/closure-poset 类别中成立；
- sequential composition 必须逐阶段检查 descent、response lift 与 compatibility；
- Effective Closure、Residual Feedback、Residual Existence 是三个不同命题；
- 有效层闭合不代表 residual 不存在，也不代表 residual 对有效层没有反馈；
- HCWS 不承诺一般无限维动力系统的全局存在性、一般有限闭合或任意 residual 的永久存续。

**UGS 的提升不是推翻 HCWS，而是把 1.6 的 residual feedback 问题放进生成递归本身：** residual spine 是完整状态的一个分量；下一代 observation/kernel 是否读取它，是可检验的生成充分性问题。

### 1.3 SCG–HCWS 与 Q3 2.0 的分工

SCG-HCWS统一接口理论1.0.txt 与 SCG-HCWS-Q3 2.0 1010总结.txt 的相关冻结语义：

- S1：高阶自生成；
- S2：生成迭代的全阶 homotopy coherence；
- H1：未来观察轨迹与生成平移相容；
- H2：未来观察诱导的高阶 quotient 完备；
- I1/I2：接口因子化与有限边界承载；
- Q1：生成动力可下降到观察商；
- Q2：稳定有效现实；
- Q3：有限观察资源下的有效生成闭包/复杂度控制。

因此 UGS 的范畴对象不是把 SCG/HCWS 所有公理重命名一次。正确分工是：

- SCG 提供自生成与跨代 coherence 的上层约束；
- HCWS 提供目标族、历史商、有效闭合和 residual separation；
- UGS 给出它们在 source-native history state 上的统一可测 Markov/Borel 生成机制；
- CCE 提供有限深度 source law、owner incidence、first-root/C-O transducer、denominator tower 与 residual records 的具体证据。

对象级 fixed point、有限层交换图或某个 source cell 的 PASS 均不自动证明 S2 的全阶 coherence、H2 的全目标族完备或 Q1 的全域生成下降。

---

## 2. 唯一正确的递归状态：active 与 residual 必须共同存在

### 定义 2.1（完整 typed history state）

对每个 source context \(c\) 和有限深度 \(n\)，令 \(\mathsf X_n^c\) 为标准 Borel 空间，其元素写为

\[
x_n=
(s,\ h_n^{\rm act},\ r_n^{\rm spine},\
o_n,\ p_n,\ c_n,\ \tau_n,\ \kappa_n).
\]

字段含义：

- \(s\)：immutable mother-source ID 与 source context；
- \(h_n^{\rm act}\)：已现实化的 active decorated histories；
- \(r_n^{\rm spine}\)：未进入当前 active history 的历史脉络，保留 source/owner/branch/pointer/chronology；
- \(o_n\)：primitive owner registry、alias genealogy 与 fresh-owner frontier；
- \(p_n\)：incoming/outgoing segment、physical-line pointer、O-consumed-root key；
- \(c_n\)：C/O 与 M/I/O 状态及其历史更新；
- \(\tau_n\)：no-birth、neutral、charged、terminal、restart、defect、unresolved 等互斥 typed tags；
- \(\kappa_n\)：当前 filtration 下的 continuation conditional kernel，或其可测 kernel-valued 表示。

字段允许显式标记 known / not-applicable / unresolved；不得以缺失字段伪造一个合法 owner、pointer 或 event。

\[
\boxed{\mathsf X_n^c\ne h_n^{\rm act}.}
\]

完整状态不等于当前事件词。只保存 active word 会压扁 source history tree，也会使后继生成无法判断被省略的 residual 是否影响未来。

### 定义 2.2（residual-spine transition）

令 \(\mathsf R_n^c\) 表示 residual spine 的状态空间。每一条 residual record 在下一代只能进入以下明确目的地：

1. 通过真实 selector/continuation 成为 active successor；
2. 继续留在 residual spine，并更新其 C/O、pointer、restart 与 continuation state；
3. 进入 typed terminal/no-birth/condition-excluded 状态；
4. 进入显式 unresolved/defect 状态，保留原 source identity 与已知字段。

不允许无声丢弃。残差质量不要求为零。

更强的预测要求另行表达为：对某个未来 observable \(Z_{n+1}\)，若

\[
\mathcal L(Z_{n+1}\mid\mathcal F_n^{\rm act},R_n)
\ne
\mathcal L(Z_{n+1}\mid\mathcal F_n^{\rm act}),
\]

则 residual 对该 observable 具有额外预测信息。UGS-001C 不假设每个 residual 字段对每个未来 observable 都有非零互信息；它要求完整 residual 可被后续条件化读取，不能预先删除。

---

## 3. 统一生成机制：一份候选源核、一个完整状态更新

### 3.1 候选源空间与真实条件核

令 \(\mathsf Z_n^c\) 是第 n 代在 parent state \(x\) 下暴露的完整候选批次空间。它可以包含：

- fresh primitive birth marks；
- 多个 successor channels 的联合 owner-incidence partition；
- no-birth / certified-empty；
- neutral / charged；
- stopped / terminal；
- restart / delayed connector；
- unresolved owner、defect 与其他 residual outcomes。

存在标准 Borel Markov kernel

\[
Q_n^c(x,dz)
=
\widehat Q_n^c(\mathcal O_n^c(x),dz),
\qquad
x\in\mathsf X_n^c,\ z\in\mathsf Z_n^c.
\]

这里的观察值必须包含决定真实条件源律所需的完整上下文：mother-source ID、当前 forbidden/residual configuration、owner-incidence、已暴露 filtration 与 continuation state。若某个 residual 字段会改变下一代条件分布，它必须通过 \(\mathcal O_n\) 或一个明确附加的内部 observation coordinate 进入 \(\mathsf V_n\)；不得让生成核暗中依赖一个“系统没有观察到”的字段。若多个 channel 共享同一 parent/source，应先形成 joint frontier / partial-set-partition outcome，再定义联合核；禁止把各 channel 核误当成独立乘积，也禁止为每个 branch/occurrence 分别归一化。

### 3.2 内部观察与唯一 selector

内部观察是完整状态上的 Borel map：

\[
\mathcal O_n^c:\mathsf X_n^c\to\mathsf V_n^c.
\]

其输入必须包括 active 与 residual spine。给定 observation \(v\) 和共同候选批次 \(z\)，Borel selector/transducer

\[
\mathcal S_n^c(v,z)
\]

在其声明的 regular selector domain 上选出唯一 active successor；所有未被选中的合法候选、dormant branches、no-birth 与未解析 outcomes 都进入相应 typed residual/terminal destinations。

若存在 earliest-root tie、grazing、interface、invalid action 或 source/pointer conflict，则 selector 不得任意打破未声明的 tie，也不得删除该点；应进入预先定义的 tie/defect/unresolved residual class。

因此，“只有一个未来成为现实”严格解释为：

> 在已登记的 regular selector domain 内，按指定 chronology/first-root rule 唯一选出一个 active successor；其他候选历史仍留在完整 residual ledger 中。

它不是“所有全域状态均有唯一 active event”的无条件定理。

### 3.3 统一确定性更新与 Markov kernel

把 source extension、selector、ordered-birth coordinate lift、first-root/C-O transducer、pointer update、owner registry update 与 residual totalization 合成一个 Borel map：

\[
\mathcal G_n^c:
\mathsf X_n^c\times\mathsf Z_n^c
\longrightarrow
\mathsf X_{n+1}^c,
\]

其中

\[
\mathcal G_n^c(x,z)
=
\mathcal R_n^c\!\left(
x,\mathcal T_n^c\!\left(
x,\mathcal E_n^c\!\left(
x,\mathcal S_n^c(\mathcal O_n^c(x),z)
\right)
\right)
\right).
\tag{3.1}
\]

这里：
- \(\mathcal S_n\)：从共同候选批次选择 active successor，并把未选分支显式化；
- \(\mathcal E_n\)：fresh ordered birth source marks 的坐标扩张；
- \(\mathcal T_n\)：first-root、C/O、branch、pointer、chronology 的 decorated-history transducer；
- \(\mathcal R_n\)：残差与 terminal/defect 的完整类型化更新。

随机转移核不是另一个独立机制，而是由同一候选核与同一更新 map 诱导：

\[
\boxed{
K_n^c(x,B)
=
\int_{\mathsf Z_n^c}
\mathbf1_B\!\left(\mathcal G_n^c(x,z)\right)
Q_n^c(x,dz).
}
\tag{3.2}
\]

这就是“同一个递归机制”的数学含义：随机性由 \(Q_n\) 提供；所有历史生成与 residual preservation 由同一个 \(\mathcal G_n\) 完成；下一轮再把完整 \(x_{n+1}\) 送回 \(\mathcal O_{n+1}\) 与 \(Q_{n+1}\)。

若 selector 或某个内部步骤确实有额外随机性，应将其随机 mark 并入 \(z\)，而不是另行添加一个不共享 source denominator 的外部核。

### 3.4 七项命题在单一递归中的位置

| 命题 | 在统一机制中的唯一位置 |
|---|---|
| P1 约束竞争/唯一现实 | \(\mathcal S_n\)：对联合候选批次执行约束与 first-root 选择 |
| P2 分母塔 | \(Q_n\)：真实 parent-dependent conditional source kernel 与完整分母 |
| P3 六维增量 | \(\mathcal E_n\)：CCE birth mark 的 \((\ell,v)\in\mathbb R^3\times\mathbb R^3\) |
| P4 owner-once | \(\mathcal G_n\) 的 owner registry 与 source-cost cocycle |
| P5 自观察—预测—生成 | \(\mathcal O_n\to Q_n\to\mathcal G_n\) 的反馈闭环 |
| P6 内生性 | \(\mathcal O_n,Q_n,\mathcal S_n,\mathcal G_n\) 都定义在系统内部完整状态与源上下文上 |
| P7 高阶汇总/抵消 | \(Q_n\) 的共同分母、owner quotient 与跨代 path measure 上的森林/partition/cumulant 汇总 |

在当前 W2/EXT1 ordered-source chart 中，一个 fresh birth mark 可贡献六个坐标；这不是生成算子的普遍维数，而是 \(\mathcal E_n\) 在该 source family 中的具体坐标实现。

---

## 4. 统一生成范畴：对象、态射与自然性

### 4.1 Context-indexed typed-history category

定义 \(\mathbf{Ctx}\) 为声明的 source contexts 及其允许的 source-preserving morphisms 所成的范畴。context morphism

\[
\alpha:c\to c'
\]

可以是合法的 source restriction/embedding、母源重标记同构，或已证明保持共同 source law 的 context map；不能把任意 source subset inclusion 自动视为保测度态射。

对每个 \(c\) 与 \(n\)，对象为

\[
(c,n,\mathsf X_n^c,\nu_n^c).
\]

态射只允许以下有类型的映射：

1. **Context morphism**：\(\alpha_n:\mathsf X_n^c\to\mathsf X_n^{c'}\)，保持 source-ID 与 owner lineage；
2. **Chart morphism**：\(\chi_n:\mathsf X_n^c\to\widetilde{\mathsf X}_n^c\)，是同一 source fibre 的 Borel coordinate change；
3. **Depth projection**：\(p_n^c:\mathsf X_{n+1}^c\to\mathsf X_n^c\)，删除新一代字段但保留 parent state；
4. **Observational quotient**：\(q_n^c:\mathsf X_n^c\to\overline{\mathsf X}_n^c\)，相对于声明目标族的 Borel quotient；
5. **Residual refinement**：对 residual tags 的可数 Borel refinement，不改变 source mass。

这些态射只有在定义域、陪域、source-ID 与所需测度关系全部明确时才可复合。

### 4.2 Markov kernel 的范畴位置

标准 Borel spaces 与 Markov kernels 构成 Markov/Kleisli 结构。对每个对象 \(\mathsf X_n^c\)，\(Q_n^c\) 是从完整 parent state 到候选 mark 的 Markov kernel；\(\mathcal G_n^c\) 是确定性 Borel transducer；\(K_n^c\) 是二者的 Kleisli 复合。

因此必须区分：

- \(\mathcal O_n,\mathcal G_n\)：确定性 Borel maps；
- \(Q_n,K_n\)：Markov kernels；
- \(\nu_nK_n\)：测度推前/积分后的 measure；
- \(q_n\)：观察 quotient map；
- \(q_{n\#}K_n\)：kernel 的推前，而不是另一个未经证明的生成函数。

本定理不把这些不同类型对象混写成一个“函子”。

### 4.3 Context naturality square

对每个合法 context morphism \(\alpha:c\to c'\)，要求：

\[
\alpha_{n+1}\circ\mathcal G_n^c
=
\mathcal G_n^{c'}\circ
(\alpha_n\times\alpha_n^Z)
\tag{4.1}
\]

在共同定义域上成立，且候选核满足

\[
(\alpha_n^Z)_\# Q_n^c(x,\cdot)
=
Q_n^{c'}(\alpha_n x,\cdot).
\tag{4.2}
\]

于是完整转移核满足

\[
\boxed{
(\alpha_{n+1})_\#K_n^c(x,\cdot)
=
K_n^{c'}(\alpha_n x,\cdot).
}
\tag{4.3}
\]

若 context morphism 只在某个 regular subdomain 上定义，则等式只在该域成立；其补集必须作为显式 residual 处理。

### 4.4 Coordinate naturality square

若 \(\chi_n:\mathsf X_n^c\to\widetilde{\mathsf X}_n^c\) 是同一 source fibre 的 Borel chart change，候选 mark 有对应的 \(\chi_n^Z\)，则要求

\[
\chi_{n+1}\circ\mathcal G_n^c
=
\widetilde{\mathcal G}_n^c
\circ(\chi_n\times\chi_n^Z),
\tag{4.4}
\]

且

\[
(\chi_n^Z)_\#Q_n^c(x,\cdot)
=
\widetilde Q_n^c(\chi_n x,\cdot).
\tag{4.5}
\]

因此

\[
(\chi_{n+1})_\#K_n^c(x,\cdot)
=
\widetilde K_n^c(\chi_nx,\cdot).
\tag{4.6}
\]

若 chart RN factor 非 1，则必须将其写进同一 source-measure cocycle；不能把坐标 Jacobian、physical source RN 和 owner multiplicity 混为一个常数。

### 4.5 Depth naturality 与 prefix consistency

令

\[
p_n^c:\mathsf X_{n+1}^c\to\mathsf X_n^c
\]

为 parent projection。生成必须保留 parent：

\[
\boxed{
p_n^c(\mathcal G_n^c(x,z))=x.
}
\tag{4.7}
\]

故对完整 probability kernel：

\[
\boxed{
(p_n^c)_\#K_n^c(x,\cdot)=\delta_x.
}
\tag{4.8}
\]

若 \(\nu_{n+1}^c=\nu_n^cK_n^c\)，则

\[
\boxed{
(p_n^c)_\#\nu_{n+1}^c=\nu_n^c.
}
\tag{4.9}
\]

这给出有限深度前缀 projectivity。这里的关键是 \(K_n\) 必须是完整概率行，包含 no-birth、stopped、terminal、neutral、defect、unresolved 与 residual outcomes。

若只保留 birth subkernel \(H_{n+1}\)，其 parent mass 为 \(h_{n+1}(x)\)，则

\[
(p_n)_\#P_{n+1}
=
\frac{h_{n+1}}{\mathbb E_{P_n}h_{n+1}}P_n.
\tag{4.10}
\]

这与 CCE-267 的精确判据一致：birth-only projectivity 当且仅当 \(h_{n+1}\) parent-a.e. 为常数。不得把 (4.10) 误报为 (4.9)。

### 4.6 Residual-preserving naturality square

令 \(\operatorname{Res}_n^c\) 表示完整状态中的 residual component。对每个 context/chart morphism \(\alpha\)，要求存在相应 residual map \(\alpha_n^{\rm res}\)，使

\[
\operatorname{Res}_{n}^{c'}\circ\alpha_n
=
\alpha_n^{\rm res}\circ\operatorname{Res}_n^c.
\tag{4.11}
\]

对生成更新，要求已有 residual source record 在下一代有唯一的 typed successor disposition：

\[
\operatorname{Res}_{n+1}^c\circ\mathcal G_n^c
=
\mathcal R_n^c
\circ
(\operatorname{Res}_n^c,\mathcal O_n^c,z),
\tag{4.12}
\]

其中右侧 \(\mathcal R_n\) 可把 residual record 送入 active、continued-residual、terminal 或 unresolved typed destination，但不允许丢弃其 source identity、owner genealogy、已知 pointer/chronology 与质量。

**Residual-preserving naturality** 的含义是：换 context、换 chart 或换 history depth 时，残差的类型化去向与 source provenance 仍然可追踪；不是要求 residual 坐标数值在不同 chart 下不变。

### 4.7 Observational quotient descent：残差不可随意压掉

给定 Borel quotient

\[
q_n^c:\mathsf X_n^c\to\overline{\mathsf X}_n^c,
\]

存在 quotient Markov kernel \(\overline K_n^c\) 使

\[
q_{n+1\#}K_n^c(x,\cdot)
=
\overline K_n^c(q_n^cx,\cdot)
\tag{4.13}
\]

当且仅当左侧的 successor quotient law 在每个 \(q_n\)-fibre 上相同（标准 Borel 条件概率版本下的 Markov lumpability）。

因此：

- 若 residual spine 的差异会改变未来 successor law，则 quotient 必须保留相应 residual sufficient statistic；
- 若某些 residual fields 对声明的全部未来目标都预测冗余，才可在该目标族下将它们 quotient；
- “残差已登记”不等于“残差可被压掉”；
- “任务预测充分”不自动等于“生成核下降”。

这是 HCWS 1.0 的商动力学判据与 HCWS 1.6 的 Target Family Completeness 在 UGS 中的共同落点。

---

## 5. Owner-once 与生成代价 cocycle

设 \(\mathsf{Own}_{n+1}^{\rm fresh}(x,z)\) 是本轮真正新增的 primitive owners 集合。每个 fresh owner \(o\) 对应一个真实 source integration/RN factor \(R_o\)。定义

\[
\mathfrak C_n(x,z)
=
\prod_{o\in\mathsf{Own}_{n+1}^{\rm fresh}(x,z)}R_o,
\qquad
c_n(x,z)=\log\mathfrak C_n(x,z).
\tag{5.1}
\]

要求 owner registry 满足：
- fresh owner 在本代首次登记；
- aliases、T/P occurrences、branch bundles、pointer references 不新增 owner；
- 已登记 owner 的重现 cost increment 为 1（log increment 为 0）；
- 两代合成时 fresh owner 集合按不交并组合。

于是

\[
\mathfrak C_{n:m}
=
\mathfrak C_{n:k}\mathfrak C_{k:m},
\qquad
c_{n:m}=c_{n:k}+c_{k:m}.
\tag{5.2}
\]

这就是 owner-once 的 cocycle 形式。branch multiplicity 可以进入 observable sum 或 combinatorial counting，但不能把同一个 \(R_o\) 变成 \(R_o^{m}\)。

CCE-265/266/267 已给出有限深度 branch-bundle pushforward RN 与 owner-once 结论；CCE-280 将其提升到固定有限 frontier 的 joint owner-incidence kernel。全 M-base / all-parent owner quotient 仍需 A0–A4 source-native coverage。

---

## 6. 七项命题的统一生成定理

### 定理 6.1（Residual-Preserving Finite-Depth Generative Naturality）

固定 source context category \(\mathbf{Ctx}\) 与任意有限深度 \(N\)。对每个 \(c\in\mathbf{Ctx}\)、\(0\le n<N\)，假设：

**(G1) Typed standard-Borel state.** \(\mathsf X_n^c,\mathsf V_n^c,\mathsf Z_n^c\) 均为标准 Borel typed spaces；完整状态含 active 与 residual spine。

**(G2) Predictively sufficient internal observation.** \(\mathcal O_n^c:\mathsf X_n^c\to\mathsf V_n^c\) 为 Borel map，读取完整状态中决定候选源律与 selector 的字段，并且存在 Borel kernel \(\widehat Q_n^c\) 使 \(Q_n^c(x,\cdot)=\widehat Q_n^c(\mathcal O_n^c(x),\cdot)\)。所有影响未来条件律的 residual information 必须进入 observation state；不影响指定目标族的字段才可在相应 quotient 下消去。

**(G3) Common-source full row.** \(Q_n^c(x,dz)\) 是来自同一 parent-dependent source law/共同分母的联合候选 kernel；所有互斥 outcomes（birth、no-birth、neutral、charged、stopped、terminal、restart、defect、unresolved、residual）均在完整行中，且 \(Q_n^c(x,\mathsf Z_n^c)=1\)。

**(G4) Borel unique selector and transducer.** selector 在声明 regular domain 唯一；所有 tie/nonregular/unresolved outcomes 进入显式 typed residual；ordered-birth、C/O、pointer 与 chronology updates 均为 Borel。

**(G5) Owner-once.** 每个 primitive source mark 有唯一 owner；所有 alias/occurrence/branch/pointer 是共同源核的 Borel pushforward，不重复 source integration；cost 满足 (5.2)。

**(G6) Residual totalization and memory.** 每个 parent residual record 在 successor 中有唯一 typed disposition；下一轮 \(Q_{n+1}\) 与 \(\mathcal O_{n+1}\) 定义在完整状态上。若 quotient 删除 residual 字段，则须另证该 quotient 对未来生成核 lumpable。

**(G7) Naturality.** context、chart、depth projection 和 observational quotient 的相应交换图满足 (4.1)–(4.13)，且所有等式在声明的共同 source domain 上成立。

**(G8) Finite measure and disjointness.** \(\nu_0^c\) 是有限源测度；各 typed destinations 互斥 Borel、可数可加，且总质量有限。

则对每个 \(n\le N\)：

1. 存在唯一（在 Markov-kernel 几乎处处版本意义下）由 \(Q_n^c\) 与 \(\mathcal G_n^c\) 诱导的完整 successor kernel \(K_n^c\)；
2. \(\mathsf X_n^c\) 是同一 internal-observation / common-source / selector / owner-once / residual-preserving 更新机制的第 n 次递归状态；
3. 所有未 active 的候选与历史均落入明确 residual/terminal typed destinations，不要求 residual mass 为零；
4. 每个 fresh primitive owner 只计费一次，branch multiplicity 不复制 source RN factor；
5. 完整概率行满足 prefix consistency \((p_n)_\#\nu_{n+1}^c=\nu_n^c\)；
6. 在 context 与 chart morphisms 下，生成 kernel 满足 residual-preserving naturality；
7. 只有满足 Markov lumpability 的 observational quotient 才能承载下降后的生成 kernel。

**证明。**

对 \(n\) 归纳。

- \(n=0\)：由 G1/G2 得到完整初态及其内部观察；由 G3 得到共同源候选批次；G4 将 regular candidates 选择为唯一 active successor，并将其余 outcomes 类型化；G5 保证每个 fresh owner 仅进入一次源积分；G6 保证 residual 不丢失。由 Borel maps 与标准 Borel kernels 的复合，式 (3.2) 定义一个 Markov kernel。
- 归纳步：假设 \(\mathsf X_n^c\) 已包含完整 active/residual history。G2 使下一轮观察读取该完整状态；G3 的条件核因此可依赖此前全部历史与 residual continuation law；G4/G6 产生完整 typed successor；G5 维持 owner-once；故同样得到 \(K_n^c\) 与 \(\mathsf X_{n+1}^c\)。
- 由 G7 的 map/kernel intertwining 与核积分定义，context/chart naturality squares 逐步交换。由 \(p_n\circ\mathcal G_n(x,z)=x\) 得 \((p_n)_\#K_n(x)=\delta_x\)，再积分得到 prefix consistency。
- 由 G8 与 typed destinations 的互斥可数分割，测度对 active/residual/terminal outcomes 可数可加且总质量有限。
- quotient kernel 存在当且仅当 successor quotient law 在 quotient fibres 上一致，即 G7 的 lumpability 条件。证毕。

**唯一性说明：** 给定 \(Q_n\) 与 Borel update \(\mathcal G_n\)，式 (3.2) 唯一确定 \(K_n\)；Markov kernel 的 regular conditional versions 仅在相应母测度零集上可能不同。若 selector 在某些点不唯一且未给 tie rule，唯一性不成立；该点必须进入显式 residual/defect 或补充唯一 selector 条件。

---

## 7. 与 CCE 历史定理的准确拼接

本节只复用已有命题的适用范围，不把不同 source context 的结果拼成全域 PASS。

| 历史结果 | 在 UGS-001C 中承担的模块 | 已有最强状态 | 不自动推出 |
|---|---|---|---|
| CCE-255 / CCE-256 | source-ID → first-root → C/O → decorated history；owner lineage | 指定 regular finite-history source slice 上 Borel grammar/transducer | all-source typed-history completeness |
| CCE-244 | ordered-birth prefix RCP / finite-depth tilt cocycle | 任意标准 Borel prefix/suffix 下的条件性有限深度结果 | 完整 full-row projectivity、无限深度 |
| CCE-265/266/267 | owner quotient、branch-bundle pushforward、owner-once cost 与 birth-only projective gate | 有限深度 owner bundle 定理 | all-parent/all-M-base owner quotient |
| CCE-268/269 | birth/no-birth stochastic extension、Ionescu–Tulcea path construction | 假设完整概率行与可测状态更新时的条件路径律 | 真实全 W-family 完整概率行已物化 |
| CCE-271/273/280 | joint frontier partial-set partitions、共同分母、Borel transducer 与随机行 | 固定有限 frontier/regular finite-history 的条件定理 | 全 parent/frontier source coverage、global stopping |
| A7-ATLAS-2E | finite-depth common-source extension tower 与坐标/kernel naturality | 声明共同 source chart 和 parent-dependent residual law 下的有限深度结论 | 所有 source contexts 均被覆盖 |
| A7-ATLAS-2F | self-observing source-history target theorem；G1–G5 | 目标结构清楚，G2/G5 等具体 receipts 仍有 OPEN | 全源 universal self-generation |
| A7-ATLAS-2G | A0–A8 unified carrier 与 residual-spine closure lock | 条件性统一有限深度定理与残差保留规范 | UCL 全门 PASS、无限深度极限 |

### 7.1 残差的历史证据

A7-ATLAS-2G 已明确 residual spine 保存 source ID、owner genealogy、branch、pointer/segment、C/O、root/score/witness、chronology 与 continuation kernel；残差可以非零、跨代、跨 slab、跨 chart 延续。

CCE-085/086 的 dormant source ID 跨 slab 传递说明 restart 不是 source-history reset；CCE-077 的 residual birth velocities 由同一 birth measure 作互斥 Borel disintegration；CCE-127 保留真实共同 forbidden-set union ratio；CCE-264 RI01-XB03A / FINAL-082 将 countable compatible cells 与 explicit residual 在同一 \(D_3(Y)\) 下分割，且 residual 不被置零。

这些结果支持 residual-spine 结构，但不证明每个 residual 对每个 future observable 都有非零预测效应。

### 7.2 共同分母与完整行的证据

- CCE-217：双 birth denominator tower；
- CCE-244：finite-depth ordered-birth cocycle / prefix RCP；
- CCE-267：birth-only parent reweighting exact identity；
- CCE-268：grand-canonical birth/no-birth extension；
- CCE-271/280：共同分母下 joint frontier 与 full stochastic row。

所以统一生成机制的源核必须是 joint-source full row，而不是每个 branch 单独归一化的核乘积。

### 7.3 高阶汇总的边界

CCE-078 给出 fixed rooted initial-tail-graft forest 的共同多-birth source kernel 与 anchored initial-cumulant forest sectors 的 all-order factorial generating function，要求 \(2e^2d_\varepsilon<1\)。CCE-093 的 mixed physical-link/dynamic-merger forest 处理避免同一连接重复支付初态 link 与动态 coarea。

这些属于 UGS-P7 的组合求和模块；它们不等于任意动态 paired forest 的全局可和性，也不自动提供统一生成核的无限深度质量界。

---

## 8. 统一生成机制的四个可检验交换图

以下四张图是 UGS-001C 的验收对象；不允许只给文字类比。

### 图 A：观察—生成—下一轮观察

\[
\begin{CD}
\mathsf X_n @>{\mathcal O_n}>> \mathsf V_n\\
@V{\mathcal G_n(\cdot,z)}VV @VV{\mathcal S_n(\cdot,z)}V\\
\mathsf X_{n+1} @>{\mathcal O_{n+1}}>> \mathsf V_{n+1}
\end{CD}
\]

它表达：生成后的状态再成为下一轮内部观察对象。若 observation 只看 active projection，必须另证 residual 对下一轮条件律预测冗余；否则图必须以完整 \(\mathsf X_n\) 为输入。

### 图 B：context/chart 自然性

\[
\begin{CD}
\mathsf X_n^c\times\mathsf Z_n^c
@>{\mathcal G_n^c}>>
\mathsf X_{n+1}^c\\
@V{\alpha_n\times\alpha_n^Z}VV
@VV{\alpha_{n+1}}V\\
\mathsf X_n^{c'}\times\mathsf Z_n^{c'}
@>{\mathcal G_n^{c'} }>>
\mathsf X_{n+1}^{c'}
\end{CD}
\]

并要求对应 source kernels 的推前相等。chart change 是该图的同源 fibre 特例。

### 图 C：residual preservation

\[
\begin{CD}
\mathsf X_n @>{\mathcal G_n}>> \mathsf X_{n+1}\\
@V{\operatorname{Res}_n}VV @VV{\operatorname{Res}_{n+1}}V\\
\mathsf R_n @>{\mathcal R_n}>> 
\mathsf H_{n+1}^{\rm act}\dot\cup\mathsf R_{n+1}^{\rm spine}
\end{CD}
\]

右下目标允许 active promotion、residual continuation、terminalization 和 unresolved refinement；不允许遗漏 source mass。

### 图 D：depth/prefix consistency

\[
\begin{CD}
\mathsf X_n\times\mathsf Z_n @>{\mathcal G_n}>> \mathsf X_{n+1}\\
@V{\mathrm{pr}_1}VV @VV{p_n}V\\
\mathsf X_n @= \mathsf X_n
\end{CD}
\]

在完整 parent-preserving update 下交换；积分后得到 \((p_n)_\#\nu_{n+1}=\nu_n\)。birth-only subkernel 必须改用 CCE-267 的 reweighting formula，不能沿用此图的概率行结论。

---

## 9. 当前定理状态与禁止升级项

### 已有定理级结构（按各自范围）

- HCWS 1.0：任务商定义、商动力学下降判据、最小线性闭包引理；
- HCWS 1.6：声明目标族、typed target closure、effective/residual separation 与稳定层边界；
- CCE-244：任意有限深度 prefix-RCP / ordered-birth tilt；
- CCE-267：owner branch-bundle RN 与 birth-only projective gate；
- CCE-280：有限 frontier joint source kernel + Borel transducer \(\Rightarrow\) stochastic transition kernel（在 A1–A7 假设下）；
- A7-ATLAS-2E：有限深度 common-source extension/naturality；
- A7-ATLAS-2G：A0–A8 residual-spine unified finite-depth closure 的条件性目标结构。

### 本文件新完成

- 统一状态对象与单一递归 transition 的类型化；
- observation / joint source kernel / selector / ordered-birth / C-O transducer / residual totalization 的复合顺序；
- context、chart、depth、quotient 与 residual 的自然性方程；
- 完整概率行与 birth-only 子核的严格分离；
- owner-once cost cocycle；
- residual-sensitive Markov lumpability 条件；
- 七项 UGS 命题在同一生成机制中的位置；
- 条件性有限深度统一生成定理及归纳证明。

### 仍然 OPEN

1. A0–A8 全源 common carrier 与全 source-family coverage；
2. A5 全 parent 的真实完整 destination rows；
3. A6 全域完整行 projectivity 与所有 no-birth/residual/neutral/stopped outcomes 的 source-native 物化；
4. A7 canonical fibre、\(D_{\rm all}\)、跨 chart RN/cocycle 的全域一致；
5. A8 全 residual 可数穷尽与有限总质量；
6. A7-ATLAS-2F G2 的具体全域 pointer/segment forward-reverse composition；
7. A7-ATLAS-2F G5 的全域 commuting squares；
8. residual spine 对指定 future observable 的预测充分性/条件互信息的实际 CCE 证据；
9. 所有 context morphisms 与 quotient maps 的真实 source-native naturality receipts；
10. 无限深度 projective limit、uniform integrability/tightness 与 RN/cost summability；
11. CCE-031D \(h=2,3,4\) true/paste connected-cumulant、APCA、PCS 与 global causal-speed。

### 明确不作的结论

- 不宣称每个全域 parent 都有唯一 active future；
- 不宣称 residual 必须为零，或每个 residual 都有非零预测互信息；
- 不宣称所有 source families 每代都增加六维；
- 不宣称 finite-depth consistency 已给出 infinite-depth path measure；
- 不宣称 CCE-078/093 已关闭所有动态 paired forests；
- 不宣称 SCG S2 的全阶 homotopy coherence已由有限层 Borel squares 自动证明；
- 不宣称 HCWS 1.6 已升级或被冻结版本已被修改。

---

## 10. 下一步唯一主门：UGS-001D

UGS-001C 已把统一机制的抽象类型和自然性条件写清。下一步应避免重新推导这些抽象公式，直接做 **UGS-001D — Residual-Complete Kernel Instantiation and Natural-Square Audit**：

1. 以 A7-ATLAS-2G 的共同承载状态为唯一对象 schema，冻结 active/residual/tag/owner/pointer/continuation 字段；
2. 从 CCE-280/271 的 joint-frontier partial-set-partition row 恢复真实 full-row kernel，而非 birth-only 子核；
3. 把 CCE-255 的 source-ID/first-root/C-O transducer 与 CCE-267 的 owner-bundle cocycle 接到同一状态 map；
4. 只复用 A7-ATLAS-2E 已证明的 finite-depth coordinate/kernel naturality，不重做六维/618D/624D/630D；
5. 对 context、chart、prefix、residual 四张图逐项标记：历史 theorem PASS、source-native receipt PASS、PARTIAL 或 OPEN；
6. 对 observational quotient 单独检验 residual-sensitive lumpability；若不成立，提升 quotient state，而不是删掉 residual；
7. 保留所有 unresolved/terminal/no-birth/residual outcomes，形成可审计的共同分母完整行。

**UGS-001C 最终命题：**

\[
\boxed{
\text{同一递归机制}
=
\text{完整历史自观察}
+
\text{共同源候选核}
+
\text{唯一约束选择}
+
\text{owner-once 扩张}
+
\text{残差保持更新}.
}
\]

其自然性要求该机制在合法 context、coordinate chart、history depth 与 observational quotient 下保持相应交换关系。它是一个有限深度、条件性、可测的生成范畴结构；全域物化和无限深度极限仍由 A0–A8/UCL 与后续定理承担。


---

## 11. 2026-12-03 补充推论：有序生成深度、方向投影与 source-native observable

本节将 BGT-03 q=1–4 的 source-native 有序碰撞几何接入 UGS-001C 的有限深度生成机制。它是 UGS-001C 的一个**有限前缀 observable extension**，不改变定理 6.1 的 G1–G8 假设，也不把注册 source domain 扩大为 all-parent/all-source。

### 11.1 有序 fresh-owner prefix 的方向投影可加性

在一个 admitted parent source state \(x\) 与同一 primitive source mark \(\xi\) 上，设第 j 个 fresh owner 对应碰撞法向 \(n_j\)，并且速度 transducer 满足
\[
V_j=V_{j-1}-\lambda c n_j,\qquad \lambda,c>0.
\]
则对任意单位方向 \(N\)，
\[
\boxed{
N\cdot V_q-N\cdot V_0
=\lambda c\sum_{j=1}^{q}(-N\cdot n_j).
}
\tag{11.1}
\]
这是 UGS 统一生成 map \(\mathcal G_n\) 的一个 source-native observable identity。若每个新增 owner 满足 \(-N\cdot n_j>0\)，并且其有序前缀通过真实 first-root、hard-core、endpoint/source-box 与适用 selector gates，则每增加一个 fresh owner，目标方向投影严格增加。

这里必须区分：式 (11.1) 的代数恒等式、一个真实 admissible prefix 的 source-support 见证、以及 complete-envelope 的最大化结论。前者不自动推出后两者。

### 11.2 横向几何与目标投影的分离

写
\[
n_j=-a_jN+t_j,\qquad t_j\perp N.
\]
则
\[
N\cdot(V_q-V_0)=\lambda c\sum_ja_j,
\qquad
(V_q-V_0)_{\perp N}=-\lambda c\sum_jt_j.
\tag{11.2}
\]
故目标方向增量由法向的 N 分量决定，横向输出由 \(\sum_jt_j\) 决定。BGT-03 的 q=3 三元对称构造满足 \(\sum_jt_j=0\)，横向完全抵消；q=4 非对称 fan 保留横向分量，但在 \(N\cdot n_j=-1/2\) 时仍给出 \(q\lambda/800\) 的目标投影增量。两种不同几何实现都兼容同一 UGS 生成律。

### 11.3 同一 master source 到有序 owner 增长再到方向 observable

UGS-001C 的共同源机制现在有一个具体下游实例：
\[
\text{同一 master source}
\longrightarrow
\text{有序 fresh-owner prefix}
\longrightarrow
\text{first-root/碰撞 transducer}
\longrightarrow
R_N=N\cdot V_q
\longrightarrow
\text{方向投影增量}.
\]
因此，UGS 的 source-native 生成结构不再只以抽象 Markov kernel 形式出现；在 BGT-03 的注册几何中，它实际产生了可计算的方向速度 observable。

### 11.4 与 PIC-01A/01B 的接口边界

PIC-01A 已给出同一 master source 到 M2A/M7 两个 projection views 的联合构造。BGT-03/UGS-OCDP 增加的是同一生成机制下的速度 observable \(R_N\)，而不是 M2A 或 M7 的 B-map 本身。下一步应在同一 \((s,\xi,\Lambda_s)\) 上证明 \(R_N\) 与两个 projection maps 的 observable crosswalk、链式微分及联合 covariance；不得把 \(N\cdot V_q\) 直接等同于任何一个 B-map，也不得据此宣称双向 feedback 已闭合。

### 11.5 scope correction 与状态保持

BGT-04 已恢复 pinned DHM cutoff \(\Lambda_1\ge|\log\epsilon|^{30}\)。因此固定 \(N=100\)、足够小 \(\epsilon\) 下，q=4 的 size-105 P-side O 条件 \(\Lambda_1<105\) 不成立。q=4 的几何与 pre-target velocity 计算保留，但 T:C/P:O disagreement 不成立；依赖该分叉的 T/P response claim 不得升级。BGT-04 的一个 q=5 五角 fan 候选因 donor/donor clearance \(0.852902624943\ldots\epsilon<\epsilon\) 被否决，但这不构成 q=5 全几何不可能定理。

本补充不改变 UGS-001C 的条件性有限深度性质，不关闭 A0–A8/UCL 全源覆盖、无限深度极限、complete-envelope maximum 或 PIC observable crosswalk。
