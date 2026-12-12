# UGS-001D1 — Unified Typed Record Schema and Historical Proposition Binding

日期：2026-11-27  
分支：`research/cce-088-first-connector-bridge`  
写入范围：仅 `CCE test/`；不修改 HCWS/SCG 冻结理论文件。  
前置：UGS-001、UGS-001A/B/C、UGS-001D0、A7-ATLAS-2G、CCE-264 RI01-XB03J/K/L/M、FINAL-081/082。  
本轮性质：历史命题的共同状态 schema 与接口绑定；不是新的局部生成公式，也不是全域闭合宣告。

---

## 0. 本轮总裁决

UGS-001D1 将 A7-ATLAS-2G 的完整状态分层与 XB03K 的 source-native record contract 合并为唯一 canonical schema。CCE-077、267、268、271、XB03J/K/L/M 不再作为互不相干的“命题模块”并排放置，而是分别成为同一状态对象上的：

- source-history disintegration；
- owner-quotient branch pushforward / cost cocycle；
- birth/no-birth complete stochastic extension；
- finite-frontier joint owner-incidence kernel；
- full-source outer partition / tagged history-or-residual totalizer；
- registered paired successor and residual-preserving refinement；
- detached / isolated / restart typed residual continuation interfaces。

本轮建立的是**共同类型系统与可核验的 binding contract**。在当前证据下，不能宣称这些模块已经全部在同一个实际母源样本上完成了全域粘合：特别是 CCE-077 的固定 M-skeleton source slice、CCE-267/268/271 的 W-family 条件核框架，与 XB03J–M 的固定 W2 三代源 `M_D / pi_* / N=101 / p=0 / W2.w2`，其 source-context identity 并未全部逐项证明。因此 schema 已统一，部分接口已接通，跨上下文 provenance gate 仍保留为 OPEN。

核心原则：

> **统一的是 record 类型、母源 lineage 规则、owner 身份规则与 residual 传递语义；不是把不同命题中的分母符号强行认作同一个数。**

---

## 1. Canonical UGS state schema

### 1.1 唯一状态对象

以 A7-ATLAS-2G 的
`X_n=(H_n^{act},R_n^{spine},T_n^{tag},K_n^{cont})`
为顶层结构，并用 XB03K 的 source-native fields 对每个记录作细化。统一记为：

[
\boxed{
\mathsf X_n=
(\mathsf C_n,\mathsf S_n,\mathsf H_n^{act},
\mathsf O_n,\mathsf P_n,\mathsf A_n,
\mathsf R_n^{spine},\mathsf T_n^{tag},\mathsf K_n^{cont})
}
\tag{1.1}
]

各字段是标准 Borel typed record 或可数标准 Borel disjoint union；字段值采用三值状态 `RESOLVED(value)`、`NOT_APPLICABLE(reason)`、`UNRESOLVED(reason, raw_payload)`。不得以 null/空字符串把“未知”伪装成“不适用”。

### 1.2 字段字典（canonical field registry）

| 字段 | 数学对象 / 必需内容 | 规范身份键 | 缺失时的处理 |
|---|---|---|---|
| `C_n` context | source context、母源配置、partition、N/p、word、observation endpoint、chart/sector、generation depth | `source_context_id` | context 不同不得拼接；记 `CONTEXT_JOIN_UNRESOLVED` |
| `S_n` source | mother source ID、primitive source marks、实际源测度 lineage、parent state、filtration、真实插入核 provenance | `mother_source_id + source_measure_id + source_cell_id` | 保留原始 marks 与 kernel provenance；禁止重抽/重建 source |
| `H_n^{act}` active history | 已物化的 typed event history、chronology、first-root/first-M receipt、event class、pre/post snapshots、suffix | `history_record_id` | 未物化不得造 event word；转 residual |
| `O_n` owner ledger | primitive owner、owner mark、owner integration、alias equivalence、branch bundle、owner status | `primitive_owner_id` | alias 未认证记 `OWNER_IDENTITY_UNRESOLVED`；不拆成多个 owner |
| `P_n` pointer/lineage | T/P branch、occurrence slot、physical pointer in/out、source-block identity、parent-child pointer join、O-consumed-root key | `source_block_id + pointer_id + occurrence_id` | 缺失记 `POINTER_JOIN_UNMAPPED`，不推断物理事件 |
| `A_n` action/geometry | M/I/O physical classification、geometry incidence、T/P action slots、C/O state and update | `physical_occurrence_id + action_slot_id` | M/I 不清楚记 `M_I_CLASS_UNRESOLVED`；不得由 action 字母推断 |
| `R_n^{spine}` residual spine | 原 source marks、owner genealogy、branch/pointer、已知 chronology、restart/slab/dormant lifetime、未完成 payload、residual mass reference | `source_cell_id + residual_record_id` | 必须保留；不得归零或无声删除 |
| `T_n^{tag}` typed status | active/residual/terminal/no-birth/stopped/tie/interface/grazing/rootless/detached/isolated/restart/unresolved 等互斥主标签及可重叠 flags | `tag_schema_version + tag_signature` | 用显式 `UNRESOLVED`；flags 不得误作互斥概率行 |
| `K_n^{cont}` continuation | parent-dependent conditional source kernel、filtration、kernel denominator provenance、后续可用性/吸收状态 | `parent_state_id + kernel_id + denominator_id` | 无合法 continuation receipt 时标 `CONTINUATION_KERNEL_UNRESOLVED` |

**XB03K 不可丢字段**被直接纳入以上 schema：mother source ID / M-base / partition / N / p / W2 word / endpoint；原始三代 marks；d1/d2/d3 primitive owners 与 aliases；T/P branch / occurrence / physical pointer；M/I classification；O-serial consumed-root key；restart/slab/parent/suffix；forest/M-skeleton/word/coarea/chart identifiers。

### 1.3 必须分开的三个“身份”

1. **Source identity**：哪个母源、哪个真实 source point/mark、属于哪个 source restriction。
2. **Owner identity**：哪个 primitive birth owner 被积分一次；aliases、T/P branches、geometry occurrences 均引用它。
3. **Occurrence identity**：某个物理或 decorated event 的 branch-local occurrence/action slot。

不得用 occurrence 数代替 owner 数；不得用 owner token 代替 source-cell provenance；不得因同一 owner 产生多个 occurrence 而复制 source measure。

---

## 2. 共同母源分母：一个 lineage，多个层次，不混同数值

本轮将 denominator provenance 拆成三层：

[
\boxed{
\mathfrak D_n=
(D_{\rm outer},\;D_{\rm parent},\;D_{\rm cell})
}
\tag{2.1}
]

- **Outer denominator** (D_{\rm outer})：对某一固定母源 source measure 的唯一总质量/归一化常数。XB03J/K/L/M 的固定 W2 三代对象为
  [
  \nu_3^Y=\nu_2^Y Q^Y_{3|1,2},\qquad
  D_3(Y)=\nu_3^Y(\Omega_3(Y)).
  ]
  五块 (Theta_{18},X_{A,3},X_B,X_{C1},X_{C2}) 及其所有子 cell、history/residual refinements 都使用同一个 (D_3(Y))。

- **Parent conditional denominator** (D_{\rm parent})：某个 parent state 下真实 grand-canonical residual partition function，例如 CCE-268/271 的 (Z_\epsilon(F_s))。它定义条件插入/空 patch 概率，不是另一个 sector 的 outer normalizer。

- **Cell restriction** (D_{\rm cell})：同一 (
u) 在 Borel source cell 上的限制质量 (
u|_E)。它不是新的归一化常数；若需要条件化，条件化分母必须显式记为 (
u(E))，不能悄悄替换全局母分母。

### 2.1 唯一分母规则

对同一 source context：
[
\nu(\Omega)=\sum_{\alpha}\nu(E_\alpha),\qquad
\frac{\nu(\Omega)}{D_{\rm outer}}
=\sum_\alpha\frac{\nu(E_\alpha)}{D_{\rm outer}}.
]
对任意有界 Borel observable (W)，必须使用同一 partition：
[
\frac{\int W\,d\nu}{D_{\rm outer}}
=\sum_\alpha\frac{\int_{E_\alpha}W\,d\nu}{D_{\rm outer}}.
]
禁止 sectorwise renormalization、逐 word 归一化、按 occurrence 重复积分或把 residual 质量补成零。

### 2.2 不能伪造的跨命题等同

- CCE-077 的 (K_{\mathfrak s}^{pair,reg}) 是固定 M-skeleton / fixed local offset / 指定 (pi_*) 下的 birth-source disintegration；它不是 XB03J 的完整 (
u_3^Y) 本身。
- CCE-267 的 (D_n(Y)) 是相应 finite-depth actual source law 的总质量；只有在 source context、primitive marks、ordered insertion kernels 与母源 ID 全部相同后，才可认作 XB03J 的 (D_3(Y))。
- CCE-268/271 的 (Z_\epsilon(F_s)) 是 parent-conditional residual partition function；它可作为 (Q_{n+1|n}) 内部 RN/void/insertion factor，但不能取代 (D_3(Y))。
- XB03J 的 (D_3(Y)) 不因出现新的 sector、owner bundle、restart 或 residual tag 而改变。

因此：**共同分母已在 XB03J–M 的 W2 三代闭合域内真正实现；CCE-077/267/268/271 到该具体 source context 的 provenance identity 仍按接口条件逐项确认，不强行宣称已全部接通。**

---

## 3. Canonical one-step transition contract

统一的一步生成不再被描述为一串各自独立的局部公式，而定义为同一完整状态上的 typed transition：

[
\mathsf X_n
\xrightarrow{\mathcal O_n}
\mathsf V_n
\xrightarrow{Q_n(\cdot\mid\mathsf V_n)}
\mathsf Z_n
\xrightarrow{\mathcal U_n}
\mathsf X_{n+1}.
\tag{3.1}
]

其中：

- (mathcal O_n)：读取 (C,S,H^{act},O,P,A,R^{spine},T,K^{cont}) 中当前可见字段，输出 continuation-sufficient observation 或显式 unresolved observation；
- (Q_n)：真实 parent-dependent source kernel；其分母 provenance 指向 (mathfrak D_n)，不允许隐藏 normalizer；
- (mathcal U_n)：一次性 joint update，包含 selector/first-root、ordered-birth、C/O transducer、owner registration、pointer update、residual totalization；
- (mathcal U_n) 的输出只能是 active typed history 与 typed residual 的联合状态，不允许只返回成功 event list。

对每个 source point，输出必须满足：

[
\boxed{
\text{one source point}
\longrightarrow
\text{one joint active-or-residual record}
}
\tag{3.2}
]

允许一个 source point 生成多个 occurrence；这些 occurrence 在一个 joint record 中引用 owner ledger，不复制源点和 source integral。

### 3.1 主状态转换图

```mermaid
flowchart TD
  X["X_n: context + source + active history + owner/pointer + residual + continuation"]
  O["Internal observation O_n"]
  Q["Parent-dependent source kernel Q_n"]
  J["Joint selector / birth / C-O / pointer update"]
  H["Active typed history H_(n+1)"]
  R["Typed residual spine R_(n+1)"]
  L["Single owner & denominator ledger"]
  X --> O --> Q --> J
  J --> H
  J --> R
  L --- Q
  L --- J
  H --> X2["Unified X_(n+1)"]
  R --> X2
```

---

## 4. 历史命题逐项 binding

以下每项均按统一 schema 绑定：输入字段 → 输出字段 → 分母/核 → owner 规则 → residual destination → 当前证据边界。

### 4.1 CCE-077 — residual birth-velocity source disintegration

**输入**：(C_n) 中固定 M-skeleton / (pi_*) / local offset patch；(S_n) 中共同 M-base (Y=(\Xi,\Theta_M)) 与 residual birth mark ((\ell,v_d))；(A_n) 中 paired T/P trajectory、regularity/tie/grazing flags。

**输出**：(H_{n+1}^{act}) 中完整 paired I-word / Borel word cell；(P_n) 中 sheet-local T/P action slots；(T_n^{tag}) 中 tie/grazing/simultaneous-contact 等异常标签；不属于该固定 skeleton/regular word partition 的 source points 保留在对应 source complement/residual。

**源核/分母**：同一个 (K_{birth}^{conn}(d\ell,dv_d,d\eta\mid Y)) 被互斥 word cells disintegrate：
[
K_{\mathfrak s}^{pair,reg}
=\sum_{w\in\mathcal W_{\mathfrak s}}K_{\mathfrak s,w}^{conn}.
]
没有逐 word 的新归一化常数。

**Owner**：新增标签 (d) 是一个 primitive owner；T/P 的 branch-distinct occurrences 是其联合输出，不是两次 birth。

**Residual destination**：不 admissible / 不属于当前固定 skeleton 的 marks 不挪进该 word partition；tie/grazing/branch-tie 进入 typed defect/residual；其他 skeleton 与其他 graft/partition 留在外层 source complement。

**证据**：在 CCE-076 固定 M-skeleton、固定 local tail-link offset、指定 (pi_*) 下，全部 admissible residual birth velocities 的 finite Borel disintegration PASS；其他 M-skeleton、partitions、grafts、全局 CCE-031D OPEN。该结果接入 ((H,P,A,T,R))，但其 source-context 与 W2 (D_3(Y)) 的 identity 未证明。

### 4.2 CCE-267 — owner quotient / branch bundle / cost cocycle

**输入**：(S_n) 的 primitive ordered owner marks (\theta_{le n}) 与 actual/reference density ratio (r_n=\prod_{j\le n}R_{\epsilon,j|<j})；(O_n) 的 owner equivalence/alias map；(P_n,A_n) 的 branch maps 与 occurrence multiplicity。

**输出**：完整 owner-incidence graph / decorated history view (Phi_n)；有限深度 cost cocycle；prefix/endpoint/selector/suffix pushforwards。

**源核/分母**：实际与参考 finite-depth measures (
u_n,
u_n^0)，归一化分母分别 (D_n,Z_n^0)。推前 RN 界由 (A_n/B_n) 与 (B_n/A_n) 控制。注意这里的 (D_n) 只有在母源 context 对齐时才能绑定到 XB03J 的 (D_3(Y))。

**Owner**：每个 fresh primitive owner 只积分一次；所有 branch outputs 是同一个条件源核的联合可测推前；branch multiplicity 不乘 RN source factor。

**Residual destination**：未解析 alias、缺少 owner provenance 的 occurrence 不得拆成多个 owner；进入 `OWNER_IDENTITY_UNRESOLVED` 或对应 typed residual。

**证据**：有限深度 branch-bundle RN stability 与 owner-once 成立；birth-only extension 的 parent marginal 为 (h_{n+1}/E h_{n+1}) 倾斜，projective consistency 当且仅当 (h_{n+1}) parent-a.s. 常数。无限深度 projective law / 全 M-base canonical owner quotient OPEN。

### 4.3 CCE-268 — birth/no-birth complete stochastic extension

**输入**：parent state (S_n,C_n)，forbidden set (F_n)，候选 patch (A_{n+1})（(operatorname{diam}A_{n+1}<\epsilon)），真实 residual grand-canonical law。

**输出**：`BIRTH(owner, mark)` 或 `NO_BIRTH` 的互斥 row；parent stopped 时另走 `STOPPED` absorbing state；charged/neutral/failed-cut/graph-no-good 等保留为可重叠 joint-history flags，而非互斥概率行。

**源核/分母**：
[
p_{0,n+1}=\frac{Z_\epsilon(F_n\cup A_{n+1})}{Z_\epsilon(F_n)},\quad
q_{n+1|n}(d\ell dv)=\mu\mathbf1_{HC}f_0 R_{\epsilon,n+1|n}\,d\ell dv,
\]
[
p_{0,n+1}+q_{n+1|n}(\Theta_{n+1})=1.
]
birth 与 no-birth 的混合完整核精确投影回 parent law；birth-only 子核一般会 reweight parent。

**Owner**：仅 birth row 创建一个 fresh primitive owner；no-birth/stopped 不创建 owner；同一 birth 的 T/P descendants 共享该 owner。

**Residual destination**：未完成 occurrence/pointer/owner/suffix 进入显式 residual；no-birth 不是 stopped；terminal/no-birth 的语义保留。

**证据**：在 W2 rooted-tail、(N=101)、CCE-132 residual law、diameter-(<\epsilon) patch 条件下，精确 birth/no-birth row-stochastic extension PASS；不能外推为全 W-family all-parent/all-channel 完整动态行。

### 4.4 CCE-271 — finite-frontier owner-incidence joint kernel

**输入**：同一 frontier state (s)；有限 channel set (mathcal I)；各 Borel candidate patches (A_i(s)) 且 (operatorname{diam}A_i<\epsilon)；old owner registry 与 unresolved aliases；共同 forbidden set (F_s)。

**输出**：old-owner deterministic incidence blocks (pi_{old}(s))；fresh owners 的 partial partition (pi)；joint branch bundle；full/residual completion signature；所有未解析 owner/pointer 的 residual tag。

**源核/分母**：对每个 fresh incidence block (B)，使用 exact incidence cell (C_B(s))。所有 (p_\varnothing,q_\pi) 共用 (Z_\epsilon(F_s))，并满足
[
p_\varnothing(s)+\sum_{\pi\ne\varnothing}q_\pi(s,\mathsf Z^{|\pi|})=1.
]
不是逐 channel 的独立核乘积。

**Owner**：一个 fresh owner 可被多个 channels 读取，但只有一个 source mark/integration；不同 fresh owners 对应互不相交 incidence blocks；old owner 只建 incidence alias，不再积分。

**Residual destination**：owner alias unresolved 不得误标 fresh-empty；不完整 pointer/first-root/C-O/suffix 进入 joint residual bundle。

**证据**：固定 finite frontier 的 exact owner-incidence partition 与 common residual-source probability kernel PASS；all-M-base/all-frontier source atlas、全树停止与全域 owner quotient OPEN。

### 4.5 XB03J — complete (D_3) outer source accounting

**输入**：实际 W2 三代 (
u_3^Y=
u_2^YQ^Y_{3|1,2})、唯一 mother source ID、(D_3(Y))；五块外层 Borel partition (Theta_{18},X_{A,3},X_B,X_{C1},X_{C2})。

**输出**：每个 outer sector 的 source restriction、同分母 numerator/normalizer decomposition、各 sector 内可继续 refinement 的 Borel source cells。

**源核/分母**：所有五块及所有后续子分割均使用同一个 (D_3(Y))；真实第三代 kernel 保留 parent-dependent hard-core factor (R_{\epsilon,3|1,2})。

**Owner**：(\theta_1,\theta_2,\theta_3) 的 primitive owners 由原始 ordered insertion law 确定；任何 sector/chart refinement 不创建新 owner。

**Residual destination**：四个 complement sectors (X_{A,3},X_B,X_{C1},X_{C2}) 是真实正/非负源子测度，不设为零；sector 内 residual 继续用同一 (
u_3^Y) 表示。

**证据**：W2 complete-(D_3) disjoint Borel source accounting PASS；不等于所有 sector 的完整动力学 selector 已物化，也不等于 detached vacuum/Möbius cancellation 已闭合。

### 4.6 XB03K — full-source tagged history-or-residual generator

**输入**：XB03J 五块完整 outer partition；同一 (
u_3^Y,D_3(Y))；各分支已登记 Borel constructors / countable fixed-cell records。

**输出**：(mathsf H_{W2}=\bigsqcup_s(\{s\}\times H_s^{mat}\dot\cup\{s\}\times R_s^{typed}))；每个 source point 恰有一个已登记 history record 或 typed residual record。

**源核/分母**：所有 record preimages 都是同一 (
u_3^Y) 的 Borel restrictions；对任意有界 Borel observable，分子与 normalizer 同分割、同 (D_3(Y))。

**Owner**：保留原始 ((\theta_1,\theta_2,\theta_3))、d1/d2/d3 primitive owner、aliases、T/P occurrences、physical pointers；d3 T/P occurrences 共用同一个 ((\ell_3,v_3)) integration；O-serial 不生成新 owner。

**Residual destination**：`B_NOT_YET_REGISTERED_SKELETON`、`B_FIXED_CELL_OVERLAP_CONFLICT`、`B_M_I_CLASS_UNRESOLVED`、`B_POINTER_JOIN_UNMAPPED`、`B_TIE_OR_INTERFACE`、`B_GRAZING_OR_ZERO_SPEED`、`B_ROOTLESS_UNCONNECTED`、`B_POST_MISMATCH_O_SERIAL`、`B_RESTART_NOT_YET_MATERIALIZED`、`B_STOPPED_TERMINAL_NO_BIRTH`、`B_SOURCE_TREE_QUOTIENT_CONFLICT`，以及 A3/C1/C2 selector-not-materialized tags。

**证据**：K1 Borel totalization + exact residual conservation PASS。注意 full-source generator 指每个 source point 都有 history-or-residual record，不表示全源 selector exhaustion 或 residual=0。

### 4.7 XB03L — registered paired successor and B-sector residual conservation

**输入**：XB03K records 中 (X_B) 的 registered finite ((F,M,w,\gamma)) cells、CCE-080/088 strict-time quotient conditions、XB03D pointer/owner receipts、XB03E P-side I/O pushforward、XB03F local terminal receipt。

**输出**：registered paired M/I/O successor、T/P branch bundle、O-serial identity、joint residual signatures。

**源核/分母**：P-side successor 是实际 (Q^Y_{3|1,2}) 的一次 joint pushforward；不是两个独立 I kernels。全 B residual partition 仍使用同一 (
u_3^Y,D_3(Y))。

**Owner**：cross-source-block merger 才记 M；same-source-block contact 记 I；O occurrence 保持 physical pointer/affine line/consumed-root key，不产生新 source coordinate；P-side two-I occurrences 共用 d3 owner。

**Residual destination**：(R_{detached_M})、(R_{isolated})、(R_{untyped})，以及六位 tie/interface/stopped-rootless/O-serial/restart signatures 的共同 refinement；无 observed-root path 不得虚构 parent M-edge。

**证据**：registered cells paired successor PASS_LOCAL；whole-B residual conservation PASS；all-M-skeleton exhaustion、全域 restart genealogy、strict neutral run、detached/isolated global cancellation OPEN。

### 4.8 XB03M — detached / isolated / augmented restart continuation

**输入**：XB03L 的 residual spine，真实 parent-dependent (Q^Y_{3|1,2})，component translation (y)、relative component data、trajectory/pointer frontier、O-consumed-root、restart parent/suffix。

**输出**：
- detached-M：translation-retaining source-mass record；
- isolated-rootless：weighted swept-tube coverage candidate + uncovered residual；
- P-side I-chain：一次 (Q_3)-pushforward；
- restart：augmented state/pushforward kernel，保留 owner/pointer/O/restart lineage。

**源核/分母**：全部质量均是 (
u_3^Y) 的 source restriction，唯一 (D_3(Y))；实际 (R_{\epsilon,3|1,2}) 保留在 translation/parent integral 中，未证明时不分离。

**Owner**：detached translation 不创建新 owner；O-serial 不产生新 source coordinate；P-side I occurrences 共享 d3 owner；restart suffix 继承原 parent/owner lineage。

**Residual destination**：`R_DETACHED_M_TRANSLATION_RETAINED`、`R_ISOLATED_TUBE_COVER_UNPROVED`、`R_P_ENDPOINT_DENSITY_UNRESOLVED`、`R_RESTART_GENEALOGY_UNRESOLVED`。未有真实 product disintegration/Jacobian lower bound/全域 restart receipts 时保持 residual。

**证据**：detached translation-retaining exact source-mass representation PASS；isolated tube inequality conditional；P-side source-weighted L1 pushforward PASS_LOCAL；XB01 augmented restart fields PASS_LOCAL；global detached factorization、isolated exhaustive cover、full-box endpoint L∞、whole-B restart genealogy OPEN。

---

## 5. Binding 汇总矩阵：统一字段上的模块职责

| 历史模块 | 读入字段 | 写出字段 | 分母 / 核绑定 | owner 绑定 | residual destination | 状态 |
|---|---|---|---|---|---|---|
| CCE-077 | C,S,A,T | H,P,T,R | fixed-slice (K_{birth}^{conn}) | one d owner → paired branches | other skeleton / defect / complement | PASS scoped |
| CCE-267 | S,O,P,A | H,O,K | finite-depth (D_n), RN cocycle | owner-once branch bundle | alias unresolved / projective defect | finite-depth PASS; global OPEN |
| CCE-268 | C,S,R,T,K | H,T,K | (Z(F_n)), birth+no-birth row | birth creates one owner | no-birth / stopped / incomplete record | PASS scoped |
| CCE-271 | C,S,O,P,A,R,T,K | H,O,P,R,T,K | common (Z(F_s)), joint partial partition | one owner per incidence block | unresolved alias / incomplete joint bundle | finite-frontier PASS |
| XB03J | C,S | S,R,T | (
u_3^Y,D_3(Y)) | original ordered owners | five outer sectors | PASS W2 |
| XB03K | all fields | H,R,T,K | same (
u_3^Y,D_3(Y)) | d1/d2/d3 owner preserved | typed history-or-residual | PASS W2 totalization |
| XB03L | S,H,O,P,A,R,T,K | H,O,P,R,T,K | (Q_3) once; same (D_3) | M/I/O semantics; d3 owner-once | detached/isolated/untyped/restart tags | PASS_LOCAL + whole-B conservation |
| XB03M | S,O,P,A,R,T,K | R,K,H | actual (Q_3,R_{3|1,2}), same (D_3) | translation/O/restart no new owner | detached/isolated/endpoint/restart unresolved | mixed conditional/local |

---

## 6. 统一 residual taxonomy 与 tag discipline

顶层主状态互斥：
[
\mathrm{ACTIVE\_MATERIALIZED}
\dot\cup\mathrm{RESIDUAL\_TYPED}.
]
在 residual 内使用互斥 primary destination；其下可附加多个 joint flags。建议 canonical primary tags：

1. `DORMANT_DELAYED_CONNECTOR`
2. `TERMINAL_STOPPED`
3. `NO_BIRTH`
4. `CONDITION_EXCLUDED`
5. `SELECTOR_NOT_MATERIALIZED`
6. `TIE_INTERFACE_GRAZING`
7. `OWNER_IDENTITY_UNRESOLVED`
8. `M_I_CLASS_UNRESOLVED`
9. `POINTER_JOIN_UNMAPPED`
10. `ROOTLESS_UNCONNECTED`
11. `DETACHED_M_TRANSLATION_RETAINED`
12. `ISOLATED_TUBE_COVER_UNPROVED`
13. `O_SERIAL_POST_MISMATCH_UNMATERIALIZED`
14. `RESTART_GENEALOGY_UNRESOLVED`
15. `SOURCE_TREE_QUOTIENT_CONFLICT`
16. `CONTEXT_JOIN_UNRESOLVED`
17. `CONTINUATION_KERNEL_UNRESOLVED`

Tag discipline:
- primary destination 必须互斥且覆盖已定义 source domain；
- secondary flags 可以重叠，特别是 charged/neutral/failed-cut/graph-no-good 不能当互斥概率行；
- `NOT_APPLICABLE` 与 `UNRESOLVED` 必须区分；
- residual refinement 只细化同一 source subset，不复制 source mass；
- residual 不要求为零，unresolved residual 不得被赋予虚构 continuation kernel。

---

## 7. 当前真正接通的接口与未接通的接缝

### 7.1 已接通（证据支持）

1. **XB03J → XB03K**：同一 (
u_3^Y,D_3(Y)) 的五块外层分割，被 K1 提升为全源 history-or-residual Borel generator。
2. **XB03K → XB03L**：B-sector 的 registered source cells 从 K1 record 中选出，paired M/I/O successor 和 joint residual partition 作为同一 source measure 的 refinement。
3. **XB03L → XB03M**：detached/isolated/P-I/restart 不另建母源；均作为 B-sector source restrictions / continuation candidates，保留真实 (Q_3) 与 (D_3)。
4. **CCE-267 ↔ CCE-268**：CCE-268 的完整 birth+no-birth 行修复 CCE-267 birth-only 子核的 parent reweighting；完整扩展的 parent marginal 恢复，而 birth-only 项目一致仍需 (h) parent-a.s. 常数。
5. **CCE-268 ↔ CCE-271**：一个 patch 的空/单占据行是 finite-frontier partial-set partition 的单 channel 特例；后者以同一 (Z(F_s)) 直接生成多 channel 的联合 owner incidence。
6. **CCE-077 ↔ CCE-267/271 的 owner 原则**：word/branch occurrences 是 primitive owner 的 joint outputs，不复制 source integration；但固定-slice 与 all-frontier 的 domain 不能互相替代。
7. **A7-2G ↔ XB03K**：顶层 active-history/residual-spine/typed-tag/continuation-kernel 四分结构，由 XB03K 的不可丢字段与五 sector W2 record 实例化。

### 7.2 尚未接通（必须留 OPEN）

1. **CCE-077 → W2 (D_3)**：固定 M-skeleton source slice 与 W2 全三代 mother source 的 source-ID/measure embedding 未建立。
2. **CCE-267/268/271 → XB03J exact source identity**：抽象 W-family 条件核与固定 W2 三代 raw parent/seed provenance 需逐项 crosswalk；不能仅凭相同的 (Z(F)) 形式认定同一母源。
3. **XB03K all-sector dynamics**：A3/C1/C2 的 T/P first-root selectors 未全物化；B sector 所有真实 M-skeleton 未穷尽；O-serial/restart 全后继未完成。
4. **XB03L/M global residual continuation**：detached product disintegration、isolated swept-tube exhaustive coverage、P endpoint (L^\infty) density、whole-B restart genealogy/Markov closure 未闭合。
5. **A7-2G G2/G5/G7/G8 全域门**：continuation-sufficient observation、observation/generation commutativity、global context naturality 与全源有限质量尚未通过。
6. **全树有限总量**：CCE-078/093/269/280 的森林/cumulant/absorption 结果不能替代全 W-tree stopping 与无限深度 cost summability。

---

## 8. 统一装配定理（当前可证明版本）

### 定理 UGS-D1（typed finite-depth source-ledger assembly）

固定一个 source context (c)，假设：

1. ((\Omega_c,\mathcal B_c,\nu_c)) 是标准 Borel 有限母源测度，(0<D_c=\nu_c(\Omega_c)<\infty)；
2. 该 source context 有一个可数不交 Borel partition ((E_\alpha)_\alpha)，其每一 cell 都具有 canonical UGS typed record，或进入显式 typed residual record；
3. 所有 cell record 都保留相同的 `mother_source_id`、`source_measure_id`、outer denominator lineage 与 primitive source marks；
4. owner quotient 对已解析 aliases 是 Borel 且不把一个 primitive owner 拆成多个；未解析 aliases 进入 residual；
5. active/residual primary tags 构成互斥穷尽分解；secondary flags 允许重叠；
6. 每个已登记 successor map/kernel 在其声明域内 Borel；未声明域不伪造 continuation kernel，而保留为 `UNRESOLVED` residual。

则存在一个 Borel map
[
\mathfrak G_c:\Omega_c\to\mathsf X_c^{UGS}
]
使每个 source point 恰有一个 typed active-or-residual output，并且
[
\boxed{
1=\sum_\alpha\frac{\nu_c(E_\alpha)}{D_c},\qquad
\frac{\int W\,d\nu_c}{D_c}
=\sum_\alpha\frac{\int_{E_\alpha}W\,d\nu_c}{D_c}
}
]
对任意有界 Borel (W) 成立。每个 primitive owner 的多个 branch occurrences 可作为一个 joint bundle 输出，但不增加 source integration；每次 residual refinement 只分割原 source measure，不创建新分母。

**证明。** 标准 Borel disjoint union 保证记录空间标准 Borel；各 cell 的 Borel record maps 在可数不交定义域上拼接成 Borel map。source partition 的可数可加性给出第一式；对有限 signed measure (W\nu_c) 应用同一 partition 得第二式。owner-once 由 canonical quotient 与 joint bundle 的共同定义保证；未解析 alias 不参与独立 owner 积分而进入 residual。证毕。

### 定理的适用范围

- 对 XB03J/K 的固定 W2 三代完整源域，上述条件已由五块 partition、K1 generator 与同分母 identity 实例化。
- 对 XB03L 的 whole-B residual conservation，条件在其 B-sector 已由注册 cells 与 typed residual partition 实例化；paired successor 动力学仅在已登记 cells/local receipts 上成立。
- 对 CCE-077/267/268/271，已有各自声明域上的条件实例；要把它们并入同一个 (c)，仍须完成第 7.2 节的 source-context identity/provenance crosswalk。
- 本定理不推出所有 source point 都有物化 event history，不推出 residual=0，不推出无限深度 projectivity、global Markov closure、APCA/PCS 或 CCE-031D。

---

## 9. 下一步不是新公式：只做 source-context join

D1 后续最有效工作不是重推任一局部定理，而是建立一份机器可核验的 **Source Context Join Ledger**，每个模块至少要给出：

[
(\text{mother-source-id},\text{source-measure-id},
\text{parent-state-id},\text{primitive-mark-schema},
\text{outer denominator},\text{conditional denominator},
\text{owner registry},\text{cell map}).
]

按顺序：
1. 先以 XB03J/K/L/M 的固定 W2 三代 `mother_source_id`、`nu3^Y`、`D3(Y)` 建立 canonical anchor。
2. 将 CCE-267 的 `D_n`、owner quotient、branch-bundle map 逐项对照 ((\theta_1,\theta_2,\theta_3))；缺 raw producer provenance 的字段记 `CONTEXT_JOIN_UNRESOLVED`。
3. 将 CCE-268/271 的 parent state、(F_s)、(Z_\epsilon(F_s))、birth/no-birth/partial-partition rows 绑定到同一 parent state；不允许只凭公式外形连接。
4. 最后将 CCE-077 的 fixed M-skeleton word cells 作为 XB03K/B-sector 的候选 refinement；只有 source-ID、kernel restriction、owner mark 与 denominator lineage 一致时才纳入同一分割，否则保持 scoped sidecar。
5. 对 XB03M 的 detached/isolated/restart residual 只做 record continuation binding，不提前宣称 product factorization 或 global Markov property。

**D1 的最终判断：** UGS 已有唯一共同 typed state schema 与可审计的历史命题 binding。XB03J→K→L→M 在 W2 三代 source context 内构成最完整的真实装配链；CCE-267/268/271 构成可接入的共同源核与 owner 规则；CCE-077 提供固定源 slice 上的完整 word disintegration。现在剩余的关键门是跨命题 source-context/denominator/owner provenance 的逐项 join，而不是继续寻找更多局部生成公式。
