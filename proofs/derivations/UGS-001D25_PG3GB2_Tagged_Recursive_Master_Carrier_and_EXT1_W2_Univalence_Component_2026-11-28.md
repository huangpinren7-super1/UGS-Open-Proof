# UGS-001D25 — PG-3G-B2/B3: Tagged Recursive Master Carrier, the EXT1–W2 Univalence Component, and the Global Descent Lock

日期：2026-11-28  
分支：`research/cce-088-first-connector-bridge`  
前置 HEAD：`3066ae984590a9de26e0a62bb7457810ad4d72a5`（UGS-001D24）  
写入范围：仅 `CCE test/`  
执行边界：不运行 Actions、runner 或 interval engine；不重算 W2 76 pair / 166 triple overlaps；不重推 A7-2C/2D/2E 三代坐标桥；不修改冻结 SCG/HCWS 文件。

## 0. 本轮结论

本轮对 UGS-001 至 UGS-001D24、A7-ATLAS-2F/2G、A7/A8-alpha source-atlas contract、FINAL-092 及 A6-3–A6-8 的历史结果作了结构性合并。得到一个可以严格证明、并且比“共同生成器只是一个猜想”更强的闭合层：

[
\boxed{\textbf{UGS Tagged Recursive Master-Carrier Theorem}}
]

其内容是：对任意可数登记的 source-context family，只要每个 context 的原始 source space 是 standard Borel、局部有限深度生成核是 Borel，便可将它们组成一个标准 Borel 的 tagged coproduct carrier；每个 context 的递归生成在该载体上按 fibrewise 方式统一运行，且原始 source identity、owner genealogy、各自分母、measure 与 residual mass 均逐 fibre 原样保留。只有登记过的 source-preserving morphisms 才允许跨 fibre 识别。

在这个共同 carrier 中，EXT1/M_E 与 W2 的共同 ordered 101-parent 三代 fibre 已经给出一条真实 R1 source-isomorphism 边。A7-2D/2E 提供任意有限深度的物理 source/kernel naturality；UGS-001D24 再把该桥在指定 XB01 registered cell 上提升到已解析的 typed occurrence/pointer/segment/root 子图。因此，该连通分量上的 source-isomorphism quotient 是标准 Borel，并且其测度下降不改变共同 fibre 的原始分母。

**这关闭了“共同递归母载体如何存在”这一层，也关闭了 EXT1–W2 指定共同源连通分量的局部 master-source quotient。** 但它没有证明所有 M-base、partition、graft、restart genealogy 都属于同一个 R1 等价类。全局 PG-3G-B 的“全家族 source univalence”与 PG-3G-C 的“全局母测度下降/残差穷尽”仍须保持 OPEN。

本轮最重要的结构性结论：

> UGS 的全局对象应当先是一个带 family tag 的递归源载体；source univalence 是这个载体上由真实 R1 morphisms 生成的局部等价关系，而不是预先把所有 family ID 认成同一个 ID。自指递归统一的是生成律；物理源身份仍由 raw source anchor 与 owner genealogy 决定。

---

## 1. 历史材料与版本核验

### 1.1 UGS 命题系列

本轮沿活动分支核对 UGS-001、001A、001B、001C、001D0–D24。七项 UGS-P1–P7 的逻辑位置统一为：

1. P1：约束候选与唯一 active realization；
2. P2：ordered conditional kernel 与 denominator tower；
3. P3：fresh primitive birth 的 source-coordinate increment；
4. P4：primitive owner-once 与 branch-bundle pushforward；
5. P5：完整 active/residual history 上的 self-observation–prediction–generation；
6. P6：观察、source law、selector、目标更新与生成都内生于完整状态；
7. P7：可数分支的 source accounting、owner quotient 与有符号高阶组合抵消。

001A–C 已把这些命题放入统一 typed state / Borel kernel 形式；D12 给出 source-quotient factorization criterion；D13 证明共同 source quotient 不能仅由“生成器确定”推出，必须有 branch-blind/common-source factorization；D18 关闭固定共同母源 fibre 的 W-history atlas exhaustion 与 residual-mass identity；D19–20 关闭指定第三代 owner/source-map crosswalk；D21 关闭固定 W2 atlas 的 scoped transition/cocycle；D22 建立 R1–R5 分类；D23 找到 EXT1/W2 有限深度共同物理源桥；D24 完成 M_E canonical anchor 与 XB01 resolved typed lift。

### 1.2 A7/A8-alpha 与 A7-2G 的关键约束

A7/A8-alpha 明确要求：
- source contexts 是带身份的对象；
- master carrier 上的 primitive-source embeddings 必须保持 raw coordinates、source IDs、owner identities、visible-label conditioning、factorial convention 与 producer provenance；
- overlap map 必须有 Borel inverse、owner-preserving transition 与 triple cocycle；
- countable disjointification 必须有固定枚举；
- 未识别 context 必须保持 tagged component；
- 不同 denominator 不得相加或等同，除非存在 source-preserving bridge。

A7-2G 的 UCL-0 至 UCL-7 则要求 common carrier、source atlas、owner/pointer genealogy、common conditional measure、complete typed transducer、residual-spine preservation、projective/commuting squares 与 countable mass closure 联合通过。UCL 不是“残差归零”门；未解析 residual 可以保留，但不得丢失、重复计费或错误归一化。

### 1.3 当前 source-context registry 的真实边界

活动分支的 A7/A8-alpha registry 至少明确登记：
- W2/W2.w2：(M_D/\pi_*/N=101/p=0/W2.w2)，完整源测度与唯一 (D_3(Y))；
- EXT1/618D：独立 exact-count/Palm source context，使用自身 (Z_\epsilon(F_{M_E})) 或相应 exact-count normalizer；
- RA-015 selected frontier：W2 源的一个 pinned restriction，未覆盖的 (71/200) 仍保留为 unregistered residual。

RA-015 不是新的独立母源；它是 W2 fibre 的限制。A/B/C1/C2 是 W2 外层 partition sectors，也不能因命名不同而变成独立 mother sources。M_E 由 A6-7 恢复为 EXT1 ordered two-birth Campbell source 的 103-label parent；D24 已把它接到 A7-2D 的 EXT1 depth-3 extension。

---

## 2. 定义：登记源家族的 tagged master carrier

设 \(\mathcal C_{\rm reg}\) 是可数登记的 source-context identifiers，赋予离散标准 Borel 结构。每个 (c\in\mathcal C_{\rm reg}) 带有：

- standard Borel primitive source space \((\Omega_c,\mathcal B_c)\)；
- 原始有限源测度 \(\nu_c\)，或在需要时明确的 \(\sigma\)-finite source measure；
- 自己的原始 denominator \(D_c\) 与 parent-indexed conditional kernel；
- 完整 typed state \(\mathsf X_n(c)\)，含 source-ID、owner registry、active history、residual spine、C/O、pointer/segment/root、restart/suffix 与 continuation fields；
- 已登记的有限深度 Borel generation kernel \(G_n^c\)，其输出包含 active 与 typed residual destinations。

定义 tagged coproduct：

[
\widehat\Omega
=\bigsqcup_{c\in\mathcal C_{\rm reg}}\{c\}\times\Omega_c,
\qquad
\widehat\mathsf X_n
=\bigsqcup_{c\in\mathcal C_{\rm reg}}\{c\}\times\mathsf X_n(c).
\tag{2.1}
]

定义不作 family-specific renormalization 的直和测度：

[
\widehat\nu(A)
=\sum_{c\in\mathcal C_{\rm reg}}
\nu_c(A_c),\qquad
A_c=\{x:(c,x)\in A\}.
\tag{2.2}
]

若每个 \(\nu_c\) 有限，则 \(\widehat\nu\) 是 \(\sigma\)-finite；每个 fibre 的原始质量原封不动：

[
\widehat\nu(\{c\}\times\Omega_c)=\nu_c(\Omega_c)=D_c.
\tag{2.3}
]

这里没有定义一个新的归一化概率分母，也没有把 (D_{W2})、(Z_\epsilon(F_{M_E}))、Palm normalizer 或其他 context denominator 互相相加后再归一化。直和测度只是把带 tag 的独立 source components 放在一个可测空间中。

**标准 Borel 性。** 可数个 standard Borel spaces 的可数不交并仍是 standard Borel；故 \(\widehat\Omega\) 与 \(\widehat\mathsf X_n\) 是 standard Borel。

---

## 3. 定理一：UGS Tagged Recursive Master-Carrier Theorem

**假设。**

(T1) \(\mathcal C_{\rm reg}\) 可数；每个 \(\Omega_c\)、\(\mathsf X_n(c)\)、primitive-mark space 与 residual-tag space 均 standard Borel。

(T2) 对每个已登记 context (c)，局部 observation、ordered extension、first-root/C-O transducer、typed residual totalizer 与完整有限深度 generation kernel 均为 Borel。

(T3) 每个局部 generation row 使用其自身真实 parent-dependent conditional kernel；fresh primitive owner 只引入一次 source integration；branch/occurrence/pointer/restart records 是同一 owner kernel 的联合推前。

(T4) 每个 context 的 active 与 residual destinations 在其原始 source space 内互斥、可测；未解析字段进入 typed residual，而不是从状态空间删除。

(T5) 仅当一个跨 context map 已有 source-preserving receipt 时，才允许它作为 master carrier 上的 cross-fibre morphism；未登记或未证明的关系保持不同 tags。

**结论。**

(a) \(\widehat\Omega\) 与每个 \(\widehat\mathsf X_n\) 为 standard Borel spaces。

(b) 局部 generation kernels 组成 fibre-preserving 的 Borel kernel：

[
\widehat G_n((c,x),\{c\}\times B)=G_n^c(x,B),
\qquad
\widehat G_n((c,x),\{c'\}\times B)=0\quad(c'\ne c),
\tag{3.1}
]

除非另有已登记 cross-family transition。

(c) 直和测度按 fibre 推进：

[
\widehat\nu_{n+1}
=\widehat\nu_n\widehat G_n
\quad\Longleftrightarrow\quad
\nu_{n+1}^c=\nu_n^cG_n^c
\ \,\text{for every }c.
\tag{3.2}
]

(d) 每个 context 的原始 denominator 保持为其 fibre mass；不会因加入其他 family 而改变。

(e) 对每个可数 typed residual partition，直和 residual measure 满足 Tonelli 可加性：

[
\widehat\nu(\widehat R)
=\sum_c\nu_c(R_c),
\tag{3.3}
]

且每个 residual 子项继续保留其原 source tag、owner genealogy 与原始 denominator provenance。

(f) 此构造不会自动把不同 context 变成 R1；R2/R3/R4 关系仍分别保留为 partition、ordered extension 与独立 genealogy。

**证明。**

(a) 由可数标准 Borel 空间的可数不交并定理。

(b) 对每个固定 (c)，(G_n^c) 是 Borel Markov kernel。由于 tag space 可数离散，按 (c) 分段定义的 \(\widehat G_n\) 可测；其总质量在每个 fibre 内仍为 1（或保持声明的完整有限测度 kernel 约定）。跨 fibre 质量为零，除非显式给出 transition。

(c) 对任意非负 Borel 函数 (f)，
[
\int f\,d(\widehat\nu_n\widehat G_n)
=\sum_c\int_{\Omega_c}\int f(c,y)G_n^c(x,dy)\nu_n^c(dx)
=\sum_c\int f(c,y)\nu_{n+1}^c(dy),
]
由 Tonelli 定理交换可数和与积分，得 (3.2)。

(d) 取集合 \(\{c\}\times\Omega_c\) 即得 (2.3)，所以没有跨 family 的静态归一化。

(e) 对互斥可数 Borel residual atoms 再用 Tonelli；未解析 residual 是真实子测度，不要求为零。

(f) 由定义，未登记 morphism 的 fibre transition 为零且 tags 不被识别。相同生成语法不是 source identity 的证明。证毕。

**解释。** 这是一个真正的全登记家族共同递归承载定理。它把 UGS 的循环内生生成机制统一到一个 source-context-indexed master carrier，同时保留不同母源的独立身份。它关闭 UCL-0 的 tagged-carrier 部分，并为 UCL-1/UCL-3/UCL-7 提供全局可测的承载形式；但这些门的“跨 fibre univalence/cocycle/完整测度下降”部分仍由真实 morphism receipts 决定。

---

## 4. 定理二：EXT1–W2 共同三代源连通分量的标准 Borel quotient

令 \(\Omega_E^{(3),Y}\) 与 \(\Omega_{W2}^{(3),Y}\) 为 A7-2D 中同一个 ordered 101-visible parent (Y) 上的 EXT1/W2 三代 physical source fibres。由 A7-2D：

[
\Phi_{E\to W}^{(3)}:
\Omega_E^{(3),Y}\longrightarrow\Omega_{W2}^{(3),Y}
]

是 Borel 双射，其逆为 Borel，保持 raw ordered physical tuple \((Y,d_1,d_2,d_3)\)、物理 marks 与 primitive owners；坐标 Jacobian 为 (+1)。在同一 parent-dependent grand-canonical residual conditional law 下：

[
(\Phi_{E\to W}^{(3)})_*\nu_E^{(3),Y}
=\nu_{W2}^{(3),Y},
\qquad RN=1.
\tag{4.1}
]

D24 已证明：在指定 XB01 registered occurrence domain 上，T/eA/eT、P/eQ/eQ2 与三条 post-e23 P-side C 的 resolved geometry/pointer/segment/root 子记录构成同一 source-ID/owner-preserving typed map；未解析的 source-variable ID、O occurrence ID 与 stable suffix ID 仍保留为 residual。

定义仅由该真实双向 map 生成的关系：

[
x\sim_{EW}y
\iff
y=\Phi_{E\to W}^{(3)}(x)
\quad\text{或}\quad
x=(\Phi_{E\to W}^{(3)})^{-1}(y),
\tag{4.2}
]

并在各自 fibre 内加入恒等关系。则：

**定理。** \(\sim_{EW}\) 在该共同 source fibre 的不交并上是 Borel 等价关系；商空间可由任一侧的 EXT1 source fibre 表示，因而是 standard Borel。共同测度 \(\bar\nu\) 唯一满足

[
q_*\bar\nu=\nu_E^{(3),Y}
\quad\text{and}\quad
q_*\bar\nu=\nu_{W2}^{(3),Y}
\]

（经相应 canonical identifications）；共同 fibre denominator 不变。对 D24 的 resolved XB01 typed subrecord，typed constructor 可下降到该 quotient；未解析字段仍作为 residual tag 下降，不得补猜。

**证明。** 由 Borel 双射及 Borel 逆，图像关系是 Borel；等价类恰为每个 (x) 与其唯一 image 的二点类（若在 disjoint union 中表示），故 quotient 与 EXT1 fibre Borel 同构。由 (4.1) 测度在两种表示下相同，故测度下降唯一。typed descent 只在 D24 声明的 resolved domain 上使用字段级自然性；其余字段以相同 residual provenance 保留。证毕。

**范围：** 该 quotient 是 EXT1/W2 共同 101-parent 三代 source component 的局部 master quotient，不是全部 M-base、所有 partition/graft/restart 的全局 quotient。

---

## 5. 定理三：有限深度递归生成的跨表示自然性

设 \(\Phi_n\) 是两种 source representation 在第 (n) 代的 Borel isomorphism，且对每一步有：

[
\Phi_{n+1}\circ G_n^E
=G_n^W\circ\Phi_n,
\qquad
(\Phi_n)_*\nu_n^E=\nu_n^W.
\tag{5.1}
]

则由归纳法，对任意有限 (N)，有限深度路径联合律在两表示间 intertwine，且 owner-once、完整分母与 typed residual lineage 均保持。基步为给定的 source isomorphism；归纳步使用 kernel intertwining 与标准 Borel kernel composition。A7-2E 已在 EXT1/W2 ordered-birth tower 上给出物理 source/conditional-kernel 版本；D24 将 typed naturality 具体化到指定 XB01 resolved occurrence domain。

这说明自指递归不是只在单一代上成立的坐标巧合：在已登记的 EXT1/W2 共同源 component 上，同一生成律沿有限深度反复自然。它仍不说明两个不同初始 mother sources 自动成为同一 source point。

---

## 6. R1–R5 在共同 carrier 上的严格分层

在 \(\widehat\Omega\) 上，跨 family 关系只能按证据分类：

| 关系 | 在 tagged carrier 上的含义 | 允许操作 |
|---|---|---|
| R1 同源重表示 | 已有双向 source-preserving Borel isomorphism 的共同源子域 | 允许 transition、inverse、measure intertwining、真实 triple cocycle |
| R2 互斥 partition | 同一 fibre 的互斥 Borel subsets | 只作 disjointification 与同分母质量分账 |
| R3 有序条件扩张 | parent fibre 到 child fibre 的真实 conditional extension | 只作 parent-dependent kernel extension，不取逆冒充等价 |
| R4 不同母源/restart genealogy | 不同 tags，尚无共同 embedding | 保留各自 source ID、分母、owner 与 residual |
| R5 真实共同三重源 | 三个 family 有同一个已登记共同 source preimage | 才定义 pair transitions 并检查 triple cocycle |

一个特别重要的推论：同一个生成器作用于两个不同初始 source objects，只能推出“同一递归规则”，不能推出“同一个物理源点”。初始条件、source provenance 或 parent measure 不同，仍然可以产生不同的合法 genealogy。自指循环提供的是生成结构的共同上层；source univalence 必须由具体 R1 maps 证明。

---

## 7. 当前已闭合层与全局未闭合层

### 7.1 本轮可标记完成的层

| 门 | 状态 | 证据范围 |
|---|---|---|
| UGS-P1–P7 统一 typed-state / generator schema | PASS_CONDITIONAL_THEOREM_FORMALIZED | UGS-001A/B/C、A7-2F/2G；强全域版本仍有各自 gates |
| 可数登记 contexts 的 tagged standard-Borel carrier | PASS_THEOREM | 定理一；对每个登记 context 的局部 Borel/kernel 假设 |
| fibrewise recursion 与 denominator preservation | PASS_THEOREM | 定理一；不跨 fibre 归一化 |
| EXT1/W2 三代 physical source isomorphism | PASS_CONDITIONAL | A7-2D/2E，固定共同 parent 与同一 residual law |
| M_E canonical anchor ↔ EXT1 depth-2 parent | PASS_CONDITIONAL_CANONICAL_ANCHOR | A6-7 与 UGS-001D24 |
| EXT1/W2 局部 standard-Borel source quotient | PASS_SCOPED | 定理二，指定共同 101-parent 三代 fibre |
| XB01 resolved typed-lift naturality | PASS_LOCAL_REGISTERED_CELL | UGS-001D24；unresolved IDs 仍为 typed residual |
| 全部 family 的 global source univalence | OPEN | 尚无全家族 embedding/inverse/cocycle |
| 全部 restart/graft genealogy 的 common-source descent | OPEN | A6-6 仍有 all dormant subtype/restarted cross-parent chart gluing OPEN |
| global (D_{all})、跨 context RN cocycle 与 A8-beta finite total mass | OPEN | A7/A8-alpha registry |
| UCL-0…7 联合锁 | OPEN | 不允许用单项 PASS 替代联合通过 |

### 7.2 为什么还不能宣布 PG-3G-B 全局 PASS

目前仍缺少下列真实 source-native 证据：

1. 每个 M-base / (pi_*) / count context 的 raw mother-source anchor 与 producer provenance；
2. W2 的 A3/C1/C2 与其他母源之间，究竟是 R1、R2、R3 还是 R4 的逐项分类；
3. graft、restart、dormant、detached、isolated、rootless、terminal/no-birth、neutral/charged、condition-excluded 与 unresolved subtypes 的 source-ID/owner/pointer/segment/root/selector genealogy；
4. 对每条声称 R1 的跨家族边，完整 Borel inverse、source-measure/RN intertwining 与真实共同三重源 cocycle；
5. 所有母源的原始分母与共同 reference measure 的可测 fibre version；不得把 (D_D(Y))、(D_E(Y))、(D_3(Y))、(Z_\epsilon(F_{M_E})) 或 Palm normalizer 擅自等同；
6. 标准 Borel global quotient 的 smoothness/可数分离条件；
7. 全部 active/residual atoms 的可数穷尽、完整 continuation row、同一母测度下的质量守恒与 finite-total-mass 证明。

这些 OPEN 不是“已经证明不可能连接”；它们是尚未被 source-native receipt 证明可连接。必须保留独立 tags 与分母。

---

## 8. 对“一个真实实例足以证明循环结构”的准确数学结论

M_E/EXT1/W2 实例已经证明了以下存在性命题：

[
\exists\;\text{真实 source fibre，使得 self-observation}
\;\to\;\text{ordered extension}
\;\to\;\text{typed history update}
\;\to\;\text{下一代 self-observation}
]

在共同 physical source、真实 parent-dependent kernel、owner-once 与 resolved typed record domain 上闭合。

这足以证明 UGS 自指递归结构不是纯粹形式比喻，而是 CCE 中一个真实可测数学实例。它还为其他 family 提供了**共同生成器的标准接口**：每个新 family 只需给出自己的 source anchor、kernel、owner map、typed transducer 与 residual destinations，再证明其与该接口自然相容。

但逻辑上，存在一个实例不能单独证明所有其他母源都满足同样假设。因此全局推广应采用“统一接口 + 每个 family 的 source-preserving admission theorem”，而不是从一个实例直接全称化。这样既尊重循环内生结构，也不牺牲全域证明的严谨性。

---

## 9. 下一实际闭合门：B2-MDME-03A — Restart-Genealogy Admission

本轮不再重做 D24 的 M_E anchor 或 XB01 三条 P-side C pointers。下一步直接以已闭合的 EXT1/W2 component 为标准接口，审计 A6-6/A6-7 与 FINAL-086/087/088/089 的 restart genealogy：

1. 以 raw parent tuple + source-law provenance + primitive owner registry 为 key，枚举每一种 restart parent；
2. 判定 restart edge 是 R1 同源重表示、R3 ordered continuation，还是 R4 新 genealogy；
3. 对 R3 边恢复真实 parent-dependent conditional kernel 与 prefix/suffix projection，不伪造 inverse；
4. 对 R1 边要求双向 Borel source map、owner/pointer/segment/root 保持与 RN/cocycle；
5. 对没有 receipt 的 dormant subtype 保留 typed residual；
6. 将所有 restart destinations 放回原始分母，不新增 restart denominator。

**第一优先级不是“把 restart 全部并入 EXT1/W2”，而是证明每一条 restart edge 的正确类型。** 一旦所有 restart edge 都能进入该 tagged carrier，UCL-0 与 source-history carrier 层就不再是障碍；剩余问题将精确收缩为 R1 quotient、完整条件核和 global mass descent。

---

## 10. 正式定理状态

本报告新增并证明：

[
\boxed{
\text{Countable tagged UGS source families}
\Longrightarrow
\text{one standard-Borel recursive master carrier}
}
]

并在真实 EXT1/W2 三代共同源 component 上证明：

[
\boxed{
\text{source-preserving Borel isomorphism}
+\text{RN}=1
+\text{typed naturality on resolved XB01 domain}
\Longrightarrow
\text{standard-Borel local master quotient}.
}
]

因此，**UGS 的“共同递归生成载体”层已获得严格定理；PG-3G-B 的“全体母源 univalence”与 PG-3G-C 的“全局 measure descent”仍 OPEN。** 这是一项真实的结构性闭合，而不是用共同生成器的语言掩盖尚未建立的跨母源映射。
