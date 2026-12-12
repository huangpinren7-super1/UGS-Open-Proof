# UGS-001D21 — PG-3G-B1: Cross-Chart Triangular Compatibility and Scoped Gluing

日期：2026-11-28  
目标分支：research/cce-088-first-connector-bridge  
写入范围：仅 CCE test/；不修改 HCWS/SCG 冻结理论；不运行 runner/Actions。  
承接：CCE-184、CCE-201B、CCE-223/P2、CCE-264 RI01-SRC02/SRC03、CCE-276/278、FINAL-069、FINAL-073、A7-ATLAS-2D/2E/2F/2G、FINAL-092、UGS-001D19/20。

## 0. 总裁决

PG-3G-B1 完成了一个严格的分层裁决：

**A. 固定 W2 三代 \(\Theta_{18}\) 的 17-chart collar atlas：PASS。**  
76/76 个真实 pairwise source overlaps、166/166 个真实 triple source overlaps 均有严格 source-interior rational preimage。17 张图册都是同一个 canonical Borel typed source constructor \(F_{W2}\) 的限制。因而共同 source coordinates 上所有 pairwise transitions、逆映射及已登记 triple cocycles 均为 identity；该恒等逐字段覆盖已定义的 typed Borel source record。

**B. EXT1 registered D-star → W2 的三代共同物理源扩张：PASS_CONDITIONAL。**  
A7-ATLAS-2D 给出同一 101-visible-label parent 下的三代 Borel source bijection、\(\det D\Phi^{(3)}=1\)、第三条件核 intertwining 及共同源域 RN=1；假设两侧第三次 insertion 来自同一 parent-dependent grand-canonical residual conditional law。该结论是物理 birth marks/source measure 的自然性，不自动给出 EXT1 624D 全动态 C/O typed selector。

**C. 不同 M-base、partition、graft、restart 的无标签 master atlas：OPEN。**  
现有资料没有提供这些所有 strata 的共同 source embeddings、逐项 pointer/owner bijections、全 endpoint/RN/suffix intertwining 和全 triple cocycle。不能将 W2 的 17-chart PASS 或 EXT1/W2 的条件 source naturality扩大成这一全局结论。

因此 PG-3G-B1 的固定 W2 atlas 子定理闭合；全局 PG-3G-B 尚未闭合。

## 1. 证据对齐与版本核验

本轮以分支 research/cce-088-first-connector-bridge 的实际 HEAD 为基准，检查：
- CCE test/Final/FINAL-073_P277_B2R_5e_Canonical_W2_D3_Source_and_e23_Suffix_Jacobian_2026-11-26.md；
- CCE test/Final/CCE-264/CCE-264-RI01-SRC02_W2_Common_Borel_Source_Constructor_and_First_Overlap_2026-11-26.md；
- CCE test/Final/CCE-264/CCE-264-RI01-SRC03_All_Pair_and_Triple_Source_Preimages_2026-11-26.md 及其 exact registry；
- CCE test/A7_ATLAS_2D_Third_Birth_Naturality_and_Commuting_Square_2026-11-27.md；
- CCE test/A7_ATLAS_2E_Finite_Depth_Common_Source_Extension_Tower_2026-11-27.md；
- CCE test/CCE-184、CCE-201B、CCE-223/P2、Source Registry/source_overlap_cocycle_registry.json；
- CCE test/FINAL/FINAL-083/088/090/092 等 source/restart/scope records。

### 1.1 A2 文件的分支同步修复

UGS-001D20 的原始提交 c7ba5996... 可读取，但它不在本轮核验的活动分支 tree 中。为避免后续证明依赖一份未进入目标分支的文件，本轮已将同一文件内容恢复到活动分支：

CCE test/UGS-001D20_PG3GA2_Canonical_Third_Birth_Owner_Crosswalk_and_Source_Map_Identification_2026-11-27.md

恢复提交：9612411d23d4c5b52162b1f17edb3683ef79d52f。

恢复只补入既有 UGS-001D20 报告，不改变其数学结论，不改动任何 HCWS/SCG 文件。

## 2. 固定 W2 图册的共同 source constructor

固定母源为

\[
Y=(a_0,\ldots,a_{99},b),\quad |Y|=101,
\]

source context 为 \(M_D/\pi_*/N=101/p=0/W2.w2\)，完整三代分母为 \(D_3(Y)=D_{W2}^{(3)}(Y)\)。

CCE-278 定义的有限阶段 source-state maps 及其 typed fields，在

\[
\Theta_{18}=U_1\times U_2\times U_3
\]

上是 Borel。CCE-264 RI01-SRC02 将它们经可逆仿射 parent crosswalk \(\Psi\) 表示在 parent collar coordinates 上，并定义共同构造器

\[
F_{W2}:\Theta_{18}\longrightarrow\mathsf S_{W2}^{typed}.
\]

它记录的不是 word string 或裸坐标，而包括：
- mother source/context 与 primitive marks；
- T/P affine flights、sheet/action 与 ordered occurrences；
- canonical physical-line pointers、incoming/outgoing segments；
- O-consumed-root keys、DHM/physical-merger graphs；
- canonical owner-once ledger；
- endpoint/jet、finite suffix 与已登记 terminal/restart/residual tags。

17 个 collar chart \(C_i\) 的局部构造器均定义为同一个 \(F_{W2}\) 的限制，而不是独立拟合的 17 个函数。

## 3. 76 pairwise 与 166 triple overlap：已完成的精确结果

RI01-SRC03 对全部 17 个 collars 完成 exact rational source-preimage census：

\[
\#\{(i,j):i<j,\ O_{ij}\ne\varnothing\}=76,
\qquad 76/76\ \text{source preimages PASS}.
\]

从 \({17\choose3}=680\) 个组合中精确识别 166 个非空 triple overlaps，并逐个构造严格位于三个 collars、\(U_1,U_2,U_3\) 内部的 rational source witness：

\[
166/166\ \text{triple source preimages PASS}.
\]

因此这些交集不是只在 parent hull 或边界面上相交；每一个已登记交集都含有真实 source-coordinate 的开邻域。

### 3.1 Transition、逆与 cocycle

在共同 parent coordinates 下，17 个局部图册都是同一 global source parameterization 的限制。因此对每个真实 pair overlap：

\[
g_{ji}=\operatorname{id},\qquad
g_{ij}=g_{ji}^{-1}=\operatorname{id}.
\]

对每个已登记 triple overlap：

\[
g_{ki}\circ g_{jk}\circ g_{ij}
=\operatorname{id}.
\]

更强的是，SRC03 的 identity 是函数级 Borel typed-record identity：若 \(\mathcal F_i,\mathcal F_j\) 表示 \(F_{W2}\) 在相应 collar 上的限制，则在共同 source overlap 上

\[
\mathcal F_j\circ(g_{ji}\times\operatorname{id}_{U_3})
=\mathcal F_i.
\]

该等式逐字段保持 source mark、T/P affine flight、physical pointer、O-consumption、DHM/merger graph、ordered occurrence、owner-once ledger、endpoint/jet 与 finite suffix。它不是中心值拟合，也不要求将 continuum snapshots 序列化成 byte arrays。

## 4. PG-3G-B1 的三角交换定理

令 \(X_i\) 为第 \(i\) 个 collar chart 的真实 source domain，\(X_{ij}=X_i\cap X_j\) 为其 source-interior overlap。令 \(\kappa_i:X_i\to\Theta_{18}\) 为由 RI01 parent crosswalk 给出的共同 source parameterization。定义：

\[
\chi_{ij}=\kappa_j^{-1}\circ\kappa_i
\]

（在共同 \(\Theta_{18}\) coordinates 中即 identity）。令 \(\mathsf T\) 为 CCE-278/162A 所定义的共同 typed source-state constructor，并令 \(\mathcal G_i\) 为其在 chart \(i\) 上的 parent-first/child-fibre-second observable representation。由于各局部表示均来自同一个 \(\mathsf T\)，target-side typed transition \(\Psi_{ij}\) 是 canonical field identity。

**定理 4.1（固定 W2 三代 collar atlas 的 typed triangular naturality）。**  
假设：
1. \(X_i\) 是 RI01-SRC03 登记的 17 个 W2 collar source domains；
2. 每个 \(\kappa_i\) 是其登记的可逆 parent-coordinate representation；
3. \(\mathsf T\) 是 CCE-278 定义在 \(\Theta_{18}\) 上的共同 Borel typed source constructor；
4. 使用同一 \(M_D/\pi_*/N=101/p=0/W2.w2\) mother source、同一第三代 primitive owner \(o_3\)、同一 \(Q^Y_{3|1,2}\) 与完整 \(D_3(Y)\)；
5. 只在已登记真实 source overlaps 上比较 chart restrictions。

则对每个 76 个 pairwise overlaps：

\[
\boxed{
\mathcal G_j\circ\chi_{ij}
=\Psi_{ij}\circ\mathcal G_i,
\qquad \Psi_{ij}=\operatorname{id}_{\mathsf S_{W2}^{typed}}.
}
\]

且每个逆 transition 精确成立；对 166 个 triple overlaps，transition composition 满足 identity cocycle。上述交换逐字段保持 canonical d3 owner、T/P occurrence distinction、physical pointers、segments、C/O state、endpoint/jet 和 finite suffix。

**证明。** 固定一个真实 source point \(x\in X_{ij}\)。由定义，\(\kappa_i(x)=\kappa_j(\chi_{ij}(x))\) 是同一个 \(\Theta_{18}\) source point。两侧 typed outputs 均由同一个 Borel map \(\mathsf T\) 在该 source point 取值，故字段逐项相等，即得到交换式。逆 transition 由 \(\chi_{ji}=\chi_{ij}^{-1}\)；在共同坐标下两者均为 identity。对 triple overlap，三个局部 maps 都是同一个 \(\mathsf T\) 的限制，故三条 identity transitions 的复合为 identity。76/166 个真实 overlap 与 source-interior witnesses 由 SRC03 exact registry 逐项给出。证毕。

### 4.1 与 parent-first / child-fibre-second 的兼容

在固定 W2 registered product box 上，parent map \(P_2\) 的 G12 单射与 CCE-276 的 H3 whole-root child-fibre injectivity 已组成 G18 triangular injectivity。RI01 collar 是该 parent root domain 的限制，H3 证书可限制到每个 collar，不需要重算。

因此在本定理范围内，chart transition 不改变 parent point、canonical d3 child coordinates 或 owner field；三角分解在 overlap 上保持不变。该结论只使用已注册 W2 box 上的 G12/H3/G18，不将 H3 外推到其他 source sectors。

## 5. G1–G5 在固定 W2 atlas 上的准确状态

| Gate | 固定 W2 17-chart atlas | 范围说明 |
|---|---|---|
| G1 source/pointer identity | **PASS** | 同一 \(F_{W2}\) 的逐字段 typed identity；仅登记的 W2 source domains |
| G2 endpoint compatibility | **PASS_LOCAL** | 同一 endpoint/jet fields 在 overlap 上逐点相同；完整 endpoint-fibre RN/physical clock calibration 另计 |
| G3 source measure/kernel | **PASS_CONDITIONAL_SOURCE_LEVEL** | 同一 \(Q_{3|1,2}\)、\(D_3\) 与共同 source restrictions；不宣称所有 chart image 的全局 mass descent 已完成 |
| G4 selector/suffix | **PASS_LOCAL** | CCE-278/162A 的同一 selector/transducer 在共同 resolved domain 上给出同一 typed suffix；域外 restart selector 仍 OPEN |
| G5 cocycle/quotient | **PASS_76_PAIR_166_TRIPLE** | 全部已登记真实 pair/triple source overlaps 上 identity cocycle |

这里必须区分三种 measure statements：
1. **已完成：** 同一 source point 上的 source measure/kernel restriction 与分母约定一致；
2. **已完成：** A7-2D 在同一物理第三 residual conditional law 假设下，EXT1/W2 三代 source measure RN=1；
3. **未宣称：** 对 \(\Theta_{18}\) 外所有 chart images、所有 sectors 做全局 mass descent、跨图像分离和完整 endpoint disintegration。

不对 17 张图册分别归一化；所有 source restrictions 都保留同一个 \(D_3(Y)\)。同一 source history 的重复 chart representation 只在 source-ID quotient 下计一次；不同 histories 即使 endpoint 相同仍保留为不同 fibre contributions。

## 6. EXT1 618D D-star 到 W2：条件 source naturality，而非完整 typed atlas

A7-ATLAS-2D 在同一有序 101-visible-label parent 上构造：

\[
\Phi_{E\to W}^{(3)}:
(Y,\ell_1^E,v_1,\ell_2^E,v_2,x_{d_3},v_3)
\mapsto
(Y,\ell_1^W,v_1,\ell_2^W,v_2,\ell_3^W,v_3),
\]

其中 \(\ell_3^W=x_{d_3}-x_{d_2}\)。这是 Borel 双射，\(\det D\Phi^{(3)}=+1\)，并逐点保持 \(d_1,d_2,d_3\) 物理 birth marks。

在两侧第三次 insertion 确由同一 parent-dependent grand-canonical residual conditional law 诱导时：

\[
(\Phi_{E\to W}^{(3)})_*\nu_E^{(3),Y}
=\nu_{W2}^{(3),Y},\qquad
\frac{d(\Phi_{E\to W}^{(3)})_*\nu_E^{(3),Y}}
{d\nu_{W2}^{(3),Y}}=1.
\]

第三条件 ratio 使用同一个真实 \(R_{\epsilon,3|1,2}\)，外层完整分母仍为 \(D_3(Y)=D_{W2}^{(3)}(Y)\)。

但是：
- 618D 的 606+6+6 图册附加第三个六维 physical residual fibre 后是 624D source-fibre extension；
- 这不等于原 618D selector 已自动延伸成全 624D 动态 C/O pointer selector；
- A7-2E 的任意有限 \(n\) theorem 是同一物理 ordered births 与同一 parent-dependent conditional law 下的条件 source-coordinate/kernel naturality，不是 all-sector typed-history exhaustion；
- P-side post-e23 C pointer 的未决几何/输出 pointer、其他 restart 的 source-native receipts 仍必须保留。

因此 EXT1/W2 在物理 source marks 和 conditional measure 层级是 PASS_CONDITIONAL；完整 typed-history transition 只在共同 resolved selector domain 上成立。

## 7. 不同 M-base / partition / graft / restart 的 residual 分类

CCE-184 与 CCE-201B/CCE-223 已给出必要的排除规则：

- CCE-076 的 \(w_0/w_1\) 是同一母源上的互斥 Borel velocity cells，不是两个重叠 charts；
- W2 的不同 \(p\)-slices 是不同 source parameter slices；\(p=0\) 的 owner proof 不自动覆盖 interior marks；
- CCE-093D/E 的双 birth source laws必须保留各自 ordered insertion kernel 与实际分母，不能仅按 birth IDs 去标签化；
- \(M_D\) 与反射构造 \(M_E\) 保留各自 source tags/denominators；CCE-225 的局部 source-pointer span 不等于全局 \(M_D/M_E\) identification；
- graft/restart transition 必须带 source ID、owner、segment/pointer、root branch、selector/suffix 与实际 conditional kernel；不能由 endpoint equality 或相同坐标推断。

当前 typed residual/gate：

| 跨图册类别 | 状态 | 缺少的数学对象 |
|---|---|---|
| W2 17 collars / 76 pairs / 166 triples | **PASS** | 无；限固定 \(\Theta_{18}\) |
| EXT1 registered D-star ↔ W2 physical 3-birth source | **PASS_CONDITIONAL** | 全 624D typed selector 不在此结论内 |
| \(w_0/w_1\) | **DISJOINT_SOURCE_CELLS** | 不得制造 overlap map |
| \(M_D\) ↔ \(M_E\) | **TAGGED_SEPARATE / OPEN_GLUE** | common source embedding、owner/pointer bijection、endpoint RN |
| W2 ↔ other M-base/partition | **OPEN** | source-native \(\chi_{ij}\)、owner/segment/root pointer bijections |
| multigraft overlaps | **OPEN** | parent/graft ancestry map、cocycle |
| restart/slab transitions | **OPEN** | restart parent/suffix state、augmented conditional kernel intertwining |
| all-sector master-source quotient | **OPEN** | standard-Borel equivalence relation、global measure descent、all-source exhaustion |

任何缺少源身份或 pointer receipt 的记录都保留为 SOURCE_ID_UNRESOLVED、OWNER_ALIAS_UNRESOLVED、POINTER_LINEAGE_UNRESOLVED、SELECTOR_SUFFIX_UNRESOLVED 或对应既有 typed residual。不能将这些标签当作已证明互斥的物理集合，除非有共同 source embedding 证明。

## 8. PG-3G-B1 定理的范围与不主张

本轮得到的数学结果是两项可引用的定理：

1. **W2 collar typed triangular naturality theorem：** 固定 \(\Theta_{18}\) 上 17-chart、76 pairwise、166 triple 的 source/typed-record transition 与 cocycle 精确闭合；
2. **EXT1/W2 finite-depth physical-source naturality theorem：** 同一实际 grand-canonical conditional birth law 下，有限深度坐标扩张、条件核与 source measure 相容。

本轮没有证明：
- 所有 M-base/partition/graft/restart 都嵌入同一无标签标准 Borel source manifold；
- 所有 chart transition 都有完整物理 owner/pointer/segment/root bijection；
- 全 source-family endpoint RN、全局 G2/APCA、完整 suffix/restart kernel intertwining；
- 所有图册 image 的 global separation、global mass descent 或 conull exhaustion；
- PG-3G-B 的全局 master-source univalence；
- PG-3G-C 的全局 G1–G5 measure-kernel gluing；
- CCE-031D/APCA/PCS/causal-speed bridge。

## 9. 下一门 PG-3G-B2

不再重做 W2 的 76/166 overlaps。下一步只处理真实跨 source-family transition：

1. 对每个候选 pair 先判定其关系属于同一 source 的坐标重表示、同母源互斥 partition、ordered conditional extension，还是不同 source family；
2. 仅对第一类建立 \(\chi_{ij}\)，并要求 source-ID/owner/segment/root-pointer 的双向映射；
3. 对 ordered extension 使用真实 parent-dependent kernel composition，不把 child-added parent tilt 抹掉；
4. 对 \(M_D/M_E\)、其他 M-base、graft、restart 分别保留真实分母与 typed tags，逐项建立 endpoint/suffix/RN intertwining；
5. 在真实 triple overlaps 上证明 cocycle；没有共同 source preimage 的 pair 不制造 overlap；
6. 将所有未解析部分保留在同一个母源质量账本中。

**结论：PG-3G-B1 的固定 W2 三代 atlas 子门已闭合；全局跨 M-base/partition/graft/restart 的 master-source quotient 仍 OPEN。**
