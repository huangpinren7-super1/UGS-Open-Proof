# UGS-001D9 — Paired Parent Projection and Common-Anchor Patch Identity

**日期：** 2026-11-27  
**分支：** `research/cce-088-first-connector-bridge`  
**目标源：** `M_D / pi_* / N=101 / p=0 / W2.w2`  
**母源：** `sha256:40aaf8e4c7a1a2f34668caf7101e5a3bbc63bb4910e549fa480d476def1e51f`  
**共同源测度：** `nu3^Y = nu2^Y Q3|1,2^Y`  
**唯一分母：** `D3(Y)=D_W2^(3)(Y)`  
**本轮限制：** 不重算 D4 geometry，不重算 D5 census/payload/hash，不生成新 occurrence IDs，不调用 Actions/runner。

---

## 0. 结论先行

本轮把 D9 分成两个不可混淆的命题：

- **D9-A（共同源锚点投影）：PASS。** 在同一源点 (s) 上，T/P 两个分支对 (d_2) 的 canonical *birth-source anchor* 投影相同，均为 (x_{d_2}^0(s))。依据是 XB03D 的共同 (d_2) primitive owner、同一三代源树中的单一 (d_2) source mark，以及 CCE-230 的真实第三代插入核对该 anchor 的共同依赖。
- **D9-B（实际 D4 paired patch identity）：OPEN / CONDITIONAL。** 若两支的实际 patch 都以该共同 anchor 为基点，且 source-dependent offset 与 half-width 相同，则 patch 集合严格相等。但 CCE-271 只给出有限 frontier 的一般 Borel patch/owner-incidence 分解原则，CCE-272 的具体有理 patch 属于另一个 pre-eD cell；现有 FINAL-087/089B 没有登记 D4 的两支共同 offset/half-width map。因此不能把条件恒等式冒充成 D4 实际 patch equality。

**关键语义限定：** (x_{d_2}^0(s)) 是第三次源插入所依赖的 (d_2) birth-source anchor，不是 T/P 分支在不同碰撞时刻的动态位置。若把 (x_T,x_P) 定义为 (e12_T,e12_P) 之后的动态位置，则现有材料没有证明二者相等；CCE-230 登记的两个事件时间分别约为 (0.05634648) 与 (1.08020716)，它们不是同一时刻的状态截面。故本报告只证明 canonical source-anchor projection equality。

## 1. 权威结构输入

### 1.1 XB03D：共同 d2 source mark 与分支 pointer 接续

XB03D 的 designated W2 three-generation source tree 将 (d_2,d_3) 加入 (pi_*^{(3)}) 作为真实 factorial source marks 的 singleton blocks；不添加隐藏 Mayer auxiliary labels 或 Penrose tree edges。

(d_2) 的 canonical primitive owner 是同一个二元 source owner：

[
mathfrak o_{d_2}
=
(mathrm{REL}@59e89db43037b752c77c,
 mathrm{BIRTH.V}@37f861e8f2ba57288739).
]

该 owner 同时出现在 (kappa_{12,T}) 与 (kappa_{12,P}) 的 structured occurrence keys 中。T/P 的 event occurrence 和 incoming physical pointers 不同，但 source mark / primitive owner 相同。由 XB03D 的精确 pointer join：

[
operatorname{out}_{d_2}(e12_T)
=operatorname{in}_{d_2}(e23_T)
=C(kappa_{12,T},d_2),
]

[
operatorname{out}_{d_2}(e12_P)
=operatorname{in}_{d_2}(e23_P)
=C(kappa_{12,P},d_2).
]

两侧均无 intervening (d_2) update。这里证明的是各分支内部的 pointer continuation；T/P 的 pointer 字符串不被误写成同一条动态 segment。

### 1.2 CCE-230：第三代真实插入依赖同一 d2 source anchor

CCE-230 的第三次插入核具有 source-native 形式：

[
Q^Y_{3|1,2}
=
mathbf 1_{mathrm{HC}_3},
mu f_0(x_{d_2}^0+ell_3,v_3),
R_{epsilon,3|1,2},
dell_3,dv_3.
]

这里 (x_{d_2}^0) 是真实 parent-dependent insertion anchor；((ell_3,v_3)) 是一次 primitive (d_3) mark。CCE-230 明确规定 T/P branch-distinct occurrences 共用一次 ((ell_3,v_3)) integration。其 local owner namespace 被明确标为 CCE-230-local，未宣称 upstream canonical token crosswalk；本报告因此不使用其 local IDs 来替代 XB03D 的 canonical (d_2) owner。

### 1.3 FINAL-087/089B：只继承登记过的 D4 状态

FINAL-087 记录 T/P 两支的 (e12,e23) geometry IDs、pointer chain、shared (d_2,d_3) owners 与 terminal frontier。其状态仍为 local registered cell；UCL4 complete all-destination row 与 whole-B 均 OPEN。

FINAL-089B 的 14 个 source-native event rows 中，(eD,e12_T,e23_T,eP,eQ,eT,eA,eCD,e12_P,e23_P) 具有 EXACT occurrence rows；三代 (eQ2) occurrence ID/source-variable ID、stable suffix ID、all-parent destination rows 仍 unresolved。D4 geometry、event rows 与 terminal receipt 全部作为既有证据继承，不在本轮重算。

## 2. 定理 D9-A：共同 birth-source anchor 投影

令 (Omega_3(Y)) 为 XB03K 固定的 W2 三代共同源域。对同一源点

[
s=(	heta_1,	heta_2,	heta_3)inOmega_3(Y),
]

记 (m_{d_2}(s)) 为其 (d_2) primitive source mark，(mathfrak o_{d_2}) 为上述 canonical owner。定义两个分支的 *source-anchor projection*：

[
a_T(s):=operatorname{Anchor}igl(Pi_T(s),mathfrak o_{d_2}igr),
qquad
a_P(s):=operatorname{Anchor}igl(Pi_P(s),mathfrak o_{d_2}igr),
]

其中 (Pi_T,Pi_P) 是同一源点的 T/P history projections，而 (operatorname{Anchor}) 只读取 (d_2) 的 primitive birth-source coordinate，不读取碰撞后的 branch-local velocity/segment 状态。

**定理：** 在 XB03D registered W2 three-generation source domain 上，

[
oxed{
a_T(s)=a_P(s)=x_{d_2}^0(s).
}
	ag{2.1}
]

**证明。**

1. (s) 是共同母源 (Omega_3(Y)) 中的一个源点，而非 T/P 两个独立抽样点。故两支投影作用于同一个 primitive source tuple。
2. XB03D 的 source-tree extension 将 (d_2) 作为一个真实 factorial source mark；其 offset 与 velocity 使用同一个 canonical owner (mathfrak o_{d_2})。T/P occurrence keys 的 branch/event/pointer 字段不同，但 (d_2) 的 source owner 不变。
3. 因为 (a_T,a_P) 按定义只读取该 primitive mark 的 birth-source coordinate，两个投影读取的是同一个 (m_{d_2}(s))，所以均等于由该 mark 确定的 (x_{d_2}^0(s))。
4. CCE-230 的 (Q^Y_{3|1,2}) 正是以该 (x_{d_2}^0(s)) 为 parent anchor 生成唯一 (d_3) primitive mark；它没有为 T/P 分别引入两个 (d_2) anchor 或两次 (d_3) 积分。证毕。

**结论的准确范围：** (2.1) 是 source-anchor identity，不是动态轨迹位置 identity。T/P 两支的 (e12) event times、post-collision velocities 与 physical line pointers 可以不同；(2.1) 不要求它们相同。

## 3. 推论：第三代源核的共同锚点与 owner-once

在同一源点 (s) 上，第三代核的 parent-dependent factor 是

[
f_0igl(x_{d_2}^0(s)+ell_3,v_3igr)
R_{epsilon,3|1,2}(Y,s,ell_3,v_3).
]

由于 (2.1)，T/P 两支若仅对同一第三代 source kernel 作 branch projection，其 (f_0) 空间平移基点相同。再结合 XB03D/FINAL-087 的 (d_3) canonical owner

[
mathfrak o_{d_3}
=
(mathrm{REL}@43c2f52483a83027278d,
 mathrm{BIRTH.V}@3a2322b67b711aea1fd8),
]

便得到：

- (d_3) 是同一个 primitive mark；
- T/P branch occurrences 可以不同；
- ((ell_3,v_3)) 只积分一次；
- 不允许把两个 branch occurrences 变成两份独立 birth factors；
- 实际 hard-core residual ratio (R_{epsilon,3|1,2}) 保留在同一个 (Q^Y_{3|1,2}) 中。

这与 XB03K 的共同 (
u_3^Y,D_3(Y)) 账本相容；不引入 branch-specific normalization。

## 4. 定理 D9-B：共同 anchor 下的 paired patch 恒等式（条件定理）

设某个 source-dependent D4 patch 由共同参数化给出：

[
A_sigma(s)
=
a_sigma(s)
+epsilonigl(c_sigma(s)+[-h_sigma(s),h_sigma(s)]igr),
qquad sigmain{T,P},
]

其中 (c_sigma(s)inmathbb R^3)，(h_sigma(s)in(0,infty)^3)，区间按坐标逐项理解。

**条件命题：** 若在某个共同 Borel source domain (S_0) 上，

[
a_T(s)=a_P(s)=x_{d_2}^0(s),
quad
c_T(s)=c_P(s),
quad
h_T(s)=h_P(s),
]

则对每个 (sin S_0)，

[
oxed{A_T(s)=A_P(s).}
	ag{4.1}
]

**证明。** 将 D9-A 的 (2.1) 与共同的 (c,h) 代入两个 affine patch 定义，得到两边具有完全相同的平移向量与同一个中心化盒，故集合逐点相等。两映射均 Borel 时，(smapsto A_T(s)=A_P(s)) 亦是共同 source-dependent Borel patch map。证毕。

这是严格的集合恒等式，不需要任何外部程序回执。但它的假设中仍含有 D4 实际 patch 的共同参数条件；这部分必须由 D4 的数学结构本身提供。

## 5. 为什么本轮不能把 D9-B 升级为 D4 实际 PASS

对现有材料逐项检查：

| 材料 | 已有数学内容 | 对 D4 patch equality 的作用 |
|---|---|---|
| XB03D | 同一 (d_2) owner；T/P 分支 occurrence；两侧精确 (e12	o e23) pointer join | 证明共同 source anchor 的来源身份；不登记 patch offset/half-width |
| CCE-230 | 真实 (Q_{3|1,2}) 使用 (x_{d_2}^0+ell_3)；T/P 共用一次 d3 mark | 证明插入核的共同 parent anchor；不是 D4 patch map |
| CCE-271 | (i=(active parent,successor slot)) 的有限 frontier；一般 Borel (A_i(s))；owner-incidence partial-partition disintegration | 证明有限 frontier 的联合分解原则；不指定 D4 的 (c_T,c_P,h_T,h_P) |
| CCE-272 | 精确有理 parent-affine patch schema | 其 snapshot 是 pre-eD，两个 channel 的中心分别为 ((-3/10,5/2,0)) 与 ((3/10,11/10,0))，不能移植成 post-e12 D4 的共同参数 |
| FINAL-087 | D4 T/P event geometry、pointer genealogy、shared d2/d3 owners、terminal frontier | 继承已有 D4 记录；未登记 paired patch 参数映射 |
| FINAL-089B | 14 行事件记录及显式 unresolved occurrence/suffix/all-destination residual | 继承记录；未提供 complete all-parent patch row |

因此，当前缺失的不是一个外部 invocation，而是一个**内生的 D4 patch parameter identity**：

[
c_T(s)stackrel{?}=c_P(s),
qquad
h_T(s)stackrel{?}=h_P(s),
]

以及这两个参数是否确实以 source-anchor (x_{d_2}^0(s)) 而非 branch-local post-collision position 为基点。

CCE-271 的一般定理不能替代这个具体映射；CCE-272 的 pre-eD patch 参数也不能跨 cell 移植。故实际 D4 的 (4.1) 仍 OPEN。

## 6. 证明状态裁决

| 子门 | 状态 | 说明 |
|---|---|---|
| 同一源点上的 (d_2) primitive mark | PASS | XB03D source-tree extension |
| T/P 共享 canonical (d_2) owner | PASS | XB03D structured occurrence keys |
| T/P 两支各自的 (e12	o e23) pointer continuity | PASS_LOCAL_EXACT | XB03D 精确 structured pointer equality |
| (a_T(s)=a_P(s)=x_{d_2}^0(s)) | **PASS（source-anchor projection）** | 由同一 source mark/owner 直接推出 |
| 第三代插入核使用共同 (x_{d_2}^0(s)) | PASS | CCE-230 实际 (Q_{3|1,2}) |
| T/P 共用一次 d3 primitive integration | PASS_LOCAL | CCE-230 + XB03D + FINAL-087 |
| 若共同 anchor 且共同 (c,h)，则 (A_T=A_P) | PASS_CONDITIONAL | 直接的 affine-set identity |
| D4 实际 (c_T=c_P) | OPEN | 无 D4 source-dependent patch parameter record |
| D4 实际 (h_T=h_P) | OPEN | 无 D4 source-dependent half-width record |
| D4 实际 paired patch equality | OPEN | 不能从 CCE-271/272 或 event pointer 单独推出 |
| 全部 D4 parent destinations / whole-B | OPEN | 继承 FINAL-087/089B 原有边界 |

## 7. 对 D7 的正式修订

D7 的第 6 项应改写为：

> **共同 source-anchor projection 已有数学证明：** T/P 两支是同一 W2 三代源点的分支投影；它们引用同一个 canonical (d_2) primitive owner，故对 (d_2) birth-source coordinate 的投影相同，并且正是 CCE-230 第三代条件插入核中的 (x_{d_2}^0(s))。

D7 的第 5、7 项则不能仅凭共同 owner 或 pointer equality 宣告完成。它们需要实际 D4 source-dependent patch 参数恒等式，而不是外部 producer receipt。

## 8. 下一道精确数学门：UGS-001D10

**UGS-001D10 — D4 Endogenous Patch-Parameter Identity and Paired Frontier Gluing**

只做以下数学工作：

1. 以 FINAL-087 的已登记 T/P parent chain 与 XB03D 的 (kappa_{12},kappa_{23}) 为输入，确定 D4 successor patch 的 parent-anchor 究竟是 source birth anchor 还是 post-collision dynamic position；两者必须在定义上分开。
2. 从 D4 已登记的 frontier/geometry 规则中恢复 (c_T(s),c_P(s)) 与 (h_T(s),h_P(s)) 的内生定义；不得使用 CCE-272 pre-eD 数值代替。
3. 若它们由同一 source-state 规则生成，证明 (c_T=c_P)、(h_T=h_P)，由 D9-A 与 D9-B 得到实际 (A_T=A_P)；若定义确实 branch-dependent，则计算并保留真实差异，不得强制相等。
4. 将每个未定义或未对齐的 successor 目的地放入 XB03K 的原有 typed residual，并保持共同 (
u_3^Y,D_3(Y))。
5. FINAL-087/089B 的 D4 geometry、14 event rows、D5 105-owner census、payload 与 d3 hashes 全部继承，不重算。

## 9. 最终裁决

本轮已真正证明共同 (d_2) **birth-source anchor** 的 T/P 投影恒等式，并把它接入 CCE-230 的真实第三代插入核。由此，D9 的“共同源锚点”部分关闭。

本轮没有把 branch-local 动态位置误写成共同 birth anchor，也没有把一个条件 affine identity 误报成 D4 实际 patch equality。**实际 D4 paired patch equality 仍 OPEN，且其唯一核心剩余量已缩减为 source-dependent offset/half-width 的内生一致性。**

本报告不宣称 whole-B、全体 successor destinations、APCA/PCS、CCE-031D 或 universal causal-speed bridge 已闭合。
