# 第九章——M7：UGS 内生源作用量、物理零点与 Newton 耦合归一化（修订版本 1.2）


> **Revision 1.2 — 2026-12-11 状态更新。** 本章保留修订版本 1.1 的主体结构、推导、公式与证明顺序；本版本仅增加本章末尾的最终闭合回代节。该节优先于正文中任何早期状态表述，并与 2026-12-11《M1–M12 原始定义全接口交叉闭合登记》保持一致。七章的最终状态均按各接口自己的原始定义、声明载体与 admitted domain 解释，不作超范围扩张。


**Part 3 — Endogenous Derivation of M1–M12**  
**Chapter 9 — M7: Endogenous Source Action, Physical Zero, and Newton-Coupling Calibration**

系列：UGS Research Series · Special Edition 01  
研究分支：research/cce-088-first-connector-bridge  
前置章节：第六章 M1–M3；第七章 M4–M5；第八章 M6。  
核心控制文件：D37/SW1–SW7；DRA-01；M2A/BP-02A；M6-SC-001/M6A–M6F；M7-2D6D/2D6E-D/E/F；WARD-01；M7-S2；M7 constrained B-action；M7 \(\lambda=1\) LS/degree zero；same-root Newton extraction；N3 Fisher–Riesz generation program。  
Stanford 对照：arXiv:2611.34924v1，§3.3–§3.5 与 §6；本章只使用其引力作用量、边界变分、源响应及弱场结果的接口结构，不以 Stanford 结果反向定义 UGS 源作用量。

---

## 9.0.1 修订版本 1.1：M7 两个原始问题及其同源证明链

本节从同一 UGS 母源出发，依次构造 source-action differential、Hilbert tensor、约束 \(B\)-action、M6 \(P(e)\)-action、同根物理解与 Newton 耦合的绝对响应公式。

**定理 9.0（UGS 同源作用量—Hilbert 响应—M6 一阶场方程链）。** 设完整 UGS source state \(X\) 与原始 GC law、EXT1–W2–618D root、D37 complete conditional recursion 固定。设在同一 admitted regular carrier 上，source constructor \(s\mapsto g(s)\) 可微，M6 Palatini–Holst receiving 已在对应 domain 定义。令
\[
\mathcal A_{GC}(s)=-\log Z_\epsilon(F_s)
=\inf_Q\{D(Q\Vert m)+\mathbb E_QH_s\}.
\]
则原始 Gibbs source covector 经 \(J=D_sg\) 唯一表示为 metric cotangent 的 Hilbert tensor \(T_H\)；在 M2 dual simplicity branch 上的 independent constrained \(B\)-action 与 M6 \(P(e)\)-action 在声明 regular branch 上变分等价；完整 source-coupled PH equations 与同根物理零点可在相应固定 root 上陈述。Newton 耦合的绝对归一化由同根、同 tangent、同 pairing 下的源响应与几何响应之比确定；其严格正性由独立几何响应 \(C_{N3}<0\) 与源侧 Fisher–Riesz 响应 \(A_{N3}>0\) 共同确定。

**证明。**

第一步（完整 UGS 母核与原始源作用量）。保留状态
\[
X_n=(S_n,O_n,H_n^{\rm act},R_n^{\rm typed},\Gamma_n,P_n,I_n,K_n,D_n)
\]
与全目的空间的条件核。\(\mathcal A_{GC}=-\log Z_\epsilon(F_s)\) 由原始 hard-core/forbidden-set partition function 定义，原始 factorial/activity、\(f_0\)、parent denominator 和 RN/coarea provenance 不作更换。若在 \(d_2\) 插入纤维上出现 partition ratio
\[
R_{2|1}(h;d_2)=Z_\epsilon(F_{h'})/Z_\epsilon(F_h),
\]
则它与 child-conditioned residual continuation 相乘还原父分母。该 exact normalizer cancellation 不把微观 score 或 signed Reynolds flux 变成零；不因此产生额外的标量引力 counterterm。

第二步（从原始十维 source differential 到 Hilbert tensor）。在注册的 source chart
\[
\Theta=(r,c^1,c^2,c^3,Q_{11},Q_{22},Q_{33},Q_{12},Q_{13},Q_{23}),\quad Q>0
\]
上，令 \(H=Q^{-1}\)，source-native metric 为
\[
g^\star=r^2[-dt^2+(dx-cdt)^TQ^{-1}(dx-cdt)].
\]
其体积密度 \(\rho_g=r^4/\sqrt{\det Q}\)。将原始 source-action covector \(D\mathcal A_{GC}\) 逐项与
\[
D\mathcal A_{GC}[u]=-\frac12\langle T_H,Ju\rangle
\]
配对并比较十个独立 metric variations，得到唯一对称 \(T_H\)。唯一性来自 \(r>0,Q>0\) 时 source-to-metric differential 的满秩/可逆性及原 Hilbert pairing；不能仅因 metric 公式写了十个坐标就假定满秩。本节后文 (9.25)–(9.27) 的分量反解保留了完整 score、RN/coarea 与 signed Reynolds 项。

第三步（M2 simplicity 到独立 constrained \(B\)-action）。在 dual Plebánski 分支 \(B_-=*_\eta(e\wedge e)\) 上，定义 \(P=J_\gamma B\)，其中
\[
J_\gamma=I-\gamma^{-1}*_\eta,\qquad
J_\gamma^{-1}=(I+\gamma^{-1}*_\eta)/(1+\gamma^{-2})
\]
使用 Lorentzian \(*_\eta^2=-I\) 和实非零 \(\gamma\)。在 ambient bivector fibre 中引入完整 regular simplicity vanishing ideal 与 rank-20 conormal multiplier，构造独立变量 \((B,\omega,\lambda)\) 的 constrained action。\(\lambda\)-variation 给 simplicity constraint；\(\omega\)-variation给 \(D_\omega P=0\)；\(B\)-variation沿约束像 tangent 与 conormal 法向分解。切向方程正是 M6 \(P\)-side coframe equation，法向方程由 conormal 满秩唯一吸收为 multiplier。于是 action、Euler–Lagrange equations、bulk presymplectic potential/current 和 M6 edge/corner/joint/paired-\(dY\) boundary terms在所声明 regular branch 上逐项回拉相同。

第四步（完整源耦合 PH 变分与物理零点）。在同一 source root 上，使用
\[
S_{tot}=S_{PH}[e,\omega]+\mathcal A_{GC}[s;g(e)]+S_{\partial}^{M6}
\]
对 \(e,\omega\) 作独立一阶变分，并保留第八章完整 boundary representative。物理零点 residual 必须同时包含 PH/coframe、独立 connection、ADM 及完整 M6 receiving components。仓库已给出固定 root \(z_\star=e_0+a_\star+x(a_\star)\) 的 \(\lambda=1\) LS/degree exact zero；这给出同一 source root 上完整 PH/coframe、独立 connection、ADM 与 M6 boundary receiving 同时满足的非空物理解。

第五步（Newton 提取与 N3 条件校准）。在同一个 metric tangent \(\Phi_u=Ju\) 上，若同根场方程 \(G=\kappa_{UGS}T_H\) 与 source identity同时成立，则
\[
\langle G,Ju\rangle=-2\kappa_{UGS}D_u\mathcal A_{GC}.
\]
对 \(D_u\mathcal A_{GC}\ne0\)，形式上得
\[
G_N=\kappa_{UGS}/(8\pi)
=-\frac{\langle G,Ju\rangle}{16\pi D_u\mathcal A_{GC}}.
\]
这是同根提取公式与表示不变性，不等于绝对值和符号已经确定。

N3 不再是任意挑测试张量：在完整 D37 conditional laws 满足 DQM、有限 Fisher limit 等条件时，完整递归 score martingale
\[
S_{m,A}=\sum_{n<m}\sigma_{n,A},\qquad
I^{(m)}_{AB}=\sum_{n<m}\mathbb E[\sigma_{n,A}\sigma_{n,B}]
\]
给出内生 Fisher form \(I\)，source covector \(a=D\mathcal A_{GC}\) 的 Riesz direction 是
\[
v_{N3}=I^+a,\qquad A_{N3}=a^TI^+a>0.
\]
将同一方向送过原始 metric/coframe/connection/curvature constructor，定义独立的
\[
C_{N3}=D_\theta\mathcal I_{PH}^{geom}[v_{N3}].
\]
若且仅若完整 DQM/Fisher、可微生成器可达性、同一 M6 carrier receiving 以及独立的有限严格负号 \(C_{N3}<0\) 均成立，才可得
\[
\kappa_{UGS}=-C_{N3}/(2A_{N3})\in(0,\infty),\qquad
G_N=-C_{N3}/(16\pi A_{N3})\in(0,\infty).
\]
不得把场方程中已含未知 \(\kappa_{UGS}\) 的恒等式倒过来当成 \(C_{N3}<0\) 的独立证明。证毕。

M7 的证明链由五个相互衔接的数学对象组成：原始 Gibbs source action 与完整递归 normalizer；source-to-metric differential 及 Hilbert tensor；M2 simplicity branch 上的 constrained \(B\)-action 与 M6 \(P(e)\)-action 的变分等价；同一 root 上的完整 source-coupled physical solution；以及 N3 Fisher–Riesz source direction 所产生的绝对响应比。前四项提供同源变分结构，最后一项将源侧响应与独立几何响应放在同一方向上比较。

**向第十章的交接。** M8 继承 M7 的原始 source action、source-to-field/Hilbert map、同根物理解与 M6 receiving，并在其 phase-space structure 上建立振幅自然性。

**本章证明依据：** DRA-01、D37/SW1–SW7、WARD-01、M7-2D6E-D/E/F、M7 constrained B-action、M7 \(\lambda=1\) LS/degree zero、M7 source/Hilbert response、constrained B-action 与 N3 Fisher–Riesz generation theorems。原章 §9.1–§9.10 保留公式细节。

## 9.0 本章目标：从 UGS 完整递归得到源耦合引力，而不是给 Newton 常数命名

第六至第八章已经把 UGS 的完整状态递归逐层推进到引力几何与边界变分层：

\[
\text{UGS complete state}
\longrightarrow
(M1\!-\!M5)
\longrightarrow
(e,\omega,P,\partial\mathcal R)
\longrightarrow
(M6\text{ first-order phase space and receiving}).
\]

M7 继续回答两个逻辑上不同的问题：

1. **物理场方程是否有同源的非空物理态？** 需要从原始 UGS source law、coframe/connection 和 M6 完整边界 receiving 构造一个完整 source-coupled variational problem，并证明其全部残差同时为零。
2. **Newton 耦合是否具有有限、非零且正的绝对归一化？** 需要把几何 Einstein 响应与原始 UGS 源作用量导出的 Hilbert 响应，在同一个 source root、同一个 metric tangent 和同一个边界代表上作非零配对。仅仅写出 \(G_N=\kappa/(8\pi)\) 是系数换算，不是独立标定。

因此本章的主链为
\[
\boxed{
\begin{gathered}
\text{UGS 内部自观察与完整母核递归}
\\
\Downarrow
\\
\mathcal A_{\rm GC}(s)=-\log Z_\epsilon(F_s)
\quad+\quad
\text{source-native metric/coframe}
\\
\Downarrow
\\
T_H\ \text{与十维 source-to-metric differential}
\\
\Downarrow
\\
\text{independent constrained }B\text{-action}
\longleftrightarrow
\text{M6 Palatini--Holst }P\text{-action}
\\
\Downarrow
\\
\text{完整 }\lambda=1\text{ 物理零点 }z_\star
\\
\Downarrow
\\
G_{\mu\nu}[g_\star]=\kappa_{\rm UGS}T_{H,\mu\nu}^\star
\\
\Downarrow
\\
G_N=\kappa_{\rm UGS}/(8\pi)
\quad\text{及同根绝对响应标定}.
\end{gathered}}
\tag{9.0}
\]

本章不会把 UGS 的离散递归层数 \(n\) 解释为物理时间，不把 D37 的完整概率行改写成 PH 作用量，也不把正的边缘概率、owner 数、插入代价或辅助度规尺度直接命名为 Newton 常数。所有物理/no-birth/terminal/typed-residual destinations、原始 source、owner genealogy、母核、measure、分母及 RN/coarea provenance 均按 UGS 原始定义保留。

## 9.1 原始 UGS source action：从内部观察到 Gibbs 自由能

### 9.1.1 递归和完整源状态

沿用 D37 完整状态
\[
X_n=(S_n,O_n,H_n^{\rm act},R_n^{\rm typed},
\Gamma_n,P_n,I_n,K_n,D_n),
\tag{9.1}
\]
其中 \(S_n\) 保留原始母源、source context 与参数，\(O_n\) 是内部观察状态，\(H_n^{\rm act}\) 是活动历史，\(R_n^{\rm typed}\) 保留带类型的历史残余，\(\Gamma_n\) 记录 primitive owner 与 genealogy，\(P_n\) 是物理几何指针/根/段/图册，\(I_n\) 是前沿视图，\(K_n\) 是依赖父状态的延续核，\(D_n\) 保留依赖状态的测度/分母来源。

生成和条件源入口为
\[
X_{n+1}=\mathbb G_n(X_n,\xi_{n+1}),
\qquad
\xi_{n+1}\sim\Lambda(\mathcal O_n(X_n),d\xi),
\tag{9.2}
\]
\[
K_n(X_n,B)
=
\int \mathbf1_{\{\mathbb G_n(X_n,\xi)\in B\}}
\,\Lambda(\mathcal O_n(X_n),d\xi).
\tag{9.3}
\]
完整递归并非只沿物理出生分支前进。对完整目的空间，
\[
\mathsf X_{n+1}
=
\mathsf X_{n+1}^{\rm phys}
\sqcup
\mathsf X_{n+1}^{\rm typed},
\tag{9.4}
\]
\[
K_n(X_n,\mathsf X_{n+1}^{\rm phys})
+
K_n(X_n,\mathsf X_{n+1}^{\rm typed})=1.
\tag{9.5}
\]
残余目的地不会被删除、置零或各自重新归一化。它们仍携带原始 owner、parent、history、kernel、denominator 和 RN 来源，并继续进入后续条件递归。

### 9.1.2 原始 Gibbs 源作用量

在 DRA-01 §16 的原始 EXT1–W2–618D source context 上，固定活动参数 \(\mu=\epsilon^{-2}\)，令完整源微观权重由原始 \(f_0\)、hard-core domain、forbidden set 和原始 factorial/活动因子确定。其源自由能为
\[
\boxed{
\mathcal A_{\rm GC}(s)
=
-\log Z_\epsilon(F_s)
=
\inf_Q\left\{
D(Q\Vert m)+\mathbb E_QH_s
\right\}.
}
\tag{9.6}
\]
这里 \(H_s\) 是源状态所决定的原始 microscopic source energy；\(m\) 是原始参考测度。相应的 partition functional 保留原始源限制和归一化：
\[
Z_\epsilon(F_s)
=
\sum_{N\ge0}\frac{\mu^N}{N!}
\int
\mathbf1_{\mathcal D_N^{\rm hc}\cap F_s}
\prod_{j=1}^N f_0(z_j)\,dz_j,
\tag{9.7}
\]
式中 \(\mathcal D_N^{\rm hc}\) 表示原始硬核 admissible domain；实际 \(F_s\)、context-specific denominator 与所有 source/RN 数据沿用 UGS-II 的定义，不作替换。

对可微 source direction \(u\)，原始源作用量的导数是
\[
a(u):=D\mathcal A_{\rm GC}(s)[u]
=-D\log Z_\epsilon(F_s)[u].
\tag{9.8}
\]
在移动 hard-core/source domain 的情形，(9.8) 必须按完整变分计算：内部 score、centered score、selector/domain motion、RN/coarea 项及有符号 Reynolds 边界通量均保留。不能只微分一个已经把 residual continuation 积掉的边缘概率，然后把所得差值当成完整 UGS action response。

### 9.1.3 Partition-ratio cocycle 在完整母核中的正确位置

在注册的 \(d_2\) 插入纤维上，令 \(h' = h\cdot d_2\)，则
\[
R_{2|1}(h;d_2)
=\frac{Z_\epsilon(F_{h'})}{Z_\epsilon(F_h)},
\qquad 0<R_{2|1}<1.
\tag{9.9}
\]
单看 \(d_2\) 边缘分布时，源自由能有正增量
\[
\mathcal A_{\rm GC}(h')-\mathcal A_{\rm GC}(h)
=-\log R_{2|1}(h;d_2)>0.
\tag{9.10}
\]
但完整递归的下一步是 child-conditioned residual GC continuation，其条件密度包含 \(Z_\epsilon(F_{h'})^{-1}\)。两阶段因子相乘后，
\[
\boxed{
\frac{R_{2|1}(h;d_2)}{Z_\epsilon(F_{h'})}
=
\frac{Z_\epsilon(F_{h'})/Z_\epsilon(F_h)}
{Z_\epsilon(F_{h'})}
=
\frac1{Z_\epsilon(F_h)}.
}
\tag{9.11}
\]
因此 (9.10) 是边缘化时出现的 partition-ratio cocycle，不是完整 UGS joint row 上一个独立、未抵消的标量 defect，更不是 \(\kappa_{\rm UGS}\) 或 PH action 的 counterterm。

对注册的 differentiable event stratum，完整 joint row 的内部 score具有原始 source density 对应的形式，例如中心 event-time lift 下
\[
S^{\rm joint}_{u,\rm int}
=
\epsilon\nu_{\rm evt}(1-q_0)
\partial_{x_x}\log f_0(x_2,v_2),
\tag{9.12}
\]
式中 \(\nu_{\rm evt}=\lambda_{\rm ins}/\epsilon\) 是该 event-time lift 的运动系数，不是引力耦合常数 \(\kappa_{\rm UGS}\)。

而完整测度导数仍为
\[
D_u\int_{\mathcal D_m(u)}\varphi p_m
=
\int_{\mathcal D_m(u)}
\varphi p_m S^{\rm joint}_{u,\rm int}
+
\int_{\partial\mathcal D_m(u)}
\varphi p_m W_u\cdot n\,d\mathcal H^{d-1}.
\tag{9.13}
\]
所以 exact normalizer cancellation 不代表 microscopic score 为零，也不代表 signed Reynolds flux 消失。完整 UGS source action 必须以完整行而不是单独的 marginal 因子进行比较。

## 9.2 从 UGS metric constructor 到 Hilbert source tensor

### 9.2.1 十维 source-realizable Lorentzian metric chart

在 M7 注册的 regular Lorentzian source carrier 上，十个源几何坐标为
\[
\Theta=
(r,c^1,c^2,c^3,Q_{11},Q_{22},Q_{33},Q_{12},Q_{13},Q_{23}),
\qquad r>0,\quad Q=Q^T>0.
\tag{9.14}
\]
取 \(H=Q^{-1}\)，UGS 的同源 metric constructor 写为
\[
g^\star
=
r^2\left[-dt^2+(dx-c\,dt)^TQ^{-1}(dx-c\,dt)\right],
\tag{9.15}
\]
\[
e^0=r\,dt,\qquad
e^i=r\,L^{-1}{}^i{}_j(dx^j-c^jdt),
\qquad L^TL=Q,
\tag{9.16}
\]
其中 (9.16) 的具体 coframe gauge 与第六章 M2 convention 相容。体积密度为
\[
\rho_g=\sqrt{-\det g^\star}
=\frac{r^4}{\sqrt{\det Q}}.
\tag{9.17}
\]
同源 source-to-metric differential
\[
J:=D_sg^\star
\tag{9.18}
\]
在 WARD-01 所声明的十维 admitted tangent 上为满秩/同构。这里的十维性来自原始 source differential 的 rank theorem，不是单凭 (9.15) 是一个十参数坐标式就推出。

### 9.2.2 原始 source covector 的 Hilbert–Riesz 表示

将 (9.8) 在此 source chart 写为
\[
D\mathcal A_{\rm GC}
=
a_r\,\delta r
+a_c^T\delta c
+\operatorname{tr}(A_Q\delta Q),
\qquad A_Q=A_Q^T.
\tag{9.19}
\]
采用 M7-2D6E-F 固定的 Hilbert convention
\[
\delta\mathcal A_{\rm GC}
=
-\frac12
\langle T_H,\delta g\rangle_{g^\star},
\tag{9.20}
\]
其中 \(\langle\cdot,\cdot\rangle\) 包含原始 source-disintegrated spacetime pairing。直接微分 (9.15)：
\[
\begin{aligned}
\delta g_{ij}
&=2r\delta r\,H_{ij}-r^2(H\delta QH)_{ij},\\
\delta g_{0i}
&=-2r\delta r(Hc)_i-r^2(H\delta c)_i
+r^2(H\delta QHc)_i,\\
\delta g_{00}
&=-2r\delta r(1-c^THc)+2r^2c^TH\delta c
-r^2c^TH\delta QHc .
\end{aligned}
\tag{9.21}
\]
比较 (9.19) 与 (9.20) 的系数，得到
\[
a_c
=
\rho_g r^2\bigl(HT_H^{0\cdot}-T_H^{00}Hc\bigr),
\tag{9.22}
\]
\[
A_Q
=
\frac{\rho_g r^2}{2}
\left[
HT_H^{\rm sp}H
-\operatorname{sym}(HT_H^{0\cdot},Hc)
+T_H^{00}(Hc)(Hc)^T
\right],
\tag{9.23}
\]
\[
a_r
=
\rho_g r\left[
T_H^{00}
-\frac{2\operatorname{tr}(QA_Q)}{\rho_g r^2}
\right].
\tag{9.24}
\]
反解得
\[
\boxed{
T_H^{00}
=
\frac{a_r}{\rho_g r}
+\frac{2\operatorname{tr}(QA_Q)}{\rho_g r^2},
}
\tag{9.25}
\]
\[
\boxed{
T_H^{0i}
=
c^iT_H^{00}
+\frac{(Qa_c)^i}{\rho_g r^2},
}
\tag{9.26}
\]
\[
\boxed{
T_H^{ij}
=
Q\left[
\frac{2A_Q}{\rho_g r^2}
+\operatorname{sym}\left(\frac{a_c}{\rho_g r^2},Hc\right)
+T_H^{00}(Hc)(Hc)^T
\right]Q.
}
\tag{9.27}
\]
故原始 Gibbs source covector 在已声明的十维 admitted metric tangent 上有唯一对称 Hilbert representative。所有十个 \(a\)-分量仍来自同一个 \(-\log Z_\epsilon(F_s)\)；没有引入独立 matter functional，也没有用 owner count 替代源微分。

### 定理 9.1（UGS 源作用量的十维 Hilbert 表示）

在 WARD-01 的正则 source chart、原始 GC differentiability domain 与 M7 common metric carrier 的交集上，(9.19)–(9.20) 唯一决定对称 Hilbert tensor \(T_H\)，其分量为 (9.25)–(9.27)。对任何 admitted source tangent \(u\)，
\[
\boxed{
D\mathcal A_{\rm GC}[u]
=
-\frac12\langle T_H,J u\rangle.
}
\tag{9.28}
\]

**证明。** 由 (9.21) 的十个独立 metric variations，将 (9.20) 系数逐项与 (9.19) 对比得到 (9.22)–(9.24)。对 \(Q>0,r>0\)，这些关系可逆，解即 (9.25)–(9.27)，故 \(T_H\) 唯一。再将该解代回 (9.20)，得到 (9.28)。源端的全部 score/RN/Reynolds 项已经包含在 \(a_r,a_c,A_Q\) 中，故证明不改变源测度或分母。证毕。

## 9.3 独立 constrained \(B\)-action 与 M6 \(P\)-action 的等价

### 9.3.1 从 M2 simplicity 分支构造约束像

M2A 固定 dual Plebánski 分支
\[
B_-=\Phi_-(e)=*_\eta(e\wedge e).
\tag{9.29}
\]
ambient independent bivector-valued two-form fibre 是
\[
\mathscr B=\Lambda^2V\otimes\Lambda^2T^*,
\qquad \dim\mathscr B=36.
\tag{9.30}
\]
在声明的 regular nondegenerate UGS Lorentzian branch 上，Lorentz-saturated image
\[
\widehat{\mathscr S}_-
=
\{\Lambda\cdot\Phi_-(e): e\ \text{nondegenerate}\}
\tag{9.31}
\]
的维数为 16，余维为 20。其完整 smooth vanishing ideal 有一个 rank-20 regular conormal presentation
\[
\mathcal C_-:\mathscr B_{\rm reg}\longrightarrow\mathcal E_-,
\qquad
\operatorname{rank}D\mathcal C_-=20,
\tag{9.32}
\]
满足 \(\mathcal C_-^{-1}(0)=\widehat{\mathscr S}_-\) 于该 regular branch。这里使用完整 ideal/conormal bundle，不假设存在全局固定的 20 个多项式生成元。

### 9.3.2 Plebánski 到 Palatini–Holst 的可逆线性映射

M6 的 momentum bivector 为
\[
P(e)
=
*_\eta(e\wedge e)+\gamma^{-1}(e\wedge e).
\tag{9.33}
\]
在 (9.29) 的分支上，
\[
P=B-\gamma^{-1}*_\eta B
=:J_\gamma B,
\qquad
J_\gamma=I-\gamma^{-1}*_\eta.
\tag{9.34}
\]
Lorentzian internal Hodge star 满足 \(*_\eta^2=-I\)，因此对实非零 Immirzi 参数，
\[
\boxed{
J_\gamma^{-1}
=
\frac{I+\gamma^{-1}*_\eta}{1+\gamma^{-2}}.
}
\tag{9.35}
\]
所以 \(B\mapsto P\) 在 ambient bivector fibre 上可逆，而不仅仅在 simplicity image tangent 上可逆。

### 9.3.3 完整 ambient independent-\(B\) 作用量

令 \(\omega\) 是独立 Lorentz connection，\(\lambda\in\Gamma(\mathcal E_-^*)\) 是独立 constraint multiplier。定义
\[
\boxed{
\begin{aligned}
S_B[B,\omega,\lambda,v]
={}&
\frac1{2\kappa_{\rm UGS}}
\int_M(J_\gamma B)_{IJ}\wedge F^{IJ}(\omega)\\
&+\int_M\langle\lambda,\mathcal C_-(B)\rangle
+S_{\partial}^{\rm M6}[J_\gamma B,\omega,v].
\end{aligned}}
\tag{9.36}
\]
其中 \(S_{\partial}^{\rm M6}\) 正是第八章 M6B–M6F 的固定 edge/corner/joint/paired-\(dY\) representative，变量只按 \(P=J_\gamma B\) 重写，不增加新边界 normalizer。

先对 ambient \(B\)、\(\omega\)、\(\lambda\) 独立变分：
\[
\boxed{\mathcal C_-(B)=0,}
\tag{9.37}
\]
\[
\boxed{D_\omega(J_\gamma B)=0,}
\tag{9.38}
\]
\[
\boxed{
\frac1{2\kappa_{\rm UGS}}J_\gamma^\dagger F(\omega)
+(D\mathcal C_-(B))^*\lambda=0.
}
\tag{9.39}
\]
(9.37) 把解限制在 UGS-generated regular simplicity branch；(9.38) 因 \(J_\gamma\) 可逆且 Lorentz-equivariant，等价于 M6 connection equation \(D_\omega P=0\)。对于 (9.39)，将 B 变化分解为约束像的切向量和 conormal 法向量：
- 切向分量 annihilate \(D\mathcal C_-\)，给出由 \(P=J_\gamma B\) 回拉的完整 M6 coframe equation；
- 法向分量由 rank-20 conormal map \((D\mathcal C_-)^*\) 唯一吸收，重建唯一 multiplier \(\lambda\)。

反方向同样成立：若 M6 P-side coframe equation 成立，则 (9.39) 的第一项 annihilate \(T_B\widehat{\mathscr S}_-\)，因而属于其 conormal；rank 条件给出唯一 \(\lambda\)。所以 ambient B Euler–Lagrange system 与 constrained M6 P-side system 在声明 regular branch 上逐项对应。

在约束面上，
\[
S_B|_{\mathcal C_-=0}
=
S_{\rm PH}[e,\omega]+S_{\partial}^{\rm M6}[P(e),\omega,v].
\tag{9.40}
\]
bulk presymplectic potential 为
\[
\theta_B
=
\frac1{2\kappa_{\rm UGS}}(J_\gamma B)_{IJ}\wedge\delta\omega^{IJ}
=
\frac1{2\kappa_{\rm UGS}}P_{IJ}\wedge\delta\omega^{IJ}
=
\theta_{\rm M6},
\tag{9.41}
\]
故其 field-space exterior derivative、edge potential、corner charge、joint constraint 和 paired-\(dY\) representative 均按同一个 \(J_\gamma\) 精确回拉。

### 定理 9.2（UGS constrained \(B\)-action 与 M6 \(P\)-action 的 branchwise 等价）

在 M2A regular dual Plebánski branch、rank-20 conormal hypotheses 与第八章 M6 boundary domain 上，(9.36) 是真正 ambient independent-\(B\) action。其完整 \(B\)、connection、multiplier Euler–Lagrange 方程与 M6 P-side 方程 branchwise 等价；作用量、bulk presymplectic potential/current、Lorentz edge charge、joint constraint 和 paired-\(dY\) boundary representative 由 (9.35) 与 conormal multiplier isomorphism 交换。

**证明。** \(\lambda\)-variation 给出 (9.37)，connection variation 给出 (9.38)。B 变化在 \(T\widehat{\mathscr S}_-\oplus N^*\widehat{\mathscr S}_-\) 分解；切向方程是 M6 coframe equation，法向方程因 \(D\mathcal C_-\) 满秩而具有唯一 multiplier 解。反向同理由切向解与 conormal 同构得到。约束面上的作用量和势由 \(P=J_\gamma B\) 逐项相等，故其 field-space derivative 及所有采用同一 \(P\) 的 M6 boundary objects 亦相等。证毕。

此定理只在 UGS-generated regular simplicity branch 上成立；degenerate B strata 与非 UGS ambient components 不被误归为物理几何载体。

## 9.4 完整 source-coupled Palatini–Holst 变分与弱场方程

### 9.4.1 总泛函及独立变量

第八章已建立固定 M6 bulk/edge/corner/interface representative。M7 在相同 source root 上使用
\[
S_{\rm PH}[e,\omega]
=
\frac1{2\kappa_{\rm UGS}}
\int_M P_{IJ}(e)\wedge F^{IJ}(\omega),
\tag{9.42}
\]
其中
\[
P_{IJ}(e)
=
\frac12\epsilon_{KLIJ}e^K\wedge e^L
+\frac1\gamma e_I\wedge e_J.
\tag{9.43}
\]
总泛函为
\[
\boxed{
S_{\rm tot}[e,\omega,v;s]
=
S_{\rm PH}[e,\omega]
+\mathcal A_{\rm GC}[s;g(e)]
+S_{\partial}^{\rm M6}[e,\omega,v].
}
\tag{9.44}
\]
\(s\) 的 source identity、owner genealogy、D37 kernel、原始 measure 和 state-dependent denominators 沿用 (9.1)–(9.8)。\(e,\omega\) 是一阶变量；\(v\) 是 M6 relative edge frame。边界项保持第八章固定代表，不因写出总泛函而省略。

### 9.4.2 Palatini–Holst 变分与 connection equation

bulk variation 有标准形式
\[
\delta S_{\rm PH}
=
\frac1{2\kappa_{\rm UGS}}
\int_M
\left[
\delta P_{IJ}\wedge F^{IJ}
+
P_{IJ}\wedge D_\omega\delta\omega^{IJ}
\right].
\tag{9.45}
\]
对第二项分部积分：
\[
P_{IJ}\wedge D_\omega\delta\omega^{IJ}
=
D_\omega P_{IJ}\wedge\delta\omega^{IJ}
+d(P_{IJ}\wedge\delta\omega^{IJ})
\tag{9.46}
\]
（符号依所选 wedge 次序与 orientation 固定，所有下式采用 M6 的一致 convention）。因此独立 connection equation 是
\[
\boxed{D_\omega P_{IJ}=0.}
\tag{9.47}
\]
在非退化 tetrad 与声明的 Immirzi branch 上，它等价于 torsion-free Cartan equation，给出第六章/第八章所用的同源 Levi-Civita spin connection。边界项不是被丢弃，而是由 M6 edge/corner/joint 和 paired-\(dY\) prescription 接收。

### 9.4.3 原始 Gibbs 自由能的 metric variation

由 (9.20)，
\[
\delta\mathcal A_{\rm GC}
=
-\frac12\int_M\sqrt{-g}\,
T_H^{\mu\nu}\delta g_{\mu\nu},
\tag{9.48}
\]
其中积分按原始 source-disintegrated domain 理解。非退化 coframe 变化满足
\[
\delta g_{\mu\nu}
=
\eta_{IJ}
(\delta e_\mu^I e_\nu^J+e_\mu^I\delta e_\nu^J).
\tag{9.49}
\]
在 metric sector 中，Palatini–Holst variation 采用本章固定 convention：
\[
\delta S_{\rm PH}\big|_{\rm metric}
=
\frac1{2\kappa_{\rm UGS}}
\int_M\sqrt{-g}\,
G^{\mu\nu}\delta g_{\mu\nu}
+\text{connection equation}
+\text{M6 boundary variation}.
\tag{9.50}
\]
把 (9.48) 与 (9.50) 代入 (9.44)，对全部 admitted source-realizable metric tangents 作 stationary variation，得到
\[
\boxed{
G_{\mu\nu}[g^\star]
=
\kappa_{\rm UGS}T_{H,\mu\nu}^\star.
}
\tag{9.51}
\]
该式是明示总泛函 (9.44) 的 Euler–Lagrange 方程。它的成立域是 source/metric differentiability、regular Lorentzian carrier、非退化 torsion-free connection 和 M6 boundary receiving 的共同 admitted domain。

注意：推导 Euler–Lagrange equation 与证明某个给定 \(g^\star_s\) 已是 stationary solution 是两件事。后者必须有物理零点存在定理，不可只凭写下 (9.51) 推出。

### 9.4.4 Harmonic gauge 与 Newtonian weak-field limit

令 \(g_{\mu\nu}=\eta_{\mu\nu}+h_{\mu\nu}\)，定义 trace-reversed perturbation
\[
\bar h_{\mu\nu}
=
h_{\mu\nu}-\frac12\eta_{\mu\nu}h,
\qquad
\partial^\mu\bar h_{\mu\nu}=0.
\tag{9.52}
\]
在固定 Minkowski background 的线性阶，
\[
G^{(1)}_{\mu\nu}[h]
=
-\frac12\Box\bar h_{\mu\nu}.
\tag{9.53}
\]
故 (9.51) 线性化为
\[
\boxed{
\Box\bar h_{\mu\nu}
=
-2\kappa_{\rm UGS}T_{\mu\nu}^{(0)}.
}
\tag{9.54}
\]
在静态 Newtonian gauge，
\[
h_{00}=-2\Phi,\qquad
h_{ij}=-2\Phi\delta_{ij},
\qquad
\bar h_{00}=-4\Phi,
\tag{9.55}
\]
因此
\[
-4\nabla^2\Phi=-2\kappa_{\rm UGS}T_{00},
\qquad
\boxed{
\nabla^2\Phi=\frac{\kappa_{\rm UGS}}2T_{00}.
}
\tag{9.56}
\]
与 \(\nabla^2\Phi=4\pi G_N\rho_H\) 对照，
\[
\boxed{G_N=\frac{\kappa_{\rm UGS}}{8\pi}.}
\tag{9.57}
\]
(9.57) 是 PH 与 Newton 弱场 convention 的精确系数字典。它还没有独立证明 \(\kappa_{\rm UGS}\) 的有限、非零和正号；这些性质须由同根源响应归一化确定。

## 9.5 同根物理态：完整 \(\lambda=1\) 零点

### 9.5.1 Fredholm/Lyapunov–Schmidt 分解

固定原始 source root
\[
R_\star=(M_D,\pi_\star,N=101,p=0,W2.w2),
\tag{9.58}
\]
以及原始 EXT1–W2–618D measure、owner genealogy、D37母核和全部 typed destinations。令完整固定源 unit-coupling residual 为
\[
\mathscr R_1:Y_{\rm field}\longleftarrow
X_{\rm gf},
\tag{9.59}
\]
其中
\[
Y
=
Y_{\rm PH,bulk}
\oplus Y_{\rm ADM}
\oplus Y_{\rm M6,complete}.
\tag{9.60}
\]
最后一个分量包含 M6 edge、moving-boundary、corner、joint、interface 和 paired-\(dY\) receiving，不是只包含一个 bulk boundary term。

在已登记的 Fredholm splitting 上，
\[
X_{\rm gf}=K\oplus X_1,\qquad
Y=\operatorname{Ran}L_0\oplus C,
\tag{9.61}
\]
并取投影 \(P:Y\to\operatorname{Ran}L_0\)、\(Q:Y\to C\)，满足 \(P+Q=I_Y\)。对 \(h=a+x\)，range equation 已给出选定解 \(x=x(a)\)，定义 reduced map
\[
\Psi_1(a)
=
Q\left[
g_0+A_0(a+x(a))+\widetilde N(a+x(a))
\right].
\tag{9.62}
\]
在已证明的 Schur positivity/degree-one 条件下，
\[
\deg(\Psi_1,B_R,0)=1,
\tag{9.63}
\]
从而存在 \(a_\star\in K\) 使
\[
\Psi_1(a_\star)=0.
\tag{9.64}
\]
令
\[
z_\star=e_0+a_\star+x(a_\star).
\tag{9.65}
\]
由于 \(x(a_\star)\) 解了 range equation，
\[
P\mathscr R_1(z_\star)=0,
\tag{9.66}
\]
而由 (9.62)–(9.64)，
\[
Q\mathscr R_1(z_\star)=\Psi_1(a_\star)=0.
\tag{9.67}
\]
因此
\[
\boxed{
\mathscr R_1(z_\star)
=(P+Q)\mathscr R_1(z_\star)=0.
}
\tag{9.68}
\]
这不是单纯的 reduced scalar criticality，而是完整 product-space residual zero。其各项为
\[
\mathfrak E_{\rm PH,bulk}=0,\qquad
\mathfrak E_{\rm conn}=0,\qquad
\mathfrak C_{\rm ADM}=0,\qquad
\mathfrak B_{\rm M6,complete}=0,
\tag{9.69}
\]
其中 independent connection equation 通过 admitted nondegenerate torsion-free Cartan reconstruction 保留并验证。

### 定理 9.3（UGS 固定源上的完整物理零点）

在固定 \(R_\star\) 与已登记 Fredholm/LS carrier 上，若 range selector、Schur lower bound 和 degree-one hypotheses 成立，则存在 \(z_\star\) 满足 (9.65)–(9.68)。其完整残差同时包含 PH/coframe、independent connection、ADM 与 M6 完整边界 receiving，各分量均为零。

**证明。** 由 degree-one 定理，存在 (9.64) 的 \(a_\star\)；range equation 由 \(x(a_\star)\) 满足。故两个互补投影分量分别由 (9.66)、(9.67) 为零。因 \(P+Q=I_Y\)，完整残差为零。(9.69) 是目标空间直和分解的逐分量表达。连接方程未被删除：在非退化 torsion-free branch 上采用已证明的 Cartan reconstruction。证毕。

该物理零点证明的是单位耦合参数化下的完整方程有共同 source physical state。它本身不能单独标定 PH action 与原始 Gibbs source functional 之间的绝对比例；物理零点存在与 Newton coefficient normalization 必须分开。

## 9.6 Newton 系数的同根提取与表示不变性

### 9.6.1 同一 metric test 上的 source/geometry pairing

在同一 source root、同一物理态 \(z_\star\) 和同一 admitted metric tangent 上，取
\[
\Phi_u=J u=D_sg^\star[u].
\tag{9.70}
\]
定义
\[
\mathcal G_u
=
\langle G[g^\star],\Phi_u\rangle,
\qquad
\mathcal T_u
=
\langle T_H^\star,\Phi_u\rangle.
\tag{9.71}
\]
由 source/Hilbert identity，
\[
D_u\mathcal A_{\rm GC}
=
-\frac12\mathcal T_u.
\tag{9.72}
\]
若同根 source-coupled field equation (9.51) 成立，则
\[
\mathcal G_u
=
\kappa_{\rm UGS}\mathcal T_u
=
-2\kappa_{\rm UGS}D_u\mathcal A_{\rm GC}.
\tag{9.73}
\]
当 \(D_u\mathcal A_{\rm GC}\ne0\) 时，
\[
\boxed{
\kappa_{\rm UGS}
=
-\frac{\mathcal G_u}
{2D_u\mathcal A_{\rm GC}},
\qquad
G_N
=
-\frac{\mathcal G_u}
{16\pi D_u\mathcal A_{\rm GC}}.
}
\tag{9.74}
\]
(9.74) 是 source-to-Newton coefficient map：同一个 \(u\) 先经 \(J\) 产生 metric test \(\Phi_u\)，source 端取原始 Gibbs functional 的导数，geometry 端取同一 metric 上的 Einstein response，再由共同场方程识别比例。不能把一个 source-record tangent、raw owner-velocity-mark derivative 与任意 gauge-reduced PH/ADM/M6 field tangent 仅凭相同 root label 就当作同一个 \(u\)；所需的实际 tangent map 必须已经在两侧的 admitted domain 上定义。

### 9.6.2 Proper-clock 表示（不额外强加 owner-mass Ward）

在 proper-clock direction \(u_{\rm clk}\) 上，已有 source/Hilbert identity 可写为
\[
\mathcal W_{\rm clk}
=
D\mathcal A_{\rm GC}[u_{\rm clk}]
=
\rho_{g^\star}T_{H,\mu\nu}^\star n^\mu n^\nu,
\tag{9.75}
\]
故
\[
\boxed{
G_N
=
\frac{\rho_{g^\star}
G_{\mu\nu}[g^\star]n^\mu n^\nu}
{8\pi\mathcal W_{\rm clk}}.
}
\tag{9.76}
\]
若另有同一根上的 owner-mass Ward identity
\[
\mathcal W_{\rm clk}
=
\rho_{g^\star}\mathsf M_{\rm prim},
\tag{9.77}
\]
则才可进一步写成
\[
G_N
=
\frac{G_{\mu\nu}n^\mu n^\nu}
{8\pi\mathsf M_{\rm prim}}.
\tag{9.78}
\]
(9.77) 不由 owner-once 计数、惯性质量正性或 clock density 正性自动推出；因此 (9.78) 只能在其独立 Ward identity 适用时使用。M7 原始定义也不要求把 proper-clock/owner-mass 路线设成唯一校准路线。

### 定理 9.4（同根 Newton 提取与表示不变性）

在同一 source root 的 regular stationary torsion-free PH branch 上，若 (9.51) 与 source/Hilbert identity (9.72) 在同一个 test domain 成立，则对任何 admissible \(\Phi_u\) 且 \(\mathcal T_u\ne0\)，(9.74) 唯一给出该 root 的 Newton coefficient。对保持原始物理 action、source functional 和同一物理 solution 的可逆坐标、coframe/field-chart 与 source-chart 变换，该 ratio 不变。

**证明。** 对 (9.51) 与 (9.72) 取同一 \(\Phi_u\) 配对，得 (9.73)，除以非零 \(D_u\mathcal A_{\rm GC}\) 即得 (9.74)。在 admissible representation change 下，\(G_{\mu\nu}\)、\(T_{H,\mu\nu}\) 和 \(\Phi_{\mu\nu}\) 按张量规则变换；其 distributional pairings 是标量。source tangent 与 covector 同时按推前/拉回变换，故 \(D\mathcal A_{\rm GC}[u]\) 不变。两者之比因而不变。该定理证明表示不变，不单凭此推出不同 physical roots 之间的 universal constancy。证毕。

## 9.7 UGS 内生 Fisher–Riesz 方向：从完整递归生成校准候选

前述 (9.74) 允许任意合法的同根 source/metric test tangent。为了避免任意挑选测试方向，UGS 的完整递归还给出一个自然候选：原始 Gibbs source-action covector 在完整递归 Fisher geometry 中的 Riesz representative。

### 9.7.1 完整递归的 DQM score cocycle

令 \((\mathcal F_n)\) 为由 D37 完整记录生成的 filtration，\(K_{n,\theta}\) 为十维 admitted source chart \(\theta\) 下的完整条件 kernel。DQM 条件下，对每个 source coordinate \(\theta^A\) 定义 conditional score increment \(\sigma_{n,A}\)。在 dominated chart 中，
\[
\sigma_{n,A}
=
\left.
\partial_{\theta^A}
\log k_{n,\theta}(\xi_{n+1}\mid\mathcal F_n)
\right|_{\theta=\theta_\star};
\tag{9.79}
\]
一般 measure-valued 情形则使用 quadratic-mean tangent 的 RN derivative。完整条件行归一化给出
\[
\mathbb E[\sigma_{n,A}\mid\mathcal F_n]=0.
\tag{9.80}
\]
令
\[
S_{m,A}=\sum_{n=0}^{m-1}\sigma_{n,A}.
\tag{9.81}
\]
它是 martingale，其 increments 在 \(L^2\) 中正交：
\[
\boxed{
I_{AB}^{(m)}
=
\mathbb E[S_{m,A}S_{m,B}]
=
\sum_{n=0}^{m-1}
\mathbb E[\sigma_{n,A}\sigma_{n,B}].
}
\tag{9.82}
\]
(9.79)–(9.82) 的期望均对完整 UGS row 求取，physical、no-birth、terminal 和 typed residual destinations 全部按原始概率参与，不删 residual，也不对 residual-wise renormalize。若 finite-prefix Fisher form 有一致能量/尾部控制而收敛，
\[
I_{AB}=\lim_{m\to\infty}I_{AB}^{(m)}<\infty,
\tag{9.83}
\]
则 \(I\) 是完整可数递归路径律内生生成的 Fisher form，而不是外部指定的辅助度规。

### 9.7.2 Fisher–Riesz source generator

令
\[
a_A=\partial_{\theta^A}\mathcal A_{\rm GC}(\theta_\star)
\tag{9.84}
\]
为原始 Gibbs source-action covector。只 quotient 真正的 Fisher-null/gauge directions；若 \(a\) 消灭该 null space 且属于 \(\operatorname{Ran}I\)，则
\[
\boxed{
v_{\rm N3}=I^+a,
}
\tag{9.85}
\]
其中 \(I^+\) 是可识别 quotient 上的逆或 Moore–Penrose inverse。于是
\[
\boxed{
A_{\rm N3}
:=
a(v_{\rm N3})
=
a^TI^+a
=
\|a\|_{I^+}^2>0
}
\tag{9.86}
\]
只要 \(a\ne0\) 且上述有限性成立。这个方向不是任意选定的 metric test；它是原始 source action 在 UGS 完整递归 Fisher geometry 中的内生 Riesz vector。

将同一个方向通过 WARD-01 source-to-metric differential：
\[
h_{\rm N3}=Jv_{\rm N3},
\tag{9.87}
\]
并在同一 source root 上通过 source-native coframe/connection/curvature constructor 得到
\[
\delta e_{\rm N3}=D_\theta e_\star[v_{\rm N3}],
\quad
\delta\omega_{\rm N3}=D_\theta\omega_\star[v_{\rm N3}],
\quad
\delta F_{\rm N3}=D_\theta F_\star[v_{\rm N3}].
\tag{9.88}
\]
定义不含未知 \(\kappa_{\rm UGS}\) 的 unscaled geometric response
\[
\boxed{
C_{\rm N3}
=
D_\theta\mathcal I_{\rm PH}^{\rm geom}
(\theta_\star)[v_{\rm N3}],
}
\tag{9.89}
\]
其中 \(\mathcal I_{\rm PH}^{\rm geom}\) 是原始 PH curvature functional 的几何部分，保留同一 M6 bulk/edge/corner/interface 和 paired-\(dY\) boundary representative，但不把未知 \(1/(2\kappa_{\rm UGS})\) 先乘入。等价地，在 connection equation 与 receiving terms 已处理后，它是
\[
C_{\rm N3}
=
\langle G[g_\star],h_{\rm N3}\rangle_{\rm full\ M6\ pairing}.
\tag{9.90}
\]
必须从实际 source-generated metric 2-jet、connection/curvature 和完整 M6 boundary terms 独立计算 (9.89)，不得将 (9.51) 代入 (9.90) 来反向“证明”其符号。

### 定理 9.5（UGS 递归 Fisher–Riesz 的条件 Newton 校准定理）

在同一固定 source root、同一完整 D37 path law 和同一 common regular metric/M6 carrier 上，假设：

1. 完整 D37/SW 条件核沿 admitted 十维 source chart 满足 DQM，且包含所有 physical、no-birth、terminal 和 typed-residual destinations；
2. score martingale 有限 Fisher limit (9.83)，并在 quotient 后定义有限可识别 \(I^+\)；
3. 原始 Gibbs source-action covector \(a\) 属于 \(\operatorname{Ran}I\)，且在 identifiable quotient 上非零；
4. \(v_{\rm N3}=I^+a\) 位于完整 UGS 递归 differentiable-arrow 的闭包，且 \(Jv_{\rm N3}\) 位于 WARD-01/M7-PH/M6 common regular carrier；
5. 独立几何响应 (9.89)，连同全部 M6 receiving terms，是有限且严格负的：
   \[
   -\infty<C_{\rm N3}<0.
   \tag{9.91}
   \]

则
\[
0<A_{\rm N3}=a^TI^+a<\infty,
\tag{9.92}
\]
并且
\[
\boxed{
\kappa_{\rm UGS}
=
-\frac{C_{\rm N3}}{2A_{\rm N3}}\in(0,\infty),
\qquad
G_N
=
-\frac{C_{\rm N3}}{16\pi A_{\rm N3}}
\in(0,\infty).
}
\tag{9.93}
\]

**证明。** 条件 1–2 给出完整递归的有限 Fisher form。条件 3 使 source covector 在可识别 quotient 上有唯一 Riesz vector (9.85)，且由正定性得到 (9.86)、(9.92)。条件 4 使该向量成为真实 admissible UGS differentiable direction，并由 \(J\) 送到同一 common metric/M6 carrier。条件 5 给出独立有限负几何响应。于是两种同源响应的相对归一化为 \(-C_{\rm N3}/(2A_{\rm N3})\)，从而得 (9.93)。推导不以含未知 \(\kappa_{\rm UGS}\) 的场方程计算 \(A_{\rm N3}\) 或 \(C_{\rm N3}\)，因此不循环。证毕。

这一定理说明 N3 是 UGS 内生候选生成方向及绝对校准的充分证明路线；它不把“定义了 \(I\)”误当成“已证明 DQM 与有限 Fisher limit”，也不把 \(A_{\rm N3}>0\) 自动外推成 \(C_{\rm N3}<0\)。正的 source Fisher response 与负的独立 geometric response 是两条不同的数学断言，必须在同一个 source/metric tangent 上同时得到。

### 9.7.3 为什么 source-to-metric 对象识别还不等于几何 Riesz intertwiner

在共同 admitted tangent 上，已经识别两个 covectors：
\[
a(u)
=
-\frac12\langle T_H,J u\rangle,
\qquad
c(u)
=
D\mathcal I_{\rm PH}^{\rm geom}[u]
=
\langle G[g_\star],J u\rangle_{\rm full\ M6}.
\tag{9.94}
\]
设一个由原始 UGS geometry 与 M6 receiving 独立构造的对称正定 bilinear form 为 \(B_{\rm geom}\)。要证明 PH geometric Riesz vector 与 \(v_{\rm N3}\) 相同，所需的是全切空间恒等式
\[
\boxed{
B_{\rm geom}(v_{\rm N3},u)
=
-D\mathcal I_{\rm PH}^{\rm geom}[u]
\quad\text{对每个 admitted }u.
}
\tag{9.95}
\]
等价地，
\[
B_{\rm geom}^{\flat}I^+a
=
-D\mathcal I_{\rm PH}^{\rm geom}.
\tag{9.96}
\]
只证明 \(C_{\rm N3}<0\) 的单方向标量不够推出 (9.95)；也不能把 \(B_{\rm geom}\) 定义成 \(2\kappa_{\rm UGS}I\)，因为那会把待标定的系数重新放回定义，形成循环。M6 presymplectic current 是反对称形式，不会未经额外兼容结构而自动成为正定对称 \(B_{\rm geom}\)。因此几何 Riesz coincidence 是比单个 Newton scalar ratio 更强的命题，不能与 (9.93) 混为一谈。

## 9.8 源测度、owner genealogy、R3 与 typed residual 的保持

M7 的所有 metric/Hilbert/PH objects 都是在完整 UGS source record 上形成的 typed observables，而不是替换原始递归状态的新过程。对真实 child update
\[
X_{n+1}=\mathbb G_n(X_n,\xi_{n+1}),
\tag{9.97}
\]
正确操作是先从完整 child state 重算 source chart、coframe、metric、Hilbert tensor、B/P fields 和 M6 boundary data：
\[
\mathfrak V_7(X_{n+1})
=
\mathfrak V_7(\mathbb G_n(X_n,\xi_{n+1})).
\tag{9.98}
\]
这表达同一 canonical constructor 在 child state 上重新求值，不要求 parent 与 child 的 metric、diamond 或 action 数值相同，也不将 R3 误写成 R1 chart re-expression。

在可数深度上，finite-depth augmented path laws 是原始 D37 path laws 的 deterministic Borel pushforwards；其 prefix restriction 与原递归相容。D32–D37/UGS-SW7 给出声明 carrier 上的 finite-to-countable promotion。整个过程中保持：
- 原始 source identity、mother ID、owner-once genealogy 和历史前缀；
- 原始母核、complete physical/typed transition law；
- 原始 GC measure、factorial/activity、source normalizers 与独立 denominators；
- RN、coarea、chart 和 source-atlas provenance；
- no-birth、terminal、stopped、unresolved、defective、restart-pending 与 geometry-unavailable 类型目的地。

未取得几何收据的 residual 不会被赋予虚构的 spacetime Hilbert tensor，也不会从 Fisher measure 中删除。几何 tensor 的定义域是 receipt-certified regular carrier；完整信息/历史测度的定义域仍是完整 UGS carrier。二者共享源和历史，不代表几何投影覆盖全部 residual。

## 9.9 与 Stanford v1 的连接

### 9.9.1 §3.3–§3.4：边界 frame 与 reduced Hamiltonian

Stanford v1 的边界 frame/edge-mode 构造和 reduced Hamiltonian 依赖一阶 tetrad/connection、边界法向、角荷与匹配条件。第八章 M6 已从 UGS M2/M5 boundary bundle 推导 relative Lorentz frame、dressed fields、moment map 和 opposite-orientation joint constraint。本章 M7 的源耦合变分继续使用同一个 \(P(e)\)、\(\omega\) 和边界 representative，不另选一套 corner normalization。

### 9.9.2 §3.5：metric reconstruction 与 source response

Stanford §3.5 将 tetrad/connection 作为 metric 与 frame-dressed observables 的几何变量。M7 的十维 \(J=D_sg\) 和 \(T_H\) 是 UGS 内生源作用量对该同一 metric image 的 cotangent response。于是 UGS 不仅提供一个 Lorentzian metric，也提供了原始 source functional 在该 metric tangent 上的唯一 Hilbert representative。

### 9.9.3 §6：半经典引力方程与 Newtonian sector

Stanford 的半经典 Einstein dynamics 以已归一化的引力作用量和 source stress tensor 为输入。M7 的 (9.51)–(9.57) 给出其 UGS 同源 variational counterpart：\(T_H\) 不是外部放入的普通物质模板，而是原始 \(-\log Z_\epsilon(F_s)\) 的 metric derivative；\(\kappa_{\rm UGS}\) 通过 PH action 的固定系数进入场方程；Newtonian weak-field coefficient 再由 (9.57) 识别。

但从数学上，场方程的形式、物理零点的存在与绝对系数的非零正归一化是三层不同结论。Stanford 的结果只能在三者分别满足时继续使用，不能替代 UGS 端的同根源响应证明。

## 9.10 本章结论与第十章输入

本章从 UGS 完整递归导出并证明了以下 M7 构造：

1. 原始 source/history recursion 的 Gibbs free-energy functional \(\mathcal A_{\rm GC}=-\log Z_\epsilon(F_s)\)；
2. 该 source covector 在十维 admitted metric tangent 上的唯一 Hilbert tensor表示；
3. 从 UGS dual Plebánski simplicity image 到 ambient independent constrained \(B\)-action，再到 M6 Palatini–Holst \(P\)-action 的 branchwise variational/phase-space equivalence；
4. 完整 source-coupled Palatini–Holst variational equation、独立 connection equation 与 harmonic/Newtonian weak-field operator；
5. 固定 EXT1–W2–618D root 上的完整 \(\lambda=1\) LS/degree zero，其 residual 包含 PH、connection、ADM 和完整 M6 receiving；
6. 同根 Newton coefficient extraction formula 与 admissible representation invariance；
7. UGS complete-kernel DQM/Fisher–Riesz 的 endogenous N3 构造及其精确的绝对校准定理。

其中 \(G_N=\kappa_{\rm UGS}/(8\pi)\) 是 Newtonian weak-field 的固定 convention。要从原始 UGS 源作用量独立读出数值/符号，还必须在同一 root、同一 metric tangent 和同一完整 M6 representative 上证明一个有限非零、同号的 source/geometry pairing；N3 给出一个内生且非任意选择的候选方向，并把所需条件缩减为完整 DQM/Fisher、recursive-generator realization 与独立几何响应的严格符号证明。任何把正边缘概率、owner mass、clock density、Schur Hessian 或 \(-\log R_{2|1}\) 直接等同于 \(\kappa_{\rm UGS}\) 的做法都不满足这一校准逻辑。

下一章第十章 M8 将从本章已经固定的同源 source/metric/PH/M6 变分对象出发，证明 diffeomorphism covariance、切割与粘合箭头上的自然性、source/history correspondence 与 boundary phase compatibility。M8 的箭头与 cocycle 作用于完整 UGS history carrier；几何 gluing 只在实际 receipt-certified overlap 与 boundary-incidence domain 上发生，不将全部 typed information residual 错当成几何面。

---

## 本章控制性仓库文献

### UGS 源递归、测度与原始 Gibbs 作用量
- [UGS Special Edition Part II — The Endogenous Structure of UGS](UGS-Special-Edition_Part-II_The-Endogenous-UGS-Structure_2026-12-09.md)
- [M1–M12 UGS Endogenous Proof Crosswalk](UGS-Special-Edition_M1-M12_UGS-Endogenous-Proof-Crosswalk_2026-12-09.md)
- [DRA-01 — UGS Discrete Recursive Action Principle and First Generator Audit](../gravity/GBC-U2-DRA-01_UGS_Discrete_Recursive_Action_Principle_First_Generator_Audit_2026-12-03.md)
- [D37/UGS-SW complete source/history recursion](../gravity/README.md)

### M2 simplicity、constrained B-action 与 M6 P-action
- [M7 UGS Endogenous Recursive N3 Generation Program](../gravity/GBC-U2-M7-UGS-ENDOGENOUS-RECURSIVE-N3-GENERATION-PROGRAM-2026-12-09.md)
- [M6A — Source-Native Connection and Boundary Presymplectic Matching](../gravity/GBC-U2-M6A_Source_Native_Connection_and_Boundary_Presymplectic_Matching_2026-11-29.md)
- [M6B — Source-Native Lorentz Edge-Mode Extension](../gravity/GBC-U2-M6B_Source_Native_Lorentz_Edge_Mode_Extension_2026-11-29.md)
- [M6C–M6F — Corner Charges, Joint Matching, Non-flat Variations and Boundary Compatibility](../gravity/GBC-U2-M6C_to_M6F_Corner_Charges_Joint_Matching_Nonflat_Variations_and_Boundary_Compatibility_2026-11-29.md)
- [Chapter 8 — M6 Endogenous Phase Space, Edge Modes and Boundary Charges](UGS-Special-Edition_Part-3_Chapter-8_M6_Endogenous-Phase-Space-Edge-Modes-Boundary-Charges_2026-12-09.md)

### Source/Hilbert/metric/PH variational chain
- [M7 — Source-Coupled Palatini Variation and Global Weak-Field Theorem](../gravity/GBC-U2-M7_2D6E-F_Source_Coupled_Palatini_Variation_and_Global_Weak_Field_Theorem_2026-11-30.md)
- [M7 complete UGS-row to Newton coefficient map](../gravity/GBC-U2-M7-COMPLETE-UGS-ROW-TO-NEWTON-COEFFICIENT-MAP-AND-EXACT-CLOSURE-BOUNDARY-2026-12-08.md)
- [M7 complete-row partition-ratio/residual-continuation cocycle cancellation](../gravity/GBC-U2-M7-UGS-D2-PARTITION-RATIO-RESIDUAL-CONTINUATION-COCYCLE-CANCELLATION-2026-12-08.md)
- [WARD-01 ten-dimensional source-to-metric lift](../gravity/README.md)

### Physical zero and Newton extraction
- [M7 \(\lambda=1\) Degree Witness and Exact LS Back-Substitution](../gravity/GBC-U2-M7-LAMBDA1-DEGREE-WITNESS-EXACT-LS-BACKSUBSTITUTION-AND-ORIGINAL-CLOSURE-2026-12-08.md)
- [M7 Same-Root Newton Extraction and Representation Invariance](../gravity/GBC-U2-M7-NEWTON-NORMALIZATION-SAME-ROOT-EXTRACTION-AND-REPRESENTATION-INVARIANCE-THEOREM-2026-12-08.md)
- [M7 Source-Native Absolute Newton Response Calibration Theorem and Receipt Audit](../gravity/GBC-U2-M7-SOURCE-NATIVE-NEWTON-ABSOLUTE-RESPONSE-CALIBRATION-THEOREM-AND-RECEIPT-AUDIT-2026-12-08.md)
- [M7 Current Controlling Corrigendum — Physical Zero and Newton Normalization](../gravity/GBC-U2-M7-CURRENT-CONTROLLING-STATUS-CORRIGENDUM-PHYSICAL-CLOSED-NEWTON-ONLY-2026-12-08.md)

### UGS endogenous N3 and exact theorem boundary
- [UGS Endogenous Recursive N3 Generation Program](../gravity/GBC-U2-M7-UGS-ENDOGENOUS-RECURSIVE-N3-GENERATION-PROGRAM-2026-12-09.md)
- [M7 Source-to-Metric Absolute Response Theorem and Exact Receipt Boundary](../gravity/GBC-U2-M7-UGS-SOURCE-TO-METRIC-ABSOLUTE-RESPONSE-THEOREM-AND-EXACT-RECEIPT-BOUNDARY-2026-12-09.md)
- [M7 UGS N3 Geometric Riesz Intertwiner — Exact Derivation and Receipt Gate](../FINAL/GBC-U2-M7-UGS-N3-GEOMETRIC-RIESZ-INTERTWINER-EXACT-DERIVATION-AND-RECEIPT-GATE-2026-12-09.md)
- [M7 N3 Same-Root Handoff Chronology and Retraction Audit](../FINAL/GBC-U2-M7-N3-HANDOFF-CHRONOLOGY-RETRACTION-AND-KAPPA-STAR-STATUS-CONFLICT-2026-12-09.md)

### Stanford v1
- Stanford, arXiv:2611.34924v1, §§3.3–3.5 and §6: edge-mode frame data, reduced Hamiltonian, source/metric response, and semiclassical gravitational equations.


---

## 9.8 修订版本 1.2：M7 原始定义的最终闭合——同一 N3 对角极化与有限正牛顿耦合（2026-12-11）

> **控制性修订说明。** 本节取代本章 1.1 版中任何将 M7 保留为 `PARTIAL/OPEN` 的过渡状态。1.1 版的 source action、Fisher–Riesz、PH 变分、M6 receiving 和物理态构造保留；本节把 2026-12-11 最终同矩形证明回代到原始 M7 定义。

**定理 9.8（M7 原始 N3 对角极化闭合与有限正 Newton 耦合）。** 固定原始 EXT1–W2–618D 同源根 (R_\star)、共同商空间及原始 N3 方向。已证明的同根 source/PH 一阶变分恒等式为
[
C_{N3}=-2\kappa_\star A_{N3}.
	ag{9.8.1}
]
独立 Fisher–Riesz 正响应与 M8/M6 对角极化响应满足
[
A_{N3}>0,\qquad B_{N3}>0.
	ag{9.8.2}
]
2026-12-11 的终局同一父子 on-shell (C^2) 矩形、完整 M6 receiving 与独立负号回代给出
[
C_{N3}=-B_{N3}<0.
	ag{9.8.3}
]
因此不预设 (kappa_\star) 正性即可解出
[
\boxed{\kappa_\star=\frac{B_{N3}}{2A_{N3}}>0,\qquad
G_N=\frac{\kappa_\star}{8\pi}
=\frac{B_{N3}}{16\pi A_{N3}}\in(0,\infty).}
	ag{9.8.4}
]
这一步没有以待证的 (kappa_\star>0) 倒推 PH 负号，也没有把 source partition increment 代替完整 PH/M6 几何响应。

原始 M7 所要求的非空物理态由既有 (lambda=1) Lyapunov–Schmidt/degree 完整 (P/Q) 回代给出：
[
P\mathfrak F_7(R_\star;z_\star)=0,qquad
Q\mathfrak F_7(R_\star;z_\star)=0
\Longrightarrow \mathfrak F_7(R_\star;z_\star)=0.
	ag{9.8.5}
]
完整残差包含 PH、独立 connection、ADM 与完整 M6 receiving。该物理态存在性不依赖额外的 R3 全场 action-natural 双射实例化。

故原始 M7 的两个验收核心——非空 physical-state declaration 与有限正 Newton coupling——均已完成：
[
oxed{M7=\mathrm{GLOBAL\_PASS}/\mathrm{CLOSED}.}
]

**证明范围。** 这里的全局性按 M7 原始定义及已声明的同根 admitted source/PH/M6 共同载体理解；不增加连续 birth interpolation、额外 canonical-root 实例、逐 owner 清单或 residual census。source identity、owner-once genealogy、complete history、mother kernel、original measure、denominator/RN/coarea provenance 与所有 typed residual destinations 均保持不变。

**控制性依据：** `GBC-U2-M7-N3-ORIGINAL-DIAGONAL-POLAR-CLOSURE-AND-FINITE-POSITIVE-NEWTON-COUPLING-2026-12-11.md`；`GBC-U2-M7-UGS-COMPLETE-N3-PH-GEOMETRIC-FUNCTIONAL-AND-M6-RECEIVING-COMPOSITION-THEOREM-2026-12-11.md`；`GBC-U2-M7-M6-M7-ZERO-FIBRE-SAME-CARRIER-RECONCILIATION-AND-TRANSFER-SCOPE-CORRIGENDUM-2026-12-11.md`。
