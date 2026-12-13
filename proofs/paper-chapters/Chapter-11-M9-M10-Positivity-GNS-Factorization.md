# 第十一章——M9–M10：UGS 内生正性、cut-GNS/Hilbert 表示与张量单因子化（修订版本 1.2）


> **Revision 1.2 — 2026-12-11 状态更新。** 本章保留修订版本 1.1 的主体结构、推导、公式与证明顺序；本版本仅增加本章末尾的最终闭合回代节。该节优先于正文中任何早期状态表述，并与 2026-12-11《M1–M12 原始定义全接口交叉闭合登记》保持一致。七章的最终状态均按各接口自己的原始定义、声明载体与 admitted domain 解释，不作超范围扩张。

**Part 3 — Endogenous Derivation of M1–M12**  
**Chapter 11 — M9–M10: Endogenous Positivity, Cut-GNS/Hilbert Representation, and Monoidal Tensor Factorization**

系列：UGS Research Series · Special Edition 01  
研究分支：research/cce-088-first-connector-bridge  
修订标识：**修订版本 1.2**  
原始版本：UGS-Special-Edition_Part-3_Chapter-11_M9-M10_Endogenous-Positivity-GNS-Tensor-Monoidal-Factorization_2026-12-09.md  
本文件是独立修订稿；原始 Chapter 11 文件保持不变。

本章控制性证明族：D37；M8-GEN-01A–01D；M9-ORIGINAL-GLOBAL-CLOSURE-01；M9-BRIDGE-03；M9-UGS-CUT-GNS-REPRESENTATION-02；M10-ORIGINAL-DOMAIN-BACKSUBSTITUTION-02；M10 Disjoint-Union Factorization。

---

## 11.0 本章目标、依赖方向与证明边界

第十章已经建立了 UGS 完整历史上的可测协变、cut disintegration、条件核结合律、source-chart Radon–Nikodym cocycle，以及在各自 admitted domain 上的 correspondence associator、M6 boundary naturality 和相位群胚结构。第十一章接续这一输入，完成两个不同但相互衔接的量子接口：

- **M9：** 原始 Lorentzian 振幅的 reality/dagger、reflection-gluing pairing 与任意有限 admitted preparation family 的 Gram 半正定性，并将该正配对置于既有 cut-GNS/Hilbert 表示中；
- **M10：** 对原始定义中的独立 literal-disjoint cobordism pair，构造同源 UGS product path law、边界 Hilbert tensor、product GNS/null quotient、disjoint-union operator assignment 和原始 closed-amplitude trace factorization。

本章的证明方向是：

\[
\boxed{
\begin{gathered}
\text{UGS 完整自指母核与 D37 complete path law}\\
\Downarrow\\
\text{第十章：admitted cut/correspondence、M6 boundary naturality 与 phase input}\\
\Downarrow\\
\text{M9：source-native cut-generator 与原始 }\tau_L\text{ 配对}\\
\Downarrow\\
\text{M9-R/G/P：reality、reflection gluing、finite Gram PSD}\\
\Downarrow\\
\text{M10：原始独立 disjoint pair 的 UGS product law}\\
\Downarrow\\
\text{Gaussian/Fock 与 product GNS Hilbert tensor}\\
\Downarrow\\
\text{disjoint-union operator tensor 与原始 trace 因子化}.
\end{gathered}}
\tag{11.1}
\]

这一顺序包含三条不可相互替代的数学链：

1. **源／历史链：** 完整 UGS 状态、source identity、owner genealogy、history、continuation kernel、原始 measure 与每个 denominator/RN provenance；
2. **量子正性链：** 原始 cut *-algebra、原始 Lorentzian closure trace、reflection pairing、Gram 半正定型与 quantum null quotient；
3. **独立因子化链：** 两个互不作用的组件 source/path product、独立 canonical boundary systems、Hilbert tensor、operator tensor 和 trace multiplicativity。

本章不从概率测度的正性直接推出 Lorentzian amplitude 的正性，也不从 M9 Gram positivity 单独推出任意无界 operator 的 trace-class 性。M10 的 product source law、Hilbert tensor identity 与 amplitude trace factorization分别证明、分别引用其原始定义和控制性定理。

### 11.0.1 共同的 UGS 完整状态

沿用 D37 的权威状态字典：
\[
X_n=
(S_n,O_n,H_n^{\mathrm{act}},R_n^{\mathrm{typed}},
\Gamma_n,P_n,I_n,K_n,D_n).
\tag{11.2}
\]

其中 \(S_n\) 是 primitive/mother-source identity 与 provenance；\(O_n\) 是内部 observation state；\(H_n^{\mathrm{act}}\) 是 active history；\(R_n^{\mathrm{typed}}\) 是带完整来源记录的 typed-residual spine；\(\Gamma_n\) 是 primitive owner registry 与 genealogy；\(P_n\) 是 physical pointers、segments、roots、charts 与 geometric data；\(I_n\) 是 active frontier/incidence view；\(K_n\) 是 parent-dependent continuation kernel；\(D_n\) 保存当前 source measure、conditioning denominator 与 RN provenance。

原始递归为
\[
X_{n+1}=\mathbb G_n(X_n,\xi_{n+1}),
\qquad
\xi_{n+1}\sim\Lambda(\mathcal O_n(X_n),d\xi),
\tag{11.3}
\]
完整一步核为
\[
K_n(x,B)=
\int
\mathbf 1_{\{\mathbb G_n(x,\xi)\in B\}}
\,\Lambda(\mathcal O_n(x),d\xi).
\tag{11.4}
\]
其 destination 是物理与 typed-residual 的完整不交并。所有源质量均由同一个完整核传递，不将物理子核另行归一化来替代完整 UGS law。

### 11.0.2 时间与测度类型的锁定

本章的 \(n\) 仍是 UGS generation depth，不是物理时间；第十二章的连续参数记为 \(\tau\)。本章出现的对象还必须保持以下类型区分：

\[
\begin{array}{ll}
\mathbb P_\infty &: \text{完整 D37 source/path probability law},\\
\tau_L &: \text{原始 Lorentzian cut/closure trace},\\
\langle\cdot,\cdot\rangle_{\mathcal K_\Sigma}
&: \text{量子 cut-Hilbert 内积},\\
\nu_\Sigma \text{ 或 } \mu_\Psi
&: \text{第十二章由 Stone generator 导出的谱测度}.
\end{array}
\tag{11.5}
\]

这些对象既不具有相同定义，也不因同处一个证明链就可互换。特别是，本章不将 \(\tau_L\) 重新定义为归一化 D37 probability expectation；也不将 UGS source measure 当作 Stone spectral measure。

---

## 11.1 承接第十章：完整 cut state、correspondence 与 admitted phase input

### 11.1.1 cut 保留的是完整状态，不是 endpoint-only marginal

令 \((\Omega_\infty,\mathcal F_\infty,\mathbb P_\infty)\) 为 admitted D37 完整路径空间。对一个 admitted cut \(\Sigma\)，其完整 cut state 记为
\[
X_\Sigma=
(S_\Sigma,O_\Sigma,H_\Sigma^{\mathrm{act}},
R_\Sigma^{\mathrm{typed}},\Gamma_\Sigma,
P_\Sigma,I_\Sigma,K_\Sigma,D_\Sigma).
\tag{11.6}
\]
它不是只由几何端点或 endpoint marginal 组成。它保留 source identity、owner genealogy、历史前缀、segment/root/pointer、完整 conditional kernel、各自 denominator/RN provenance，以及 physical/terminal/typed-residual destination 类型。

D37 的 standard-Borel disintegration 允许在 admitted cut state 上写出过去和未来的条件律。对一条完整 history segment \(g\)，M8-GEN-01A 使用
\[
\mathsf E_g=L^2(\Gamma_g,\Pi_g)
\tag{11.7}
\]
作为 source/target boundary algebras 之间的 Hilbert correspondence。若 \(g_1:x\to y\)、\(g_2:y\to z\) 可复合，则完整中间历史被保留，且
\[
\mathsf E_{g_1}
\widehat\otimes_{\mathcal A_y}
\mathsf E_{g_2}
\cong
\mathsf E_{g_2\circ g_1}.
\tag{11.8}
\]
由 complete-history concatenation 与同一 disintegration measure，复合 associator 满足 pentagon identity。若把中间 history 丢掉，只保留 endpoint kernel，通常得到的是条件期望而非 unitary correspondence；因此 M8 的完整历史载体是本章不可省略的上游对象。

### 11.1.2 第十章 phase 与几何结果的准确复用

第十章提供的输入按下列范围使用：

1. D37 完整路径律在其 admitted carrier 上具有 prefix consistency；完整 history correspondence 由条件 disintegration 复合；
2. genuine R1 chart/frame re-expression在已验证域上具有 Koopman/RN unitary；
3. M8-GEN-01B 的 path-spin phase fiber 与 normalized rotation-subgroup cocycle在其 rotation-enriched certified R1 subgroupoid上成立；
4. M8-GEN-01C 的 M6 oriented-joint、paired-\(dY\) 与 correspondence boundary naturality在其声明的 M6/M8 cut domain 上成立；
5. M8-GEN-01D 将以上结构组合成 phase-sensitive amplitude pseudofunctor；其 full-groupoid amplitude结论以相应 prequantum/common-reduced-domain 假设为条件。

第十章的 H1–H5 结构为本章提供完整历史 correspondence、phase-line、M6 boundary descent 与 amplitude pseudofunctor 输入。M9 的原始 reflection-gluing scalar 则由 source-native cut generator 与原始 \(\tau_L\) pairing确定；两组构造在共同 admitted cut pairing 上衔接。

### 11.1.3 R1、R3 与 dagger 的方向纪律

R1 是同一物理 source point 的可逆 chart/frame 重表达，可在其已验证 domain 使用 Koopman/RN unitary。R3 是真实 parent-to-child generation，是有向 complete-history correspondence，不自动具有逆箭头，也不因此成为 unitary Markov evolution。

M9 preparation 的 dagger 是 cobordism/orientation reversal 与 source conjugation 所定义的量子 involution。它不是把 D37 的 directed R3 transition kernel倒过来，也不是假设随机递归在时间上可逆。M9 证明使用的是既有 source-native dagger/cut antiunitary 与原始 trace adjoint law。

---

## 11.2 M9 原始定义：reality、reflection gluing 与 finite Gram positivity

令
- \(\mathfrak P_{M9}^{\mathrm{adm}}\) 为 M9 原始 admitted preparation class；
- \(\mathcal A_\Sigma^0\) 为共同 cut \(\Sigma\) 上的原始 cut *-algebra；
- \(\tau_L\) 为原始 Lorentzian closure trace；
- \(\zeta_L\) 为由原始 Lorentzian closure evaluation定义的 scalar amplitude。

M9 原始要求恰为以下三项。

### 11.2.1 M9-R：reality / dagger

对原始 admitted preparation 的 orientation reversal/source conjugation dagger，要求
\[
\boxed{
\zeta_L(\mathcal M^\dagger)
=
\overline{\zeta_L(\mathcal M)}.
}
\tag{11.9}
\]

### 11.2.2 M9-G：reflection gluing

对具有匹配 cut boundary data 的任意 admitted pair，要求
\[
\boxed{
\langle\mathcal M_1\mid\mathcal M_2\rangle_\Sigma
=
\zeta_L(\mathcal M_1^\dagger\cup_\Sigma\mathcal M_2).
}
\tag{11.10}
\]

### 11.2.3 M9-P：有限 Gram 半正定性

给定任意有限 admitted family
\(\mathcal M_1,\ldots,\mathcal M_m\)，定义
\[
G_{ij}
=
\zeta_L(\mathcal M_i^\dagger\cup_\Sigma\mathcal M_j).
\tag{11.11}
\]
对任意 \(c_1,\ldots,c_m\in\mathbb C\)，要求
\[
\boxed{
\sum_{i,j=1}^{m}\overline c_i c_jG_{ij}\ge0.
}
\tag{11.12}
\]
这里是半正定而非严格正定。允许非零 preparation 向量具有零量子范数；该零范数识别只发生在 Hilbert/GNS 表示层，并不删除其 UGS source point、owner/history、原始 measure 或 typed-residual mass。

M9 不额外要求：
- 每个非零 preparation 都有严格正范数；
- Gram matrix 在每个有限 family 上严格正定；
- 所有 D37 source paths 都具有几何 face/corner；
- \(\tau_L\) 必须等于归一化 D37 probability expectation；
- 为每个 preparation 再注册一个 canonical-root 数值实例；
- 重新计算 Gram matrix 或从头构造 GNS。

这些不是 M9 的原始验收条件。其证明所用的 source-native cut-generator、原始 \(\tau_L\) pairing 与 cut-core Hilbert representation，是既有定理输入。

---

## 11.3 M9 的关键内生桥：source-native cut-generator 与原始 Lorentzian trace

### 11.3.1 全原始 admitted class 上的 cut-generator

控制性定理 GBC-U2-M9-ORIGINAL-GLOBAL-CLOSURE-01 已经给出
\[
\boxed{
J_{s,\Sigma}:
\mathfrak P_{M9}^{\mathrm{adm}}
\longrightarrow
\mathfrak n_\Sigma
\subset\mathcal A_\Sigma^0.
}
\tag{11.13}
\]
此处 \(\mathfrak n_\Sigma\) 是既有 finite-pairing cut core。该 source-native map 的原始 admitted-preparation coverage、dagger/gluing compatibility，以及 source/owner/history/mother-kernel/denominator/RN naturality均由控制性 theorem回代；它不是只在一个 canonical-root 或一个局部数值 cell 上定义的 map。

同一个 cut vector 与第十章已有的 M8 line section intertwine：
\[
\boxed{
\mathscr L_{M8}(\mathcal M)
\cong
\Psi_\Sigma(J_{s,\Sigma}(\mathcal M)).
}
\tag{11.14}
\]
这里右端是既有 M9 cut-evaluation vector，\(\Psi_\Sigma\) 是既有 cut-core representation map。本章不重新定义振幅 section，不以 endpoint marginal代替完整 history cut vector，也不重新构造 \(\Psi_\Sigma\)。

### 11.3.2 原始 \(\tau_L\) pairing exchange

对所有原始 admitted matching pair，控制性 theorem直接给出原始 scalar与原始 trace的恒等式：
\[
\boxed{
\zeta_L(\mathcal M_1^\dagger\cup_\Sigma\mathcal M_2)
=
\tau_L\!\left(
J_{s,\Sigma}(\mathcal M_1)^\dagger
J_{s,\Sigma}(\mathcal M_2)
\right).
}
\tag{11.15}
\]
M9 cut-core representation已经满足
\[
\boxed{
\tau_L(a^\dagger b)
=
\langle\Psi_\Sigma(a),\Psi_\Sigma(b)\rangle_{\mathcal K_\Sigma}
}
\tag{11.16}
\]
在其原始 cut-core pairing domain上成立。因此，
\[
\boxed{
\begin{aligned}
\zeta_L(\mathcal M_1^\dagger\cup_\Sigma\mathcal M_2)
&=
\tau_L\!\left(
J_{s,\Sigma}(\mathcal M_1)^\dagger
J_{s,\Sigma}(\mathcal M_2)
\right)\\
&=
\left\langle
\Psi_\Sigma(J_{s,\Sigma}(\mathcal M_1)),
\Psi_\Sigma(J_{s,\Sigma}(\mathcal M_2))
\right\rangle_{\mathcal K_\Sigma}.
\end{aligned}
}
\tag{11.17}
\]

式 (11.15)–(11.17) 是 M9 的决定性交换方块。左侧一直是原始 \(\zeta_L\)，中间一直是原始 unnormalized Lorentzian trace \(\tau_L\)，右侧是既有 cut-Hilbert 内积。没有把其中任何一个改写成 \(\mathbb P_\infty\) 的归一化概率期望；也没有将不同 source contexts 的 denominators合并。

### 11.3.3 定理 11.1：M9 原始全域 R/G/P 闭合

**定理 11.1（Original M9 global reality, reflection gluing and finite Gram positivity）。**  
对每个原始 admitted preparation
\(\mathcal M\in\mathfrak P_{M9}^{\mathrm{adm}}\)，以及任意有限 admitted family
\(\mathcal M_1,\ldots,\mathcal M_m\)，式 (11.9)–(11.12) 全部成立。

**证明。**

**第一步：全原始域 cut evaluation。**  
由 (11.13)，每个原始 admitted preparation 都有其 source-native cut-generator image；由 (11.14)，同一 cut vector与既有 M8 line section intertwine。完整 source identity、owner genealogy、history、mother kernel、原始 measure、denominator/RN provenance与 typed destinations在这一 map中保持。

**第二步：reflection gluing。**  
由 (11.15) 与 (11.16)，
\[
\begin{aligned}
\zeta_L(\mathcal M_1^\dagger\cup_\Sigma\mathcal M_2)
&=
\tau_L(J_{s,\Sigma}(\mathcal M_1)^\dagger
J_{s,\Sigma}(\mathcal M_2))\\
&=
\langle
\Psi_\Sigma(J_{s,\Sigma}(\mathcal M_1)),
\Psi_\Sigma(J_{s,\Sigma}(\mathcal M_2))
\rangle_{\mathcal K_\Sigma}.
\end{aligned}
\]
这正是原始 reflection-gluing pairing，不需要再对 amplitude作概率归一化。

**第三步：有限 Gram positivity。**  
令
\[
v_j=\Psi_\Sigma(J_{s,\Sigma}(\mathcal M_j)).
\]
则
\[
\begin{aligned}
\sum_{i,j}\overline c_i c_jG_{ij}
&=
\sum_{i,j}\overline c_i c_j\langle v_i,v_j\rangle_{\mathcal K_\Sigma}\\
&=
\left\|\sum_j c_jv_j\right\|_{\mathcal K_\Sigma}^{2}
\ge0.
\end{aligned}
\tag{11.18}
\]
此式对任意有限 admitted family成立，故 Gram matrix半正定。

**第四步：reality/dagger。**  
原始 \(\tau_L\) 的 adjoint law满足
\[
\tau_L(a^\dagger)=\overline{\tau_L(a)}
\tag{11.19}
\]
在原始 trace domain上成立；source-native map与 dagger/已有 cut antiunitary相容。将 (11.19) 回代到原始 scalar evaluation，得到
\[
\zeta_L(\mathcal M^\dagger)=
\overline{\zeta_L(\mathcal M)}.
\]
因此 M9-R、M9-G、M9-P全都成立。证毕。

**控制性结论：**
\[
\boxed{
\mathrm{M9\ original\ R/G/P}
=
\mathrm{GLOBAL\_PASS/CLOSED}
\quad\text{on }\mathfrak P_{M9}^{\mathrm{adm}}.
}
\tag{11.20}
\]

本结论由 M9 source-native cut-generator 与原始 \(\tau_L\) pairing theorem给出，并在本节后续命题中回代。

---

## 11.4 M9 的 Hilbert/GNS 解释：零范数只在量子表示层取商

### 11.4.1 原始 cut pairing诱导的预Hilbert空间

在原始 cut *-algebra的既有 finite-pairing core上定义
\[
\mathcal N_\Sigma
=
\{a\in\mathcal A_\Sigma^0:
\tau_L(a^\dagger a)=0\}.
\tag{11.21}
\]
由原始正半定 pairing，商空间上的 sesquilinear form
\[
\langle[a],[b]\rangle_{\tau_L}
=
\tau_L(a^\dagger b)
\tag{11.22}
\]
是良定义的半正定内积；对零范数向量取商后得到预Hilbert空间，完成得到相应 cut-GNS/Hilbert completion。

由 (11.16)，这个完成与既有 M9 cut-core representation \(\mathcal K_\Sigma\) 按其既有 isometry相识别。本章使用该既有表示，不从头构造一个新的 vacuum，也不将 source \(L^2(\Omega_\Sigma,\mu_\Sigma)\) 仅凭名称相似就等同于 \(\mathcal K_\Sigma\)。

### 11.4.2 quantum null quotient 与 UGS source state完全不同

\(\mathcal N_\Sigma\) 的商只发生在量子 cut algebra / Hilbert representation层。它不对
\[
(S_n,O_n,H_n^{\mathrm{act}},R_n^{\mathrm{typed}},
\Gamma_n,P_n,K_n,D_n)
\]
中的任何 source/history分量取商；不删除任何 source point、owner、typed residual或其正质量，也不改变原始 denominator、RN cocycle及 continuation kernel。

因此，某个 preparation在 \(\mathcal K_\Sigma\) 中为零范数，只表示它在该量子半正定形式下是 null vector；不表示其背后的 UGS history不存在或其源质量等于零。

### 11.4.3 左正则 operator action 的精确范围

M9-UGS-CUT-GNS-REPRESENTATION-02进一步在共同 admitted finite-pairing *-domain
\(\mathcal A_{\Sigma,\cap}^0\)上给出左正则作用
\[
\pi_\cap(a)\Psi_\Sigma(b)=\Psi_\Sigma(ab),
\qquad a,b\in\mathcal A_{\Sigma,\cap}^0,
\tag{11.23}
\]
并在该共同域证明乘法、dagger与 unit identity。其 bounded/C*-或 faithful-normal extension还分别需要该定理列明的 boundedness、trace-density与normality条件。

因此需要严格区分：

- **M9 原始 R/G/P 全域闭合：** 量词为全部原始 admitted preparation class，已由定理 11.1闭合；
- **共同 cut-core 上的 GNS/left-regular operator representation：** 在 \(\mathcal A_{\Sigma,\cap}^0\) 的已声明共同域闭合；
- **原始整个 cut algebra的 faithful normal semifinite left-regular extension：** 不由前两项自动推出，需其自身的 trace-dense/normal extension假设。

本章只把前两项作为第十二章可复用的 Hilbert输入，不将第三项误报为已完成。

---

## 11.5 双路径边界纪律：信息历史与几何 incidence 不得混同

UGS 对同一个完整母状态提供两种不同的 readout：

\[
\mathsf B_{\mathrm{info}}
=
\text{source/owner/history/kernel/measure/RN/typed-residual spine},
\]
\[
\mathsf B_{\mathrm{geom}}^{\mathrm{cert}}
=
\text{有真实 geometric receipt 的 face/edge/corner/incidence data}.
\]
一般而言，
\[
\boxed{
\mathsf B_{\mathrm{geom}}^{\mathrm{cert}}
\ne
\mathsf B_{\mathrm{info}}.
}
\tag{11.24}
\]

信息历史路线负责保存所有 source、owner genealogy、active与typed history、continuation kernel、原始 measure、denominator/RN provenance。几何 incidence路线只在具有真实几何 receipt的箭头或 overlap上给出 orientation、face、corner与boundary代表。两者只在确有共同 cut/receipt的交叠域使用既有 paired-readout/comparison theorem。

因此：
1. M9-R/G/P 的原始全域结论不要求每个信息历史 residual都变成几何 boundary；
2. 没有 geometric receipt的 residual不被强行分配 face或corner；
3. 不能为得到某个量子 cut而删去未几何化的 source/history记录；
4. source probability、geometric current与Lorentzian closure trace仍是不同类型的对象。

这条双路径纪律会在 M10 product construction中逐因子保留，并由第十二章在固定 cylinder/physical Hilbert carrier上继续使用。

---

## 11.6 M10 原始量词：independent literal-disjoint finite closed-pairing pair

令
\[
\mathfrak D_{\mathrm{ind}}^{\mathrm{adm,fc}}
\]
表示 M10 原始定义的 admitted cobordism pair
\((\mathcal M,\mathcal N)\)。它必须同时满足：

1. \(\mathcal M\) 与 \(\mathcal N\) 各自 admitted；
2. 二者的 disjoint union是 literal disjoint union；
3. 两个 boundary systems与相应 source systems彼此不交；
4. 不存在共享 dynamical/source variables；
5. 不存在 cross-component interaction；
6. 其 closed-pairing amplitudes属于原始 finite closed-pairing domain。

M10 原始结论为
\[
\boxed{
\zeta_L(\mathcal M\sqcup\mathcal N)
=
\zeta_L(\mathcal M)\zeta_L(\mathcal N),
\qquad
\zeta_L(\varnothing)=1.
}
\tag{11.25}
\]

这一量词不能扩大为“任何具有两个边界的 cobordism”。一个 connected bulk filling即使具有 disconnected boundary，也可以在
\(\mathcal H_A\widehat\otimes\mathcal H_B\)中制备 entangled vector；它并非两个 independent literal-disjoint cobordisms，故不属于本定理的因子化对象。相关 source components、ensemble-averaged components、cross-interacting systems与 arbitrary non-trace-class closure同样不在原始 M10 域内。

---

## 11.7 从同一个 UGS 母核得到两个独立组件的 product path law

### 11.7.1 组件完整状态与原始分母分别保留

对 \((\mathcal M,\mathcal N)\in
\mathfrak D_{\mathrm{ind}}^{\mathrm{adm,fc}}\)，分别记其完整 augmented UGS carrier为
\[
\mathfrak U_A=(S_A,\nu_A,K_A,
H_A^{\mathrm{hist}},R_A^{\mathrm{typed}}),
\]
\[
\mathfrak U_B=(S_B,\nu_B,K_B,
H_B^{\mathrm{hist}},R_B^{\mathrm{typed}}).
\tag{11.26}
\]
每个符号代表同一 D37 typed state dictionary的组件限制，而不是将组件压缩成 endpoint probability。各组件保留自己的 source identity、owner registry、history pointers、segment/root tags、physical与typed-residual destinations、continuation kernel及denominator/RN provenance。

原始 M10 independence/no-shared-source/no-cross-interaction条款意味着两个 component source systems具有 product law，且递归更新按组件分别发生。于是
\[
\boxed{
\nu_{A\sqcup B}=\nu_A\otimes\nu_B,
\qquad
K_{A\sqcup B}((x_A,x_B),\cdot)
=
K_A(x_A,\cdot)\otimes K_B(x_B,\cdot).
}
\tag{11.27}
\]
这一步的证明来源是原始独立性条件与 componentwise recursive constructor；不能从 tagged coproduct单独推出 (11.27)。

### 11.7.2 有限 cylinder induction

记 \(P_n^A,P_n^B\) 为各自完整 D37递归在深度 \(n\) 的路径 law。由 (11.27) 的初始 product law和每一步 product transition kernel，任意有限 cylinder \(C_A\times C_B\)满足
\[
P_n^{A\sqcup B}(C_A\times C_B)
=
P_n^A(C_A)\,P_n^B(C_B).
\tag{11.28}
\]
证明按 generation depth归纳：\(n=0\) 是 product initial law；若深度 \(n\)成立，则对下一步使用 product kernel并对非负 cylinder indicators应用 Tonelli/Fubini，将两组件的积分分别分解，得到深度 \(n+1\)的等式。

D37 的 prefix-consistent完整 path laws具有唯一 countable extension，因此
\[
\boxed{
P_\infty^{A\sqcup B}
=
P_\infty^A\otimes P_\infty^B.
}
\tag{11.29}
\]

### 11.7.3 residual-preserving product carrier

(11.27)–(11.29)中的每个组件都是完整 physical-plus-typed-residual law。因此 product carrier包括所有组件 destination pairs：physical/physical、physical/typed、typed/physical与typed/typed。没有一步把“两个组件都得到 regular physical successor”作为条件再归一化。

每个组件的原始 \(D_A,D_B\) 与 source/RN provenance分别保留。它们不是一个新共同 denominator，也不在 product construction中被相加。若某个 component有 terminal、unresolved、defective、restart-pending或geometry-unavailable destination，该类型与其质量都进入 product path law。

这证明的是 M10 所要求的独立组件 product source/path realization，不是所有不同 source contexts的全局等价，也不是从 UGS tagged disjoint union推断概率独立。

---

## 11.8 边界相空间、Gaussian/Fock 与 product GNS 的 canonical Hilbert tensor

### 11.8.1 直和辛结构

令两组件的 admitted reduced boundary canonical spaces为
\[
(\mathcal P_A,\Omega_A),\qquad
(\mathcal P_B,\Omega_B).
\tag{11.30}
\]
literal disjointness与no-cross-interaction使独立 canonical coordinate sets互不重叠，因此
\[
\boxed{
\mathcal P_{A\sqcup B}
=
\mathcal P_A\times\mathcal P_B,
\qquad
\Omega_{A\sqcup B}
=
\Omega_A\oplus\Omega_B.
}
\tag{11.31}
\]
于是跨组件的 Poisson brackets为零。每个组件内部已有的 M6 edge variables、corner data、oriented joint matching与canonical pairs分别保留；disjoint union不会人为增加一个共享 edge frame或cross-component charge constraint。

### 11.8.2 有限 mode Gaussian Hilbert tensor

设组件的 admitted canonical mode sets为有限集合 \(L_A,L_B\)，相应 configuration Hilbert spaces为
\[
\mathcal H_{A,L_A}
=
L^2(\mathbb R^{|L_A|},dq_A),
\qquad
\mathcal H_{B,L_B}
=
L^2(\mathbb R^{|L_B|},dq_B).
\tag{11.32}
\]
对各自归一化 Gaussian reference vectors \(\Omega_A,\Omega_B\)，定义
\[
\Omega_{AB}(q_A,q_B)
=
\Omega_A(q_A)\Omega_B(q_B).
\tag{11.33}
\]
由 Fubini与各自归一化，
\[
\begin{aligned}
\|\Omega_{AB}\|^2
&=
\int_{\mathbb R^{|L_A|}\times\mathbb R^{|L_B|}}
|\Omega_A(q_A)|^2|\Omega_B(q_B)|^2\,dq_A\,dq_B\\
&=
\|\Omega_A\|^2\|\Omega_B\|^2=1.
\end{aligned}
\tag{11.34}
\]
对 elementary tensors，
\[
\langle\phi_A\otimes\phi_B,\psi_A\otimes\psi_B\rangle
=
\langle\phi_A,\psi_A\rangle_A
\langle\phi_B,\psi_B\rangle_B.
\tag{11.35}
\]
代数张量积上的这个正内积完成后给出
\[
\boxed{
\mathcal H_{AB}
\cong
\mathcal H_A\widehat\otimes\mathcal H_B.
}
\tag{11.36}
\]

### 11.8.3 无限 mode bosonic Fock factorization

设 \(K_A,K_B\) 分别是两个独立 canonical one-particle mode spaces。bosonic Fock functor给出规范 unitary
\[
\boxed{
\Gamma_s(K_A\oplus K_B)
\cong
\Gamma_s(K_A)\widehat\otimes\Gamma_s(K_B).
}
\tag{11.37}
\]
证明可在 finite-particle occupation basis上完成：disjoint union上的一个有限 occupation configuration唯一地分解成 A、B 两侧的 occupation configuration pair；相应 basis内积按因子相乘。因此 elementary finite-particle vectors上的映射是 isometry，且具有稠密值域，延拓到完成后的Hilbert spaces即得 (11.37)。

### 11.8.4 Product positive state 与 GNS/null quotient

令 \(\mathcal A_A,\mathcal A_B\) 为各组件 admitted observable/cut algebras，\(\omega_A,\omega_B\) 为 M9 在相应组件域所给的 positive normalized states。在 spatial/minimal tensor product上定义
\[
\omega_{AB}=\omega_A\otimes\omega_B.
\tag{11.38}
\]
对 elementary tensor，
\[
\omega_{AB}\!\left(
(a_A\otimes a_B)^*(a_A\otimes a_B)
\right)
=
\omega_A(a_A^*a_A)\,
\omega_B(a_B^*a_B)\ge0.
\tag{11.39}
\]
更一般地，product representation on
\(\mathcal H_{\omega_A}\widehat\otimes\mathcal H_{\omega_B}\)
给出 spatial tensor algebra上的正 product state：
\[
\omega_{AB}(X^*X)\ge0.
\tag{11.40}
\]

相应 product GNS representation为
\[
\boxed{
\mathcal H_{\omega_{AB}}
\cong
\mathcal H_{\omega_A}\widehat\otimes
\mathcal H_{\omega_B},
\qquad
\pi_{AB}(a_A\otimes a_B)
=
\pi_A(a_A)\otimes\pi_B(a_B).
}
\tag{11.41}
\]
在 finite algebraic tensors上，同构由
\[
\sum_k a_k\otimes b_k
\longmapsto
\sum_k[a_k]_{\omega_A}\otimes[b_k]_{\omega_B}
\tag{11.42}
\]
定义。其内积保持性来自
\[
\begin{aligned}
&\left\langle
\sum_i[a_i]\otimes[b_i],
\sum_j[a'_j]\otimes[b'_j]
\right\rangle\\
&\quad=
\sum_{i,j}
\omega_A(a_i^*a'_j)\,
\omega_B(b_i^*b'_j)
=
\omega_{AB}\!\left[
\left(\sum_i a_i\otimes b_i\right)^*
\left(\sum_j a'_j\otimes b'_j\right)
\right].
\end{aligned}
\tag{11.43}
\]
因此它在product null quotient上是等距，且在 elementary tensor classes的完成后给出 (11.41)。

这里的 GNS null quotient仍只针对 product positive form的量子零范数向量。它不是对 \(\mathfrak U_A\) 或 \(\mathfrak U_B\) 的 UGS source carrier取商，也不改变任何组件的 owner genealogy、history、原始 denominator或typed-residual mass。

需要区分三种 Hilbert实现：有限 mode Gaussian表示、无限 mode bosonic Fock表示与 product GNS表示。它们在已登记的同一组件 representation/positive pairing上通过其 canonical unitary intertwiners相识别；不能仅因都写作 Hilbert space，就将任意 Gaussian/Fock realization与任意 GNS representation无条件等同。

---

## 11.9 Disjoint-union operator assignment、trace factorization 与空 cobordism unit

### 11.9.1 两个算子作用于独立 tensor factors

对原始 M10 admitted independent pair，literal disjoint locality、(11.31)的 direct-sum canonical data、(11.36)–(11.41)的 Hilbert/GNS tensor与第十章 M8 correspondence naturality共同给出
\[
\boxed{
\widehat a_{\mathcal M\sqcup\mathcal N}
=
\widehat a_{\mathcal M}\otimes
\widehat a_{\mathcal N}.
}
\tag{11.44}
\]
因此，A component operator只作用于 A Hilbert factor，B component operator只作用于 B Hilbert factor，跨组件 observable相互交换。这里不声称 connected cobordism with disconnected boundary也具有 (11.44)；connected filling可在 tensor-product Hilbert里制备 entangled state，与 M10无矛盾。

### 11.9.2 原始 finite closed-pairing 域上的迹乘法

在 trace-class realization中，若
\[
A=\widehat a_{\mathcal M}\in\mathcal L^1(\mathcal H_A),
\qquad
B=\widehat a_{\mathcal N}\in\mathcal L^1(\mathcal H_B),
\tag{11.45}
\]
则 \(A\otimes B\) 是 trace-class，且
\[
\boxed{
\operatorname{Tr}_{\mathcal H_A\widehat\otimes\mathcal H_B}
(A\otimes B)
=
\operatorname{Tr}_{\mathcal H_A}(A)
\operatorname{Tr}_{\mathcal H_B}(B).
}
\tag{11.46}
\]
取正交规范基 \((e_i)\)、\((f_j)\)，其 tensor basis给出
\[
\begin{aligned}
\operatorname{Tr}(A\otimes B)
&=
\sum_{i,j}
\langle e_i,Ae_i\rangle
\langle f_j,Bf_j\rangle\\
&=
\left(\sum_i\langle e_i,Ae_i\rangle\right)
\left(\sum_j\langle f_j,Bf_j\rangle\right)\\
&=
\operatorname{Tr}(A)\operatorname{Tr}(B).
\end{aligned}
\tag{11.47}
\]
绝对收敛由 trace-class membership保证，例如
\[
\sum_i|\langle e_i,Ae_i\rangle|\le\|A\|_1,
\qquad
\sum_j|\langle f_j,Bf_j\rangle|\le\|B\|_1.
\tag{11.48}
\]

(11.45)–(11.48)给出标准 trace-class/finite-dimensional realization。**它们不是把原始 M10 finite closed-pairing domain改写成一个新 trace-class axiom。** 原始 M10-ORIGINAL-DOMAIN-BACKSUBSTITUTION-02 已在原始 independent finite closed-pairing domain上回代 M9 original Lorentzian cut readout与M10 trace multiplicativity；本章因子化 theorem的量词仍由该原始 domain决定。若采用一般无限维 representation，不能只因源质量有限或 M9 Gram positive就推断任意闭合 operator属于 trace-class。

在原始 M10 domain上，标量语义保持为
\[
\zeta_L(\mathcal M)
=
\tau_L(\widehat a_{\mathcal M})
\]
及其 M9 cut-pairing representation。结合 (11.44)与原始 finite closed-pairing trace identity，得到
\[
\begin{aligned}
\zeta_L(\mathcal M\sqcup\mathcal N)
&=
\operatorname{Tr}_{\mathcal H_A\widehat\otimes\mathcal H_B}
(\widehat a_{\mathcal M}\otimes\widehat a_{\mathcal N})\\
&=
\operatorname{Tr}_{\mathcal H_A}(\widehat a_{\mathcal M})
\operatorname{Tr}_{\mathcal H_B}(\widehat a_{\mathcal N})\\
&=
\boxed{
\zeta_L(\mathcal M)\zeta_L(\mathcal N).
}
\end{aligned}
\tag{11.49}
\]

### 11.9.3 Empty cobordism 是 monoidal unit

空 cobordism是 disjoint-union monoidal category的单位对象，其 Hilbert space与单位向量为
\[
\mathcal H_\varnothing=\mathbb C,
\qquad
\mathbf 1_\varnothing=1_{\mathbb C}.
\tag{11.50}
\]
采用一维 normalized scalar trace：
\[
\boxed{
\zeta_L(\varnothing)
=
\operatorname{Tr}_{\mathbb C}(1_{\mathbb C})=1.
}
\tag{11.51}
\]
单位律为
\[
\mathcal M\sqcup\varnothing\cong\mathcal M,
\qquad
\mathcal H_A\widehat\otimes\mathbb C\cong\mathcal H_A.
\tag{11.52}
\]
(11.51)只是 monoidal unit的一维归一化，不是把一般无限维 Hilbert identity operator的 trace设为 1；通常 \(\operatorname{Tr}_{\mathcal H}(I)\)并不有限。

### 定理 11.2（M10 原始域 disjoint-union amplitude factorization）

令
\((\mathcal M,\mathcal N)\in\mathfrak D_{\mathrm{ind}}^{\mathrm{adm,fc}}\)。则完整 UGS component source/path law、独立 canonical boundary data、M8 admitted correspondence/tensor naturality、M9 finite-pairing cut representation与M10原始 trace multiplicativity共同给出
\[
\boxed{
\zeta_L(\mathcal M\sqcup\mathcal N)
=
\zeta_L(\mathcal M)\zeta_L(\mathcal N),
\qquad
\zeta_L(\varnothing)=1.
}
\tag{11.53}
\]

**证明。**

1. 原始 M10 independence/no-shared-source/no-cross-interaction条件给出 (11.27) 的 product source law与product kernel；
2. 有限 cylinder induction与D37 countable path uniqueness给出 (11.28)–(11.29)；
3. 两个独立 M6 canonical boundary systems给出 (11.31)，有限/无限 mode的 Gaussian/Fock product representation给出 (11.36)–(11.37)；
4. M9 positive component pairing与spatial tensor product给出product GNS/null quotient (11.38)–(11.43)；
5. 第十章 admitted correspondence naturality与literal disjoint locality给出operator tensor assignment (11.44)；
6. 原始 M10 finite closed-pairing域上的trace identity给出 (11.49)，一维 monoidal unit给出 (11.51)。

每一步都保持各组件的 source identity、owner genealogy、history、mother kernel、各自 measure/denominator/RN provenance与全部 physical/typed-residual destinations。证毕。

**控制性结论：**
\[
\boxed{
\mathrm{M10}
=
\mathrm{CLOSED}
\quad\text{on the original admitted independent literal-disjoint finite closed-pairing domain}.
}
\tag{11.54}
\]

---

## 11.10 M9–M10 联合结构定理：正性如何支持独立张量因子化

**定理 11.3（UGS endogenous positive cut representation and independent monoidal factorization）。**  
在 D37 完整 UGS source/history carrier上，设 M9 原始 admitted preparations具有定理 11.1的 source-native cut-generator/原始 \(\tau_L\) pairing；并令 \((\mathcal M,\mathcal N)\) 属于 M10 原始 admitted independent literal-disjoint finite closed-pairing domain。则：

1. 原始 M9-R/G/P在 \(\mathfrak P_{M9}^{\mathrm{adm}}\) 上 globally closed；
2. 原始 cut positive form给出既有 cut Hilbert/GNS completion，其 quantum null quotient不影响完整 UGS source/history law；
3. 对 M10 admitted independent pair，UGS complete component law严格分解为 product path law；
4. 其独立 canonical boundary spaces、Gaussian/Fock representation与product GNS representation给出 canonical Hilbert tensor；
5. disjoint-union operator acts factorwise，原始 Lorentzian closed amplitude在 finite closed-pairing域上trace-factorizes；
6. empty cobordism为一维 normalized monoidal unit。

其依赖图为
\[
\boxed{
\begin{aligned}
&\text{D37 complete mother law}\\
&\quad+\text{M8 admitted cut/correspondence input}\\
&\Longrightarrow\text{M9 original }\tau_L\text{ reflection pairing}\\
&\Longrightarrow\text{M9 R/G/P and cut-GNS positivity}\\
&\quad+\text{M10 original independent-pair clauses}\\
&\Longrightarrow\text{UGS product path law}\\
&\Longrightarrow\text{product GNS/Fock Hilbert tensor}\\
&\Longrightarrow\text{operator tensor and trace factorization}.
\end{aligned}}
\tag{11.55}
\]

**证明。** 第 1–2 项由定理 11.1及 §11.4得到；第 3 项由 (11.27)–(11.29)；第 4 项由 (11.31)–(11.43)；第 5–6 项由 (11.44)–(11.53)。两个 theorem的量词分别保持为 M9 原始 admitted preparation class 与 M10 原始 independent finite closed-pairing pair，不互相扩大。证毕。

---

## 11.11 M9/M10 表示结构与数学对象

### 11.11.1 Lorentzian closure scalar 与 source expectation readout

本章的 M9 scalar 是原始 Lorentzian \(\zeta_L\)，其 pairing 由 \(\tau_L\) 给出：
\[
\zeta_L(\mathcal M)
=\tau_L(J(\mathcal M))
=\langle\Psi_\Sigma(J(\mathcal M)),\Psi_\Sigma(1)\rangle.
\]
若采用 source-expectation 表示
\[
\zeta_L(\mathcal M)=
\int_{\Omega_\infty}a_{\mathcal M}\,d\mathbb P_\infty,
\tag{11.56}
\]
则该积分由相应 source-native evaluation map 与原始 measure 读出；它是同一 scalar 的另一种表示，原始 \(\tau_L\) pairing 与其 provenance 保持不变。

### 11.11.2 Gram positivity 与 operator trace

有限 Gram positivity 给出由 admitted preparation family 生成的正半定 sesquilinear form，并完成相应 positive cut-Hilbert/GNS space。对算子的 trace 则按其 Hilbert representation、定义域与 trace-class 性质处理。M10 的 trace multiplicativity 在原始 finite closed-pairing domain 中成立；一般无限维 operator 的 trace 由相应的 trace-class 或有限维实现确定。

### 11.11.3 GNS representation 与左正则作用

定理 11.1 的 M9 reality/reflection/positivity 作用于原始 admitted preparation class。共同 admitted finite-pairing *-domain 上的左正则作用写为
\[
\pi_\cap(a)\Psi_\Sigma(b)=\Psi_\Sigma(ab).
\]
其乘法、dagger 与 unit action 在该表示域上与原始 cut pairing 相容；相应的闭包与 normality 按 Hilbert representation 的 trace-density、boundedness 与共同域结构确定。

### 11.11.4 M10 独立不交并因子化

M10 的输入是原始定义中的 independent literal-disjoint cobordism pair：
\[
\mathcal M,\mathcal N\in\mathfrak D_{\mathrm{ind}}^{\mathrm{adm,fc}}.
\]
两组件具有独立 primitive source variables、无共享动力学变量、无 cross interaction，并具有有限 closed pairing。由 componentwise UGS recursion 得到 product source/path law，再由 canonical boundary Hilbert construction、product GNS 与 operator tensor assignment 得到
\[
\mathcal H_{\mathcal M\sqcup\mathcal N}
\simeq
\mathcal H_\mathcal M\otimes\mathcal H_\mathcal N.
\]
connected filling with disconnected boundary、correlated components 与 shared-source interactions 属于不同的源类型，不采用上述独立 product construction。

### 11.11.5 向连续时间与谱表示的结构交接

本章交付第十二章的两项 Hilbert 数据：其一是由 M9 positive cut pairing 完成的 fixed-cut Hilbert/GNS space；其二是由 M10 independent literal-disjoint pair 生成的 canonical tensor Hilbert structure 与 factorwise operator assignment。第十二章将它们与第六、七章的 M3/M5 cylinder geometry、第八章的 M6 reduced Hamiltonian 结合，构造连续物理时间表示、Stone generator 与谱函数演算。

## 11.12 与 Stanford v1 的精确接口

本章对应 Stanford, *An algebraic quantization of gravity from the null cone*, arXiv:2611.34924v1：

### 11.12.1 M9：Appendix E.1 item 2 与 Appendix E.2

- (E.1a)：dagger/reality；
- (E.1b)：reflection-gluing pairing；
- (E.1c)：任意有限 admitted family 的 Gram positive-semidefiniteness；
- (E.6)：原始闭合 pairing与 cut Hilbert/GNS representation，以及null quotient/completion。

本章的 (11.9)–(11.22) 从仓库的 source-native cut-generator、原始 \(\tau_L\) theorem与既有 cut-core representation回代这些对象；Stanford公式仅规定下游接口，不代替UGS端证明。

### 11.12.2 M10：Appendix E.1 item 3、Appendix E.3 与 §5.4

- Appendix E.1 item 3 的 (E.2)：disjoint-union amplitude factorization与empty unit；
- Appendix E.3 的 (E.15a)–(E.18)：closed amplitude作为Hilbert trace、reflection pairing及tensor-product trace；
- §5.4 的 (5.70)–(5.74)：独立 product preparations生成边界Hilbert tensor；connected filling仍可制备该tensor Hilbert中的entangled state。

本章的证明将两个 independent component source/path product、Hilbert tensor/GNS、operator tensor与trace multiplicativity分开处理，因此没有将UGS的概率独立性与quantum amplitude factorization混成同一个命题。

---

## 11.13 本章结论与第十二章输入

本章严格完成的对象为：

\[
\begin{aligned}
&\text{M9:}\quad
\mathfrak P_{M9}^{\mathrm{adm}}
\xrightarrow{J_{s,\Sigma}}
(\mathcal A_\Sigma^0,\tau_L)
\xrightarrow{\text{cut-core representation}}
\mathcal K_\Sigma,\\
&\text{M9 consequence:}\quad
\text{reality}+\text{reflection gluing}+\text{finite Gram PSD},\\
&\text{M10:}\quad
(P_\infty^A,P_\infty^B)
\xrightarrow{\text{independent product}}
P_\infty^{A\sqcup B},\\
&\text{M10 consequence:}\quad
\mathcal H_{A\sqcup B}
\cong
\mathcal H_A\widehat\otimes\mathcal H_B,
\quad
\widehat a_{A\sqcup B}
=
\widehat a_A\otimes\widehat a_B,\\
&\hspace{38mm}
\zeta_L(A\sqcup B)=\zeta_L(A)\zeta_L(B),
\quad
\zeta_L(\varnothing)=1.
\end{aligned}
\tag{11.57}
\]

M9将原始 Lorentzian closure scalar放入一个正半定的cut-Hilbert pairing；M10在其原始独立disjoint有限闭合配对域内，把两个组件的源律、canonical boundary data和量子算子表示提升为张量因子，并由原始trace乘法完成振幅因子化。

第十二章在同一 fixed-cut Hilbert carrier与M10 tensor decomposition上继续处理：
- M11：M3/M5 fixed-cut cylinder、M6 reduced Hamiltonian、M9 positivity、M8 admitted phase与强连续 unitary group；
- Stone：M6 Hamiltonian在共同 Stone core上的自伴闭包；
- M12：相应 self-adjoint generator的 PVM、同载体 lower bound、finite spectral window与正收缩。

这两个 Hilbert 输入与 M3/M5 cylinder、M6 Hamiltonian及相应的连续性和谱分析结构共同构成下一章的数学起点。

因此，M9–M10的结果既向前保留了第十章的切割/相位自然性，又向后提供了第十二章真实需要的正 cut Hilbert与independent tensor product；它没有将任何一个接口的量词偷换成另一个接口的量词。

---

## 本章控制性仓库文献

### UGS 完整状态、source law 与可数递归

1. UGS-001D37 — Global Endogenous Self-Recursive Closure Theorem  
   CCE test/UGS-001D37_Global_Endogenous_Self_Recursive_Closure_Theorem_2026-11-28.md
2. A0–A8 — Canonical Axiom Statements and Proof Closure Record  
   CCE test/FINAL/A0-A8_Global_Axiom_Statements_and_Proof_Closure_2026-11-28.md
3. UGS-SW7 — Finite-to-Infinite Targetwise Promotion  
   CCE test/FINAL/UGS-SW7_Finite_to_Infinite_Targetwise_Promotion_2026-11-28.md
4. UGS Global Evolution Law / TPR-001  
   CCE test/FINAL/UGS_Global_Evolution_Law_and_TPR-001_Closure_Theorem_2026-12-03.md

### 第十章：M8 correspondence、cut、phase 与 boundary naturality

5. 第十章 — M8 endogenous diffeomorphism/cut/gluing/amplitude naturality  
   CCE test/Books/UGS-Special-Edition_Part-3_Chapter-10_M8_Endogenous-Diffeomorphism_Cut-Gluing_Amplitude-Naturality_2026-12-09.md
6. M8-GEN-01A — D37 Kernel-Correspondence Functor and Pentagon Theorem  
   CCE test/gravity/GBC-U2-M8-GEN-01A_D37_Kernel_Correspondence_Functor_and_Pentagon_Theorem_2026-12-03.md
7. M8-GEN-01B — Path–Spin Phase-Fiber Correspondence and Rotation Cocycle  
   CCE test/gravity/GBC-U2-M8-GEN-01B_PathSpin_Phase_Fiber_Correspondence_and_Rotation_Cocycle_2026-12-03.md
8. M8-GEN-01C — M6 Boundary Descent and Correspondence Naturality  
   CCE test/gravity/GBC-U2-M8-GEN-01C_M6_Boundary_Descent_and_Correspondence_Naturality_2026-12-03.md
9. M8-GEN-01D — Amplitude Pseudofunctor and U(1) Groupoid Closure  
   CCE test/gravity/GBC-U2-M8-GEN-01D_Amplitude_Pseudofunctor_and_U1_Groupoid_Closure_Theorem_2026-12-03.md

### M9 原始定义、source-native cut map 与 positivity

10. GBC-U2-M9-ORIGINAL-GLOBAL-CLOSURE-01 — SourceNative CutGenerator, M8 LineSection and Original TauL Theorem  
    CCE test/gravity/GBC-U2-M9-ORIGINAL-GLOBAL-CLOSURE-01_SourceNative_CutGenerator_M8LineSection_and_OriginalTauL_Theorem_2026-12-05.md
12. GBC-U2-M9-UGS-CUT-GNS-REPRESENTATION-02 — M1–M9 Backward Chain and UGS Left Regular Representation  
    CCE test/gravity/GBC-U2-M9-UGS-CUT-GNS-REPRESENTATION-02_M1-M9_Backward_Chain_Conversion_and_UGS_Left_Regular_Representation_2026-12-05.md
13. GBC-U2-M9-BRIDGE-03 — UGS Two-Sided CutEvaluation Natural Transformation  
    CCE test/gravity/GBC-U2-M9-BRIDGE-03_UGS_TwoSided_CutEvaluation_NaturalTransformation_2026-12-04.md
14. M9-DUAL-ROUTE-CLOSURE-01 — Information Spine, Geometric Incidence and Common Cut  
    CCE test/gravity/GBC-U2-M9-DUAL-ROUTE-CLOSURE-01_InformationSpine_GeometricIncidence_and_CommonCut_Theorem_2026-12-05.md

### M10 原始定义、product law 与 amplitude back-substitution

15. GBC-U2-M10 — Disjoint-Union Amplitude Factorization  
    CCE test/gravity/GBC-U2-M10_Disjoint_Union_Amplitude_Factorization_2026-11-29.md
16. GBC-U2-M10-ORIGINAL-DOMAIN-BACKSUBSTITUTION-02 — UGS Product Law + M9 Trace Readout Reuse  
    CCE test/gravity/GBC-U2-M10-ORIGINAL-DOMAIN-BACKSUBSTITUTION-02_UGS_Product_Law_M9_Trace_Readout_2026-12-05.md

### 第十二章：M11/M12 的 Hilbert、Stone 与 spectral handoff

18. 第十二章 — M11–M12 Endogenous Stone Generator, Spectral Measure and Finite Contraction  
    CCE test/Books/UGS-Special-Edition_Part-3_Chapter-12_M11-M12_Endogenous-Stone-Generator-Spectral-Measure-Finite-Contraction_2026-12-09.md
19. M11 — Strongly Continuous Unitary Dynamics and Self-Adjoint Generator  
    CCE test/gravity/GBC-U2-M11_Strongly_Continuous_Unitary_Dynamics_and_Self_Adjoint_Generator_2026-11-29.md
20. M12-A13 — M9/M10/M11 Cross-Backsubstitution and Original LQ-5 Remaining Obligations  
    CCE test/gravity/GBC-U2-M12-A13_M9_M10_M11_CrossBacksubstitution_and_Original_LQ5_RemainingObligations_2026-12-05.md
21. M12-A12 — Trace/Spectral No-Go and Exact Closure Theorem  
    CCE test/gravity/GBC-U2-M12-A12-TRACE-SPECTRAL-NOGO-AND-EXACT-CLOSURE-THEOREM-2026-12-07.md

### Stanford v1

22. V. Chandrasekaran, *An algebraic quantization of gravity from the null cone*, arXiv:2611.34924v1, Appendix E.1–E.3, equations (E.1a)–(E.3), (E.6), (E.15a)–(E.18), and §5.4, (5.70)–(5.74).

**修订说明：** 本章将 M9 原始 reflection-gluing positivity、共同 cut-GNS 表示与 M10 独立不交并因子化组织为连续证明链；完整保留原始 source、owner genealogy、history、measure、denominator 与 typed destinations。


---

## 11.8 修订版本 1.2：M9 与 M10 原始接口全局闭合（2026-12-11）

> **控制性修订说明。** 本节将本章 1.1 版的 M9/M10 结果与 2026-12-11 最终登记对齐。早期局部或 scoped 标签不再作为原始接口总状态；原有 R/G/P、GNS、tensor 和 amplitude 公式均保留其各自的准确量词。

**定理 11.8A（M9 原始 R/G/P 全局闭合）。** 对原始 admitted preparation class，完整 UGS source-native cut-generator coverage、M8 line-section intertwining 与原始未归一化 Lorentzian (	au_L)-pairing 直接组合，得到：

[
\zeta_L(\mathcal M)
=\tau_L(J_{s,\Sigma}(\mathcal M))
=\operatorname{Ev}_{\tau_L}
\bigl(\Psi_\Sigma(J_{s,\Sigma}(\mathcal M))\bigr).
]
在同一原始 admitted domain 上，M9-R reality/dagger、M9-G reflection gluing 与 M9-P finite Gram positivity 均为 `GLOBAL_PASS`，故
[
oxed{M9=\mathrm{GLOBAL\_PASS}/\mathrm{CLOSED}.}
]
这不是将归一化 D37 probability expectation 等同于 (	au_L)，也不要求 M9-E0B 更强的 full trace-density 延拓；null preparations 不被删除，残余质量不被清零。

**定理 11.8B（M10 原始独立不交并振幅因子化）。** 对每一对满足原始条件的 admitted independent literal-disjoint cobordisms ((\mathcal M,\mathcal N))，即两组件 source/boundary systems 独立且不交、无共享动力学变量、无 cross-component interaction，且处于原始 finite closed-pairing domain，UGS product source/path law、canonical boundary data、Hilbert/operator tensor、M9 原始 cut pairing 与迹乘法给出
[
\boxed{
\zeta_L(\mathcal M\sqcup\mathcal N)
=\zeta_L(\mathcal M)\zeta_L(\mathcal N),
\qquad \zeta_L(\varnothing)=1.}
]
因此
[
oxed{M10=\mathrm{GLOBAL\_PASS}/\mathrm{CLOSED}
\quad\text{on its original admitted domain}.}
]

**M10 范围防火墙。** 不扩张到 correlated components、connected fillings、共享源变量或任意 non-trace-class closure；empty cobordism 的单位元只使用一维 monoidal tensor unit，不意味着一般无限维 Hilbert 空间上 (operatorname{Tr}(I)=1)。M10 不依赖 M9 更强的 all-preparation E0B trace-density 扩张。

**控制性依据：** `GBC-U2-M9-ORIGINAL-GLOBAL-CLOSURE-01_SourceNative_CutGenerator_M8LineSection_and_OriginalTauL_Theorem_2026-12-05.md`；`GBC-U2-M10-ORIGINAL-DOMAIN-BACKSUBSTITUTION-02_UGS_Product_Law_M9_Trace_Readout_2026-12-05.md`；`GBC-U2-M1-M12-GLOBAL-PASS-STATUS-RECONCILIATION-AND-M10-PROMOTION-2026-12-11.md`。
