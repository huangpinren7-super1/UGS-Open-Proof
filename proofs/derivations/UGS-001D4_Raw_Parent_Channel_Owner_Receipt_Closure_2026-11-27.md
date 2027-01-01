# UGS-001D4 — Raw Parent/Channel/Owner Receipt Closure

日期：2026-11-27  
分支：`research/cce-088-first-connector-bridge`  
范围：仅 `CCE test/`；不修改 HCWS/SCG 冻结理论文件；未运行 Actions/runner。  
承接：UGS-001D0–D3、CCE-214/218/230/268/271、FINAL-082/084/086/087、XB03J/K。

---

## 0. 总裁决

本轮把 D3 留下的五项收据逐项推进。结果不是“五项全部闭合”，而是三类状态被精确分开：

1. **已闭合的确定性身份映射：** CCE-230 的 d3 offset/velocity local IDs 均可经 CCE-214 canonical address grammar 重建到 FINAL-084/087 已登记的 canonical owner tokens。两个 SHA-256 前缀独立重算，完全匹配。
2. **已物化的局部几何/历史连接：** CCE-230 的第三代父态、T/P e23 occurrence、parent pointer、共同 d3 owner、指定 patch 及六个局部可见中心已连接。对六个中心的 patch-containment 检查全部严格排除；T/P 共同 source patch 的 incidence block 为一个 owner、两个 channels。
3. **仍未取得的全域原始收据：** 完整 (Y_D) 的所有 base labels/coordinates 与 serialized (F_2)、CCE-271 原生 active-parent-ID/successor-slot-ID/patch payload，以及全 M-base old-owner containment census 尚未出现。故不能宣称 CCE-271 全 frontier 的 source-native instantiation，也不能宣称 all-parent residual row 已闭合。

因此本轮的准确状态是：

[
\boxed{\text{D3 owner canonical address join: PASS}}
\]
[
\boxed{\text{third-parent local geometry and paired occurrence join: PASS_LOCAL}}
\]
[
\boxed{\text{CCE-271 native frontier receipt / full }F_2\text{ payload: OPEN}}
\]

---

## 1. 固定共同源与母分母

唯一 canonical anchor 仍为：

[
c_*=(M_D,\pi_*,N=101,p=0,W2.w2),
\quad
\mathrm{mother\_source\_id}
=\texttt{sha256:40aaf8e4c7a1a2f34668caf7101e5a3bbc63bb4910e549fa480d476def1e51f},
]
[
\nu_3^Y=\nu_2^YQ^Y_{3|1,2},
\qquad
D_3(Y)=D_{W2}^{(3)}(Y).
]

FINAL-084、FINAL-086、FINAL-087 均登记同一 mother source ID、(
u_3^Y) 与 (D_3(Y))。FINAL-084 的 conservation 字段明确：
- `same_nu3=true`；
- `same_D3=true`；
- residual mass 未置零、未重新归一；
- source points 未丢弃。

因此 D4 不引入新的 per-channel denominator。所有后续 conditional row 都是这个第三代 source tower 在指定 parent/patch/channel 上的 restriction 或 Borel pushforward。

---

## 2. 收据 1：CCE-230 local d3 owner → XB03 canonical tokens

### 2.1 Canonical address grammar

CCE-214 的实际 source-ID generator 使用：

[
\operatorname{short}(N,a)
=
\operatorname{SHA256}\big(
\operatorname{UTF8}(\operatorname{canonicalJSON}([N,a]))
\big)[:20],
]
其中 JSON 使用 UTF-8、`ensure_ascii=false`、`sort_keys=true`、紧凑 separators。CCE-214 script 的 `source_ids()` 明确使用 namespace `CCE-214.REL` 和 `CCE-214.VEL`。

d3 的 source genealogy 由 CCE-230、CCE-294、FINAL-086/087 一致给出：
[
\text{parent}=d2,\quad \text{child}=d3,\quad
\ell_3=x_{d3}^0-x_{d2}^0,\quad v_3.
]

### 2.2 两个独立 hash 重建

Offset address：
[
a_{\ell_3}=\{
\texttt{diagram: W2.w2/N101/pi_*},
\texttt{parent_label: d2},
\texttt{child_label: d3},
\texttt{primitive_offset: ell3=x_d3^0-x_d2^0}
\}.
]
在 CCE-214 的 `CCE-214.REL` namespace 下重算得到：

[
\operatorname{short}(\texttt{CCE-214.REL},a_{\ell_3})
=\texttt{43c2f52483a83027278d}.
]
故 canonical token 是
[
\boxed{\texttt{REL@43c2f52483a83027278d}},
]
与 FINAL-084/086/087 的 d3 offset owner 完全一致。

Velocity address 在同一 address 上增加 `primitive_velocity: v3`，namespace 使用 `CCE-214.VEL`。独立重算得到：

[
\operatorname{short}(\texttt{CCE-214.VEL},a_{v_3})
=\texttt{3a2322b67b711aea1fd8},
]
故
[
\boxed{\texttt{BIRTH.V@3a2322b67b711aea1fd8}},
]
与 CCE-294 correction receipt 及 FINAL-084/086/087 完全一致。

### 2.3 Local ID crosswalk

| CCE-230 local ID | canonical source address | canonical W2 token | 裁决 |
|---|---|---|---|
| `CCE230.REL.d3.9170c347bc42700acca4` | ((d2,d3,\ell_3=x_{d3}^0-x_{d2}^0)) | `REL@43c2f52483a83027278d` | PASS_RECONSTRUCTED_ADDRESS_ALIAS |
| `CCE230.BIRTH.V.d3.8449c3fe8d581ae92fc5` | ((d2,d3,\ell_3,v_3)) | `BIRTH.V@3a2322b67b711aea1fd8` | PASS_RECONSTRUCTED_ADDRESS_ALIAS |

这里的 PASS 是**按相同 W2 diagram、parent/child genealogy 与 primitive coordinate address 的确定性 canonicalization**，不是声称 CCE-230 local namespace 字符串本身等于 canonical token，也不是声称历史上已保存过同一份 byte-identical JSON payload。source-variable ID 的独立 occurrence-level materialization仍由 FINAL-087 标记为 partial/open；本轮没有伪造 `factorial-birth-source:d3:v3` 之类的 ID。

这已经闭合 D4 项 1 的 canonical owner token 连接；保留的只是 source-variable/occurrence fingerprint 层，而不是 owner token 层。

---

## 3. 收据 2：第三代 parent、(F_2) 与 visible labels

### 3.1 第三代 parent 绑定

CCE-230 的 parent chain 为
[
b\to d1\to d2,
\qquad
\mathcal F_2=
\sigma(Y_D,\ell_1,v_1,\ell_2,v_2,
\text{all d1/d2 occurrences and pointers}).
]
这正是 XB03J 的 third parent ((Y,\theta_1,\theta_2))。第三 mark 为
[
\theta_3=(\ell_3,v_3),\qquad
x_{d3}^0=x_{d2}^0+\ell_3.
]

### 3.2 Forbidden-set 的可审计表达式

对固定母源 (Y) 与已暴露 parent prefix，条件硬核残余 forbidden set 的结构表达为
[
F_2(Y,\theta_1,\theta_2)
=
F(Y)\cup B(x_{d1}^0,\epsilon)
\cup B(x_{d2}^0,\epsilon),
]
其中 (F(Y)) 是固定母源 (Y) 已暴露粒子的硬核禁入集合。CCE-268 的 (F_n(\theta_{\le n})) 是这一 parent-prefix forbidden set 的抽象字段；CCE-230 的第三代 insertion ratio 则是在该 set 上计算 (R_{\epsilon,3|1,2})。

第三代 patch 是
[
A_3=x_{d2}^0+L_\epsilon,
\quad
L_\epsilon=\epsilon\big((1,1/10,0)+[-10^{-4},10^{-4}]^3\big).
]
其直径满足
[
\operatorname{diam}(L_\epsilon)^2/\epsilon^2
=3/25{,}000{,}000<1.
]
因此同一 (A_3) 至多包含一个 residual particle，CCE-268 的 empty/one-occupant row 与 CCE-230 的第三代 conditional insertion restriction 正好匹配。

### 3.3 Visible-label register 与证据边界

CCE-230 replay 的本地几何标签顺序明确为
[
(a0,a1,b,c,d1,d2,d3).
]
在第三代 parent（尚未揭示 d3）时，本地可见标签是
[
\boxed{(a0,a1,b,c,d1,d2)}.
]
其中心坐标（CCE-230 post-common-prefix/post-(e_0) chart）为：

| label | centre |
|---|---|
| a0 | ((0,0,0)) |
| a1 | ((-2,0,0)) |
| b | ((1,0,0)) |
| c | ((0,1.4,0)) |
| d1 | ((1.7,0.8,0)) |
| d2 | ((2.7,0.9,0)) |

这六个点是 CCE-230 七-label local replay 中的 parent-visible subset，不等同于完整 (Y_D) 的全部粒子坐标。完整 (Y_D) serialized coordinate list 与 (F(Y)) 的逐项 payload 没有在 CCE-230/268/XB03J registries 中找到。因此：
- **PASS_LOCAL_PARENT_FIELD_BINDING**：parent prefix、d1/d2 exposed marks、local visible labels 已明确；
- **PASS_FORMULA_BINDING**：(F_2) 与 CCE-268 的 (F_n) 及 CCE-230 的 (R_{epsilon,3|1,2}) 具有同一 parent-conditioned forbidden-set 角色；
- **OPEN_FULL_F2_SERIALIZATION**：尚无完整 (Y_D) labels/coordinates 的 raw serialized set，不能声称完整 (F_2) payload 已物化。

---

## 4. 收据 3：T/P successor channels 的 W2 source-native bridge

FINAL-086/087 已给出实际 W2 T/P pointer graph。以下使用已有 occurrence/geometry/pointer IDs，不新造 CCE-271 ID。

### 4.1 T channel

| 字段 | 已登记值 |
|---|---|
| parent event | `e12_T` |
| parent geometry ID | `occ:f8849d7f4b9969a66481bf2c` |
| incoming d2 pointer | `physical-line:d2:birth-mark` |
| outgoing d2 parent pointer | `C:occ:f8849d7f4b9969a66481bf2c:d2` |
| d3 incoming pointer | `physical-line:d3:birth-mark` |
| successor occurrence | `e23_T:T:C` |
| successor geometry ID | `occ:bd5d775bd1f93b40aedf52e4` |
| outgoing d2/d3 pointers | `C:occ:bd5d775bd1f93b40aedf52e4:d2/d3` |

### 4.2 P channel

| 字段 | 已登记值 |
|---|---|
| parent event | `e12_P` |
| parent geometry ID | `occ:1981b30e4ec31fd6a9c8fd08` |
| incoming d2 pointer | `physical-line:d2:birth-mark` |
| outgoing d2 parent pointer | `C:occ:1981b30e4ec31fd6a9c8fd08:d2` |
| d3 incoming pointer | `physical-line:d3:birth-mark` |
| successor occurrence | `e23_P:P:C` |
| successor geometry ID | `occ:9c2fb251f920e27b7222d0c1` |
| outgoing d2/d3 pointers | `C:occ:9c2fb251f920e27b7222d0c1:d2/d3` |

两条 branch 共享：
[
(\ell_3,v_3),\quad
\texttt{REL@43c2f52483a83027278d},
\quad
\texttt{BIRTH.V@3a2322b67b711aea1fd8}.
]
FINAL-087 明确记录 `e23_T` 与 `e23_P` 为同一 d3 owner 的两个 branch occurrences，primitive integration count 为 1。

### 4.3 映射到 CCE-271 的 frontier channel 类型

CCE-271 的抽象 channel 类型是
[
i=(\text{active-parent-ID},\text{successor-slot-ID}).
]
本轮可给出 W2 bridge keys：
[
i_T^{W2}=
(\texttt{parent-event:e12_T/occ:f884...},
\texttt{occurrence:e23_T/occ:bd5...}),
]
[
i_P^{W2}=
(\texttt{parent-event:e12_P/occ:1981...},
\texttt{occurrence:e23_P/occ:9c2...}).
]
这是从 source-native parent event、geometry ID、incoming/outgoing pointers 恢复的**可审计 bridge key**。但 CCE-271 原 ledger 并没有保存与这些值逐字相同的 native active-parent-ID 和 successor-slot-ID 字段；不能将 bridge key 伪称为 CCE-271 原始 ID。

所以：
- W2 两条真实 successor occurrence 与 parent pointer chain：**PASS_LOCAL_EXACT**；
- 映射为 CCE-271 typed channel 的语义对应：**PASS_BRIDGE_KEY**；
- CCE-271 原生 ID payload 的 byte-level join：**OPEN_NATIVE_CHANNEL_ID**。

---

## 5. 收据 4：old-owner → candidate-patch containment

CCE-230 的第三代 candidate patch 在 local chart 中为以
[
x_{d2}^0+(1,0.1,0)\epsilon=(3.7,1.0,0)
]
为中心、半宽 (10^{-4}\epsilon) 的立方体。对任一 local label centre (x_a)，到该 patch 的最小距离可用
[
d_{min}(a,A_3)
=
\left(\sum_{j=1}^3
\max\{|x_{a,j}-x_{A_3,j}|-10^{-4}\epsilon,0\}^2
\right)^{1/2}
]
计算。结果：

| old/local label | (d_{min}/\epsilon) | 是否在 patch |
|---|---:|---|
| a0 | 3.83263095 | 否 |
| a1 | 5.78693874 | 否 |
| b | 2.87910750 | 否 |
| c | 3.72144865 | 否 |
| d1 | 2.00986567 | 否 |
| d2 | 1.00487811 | 否 |

所有距离严格大于 1；特别是 d2 的最小距离仍大于 (epsilon)。故六个已 materialize local centres 均不在 (A_3) 中，CCE-271 的 deterministic old-owner incidence set 在此 local slice 上为空：
[
J_{\rm old}^{\rm local}(A_3)=\varnothing.
]
d1/d2 仍保留在 parent/owner history registry 中，但不能因为它们是 parent 就把它们列为该 patch 的 occupant。d3 是本轮 fresh mark，不是 old owner。

**边界：** 这只审计 CCE-230 七-label replay 中第三代 parent-visible 的六个中心。完整 (Y_D) 的全部旧 owner centre list 尚未序列化，故 full M-base old-owner containment census 仍 OPEN。

---

## 6. 收据 5：共同 (Q_3) mark 的 CCE-271 incidence pushforward 与 XB03K residual

令
[
A_{i_T}(s)=A_{i_P}(s)=A_3(s)=x_{d2}^0(s)+L_\epsilon.
]
该等式在本轮是由 CCE-230 同一个 fresh mark ((\ell_3,v_3)) 与 FINAL-087 shared d3 owner 证据建立的 source-level bridge；CCE-271 原生 patch constructor receipt 仍待补。

因为两个 patches 相同，且 (operatorname{diam}(A_3)<\epsilon)，在 residual source 中：
- 空 patch 对应 empty incidence；
- 任一 single residual owner 落在 patch 内时，同时属于 T、P 两个 channel；
- 不可能有两个 distinct residual owners 同时落在该 patch。

因此 CCE-271 partial partition 的非空唯一可能 atom 是
[
\boxed{\pi_3=\big\{\{i_T,i_P\}\big\}.}
]
两个 singleton partitions ({{i_T}})、({{i_P}}) 对应的 incidence cells为空，因为 (A_{i_T}=A_{i_P})。

令 (Phi_{TP}) 为 CCE-230/FINAL-087 的 Borel paired-history transducer，将一个 mark ((\ell_3,v_3)) 同时送入 T/P 两张 sheet，输出 ((e23_T,e23_P)) 及相应 pointer updates。则共同 source restriction 的联合推前为
[
K_{TP}(s,\cdot)
=
\big(q_{3|1,2}(\cdot\mid s)\big|_{A_3\times\mathbb R^3}
\big)\circ\Phi_{TP}^{-1},
]
并且 primitive integration 计数为 1，而不是 2。

空 patch 的概率为
[
p_0(s)=
\frac{Z_\epsilon(F_2(s)\cup A_3(s))}
{Z_\epsilon(F_2(s))}.
]
它是“两个 channel 的共同 patch 均为空”，不是“全第三代没有任何其他 source mark”。patch 外 marks 和未物化的 history destinations 仍需留在共同母源补集/typed residual 中。

对 transducer 未能完整物化的 pointer、suffix、selector、restart destinations，使用 XB03K 的 typed residual contract：
[
\text{source ID + owner token + first-failed gate + raw payload}
\longmapsto
\text{typed residual destination}.
]
不得把这些 residual 默认为 no-birth、neutral 或零质量。FINAL-084 的 conservation 也明确禁止 residual mass zeroing/renormalization。

**裁决：**
- 共同 d3 owner 的 T/P paired pushforward：**PASS_LOCAL_CONDITIONAL**；
- CCE-271 partial-partition atom (pi_3) 的 source-level incidence：**PASS_LOCAL_CONDITIONAL**；
- 全部第三代 marks / all-parent destinations / XB03K 全源 residual row：**OPEN**，不由本 patch pushforward 推出。

---

## 7. 当前统一装配图（D4 后）

[
\begin{array}{c}
\boxed{Y,\theta_1,\theta_2}
\quad\text{one W2 mother source }\nu_3^Y,D_3(Y)
\\[2pt]
\downarrow\ \mathcal F_2,\ F_2(Y,\theta_1,\theta_2)
\\
\boxed{\text{third parent }s=(Y,\theta_1,\theta_2)}
\\
\downarrow\ Q^Y_{3|1,2}\text{ on one fresh }(\ell_3,v_3)
\\
\boxed{A_3=x_{d2}^0+L_\epsilon}
\quad\longrightarrow\quad
\boxed{p_0(s)\;\text{or one occupied owner}}
\\
\hspace{22mm}\downarrow\ \text{one canonical d3 owner}
\\
\boxed{
\begin{matrix}
\texttt{REL@43c2...}\\
\texttt{BIRTH.V@3a232...}
\end{matrix}}
\\
\downarrow\ \Phi_{TP}\text{ one mark, two occurrences}
\\
\boxed{\{i_T,i_P\}\text{ one CCE-271 incidence block}}
\\
\downarrow
\\
\boxed{e23_T\;\oplus\;e23_P\text{ paired branch history}}
\\
\downarrow\ \text{incomplete pointer/suffix/selector}
\\
\boxed{\text{XB03K typed residual, mass preserved}}
\end{array}
]

并行的 CCE-267 owner-once 规则负责 canonical owner quotient；CCE-268 负责指定 patch 的空/单占据 reveal row；CCE-271 负责 finite-frontier joint incidence；CCE-230/FINAL-087 负责具体 W2 third-parent geometry/pointer graph；XB03J 负责唯一外层 (D_3(Y))；XB03K 负责不完整历史的 typed residual conservation。CCE-077 仍保持 sidecar。

---

## 8. D4 五项工作状态表

| # | 目标 | D4 裁决 | 剩余边界 |
|---:|---|---|---|
| 1 | CCE-230 local d3 owner → XB03 canonical token | **PASS_RECONSTRUCTED_ADDRESS_ALIAS**（offset 与 velocity 均 hash 重现） | occurrence-level source-variable ID/fingerprint 未发放 |
| 2 | 恢复第三代 parent 的 (F_2) 与 visible labels | **PASS_LOCAL_PARENT/FIELD/FORMULA** | 完整 (Y_D) 坐标与 serialized (F_2) OPEN |
| 3 | CCE-271 T/P channels 与共同 patch | **PASS_LOCAL_W2_BRIDGE_KEY** | CCE-271 原生 active-parent/slot IDs 和 patch payload OPEN |
| 4 | old-owner containment | **PASS_LOCAL_SIX_LABEL_AUDIT** | full M-base owner centre census OPEN |
| 5 | (Q_3) → joint incidence pushforward → XB03K residual | **PASS_LOCAL_CONDITIONAL** | all-marks/all-parent complete destination row OPEN |

---

## 9. 下一道门

建议下一步不再重复 hash、centre geometry 或 owner-once 推导，而是：

# UGS-001D5 — Full Parent Payload and Native Frontier Materialization

仅追踪三个真正剩余的 source-native payload：
1. 从 XB03J/CCE-173 的 (Y_D) 母源记录恢复完整 exposed-label coordinate list，并实际序列化 (F_2(Y,\theta_1,\theta_2))；
2. 将 CCE-271 的 active-parent-ID、successor-slot-ID 与本轮 T/P bridge keys 建立正式 native-ID crosswalk，并将 (A_{i_T}=A_{i_P}=A_3) 写成原始 patch-constructor receipt；
3. 将完整 old-owner registry 对 (A_3) 做 containment census，之后才可把 local incidence block 升级为该 W2 frontier 的 complete old/fresh owner partition。

在这三项之前，不宣称 CCE-271 的全 frontier kernel 已经被 source-native 实例化，也不宣称 W2 all-parent residual destinations 已闭合。

**D4 的实质进展：** d3 canonical owner 身份已由历史 canonical hash grammar 独立重建；W2 T/P e23 parent-pointer graph 已能定位到同一 source mark；局部旧 owner 不占据第三代 patch；共同 source mark 的两个分支可由 CCE-271 的单 block 联合核解释。剩余问题已压缩为完整母源 payload、native channel IDs 与全 owner census 三项，而非再寻找新的生成公式。
