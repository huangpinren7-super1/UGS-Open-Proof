# UGS-001D13 — PG-3A：从内生生成机制推导共同源商充分性

**日期：** 2026-11-27  
**分支：** \`research/cce-088-first-connector-bridge\`  
**写入范围：** 仅 \`CCE test/\`；不修改 HCWS/SCG 理论文件  
**研究目标：** 检验 A0–A8、CCE-255/294、CCE-271/280 与 UGS 统一 source-state 更新，是否已经蕴含
\[
\operatorname{Dep}(\Gamma_{\rm patch})
\subseteq\{\alpha_{\rm src},\tau,\Gamma\}.
\]
**执行纪律：** 不重算 D4/D5、D9/D10，不补 occurrence/receipt，不调用 runner/Actions；只使用已登记理论命题与其逻辑后果。

---

## 0. 本轮裁决

本轮完成了对实际生成机制的结构审计。结论是：

\[
\boxed{\texttt{PG-3A FROM CURRENT A0--A8/CCE GENERATOR: NOT DERIVABLE}}
\]

这不是说现有生成机制不确定，也不是说 W2 的 paired patch 不成立。准确结论是：

1. **现有系统已定义 source/history/owner/occurrence 的内生生成器**：它从完整 parent state、primitive marks 和条件源核生成 first-root、C/O 更新、decorated history、owner incidence、ordered-birth extension 与 residual-preserving successor。
2. **现有系统尚未定义一个独立的 parent-source-to-patch 几何生成子算子**，即没有从共同源商直接输出 \((a,c,h,\mathcal A)\) 的普遍规则。
3. CCE-271/280 把 \(A_i(s)\) 当作 Borel candidate patch 输入；CCE-280 更明确把 geometry identification 标为可选模块，而不是 W-history 的生成公理。因此不能从它们反推 patch 的中心偏移和半宽。
4. CCE-255 的 first-root grammar 确定地生成 geometry occurrences 和 T/P action slots，但 occurrence geometry 不等于 successor frontier patch geometry；其 geometry key 还保留 incoming-root branch 与 segment lineage。
5. A7-2G/UGS-001A/C 的统一 source-state update 保留完整几何、branch、owner、pointer 和 residual 信息，但“完整状态可测更新”并不推出 patch map 对共同 source quotient 的纤维不变性。
6. 因此 PG-3A 的最小正确修复不是再加外部 producer、receipt 或局部常数，而是在内生生成算子内部明确增加一个 **parent-source geometric patch constructor**。该构造器属于系统自身的数学生成规则。

本轮证明了一个条件性结论：**一旦把这个最小几何构造器定义为共同源商上的 Borel map，并要求 source-state update 与它交换，则 PG-3、参数唯一性和有限深度递归自然性由 D12 因子化判据及标准 Borel 复合直接推出。** 但新增构造器的具体几何公式/存在性仍是新数学义务，不能标为既有 A0–A8 定理的推论。

---

## 1. 原始生成机制审计：它实际生成什么

### 1.1 A7-ATLAS-2G：完整 source-state 与 residual spine

A7-ATLAS-2G 的完整状态为
\[
\mathsf X_n=
(\mathsf H_n^{\rm act},
 \mathsf R_n^{\rm spine},
 \mathsf T_n^{\rm tag},
 \mathsf K_n^{\rm cont}).
\]
其中 active history、residual spine、typed tags 与 continuation kernel 同属一个标准 Borel 状态。其 residual record 保留 source context、owner genealogy、T/P branch、segment/pointer、C/O、root chronology、restart/slab 与 continuation law。

其统一更新允许 dormant residual 转入 active history、继续作为 residual，或进入明确 terminal/excluded destination；不允许无声删除 source identity 或历史信息。

**对 PG-3A 的意义：** 这给出了一个足够丰富的内生 parent state，可以承载未来 patch constructor 所需的 source context 与 lineage。它并未指定一个映射
\[
\mathsf X_n/\!\sim_{\rm branch}
\longrightarrow
(a,c,h,\mathcal A).
\]
完整状态中“有几何字段”不等于“存在一个只读取共同源字段的规范几何构造器”。

### 1.2 UGS-001A/C：统一生成核的组成

现有统一生成结构可写为
\[
\mathsf X_n
\xrightarrow{\mathcal O_n}
\mathsf V_n
\xrightarrow{Q_n}
\mathsf Z_n
\xrightarrow{\mathcal G_n}
\mathsf X_{n+1},
\]
并在 UGS-001A 中整理为
\[
\mathcal G_n=
\mathcal R_n\circ\mathcal T_n\circ
\mathcal E_n\circ\mathcal S_n.
\]
这里分别承担候选/联合前沿、ordered-birth source extension、first-root/C-O/pointer/chronology 转导、residual/terminal/defect 完整更新。

UGS-001C 的关键要求是：真实条件源律所需的完整上下文必须进入 observation；若 residual 字段改变下一代条件分布，就必须由观察或明确内部坐标携带。它保证的是**状态和条件核信息充分性**，不是 patch 几何参数对共同源商的因子化。

审计结果：上述四个生成阶段中，没有一个已被定义为
\[
\Gamma_{\rm patch}:
(\alpha_{\rm src},\tau,\Gamma)
\mapsto(a,c,h,\mathcal A).
\]
故不能仅凭 \(\mathcal G_n\) 存在而推得目标依赖集包含关系。

### 1.3 CCE-255：first-root geometry occurrence 不是 frontier patch

CCE-255 的 occurrence 为
\[
\omega=(\text{geometry ID},\text{geometry key},\text{root data},
\text{label pair},\text{T/P action slots},
\text{task class},\text{physical class},\text{owner}).
\]
geometry key 依赖 diagram/slab、unordered pair of canonical physical-line pointers 与 incoming-root branch。T/P 只有在 geometry key、time/normal 与 affine-line pointer consistency 匹配时才 quotient 为一个 geometry occurrence；各自 C/O action slots 仍保留。不同 segment lineage 即使标签相同，也可能是不同 occurrence。

CCE-255 的 Borel 性证明说明：在固定 source context、有限 labels/slab 与声明 regular domain 上，root predicates、有限 first-root selector 和 C/O updates 产生 Borel decorated history。它证明的是
\[
(\text{parent state},\text{primitive marks})
\mapsto
\text{decorated first-root history},
\]
不是
\[
(\text{common parent source},\tau,\Gamma)
\mapsto
\text{successor patch geometry}.
\]

尤其不能把 occurrence 的 geometry ID/key 当成 patch center/half-width 的构造器：二者对象类型、几何含义和生成时序均不同。若 patch 规则读取 occurrence 的 incoming-root branch、branch action slot 或 branch-local segment，便可能违反共同源商充分性；现有 CCE-255 没有证明这些字段对 patch 生成无影响。

### 1.4 CCE-271：candidate patch 是输入，不是输出

CCE-271 的假设明确包含：每个 channel 的 Borel candidate patch \(A_i(s)\)，本轮默认可取 \(L_\epsilon\) 的平移，但定理只要求 Borel 且 \(\operatorname{diam}(A_i)<\epsilon\)。后续 incidence set
\[
J_b(s)=\{i:x_b\in A_i(s)\}
\]
及 partial-set-partition disintegration 都以这些 \(A_i(s)\) 为已给定对象。

它证明的是：**给定 candidate patch family 后，如何在同一个 grand-canonical source denominator 下联合分解全部 owner-incidence patterns。** 它不证明 \(A_i(s)\) 如何由 parent source state 产生，更不证明 \(c,h\) 是共同源变量的函数。

### 1.5 CCE-280：最直接的否定性证据

CCE-280 明确区分：
- owner-before-branches 与 joint frontier before channel products；
- source/history stochastic transducer；
- geometry identification module。

其结构原则将 geometry identification 标为可选模块，而非 W-history 的生成公理。它还指出 G18 是固定 W2.w2 source box 的识别图，只能在该固定 source box 上使用，不能作为所有 W-history 的构造前提。

因此 CCE-280 的定理可以在给定 candidate patches 后生成完整 stochastic successor row，但没有把这些 patches 作为统一 generator 的内生输出。该点直接阻断了从 CCE-280 到 PG-3A 的无条件推导。

### 1.6 A7-2E：source-coordinate naturality 不等于 patch-parameter naturality

A7-2E/CCE-244 的有限深度 ordered-birth extension 给出 parent-relative source coordinates、Borel coordinate bridge、单位 Jacobian 与条件源核 intertwining。其自然性对象是新增 primitive physical marks 与相应 source measures。

即使每一代 source extension 都与 T/P branch projection 交换，也只能推出 source-coordinate/kernel naturality。若没有额外定义 patch map 与 source-coordinate map 的交换方块，不能推出
\[
c_T=c_P,\qquad h_T=h_P.
\]

**审计总结：** A0–A8 现有材料给出统一历史/测度生成，但尚未给出统一的几何 patch constructor。PG-3A 的关键不是缺少 Borel 性，而是缺少一个被证明只经共同 source quotient 因子化的几何输出映射。

---

## 2. 三个问题的逐项裁决

### 问题一：\(c,h\) 能否由共同 parent source state 与事件生成类型唯一决定？

**现有理论：未证明。**

CCE-271 允许 \(A_i(s)\) 是任意满足条件的 Borel candidate patch；其中心偏移和半宽可作为该输入的参数，但没有给出从 source state 到这些参数的公式。CCE-255 固定切片中的 offset \(u=(1,1/10,0)\) 是该 source context 的既定几何输入，不是任意 source state 上的 patch-generation law。D10 的
\[
c=(1,1/10,0),\qquad h=(10^{-4},10^{-4},10^{-4})
\]
是 W2 registered semantic frontier 的 PASS_LOCAL 实例，不能外推为全域函数。

因此，一般 \(c,h\) 唯一性必须在新构造器中建立。若 patch set 属于规范非退化轴平行盒类，给定 anchor \(a\) 与盒 \(L\)，其参数可由
\[
m(L)=\frac{\inf L+\sup L}{2},\qquad
r(L)=\frac{\sup L-\inf L}{2},
\]
\[
c=\frac{m(L)-a}{\epsilon},\qquad
h=\frac{r(L)}{\epsilon}
\]
唯一恢复。这证明的是**表示唯一性**；并不证明 \(L\) 本身由 source state 唯一生成。

### 问题二：生成器是否完全不读取 T/P 碰撞后位置、事件时刻与 action slot？

**现有理论：未证明，而且 CCE-255 的完整状态明确携带部分此类 branch-local 信息。**

CCE-255 的 occurrence key 保留 incoming-root branch、geometry/time/normal 与 branch-specific C/O action slots。A7-2G/UGS-001A 的完整状态也允许携带 branch、chronology、segment lineage 和 continuation data。

这些字段存在于完整状态中并不意味着 patch constructor 必须读取它们；但也没有任何现有定理证明 patch constructor 不读取它们。故不能把“统一生成器确定”误写成“patch 生成对 branch-local 字段不敏感”。

PG-3A 真正要求的是一个更强的因子化事实：patch-generation stage 只接收共同 source quotient、事件类型和统一生成规则。若实际 patch 依赖 branch-local event time 或 post-collision position，则 paired common-patch law 不成立，除非这些量经数学证明可由共同 source quotient 唯一恢复；否则应改成 branch-indexed patch law。

### 问题三：下一代 source-state update 是否保留同一个 branch-invariant constructor？

**现有理论：状态更新可递归，patch constructor 的递归兼容尚未定义。**

A7-2G/UGS-001C 已经证明或条件性组织完整 source state、active/residual history、真实 continuation kernel 与有限深度 kernel composition。它保证残差不会被无声丢弃，并允许同一历史生成机制跨代继续。

但是，要得到 PG-3 的递归版本，还需要 patch constructor 与 state update 的交换关系。现有 UGS 的
\[
\mathcal G_n=\mathcal R_n\circ\mathcal T_n\circ
\mathcal E_n\circ\mathcal S_n
\]
并未包含一个已声明的 \(\mathsf{PatchGen}_n\) 子映射，因此不能说下一代已经保留“同一个 branch-invariant constructor”。

---

## 3. 最小新增内生几何生成规则

新增对象必须是统一生成器内部的数学构造，不是外部程序/receipt。

### 定义 3.1（共同源商与 patch 参数空间）

令 \(\mathsf X_n^\sqcup=\mathsf X_n^T\sqcup\mathsf X_n^P\) 为带 branch tag 的完整 parent-state 不交并。定义共同源商
\[
q_n(x_\sigma,\tau,\Gamma)
=
(\alpha_{{\rm src},n}(x_\sigma),\tau,\Gamma),
\qquad \sigma\in\{T,P\}.
\]
\(\alpha_{{\rm src},n}\) 仅含 branch-invariant 的 source context、primitive parent owner/mark、ordered owner genealogy、source-native pointers/segment lineage 中 branch-invariant 的部分，以及 generation depth。不得把 branch-local post-collision position、branch event time、action slot 伪装成共同变量。

对轴平行盒 patch，取标准 Borel 参数空间
\[
\mathsf P=\mathbb R^3\times\mathbb R^3\times(0,\infty)^3
\]
及规范解码
\[
\operatorname{Box}_\epsilon(a,c,h)
=a+\epsilon(c+[-h,h]).
\]

### 定义 3.2（内生 parent-source patch constructor）

新增一个 Borel 映射
\[
\boxed{
\mathsf{PatchGen}_n:
\mathsf S_{{\rm src},n}\times\mathsf T\times\mathsf R
\longrightarrow \mathsf P
}
\]
并定义
\[
(a,c,h)=\mathsf{PatchGen}_n(\alpha_{{\rm src},n},\tau,\Gamma),
\qquad
\mathcal A_n=
\operatorname{Box}_\epsilon(a,c,h).
\]

其数学含义是：patch 的空间位置与形状由共同 parent source state、事件生成类型和统一 generation rule 内生决定；T/P branch projection 仅把同一个输出送入各自 frontier，不参与重新计算参数。

### 公理 PG-A（共同源依赖）

对任意 \(x_T,x_P\)，若
\[
q_n(x_T,\tau,\Gamma)=q_n(x_P,\tau,\Gamma),
\]
则
\[
\mathsf{PatchGen}_{n,T}(x_T,\tau,\Gamma)
=
\mathsf{PatchGen}_{n,P}(x_P,\tau,\Gamma)
=
\mathsf{PatchGen}_n(q_n(x_T,\tau,\Gamma)).
\]
等价地，branch-local patch assignment 对 \(q_n\) 的纤维不变。由 D12 的 source-quotient factorization criterion，得到
\[
g_n=\Gamma_{{\rm patch},n}\circ q_n,
\]
从而
\[
\operatorname{Dep}(\Gamma_{{\rm patch},n})
\subseteq\{\alpha_{{\rm src},n},\tau,\Gamma\}.
\]

### 公理 PG-B（anchor inheritance）

若事件类型 \(\tau\) 指定 primitive parent owner \(o\)，则
\[
a_n=\operatorname{SourceAnchor}_n(\alpha_{{\rm src},n},o).
\]
anchor 只读取该 owner 的 primitive source mark，不读取 branch-local post-collision position。若某类 patch 不以 birth-source anchor 为中心，必须在 \(\tau\) 中声明其规范 anchor rule，而不能事后调整。

### 公理 PG-C（规范参数与 admissibility）

\(\mathsf{PatchGen}_n\) 输出满足：
- \(h_j>0\)；
- \(\operatorname{diam}(\mathcal A_n)<\epsilon\)（若后续 CCE-271 occupancy theorem 需要该条件）；
- 输出对 source quotient Borel；
- patch shape/参数编码规范且可逆。

于是固定 anchor 与 patch set 后，\(c,h\) 唯一。此唯一性不预设任何 D10 数值。

### 公理 PG-D（branch-blind generation stage）

统一生成器的阶段次序必须为
\[
\text{共同 parent source}
\to \mathsf{PatchGen}_n
\to \text{joint frontier reveal}
\to \text{primitive owner sampling}
\to \text{first-root/C-O transducer}.
\]
patch 在 T/P branch-specific collision/action 更新之前生成。若某个实现顺序必须先产生 branch-local event time 才能确定 patch，则它不满足 PG-D，除非证明该 event-time dependence 可经共同 source quotient 因子化。

### 公理 PG-E（递归交换）

令
\[
\alpha_{n+1}
=
\mathsf A_n(\alpha_n,z,\tau,\Gamma)
\]
为共同 source-state update，其中 \(z\) 是本轮 fresh primitive owner tuple。要求 \(\mathsf A_n\) branch-blind，且下一代仍使用同一构造器族：
\[
\boxed{
\mathsf{PatchGen}_{n+1}
(\mathsf A_n(\alpha_n,z,\tau,\Gamma),\tau',\Gamma')
=
\mathsf{RecPatch}
(\mathsf{PatchGen}_n(\alpha_n,\tau,\Gamma),z,\tau',\Gamma').
}
\]
右侧 \(\mathsf{RecPatch}\) 是统一、预先声明的几何递归规则；不得按 T/P branch 分别定义。对旧 channels 还要求前缀 restriction：
\[
\operatorname{Res}_n^{n+1}\circ\mathsf{PatchGen}_{n+1}
=
\mathsf{PatchGen}_n\circ\operatorname{Res}_n^{n+1}.
\]
因此新 patch 只能由更新后的共同 source state 和新 owner slot 按同一规则生成；旧 patch 在未被规则明确替换前保持前缀一致。

---

## 4. PG-3A 条件性推论：一旦新增构造器，三项问题如何闭合

**定理 4.1（PG-A–E 蕴含有限深度 PG-3）。**  
假设共同 source quotient、patch 参数空间均为标准 Borel，且 PG-A–E 成立。则：

1. 对每个有限深度 \(n\)，patch assignment 对 \(q_n\) 可测，故由 D12 的因子化判据存在共同 Borel patch map \(\Gamma_{{\rm patch},n}\)；
2. 若 T/P branch states 具有相同共同 source quotient，则两支输出完全相同的 \((a,c,h,\mathcal A)\)；
3. 规范参数化保证 \(c,h\) 唯一；
4. patch-generation stage 不读取 quotient 外的 branch-local collision position、event time 或 action slot；
5. PG-E 给出代际交换方块，故通过有限次标准 Borel map/kernel composition，PG-3 在任意声明的有限深度递归塔上保持。

**证明。** PG-A 给出 \(q_n\)-纤维不变性；标准 Borel factorization criterion（UGS-001D12 定理 2.1）给出共同 Borel factor map。PG-B 固定 anchor inheritance，PG-C 的规范解码使参数唯一。PG-D 规定生成阶段的输入边界，排除 quotient 外 branch-local 字段进入 patch map。PG-E 给出每代 constructor 与共同 source update 的交换关系；对 \(n\) 作归纳并复合标准 Borel maps/kernels，得到有限深度自然性。证毕。

**重要边界：** 定理 4.1 是新增 PG-A–E 后的推论，不是说 A0–A8 已经证明 PG-A–E。它把新增义务压缩为一个内部几何构造器及其可测性、共同源因子化和递归交换性质。

---

## 5. 与 CCE-271/280 的正确拼接

加入 \(\mathsf{PatchGen}_n\) 后，统一生成次序变为
\[
\mathsf X_n
\xrightarrow{\mathcal O_n}
(\alpha_{{\rm src},n},\tau,\Gamma)
\xrightarrow{\mathsf{PatchGen}_n}
(A_i)_{i\in I_n}
\xrightarrow{Q_n^{\rm joint}}
(z_\pi,\pi)
\xrightarrow{\mathcal T_n}
\mathsf X_{n+1}.
\]

此时：
- \(\mathsf{PatchGen}_n\) 负责从共同 parent source 产生候选 patch；
- CCE-271 负责在全部 candidate patches 上构造 joint owner-incidence partial-set-partition kernel；
- CCE-280 负责将共同 reveal 与 first-root/C-O decorated transducer 组合成完整 successor row；
- A7-2E/CCE-244 负责 ordered-birth source-coordinate extension 与条件核自然性；
- A7-2G/UGS-001C 负责 active/residual history、continuation kernel 与全目的地递归保存。

所有 incidence atoms 仍使用同一真实 source denominator；在本 W2 主线中继续固定
\[
\nu_3^Y=\nu_2^YQ^Y_{3|1,2},
\qquad
D_3(Y)=D_{W2}^{(3)}(Y).
\]
不得因加入 patch constructor 而对 T/P、channel 或 incidence atom 分别归一化，也不得将任何 residual 置零。

---

## 6. W2 D9/D10：只能作为构造器的一个实例约束

D9 已证明 W2 registered semantic pair 的共同 primitive source anchor：
\[
a_T(s)=a_P(s)=x_{d_2}^0(s).
\]
D10 已证明该 semantic frontier 上
\[
c_T=c_P=(1,1/10,0),\qquad
h_T=h_P=(10^{-4},10^{-4},10^{-4}).
\]
这些事实可用作新 \(\mathsf{PatchGen}\) 在该 source stratum 上必须满足的实例约束：
\[
\mathsf{PatchGen}_{\rm W2}( \alpha_{\rm src}^{\rm W2},\tau_{\rm W2},\Gamma_{\rm W2})
=
\left(x_{d_2}^0,(1,1/10,0),(10^{-4},10^{-4},10^{-4})\right).
\]
它们不能定义其他 source contexts、其他事件类型或其他 generation depths 的输出。

这一步是**用既有局部结果约束待构造的统一规则**，而不是用 D10 常数代替统一规则。

---

## 7. PG-3A 证明状态账本

| 义务 | 本轮裁决 | 依据 |
|---|---|---|
| A0–A8 有统一有限深度 source/history generator | PASS（条件性/已声明 source domains） | A7-2F/2G、UGS-001A/C |
| CCE-255 first-root/C-O decorated history Borel generation | PASS_SCOPED | CCE-255 |
| CCE-271 joint owner-incidence kernel given candidate patches | PASS_SCOPED | CCE-271 |
| CCE-280 source-owner stochastic transducer given candidate patches | THEOREM_UNDER_A1–A7 | CCE-280 |
| 现有 CCE generator 已定义 parent-source-to-patch constructor | **NOT FOUND / NOT ESTABLISHED** | CCE-271/280 的 candidate-patch input; CCE-280 geometry module optional |
| \(c,h\) 一般由共同 source state 唯一决定 | OPEN | 无通用 PatchGen |
| patch stage 不读取 branch-local event time/position/action slot | OPEN | 无 patch-stage dependency theorem |
| source-state update 保留同一个 branch-invariant PatchGen | OPEN | 无 PG-E constructor commutation law |
| D9 common source anchor | PASS（W2 registered semantic pair） | UGS-001D9 |
| D10 common \((c,h)\) and patch equality | PASS_LOCAL（W2 semantic frontier） | UGS-001D10 |
| PG-3 factorization criterion | PROVED | UGS-001D12 |
| PG-3 general / all-frontier / whole-B | OPEN | 仍需 PG-A–E 的一般构造与覆盖 |

---

## 8. 最小下一步：PG-3B，而不是回头补点

PG-3A 的结构审计已经完成。下一步应把新增对象从抽象接口推进到真正的几何公式：

**PG-3B — Construct the Parent-Source Geometric Patch Rule.**

只做三项：

1. 从 A0–A8 的共同 source state 中确定哪些 branch-invariant primitive coordinates/owner genealogy 可以作为几何输入；明确排除 event-time、post-collision position、action slot。
2. 对每一类事件生成类型 \(\tau\)，给出 \(\mathsf{PatchGen}(\alpha_{\rm src},\tau,\Gamma)\) 的规范几何定义（中心/偏移/半宽/形状），并证明 Borel、admissible、canonical；不能从 D10 数值外推。
3. 证明 source-state update 与该规则的 PG-E 交换关系。若现有 primitive geometry 不能唯一确定 patch，则应证明不可能性并最小化新增的内部几何状态变量，而不是暗中读取 branch-local 字段。

在 PG-3B 完成之前，PG-3A 的最终状态保持：
\[
\boxed{
\texttt{SOURCE/HISTORY GENERATION: PASS\_SCOPED;}
\quad
\texttt{PATCH-GEOMETRY FACTORIZATION: OPEN;}
\quad
\texttt{PG-3A DERIVATION FROM CURRENT RULES: NOT DERIVABLE.}
}
\]
