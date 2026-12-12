# UGS-001D17 — PG-3E：All-Cell Regular/Residual Geometric Exhaustion

**日期：** 2026-11-27  
**分支：** `research/cce-088-first-connector-bridge`  
**范围：** 仅 `CCE test/`；不修改 HCWS/SCG 冻结理论；不运行 Actions/runner。  
**承接：** CCE-187/188/255/265/271、UGS-001D12–D16。  

---

## 0. 最终裁决

本轮把 PG-3D 从单个 regular cell 提升为**可数 source-cell atlas 上的统一 regular/geometric-residual 分解定理**，并将它与 CCE-255 的 full/residual restriction、CCE-265 的三通道总账本、CCE-271 的 finite-frontier joint owner kernel 接成同一 source-measure 架构。

但必须区分两个层级：

1. **Registered-atlas PG-3E：PASS_CONDITIONAL_THEOREM。** 对任意已登记、可数、标准 Borel 的 source-cell atlas，只要每个 cell 的 selector 输入满足 D16 的 Borel 条件，就能规范地将每个 source point 唯一分入 canonical-patch 或 typed-geometric-residual；再加上 uncovered-regular 与 defect 两个 atlas 外通道，得到互斥、可数、保质量的总分解。
2. **全部 W-family / 全部 M-base / restart / multigraft 的 atlas exhaustion：仍 OPEN。** CCE-187/188/255/265 明确保留未枚举 regular words、未接管 charts、其他 source strata 与 defect mass；CCE-265 明确写出 \(K_{\rm uncovered\ regular}\) 不能置零。现有证据不能把“已登记 atlas 的分解定理”冒充“所有 W-history 已被物化”的全域事实。

所以 PG-3E 本轮取得的是一个可复用的**统一分解与递归接口定理**，而不是虚假的 all-W closure：

\[
\boxed{\texttt{PG-3E: PASS\_CONDITIONAL\_ON\_COUNTABLE\_Borel\_SOURCE\_ATLAS}}
\]

\[
\boxed{\texttt{GLOBAL\_W\_ATLAS\_EXHAUSTION: OPEN}}
\]

---

## 1. 历史定理的直接继承，不重做旧证明

### 1.1 CCE-255：同一实际源测度上的 full/residual restriction

CCE-255 定理 5.2 已证明：在标准 Borel receipt predicate 下，
\[
\Omega_{\rm full},\quad
\Omega_{\rm res}=\Omega^{\rm reg}\setminus\Omega_{\rm full}
\]
是互斥 Borel 集，并且
\[
\bar\nu_Y|_{\Omega^{\rm reg}}
=
\bar\nu_Y|_{\Omega_{\rm full}}
+
\bar\nu_Y|_{\Omega_{\rm res}}.
\tag{1.1}
\]
未完成的 regular source mass 留在 residual；不能把缺少 receipt 当成零质量。完整 cell materialization 还需要 selector descriptor、正质量/精确零测证书、cellwise interval root-order、owner/suffix 一致性和同分母 complement routing。

PG-3E 直接复用这个 restriction identity，不再重复构造 first-root/C-O recursor。

### 1.2 CCE-188 / CCE-265：三通道总账本与 uncovered regular 的地位

既有 atlas adapter 的通道是
\[
K_{\rm total}
=
K_{\rm main}+K_{\rm uncovered}+K_{\rm defect}.
\tag{1.2}
\]
CCE-265 将其精确解释为
\[
K_{\rm total}
=
K_{\rm explicit}
+
K_{\rm uncovered\ regular}
+
K_{\rm defect}.
\tag{1.3}
\]
其中 \(K_{\rm uncovered\ regular}\) 包含尚未发现的 regular words 和已知 selector 之外的 regular source mass；它不是 defect，更不能置零。

PG-3E 在这个既有三通道账本内部再细分 explicit/registered regular 部分的几何去向，而不把 uncovered regular 混入 geometric defect。

### 1.3 CCE-271：有限 frontier 的共同 kernel 已可接收 canonical patches

CCE-271 定理 4.1 已证明：在有限 channel、Borel patch、\(\operatorname{diam}(A_i)<\epsilon\)、共同 residual source、Borel owner quotient 和 totalized bundle map 条件下，有限 frontier 的 exact owner-incidence atoms 推前为共同标准 Borel output space 上的 probability kernel。全部 occupancy atoms 共用同一个 \(Z_\epsilon(F_s)\)，每个不完整 occurrence 以 joint residual signature 保留。

PG-3E 只负责在进入 CCE-271 前，为每个已认证 channel 给出 canonical patch，或将其明确路由到几何 residual。它不重做 CCE-271 的 source integration、incidence enumeration 或 posterior。

### 1.4 不能继承成全域事实的历史边界

- CCE-187：W2 与 CCE-076 是已证明的互补 primitive-cell 模板；跨图册 G1–G5、任意 M-base、restart 与全域主核 closure 仍 OPEN。
- CCE-188：未枚举 regular words 属于 \(K_{\rm uncovered}\)；非 regular、超出当前 source chart 或母源范围的部分属于 \(K_{\rm defect}\)，其质量未必已量化。
- CCE-255：固定有限标签/单 slab 的 first-root grammar 是 local theorem；全 regular-word exhaustive signature census 仍 OPEN。
- CCE-265：260 个 dense marks 和有限 signatures 只是批次/点态发现；无限 dovetail 没有有限停止准则，\(K_{\rm uncovered\ regular}\) 未知且不能置零。

---

## 2. 全局源空间与可数 atlas

固定一个共同 W2 三代源空间 \((\Omega_3^Y,\mathcal B_3^Y,\nu_3^Y)\)，其实际总质量为
\[
D_3(Y)=D_{W2}^{(3)}(Y).
\]
在 \(0<D_3(Y)<\infty\) 的条件下定义实际归一化源概率
\[
P_3^Y(E)=\frac{\nu_3^Y(E)}{D_3(Y)}.
\tag{2.1}
\]
这只是同一完整源测度的归一化，不是对 word、branch、channel、cell 或 residual 的分别归一化。

令 \(\{C_j\}_{j\ge1}\) 为当前 source atlas 中已登记的可数 Borel source-cell family。不同历史文件中的 cell 描述可能重叠，因此先固定与理论无关的 atlas enumeration，再作规范 disjointization：
\[
\widehat C_1=C_1,\qquad
\widehat C_j=C_j\setminus\bigcup_{i<j}C_i,\quad j\ge2.
\tag{2.2}
\]
于是 \(\widehat C_j\) 两两不交且
\[
\bigcup_j\widehat C_j=\bigcup_j C_j=:\Omega_{\rm atlas}.
\tag{2.3}
\]
所有 \(\widehat C_j\) 仍为 Borel。该步骤只消除 atlas 描述重叠，不改变任何 source point、primitive owner 或 source mass。

定义 atlas 外部分
\[
\Omega_{\rm out}=\Omega_3^Y\setminus\Omega_{\rm atlas}.
\tag{2.4}
\]
它随后按既有 adapter 语义分成 uncovered regular 与 defect；若当前资料尚不能判定某点属于哪一类，则保留在带有 unresolved-atlas-status 的 defect/unresolved channel，不猜测其 regularity。

---

## 3. 每个登记 cell 的唯一 regular / geometric-residual 二分

对每个 \(\widehat C_j\)，令 \(R_j\subseteq\widehat C_j\) 表示已登记 regular finite semialgebraic stratum，令 \(N_j=\widehat C_j\setminus R_j\) 表示非正则、tie/grazing/near-alias、rank/pointer/lineage defect 或其他无法使用 regular-cell selector 的部分。要求 \(R_j,N_j\) 为 Borel；在 CCE-255 的 finite selector / defect split 假设下这是已有的标准 Borel分层。

在 \(R_j\) 上使用 D16 同一个固定有理紧盒 selector。记
\[
S_j=\{\alpha\in R_j:I_j(\alpha)\ne\varnothing\},
\qquad
G_j=R_j\setminus S_j.
\tag{3.1}
\]
其中 \(I_j(\alpha)=\{k:Q_k\subset C_j^{\rm geom}(\alpha)\}\) 是 D16 的 admissible rational-box index set。由于每个 \(I_j\) 的可行性 predicate Borel，故 \(S_j,G_j\) 均 Borel。

- \(S_j\)：selector 成功的 regular source points；
- \(G_j\)：虽属于当前 regular stratum，但无法认证非空三维 admissible compact box 的 geometric residual；
- \(N_j\)：非正则/缺少 regular germ 或 chart 的 geometric defect。

对 \(\alpha\in S_j\)，唯一 patch 为
\[
A_j(\alpha)
=
a_j(\alpha)+\epsilon E_j(\alpha)Q_{k_j(\alpha)},
\qquad
k_j(\alpha)=\min I_j(\alpha),
\tag{3.2}
\]
且
\[
\operatorname{diam}A_j(\alpha)<\epsilon.
\tag{3.3}
\]
对 \(\alpha\in G_j\cup N_j\)，不定义伪 patch，输出保留原 source point 的 typed status：
\[
\mathrm{GEOMETRIC\_PATCH\_UNAVAILABLE}
\quad\text{或}\quad
\mathrm{NONREGULAR\_GEOMETRIC\_DEFECT}.
\tag{3.4}
\]

因此每个已登记 atlas point 恰好落入以下两个互斥去向之一：
\[
\widehat C_j
=
S_j\sqcup G_j\sqcup N_j.
\tag{3.5}
\]
这里将“regular 且 selector 成功”作为 patch-producing cell；其余两类共同组成 geometric residual。没有把零体积截面、selector 未完成或缺少 provenance 误写成 fresh-empty。

---

## 4. PG-3E 主定理：可数 atlas 的 Borel 几何穷尽与保质量分解

### 定理 4.1（Countable registered-atlas regular/residual exhaustion）

假设：

**(A1) 共同源测度。** \((\Omega_3^Y,\mathcal B_3^Y,\nu_3^Y)\) 为标准 Borel 源测度空间，\(0<D_3(Y)<\infty\)。

**(A2) 可数 Borel atlas。** \(\{C_j\}_{j\ge1}\) 为可数 Borel source-cell family，采用 (2.2) disjointization。

**(A3) cellwise Borel stratification。** 每个 \(\widehat C_j\) 有互斥 Borel 分层 \(R_j\sqcup N_j\)，且 regular stratum 的 parent chart、anchor、frame、forbidden-set/source-lineage constraints 满足 D16 定理 4.1 的条件。

**(A4) 统一 selector。** 每个 \(R_j\) 使用同一个预先固定、无重复枚举的有理紧盒基 \(\mathscr Q\)，而不是按 cell、branch 或 channel 更换枚举规则。

**(A5) source-preserving residual coding。** 所有 \(G_j,N_j\) 以及 atlas 外未解析点都保留原始共同 source point、owner genealogy、source pointers、first failed gate 和未完成 payload；coding map 为 Borel。

则存在两类 atlas 内几何去向
\[
\Omega_{\rm patch}
=
\bigsqcup_{j\ge1}S_j,
\qquad
\Omega_{\rm geo-res}
=
\bigsqcup_{j\ge1}(G_j\sqcup N_j),
\tag{4.1}
\]
它们是互斥 Borel 集，并且
\[
\boxed{
\Omega_{\rm atlas}
=
\Omega_{\rm patch}\sqcup\Omega_{\rm geo-res}.
}
\tag{4.2}
\]

此外，\(\Omega_{\rm patch}\) 上的统一 map
\[
\mathsf{Patch}(\alpha)=A_j(\alpha)
\quad(\alpha\in S_j)
\tag{4.3}
\]
是 Borel、source-quotient measurable 且唯一；每个输出满足 (3.3)。每个 atlas point 都恰有一个去向，且
\[
\boxed{
\nu_3^Y|_{\Omega_{\rm atlas}}
=
\nu_3^Y|_{\Omega_{\rm patch}}
+
\nu_3^Y|_{\Omega_{\rm geo-res}}.
}
\tag{4.4}
\]

**证明。**

由 (2.2)，\(\widehat C_j\) 是两两不交 Borel 集。由 (A3) 及 D16 定理 4.1，每个 \(R_j\) 上的 rational-box feasibility predicates Borel，故 \(S_j,G_j\) Borel；\(N_j\) 由补集得到 Borel。于是 (3.5) 是每个 cell 内互斥 Borel partition。对可数个两两不交 cell 作 disjoint union，得到 (4.1)–(4.2) 的 Borel partition。

在每个 \(S_j\) 上，D16 已证明最小可行 index 存在且唯一，patch map Borel 且直径严格小于 \(\epsilon\)。可数个 Borel pieces 上的分段 map (4.3) 因而 Borel。统一有理盒枚举保证相同 source geometry 不会因 cell 文件来源或 branch 标签而产生不同 selector 结果；source quotient fibre invariance 由 D12/D16 的保留字段条件继承。

最后，\(\nu_3^Y\) 对互斥 Borel sets 可加，直接得到 (4.4)。证毕。

**重要：** (4.4) 是原始共同源测度上的 restriction identity，不是把 \(\Omega_{\rm patch}\) 与 \(\Omega_{\rm geo-res}\) 各自归一化后的概率相加。各项的质量可以分别为任意非负值，残差不要求为零。

---

## 5. Atlas 外部分：恢复 CCE-188 / CCE-265 的完整三通道总账本

令
\[
\Omega_{\rm out}
=
\Omega_{\rm uncovered\ regular}
\sqcup
\Omega_{\rm defect}.
\tag{5.1}
\]
其中：
- \(\Omega_{\rm uncovered\ regular}\)：尚未被当前 atlas 登记/selector 接管，但仍可能是 regular 的 source mass；
- \(\Omega_{\rm defect}\)：已知非正则、超出当前 chart/mother-source scope，或存在 unresolved source genealogy、pointer、alias、rank、grazing、tie 等 defect 的部分。

如果一个 atlas 外 source point 的 regularity 目前未知，则它不能被直接放入“已证 regular”或“已证 defect”；它留在带有 \(\mathrm{ATLAS\_STATUS\_UNRESOLVED}\) 的保质量 residual bundle，直到有 Borel classifier 进一步分辨。此保守编码仍是穷尽性的，不声称已知其物理类型。

定义
\[
\Omega_{\rm explicit}
:=
\Omega_{\rm patch}\sqcup\Omega_{\rm geo-res}.
\tag{5.2}
\]
则全源空间有互斥分解
\[
\boxed{
\Omega_3^Y
=
\Omega_{\rm explicit}
\sqcup
\Omega_{\rm uncovered\ regular}
\sqcup
\Omega_{\rm defect}.
}
\tag{5.3}
\]
在上述 Borel 分类条件下：
\[
\boxed{
\nu_3^Y
=
\nu_3^Y|_{\Omega_{\rm explicit}}
+
\nu_3^Y|_{\Omega_{\rm uncovered\ regular}}
+
\nu_3^Y|_{\Omega_{\rm defect}}.
}
\tag{5.4}
\]
归一化后仍只除以同一个 \(D_3(Y)\)：
\[
1
=
P_3^Y(\Omega_{\rm explicit})
+
P_3^Y(\Omega_{\rm uncovered\ regular})
+
P_3^Y(\Omega_{\rm defect}).
\tag{5.5}
\]

式 (5.4)–(5.5) 是 CCE-188/265 三通道总账本在 PG-3D 几何层的细化。它没有把 \(K_{\rm uncovered\ regular}\) 吸收进 defect，也没有声称其质量为零。

若当前 source atlas 尚未给出 \(\Omega_{\rm uncovered\ regular}\) 与 \(\Omega_{\rm defect}\) 的完整 Borel classifier，则严格可证明的全域对象是其并集
\[
\Omega_{\rm atlas\ residual}
=
\Omega_{\rm out}
\]
及其共同 source restriction；regular/defect 的内部质量拆分继续标记 OPEN，而不是臆造一个已完成的分类。

---

## 6. 同一分母、owner-once 与 forbidden-set 递归

### 6.1 外层共同源分母

全程只使用
\[
\boxed{
\nu_3^Y=\nu_2^YQ^Y_{3|1,2},
\qquad
D_3(Y)=D_{W2}^{(3)}(Y).
}
\tag{6.1}
\]
\(\mathsf{Patch}\) 是确定性 Borel graph map。将 source point 与 patch 一起输出只是同一 measure 的 graph pushforward；不新增 primitive integration，不引入 \(\kappa\) 的新随机 law，也不产生 branch/channel/cell-specific RN factor。

### 6.2 内层 CCE-271 分母

对任意成功 materialize 的 finite subfrontier，CCE-271 的共同 residual grand-canonical source 仍使用
\[
Z_\epsilon(F_s)
\]
作为完整分母。全部 partial-partition atoms \(q_\pi\) 来自同一个 residual source；old owner aliases 只进入 deterministic incidence quotient，不重新积分；fresh owner 被多个 channels 读取时只揭示一次。

外层 \(D_3(Y)\) 与内层 \(Z_\epsilon(F_s)\) 是不同层次的对象，不得混成一个分母，也不得在 patch selector cells 上再次归一化。

### 6.3 递归交换

设共同 source update 为
\[
\alpha_{n+1}
=
\mathsf A_n(\alpha_n,z_{n+1},\pi_n),
\]
其中 \(z_{n+1}\) 是 CCE-271 同一 joint residual-source kernel 揭示的 primitive owner，\(\pi_n\) 是共同 owner-incidence atom。下一代先按共同 owner、forbidden-set、segment lineage 和 source-cell constraints 更新，再使用同一 selector：
\[
\mathsf{Patch}_{n+1}
=
\mathsf{Sel}_{\rm rat}\circ
\mathsf{Cell}_{n+1}\circ
\mathsf A_n.
\tag{6.2}
\]
因此递归顺序是
\[
\text{共同 source update}
\to
\text{共同 geometric-cell update}
\to
\text{统一 canonical selector}
\to
\text{joint owner-incidence output}.
\tag{6.3}
\]
T/P 只是同一 owner/source point 的 branch readouts，不分别更新或归一化几何 patch。

若某个新 owner 使下一代进入 nonregular/tie/near-alias stratum，则下一代 source point 进入相应 typed residual；递归仍然定义，不需要删除该 source point。

---

## 7. 从 PG-3E 可推出与不可推出的结论

### 已证明的结构性提升

1. **Registered-cell exhaustiveness：** 对已登记的可数 Borel source-cell atlas，每个 source point 唯一归入 patch-success 或 geometric-residual。
2. **统一 selector：** 全部 regular registered cells 使用同一个有理盒枚举与同一个最小可行 index 规则。
3. **Borel totalization：** patch 与 residual status 都是共同 source quotient 上的 Borel 输出，前提是 quotient 保留 D12/D16 所需的 geometry carrier。
4. **保质量：** 对互斥分解，原始 \(\nu_3^Y\) restriction 精确可加；residual mass 不丢失。
5. **CCE-271 接口：** 每个成功 patch 满足 \(\operatorname{diam}<\epsilon\)，可以进入 CCE-271 的共同 owner-incidence kernel；失败部分保留几何 residual。
6. **递归内生：** patch 是共同 source state 经 geometric-cell update 后的确定性派生输出，不是外部 producer、独立随机坐标或 branch-local patch。

### 仍不能宣称的全域结论

- 所有 M-base、all W-word、multigraft、restart slab 均已登记为可数完整 atlas；
- \(K_{\rm uncovered\ regular}=0\) 或其质量已有统一正下界/上界；
- 所有 nonregular/tie/grazing/rank/near-alias strata 已完成定量；
- 所有 active-parent frontiers 已实际 materialize；
- whole-B、all-frontier、UCL 或一般无条件 PG-3 已 PASS。

CCE-265 的 dense dovetail 只证明每个与稠密 rational source marks domain 相交的非空相对开 regular W-cell 在理想无限执行下会被发现；它不提供有限停止准则，也不证明所有 regular cells 的质量已被登记。

---

## 8. PG-3E 门禁账本

| 命题 | 状态 | 精确范围 |
|---|---|---|
| D16 regular cell canonical patch | PASS_CONDITIONAL | 每个已登记 regular finite cell |
| 可数 atlas disjointization | PASS | Borel source-cell family |
| regular / selector-failure split | PASS_CONDITIONAL | 每个已登记 cell，selector predicates Borel |
| nonregular / geometric residual routing | PASS_CONDITIONAL | Borel stratum classifier 可用处 |
| registered-atlas exhaustive partition | PASS_CONDITIONAL_THEOREM | 定理 4.1 |
| same-source-measure restriction additivity | PASS | 互斥 Borel partition |
| CCE-271 owner-incidence composition | PASS_CONDITIONAL | 成功 materialize 的 finite subfrontier |
| common \(D_3(Y)\), no branch normalization | PASS_INHERITED | 全部分解层 |
| all W/M-base/restart/multigraft atlas completeness | OPEN | CCE-187/188/255/265 |
| uncovered regular mass quantitative closure | OPEN | 不置零 |
| all-frontier / whole-B / UCL | OPEN | 不升级 |

---

## 9. 下一道门：PG-3F — Source-Atlas Exhaustion and Residual Mass Identification

PG-3E 已经把“给定 atlas 后怎样完整分流”变成统一定理。下一步不应重做 patch selector，而应直接解决唯一尚未完成的 atlas-level 问题：

\[
\Omega_{\rm atlas}\stackrel{?}{=}\Omega_3^Y
\quad\text{up to an explicitly controlled residual class}.
\]

PG-3F 应当从 CCE-187/188/255/265 已有的 primitive-cell family、W source-ID grammar、uncovered-regular channel 与 defect kernel 出发，建立跨 M-base / word / graft / restart 的共同可数源图册；若无法穷尽，则给出同一 \(D_3(Y)\) 下的 uncovered-regular residual measure，而不是把它设为零。

**最终结论：PG-3E 的 registered-atlas regular/residual exhaustion 已形成条件性一般定理；全 W-family source-atlas exhaustion 仍 OPEN。** 这一区分是当前证据允许的最大严格提升。
