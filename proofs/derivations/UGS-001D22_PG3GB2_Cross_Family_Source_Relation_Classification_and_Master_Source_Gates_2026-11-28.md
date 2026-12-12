# UGS-001D22 — PG-3G-B2: Cross-Family Source Relation Classification and Master-Source Gates

日期：2026-11-28  
目标分支：research/cce-088-first-connector-bridge  
承接：UGS-001D19/20/21、A7-ATLAS-2D/2E、CCE-184、CCE-201B、CCE-223/P2、CCE-264 RI01-SRC02/SRC03、CCE-276/278、FINAL-073/084/088/090/092。  
写入范围：仅 CCE test/；不修改 HCWS/SCG 冻结理论；不运行 runner/Actions。

## 0. 本轮裁决

本轮正式启动 PG-3G-B2，完成跨 source-family 关系分类的数学判据、可构造 transition 的必要充分接口，以及现有已登记家族的第一轮 scoped classification。

**本轮没有宣布全局 PG-3G-B 或 master-source quotient PASS。** 目前可直接继承的确定结果是：
- 固定 W2 17-collar atlas：B1 的 76 pair / 166 triple typed gluing 已闭合，本轮不重算；
- EXT1 D-star ↔ W2：有限深度物理 birth-mark/source-coordinate naturality 在共同 parent-dependent conditional law 假设下 PASS_CONDITIONAL；完整 typed C/O selector 并未自动闭合；
- W2 的 w0/w1：同母源互斥 Borel velocity cells，分类为 partition，不构造 overlap transition；
- 任意有限深度 ordered birth extension：A7-ATLAS-2E 的 Borel coordinate/kernel tower 在共同实际 conditional law 假设下 PASS_CONDITIONAL；
- M_D ↔ M_E、其他 M-base、graft、restart genealogy：尚无足够共同 source embedding 与完整 typed bijection 证据，继续 TAGGED_SEPARATE / OPEN。

本报告的数学增量是把“是否同一个源对象”从 endpoint/word/坐标相等判断，改成 source-level typed isomorphism 的可审计判据，并给出跨家族 transition/cocycle 的正确构造顺序。

## 1. 基本对象与五类关系

每个 source family 以标准 Borel source space 连同完整 typed constructor 表示：
\[
\mathfrak S_i=(X_i,\mathcal B_i,\nu_i,\mathsf T_i),
\]
其中 \(X_i\) 是 source points，\(\nu_i\) 是未按 chart/word/owner 单独重归一化的 source measure，\(\mathsf T_i\) 输出带类型记录。记录至少区分：
\[
(\mathrm{sourceID},\mathrm{context},\mathrm{primitiveMarks},
\mathrm{ownerLedger},\mathrm{T/P\ occurrences},
\mathrm{physicalPointers},\mathrm{segments},
\mathrm{root/selector},\mathrm{C/O\ state},
\mathrm{endpoint/jet},\mathrm{suffix/restart},\mathrm{residualTag}).
\]

对候选家族 pair \((i,j)\)，先判定以下五种关系之一；不得先假定有 transition。

### R1 — 同一物理源的不同坐标表示（source reparametrization）

存在共同 Borel source domain \(X_{ij}\)，以及双向 Borel bijections
\[
\chi_{ij}:X_i^{ij}\to X_j^{ji},\qquad
\chi_{ji}=\chi_{ij}^{-1},
\]
使得两侧对应的是同一个 primitive physical source point，且完整 typed constructor 逐项 intertwine：
\[
\boxed{\mathsf T_j\circ\chi_{ij}=\mathsf T_i}
\]
（若两侧 typed codomain 的字段命名不同，须先给出有类型的 canonical field isomorphism \(\Psi_{ij}\)，再写为 \(\mathsf T_j\circ\chi_{ij}=\Psi_{ij}\circ\mathsf T_i\)。）

R1 证明义务：
1. source-ID/context 与 primitive physical marks 的双向映射；
2. primitive owner-once ledger 双向一致，T/P 只是同一 owner 的 occurrences；
3. physical-line pointers、incoming/outgoing segments 双向一致；
4. first-root/selector branch 与 consumed-root keys 一致；
5. C/O update、endpoint/jet、suffix/restart tags 一致；
6. 若主张测度自然性，还须证明实际 source measure/kernel 的 RN intertwining；Jacobian=1 只覆盖相应坐标变换，不替代条件核证明。

缺任一必要字段时，只能给出更弱的 coordinate-level 或 resolved-subrecord compatibility，不能宣称完整 R1 typed-source equivalence。

### R2 — 同一母源上的互斥 Borel partition

存在同一母源 \((X,\nu)\) 及 Borel cells \(A_i,A_j\subset X\)，并有
\[
A_i\cap A_j=\varnothing
\quad (\text{或由既有精确分割记录证明仅在共同零测边界相交}).
\]
此时两家族不是 overlap charts；不定义虚假的 \(\chi_{ij}\)，不验证虚假的 pair cocycle。各 cell 的质量继续在同一个 \(\nu\) 账本中计量。

仅有“标签不同”不够证明 disjoint；必须有同母源上的 partition predicate/selector 证据。

### R3 — Ordered conditional extension

\(j\) 是 \(i\) 的有序后继扩张，而不是同维重表示。存在 parent projection \(p:X_j\to X_i\) 与真实 parent-dependent kernel
\[
Q_{j|i}(x_i,dx_j^{\rm child}),\qquad
\nu_j(dx_i,dx_j^{\rm child})
=\nu_i(dx_i)Q_{j|i}(x_i,dx_j^{\rm child}).
\]
其 child mark 会改变后续 parent state、forbidden set、partition ratio 或 suffix state 时，必须保留该 reweighting：
\[
R_{j|i}(x_i,z_j)
=\frac{Z(F_i\cup B(z_j,\epsilon))}{Z(F_i)}
\]
（具体以相应 source law 的实际条件分区函数为准）。不能将其替换为无条件 birth factor，也不能将 child-added parent tilt 吸收到 chart normalization 中。

R3 使用 kernel composition，而非双向 chart equivalence：
\[
\nu_{k}=\nu_i Q_{j|i}Q_{k|j}.
\]
A7-ATLAS-2E 的有限深度 tower 正属于这一类；其 RN=1 结论以两侧使用同一 parent-dependent residual conditional law 为条件。

### R4 — 不同母源或不同 restart genealogy

两家族分别保留 source tags、母源 ID、实际分母和 genealogy。没有共同 Borel source embedding 前，不定义 quotient transition：
\[
\mathfrak S_i\not\sim\mathfrak S_j
\quad\text{(当前证据状态：not established, not a proved inequality).}
\]
这里 OPEN 不等于已证明物理上不相交；只表示共同源关系未建立。source-ID、owner alias、pointer lineage、selector/suffix 缺件继续作为 typed residual，不清零、不并入另一家族。

### R5 — 真实 triple common-source overlap

仅当三家族存在共同 Borel source preimage \(X_{ijk}\) 且三条 pair maps 均在该共同域上定义时，才要求
\[
\chi_{ki}\circ\chi_{jk}\circ\chi_{ij}
=\operatorname{id}_{X_i^{ijk}},
\]
并同时要求 typed constructor 的三角交换一致。若 pair relation 是 R2 或 R3，不能为了形式上的 cocycle 将它们改造成 R1 transitions。

## 2. 主源等价关系：正确的定义域与证明门槛

定义候选 relation \(\sim_{\rm src}\) 只作用于已完成 R1 typed-source isomorphism 的 source points（或其 canonical source-ID classes）：
\[
x\sim_{\rm src}y
\iff
\exists\ \text{registered source isomorphism preserving the full typed source record}.
\]
不得以 endpoint 相等、word 相等、有限维坐标相等、相同 birth count 或相同 observable 单独定义 \(\sim_{\rm src}\)。

### 命题 2.1（局部 source-isomorphism quotient criterion）

设 \(X=\bigsqcup_\alpha X_\alpha\) 为标准 Borel tagged disjoint union；每个登记的 R1 transition 是 Borel 双射，保持完整 typed source record，并满足：
1. identity 与 inverse closure；
2. 任意有定义的 composable transitions 具有一致的 source-ID/owner/pointer/segment/root maps；
3. 每个真实 triple common-source overlap 满足 cocycle；
4. 不同母源/partition/ordered-extension 关系不被混同为 R1。

则由这些登记 transitions 生成的“同一 typed source 对应”关系在其实际定义域上是等价关系；quotient map 在该登记子范畴上与 typed constructor 相容。

**证明。** identity 给出自反性；每条 R1 map 都带双向逆且字段映射互逆，给出对称性；若 \(x\to y\) 与 \(y\to z\) 是同一共同 source 的已登记 R1 transitions，则其复合仍是 Borel 双射，字段映射复合保持同一 source record；在真实 triple overlap 上 cocycle 保证不同路径得到同一映射，给出传递性与路径独立性。R2/R3/R4 不进入该生成关系，故不会错误地产生等价类。证毕。

**范围限制。** 命题 2.1 只构造登记 R1 子范畴上的 quotient；不证明所有 source families 都被覆盖，不证明 relation 的全域 Borel/可数生成性质，不证明全局 measure descent 或 residual exhaustion。要得到 master-source quotient，仍需证明全家族的 Borel embeddings、覆盖性及测度/核下降。

## 3. 现有家族的第一轮分类账本

| 候选关系 | 分类 | 已有证据与状态 | 不得升级为 |
|---|---|---|---|
| W2 17 collar charts 两两重表示 | R1 | B1：共同 \(F_{W2}\)，76/76 pairs、166/166 triples，typed identity/cocycle PASS | 全部 M-base/graft/restart 的全局 atlas |
| EXT1 registered D-star ↔ W2（三代物理 birth marks） | R1（物理源层）+ 条件测度自然性 | A7-ATLAS-2D：同一有序 101-visible parent、三代 Borel 双射、det=+1、共同条件律下 RN=1；PASS_CONDITIONAL | 完整 624D C/O pointer selector 或 all-sector typed equivalence |
| EXT1/W2 任意有限有序 birth depth | R3 | A7-ATLAS-2E：逐代 parent-dependent kernel composition；PASS_CONDITIONAL_FINITE_DEPTH_SOURCE_NATURALITY | 无限代 projective limit、全体 restart/defect/no-birth 穷尽 |
| W2 的 w0/w1 | R2 | CCE-076/077 已登记同母源互斥 Borel velocity cells；DISJOINT_SOURCE_CELLS | 两 chart overlap 或 transition |
| W2 不同 p-slices | tagged parameter strata；需逐项判定 | p=0 owner 证据不自动覆盖 interior；不得合并 | 已证明同一 chart 或已证明全部互斥 |
| M_D ↔ M_E | R4（当前） | 不同 source tags/denominators；CCE-225 local pointer span 不构成全局 embedding；TAGGED_SEPARATE / OPEN_GLUE | 同源 quotient、RN=1、endpoint 相同即等价 |
| 其他 M-base / partition families ↔ W2 | R4（当前）或待证 R2/R3 | 缺共同 source embeddings 与完整 typed maps；OPEN | 从名称/word/endpoint 推出 overlap |
| multigraft families | R4（当前），可能含 R3 子边 | 缺 parent/graft ancestry、source IDs、owner/pointer/segment/root bijection 与真实 kernel；OPEN | 人工拼接 chart atlas |
| restart/slab genealogies | R4（当前），可能含 R3 条件续接 | 缺 restart parent/suffix、selector branch、augmented conditional kernel 的 source-native transition；OPEN | 把 restart tag 当作无关装饰或把残差清零 |

注意：表中的“R4（当前）”是证据分类，不是数学断言这些家族永远不能嵌入共同源。若将来出现真实共同 source embedding，应按定义升级为 R1、R2 或 R3，并保留原始 denominator/accounting。

## 4. 跨家族 transition 的标准构造模板

对每一个候选 R1 pair，必须按以下顺序提交：

**(a) Source anchor.** 给出两侧 immutable mother-source ID、source context、ordered parent labels、primitive mark IDs/hash 与共同物理 source point。

**(b) Owner map.** 给出 owner-once ledger 的双射。T/P occurrences 必须映射到同一 primitive owner，不能重复计数。

**(c) Pointer/segment map.** 对每条 relevant event 给出 canonical physical-line pointer、incoming/outgoing segment、predecessor/successor lineage 与 consumed-root key 的双向映射。

**(d) Root/selector map.** 给出 first-root branch、C/O transducer state、selector domain 和 suffix/restart state 的逐点对应。selector 只在共同 resolved domain 上声明，不将 OPEN residual 隐去。

**(e) Typed commuting identity.** 在共同 source domain 上验证每个 typed field：
\[
\mathsf T_j(\chi_{ij}(x))
=\Psi_{ij}(\mathsf T_i(x)).
\]

**(f) Measure/kernel.** 若两侧声称同一 source measure，验证真实推前关系：
\[
(\chi_{ij})_*\nu_i=\nu_j
\]
或给出精确 RN 导数；若属于 R3，则改用真实 conditional kernel composition，不伪装成 RN=1 的 chart map。完整分母始终沿用母源的实际分母，不按 chart/word/owner 分别归一化。

**(g) Triple registry.** 只从共同 source preimage 生成真实 triple registry，再逐项核验 cocycle；没有共同 preimage 的组合记为 NO_REGISTERED_COMMON_PREIMAGE，而不是 PASS 或 FAIL。

## 5. 当前 master-source gate

| Gate | 当前状态 | 下一项必要证据 |
|---|---|---|
| B2-R1 W2 internal | PASS（继承 B1） | 无需重算 |
| B2-R1 EXT1/W2 physical marks | PASS_CONDITIONAL | typed selector/pointer 扩张独立闭合 |
| B2-R2 w0/w1 partition | PASS_SCOPED | 保留同母源 partition measure ledger |
| B2-R3 finite ordered extension | PASS_CONDITIONAL | 将 source-ID/owner/pointer typed map 接到每代 kernel |
| B2-R4 M_D/M_E | OPEN_GLUE | 共同 source embedding + denominator/kernel intertwining |
| B2-R4 other M-base/partition | OPEN | 逐 family source anchor 与 relation certificate |
| B2-R4 multigraft | OPEN | parent ancestry 与 owner/pointer/root maps |
| B2-R4 restart/slab | OPEN | restart parent/suffix 与 augmented conditional kernel |
| B2-R5 cross-family triple cocycle | OPEN | 先有真实 pairwise common-source preimages |
| Global standard-Borel master quotient | OPEN | all-family embedding/exhaustion、Borel equivalence、measure descent |
| PG-3G-C global G1–G5 | OPEN | 不由本轮分类自动推出 |

## 6. 下一项具体数学工作：B2-MDME-01

不再扫描或重算 W2 overlaps。下一步优先选 M_D ↔ M_E，因为它是目前明确存在“不同母源标签、不同实际分母、局部 pointer-span 证据，但缺全局 source identification”的关键边界。

任务只做一个可证伪问题：

**是否存在一个保持 ordered physical parent 与 primitive marks 的共同 Borel source embedding**
\[
\iota_D:X_D^\circ\hookrightarrow\widehat X,
\qquad
\iota_E:X_E^\circ\hookrightarrow\widehat X,
\]
使得在某个非空共同 source domain 上：
1. mother-source identity 与 source context 有明确映射；
2. primitive owner-once ledger 双向一致；
3. physical pointer/segment/root/selector typed fields 逐点一致；
4. 实际 source measures/kernels 在共同域上有精确 RN intertwining；
5. 原始 \(D_D(Y)\)、\(D_E(Y)\) 仍分别保留，只有证明同一母测度 pushforward 后才允许比较。

若做不到，输出最小阻碍证书（具体缺少哪个 source-ID、owner、pointer、segment、root 或 conditional-kernel receipt），继续 R4/OPEN；不得以 endpoint equality、local span 或 coordinate resemblance 替代。

**最终裁决：** 本轮完成 PG-3G-B2 的 relation calculus 与 scoped family classification；没有完成跨全部 source families 的 master-source univalence。全局 PG-3G-B 与 PG-3G-C 继续 OPEN。


---

## 7. Addendum — M_D/M_E R4-to-scoped-R1 correction after D23–D25 (2026-11-28)

The §3/§5 classification “M_D ↔ M_E = R4 (current)” is superseded **on one specific common ordered-parent, three-generation physical-source fibre** by the composed evidence in UGS-001D23, UGS-001D24 and UGS-001D25.

The updated classification is:

- M_E ↔ EXT1 depth-2 canonical parent: `PASS_CONDITIONAL_R1` (D24 / A6-7).
- EXT1 ↔ W2 three-generation physical marks: `PASS_CONDITIONAL_R1` under the same parent-dependent residual hard-core conditional law, with Borel inverse and RN=1 on the common fibre (D23 / A7-2D).
- Composed M_E ↔ registered M_D/W2 physical-source layer: `PASS_CONDITIONAL_R1` on that fixed common-parent fibre (UGS-SWEEP-007).
- Primitive owner correspondence: `PASS_SCOPED`; resolved XB01 typed occurrence/pointer subgraph: `PASS_PHYSICAL_SCOPED`.
- Unresolved post-e23 O/source-variable/suffix and other unregistered typed fields: `PASS_RESIDUAL_TYPED`, not promoted.
- Other M-base, partition, multigraft and restart families, and global PG-3G-B/C quotient/descent: remain R4/TAGGED/OPEN.

This correction does **not** assert literal equality of namespaced source-hash tokens, merge (D_E(M)) with (D_3(Y)), or prove complete all-parent typed-history equivalence. The two original denominators remain distinct; only the conditional source kernels intertwine on the stated common fibre.

See `UGS-SWEEP-007_MDME_Conditional_R1_Source_Layer_Closure_2026-11-28.md` for the composed map, proof and exact scope.
