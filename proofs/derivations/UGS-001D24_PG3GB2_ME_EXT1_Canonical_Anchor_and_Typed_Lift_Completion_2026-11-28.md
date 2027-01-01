# UGS-001D24 — PG-3G-B2: M_E/EXT1 Canonical Anchor and Unified Typed-Lift Completion

日期：2026-11-28  
分支：research/cce-088-first-connector-bridge  
承接：UGS-001D19–001D23；A7-ATLAS-2C/2D/2E/2F/2G；A6-3–A6-7B；XB03D；FINAL-073/084/085/085A/086；CCE-218/294。  
边界：仅写 CCE test/；不修改 HCWS/SCG 冻结理论；不运行 runner、Actions 或 interval engine。

## 0. 本轮裁决

本轮完成 B2-MDME-02 的两项任务，但严格区分局部实例闭合与全局母源闭合：

1. **M_E canonical mother-source anchor ↔ A7-2D EXT1 anchor：PASS_CONDITIONAL_CANONICAL_SOURCE_ANCHOR。** A6-7 已恢复 M_E 为 EXT1 ordered two-birth Campbell source 的 103-label raw parent \(M_E=(Y,d_1,d_2)\)。A7-2D 的 EXT1 三代 source 是该 depth-2 parent 在同一 residual hard-core law 下再暴露一个有序第三 mark \(z_3=(x_{d_3}^0,v_3)\) 的 depth-3 extension。对应由 raw ordered physical tuple 与 parent/suffix Campbell disintegration 建立，不依赖 namespaced hash 字符串逐字相等。
2. **XB01 W2 三代 typed-record map：PASS_LOCAL_REGISTERED_CELL_TYPED_LIFT。** T/eA、T/eT、P/eQ、P/eQ2 与三条 post-e23 P-side C 记录已合并为同一 source-ID/owner/event/pointer/segment/root/restart record map。FINAL-085A 最终 erratum 已修正 ordinal-3 的 d1 incoming pointer，并区分 prior two-birth eQ2 与 post-e23 三代 O occurrence。三条 P-side C 的 geometry IDs、incoming/outgoing pointers/segments、root receipts 与 F-R-F 均有精确记录。
3. **显式保留的 typed residual：** post-e23 O occurrence/source-variable ID、d2/d3 source-variable IDs、稳定 suffix ID，以及完整 CCE-294 occurrence identity 的跨 context serialization。它们不阻止已解析 pointer/segment/root 子图闭合，但不得伪造或清零。
4. **Global master-source univalence：OPEN。** 本轮只闭合 M_E/EXT1 真实三代实例；尚未把所有 UGS mother sources、其他 M-base、graft/partition 与全部 restart genealogies 接入同一 source atlas。

不重推三代坐标/Jacobian/条件 partition ratio，不重算 W2 76 pair / 166 triple overlaps。

---

## 1. M_E canonical anchor：恢复原始构造

### 1.1 A6-7 的 canonical parent

A6-7 §0、§2 已明确：EXT1 ordered two-birth Campbell source 将
\[
Y=(a_0,\ldots,a_{99},b)
\]
与两个有序 residual physical marks \(d_1,d_2\) 合成为 103-label parent
\[
\boxed{M_E=(Y,d_1,d_2),\quad |M_E|=103.}
\]
source identity 是 raw ordered parent tuple / physical phase points，不是 occurrence hash，也不是 T/P alias。

A6-7 的 parent-indexed common carrier 为
\[
\Pi_{103}(dM,d\eta')
=
\frac{\mu^{103}}{Z_\epsilon(\varnothing)}
\mathbf1_{\rm hc}(M)
\prod_{\lambda\in L_{M_E}}f_0(z_\lambda)\,dM\,
\mathfrak G_{\epsilon,F_M}(d\eta'),
\]
并按 parent projection disintegrate：
\[
\Pi_{103}(dM,d\eta')=\beta_E(dM)\kappa_E^M(d\eta'),
\]
\[
\beta_E(dM)=
\frac{\mu^{103}}{Z_\epsilon(\varnothing)}
\mathbf1_{\rm hc}(M)
\prod_{\lambda\in L_{M_E}}f_0(z_\lambda)
Z_E(M)\,dM,\qquad
\kappa_E^M(d\eta')=
\frac{\mathfrak G_{\epsilon,F_M}(d\eta')}{Z_E(M)},
\]
其中 \(Z_E(M)=Z_\epsilon(F_M)\)。这是 M_E 的 canonical mother-source anchor 及真实 suffix conditional law。

D-star map \(\xi\mapsto M_E(\xi)\) 在已注册 chart 上是 source-ID-preserving Borel embedding；D-star 坐标表示 raw parent，不替代 raw owner。此为 scoped chart receipt，不表示所有 M_E parents 均被该 chart 覆盖。

### 1.2 与 A7-2D EXT1 anchor 的对应

A7-2D 使用同一个 ordered visible parent \(Y\)，EXT1 三代 source 由有序物理 marks
\[
z_j=(x_{d_j}^0,v_j),\quad j=1,2,3
\]
构成。前两代 \((Y,z_1,z_2)\) 正是 A6-7 的 103-label raw parent \(M_E=(Y,d_1,d_2)\)。第三代不是外加母源，而是从 M_E 的 residual suffix 按 ordered factorial convention 暴露的下一个 primitive mark \(z_3\)。

定义
\[
\mathfrak a_E^{(2)}:
(Y,z_1,z_2;\eta')
\longmapsto
(M_E=(Y,d_1,d_2);\eta'),
\]
其中 \(d_j\) 与 \(z_j\) 是同一 raw physical phase point，顺序保持。逆映射只恢复 EXT1 的 mark 命名。该 map 在 ordered hard-core chamber 上 Borel、双向并保持 raw owners；无序 suffix 的 canonical Borel representative 由 EXT1 source-owner registry 给出。

第三代是
\[
\mathfrak G_E^{(3)}
=\operatorname{Ext}(M_E;z_3,Q^E_{3|1,2}),\qquad
\nu_E^{(3),Y}=\nu_E^{(2),Y}Q^E_{3|1,2}.
\]
它是 A6-7 parent/suffix carrier 的第三个 ordered birth-slot 条件扩张，不把 W2 的 M_D ID、D_3(Y) 或 owner hash 移植给 EXT1。

### 命题 1.1（M_E–A7-2D EXT1 canonical anchor correspondence）

若两侧使用同一 ordered physical parent \(Y\)、同一 raw ordered marks \((z_1,z_2)\)，A6-7 的 \(\kappa_E^M\) 与 A7-2D 第三次插入来自同一个 grand-canonical residual hard-core source law，且第三代保留同一 ordered factorial convention 与 parent-dependent forbidden-set/conditional residual ratio，则 \(M_E=(Y,d_1,d_2)\) 是 A7-2D EXT1 三代 source 的 canonical depth-2 mother anchor；第三代是该 anchor 的真实 ordered conditional extension。

**证明。** A6-7 的 \(\Pi_{103}=\beta_E\kappa_E^M\) 是先暴露 \((Y,z_1,z_2)\) 后保留完整 suffix 的 Campbell–Mecke disintegration。对 suffix 中下一 fresh mark 作一次 ordered factorial exposure，即得到 depth-3 extension；其条件密度正是 A7-2D 使用的 grand-canonical residual insertion kernel。忘却第三 mark 即恢复 parent projection。两侧 raw physical tuple 与 suffix source point 不变，故 source identity 与 owner genealogy 保持。证毕。

**命名边界：** 这是 raw physical source-anchor correspondence，不声称 EXT1、M_E、W2 三套 namespaced source-ID/hash 字符串相等。

### 1.3 UGS 的内生自指循环

该实例上的递归结构为
\[
\boxed{
\mathfrak G_{n+1}=\operatorname{Ext}(\mathfrak G_n;z_{n+1},Q_{n+1|n}),
\quad
h_{n+1}=\mathcal T(\mathcal O(h_n),z_{n+1},Q_{n+1|n}).
}
\]
\(\mathcal O\) 读取同一 history state 的 source-ID、owner ledger、active pointer frontier、C/O state、first-root chronology 与 residual spine；\(\mathcal T\) 在同一 source point 上生成后继 typed record 或显式 residual。生成后的记录又成为下一轮内部观察的输入。A6-7 的 M_E depth-2 parent 与 A7-2D depth-3 child 是这个循环的真实实例。

所以这里不是先假定一个外在 master source 再粘贴事件；共同源由原始 source law、owner-once exposure、条件核和 typed-state recursion 内生构造。该实例证明一个真实跨家族三代 source 上的局部自然性，但不证明所有 UGS families 已属于同一 source equivalence class。

---

## 2. 统一 typed-record map

固定 XB01 W2 registered source cell
\[
\mathsf X_{\rm XB01}^{(3)}\subseteq\Omega_{W2}^{(3),Y},\qquad
\nu_3^Y=\nu_2^YQ^Y_{3|1,2},\qquad
D_3(Y)=D_{W2}^{(3)}(Y).
\]
统一记录包含 source/context、physical marks、primitive owners、event/action keys、geometry IDs、incoming/outgoing pointers、segments、root receipts、C/O states、restart lineage 与 residual tags：
\[
\mathcal T_{\rm XB01}:
\mathsf X_{\rm XB01}^{(3)}
\longrightarrow
\mathsf R_{\rm resolved}\dot\cup\mathsf R_{\rm typed\ residual}.
\]
同一 source point 的多条 occurrence 是一条联合记录，不是多个 source atoms；全部字段沿用唯一 \(D_3(Y)\)。

### 2.1 Source / owner header

| 字段 | canonical record | 状态 |
|---|---|---|
| W2 mother source | M_D / pi_* / N=101 / p=0 / W2.w2；SHA-256 40aaf8e4c7a1a2f34668caf7101e5a3bbc63bb4910e549fa480d476def1e51f | PASS |
| source measure / denominator | \(\nu_3^Y=\nu_2^YQ^Y_{3|1,2}\)，\(D_3(Y)=D_{W2}^{(3)}(Y)\) | PASS |
| d1 owner | inherited parent birth owner REL@05fcd65672ca16941dd7；EXT1 raw owner is same physical mark | PASS_PHYSICAL_OWNER |
| d2 owner | REL@59e89db43037b752c77c + BIRTH.V@37f861e8f2ba57288739 | PASS_ONCE |
| d3 owner | REL@43c2f52483a83027278d + BIRTH.V@3a2322b67b711aea1fd8 | PASS_ONCE |
| T/P occurrences | T/P branches reference the same primitive owners | PASS |

W2 mother SHA 是 W2 ledger ID，不替代 EXT1 raw M_E tuple；跨 family anchor 由命题 1.1 的 physical tuple map 建立。

### 2.2 T-side：eA / eT reverse-C receipts

FINAL-084 已将两条 T reverse-C receipt 精确 join 到 CCE-173/190：

| event | geometry ID | incoming segments | outgoing segments | incoming pointers | outgoing pointers | root |
|---|---|---|---|---|---|---|
| eA^T:C(a0,a1) | occ:04359885e00afb46073aa3be | T:a0-after-eT-C; T:a1-after-p1-rest | T:a0-after-eA-C; T:a1-after-eA-C | C:occ:f0a54595c875f307cf0c4bfc:a0; physical-line:a1:after-p1-rest | C:occ:04359885e00afb46073aa3be:a0; C:occ:04359885e00afb46073aa3be:a1 | incoming-lower-root |
| eT^T:C(a0,c) | occ:f0a54595c875f307cf0c4bfc | T:a0-after-e0-C; T:c-before-eT | T:a0-after-eT-C; T:c-after-eT-C | physical-line:a0:T-after-e0-C; physical-line:c:initial-free | C:occ:f0a54595c875f307cf0c4bfc:a0; C:occ:f0a54595c875f307cf0c4bfc:c | incoming-lower-root |

两条 reverse maps 是已登记 C update 的逐字段逆映射；不由 labels 推测 geometry 或 segment。

### 2.3 P-side：eQ / eQ2 O records 与上下文分离

O 不生成新 pointer 或 owner；它保持 incoming pointer/segment frontier 并登记 consumed-root key。必须区分两个 eQ2 上下文：

| occurrence | context / parent | consumed-root key | status |
|---|---|---|---|
| eQ | two-birth P prefix | (P,a0,P:a0-after-e0-O,d1,P:d-birth-line,tau_-) | PASS_EXACT_KEY_AND_IDENTITY |
| eQ2 prior two-birth receipt | P state after e12_P | (P,a0,P:a0-after-e0-O,d2,P:d2-after-e12_P-C,tau_-) | PASS_EXACT_PRIOR_CONTEXT |
| eQ2 post-e23 three-birth occurrence | P state after e23_P | (P,a0,P:a0-after-e0-O,d2,P:d2-after-e23_P-C,tau_-) | PASS_LOCAL_TYPED_O_TRANSITION_FIELDS |

第三行的 O transition 字段与前后 pointers/segments 已精确确定；但 occurrence ID 与 source-variable ID 尚未序列化，继续标记 UNRESOLVED_TYPED_RESIDUAL。不得把第二行旧 key 误贴到第三行。

### 2.4 三条 post-e23 P-side C：最终 geometry/pointer/segment/root

FINAL-085A 最终 erratum 优先于其初始正文与 FINAL-085。最终记录如下：

| occurrence | geometry ID | incoming pointer/segment | outgoing pointer/segment | root receipt |
|---|---|---|---|---|
| ordinal 1 a0\|d2 | occ:9fb9e24c270006b6b4407d1c | a0: physical-line:a0:P-after-e0-O / P:a0-after-e0-O; d2: C:occ:9c2fb251f920e27b7222d0c1:d2 / P:d2-after-e23_P-C | C:occ:9fb9e24c270006b6b4407d1c:a0; C:occ:9fb9e24c270006b6b4407d1c:d2 | relative [0.04004238098913,0.05053433214783]; absolute [1.13518941912744,1.14861748761076]; strict gap 1.8012498892121906 |
| ordinal 2 d2\|d3 | occ:445079799b83058a5dce3fb2 | d2: ordinal-1 output C:occ:9fb9e24c270006b6b4407d1c:d2; d3: C:occ:9c2fb251f920e27b7222d0c1:d3 / P:d3-after-e23_P-C | C:occ:445079799b83058a5dce3fb2:d2; C:occ:445079799b83058a5dce3fb2:d3 | relative [0.11685819986554,0.25607179176802]; absolute [1.25204761899298,1.40468927937878]; strict gap 1.5122344186541614 |
| ordinal 3 a1\|d1 | occ:79e825f904653f4d73508d73 | a1: physical-line:a1:after-p1-rest / T:a1-after-p1-rest; d1: C:occ:1981b30e4ec31fd6a9c8fd08:d1 / P:d1-after-e12_P-C | C:occ:79e825f904653f4d73508d73:a1; C:occ:79e825f904653f4d73508d73:d1 | relative [1.55480330534014,1.70779111259782]; absolute [2.80685092433313,3.11248039197659]; all other 20 pairs excluded |

**关键修正：** ordinal-3 的 d1 incoming pointer 必须是 e12_P 对 d1 执行 C 后的 child C:occ:1981b30e4ec31fd6a9c8fd08:d1，不能沿用 eCD 输出 C:occ:4e74d6432cb38b0474bc9289:d。因此正确 geometry ID 为 occ:79e825f904653f4d73508d73；早期 occ:22e00c6796c667635bd4d811 已被 supersede。

三条 P C 均有 source-native forward/reverse/forward pointer-segment identity：
\[
R_m(F_m(p_{\rm in}))=p_{\rm in},\qquad
F_m(R_m(F_m(p_{\rm in})))=F_m(p_{\rm in}),
\]
逐条 3/3 PASS_EXACT。这是具体 occurrence-level receipt，不只是 CCE-294 抽象算子恒等式。

### 2.5 Restart / suffix record

有序后继链为
\[
eCD_P\to e12_P\to e23_P\to eQ2_P:O
\to P_1(a_0,d_2)\to P_2(d_2,d_3)\to P_3(a_1,d_1).
\]
restart parent 为 P:e23_P post-event state。post-e23 O 保持 frontier；三条后续 C 依次更新 pointer frontier。d1、d2、d3 owner 各只积分一次。

restart parent、suffix chronology、六个 outgoing pointers 与同一 \(Q^Y_{3|1,2}\)/\(D_3(Y)\) provenance 已登记。稳定 serialized suffix ID、post-e23 O occurrence/source-variable ID 仍是 typed residual，不影响已解析 pointer graph。

---

## 3. Anchor-to-typed-lift exchange and theorem

令 \(\Phi_{E\to W}^{(3)}\) 为 A7-2D 已证明的 EXT1/W2 三代 source Borel isomorphism，\(\mathcal T_E,\mathcal T_W\) 为共同 source domain 上的 typed transducers。在已解析 XB01 occurrence domain 上，物理 tuple identity、owner-once correspondence 与 §2 的具体 W2 receipts 给出
\[
\boxed{
\mathcal T_W\circ\Phi_{E\to W}^{(3)}
=
\Psi_{E\to W}\circ\mathcal T_E
\quad\text{on the common resolved occurrence domain}.
}
\]
\(\Psi_{E\to W}\) 保持 physical marks、ordered owner slots、event chronology、C/O type、geometry/pointer/segment/root 字段；仅 source context / segment namespace 使用已登记 typed-field crosswalk。未解析 source-variable/suffix fields 在两侧均作为同一 raw source lineage 下的 residual tags 携带。

### 定理 3.1（M_E anchor-based three-generation typed-lift naturality）

在 (i) 命题 1.1 的 M_E ↔ EXT1 canonical anchor correspondence；(ii) A7-2D/2E 的共同 physical-source Borel isomorphism 与 parent-dependent conditional-kernel intertwining；(iii) XB01 registered cell 上 FINAL-084 与 FINAL-085A/086 的 exact typed pointer/root receipts；(iv) C/O transducer 对同一 occurrence metadata 的确定性更新；(v) 所有未解析 source-variable、suffix-ID 与未覆盖 source points 均保留为 typed residual 的条件下，M_E depth-2 mother source 的第三代扩张在 XB01 registered cell 上存在 source-ID/owner-preserving Borel typed-record map。其 resolved subrecord 对 T/eA/eT、P/eQ/eQ2 与三条 post-e23 P C occurrence 逐字段 natural；实际条件核仍为原 parent-dependent \(Q_{3|1,2}^Y\)，外层分母仍为 \(D_3(Y)\)，没有新增 branch/chart normalizer。

**证明。** 命题 1.1 给出 anchor map。A7-2D/2E 保证第三代 physical mark、条件核与 source measure 在 EXT1/W2 表示间自然。T/eA/eT 与 P/eQ/eQ2 字段由 FINAL-084 精确恢复；三条 post-e23 P C 的 geometry、pointer、segment、root 与 F-R-F 由 FINAL-085A 最终 erratum/registry 给出。CCE-294 的 C update 只依赖固定 occurrence metadata 与 incoming frontier；O update 保持 frontier 并登记 consumed-root key。故已解析字段组成同一个 Borel append-only typed map。未解析字段由显式 residual tag 扩充 codomain，使 map 在整个已登记 source cell 上全定义。所有记录是 \(\nu_3^Y\) 下同一 source point 的联合字段，故 measure lineage 与 \(D_3(Y)\) 不变。证毕。

**实例推论。** M_E/EXT1/W2 三代共同 source fibre 上，内部观察、约束选择、ordered birth、first-root/C-O update、pointer/segment update 与 suffix/restart continuation 已组织为同一递归生成对象；resolved XB01 record map 满足上述交换式。UGS 内生自指生成器由此拥有一个真实跨家族三代实例。

---

## 4. Gate ledger

| Gate | 状态 | 严格范围 |
|---|---|---|
| M_E canonical 103-parent raw source anchor | PASS | A6-7 / EXT1 ordered two-birth Campbell source |
| M_E ↔ A7-2D EXT1 depth-2 anchor | PASS_CONDITIONAL_CANONICAL_SOURCE_ANCHOR | 同一 ordered physical tuple 与同一 residual hard-core law；不要求 hash 字符串相等 |
| Third birth as endogenous extension of M_E | PASS_CONDITIONAL | 同一 parent-dependent conditional residual law / ordered factorial exposure |
| EXT1 ↔ W2 three-birth source map/kernel | PASS_CONDITIONAL | A7-2D/2E 既有结果；本轮未重算 |
| T eA/eT geometry-pointer-segment-root | PASS_EXACT | FINAL-084 |
| P eQ / prior eQ2 O consumed-key identity | PASS_EXACT | FINAL-084；保留旧上下文 |
| P post-e23 eQ2 O transition fields | PASS_LOCAL_TYPED_O_TRANSITION_FIELDS | FINAL-085A corrected registry；occurrence/source-variable ID residual |
| P post-e23 C geometry IDs | PASS_EXACT_3_OF_3 | FINAL-085A corrected registry |
| P post-e23 C incoming/outgoing pointers and segments | PASS_EXACT_3_OF_3 | 包含 ordinal-3 e12_P d1 child 修正 |
| P post-e23 C root receipts | PASS_LOCAL_3_OF_3 | FINAL-079 affine-germ/root receipts joined |
| P post-e23 C pointer/segment F-R-F | PASS_EXACT_3_OF_3 | FINAL-085A |
| d1/d2/d3 owner-once | PASS | T/P occurrences 不重复积分 |
| Stable suffix ID / d2,d3 source-variable IDs / post-e23 O occurrence ID | OPEN_TYPED_RESIDUAL | 已知字段保留，不伪造序列化身份 |
| All M-base / partition / graft / restart family embeddings | OPEN | 尚未逐 family 建立共同 source embedding |
| Global master-source quotient / univalence / mass descent | OPEN | 需要 UGS 全母源与 restart genealogy coverage/cocycle |

---

## 5. 全局门仍未闭合

本报告没有把一个实例偷换成 global univalence。后续要把同一个内生生成器接到：
- 所有 canonical mother-source families（各 M-base 与不同 \(\pi_*\)/count contexts）；
- B/C1/C2 与其他互斥 source partitions；
- graft / restart / parent-suffix genealogies；
- dormant、terminal、no-birth、neutral、charged、defect、condition-excluded 与 unresolved residual spines；
- 各 source embedding 的真实 overlap、inverse 与 triple cocycle；
- 原始母测度与全部 residual submeasures 的统一 descent，始终保留各自来源，不按 family/word/chart 重新归一化。

只有当这些 source maps 构成共同 standard-Borel master carrier、registered transitions 满足 typed cocycle、全部目的地在同一母测度下可数不交穷尽后，才可陈述 global master-source univalence theorem。当前仍 OPEN。

## 6. 下一门：B2-MDME-03 — UGS Mother-Source and Restart-Genealogy Descent

不重做 M_E/EXT1 anchor，也不重算 XB01 三条 P C pointer。下一门直接从本报告实例出发：
1. 以 raw ordered source tuple + source-law provenance 定义 family anchor，不以文件名/hash alias 作为等价关系；
2. 对每个 M-base / partition / graft / restart 判定 R1 source reparametrization、R2 same-mother disjoint partition、R3 ordered conditional extension、R4 distinct genealogy、R5 genuine triple overlap；
3. 为可接入 family 建立 source-preserving Borel embedding、实际 conditional kernel 与 same-denominator/residual measure receipt；
4. 对 restart residual spine 验证 parent/suffix projection、owner-once、C/O pointer continuation 与 chronology；
5. 只在真实共同 source preimage 上验证 inverse 与 triple cocycle；无法连接的 family 保留 tagged separate。

**目标定理（待 B2-MDME-03 闭合）：** UGS Global Master-Source Univalence and Recursive History Descent Theorem。当前不得标 PASS。

## 7. 历史证据

- A6-7：M_E=(Y,d1,d2)、\(\Pi_{103}=\beta_E\kappa_E^M\)、raw tuple source identity、D-star scoped embedding。
- A6-4/5/6：固定 M_E typed totalizer、parent/suffix RCP、residual spine、prefix/suffix crosswalk 与局部 chart gluing；不外推 all-parent。
- A7-ATLAS-2D/2E：EXT1/W2 三代共同 physical source Borel map、条件核自然性、有限深度 extension tower。
- FINAL-084：T eA/eT reverse-C 与 P eQ/eQ2 O consumed-key receipts。
- FINAL-085A + FINAL-086 erratum：P 三条 post-e23 C 最终 geometry/pointer/segment receipts；ordinal-3 d1 input 使用 e12_P child；post-e23 O key 与 prior two-birth O key 分离。
- XB03D：d2/d3 ordered source-tree、owner-once、T/P occurrence bundle 与 symbolic pointer parent chain。
- A7-ATLAS-2F/2G：内生自指 history system、typed residual spine 与 UCL gates；本报告只实例化其局部有限深度版本。

复核纪律：仅作历史证据迁移与解析拼接；未重算三代坐标/Jacobian/partition ratio、未重算 W2 overlaps、未执行 runner/Actions、未修改 HCWS/SCG 冻结理论。
