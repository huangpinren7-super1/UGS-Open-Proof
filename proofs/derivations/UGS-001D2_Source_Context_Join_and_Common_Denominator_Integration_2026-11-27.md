# UGS-001D2 — Source Context Join and Common-Denominator Integration

日期：2026-11-27  
分支：`research/cce-088-first-connector-bridge`  
写入范围：仅 `CCE test/`。不修改 HCWS/SCG 冻结理论文件；本轮未运行 Actions/runner。  
前置：UGS-001D1；CCE-267/268/271；CCE-077；CCE-264 RI01-XB03J/K/L/M；FINAL-081/082。

---

## 0. 总裁决

本轮以 XB03J 的固定 W2 三代源作为唯一 canonical anchor，完成了历史命题的 source-context / denominator / owner 三重核账。

[
\boxed{
\begin{gathered}
c_*=(M_D,\pi_*,N=101,p=0,W2.w2,s_{obs}=63/50),\
\mathrm{mother\_source\_id}
=\texttt{sha256:40aaf8e4c7a1a2f34668caf7101e5a3bbc63bb4910e549fa480d476def1e51f},\
\nu_3^Y=\nu_2^YQ^Y_{3|1,2},\
D_3(Y)=D_{W2}^{(3)}(Y).
end{gathered}}
]

**结论分成三层：**

1. **精确接通：XB03J → XB03K → XB03L → XB03M。** 四者固定母源 SHA、三代实际测度和唯一外层分母一致。J 的五块外层分割由 K 总化为 history-or-residual；L/M 是其 B-sector 的注册 successor/residual refinement，不另建母源、不另设分母。
2. **精确接通到第三代 owner 子模块：CCE-267。** CCE-267 的机器可读 source-crosswalk 明确把 (e23_T,e23_P) 绑定到同一个 d3 primitive owner：offset token `REL@43c2f52483a83027278d`、velocity token `BIRTH.V@3a2322b67b711aea1fd8)，并明确使用 (D_{W2}^{(3)}(Y))。因此这个 owner/branch/RN 子模块不是仅仅“形式相似”，而是已有精确的 W2 三代交叉登记。
3. **条件核接口已对齐，具体 parent-instance join 尚未完成：CCE-268/271。** 两者均明确固定在 (M_D/\pi_*)、W2 rooted-tail、(N=101) 的 grand-canonical hard-core 环境；268 给出 birth/no-birth 完整行，271 给出 finite-frontier partial-set-partition 联合行。但现存记录尚未把它们的具体 parent-state ID、(F_s)、patch/channel IDs 与 XB03J 的 ((Y,\theta_1,\theta_2)) 逐项同一化。因此其 (Z_\epsilon(F_s)) 只能作为条件核内部的分母候选，不能冒充外层 (D_3(Y))。
4. **CCE-077 仍是 scoped sidecar。** 它的固定 M-skeleton (Y=(\Xi,\Theta_M))、局部 offset 与 residual velocity source disintegration，没有 source-ID/measure embedding 到上述 W2 三代 (
u_3^Y) 的记录。故目前只能接入同一 UGS typed interface，不能计入 W2 的同一母源分割。

本轮不宣称 CCE-268/271 已经成为 XB03J 的具体 (Q^Y_{3|1,2}) 实例，也不宣称 CCE-077 已成为 W2 三代的子分割。共同 schema 已建立，部分 provenance 已精确 join，剩余 join 被逐项定位。

---

## 1. Canonical anchor：W2 三代 source identity

### 1.1 唯一 anchor record

| 字段 | canonical value |
|---|---|
| `source_context_id` | `W2.w2 / M_D / pi_* / N=101 / p=0 / s=63/50` |
| `mother_source_id` | `sha256:40aaf8e4c7a1a2f34668caf7101e5a3bbc63bb4910e549fa480d476def1e51f` |
| `source_measure_id` | `nu3^Y = nu2^Y Q3|1,2^Y` |
| `outer_denominator_id` | `D3(Y)=D_W2^(3)(Y)` |
| `primitive_mark_tuple` | `(theta1, theta2, theta3)` |
| `third_parent_id` | `(Y, theta1, theta2)` |
| `third_kernel_id` | `Q3|1,2^Y` |
| `hard_core_factor` | `R_epsilon,3|1,2(Y,theta1:2,theta3)` |

### 1.2 母源分母的严格角色

[
\nu_3^Y(d\theta_{1:3})
=
\nu_2^Y(d\theta_{1:2})
Q^Y_{3|1,2}(d\theta_3\mid\theta_{1:2}),
\qquad
D_3(Y)=\nu_3^Y(\Omega_3(Y)).
]

(D_3(Y)) 是外层总源质量。五个 source sectors、所有 registered cells、所有 history/residual refinements、detached/isolated/restart restrictions 都必须是同一个 (
u_3^Y) 的限制，并且除以同一个 (D_3(Y))。

若一个 parent 条件核本身写成 partition-function ratio，例如
[
\frac{Z_\epsilon(F\cup B(x,\epsilon))}{Z_\epsilon(F)},
]
则 (Z_\epsilon(F)) 是条件核内部的 parent-dependent normalizer。它只有在证明 (F=F(Y,\theta_{1:2})) 且该核正是 (Q^Y_{3|1,2}) 的条件分解后，才可成为 (D_3(Y)) 所承载的第三代积分中的局部因子；它本身不是 (D_3(Y))。

---

## 2. XB03J/K/L/M：共同源与同分母连接

| 模块 | 母源 ID | source measure | outer denominator | 连接结果 |
|---|---|---|---|---|
| XB03J | 上述 SHA-256 | (
u_3^Y) | (D_3(Y)) | canonical anchor / PASS |
| XB03K | 同一 SHA-256 | 同一 (
u_3^Y) | 同一 (D_3(Y)) | J 的全源 tagged history-or-residual totalization / PASS |
| XB03L | 继承同一 W2 三代源 | 同一 (
u_3^Y) 的 B-sector restriction | 同一 (D_3(Y)) | registered paired successor + whole-B residual partition / PASS scoped |
| XB03M | 继承同一 W2 三代源 | 同一 (
u_3^Y) 的 detached/isolated/P/restart restrictions | 同一 (D_3(Y)) | source-native residual continuation identities / mixed conditional-local |

### 2.1 已接通的共同分割

[
\Omega_3(Y)
=
\Theta_{18}\dot\cup X_{A,3}\dot\cup X_B
\dot\cup X_{C1}\dot\cup X_{C2}.
]

XB03K 在这五块上给出 Borel tagged map：
[
\mathfrak G_{W2}:\Omega_3(Y)
\longrightarrow
\mathsf H_{W2}^{mat}\dot\cup\mathsf R_{W2}^{typed}.
]

因此每个 source point 都有一个已登记 history record 或一个保留原始 source/owner lineage 的 typed residual record。这个 PASS 是**记录总化和质量守恒**，不是 residual 为零，也不是每个 sector 的物理事件史都已物化。

在 B-sector：
[
X_B=
\mathcal C_{B,3}
\dot\cup
\bigsqcup_i\widehat E_i
\dot\cup R_{B,untyped}
\dot\cup\bigsqcup_\sigma R_{B,\sigma}
]
是同一 (
u_3^Y) 下的 refinement。XB03L 的 registered paired successor 只作用于其注册 cells；XB03M 的 detached/isolated/restart records 继续是同一源测度下的限制/条件延续对象。

---

## 3. CCE-267：第三代 owner/RN 子模块的精确 join

### 3.1 原始机器登记给出的 exact identity

CCE-267 的 `CCE-267_Owner_Branch_RCP_Projective_Gate_Summary` 中，`source_crosswalk.CCE265_CCE252` 明确登记：

- shared d3 owner branches：`e23_T`、`e23_P`；
- single primitive owner：true；
- offset owner：`REL@43c2f52483a83027278d`；
- velocity owner：`BIRTH.V@3a2322b67b711aea1fd8`；
- denominator：`D_W2^(3)(Y)`。

这与 XB03D/XB03L/XB03M 的 d3 owner token 和 XB03J 的外层分母完全相同。因此：

[
\boxed{
\begin{aligned}
O_{d3}^{267}
&=O_{d3}^{XB03},\\
\mathrm{branches}(O_{d3})
&=\{e23_T,e23_P\},\\
\mathrm{primitive\ integrations}(O_{d3})&=1,\\
D_{267,d3}&=D_3(Y).
\end{aligned}}
]

**裁决：** CCE-267 的 d3 owner branch-bundle/RN 子模块已精确并入 W2 三代账本；不是仅凭“owner-once”原则类比。

### 3.2 必须保留的限制

CCE-267 的一般有限深度定理仍以抽象 (Theta_{le n})、实际/参考有限深度测度 (
u_n,
u_n^0)、RN 乘积倾斜 (r_n) 为输入。机器登记确认了其 d3 分支与 W2 d3 owner/分母的对应，但没有因此证明：

- 所有 W-family parent prefixes 都是 XB03J 的同一三代 source domain；
- CCE-267 的所有 (n)-层 (D_n) 都等于某一个固定 (D_3(Y))；
- birth-only subkernel 自动 projective；
- 无限深度 owner quotient 或 cost summability。

尤其其精确 parent-reweighting identity 保留：
[
(\pi_n)_\#P_{n+1}
=
\frac{h_{n+1}}{\mathbb E_{P_n}h_{n+1}}P_n.
]
只有 (h_{n+1}) parent-a.s. 常数，birth-only 子核才保持 parent marginal。CCE-268 的 no-birth complement 可以补成完整随机行，但不应把 birth-only 行单独归一化后称为 projective extension。

---

## 4. CCE-268：birth/no-birth 条件核接入

### 4.1 已证实的共同 context

CCE-268 的机器账本明确给出：

- mother：(M_D/\pi_*)；
- slice：fixed W2 rooted-tail、(N=101)、每代一个 prescribed successor channel；
- parent measure：(m_1^Y(d\theta_1))，归一化为 (P_1=m_1^Y/\bar D(Y))；
- second-generation child kernel：(k^Y_{2|1}(d\theta_2\mid\theta_1))，来自 CCE-217/218；
- same hard-core grand-canonical residual law；
- 完整 birth/no-birth extension 的 parent projection 精确恢复 (m_1^Y)。

故 CCE-268 与 W2 anchor 在**母模型、初态 partition、rooted-tail、N 值、硬核残余气体机制**上相容；其 (p_0+q=1) 是可复用的真实条件核恒等式。

### 4.2 外层与内层分母不可混同

CCE-268 的 generation-2 ledger 为：
[
D_{W2}^{(2)}
=
\int m_1^Y(d\theta_1)h_2(\theta_1),
\qquad
D_{no\ birth}^{(2)}
=
\bar D(Y)-D_{W2}^{(2)}.
]
这是第一层 parent measure (\bar D(Y)) 下的 birth/no-birth 分割。XB03J 的第三代总质量则是：
[
D_3(Y)=
\int \nu_2^Y(d\theta_{1:2})
Q^Y_{3|1,2}(\Omega_3\mid\theta_{1:2}).
]

因此 (D_{W2}^{(2)}) 不是 (D_3(Y))，也不能拿 (\bar D-D_{W2}^{(2)}) 直接填 XB03J 的第三代 residual cell。

### 4.3 具体接入状态

| 接口 | 状态 | 原因 |
|---|---|---|
| W2 mother / (pi_*) / rooted-tail / (N=101) | PASS_CONTEXT | 两边明确相同 |
| exact birth/no-birth row (p_0+q=1) | PASS_KERNEL_IDENTITY | CCE-268 source-native |
| birth-only parent tilt 与 no-birth 补质量 | PASS_EXACT | 精确母边际混合恒等式 |
| CCE-268 (k_{2|1}) → XB03J (
u_2^Y) 的逐字节 parent/measure identity | UNRESOLVED | 现有摘要没有给出与 XB03J raw parent payload 的完整 join receipt |
| CCE-268 kernel 的 (n=3) 实例 → XB03J (Q^Y_{3|1,2}) | OPEN | 需要在 ((Y,\theta_1,\theta_2)) 上恢复实际 (F_2,A_3,x^0_{d_2}) 与 kernel provenance |
| (Z_\epsilon(F_2)) → XB03J third-parent conditional denominator | OPEN | 需证明 (F_2=F_2(Y,\theta_{1:2})) 并对齐实际 (R_{\epsilon,3|1,2}) |

**当前结论：** CCE-268 已接入 UGS 的 conditional-kernel layer，并提供可用于完整 W2 递归行的 no-birth 补质量原则；尚未作为 XB03J 的具体第三代 kernel receipt 完成逐 parent join。

---

## 5. CCE-271：finite-frontier joint kernel 接入

### 5.1 已对齐的共同结构

CCE-271 的机器账本明确给出：

- mother：fixed (M_D/\pi_*)；
- geometry：W2 rooted-tail、(N=101)、fixed finite-label observation slab；
- frontier：有限标记 channels (i=(active\ parent\ ID,successor\ slot\ ID))；
- candidate patches：Borel (A_i(s))，各自直径小于 (epsilon)，不要求彼此不交；
- common residual source：单一 grand-canonical (P_F)；
- common conditional denominator：(Z_\epsilon(F))；
- old owners：先做 canonical primitive-owner quotient，确定性 incidence，不再积分；
- fresh owners：按对全部 channels 的精确 incidence set 形成 partial partition；
- aliases/payload 不完整：保留为 residual tag。

它与 XB03K/L/M 的 owner/pointer/residual 语义相容，也与 CCE-268 的单 patch birth/no-birth 行相容：单 channel 是 finite-frontier occupancy partition 的一维特例，多 channel 必须使用联合 partial-set partition，不能将每个 channel 的边际核独立相乘。

### 5.2 条件核与外层母分母的拼接条件

CCE-271 的 exact row：
[
p_{\varnothing}(s)+
\sum_{\pi\ne\varnothing}
q_\pi(s,\mathsf Z^{|\pi|})=1
]
使用共同 (Z_\epsilon(F_s))。若要将其作为 XB03J 的第三代条件核分解，必须构造 Borel parent map
[
\iota:(Y,\theta_1,\theta_2)\longmapsto s
]
并证明：
[
F_s=F_2(Y,\theta_1,\theta_2),qquad
A_i(s)=A_{3,i}(Y,\theta_1,\theta_2),
]
且其 fresh-owner marks、old-owner registry 与 (Q^Y_{3|1,2}) 的 (\theta_3) 完全一致。随后才可将
[
\nu_2^Y(d\theta_{1:2})\,
K_{front}(\iota(Y,\theta_{1:2}),d\zeta)
]
认作 (
u_3^Y) 的某个联合记录推前或 Borel refinement。

**现状：** CCE-271 的报告给出 finite-frontier theorem 和 common (Z_\epsilon(F_s))，但当前登记材料没有上述 (iota)、parent ID、channel ID 与 XB03J raw (\theta_{1:2}) 的一一 crosswalk。因此：
- common-source / owner-incidence algebra：PASS；
- exact conditional denominator identity within CCE-271：PASS；
- exact same-parent join to XB03J (Q_3)：OPEN；
- all-frontier / all-M-base / global W-tree exhaustion：OPEN。

---

## 6. CCE-077：固定 M-skeleton 候选细化层的接入判定

CCE-077 的 source object 是固定共同 M-base
[
Y_{077}=(\Xi,\Theta_M),
]
在固定 M-skeleton、指定 (pi_*)、固定 local offset (ell) 下，以新增标签 (d) 的 residual velocity (v_d) 为剩余变量，构造全部 admissible regular paired I-word 的有限不交 Borel 分割：
[
K_{\mathfrak s}^{pair,reg}
=
\sum_{w\in\mathcal W_{\mathfrak s}}
K_{\mathfrak s,w}^{conn}.
]

它与 UGS 的字段映射清楚：
- (C,S)：固定 M-base / source marks / (pi_*)；
- (H,P,A)：paired T/P trajectories、完整 I-word、segment/pointer/action slots；
- (T,R)：grazing、simultaneous-contact、branch-tie 与其他 skeleton complement。

但与 W2 anchor 相比，当前缺少：
1. (Y_{077}) 到 W2 mother source ID 的 measurable embedding；
2. ((\ell,v_d)) 到 W2 的某个 ((\ell_j,v_j)) primitive mark 的 exact identity；
3. CCE-077 的 (K_{birth}^{conn}) 与 (Q^Y_{3|1,2}) 的 kernel restriction / RN derivative identity；
4. CCE-077 regular-word cells 在 XB03K 的具体 (E_i)、(widehat E_i) 或 (mathcal C_{B,3}) 中的 preimage receipts。

因此 CCE-077 暂记为：
[
\boxed{\texttt{SCOPED\_SIDEcar\_INTERFACE\_PASS; W2\_SOURCE\_JOIN\_OPEN}.}
]
不能把 CCE-077 的固定 M-skeleton disintegration 直接加进 (D_3(Y)) 的 source-cell 求和；它只有在上述 source-preserving embedding 建立后，才可成为 W2 某一 source cell 的内部 refinement。

---

## 7. Unified Source Context Join Ledger

| Module | Mother context | Outer measure / denominator | Conditional kernel denominator | Owner identity | Residual binding | Join verdict |
|---|---|---|---|---|---|---|
| XB03J | exact W2 SHA | (
u_3^Y/D_3(Y)) | (Q_{3|1,2}^Y) carries actual (R_{3|1,2}) | (\theta_{1:3}) | five sectors | ANCHOR PASS |
| XB03K | same exact W2 SHA | same (
u_3^Y/D_3(Y)) | inherited | preserves d1/d2/d3 | tagged history-or-residual | EXACT JOIN |
| XB03L | inherited W2 SHA | same (
u_3^Y/D_3(Y)) restricted to B | one (Q_3) pushforward on registered cells | d3 shared T/P | detached/isolated/untyped/restart | REGISTERED JOIN |
| XB03M | inherited W2 SHA | same (
u_3^Y/D_3(Y)) restrictions | actual (Q_3), no unjustified factorization | translation/O/restart do not create owner | retained typed residual | SAME-MEASURE REFINEMENT |
| CCE-267 d3 bundle | W2 d3 crosswalk | (D_{W2}^{(3)}(Y)=D_3(Y)) | finite-depth actual/reference RN | exact d3 token + e23 T/P | projective defect retained | EXACT OWNER/RN SUBMODULE JOIN |
| CCE-267 general (n) | W-family context | (D_n(Y)) | (Q_{j|<j}) | owner-once | unresolved aliases | THEOREM ADAPTER; not all-(n) same-D3 |
| CCE-268 | same (M_D/\pi_*), W2 rooted-tail, (N=101) | (\bar D), (D_{W2}^{(2)}) at generation 2 | (Z(F_n)) | birth creates one owner | no-birth/stopped/residual | CONTEXT + KERNEL PASS; exact XB03J parent join OPEN |
| CCE-271 | same (M_D/\pi_*), W2 rooted-tail, (N=101) | not an outer (D_3); conditional (P_F) | common (Z(F_s)) | old owner once; fresh owner per incidence block | joint residual signature | CONDITIONAL INTERFACE PASS; exact XB03J parent join OPEN |
| CCE-077 | fixed (Y_{077}=(\Xi,\Theta_M)), fixed M-skeleton | its fixed-slice birth source | (K_{birth}^{conn}) | one d owner → paired T/P branches | other skeleton/defects | SCOPED SIDECAR; W2 source join OPEN |

---

## 8. 当前可用的统一拼接恒等式

在 W2 anchor 上，已严格成立：
[
\frac{\nu_3^Y(\Omega_3(Y))}{D_3(Y)}=1,
\qquad
\frac{\int W\,d\nu_3^Y}{D_3(Y)}
=
\sum_{S\in\{\Theta_{18},X_{A,3},X_B,X_{C1},X_{C2}\}}
\frac{\int_S W\,d\nu_3^Y}{D_3(Y)}
]
对任意有界 Borel (W) 成立；K/L/M 的已注册 refinement 继续使用同一个 (
u_3^Y,D_3(Y))。

在一个具体 parent (\theta_{1:2}) 上，如果未来完成 CCE-268/271 的 exact parent join，则其 birth/no-birth 或 partial-partition rows 可作为 (Q^Y_{3|1,2}) 的 joint Borel pushforward：
[
Q^Y_{3|1,2}(d\theta_3\mid\theta_{1:2})
\xrightarrow{\Phi_{front}}
K_{front}(d\zeta\mid Y,\theta_{1:2}),
]
并且
[
\nu_2^Y(d\theta_{1:2})K_{front}(d\zeta\mid Y,\theta_{1:2})
]
自动继承外层唯一分母 (D_3(Y))。这是**待补齐具体 parent map 后的拼接命题**，不是本轮已完成的事实。

对 birth/no-birth，完整行随机性保留：
[
p_0(\theta_{1:2})+
q_{3|1,2}(\Theta_3\mid\theta_{1:2})=1.
]
对 finite frontier，完整联合行保留：
[
p_{\varnothing}(s)+\sum_{\pi\ne\varnothing}
q_\pi(s,\mathsf Z^{|\pi|})=1.
]
两者是条件行的质量守恒，不是额外外层分母；只有通过同一个 (
u_2^Y) 积分，才进入 (D_3(Y))。

---

## 9. UGS-D2：已证明的有限深度共同分母装配命题

### 命题 UGS-D2-A（固定 W2 source 的 same-denominator refinement）

令 ((\Omega_3(Y),\mathcal B,
u_3^Y)) 为 XB03J 的有限正母测度，(D_3(Y)=\nu_3^Y(\Omega_3(Y)))。若 ((E_\alpha)_\alpha) 是由 XB03J 五块 source partition 及 XB03K/L/M 已注册 Borel refinements 构成的可数不交分割，则对任意有界 Borel (W)：
[
\boxed{
\frac{1}{D_3(Y)}\int_{\Omega_3(Y)}W\,d\nu_3^Y
=
\sum_\alpha
\frac{1}{D_3(Y)}\int_{E_\alpha}W\,d\nu_3^Y.
}
]
所有 cell 保留同一 mother source ID、source measure lineage 与 primitive owner references；一个 owner 的多个 branch occurrences 作为 joint bundle，不复制源积分。

**证明。** 由 XB03J 五块 Borel 分割与 XB03K 的全源 Borel history-or-residual totalization，进一步对 XB03L/M 已注册 B-sector cells 作不交 Borel refinement。有限正测度对可数不交分割可数可加；对有界 Borel (W) 应用于 signed measure (W\nu_3^Y) 即得。owner-once 由已登记 primitive owner token 与 joint branch bundle 结构保证。证毕。

### 命题 UGS-D2-B（条件核接入的 sufficient join criterion）

若某条件核模块 (K(ds'\mid s)) 满足：
1. 存在 Borel parent map (iota:(Y,\theta_{1:2})\mapsto s)；
2. 其 mother/source identity 与 XB03J 一致；
3. 其 conditional denominator (Z(F_s)) 与实际 (Q^Y_{3|1,2}) 的 parent-dependent residual partition ratio 完全相同；
4. fresh-owner marks 与 (\theta_3=(\ell_3,v_3)) 是同一 primitive mark，old-owner aliases 与 XB03J 的 (\theta_1,\theta_2) registry 一致；
5. kernel output map (Phi) Borel，并将所有未完成 selector/pointer/C-O/suffix 结果保留为 residual；
6. birth/no-birth 或 partial-set-partition row 是完整行随机核；

则
[
\widetilde Q^Y_{3|1,2}(d\zeta\mid\theta_{1:2})
=
\Phi_\#K(d\zeta\mid\iota(Y,\theta_{1:2}))
]
可作为实际 (Q^Y_{3|1,2}) 的共同记录推前，并且
[
\nu_2^Y(d\theta_{1:2})\widetilde Q^Y_{3|1,2}(d\zeta\mid\theta_{1:2})
]
自动继承同一个外层 (D_3(Y))，不需要新增 sector normalizer。

**本轮应用状态：**
- CCE-267 d3 owner/RN bundle：满足已登记的 owner token 与 (D_3) crosswalk，作为第三代 owner submodule 精确接通。
- CCE-268：条件核定理与母模型 context 已对齐，但第 1、3、4 项的具体第三代 parent receipt 尚缺。
- CCE-271：共同 (Z(F_s)) 与 owner-incidence joint law 已证明，但具体 (iota)、(F_s=F_2(Y,\theta_{1:2})) 和 mark crosswalk 尚缺。
- CCE-077：缺 source embedding 与 kernel restriction identity，尚不满足。

---

## 10. 下一道工作：UGS-001D3 — Third-Parent Kernel Receipt Recovery

下一步不新增数学模块，只补齐两个具体 parent joins：

1. **CCE-268 → XB03J third parent：** 从 XB03J 的 ((Y,\theta_1,\theta_2)) raw source lineage 恢复 (F_2)、(A_3)、(x^0_{d_2})、(\bar D) 与 (Z_\epsilon(F_2)) 的对应关系；确认 CCE-268 birth/no-birth formula 是否就是 (Q^Y_{3|1,2}) 的 exact complete-row realization，而非仅 generation-2 analogue。
2. **CCE-271 → XB03J third parent/frontier：** 恢复 active-parent IDs、successor-slot IDs、(A_i(s))、old owner tokens 与 ((\theta_1,\theta_2)) 的 exact crosswalk；检验 (F_s=F_2(Y,\theta_{1:2}))，将 partial-set-partition kernel 作为同一个 (Q_3) 的联合 pushforward，而非独立条件模型。
3. **CCE-077 → W2 source cell：** 只有前两项后再处理；寻找 source-preserving embedding (iota_{077}) 与 kernel RN restriction。若没有，不强行并入。
4. CCE-267 的 d3 token 已精确 join，不重复重建 owner；后续只追踪它在 parent/prefix/RCP 中的同一性与 finite-depth cost，不重新算 branch multiplicity。

**D2 最终结论：** W2 三代完整源及 J/K/L/M 的同分母账本已形成真实的统一母测度骨架；CCE-267 的 d3 owner/branch/RN 子模块已精确接入。CCE-268/271 已完成母模型和条件核结构层面的连接，但具体第三代 parent-state / forbidden-set / channel / mark provenance 仍 OPEN；CCE-077 仍为固定 M-skeleton scoped sidecar。下一步的关键是补 raw parent receipts，而不是重新推导 birth/no-birth 或 partial-partition 公式。
