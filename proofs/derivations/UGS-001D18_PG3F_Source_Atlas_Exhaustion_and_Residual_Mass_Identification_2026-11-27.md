# UGS-001D18 — PG-3F：Source-Atlas Exhaustion and Residual Mass Identification

**日期：** 2026-11-27  
**分支：** \`research/cce-088-first-connector-bridge\`  
**范围：** \`CCE test/\`；不修改 HCWS/SCG 冻结理论；不运行 Actions/runner。  
**承接：** CCE-077/162A/187/188/184/255/260/261/265/271、UGS-001D12–D17。  

---

## 0. 本轮结论：固定共同母源上的全源穷尽定理成立；跨母源全局拼接仍 OPEN

PG-3F 需要先区分三个经常被混为一谈的“全局”：

1. **固定共同母源 fibre 内的 source-atlas exhaustion。** 对固定 \(Y\)、固定 M-skeleton / initial partition / birth genealogy / finite label set / finite slab，只要采用 CCE-077/162A/255 已建立的有限终止、first-root Borel recursor 与显式 defect routing，则整个 regular source domain 被所有 decorated W-history preimages 互斥穷尽；非正则与递归异常留在 typed defect。再接 PG-3D 的统一几何 selector 和 CCE-255 receipt gate，得到 patch-success、regular-unmaterialized、geometric-unavailable、defect 的全源互斥分解。
2. **共同第三代源测度下的 residual mass identification。** 若该固定 W-history recursor 是共同第三代源空间 \((\Omega_3^Y,\nu_3^Y)\) 上的 Borel map，则上述分解直接对 \(\nu_3^Y\) 作 restriction，给出精确 residual mass；没有 branch-wise、word-wise 或 cell-wise renormalization。
3. **跨不同 M-base / partition / graft / restart 的母源拼接。** 这要求 CCE-184 的 G1–G5 在真实 overlaps 上成立，并且要有共同 base measure / common endpoint fibre。现有历史文件明确将其列为 OPEN。因此本轮不把多个不同母源的 fibrewise denominator \(D_3(Y)\) 伪装成一个全局标量，也不声称跨母源 atlas 已经 gluing。

**PG-3F 的最大严格成果：**

\[
\boxed{\text{固定共同母源 fibre：全 regular W-history atlas 抽象穷尽 PASS\_CONDITIONAL}}
\]

\[
\boxed{\text{同一 }D_3(Y)\text{ 下的全源 residual identity：PASS\_CONDITIONAL}}
\]

\[
\boxed{\text{跨所有 M-base / graft / restart 的 common-atlas gluing：OPEN}}
\]

这比 PG-3E 前进了一层：PG-3E 是“给定登记 atlas 后逐 cell 分流”；PG-3F 则在固定 finite-context 母源上由 first-root generator 本身定义全部 W-history cells，不再把有限批次观测到的 signatures 当作完整语言。

---

## 1. 历史依据：抽象全语言与有限物化必须分开

### 1.1 CCE-077：固定 M-skeleton 上完整 residual velocity-domain disintegration

CCE-077 已经证明：在固定 CCE-076 M-skeleton、固定局部 tail-link offset patch、指定 \(\pi_*\) partition 下，新增 birth 的完整 residual velocity domain 由真实 restarted T/P trajectory 生成；有限标签、有限 slab 下，除去 grazing、simultaneous-contact、branch-tie exceptional fibres，全部 regular source points 被有限个互斥完整 I-word cells 分割。

其关键不是每个 word 各自估计，而是同一个 birth measure 的互斥分割与一次积分。该结论只属于声明的固定 M-base / 单 birth / \(\pi_*\) slice，不自动扩展到其他 M-base、partition、graft 或多 birth。

### 1.2 CCE-162A：word-free first-root recursor 已给出固定 slice 的全 regular domain partition

CCE-162A 定理 5.1 的核心结论是：在固定 CCE-077 M-base、\(\pi_*\)、有限标签及有限历史/非累积输入下，完整 occurrence-pointer history map Borel；每个完整 regular task I-word 的原像互斥，且
\[
\mathcal D_{\mathfrak s}^{reg}
=
\bigsqcup_{w\in\mathcal W_{\mathfrak s}}
\mathcal D_{\mathfrak s,w}.
\tag{1.1}
\]
这里的 \(\mathcal W_{\mathfrak s}\) 是 first-root state transducer 的完整值域，不是从已观测的几个 signature 外推出来的集合。有限终止、唯一 first-root 和 Borel state update 才是 partition 的证明。

CCE-162A 同时明确：其他初态 partitions、其他 M-bases、其他 tail-grafts/physical initial-link forests、多个 slab restart 仍不能自动套用此图册；缺 pointer 的输入进入 defect，而不是凭标签猜测。

### 1.3 CCE-255：W-family 生成语法与 receipt-gated residual

CCE-255 定理 3.1–3.2、9.1 将固定 context 下的 finite first-root/C-O recursion 提升为 decorated W-history generator。完整 signature 必须保留 chronology、owner incidence、T/P action slots、segment/pointer lineage、snapshots 和 consumed-root keys；裸 event set 不是 sufficient state。

CCE-255 定理 5.2 进一步证明：full receipt predicate 若由标准 Borel source fields 组成，则 full 与 residual 是互斥 Borel restrictions，且同一实际源测度精确可加。缺少完整 receipt 的 regular mass 留在 residual。

### 1.4 CCE-260/261：有限批次 discovery 不是穷尽证书

260 个 distinct marks、4 个 observed signatures、0 pointwise defect 是真实的有限批次发现/回执结果；它们不证明所有 regular word signatures 已被有限枚举。CCE-261 明确规定：
- \(\texttt{enumeration\_is\_exhaustive=false}\)；
- \(\texttt{uncovered\_regular\_words=UNKNOWN\_NOT\_ZERO}\)；
- 不存在“连续若干批次没有新词即可停止”的合法准则。

PG-3F 不使用有限批次 census 证明穷尽，而使用 CCE-077/162A 的抽象 first-root Borel partition 定理证明固定 context 的 regular-domain 穷尽。有限物化只决定哪些 cells 已有完整 receipts，不改变抽象 partition。

### 1.5 CCE-184：跨图册拼接仍需 G1–G5

CCE-184 的 G1–G5 分别控制 source-pointer identity、endpoint compatibility、measure compatibility、selector/suffix compatibility、cocycle/quotient。文件明确指出这些是拼接充分条件，且真实 cross-chart overlaps、common endpoint fibre 与 global G2 仍 OPEN。PG-3F 不能跳过这道门。

---

## 2. 固定母源与完整 W-history generator

固定一个母源 context
\[
\mathfrak s=(Y,M,\pi_*,\mathcal B,\mathcal L,\Gamma,\Lambda,[0,S]),
\]
其标签集 \(\mathcal L\) 有限，slab 有限，birth genealogy 与 M-anchor pointers 固定。共同第三代源空间记为
\[
(\Omega_3^Y,\mathcal B_3^Y,\nu_3^Y),
\qquad
\nu_3^Y=\nu_2^YQ^Y_{3|1,2},
\qquad
D_3(Y)=D_{W2}^{(3)}(Y)\in(0,\infty).
\tag{2.1}
\]

这里必须有一个明确的 source-coordinate identification：CCE-077 的 residual birth mark / CCE-162A 的 \((\ell,v_d)\) 参数化，只能在它们通过 source owner、generation pointer 和 conditional insertion map 被识别为当前 \(\Omega_3^Y\) 上的 Borel coordinates 时，才可用于 PG-3F。不得仅因两个文件都写有“birth velocity”就认定两个分母相同。该 identification 是本定理的 source-interface hypothesis。

定义 word-free generator
\[
\Phi_{\mathfrak s}:\Omega_3^Y\longrightarrow
\mathsf W_{\mathfrak s}^{dec}\sqcup\mathsf D_{\mathfrak s},
\tag{2.2}
\]
其中 \(\mathsf W_{\mathfrak s}^{dec}\) 是带完整 chronology / owner / pointer / C-O / snapshot 的 decorated finite histories；\(\mathsf D_{\mathfrak s}\) 是 typed defect outputs。

Generator 的每步规则是：
1. 从当前 T/P active segment registry 构造全部 incoming-root candidates；
2. 对所有 sheet 与 label pairs 统一取严格最早 geometry occurrence；
3. 只有 canonical geometry key、root、normal、flux 与 incoming physical-line pointers 全部一致时才 quotient shared geometry；T/P action slots 仍分别保存；
4. 按真实 physical union graph 与固定 task-M skeleton 分别判定 physical/task M/I；
5. C-event 更新 affine state 与 child segments；O-event 保持 physical line、消费 root key 并登记 serial action；
6. 遇到 grazing、zero-speed、distinct simultaneous roots、branch tie、pointer inconsistency、unmapped owner、source-scope exit 或不能认证的终止状态时，输出带 source provenance 的 typed defect；
7. regular history 继续至 root-queue exhaustion / finite terminal state。

这一定义不预设 \(eD,eP,eT,eQ,eA,eCD\) 的固定事件排列。完整 W-word 是生成器输出的 decorated history。

---

## 3. PG-3F 主定理：固定共同母源 fibre 的全源穷尽

### 定理 3.1（Fixed-context global W-history atlas exhaustion）

假设：

**(F1) Standard-Borel common source.** \((\Omega_3^Y,\mathcal B_3^Y,\nu_3^Y)\) 是标准 Borel 有限测度空间，且 (2.1) 成立。

**(F2) Source-coordinate bridge.** 固定母源 context 的 primitive marks、owner tokens、M-anchor pointers 与第三代 conditional insertion map 在 \(\Omega_3^Y\) 上有共同 Borel identification；该识别不新增 owner，不重复积分，也不替换 \(D_3(Y)\)。

**(F3) Finite-context termination.** 固定有限标签、固定有限 slab、固定 M-skeleton / \(\pi_*\) 下，CCE-077 finite-history / nonaccumulation 假设成立；每个 regular point 的 first-root recursion 有限终止。

**(F4) Borel transducer and defect predicate.** 每步 root candidate、严格 first-root selector、C/O update、owner/pointer update 与 typed-defect predicates 均 Borel；异常和不完整状态不被 tie-break 强行塞入 regular word。

**(F5) Complete source-domain classification.** 每个源点要么属于 regular terminating domain，要么属于 Borel typed defect / unresolved source-scope domain；该分类覆盖 \(\Omega_3^Y\)。

**(F6) Geometric/receipt gates.** 对每个 regular word cell，PG-3D 的 chart-carrier + rational-box selector feasibility 与 CCE-255 的 full-receipt predicate 均为 Borel；缺失字段保留在 residual record。

则存在有限或可数 decorated W-language \(\mathcal W_{\mathfrak s}\) 与互斥 Borel cells \(C_w^Y\)，使得
\[
\Omega_{3,\mathrm{reg}}^Y
=
\bigsqcup_{w\in\mathcal W_{\mathfrak s}}C_w^Y,
\tag{3.1}
\]
并且
\[
\boxed{
\Omega_3^Y
=
\left(\bigsqcup_{w\in\mathcal W_{\mathfrak s}}C_w^Y\right)
\sqcup
D_{\mathfrak s}^Y.
}
\tag{3.2}
\]
其中 \(D_{\mathfrak s}^Y\) 是 typed defect / unresolved source-scope set。每个 regular source point 恰有一个完整 decorated W-history；每个非正则或未完成源点恰有一个 defect destination。

**证明。**

由 F3，regular domain 上每个 source point 在有限步后终止。每一步候选 pair 数有限；root existence、incoming sign、slab membership、strict root-order、geometry-key consistency 和 action gate 都是 Borel predicates。有限 candidates 的严格最早选择为 Borel，C/O 状态更新及 pointer/owner 更新为 Borel。由有限归纳，任意固定步的状态与 occurrence map Borel。

将完整 history 按有限 stopping time 分层。每个停止层上的完整 decorated signature 是 Borel map；有限或可数个停止层的拼接仍 Borel。确定性 first-root 选择和 canonical pointer quotient 保证每个 regular point 只生成一条 history。对完整 signature 作原像，得到互斥 Borel cells，并由 regular termination 覆盖全部 \(\Omega_{3,\mathrm{reg}}^Y\)，得 (3.1)。由 F5，剩余点全部进入 \(D_{\mathfrak s}^Y\)，得到 (3.2)。证毕。

**注意：** (3.1) 是抽象生成器的完整语言分割，不表示每个 \(C_w^Y\) 都已经在有限批次 artifacts 中被逐个发现、正质量认证或 materialize receipt。两种完成度在下面分别计账。

---

## 4. PG-3D 几何选择与 CCE-255 receipt gate 的全语言提升

对每个 \(w\in\mathcal W_{\mathfrak s}\)，在 \(C_w^Y\) 上使用 D16 固定有理盒基 \(\mathscr Q\)，不按 word、T/P sheet 或 channel 更换枚举顺序。定义：
- \(P_w^Y\)：满足 full source receipt 且 rational-box selector 成功的 points；
- \(U_{w,\mathrm{receipt}}^Y\)：regular word point，但 full receipt predicate 失败或尚未完成；
- \(U_{w,\mathrm{geometry}}^Y\)：receipt 完整，但 canonical chart-carrier / admissible rational box 不可认证；
- \(U_{w,\mathrm{other}}^Y\)：receipt 与几何 selector 都可用、但其他明确的 source-cell compatibility gate 尚未通过的 regular residual（若无此类 gate，可取空集）。

这几个集合由 F6 为 Borel，且
\[
C_w^Y
=
P_w^Y
\sqcup U_{w,\mathrm{receipt}}^Y
\sqcup U_{w,\mathrm{geometry}}^Y
\sqcup U_{w,\mathrm{other}}^Y.
\tag{4.1}
\]
对 \(P_w^Y\)，D16 给出唯一 canonical patch
\[
A_w(\alpha)
=
a_w(\alpha)+\epsilon E_w(\alpha)Q_{k_w(\alpha)},
\qquad
\operatorname{diam}A_w(\alpha)<\epsilon.
\tag{4.2}
\]
统一 selector 使它是跨所有 regular W-cells 的同一个 Borel rule，而不是一组互不相干的 word-specific constructions。

定义
\[
\Omega_{\rm patch}^Y=\bigsqcup_w P_w^Y,
\]
\[
\Omega_{\rm reg-res}^Y
=\bigsqcup_w
\left(
U_{w,\mathrm{receipt}}^Y
\sqcup U_{w,\mathrm{geometry}}^Y
\sqcup U_{w,\mathrm{other}}^Y
\right),
\]
\[
\Omega_{\rm defect}^Y=D_{\mathfrak s}^Y.
\]
则
\[
\boxed{
\Omega_3^Y
=
\Omega_{\rm patch}^Y
\sqcup
\Omega_{\rm reg-res}^Y
\sqcup
\Omega_{\rm defect}^Y.
}
\tag{4.3}
\]
这就是固定共同母源上的 PG-3F source atlas exhaustion。它不要求把所有 residual points 变成 patch，也不把 residual 等同 defect。

---

## 5. Residual mass identification：同一个 \(D_3(Y)\) 下的精确公式

令
\[
\mathcal R_{\rm receipt}^Y
=
\sum_{w\in\mathcal W_{\mathfrak s}}
\nu_3^Y(U_{w,\mathrm{receipt}}^Y),
\]
\[
\mathcal R_{\rm geometry}^Y
=
\sum_w\nu_3^Y(U_{w,\mathrm{geometry}}^Y),
\qquad
\mathcal R_{\rm other}^Y
=
\sum_w\nu_3^Y(U_{w,\mathrm{other}}^Y),
\]
\[
\mathcal D^Y=\nu_3^Y(D_{\mathfrak s}^Y).
\tag{5.1}
\]
这些是同一 \(\nu_3^Y\) 下互斥 restrictions 的质量，不是分别归一化的 kernel。由 (4.3)：
\[
\boxed{
D_3(Y)
=
\nu_3^Y(\Omega_{\rm patch}^Y)
+\mathcal R_{\rm receipt}^Y
+\mathcal R_{\rm geometry}^Y
+\mathcal R_{\rm other}^Y
+\mathcal D^Y.
}
\tag{5.2}
\]
定义全 residual mass
\[
\boxed{
\mathcal R_3^Y
:=
\mathcal R_{\rm receipt}^Y
+\mathcal R_{\rm geometry}^Y
+\mathcal R_{\rm other}^Y
+\mathcal D^Y
=
\nu_3^Y((\Omega_{\rm patch}^Y)^c).
}
\tag{5.3}
\]
故有精确的同分母 identity
\[
\boxed{
1
=
\frac{\nu_3^Y(\Omega_{\rm patch}^Y)}{D_3(Y)}
+
\frac{\mathcal R_3^Y}{D_3(Y)}.
}
\tag{5.4}
\]

这给出了用户要求的“同一个 \(D_3(Y)\) 下的 residual measure”，且
\[
0\le\mathcal R_3^Y\le D_3(Y).
\tag{5.5}
\]
**没有**证明 \(\mathcal R_3^Y=0\)，也没有凭有限点 census 给出其严格数值上界。它是一个被精确定义、可测、保留 source provenance 的共同 residual mass。

如果只知道 word partition (3.1)，但没有所有 word 的 receipt / geometry gate，则只能把全部未认证部分合并成
\[
\Omega_{\rm residual}^Y
=
\Omega_3^Y\setminus\Omega_{\rm patch}^Y
\]
并使用 (5.3)；不能从“抽象 word language 已穷尽”推断“canonical patch / full receipts 已穷尽”。

---

## 6. 与 CCE-244 有限深度 source kernel 的接口

当 \(\Omega_3^Y\) 由第二代共同源 \(\nu_2^Y\) 与第三代条件插入核 \(Q^Y_{3|1,2}\) 生成时，
\[
\nu_3^Y(E)
=
\int Q^Y_{3|1,2}(x,E)\,\nu_2^Y(dx).
\tag{6.1}
\]
对 (4.3) 的每个互斥 destination \(E_i\)，只作 restriction：
\[
\nu_3^Y(E_i)
=
\int Q^Y_{3|1,2}(x,E_i)\,\nu_2^Y(dx).
\tag{6.2}
\]
将所有 destinations 相加，由 kernel 对互斥集合的可加性和 Tonelli，恢复 (6.1) 的完整质量。第三代的 actual/reference RN tilt 仍按 CCE-244 的 ordered-birth conditional factors 计算；不得将 \(Q_{3|1,2}\) 拆成 T/P 两支各自归一化，也不得将 residual 分母替换成某个 \(D_i(Y)\)。

几何 selector 是确定性 Borel graph map，不揭示新的 primitive mark，不引入新的 source integration。CCE-271 内层 \(Z_\epsilon(F_s)\) 仍只负责 finite frontier residual grand-canonical source；它不替代外层 \(D_3(Y)\)。

---

## 7. 多母源图册：PG-3F 尚未完成的真正跨图册门

令 \(\mathfrak S\) 遍历不同 M-base、initial partition、graft、birth depth 与 restart slab。对每个 \(\mathfrak s\)，上述定理可在其各自 source fibre 上条件性成立：
\[
\Omega_{\mathfrak s}
=
\Omega_{\mathfrak s,\rm patch}
\sqcup
\Omega_{\mathfrak s,\rm residual}.
\tag{7.1}
\]
但一般情况下
\[
D_3(Y_{\mathfrak s})\ne D_3(Y_{\mathfrak t}),
\]
而且两个 fibre 可能是不同母源、不同 endpoint map 或不同 birth count。不能直接写
\(\sum_{\mathfrak s}\nu_3^{Y_{\mathfrak s}}\)
并声称它是一个既有共同源测度。

只有在以下条件全部满足时，才可进一步建立 direct-integral/global quotient：
1. G1：overlap 保持 primitive source IDs、owners、segments、sheet/action 与 genealogy；
2. G2：endpoint maps 在真实 common fibre 上兼容；
3. G3：actual source measures 与完整分母在 overlap 上兼容；
4. G4：word selectors、suffix 与 conditional kernels 在 overlap 上一致；
5. G5：cocycle / quotient 为标准 Borel，重复表示恰计一次；
6. 存在共同 base \((\mathsf Y,\lambda)\) 与可测 kernel family \(Y\mapsto\nu_3^Y\)，使 direct integral
   \[
   \boldsymbol\nu_3(dY,d\omega)
   =\lambda(dY)\nu_3^Y(d\omega)
   \]
   定义良好，且所有 charts 在该 master source 上按 exact quotient 或 partition of unity gluing。

若这些条件成立，则 fibrewise (5.2) 可对 \(\lambda\) 积分，得到 master-source global residual identity。当前 CCE-184 明确指出真实 G1–G5 overlaps、common endpoint fibre 与 global G2 尚 OPEN；共同 \(\lambda\) 也不能凭空假设。因此这一层继续 OPEN。

---

## 8. PG-3F 门禁账本

| 命题 | 状态 | 范围 |
|---|---|---|
| CCE-077/162A coordinates identified with the actual third-generation \(\Omega_3^Y\) fibre | OPEN_INTERFACE_GATE | 必须由真实 owner/generation pointer 与 \(Q^Y_{3|1,2}\) 证明，不能仅凭 birth-velocity 记号相同 |
| fixed-context finite first-root termination | PASS_INHERITED | CCE-077/162A 假设下 |
| fixed-context complete regular W-language Borel partition | PASS_INHERITED | CCE-162A 定理 5.1；CCE-255 定理 3.1 |
| decorated source-ID history uniqueness | PASS_INHERITED | 固定 context，保留 chronology/owner/pointers |
| regular cells + typed defect cover fixed source fibre | PASS_CONDITIONAL_THEOREM | 定理 3.1 |
| D16 canonical geometry selector across all abstract word cells | PASS_CONDITIONAL | 每个 cell 满足 chart-carrier / Borel gate |
| CCE-255 full-receipt / incomplete-residual split | PASS_CONDITIONAL | Borel receipt predicate |
| same-\(D_3(Y)\) full residual mass identity | PASS_CONDITIONAL_THEOREM | 定理 5.1，式 (5.2)–(5.4) |
| residual mass is zero | NOT CLAIMED | 不由现有证据推出 |
| residual mass quantitative upper bound | OPEN | 需 source-native mass / envelope / receipts |
| all finite-batch signatures observed | NOT CLAIMED | CCE-260/261 明确非穷尽 |
| all M-base / partition / graft / restart common atlas | OPEN | CCE-187/188/162A |
| true G1–G5 overlap gluing / common \(\lambda\) | OPEN | CCE-184 |
| global G2 / APCA / PCS / CCE-031D / UCL | OPEN | 不在 PG-3F 结论内 |

---

## 9. 最终定理陈述

在固定共同第三代母源 fibre、固定有限 M-context 与有限 slab 下，若 source-coordinate bridge、finite-history first-root recursion、Borel defect classifier、PG-3D geometric selector 和 CCE-255 receipt gate 均满足上述假设，则：

1. 全部 regular source points 被 word-free generator 产生的 decorated W-history Borel cells 互斥穷尽；
2. 每个 source point 唯一进入 canonical-patch、regular receipt/geometry residual 或 typed defect；
3. 所有 destination 都是同一共同源空间上的 Borel sets；
4. 原始共同源测度精确分解为
   \[
   \boxed{
   \nu_3^Y
   =
   \nu_3^Y|_{\Omega_{\rm patch}^Y}
   +
   \nu_3^Y|_{\Omega_{\rm reg-res}^Y}
   +
   \nu_3^Y|_{\Omega_{\rm defect}^Y};
   }
   \]
5. 完整分母始终为
   \[
   \boxed{
   \nu_3^Y=\nu_2^YQ^Y_{3|1,2},
   \qquad D_3(Y)=D_{W2}^{(3)}(Y);
   }
   \]
6. residual mass 由式 (5.3) 精确定义，保留原 source ID、owner genealogy、word prefix、first failed gate 与未完成 payload，不设为零、不单独归一化；
7. 跨不同 M-base / partition / graft / restart 的共同母源 gluing 仍需真实 G1–G5 和 common-base disintegration，当前不宣称已完成。

**最终裁决：PG-3F 在固定共同母源 fibre 上形成了全 regular W-language 的抽象 source-atlas exhaustion 与同一 \(D_3(Y)\) 下的 residual mass identity；跨母源的全 W-family master atlas 仍 OPEN。**
