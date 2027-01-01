# UGS-001D23 — PG-3G-B2: M_D/M_E Common Upper Source and Recursive-Generator Bridge

日期：2026-11-28  
分支：research/cce-088-first-connector-bridge  
承接：UGS-001D19/20/21/22；A7-ATLAS-2D/2E；FINAL-073；CCE-264 RI01-SRC02/SRC03；CCE-276/278；FINAL-084。  
执行边界：只写 CCE test/；不修改 HCWS/SCG 冻结文件；不运行 runner/Actions；不重算 W2 76/166 overlaps。

## 0. 本轮结论

历史材料中已经存在一条强于“跨家族结构重复”的桥：A7-ATLAS-2D 在同一个 ordered 101-visible-label parent Y 上，显式构造 EXT1 三代物理 residual source 到 W2 三代相邻-offset source 的 Borel 双射，并在共同 parent-dependent grand-canonical residual conditional law 假设下证明真实 source measure 的推前 RN=1。A7-ATLAS-2E 将同一结构提升到任意有限深度 ordered birth extension tower。

因此本轮将 B2-MDME-01 的状态作如下精细升级：

1. **共同上层生成结构：** 已有强证据。A7-2D/2E 的 ordered physical birth marks、parent-dependent conditional kernels、forbidden-set recursion、owner-once rule 构成统一有限深度 source-extension grammar。
2. **EXT1 ↔ W2 的固定共同-parent 三代物理源层：** PASS_CONDITIONAL_SOURCE_ISOMORPHISM。存在显式双向 Borel map、物理 marks 保持、Jacobian +1、条件核 intertwining 与 source-measure RN=1。
3. **把该结果认定为本项目命名的 M_E ↔ M_D：** 需确认 M_E 的 canonical mother-source anchor 正是 A7-2D 的 EXT1 source family。A7-2D 给出同一 ordered parent Y 和物理 marks，但未声称两个 namespaced mother-source hash token 字符串逐字相同；故 hash-level identity 不能擅自宣布。
4. **完整 typed-history equivalence：** 仍 OPEN。FINAL-084 明确留下 P-side post-e23 三条 C 的 outgoing geometry/pointer/segment residual；618D 的 624D/630D selector 也未由 source-coordinate map 自动获得。
5. **全局 master-source quotient：** OPEN。有限深度同源桥和共同生成 grammar 不等于所有 M-base、partition、graft、restart families 已被同一个 source atlas 穷尽。

这不是回退到 R4；而是将已证实的 source-measure layer 提升为 R1，将未证实的 typed-history completion 单独保留为 residual subobject。

## 1. 上层对象：递归生成器，而非固定 word 列表

用一个有限深度 source-generation state 表示递归系统：
\[
\mathfrak G_n=(Y,\mathbf z_{1:n},\mathsf O_{1:n},\mathsf F_{1:n},
Q_{1|0},Q_{2|1},\ldots,Q_{n|n-1},\mathsf H_n,\mathsf R_n).
\]
这里：
- Y 是 ordered physical parent/source context；
- z_j=(x_{d_j}^0,v_j) 是第 j 个 primitive physical birth mark；
- O_j 是该 birth 的唯一 primitive owner；
- F_j=F_{j-1}\cup B(x_{d_j}^0,\epsilon) 是逐代 forbidden-set state；
- Q_{j|j-1} 是依赖完整 parent state 的真实条件插入核；
- H_n 是由 source-native first-root/C-O transducer 生成的 typed history；
- R_n 是尚未 resolved 的 restart/selector/pointer/residual record。

递归律是：
\[
\mathfrak G_j=\mathsf{Ext}(\mathfrak G_{j-1};z_j,Q_{j|j-1}),
\qquad
\nu_j=\nu_{j-1}Q_{j|j-1}.
\]
这给出一个上层有限深度生成 grammar。不同家族可以是同一 \(\mathfrak G_n\) 的不同坐标表示，也可以是同一 grammar 在不同母源、partition cell 或 restart boundary 上的不同实例；必须再用 source anchor 和 typed naturality 判断是哪一种。

关键点：共同上层是“生成器及其带类型输入/输出”，不自动意味着任意两条生成路径是同一个物理 source point。对相同 generator 的两次不同输入，仍然可以得到不同源对象。

## 2. 已有 EXT1/W2 三代 source isomorphism

固定有序 101-visible parent
\[
Y=(a_0,\ldots,a_{99},b).
\]
A7-ATLAS-2D 的 EXT1 三代 source 使用物理 marks
\[
(z_1,z_2,z_3),\qquad z_j=(x_{d_j}^0,v_j).
\]
W2 使用
\[
\ell_1^W=x_{d_1}^0-x_b,\quad
\ell_2^W=x_{d_2}^0-x_{d_1}^0,\quad
\ell_3^W=x_{d_3}^0-x_{d_2}^0,
\]
速度保持不变。前两代映射继承 A7-2C；第三代显式映射为
\[
\ell_3^W=x_{d_3}^0-x_{d_2}^0,
\qquad
x_{d_3}^0=x_{d_2}^0+\ell_3^W.
\]
所以
\[
\Phi_{E\to W}^{(3)}:
\Omega_E^{(3),Y}\longrightarrow\Omega_{W2}^{(3),Y}
\]
及其逆均为 Borel，物理有序 tuple (Y,d_1,d_2,d_3) 逐点保持，微分为块下三角矩阵且
\[
\det D\Phi_{E\to W}^{(3)}=+1.
\]

第三步的真实条件核在两侧分别以物理位置或相邻 offset 表示：
\[
Q^E_{3|1,2}(dz_3\mid Y,z_1,z_2)
=\mu\,1_{HC_3}f_0(x_{d_3}^0,v_3)
\frac{Z_\epsilon(F_{Y,2}\cup B_3)}{Z_\epsilon(F_{Y,2})}
\,dx_{d_3}^0dv_3,
\]
\[
Q^W_{3|1,2}(d\ell_3dv_3\mid Y,\theta_1,\theta_2)
=\mu\,1_{HC_3}f_0(x_{d_2}^0+\ell_3,v_3)
\frac{Z_\epsilon(F_{Y,2}\cup B(x_{d_2}^0+\ell_3,\epsilon))}
{Z_\epsilon(F_{Y,2})}
\,d\ell_3dv_3.
\]
固定 parent 时 dx_{d_3}^0=d\ell_3，故第三条件核 intertwine。若 EXT1 与 W2 使用同一实际 grand-canonical residual conditional law，则
\[
(\Phi_{E\to W}^{(3)})_*\nu_E^{(3),Y}
=\nu_{W2}^{(3),Y},\qquad RN=1,
\]
且完整第三代分母
\[
D_E^{(3)}(Y)=D_{W2}^{(3)}(Y)
=\int h_3^Y\,d\nu_{W2}^{(2),Y}.
\]
此处等式是在同一共同 fibre 与同一条件源律下成立；不是把不同 source tags 的原始分母任意设为相等，也不是每个 chart 独立归一化。

### 推论 2.1（共同物理源层的 Borel isomorphism）

在 A7-2D 的共同支持与共同 residual conditional law 假设下，EXT1 与 W2 的三代 ordered physical birth source 是 Borel-isomorphic measured source spaces；其 isomorphism 保持物理 marks，且 source-measure RN 导数为 1。

这比“两个 family 有相似结构”更强：它证明在这个共同-parent 三代 source fibre 上，两者是同一个物理源对象的两种坐标表示。

## 3. 有限深度提升：共同上层生成律

A7-ATLAS-2E 已对任意有限 n≥3 给出：
\[
\ell_j^W=x_{d_j}^0-x_{d_{j-1}}^0,\qquad j\ge3,
\]
\[
\Phi_{E\to W}^{(n)}:
\Omega_E^{(n),Y}\to\Omega_{W2}^{(n),Y},
\qquad
\det D\Phi_{E\to W}^{(n)}=+1.
\]
在每一代使用同一 parent-dependent residual conditional law 与同一 hard-core forbidden-set update 时：
\[
(\Phi_{E\to W}^{(n)})_*\nu_E^{(n),Y}=\nu_{W2}^{(n),Y},
\qquad RN=1.
\]
这由逐代核 intertwining 与标准 Borel kernel composition 归纳得到。

owner-once 规则同步提升：
\[
(r)_n=(r)_{n-1}(r-n+1).
\]
count-augmented 账本中第 n 步只增加 r−n+1；reduced ordered factorial density 已含新 birth integration 时不得再次乘该因子。T/P 两侧 occurrences 引用同一个 primitive owner，不增加积分次数。

因此有限深度上层生成律不是一组孤立 word 模板，而是同一 parent-dependent extension tower。

## 4. 从自指循环到 master-source 的正确数学接口

将“UGS 自指循环”表达为生成器的递归闭合，而非直接宣称所有 source IDs 相等。令 \(\mathcal C\) 为 typed source-context category，\(\mathsf{Gen}\) 为在该 category 上的 Borel source-extension endofunctor。一个 source object 的历史由迭代
\[
X_0\xrightarrow{\mathsf{Gen}}X_1
\xrightarrow{\mathsf{Gen}}X_2\xrightarrow{\mathsf{Gen}}\cdots
\]
及每步 parent-dependent kernel、owner ledger、typed state update 共同定义。

跨家族共同上层的证明目标分为三层：

**(U1) Generator naturality.** 两个 family 的坐标转换 \(\Phi\) 与生成步骤交换：
\[
\Phi_{j+1}\circ\mathsf{Gen}_E
=\mathsf{Gen}_W\circ\Phi_j,
\]
同时逐代 conditional kernels intertwine。A7-2D/2E 在 EXT1/W2 ordered-birth source layer 已给出这一层的有限深度版本。

**(U2) Typed-history naturality.** 同一 source point 上，first-root selector、C/O transducer、owner/pointer/segment/root/suffix 的完整 typed records 也交换。W2 的固定 \(\Theta_{18}\) 已有共同 constructor 与 B1 overlap gluing；EXT1 的 P-side post-e23 三条 C outgoing geometry/pointer/segment 仍未闭合。

**(U3) Family/source descent.** 不同 mother-source contexts、partition cells、graft/restart genealogies 均有 Borel embeddings 到同一上层 source object，并且其 overlap/partition/extension 关系经证明分类；完整母测度与 residual ledger 可下降。此层仍 OPEN。

由此可见，自指结构给出的是共同 generator / recursion 的候选上层，不是无条件把不同 mother sources 识别为同一个点。真正的 master-source theorem 需要 U1+U2+U3 的逐层闭合。

## 5. M_D ↔ M_E 的精确状态更新

若项目中的 M_E 正是 A7-2D 所称 EXT1 mother-source family，则现有结果支持下列升级：

| 项目 | 结论 | 依据/边界 |
|---|---|---|
| ordered parent Y 对应 | PASS on common 101-label parent | A7-2D；仍需 M_E canonical tag ↔ EXT1 anchor receipt |
| 三代 primitive physical marks | PASS | 物理 tuple 逐点保持 |
| Borel 双向坐标 map | PASS | 显式公式与逆 |
| Jacobian | PASS | +1 |
| third conditional kernel | PASS_CONDITIONAL | 同一实际 residual GC conditional law |
| three-generation source measure RN | PASS_CONDITIONAL, RN=1 | 共同 source fibre |
| complete third denominator | PASS_CONDITIONAL equality | 同一 parent/fibre/conditional law |
| owner-once birth integration | PASS_STRUCTURAL | 一个 primitive owner；T/P occurrences 不重复积分 |
| source-ID hash token equality | OPEN / not required for physical-coordinate isomorphism | namespaced tokens 不宣称逐字相同 |
| full typed pointer/segment/root/suffix map | OPEN | FINAL-084 的三条 P post-e23 C outgoing geometry/pointer/segment residual |
| all restart/graft/partition source embedding | OPEN | 尚无共同 embedding receipts |
| global master-source quotient and mass descent | OPEN | 不由有限深度桥推出 |

若 M_E 并非 EXT1，则不能将上表直接改名为 M_D/M_E；需先给出 M_E→EXT1 canonical family crosswalk。这是当前最小 source-anchor 缺口，而不是要重算三代映射。

## 6. 不能遗漏的剩余障碍

### 6.1 Typed history residual

FINAL-084 / A7-2E 的精确状态：
- T-side eA/eT reverse-C：geometry ID、双向 pointer、segment、lower-root branch 精确；
- P-side eQ/eQ2：O-consumed-key、pointer identity、segment identity、owner reuse 精确；
- P-side post-e23 三条 C：event key 与 predecessor lineage 已识别，但 outgoing geometry ID 与精确 outgoing pointer/segment pair 未导出。

所以 EXT1/W2 的物理 source isomorphism 不等于完整 event-history isomorphism。未解析项继续作为 pointer residual。

### 6.2 母源与分母

必须区分：
- 同一 ordered parent fibre 上 A7-2D 证明的 EXT1/W2 三代分母相等；
- 不同 source contexts 的原始 D_D(Y)、D_E(Y)；
- 不同 depth 的 D_2(Y)、D_3(Y)；
- 全 source family 的总质量与 residual mass。

只有在明确共同母测度及其 pushforward 后，才能把两个分母放进同一质量账本。不得按 family、word、chart、owner 另行归一化。

### 6.3 标准 Borel quotient

即使登记的 pair maps 构成等价关系，也不自动保证 quotient 是 standard Borel。要宣称标准 Borel master quotient，仍须证明 relation 本身 Borel，并满足足以保证 quotient standardness 的条件（例如 smoothness/可数 Borel separating family，在适用的 countable-Borel setting 下）。不能把局部 transition cocycle 直接等同于全局可测 quotient 存在。

## 7. 最小下一门：B2-MDME-02 — Anchor-to-typed-lift completion

不再重做 A7-2D/2E 的坐标、Jacobian、第三 partition ratio，也不重算 W2 76/166 overlaps。

只做以下两项：
1. 找到项目命名 M_E 的 canonical mother-source ID/context receipt，并与 A7-2D 的 EXT1 ordered 101-parent anchor 建立明确双向 crosswalk；若同一，登记为共同 physical source anchor，不要求 namespaced hash 字符串相等。
2. 把 FINAL-084 已解析的 T/eA/eT、P/eQ/eQ2 与三条 P post-e23 C residual 合并到同一个 typed-record map；只对有 source-native geometry/pointer/segment receipt 的边升级，不用 event key 代替缺失 pointer。

若第 1 项缺失，最小阻碍是 M_E→EXT1 mother-source anchor；若第 2 项缺失，最小阻碍是 P-side outgoing geometry/pointer/segment receipt。两者均不得被“共同生成器”这一抽象事实抹去。

## 8. 最终裁决

**本轮实质进展：** 找到并重新定位了 A7-2D/2E 已有的 EXT1/W2 有限深度共同源自然性。这是一个真实 Borel source isomorphism + conditional measure naturality theorem，不只是结构相似。

**可升级：** EXT1/W2 在共同 ordered 101-parent、共同实际 residual conditional law 下的有限深度物理 source layer 为 PASS_CONDITIONAL_SOURCE_ISOMORPHISM。

**仍 OPEN：** M_E canonical tag 是否已由项目记录明确定义为 EXT1；完整 P-side typed pointer/segment/root/suffix lift；其他 M-base/graft/restart families 的共同 embeddings；global Borel master quotient、global measure descent 与 residual exhaustion。

因此全局 PG-3G-B 仍 OPEN，PG-3G-C 仍 OPEN。自指循环提供了统一上层生成器的正确方向；本轮已证明其在 EXT1/W2 有限深度 birth-source 层的具体自然性，但没有把尚未证明的全域 family identification 伪装成结论。
