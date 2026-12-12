# UGS-001D11 — 内生 Paired-Frontier Generation Law 与分支自然性定理

**日期：** 2026-11-27  
**分支：** research/cce-088-first-connector-bridge  
**归档位置：** CCE test/UGS-001D11_Endogenous_Paired_Frontier_Generation_Law_and_Branch_Naturality_2026-11-27.md  
**研究对象：** 从 parent source state 到 successor frontier patch family 的内生生成律  
**共同源约束：** \(\nu_3^Y=\nu_2^YQ^Y_{3|1,2}\)，\(D_3(Y)=D_{W2}^{(3)}(Y)\)  
**执行纪律：** 只继承已登记定理与 D9/D10 结果；不重算 D4/D5 几何、105-owner census、payload、hash 或 occurrence；不调用 runner/Actions；不修改 HCWS/SCG 理论文件。

---

## 0. 结论先行

本轮对 A7-ATLAS-2D/2E/2F/2G、UGS-001/A/B/C、CCE-255/271/280、A0-MIG W2 全分母生成迁移，以及 D9/D10 的既有结果作了结构对齐。

**核心结论不是“已无条件证明所有 frontier patch 都由 parent state 唯一生成”。** 更准确的结论是：

1. 仓库中已经存在一个可严格复用的统一有限深度自观察—生成机制：
   \[
   \mathsf X_n
   \xrightarrow{\mathcal O_n}
   \mathsf V_n
   \xrightarrow{Q_n}
   \mathsf Z_n
   \xrightarrow{\mathcal G_n}
   \mathsf X_{n+1},
   \]
   其中候选源核、first-root/C-O 转导、ordered-birth 扩张、owner-incidence 联合前沿核和 residual-spine 更新均为同一 typed state system 的组成部分。
2. A7-ATLAS-2E 已证明任意有限代 ordered physical source marks 的 Borel 坐标扩张、单位 Jacobian 与条件核 intertwining（在共同 parent-dependent residual law 假设下）；A7-ATLAS-2F/2G 与 UGS-001A/C 已给出条件性有限深度生成与自然性定理。
3. CCE-271/280 已给出有限 frontier 的 joint owner-incidence source kernel 与 stochastic transducer schema；但它们把候选 patch family \(A_i(s)\) 作为 parent-state 上的 Borel 输入，并未证明这个 patch family 本身由一个统一的 parent-to-patch 算子唯一产生。
4. D9/D10 在 W2 registered semantic frontier 上分别验证了共同 birth-source anchor 与共同 \((c,h)\) 参数，故是该生成律的一个真实结构实例，而不是生成律本身。
5. 因而，当前真正的最小理论缺口已经缩小为一个清楚的结构引理：**证明 frontier patch assignment 对 parent-state factorizes，且对 T/P branch projection equivariant。** 不需要补更多点、receipt 或 occurrence。

本报告给出这一缺口的精确定义，并证明一条可直接并入 UGS-001C/A7-2F 的条件性 paired-frontier generation theorem。状态为：

\[
\boxed{\texttt{THEOREM\_SCHEMA\_PROVED\_UNDER\_PG1\text{--}PG5}}
\]

W2 D9/D10 实例为 \(\texttt{PASS\_LOCAL}\)；将 PG1–PG5 提升到全部合法 parent states / all successor frontiers，仍为 \(\texttt{OPEN}\)。

---

## 1. 已有定理来源：它们分别已经解决了什么

### 1.1 CCE-255：source-ID 与 first-root 的确定性历史转导

CCE-255 在其固定 source slice 上把 source-ID、约束、候选根、first-root chronology 与 C/O 更新组织成 Borel history generator。其作用是：
- 给定完整 parent state 与 primitive marks，按确定规则生成 decorated history；
- 在 regular selector domain 上执行唯一 first-root；
- 对 tie、grazing、pointer mismatch、未注册分支等保留 typed residual。

它提供的是**事件/历史转导器**，不是独立概率核，也没有单独定义空间 frontier patch 的中心偏移与半宽。

### 1.2 CCE-244 与 A7-ATLAS-2E：ordered-birth extension tower

对每一代新增物理 mark \(z_j=(x_j,v_j)\)，W2 使用 parent-relative offset
\[
\ell_j=x_j-x_{j-1}.
\]
在共同 physical support 上，有限代坐标桥为 Borel 双射，birth-block Jacobian 为 \(+1\)。若每一步均来自同一 parent-dependent grand-canonical residual conditional law，则
\[
(\Phi^{(n)})_*\nu_E^{(n),Y}=\nu_W^{(n),Y},
\qquad
\frac{d(\Phi^{(n)}_*\nu_E^{(n),Y})}{d\nu_W^{(n),Y}}=1.
\]
每代真实条件 partition ratio 逐步相乘为
\[
\prod_{j=1}^{n}R_j=\frac{Z_\epsilon(F_n)}{Z_\epsilon(F_0)}.
\]
该结论是任意有限代的**源坐标/条件核自然性**，不是无限代极限，也不是 patch 参数生成定理。

### 1.3 CCE-271/280：joint frontier 与 owner-incidence 联合核

CCE-271 对有限 channel set \(I(s)\) 与候选 Borel patches \(A_i(s)\) 建立 partial-set-partition incidence atoms。一个 fresh owner 可以同时落入多个 channel；这种共享由一个 owner tuple 的联合推前表示，而不是独立 channel kernels 的乘积。所有 atoms 共用同一 residual source denominator。

CCE-280 将其接到 Borel decorated-history transducer，形成有限前沿 stochastic kernel。它明确要求 parent-position 与 patch maps Borel、完整 successor row 包含 no-birth/terminal/restart/residual，并且每个 fresh owner 只积分一次。

**关键逻辑边界：** CCE-271/280 的输入是 \(s\mapsto(A_i(s))_{i\in I(s)}\)。它们证明“给定候选 patch family，如何联合分解并生成 owner-incidence outcome”；没有证明“为什么这个 patch family 必须由上层 parent state 按某个唯一规则产生”。本轮的 PG 引理正是补这个接口，不改写 CCE-271/280 的原定理。

### 1.4 A7-ATLAS-2F/2G 与 UGS-001A/C：统一递归生成机制

A7-ATLAS-2F 将有限深度历史生成组织为 G1–G5：共同 source identity、owner/pointer successor、实际条件核、typed-history transducer 完备性与自然交换。A7-ATLAS-2G 再把 A0–A8 组织为同一共同承载源历史系统，active history 与 residual spine 共同组成完整状态。

UGS-001A/C 已把这些模块明确组合为
\[
\mathcal G_n
=
\mathcal R_n\circ\mathcal T_n\circ\mathcal E_n\circ\mathcal S_n,
\qquad
K_n(x,B)=\int \mathbf1_B(\mathcal G_n(x,z))\,Q_n(x,dz).
\]
这里 \(\mathcal S_n\) 负责候选选择与联合前沿，\(\mathcal E_n\) 负责 ordered-birth source extension，\(\mathcal T_n\) 负责 first-root/C-O/pointer/chronology，\(\mathcal R_n\) 负责 residual/terminal/defect 的完整类型化更新。

这些定理已经给出统一的**状态生成核**。但 \(\mathcal G_n\) 的定义中尚未独立抽出一个几何子算子，明确把 parent source state 映射为 frontier patch 的 \((a,c,h,\mathcal A)\)。因此不能仅凭现有统一生成核的存在，就声称所需的空间 patch 参数唯一性已经自动成立。

---

## 2. 定义：parent-state-to-patch generation operator

固定一个 admissible source context \(c\) 与有限深度 \(n\)。设：
- \(\mathsf X_n^c\)：完整 parent source-state 的标准 Borel 空间，包含 source-ID、primitive owner genealogy、当前 C/O state、physical pointers/segments、chronology、active frontier 与 residual spine；
- \(\mathsf I_n(x)\)：由状态 \(x\) 内生确定的有限 successor-channel index set；
- \(\mathsf P\)：规范化 patch parameter space。

对轴平行盒型 patch，取
\[
\mathsf P=\mathbb R^3\times\mathbb R^3\times(0,\infty)^3,
\]
元素写作 \((a,c,h)\)，并定义规范解码
\[
\operatorname{Box}_\epsilon(a,c,h)
=
a+\epsilon\bigl(c+[-h,h]\bigr).
\]

一个 parent-state patch generator 是 Borel map
\[
\boxed{
\mathfrak G_n^c:
\mathsf X_n^c
\longrightarrow
\bigsqcup_{I\ {\rm finite}}\mathsf P^{I}
}
\]
满足
\[
\mathfrak G_n^c(x)
=
\bigl((a_i(x),c_i(x),h_i(x))\bigr)_{i\in\mathsf I_n(x)},
\]
并诱导
\[
A_i(x)=\operatorname{Box}_\epsilon(a_i(x),c_i(x),h_i(x)).
\]

这里 \(a_i,c_i,h_i\) 必须是完整 parent state 的可测函数；不允许在 T/P 两支分别拟合，也不允许把某个已登记点上的数值常量直接当作所有 parent states 的定义。

对于 birth-source anchored patch，anchor 必须通过 source projection
\[
\alpha_n:\mathsf X_n^c\to\mathsf A_n^c
\]
读取 primitive birth-source coordinate，而不能读取 branch-local post-collision dynamic position。若某一 channel 的 anchor 应由第 \(j\) 个 primitive owner 决定，则 \(\alpha_n\) 只读取该 owner 的 source mark。

---

## 3. PG 条件：从统一生成系统导出 paired-frontier law 的最小假设

在同一共同 source domain \(S_n\subseteq\mathsf X_n^c\) 上，要求以下五项。

### PG1 — Parent-state sufficiency

所有决定 patch 的信息都包含在完整 parent state \(x\) 中：
\[
(a_i,c_i,h_i)=\Psi_i(x).
\]
特别地，\(\Psi_i\) 不暗中依赖未纳入 \(x\) 的 branch-local event-time、碰撞后速度或外部参数。若 residual field 会影响 patch，则该 field 必须已纳入 residual spine / observation context。

### PG2 — Source-anchor inheritance

对 paired channels \(i_T,i_P\)，存在同一个 primitive parent owner \(o_p(x)\) 与 source-anchor projection \(\alpha_n\)，使
\[
a_T(x)=a_P(x)=\alpha_n(x).
\]
该等式是 source mark 的投影恒等式，不是动态碰撞位置恒等式。

### PG3 — Branch factorization / naturality

令
\[
\pi_T:\mathsf X_n^{T}\to\mathsf S_n,\qquad
\pi_P:\mathsf X_n^{P}\to\mathsf S_n
\]
为 T/P branch states 到共同 parent source state 的 source-preserving projections。要求 branch-local patch maps factor through同一个 parent generator：
\[
\boxed{
\mathfrak G_{n,T}
=
\mathfrak G_n\circ\pi_T,\qquad
\mathfrak G_{n,P}
=
\mathfrak G_n\circ\pi_P.
}
\]
在 paired parent domain 上，若 \(\pi_T(x_T)=\pi_P(x_P)=s\)，则
\[
\mathfrak G_{n,T}(x_T)
=
\mathfrak G_n(s)
=
\mathfrak G_{n,P}(x_P).
\]
这就是所需交换图的严格内容。非平凡义务是证明 branch patch map 经共同 parent projection 因子化；不是把等式写成定义。

### PG4 — Canonical parameterization and uniqueness

patch representation 必须规范。对固定 anchor \(a\) 的非退化轴平行盒，令 \(L\) 为 patch 的闭包，则
\[
m(L)=\frac{\inf L+\sup L}{2},\qquad
r(L)=\frac{\sup L-\inf L}{2}
\]
逐坐标唯一确定盒中心与半宽。因此
\[
c=\frac{m(L)-a}{\epsilon},\qquad
h=\frac{r(L)}{\epsilon}
\]
唯一。若使用其他 patch shape class，必须先给出等价的 canonical decoder；否则 \((c,h)\) 的“唯一性”没有数学意义。

### PG5 — Recursive compatibility

若 \(\mathcal U_n\) 是统一完整状态更新，则下一代 patch generator 必须满足同一规则的递归兼容：
\[
\boxed{
\mathfrak G_{n+1}(\mathcal U_n(x,z))
=
\widehat{\mathfrak G}_n(x,z),
}
\]
其中右侧由更新后的 parent source state、fresh owner slot 与既有 generation rule 计算，而不是另行指定一套 branch-specific patch constants。并且 restriction 到旧前缀时应满足
\[
\operatorname{Res}_{n}^{n+1}\circ\mathfrak G_{n+1}
=
\mathfrak G_n\circ\operatorname{Res}_{n}^{n+1}
\]
对仍存在的旧 frontier channels 成立。新生 channel 只在对应 fresh owner slot 生成时加入。

---

## 4. 定理 UGS-PG（内生 paired-frontier generation theorem）

**定理。** 固定 source context \(c\)、有限深度 \(n\) 与共同 parent source domain \(S_n\)。假设：

1. \(\mathsf X_n^c\)、channel-index bundle 与 patch parameter bundle 均为标准 Borel；
2. PG1–PG4 成立；
3. CCE-271 的有限-frontier owner-incidence hypotheses 成立：\(I(s)\) 有限、\(A_i(s)\) Borel、\(\operatorname{diam}A_i(s)<\epsilon\)，共同 residual grand-canonical partition functions 正且有限；
4. CCE-255/280 的 first-root/C-O/typed-history transducer 在声明的 regular domain 上 Borel，所有未解析情形进入互斥 typed residual；
5. 生成核使用同一个实际 parent-dependent source law 与同一个完整分母，不对 T/P branch 或 channel 单独重归一化；
6. PG5 在所考察的有限递归深度内成立。

则：

**(a) 存在唯一 parent-generated patch family。**  
\(\mathfrak G_n(s)\) 对每个 \(s\in S_n\) 唯一决定全部指定 successor channels 的 \((a_i,c_i,h_i,A_i)\)。

**(b) Paired branch naturality。**  
对任何共享同一 parent source \(s\) 的 T/P branch projections，
\[
\boxed{
\mathfrak G_{n,T}(s)=\mathfrak G_{n,P}(s)=\mathfrak G_n(s).
}
\]
因此
\[
a_T=a_P,\quad c_T=c_P,\quad h_T=h_P,
\qquad
\boxed{A_T(s)=A_P(s).}
\]

**(c) Joint owner-incidence kernel compatibility。**  
将 \(A_i(s)\) 送入 CCE-271 的 partial-set-partition disintegration 后，所有 shared-owner channels 作为一个 joint owner-incidence atom 处理；同一个 primitive owner 只进行一次源积分，多个 branch occurrences 是同一 owner 的联合推前。

**(d) Borel stochastic successor generation。**  
与 CCE-280 的 decorated transducer 复合后，得到标准 Borel successor kernel
\[
K_n(s,B)=\int
\mathbf1_B\!\left(
\mathcal R_n\circ\mathcal T_n\circ\mathcal E_n
\circ\mathcal S_n(s,z)
\right)
Q_n(s,dz),
\]
其输出包含 active successor 与全部 typed residual/terminal destinations。

**(e) 有限深度递归稳定。**  
若 PG5 对 \(k=n,\ldots,N-1\) 成立，且每代使用真实 parent-dependent conditional kernel，则由标准 Borel kernel composition，\(\mathfrak G_n,\ldots,\mathfrak G_N\) 组成一致的有限深度生成塔；前缀 restriction 与 generation 交换，primitive owner 每代只在首次 fresh insertion 处计费一次。

**证明。**

由 PG1 与 Borel 假设，parent-to-patch parameter map 是可测的。PG2 固定共同 source anchor。PG3 表明 T/P 两支的 patch maps 都经同一个共同 parent projection 因子化，故对相同 parent source \(s\)，二者输出同一个参数 bundle。PG4 保证该参数 bundle不是一种任意表示：给定 canonical patch set 与 anchor 后，中心偏移和半宽唯一，故 \(c_T=c_P\)、\(h_T=h_P\)，进而 affine patch 集合逐点相等。

将这组 Borel patch maps 作为 CCE-271 的输入，定理 3.1 的 partial-set-partition source disintegration 给出互斥 joint owner-incidence atoms；定理 4.1 给出共同标准 Borel source probability kernel。由于 T/P 是共同 parent source 的 projections，shared owner 在 joint atom 中只出现一次；不能把两个 branch occurrences 改写为两份 source integrations。

再与 CCE-255/280 的 Borel selector/transducer 及 residual totalizer 复合，得到 (d) 的 Markov kernel。PG5 给出代际 restriction square；真实条件核 intertwining 与标准 Borel kernel composition 给出前缀测度一致性。owner-once 来自 fresh ordered source slots，而不是 occurrence 数量。证毕。

**注意：** 该定理是 PG1–PG5 与 CCE-271/280 条件下的结构定理，不是对所有 CCE source contexts 的无条件存在性定理。它把“需要证明的数学义务”精确化，不通过 D4 个例子替代 PG1–PG5。

---

## 5. 用户所给交换图的严格形式

令 \(\mathsf S_n\) 是共同 parent source space，\(\mathsf P_n\) 是 parent-generated patch family space，\(\mathsf F_n^{T/P}\) 是 paired branch frontier space。设 \(j_T,j_P\) 是 branch projections，\(\rho_T,\rho_P\) 是把 parent-generated patch family复制/投影到对应 frontier 的映射。

自然性要求下图交换：

\[
\begin{CD}
\mathsf S_n @>{\mathfrak G_n}>> \mathsf P_n\\
@V{\mathrm{id}}VV @VV{(\rho_T,\rho_P)}V\\
\mathsf S_n @>{(\mathfrak G_{n,T},\mathfrak G_{n,P})}>> \mathsf F_n^{T/P}.
\end{CD}
\]

即
\[
(\mathfrak G_{n,T},\mathfrak G_{n,P})
=(\rho_T,\rho_P)\circ\mathfrak G_n.
\]
对于两个对应 channel 的相同 patch realization，进一步得到
\[
A_T(s)=A_P(s).
\]

这比“两个 patch 参数恰好相等”更强：它说明 equality 是共同 parent generator 的自然结果，且可以沿着 source-preserving branch projections 传递。**真正需要证明的是 factorization/naturality，而不是再次计算 \(A_T,A_P\)。**

---

## 6. W2/D9/D10 的现有实例化：已验证部分与未升级部分

### 6.1 已验证的结构输入

D9 已给出共同 source-anchor projection：
\[
a_T(s)=a_P(s)=x_{d_2}^0(s).
\]
该 anchor 只读取同一个 \(d_2\) primitive birth-source coordinate；不等同于 T/P 不同碰撞时刻的动态位置相等。

D10 已在 registered W2 semantic paired frontier 上给出：
\[
c_T=c_P=(1,1/10,0),
\qquad
h_T=h_P=(10^{-4},10^{-4},10^{-4}),
\]
\[
A_T(s)=A_P(s)
=x_{d_2}^0(s)+
\epsilon\left((1,1/10,0)+[-10^{-4},10^{-4}]^3\right).
\]
这为 PG2 与 PG4 提供了一个已验证的 W2 semantic instance。

A7-ATLAS-2D 进一步给出三代共同物理 source extension 的交换方块；A7-ATLAS-2E 把 source-coordinate/kernel naturality 提升到任意有限 birth depth（条件性）。这说明同一个 parent-relative source extension 机制可以跨有限代递归。

### 6.2 尚未由 D9/D10 或 A7-2D/2E 自动证明的部分

- D9/D10 的共同 anchor 与共同参数只在已登记 W2 semantic paired frontier 上 PASS_LOCAL；
- A7-2D/2E 的自然性对象是物理 birth marks、坐标图与条件源核，不是任意空间 candidate patch 的中心/半宽；
- CCE-271/280 接受 Borel \(A_i(s)\)，但没有从 \((\text{source state},\text{event type},\text{generation rule})\) 推导 \(A_i(s)\) 的唯一公式；
- A7-2F 的 G4/G5 规定 typed-history transducer 与 commutativity obligations，但其本身也没有替代 PG3 的 parent-to-patch factorization；
- A7-2G/UCL 仍要求同一共同 carrier、完整目的地行、共同分母与跨代交换，且总锁当前 OPEN。

因此本轮不能把 UGS-PG 宣告为 all-parent PASS。准确状态是：**定理形式与证明已闭合；其关键 PG 假设在 W2 registered semantic pair 上有局部实例，但一般 parent-state patch generator 仍待证明。**

---

## 7. 当前最小剩余命题：PG-3 Factorization Lemma

不再将任务拆成 occurrence/receipt 补录。下一项纯数学命题应为：

> **PG-3（共同父态因子化引理）：** 对任意 admissible paired parent state \((x_T,x_P)\)，若两支来自同一 primitive source tuple，具有相同的 ordered parent owner、同一 event type \(\tau\) 与同一 generation rule \(\Gamma\)，则 branch-local patch assignments 满足
> \[
> \mathfrak G_T(x_T,\tau,\Gamma)
> =\mathfrak G_P(x_P,\tau,\Gamma)
> =\mathfrak G(\pi(x_T),\tau,\Gamma).
> \]
> 其中 \(\pi(x_T)=\pi(x_P)\) 是共同 parent source projection。该等式须由 generation rule 对 branch projection 的不变性推出，而不能以两个分支已经登记相同参数作为证明。

一个足够的抽象充分条件是：
\[
\mathfrak G_\sigma
=
\Gamma_{\rm patch}\circ
\bigl(\alpha_{\rm source},\tau,\Gamma\bigr),
\qquad \sigma\in\{T,P\},
\]
其中 \(\alpha_{\rm source}\) 是 branch-invariant primitive source projection，\(\Gamma_{\rm patch}\) 是单一 Borel patch constructor。若这条 factorization 成立，则 PG2/PG3 直接成立；若不成立，必须指出 generation rule 中哪一个 branch-sensitive input 真正影响 patch。

此引理是当前结构缺口的最小形式。它不要求逐个 source point 补 receipt，也不要求把所有未解析动力学事件强行变成 active history。

---

## 8. 证明状态总表

| 数学义务 | 当前状态 | 可继承来源 |
|---|---|---|
| 全源 W2 history-or-residual Borel totalizer | PASS（固定 W2 三代源域） | XB03J/K、A0-MIG |
| first-root/C-O Borel history generator | PASS（固定 source slices / 声明 regular domains） | CCE-255、CCE-294、XB03D |
| 任意有限 ordered-birth source extension | PASS_CONDITIONAL | A7-ATLAS-2E、CCE-244 |
| 三代共同 source naturality | PASS_CONDITIONAL | A7-ATLAS-2D |
| finite-frontier owner-incidence joint kernel | PASS_CONDITIONAL / scoped PASS | CCE-271 |
| finite-frontier stochastic transducer | THEOREM_UNDER_A1_A6 | CCE-280 |
| unified typed-state composite generator | ESTABLISHED AS CONDITIONAL STRUCTURAL THEOREM | UGS-001A/C、A7-2F |
| A0–A8 residual-preserving finite-depth theorem | CONDITIONAL THEOREM FORMALIZED | A7-2G；UCL OPEN |
| W2 T/P common birth-source anchor | PASS | D9 |
| W2 semantic T/P common patch parameters | PASS_LOCAL | D10 |
| general parent-state-to-patch Borel map | OPEN | PG1/PG4 must be instantiated beyond W2 semantic pair |
| branch factorization/naturality of patch map | OPEN — central remaining lemma | PG3 |
| arbitrary finite-depth patch recursion PG5 | OPEN beyond conditional theorem schema | A7-2E/2F/2G |
| all-parent/all-frontier/whole-B promotion | OPEN | A0–A8/UCL coverage gates |
| infinite-depth projective limit / exact fractality | OPEN | requires additional projective-limit/coherence/geometry hypotheses |

---

## 9. 最终裁决

本轮找到的不是一个新的 D4 数值结论，而是现有数学成果中真正可拼接的生成定理来源：

- CCE-255：确定性 first-root/C-O history transducer；
- CCE-244/A7-ATLAS-2E：ordered-birth source extension tower；
- CCE-271/280：joint frontier owner-incidence kernel 与 stochastic transducer；
- A7-ATLAS-2F/2G、UGS-001A/C：同一 typed state 上的有限深度自观察—生成与 residual-preserving naturality；
- D9/D10：共同 birth-source anchor 与共同 semantic patch 参数的 W2 局部实例。

由此，UGS-PG 的条件性有限深度定理及其证明已经明确。**还没有被现有命题自动证明的唯一关键点，是 patch family 本身对共同 parent source state 的因子化与 branch naturality。**

下一步应只证明 PG-3（共同父态因子化引理），并随后检查 PG5 的代际兼容；不应退回 occurrence、native ID、receipt 或点态几何补录。所有源测度继续使用
\[
\nu_3^Y=\nu_2^YQ^Y_{3|1,2},
\qquad D_3(Y)=D_{W2}^{(3)}(Y),
\]
所有未解析分支继续保留在共同源空间的 typed residual 中。

\[
\boxed{
\texttt{UGS\text{-}PG: CONDITIONAL\_THEOREM\_PROVED;}
\quad
\texttt{W2\_PAIR: PASS\_LOCAL;}
\quad
\texttt{PG3\_GENERAL: OPEN;}
\quad
\texttt{UCL: OPEN}.
}
\]
