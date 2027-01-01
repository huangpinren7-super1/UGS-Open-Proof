# UGS-001D16 — PG-3D：Germ-to-Patch Canonical Realization

**日期：** 2026-11-27  
**分支：** `research/cce-088-first-connector-bridge`  
**范围：** 仅 `CCE test/`；不修改 HCWS/SCG 冻结理论；不运行 Actions/runner。  
**承接：** CCE-269/270/271/272、CCE-255/265、A7-2C/2D/2E、CCE-158、UGS-001D12–D15。

---

## 0. 本轮结论

PG-3D 的核心接口已经可以写成一个 source-native、确定性、Borel 的规范选择算子：

\[
\boxed{
\mathsf{Patch}_n
=
\mathsf{Sel}_{\rm rat}
\circ
\mathsf{Cell}_n
\circ
\mathsf{J}_n.
}
\tag{0.1}
\]

这里 \(\mathsf J_n\) 是 D15 从共同 parent source geometry 提取的局部 germ；\(\mathsf{Cell}_n\) 是该 germ 所属的、由同一共同 parent source state 给出的 regular source-cell carrier；\(\mathsf{Sel}_{\rm rat}\) 是在 parent source chart 中对 admissible cell 作固定有理紧盒基的首个可行元素选择。

本轮没有把“抽象 germ 单独决定一个固定尺度的 patch”当成定理。那一说法一般不成立：两个集合可以在 anchor 处有相同 germ，却在该 germ 的任意一个未指定代表邻域之外不同。因此，本报告采用最小而且内生的修正：

> **germ 提供局部形状；既有 parent source-cell/chart 提供实际载体与物理尺度；固定的可数有理基选择规则从二者中唯一选出一个 patch。**

不增加随机状态，不引入 branch-local 参数，不改变 source measure。对 regular source cell，所得 patch 满足 Borel、唯一、非空（在该 cell 有非空内部时）及严格直径约束。若 source cell 没有三维内点、selector 无法找到 admissible box、或几何记录尚未完成，则不伪造 patch，输出显式 geometric-residual tag。

\[
\boxed{\texttt{PG-3D: PASS\_CONDITIONAL\_ON\_REGULAR\_SOURCE\_CELL}}
\]

CCE-271 的有限 frontier owner-incidence 联合分解可直接接收这些 patch；CCE-271 的共同分母、共同 posterior forbidden-set 更新和 full/residual totalization 全部原样保留。PG-3D 不升级 all-frontier、whole-B、UCL 或全域 PG-3。

---

## 1. 历史接口核账：CCE-269/271/272 已经提供什么

### 1.1 CCE-271 的输入条件比“盒子”弱

CCE-271 §1 对每个 channel \(i\) 只要求：
- \(s\mapsto A_i(s)\) 是 Borel candidate-patch map；
- \(\operatorname{diam}(A_i(s))<\epsilon\)；
- \(F_s\)、active parents、owner registry、alias quotient、source pointers 与 parent lineage Borel。

它不要求 \(A_i\) 是长方体、凸集、互不相交或平移同一个固定盒。几何重叠由 exact incidence cells 处理：

\[
C_B(s)
=
\left(\bigcap_{i\in B}A_i(s)\right)
\setminus
\left(\bigcup_{j\notin B}A_j(s)\right),
\qquad \varnothing\ne B\subseteq\mathcal I.
\tag{1.1}
\]

CCE-271 的关键结论是不同 fresh owners 的 incidence blocks 两两不交；全部 occupancy atoms 共享同一个 residual source 和同一个完整分母 \(Z_\epsilon(F_s)\)。所以 PG-3D 的任务只是给出合格的 Borel \(A_i(s)\)，不需要重做 CCE-271 的分割或概率核证明。

### 1.2 CCE-269 已有固定 offset patch，但不是一般生成律

CCE-269 对固定 W2 单通道使用

\[
\mathcal L_\epsilon
=
\epsilon\left((1,\tfrac1{10},0)+[-10^{-4},10^{-4}]^3\right),
\qquad
A_{n+2}(s_n)=x_{n+1}^0(s_n)+\mathcal L_\epsilon.
\tag{1.2}
\]

其直径满足

\[
\frac{\operatorname{diam}(\mathcal L_\epsilon)^2}{\epsilon^2}
=\frac{3}{25\,000\,000}<1.
\tag{1.3}
\]

这已经证明固定 offset channel 的 Borel 性、single-occupancy identity 与共同 residual partition ratio。PG-3D 不把这个特定偏移数值推广成所有 source cells 的普遍常数，也不从 D10 的局部盒反推一般规律。它只把 CCE-269 作为已存在的一个 admissible patch 实例。

### 1.3 CCE-272 已物化 source-native 双 parent 候选盒，但其选择仍是 selected slice

CCE-272 从真实 W2 pre-eD snapshot 取两个 parent，并按 parent-relative rational affine rule 构造两个重叠 patches；它证明了 exact \(C_{10},C_{01},C_{11}\) 几何 incidence 与五个 occupancy atoms。该报告明确将其定位为 selected two-parent slice，且不把候选盒说成原始 DHM 已认证的 first-root selector domains。

因此，PG-3D 不复制 CCE-272 的两个数值盒。它抽取的是可推广的规则：**由共同 source cell 的 admissible 几何，经过固定的 Borel 选择器生成每个 channel 的 candidate patch。**

---

## 2. 一个必要的数学澄清：抽象 germ 不足以确定固定尺度代表

### 引理 2.1（germ-only fixed-scale selector obstruction）

不存在一个仅依赖抽象集合 germ \([S]_a\) 的规则，能对所有含 anchor 邻域的 Borel 集合 \(S\subset\mathbb R^3\)，唯一恢复一个预先指定正尺度 \(r>0\) 的完整截面 \(S\cap\overline B(a,r)\)。

**证明。** 取 \(a=0\)，令
\[
S_1=B(0,r/4),\qquad S_2=B(0,2r).
\]
二者在 0 的某个邻域内均等于该邻域本身，因此 \([S_1]_0=[S_2]_0\)。但
\[
S_1\cap\overline B(0,r)\ne S_2\cap\overline B(0,r).
\]
故固定尺度截面不能由抽象 germ 等价类单独决定。证毕。

这不是 PG-3C 的失败，而是要求正确区分 germ 与其 carrier。D15 的 \(\mathsf J_n\) 始终与原始共同 source-cell/chart 同时存在；我们不把 chart domain、source constraints 或 \(\epsilon\) 从数学对象中删掉。

---

## 3. 规范有理盒选择器

### 3.1 Parent source chart

固定一个 D15 regular finite source-cell stratum。由共同 parent affine geometry 给出：
- anchor \(a_n(\alpha)=x_{o(\tau)}(\alpha)\)；
- 共同 source chart \(\chi_n(\alpha,\cdot)\)，将物理位置 \(x\) 映到无量纲坐标 \(u\in U_n(\alpha)\subset\mathbb R^3\)；
- chart 内的 regular admissible source-cell 截面
  \[
  C_n(\alpha,\tau,\Gamma)\subset U_n(\alpha).
  \]

可取
\[
\chi_n(\alpha,x)=\epsilon^{-1}E_n(\alpha)^\top(x-a_n(\alpha)),
\tag{3.1}
\]
其中 \(E_n\) 是共同 parent affine frame 的正交基；若该 stratum 没有已登记的非退化 parent frame，则使用固定 ambient Euclidean frame。该选择只依赖共同 source geometry，不读取 T/P branch-local event time、post-collision position 或 action slot。

在 regular word cell 上，\(C_n\) 是有限个严格符号约束的交：

\[
C_n(\alpha)
=
\{u\in U_n(\alpha):
\sigma_j p_j(\alpha,u)>0,\ j=1,\ldots,m_n\}.
\tag{3.2}
\]

这里 \(p_j\) 包括 parent affine segment/root-order、incoming-root、hard-core/forbidden-set、owner-lineage、当前 word-cell 的约束，以及 chart-domain \(U_n\) 的边界约束；\(\sigma_j\in\{-1,+1\}\) 固定其符号。因而 \(Q_k\subset C_n\) 同时保证 \(Q_k\subset U_n\)。非正则 tie/grazing/near-alias strata 不强行写成 (3.2)，而留在 residual。

### 3.2 固定可数紧盒基

令 \(\mathscr Q=(Q_1,Q_2,\ldots)\) 为所有满足下列条件的有理闭长方体的一个预先固定、无重复枚举：
\[
Q_k=\prod_{\ell=1}^3[a_{k\ell},b_{k\ell}],
\quad a_{k\ell},b_{k\ell}\in\mathbb Q,\quad
a_{k\ell}<b_{k\ell},
\]
\[
\operatorname{diam}(Q_k)
=
\left(\sum_{\ell=1}^3(b_{k\ell}-a_{k\ell})^2\right)^{1/2}<1.
\tag{3.3}
\]

枚举次序在全理论中冻结，不依赖 source point、T/P branch 或运行时数据。每个非空开集都包含某个这样的有理闭盒。

定义可行指标集合
\[
I_n(\alpha)
=
\{k:Q_k\subset C_n(\alpha)\}.
\tag{3.4}
\]

若 \(I_n(\alpha)\ne\varnothing\)，定义
\[
k_n(\alpha)=\min I_n(\alpha),
\qquad
\widehat A_n(\alpha)=Q_{k_n(\alpha)}.
\tag{3.5}
\]

回到物理位置：
\[
\boxed{
A_n(\alpha)
=
\chi_n(\alpha,\cdot)^{-1}(\widehat A_n(\alpha))
=
a_n(\alpha)+\epsilon E_n(\alpha)\widehat A_n(\alpha).
}
\tag{3.6}
\]

若 \(I_n(\alpha)=\varnothing\)，不指定一个伪造的 box，而输出 \(\mathrm{GEOMETRIC\_PATCH\_UNAVAILABLE}\) typed residual。

**规范性来源：** 规范性来自共同 parent chart、固定的有理紧盒基、最小可行 index 三者；不是来自人为挑选 \(c,h\)，也不是来自事后读取某个 T/P occurrence。

### 3.3 直径严格小于 \(\epsilon\)

由 \(E_n\) 正交和 (3.3)：
\[
\operatorname{diam}(A_n(\alpha))
=
\epsilon\operatorname{diam}(Q_{k_n(\alpha)})
<\epsilon.
\tag{3.7}
\]

故 CCE-271 的 single-owner-per-patch 几何假设自动成立。这里没有使用 D10 的 \(10^{-4}\) 数值，也没有要求所有 channels 的 patches 彼此分离。

---

## 4. Borel 性、唯一性和 source-quotient 因子化

### 定理 4.1（Canonical rational-cell selector）

在一个固定 regular finite source-cell stratum 上，假设：
1. \(\alpha\mapsto a_n(\alpha),E_n(\alpha)\) Borel；
2. source chart domain \(U_n(\alpha)\) 的 graph Borel；
3. \(C_n(\alpha)\) 由有限个共同-source Borel 系数的连续多项式严格符号约束 (3.2) 定义；
4. 该 stratum 的 \(C_n(\alpha)\) 在 \(U_n(\alpha)\) 中非空且开。

则 (3.5)–(3.6) 定义唯一的 Borel candidate-patch map，且每个 patch 非空、紧、满足
\[
\operatorname{diam}(A_n(\alpha))<\epsilon.
\]

**证明。**

对固定有理紧盒 \(Q_k\)，定义
\[
m_{k,j}(\alpha)
=
\inf_{u\in Q_k}\sigma_jp_j(\alpha,u).
\tag{4.1}
\]
由于 \(Q_k\) 紧、被积函数关于 \(u\) 连续，且其系数关于 \(\alpha\) Borel，
\[
m_{k,j}(\alpha)
=
\inf_{u\in Q_k\cap\mathbb Q^3}
\sigma_jp_j(\alpha,u)
\]
是可数个 Borel 函数的下确界，故 Borel。于是
\[
\{k:Q_k\subset C_n(\alpha)\}
=
\bigcap_{j=1}^{m_n}\{m_{k,j}(\alpha)>0\}
\]
对每个固定 \(k\) 是 Borel 事件。故
\[
\{k_n(\alpha)=k\}
=
\{Q_k\subset C_n(\alpha)\}
\cap
\bigcap_{\ell<k}\{Q_\ell\not\subset C_n(\alpha)\}
\]
是 Borel。按可数个 Borel 选择纤维拼接，\(\alpha\mapsto Q_{k_n(\alpha)}\) Borel；(3.6) 中的 anchor/frame 也是 Borel，故物理 patch map Borel。

由于 \(C_n(\alpha)\) 非空且开，有理紧盒基性质保证至少一个 \(Q_k\subset C_n(\alpha)\)，故 \(I_n(\alpha)\ne\varnothing\)。自然数的良序性保证最小 \(k_n\) 存在且唯一。紧性来自 \(Q_k\) 闭有界，直径界由 (3.7) 得到。证毕。

### 推论 4.2（共同 source quotient 的纤维不变性）

若 D12 quotient \(q_n\) 保留共同 parent chart、source-cell defining constraints、anchor owner、primitive marks、forbidden-set provenance 与 ordered genealogy，则
\[
q_n(u)=q_n(v)
\Longrightarrow
A_n(u)=A_n(v).
\tag{4.2}
\]
故存在 Borel \(\overline{\mathsf{Patch}}_n\) 满足
\[
\mathsf{Patch}_n
=
\overline{\mathsf{Patch}}_n\circ q_n.
\tag{4.3}
\]

**证明。** 同一 quotient fibre 上 (3.1)–(3.2) 的全部输入相同；固定有理盒枚举的可行指标集合相同，最小可行指标相同，故 patch 相同。再用 D12 的标准 Borel 因子化定理。证毕。

这里的 quotient 必须保留实际几何 carrier。若某个粗 quotient 删除了 segment lineage 或 forbidden-set provenance，则不宣称 (4.2)，而将相应 fibres 留作 unresolved geometric residual。

---

## 5. T/P branch naturality

### 定理 5.1（Paired patch selector commutation）

假设 T/P projection 在 patch-generation stage 之前保留同一个：
- primitive physical marks；
- parent affine chart/frame；
- owner genealogy；
- source-cell constraint family；
- forbidden-set provenance。

则
\[
\boxed{
A_{n,T}(\alpha)=A_{n,P}(\alpha)=A_n(\alpha).
}
\tag{5.1}
\]

**证明。** 两支输入同一 \(C_n(\alpha)\)、同一 \(U_n(\alpha)\)、同一 \(E_n,a_n\)。因此每一个固定 \(Q_k\) 的可行性判断一致，最小可行 index 一致，(3.6) 得到相同的物理 patch。T/P 后续 occurrence maps 可以不同，但不回写 patch selector。证毕。

若某个 channel 只有 branch-local occurrence geometry、没有共同 parent source-cell carrier，则不套用 (5.1)；该 channel 进入 typed residual，不能由动态碰撞后位置补造共同 patch。

---

## 6. 与 CCE-271 owner-incidence 分割的精确兼容

令有限 frontier 的 channel \(i\) 对应 source state \(s\) 下的 canonical patch \(A_i(s)\)。对无法生成 patch 的 channel，不把它误标为 fresh-empty，而将其放入 \(\mathrm{GEOMETRIC\_PATCH\_UNAVAILABLE}\) residual bundle；CCE-271 的 certified finite subfrontier 只对已成功 materialize 的 channels 应用。

对成功 channels，(3.7) 给出
\[
\operatorname{diam}(A_i(s))<\epsilon.
\tag{6.1}
\]
于是 CCE-271 的 exact incidence cells
\[
C_B(s)
=
\left(\bigcap_{i\in B}A_i(s)\right)
\setminus
\left(\bigcup_{j\notin B}A_j(s)\right)
\tag{6.2}
\]
是有限个互斥 Borel sets，且其并为全部 candidate union。若两个 distinct fresh owners \(x\ne y\) 的 incidence blocks 有共同 channel \(i\)，则
\[
x,y\in A_i(s)
\Longrightarrow
|x-y|\le\operatorname{diam}(A_i(s))<\epsilon,
\]
与 hard-core \(|x-y|>\epsilon\) 矛盾。因此 incidence blocks 两两不交；同一个 block 不可能有两个 distinct owners。CCE-271 的 partial-partition enumeration 与 shared-owner-once-only 结构原样成立。

**共同 residual posterior 不变：** 对 \(\pi=\{B_1,\ldots,B_k\}\)，更新仍是
\[
\boxed{
F_{\rm post}
=
F_s\cup A(s)\cup
\bigcup_{r=1}^k B(x_{B_r},\epsilon),
\qquad
A(s)=\bigcup_iA_i(s).
}
\tag{6.3}
\]
历史 old owners 仍只通过既有 canonical owner quotient 进入确定性 incidence blocks；不再重复积分。所有 \(q_\pi\) 仍来自同一 residual source，且共享同一个完整分母 \(Z_\epsilon(F_s)\)。

---

## 7. 几何递归交换：patch 是 source state 的派生输出

令共同 parent source update 为
\[
\alpha_{n+1}
=
\mathsf A_n(\alpha_n,z_{n+1},\pi_n),
\tag{7.1}
\]
其中 \(z_{n+1}\) 是同一 joint residual-source kernel 揭示的 primitive owner mark，\(\pi_n\) 是 CCE-271 的共同 incidence atom。按 CCE-271，更新后的 forbidden set 是 (6.3)，并只形成一个共同 posterior source state。

定义下一代几何输出
\[
A_{n+1}
=
\mathsf{Patch}_{n+1}(\alpha_{n+1})
=
\mathsf{Sel}_{\rm rat}
\left(
C_{n+1}(\alpha_{n+1}),
U_{n+1}(\alpha_{n+1})
\right).
\tag{7.2}
\]

则递归图交换：
\[
\boxed{
\mathsf{Patch}_{n+1}\circ\mathsf A_n
=
\mathsf{Sel}_{\rm rat}\circ
\mathsf{Cell}_{n+1}\circ\mathsf A_n.
}
\tag{7.3}
\]

这条等式的内容是：先按共同 owner-incidence atom 更新 source state 与 forbidden set，再从更新后的共同 source cell 生成下一代 patch；不需要也不允许 T/P 各自更新一个 patch。对同一 source point，T/P 两条 occurrence readouts 只在共同 patch 生成之后分叉。

历史 patch 是已完成的一代 frontier observation，不要求它与下一代新 patch 相等；递归兼容要求的是共同 source state、owner marks、forbidden set 与新 patch selector 的顺序一致，而不是错误地把不同代 patch 强行识别成同一个集合。

---

## 8. 共同测度、残差与概率核

PG-3D 的有理盒选择是确定性 Borel graph map：
\[
\alpha\mapsto(\alpha,A_n(\alpha)).
\]
因此只作同一共同 source measure 下的 graph pushforward，不增加新的 primitive integration，也不产生独立 RN normalization。

全程保持：
\[
\boxed{
\nu_3^Y=\nu_2^YQ^Y_{3|1,2},
\qquad
D_3(Y)=D_{W2}^{(3)}(Y).
}
\tag{8.1}
\]

CCE-271 的内部 residual grand-canonical ratio 仍以其同一 \(Z_\epsilon(F_s)\) 为完整分母；外层 W2 source law 仍以 \(D_3(Y)\) 为唯一分母。两层分母不可混写，也不允许对 branch、channel、word、owner 或 selector cells 分别归一化。

以下情况必须保留 typed residual：
1. source cell 非正则、tie/grazing/near-alias；
2. source-cell slice 没有非空三维内部；
3. 没有任何有理紧盒被证明包含于 admissible cell；
4. parent chart/frame、owner lineage 或 forbidden-set provenance 缺失；
5. quotient fibre 不固定 patch selector 所需的共同几何数据；
6. occurrence/full record 尚未完成。

特别地，\(\mathrm{GEOMETRIC\_PATCH\_UNAVAILABLE}\) 不等于“该 channel 的 residual gas fresh-empty”，也不等于零质量。它是几何构造器未能认证一个正体积 patch 的独立 typed status。

---

## 9. PG-3D 门禁账本

| 命题 | 状态 | 范围 |
|---|---|---|
| CCE-271 对 patch 的输入要求 | PASS_INHERITED | Borel 且直径 \(<\epsilon\)，不要求盒形 |
| germ-only fixed-scale uniqueness | NO-GO | 引理 2.1 证明抽象 germ 不足 |
| germ + source-cell/chart carrier | DEFINED | D15 regular source-cell stratum |
| 有理紧盒 canonical selector | PASS_CONDITIONAL | 非空开 semialgebraic source-cell |
| Borel 与唯一性 | PASS_CONDITIONAL | 定理 4.1 |
| 严格直径界 | PASS_CONDITIONAL | \(\operatorname{diam}A_i<\epsilon\) |
| D12 quotient fibre invariance | PASS_CONDITIONAL | quotient 保留完整 geometry carrier |
| T/P patch equality | PASS_SCOPED | 同一共同 parent chart/source cell |
| CCE-271 owner-incidence compatibility | PASS_CONDITIONAL | 已 materialize finite subfrontier |
| forbidden-set / posterior update compatibility | PASS_INHERITED | 使用同一 (6.3) 与共同分母 |
| 全部 W histories / M-bases / restart slabs 的 source-cell materialization | OPEN | 不宣称 all-frontier |
| 非正则 strata 与零内部 cell 的 patch existence | OPEN / RESIDUAL | 不删残差 |
| whole-B / all-frontier / UCL / general PG-3 | OPEN | 不升级 |

---

## 10. 结论与下一道门

PG-3D 的结构性结论是：

\[
\boxed{
\text{共同 parent source state}
\to
\text{source-cell germ}
\to
\text{chart-carried regular cell}
\to
\text{first admissible rational compact box}
\to
\text{CCE-271 joint owner-incidence kernel}.
}
\tag{10.1}
\]

这里没有新的随机几何字段。规范性由固定的 source chart 与可数基选择规则给出；Borel 性由 regular source-cell 的有限严格符号约束给出；T/P 自然性来自两支在 patch stage 之前共享同一 parent geometry；递归兼容来自先更新共同 source state、再执行同一 selector。

**但不能把 PG-3D 误读为“每个历史 source cell 已经有正体积 patch”。** 本轮证明的是：只要一个已登记 regular source-cell slice 有非空三维内部，就能从它规范地选出唯一的 admissible compact patch；否则进入显式 residual。下一道门应是 **PG-3E — All-Cell Regular/Residual Geometric Exhaustion**：把 W-family 的全部 registered regular cells 与 nonregular/residual cells 按互斥 Borel partition 接入同一 selector，证明每个 source point 要么生成唯一 patch，要么进入保质量的 typed geometric residual，并在同一个 \(D_3(Y)\) 下完成总账本。此步骤完成前，all-frontier、whole-B 与 UCL 继续 OPEN。
