# 第六章——M1–M3：UGS 内生时空、定向 coframe 与有限因果菱形（修订版本 1.2）


> **Revision 1.2 — 2026-12-11 状态更新。** 本章保留修订版本 1.1 的主体结构、推导、公式与证明顺序；本版本仅增加本章末尾的最终闭合回代节。该节优先于正文中任何早期状态表述，并与 2026-12-11《M1–M12 原始定义全接口交叉闭合登记》保持一致。七章的最终状态均按各接口自己的原始定义、声明载体与 admitted domain 解释，不作超范围扩张。

**Part 3 — Endogenous Derivation of M1–M12**  
**Chapter 6 — M1–M3: Endogenous Spacetime, Oriented Coframe, and Finite Causal Diamond**

系列：UGS Research Series · Special Edition 01  
研究分支：research/cce-088-first-connector-bridge  
本章范围：UGS 原始递归结构至 M1、M2、M3 的内生数学推导  
控制性证明族：A0–A8、D15–D18、D32–D37、SW7、LC-01、LC-02、M2A、M3A、M3B

---

## 6.0.1 修订版本 1.1：原始 UGS 递归到 M1–M3 的统一接口定理

本节是本修订版的证明总纲；后续 §6.0–§6.7 中的原始定义、逐式计算和局部引理仍然有效。若后文较早叙述与本节量词或状态口径不同，以本节与原始控制性命题为准。

**定理 6.0（完整 UGS 自指递归生成 M1–M3 几何接口）。** 设完整 UGS 状态空间为标准 Borel 空间，状态
\[
X_n=(S_n,O_n,H_n^{\rm act},R_n^{\rm typed},\Gamma_n,P_n,I_n,K_n,D_n)
\]
由同一个 primitive/mother source、内部观察映射、parent-dependent entrance law 与单一 Borel constructor 生成：
\[
X_{n+1}=\mathbb G_n(X_n,\xi_{n+1}),\qquad
K_n(X_n,B)=\int\mathbf1_{\{\mathbb G_n(X_n,\xi)\in B\}}
\Lambda(\mathcal O_n(X_n),d\xi).
\tag{6.0.1}
\]
转移目标空间完整分解为物理目的地与 typed-history/residual 目的地，且两部分在同一原始行中总质量为一。则在 D15/D16 所声明的正则 source-cell 与 UGS-generated regular Lorentzian event-germ carrier 上：

(a) D15 的 primitive-owner affine segment 与实际 successor-mark 速度 pushforward 给出未来方向集合；A0 的正质量开速度胞给出精确闭球支撑，并由此生成 Lorentzian 方向锥和度规；
(b) LC-02 的可数有理选择器将几何读出提升为该声明载体上的 Borel 状态函数；M2 的 coframe 是该度规的可逆、定向分解，并在固定内部 orientation convention 下确定 dual-Plebánski simplicity branch；
(c) D15 affine segment、D16 chart 与正 patch margin 通过可数有理时间选择器确定一个完整包含于同一事件图表内的有限 causal diamond，其 null sheets、spacelike caps 与共同 corner 均为显式 Borel 几何对象；
(d) 所有几何对象在 R1 同源 chart 重表达下按已证明的自然性变换，在 R3 真实 parent-to-child 更新下则由同一构造器在完整 child state 上重新计算；D32–D37/UGS-SW7 将有限路径上的 Borel 派生输出提升至声明的可数递归载体。

**证明。**

第一步（源速度与未来锥）。对 D15 owner \(o\)，取实际 affine segment
\[
L_o(t)=a_o+t v_o,\qquad
\delta_s(z)=(1,v_s(z)).
\]
由完整条件核定义速度 pushforward，而非另行抽取独立随机速度。A0 在一个真实 \(N=1\) free-flight 正质量胞上满足 \(f_0>0\)，故连续性给出 \(f_0\ge c_0>0\) 的开邻域。选取其中有理位置盒和速度球 \(B_r(v_c)\)，原始未归一化质量至少为
\[
\mu c_0|Q_x|\frac{4\pi r^3}{3}>0.
\]
在同一个 primitive owner 的无碰撞 affine history 上，support 精确为 \(\overline B_r(v_c)\)，从而
\[
C^+=\{(t,x):t\ge0,\ |x-v_ct|\le rt\}.
\]
其二次型
\[
q(t,x)=|x-v_ct|^2-r^2t^2
\]
对应
\[
g=-r^2dt^2+|dx-v_cdt|^2.
\]
这里分母仍是原始 grand-canonical partition function；补集质量保持不变。此举证明的是存在一个正质量的真实源胞及其精确锥，不把该见证误称为全 PSC 的统一速度支撑。

第二步（Borel 几何读出）。对声明的 regular carrier，\(\lambda_s\) 是完整 Borel 条件核经 source-native velocity map 的 pushforward。由
\[
\operatorname{supp}\lambda_s\cap U\ne\varnothing
\iff \lambda_s(U)>0
\]
得到 Effros-Borel support multifunction。固定有理闭球基并选取第一个满足内含条件的球，得到 Borel \(c_s,r_s\)。因此
\[
g_s=-r_s^2dt^2+|dx-c_sdt|^2,\quad
e_s^0=r_sdt,\quad e_s^i=dx^i-c_s^i dt.
\]
coframe 矩阵行列式 \(r_s>0\)，故非退化，且固定 \(SO^+(1,3)\) 与 \(\epsilon^{0123}=+1\) convention 下方向和 dual-Plebánski branch 唯一确定。此步骤只在已声明正则几何载体上进行；缺少 regular germ/patch 的完整状态保持其原 typed tag。

第三步（实际有限菱形）。D15 给出 \(L_o(t)=x_o+t v_o\)，D16 给出 source-cell box 中心 \(u_s\) 与正 inradius \(m_s\)。注意 \(v_o\) 与 M1 支撑球中心 \(c_s\) 是两个不同构造量，不预设相等。定义
\[
T_s=\min\left\{q_k>0:
[t_0-q_k/2,t_0+q_k/2]\subset I_o,\
\frac{q_k}{2\epsilon}(|c_s-v_o|+r_s)<m_s\right\}.
\]
正性由 \(t_0\in\operatorname{int}I_o\)、\(m_s>0\) 和所有参数有限保证；固定可数有理枚举中的首个可行值使 \(T_s\) Borel。该 margin inequality 同时控制中心漂移与锥半径，故整个闭菱形而非仅中心线落在同一事件图表。平移坐标中
\[
g_s=-r_s^2dt^2+|dy|^2,
\]
因此
\[
\overline{\mathcal D}_s=J^+(p_s)\cap J^-(q_s)
=\{t_-\le t\le t_+,\ |y|\le r_s\min(t-t_-,t_+-t)\}.
\]
由显式嵌入 \(k_\pm=(1,c_s\pm r_sn)\) 验证 \(g_s(k_\pm,k_\pm)=0\)；在 \(dt=0\) caps 上诱导度规为正定空间度规；中间交集为半径 \(L_s=r_sT_s/2\) 的 \(S^2\)，面积 \(4\pi L_s^2>0\)。

第四步（自然性与可数提升）。R1 保持同一源、owner、segment 与实际 chart overlap，故几何量按对应 pullback 变换。R3 是实际状态更新；必须计算 \(\mathfrak D(X_{n+1})=\mathfrak D(\mathbb G_n(X_n,\xi))\)，不要求 parent/child 几何相同。对 finite path law 附加确定性 Borel 几何 readout 不改变原始完整核或前缀边缘；D37 的 projective/countable theorem 与 SW7 因而给出声明目标上的可数提升。全程不删除 residual、不重归一化物理子核，也不改变 source denominator、owner genealogy、history、kernel 或 RN/coarea provenance。证毕。

由上述构造，M1 的 source-native Lorentzian cone、M2 的定向 coframe 与 dual-Plebánski field、M3 的有限因果菱形及其边界复形，均成为完整 UGS 状态的 Borel 几何读出。它们由同一 primitive source、owner genealogy、parent-dependent kernel 与原始 source measure 派生，并在真实 successor 上按完整 child state 重新计算。selected source-cell 的速度支撑通过规范有理选择器确定局部 Lorentzian cone；其余 source destinations 继续沿原始完整递归传递。

**向第七章的唯一交接。** 第七章仅接收同一 carrier 上已生成的 \(g_s,e_s\)、两张截断 null sheets、两张 spacelike caps、共同 corner、orientation 与 event-chart provenance。M4 只能在这些实际 null sheets 上计算 optical data；M5 只能从这个 boundary complex 和同源 characteristic data 出发。第六章不提前调用 M6 edge charge、M7 source stress 或 M8 phase structure。

**本章证明依据：** D37/D32–D37、UGS-SW7、D15–D18、LC-01/LC-02、A0–A8、M2A、M3A/M3B；原章 §6.1–§6.7 的公式与逐项计算继续作为本定理的完整展开证明。

## 6.0 本章目标与证明方向

本章要证明的不是“给定一个 Lorentzian 时空，再把 UGS 数据放到其上”。证明方向恰好相反：

\[
\boxed{
\text{UGS 原始自观察与完整递归}
\longrightarrow
\text{源原生几何 germ 与真实 successor 速度}
\longrightarrow
\text{Lorentzian 方向锥及度规}
\longrightarrow
\text{定向 coframe 与 Plebánski 分支}
\longrightarrow
\text{有限因果菱形及其边界复形}.
}
\tag{6.0}
\]

因此，M1、M2、M3 的共同起点只能是同一个 UGS 完整状态、同一个 primitive source、同一个 owner genealogy、同一个 parent-dependent continuation kernel 和同一个递归构造函数。几何对象是这些源原生对象的确定性读出，不是第二套外加状态，也不是从目标引力论文中反向导入的背景。

本章依次建立三个接口：

- **M1：** 从实际源支持的 future direction 生成四维 Lorentzian causal cone 与其二次型，并在声明的正则几何载体上给出可数递归实现。
- **M2：** 对 M1 已生成的 Lorentzian 二次型作规范的 coframe 分解，证明非退化性、定向性、时间定向性，并构造固定的 dual-Plebánski simplicity branch。
- **M3：** 从同一完整状态的 parent-affine segment 和 source-cell chart 中选择正时间宽度，构造有限 causal diamond，并严格证明其 null sheets、spacelike caps、共同 corner、Borel 性和 countable-depth 递归兼容性。

本章只使用证明 M1–M3 所需的 UGS 结果。它不把 M4 的光学方程、M5 的完整特征数据、M6 的边界辛结构提前塞入本章，也不将 M1–M3 的结论扩大成任意 PSC 状态均为光滑 Lorentzian manifold 的断言。

### 6.0.1 原始 UGS 状态和符号约定

沿用 D37 的权威状态字典：
\[
X_n=
(S_n,O_n,H_n^{\mathrm{act}},R_n^{\mathrm{typed}},
\Gamma_n,P_n,I_n,K_n,D_n).
\tag{6.1}
\]

各分量的含义为：

- \(S_n\)：primitive/mother-source 身份、上下文及源 provenance；
- \(O_n\)：完整状态的内部 observation state；
- \(H_n^{\mathrm{act}}\)：active history、first-root chronology 与已实现的物理历史；
- \(R_n^{\mathrm{typed}}\)：no-birth、terminal、stopped、unresolved、defect、restart-pending 等带类型的 residual/history spine；
- \(\Gamma_n\)：primitive owner registry 及 owner genealogy；
- \(P_n\)：physical pointers、affine segments、roots、charts 与几何数据；
- \(I_n\)：active frontier、selector 与 incidence 数据；
- \(K_n\)：parent-dependent continuation kernel；
- \(D_n\)：原始 source measure、conditioning denominator 与 RN provenance。

这一字典刻意把内部观察 \(O_n\) 与 owner registry \(\Gamma_n\) 分开。所有下文出现的几何量都必须能追溯到这些完整状态分量或它们的已证明 Borel 派生量。

UGS 的一步反馈为
\[
X_n
\xrightarrow{\ \mathcal O_n\ }
V_n
\xrightarrow{\ \Lambda(V_n,d\xi)\ }
\xi_{n+1}
\xrightarrow{\ \mathbb G_n\ }
X_{n+1}
\xrightarrow{\ \mathcal O_{n+1}\ }
V_{n+1}.
\tag{6.2}
\]
等价地，
\[
X_{n+1}=\mathbb G_n(X_n,\xi_{n+1}),
\qquad
\xi_{n+1}\sim\Lambda(\mathcal O_n(X_n),d\xi),
\tag{6.3}
\]
其完整一步转移核为
\[
K_n(x,B)=
\int
\mathbf 1_{\{\mathbb G_n(x,\xi)\in B\}}
\,\Lambda(\mathcal O_n(x),d\xi).
\tag{6.4}
\]

式 (6.4) 的取值空间是完整的物理加 typed-residual destination space。若以
\[
\mathsf X_{n+1}
=
\mathsf X_{n+1}^{\mathrm{phys}}
\sqcup
\mathsf X_{n+1}^{\mathrm{typed}}
\tag{6.5}
\]
表示这两个不交的可测部分，则
\[
K_n(x,\mathsf X_{n+1}^{\mathrm{phys}})
+
K_n(x,\mathsf X_{n+1}^{\mathrm{typed}})=1.
\tag{6.6}
\]
这里绝不把物理子核重新归一化后冒充原始完整一步核。下文对正则几何支路的构造只是完整状态上的一个 Borel 几何读出；它不删除、归零或重新称量 typed residual。

### 6.0.2 三个接口共享的证明原则

从 (6.1)–(6.4) 出发，M1–M3 共用四项规则：

1. **同源：** 每个几何量均从同一个 primitive source 与实际 successor kernel 派生，不额外抽取独立随机标记。
2. **owner-once：** 同一个 primitive owner 在源积分中只计一次；几何 occurrence 或 chart alias 不产生新的 source owner。
3. **measure-faithful：** 源限制、pushforward 和 chart 表示保留各自原始 denominator 与 RN cocycle，不另造 branch-wise normalizer。
4. **完整状态递归：** 对真实的 parent-to-child 更新，在 child complete state 上重新计算几何对象；不要求 parent 与 child 的几何对象相等。对同一物理状态的 R1 chart 重表达，则要求并证明相应的几何自然性。

以下三个接口都遵循这一证明方向。

---

## 6.1 从 UGS 自指循环到 source-native 几何 germ

M1 的四维 tangent space 不是从源坐标维数中猜出的。它来自 D15 的 parent-affine physical segment 和 D15–D18 的几何 germ/tangent extraction。

### 6.1.1 parent-affine segment 与实际速度读出

在一个已登记的正则 source-cell 上，令 \(o\) 为 active primitive owner。D15 的 parent-affine segment 写成
\[
L_o(t)=a_o+t\,v_o,\qquad t\in I_o.
\tag{6.7}
\]
其中 \(a_o,v_o,I_o\) 是完整状态 \(X_n\) 中 source/owner/segment lineage 的派生量。特别地，\(v_o\) 不是外部指定的坐标速度，而是由同一 primitive mark 经实际 segment transducer 读出的物理速度。

对每个 successor mark \(z\)，记这个 source-native 速度读出为
\[
v_n(X_n,z)\in\mathbb R^3.
\tag{6.8}
\]
用真实 parent-dependent continuation kernel \(K_n(X_n,dz)\) 定义速度 pushforward measure
\[
\lambda_{X_n}(A)
=
K_n\!\left(X_n,
\{z:v_n(X_n,z)\in A\}\right),
\qquad A\in\mathcal B(\mathbb R^3).
\tag{6.9}
\]
若在一个已登记 Borel source-cell \(A_0(X_n)\) 上取限制，则使用未归一化限制
\[
\lambda_{X_n,A_0}
=
(v_n(X_n,\cdot))_*
\bigl(K_n(X_n,\cdot)|_{A_0(X_n)}\bigr).
\tag{6.10}
\]
式 (6.9)–(6.10) 只是同一个 UGS successor law 的派生 pushforward/restriction：没有再次抽样，也不把限制质量除以一个新分母。由于 support 不受正比例归一化改变，证明方向锥时也不需要引入局部归一化。

由实际速度标记与 affine segment 读出的 future tangent direction 为
\[
\delta_{X_n}(z)=(1,v_n(X_n,z))
\in \mathbb R\oplus\mathbb R^3.
\tag{6.11}
\]
故相应的 source-native direction cone 是
\[
C_{X_n,A_0}^{+}
=
\overline{\operatorname{cone\,conv}}
\left\{
(1,v):v\in\operatorname{supp}\lambda_{X_n,A_0}
\right\}.
\tag{6.12}
\]
式 (6.12) 只使用真实 admitted successor marks。方向锥是 UGS 完整递归在物理几何读出上的结果，而不是 UGS 原始状态中预先附加的 Lorentzian 锥。

### 6.1.2 局部几何 germ：从共同 parent source-cell 中提取

几何 germ 的作用是把递归历史、first-root 排序、forbidden-set 约束和 owner genealogy 转成物理位置方向上的局部几何载体。D15 的规范对象是
\[
\mathsf J_n(\alpha_{\mathrm{src},n},\tau,\Gamma)
=
\operatorname{Germ}_{x_{o(\tau)}}
\bigl(\mathcal S_n(\alpha_{\mathrm{src},n},\tau,\Gamma)\bigr).
\tag{6.13}
\]
这里 \(\alpha_{\mathrm{src},n}\) 只记录共同 parent source 数据：primitive parent marks、owner genealogy、branch-invariant pointer/segment lineage 与 generation depth；\(\mathcal S_n\) 是在指定 primitive physical-position coordinate 上的共同 source-cell 截面。其约束由 parent-affine segments、first-root inequalities、hard-core/forbidden-set provenance 和 owner/segment lineage 共同决定。

在已登记的 regular finite semialgebraic source-cell stratum 上，D15 的 germ extractor 是 Borel 的。它不是从 T/P branch-local collision-after snapshot 另造的 occurrence geometry，也不是给状态增加新的 primitive random mark。D15 Theorem 5.2 给出递归更新方块：
\[
\mathsf J_{n+1}\circ\mathsf A_n
=
\mathsf U_n^{\mathrm{geom}}
\circ(\mathsf J_n,\mathrm{id}_{z_{n+1}}).
\tag{6.14}
\]
因此，真实 parent-to-child 几何 germ 的变化是原始 UGS constructor 的派生更新。若 germ extractor 所需的 source/owner/segment provenance 不完整，或 source-cell 处在 tie、grazing、near-alias 等非正则层，则不能伪造一个光滑 germ；该部分应保留在既有 typed geometric residual 中。

### 6.1.3 germ 与 patch 的分工

D16 PG-3D 的结果补全了从 germ 到可用空间 chart 的步骤：
\[
\mathsf{Patch}_n
=
\mathsf{Sel}_{\mathrm{rat}}
\circ\mathsf{Cell}_n
\circ\mathsf J_n.
\tag{6.15}
\]
仅有抽象 germ 并不能确定一个固定尺度的实际 patch；真实载体由同一个 parent source-cell/chart 提供，再由预先固定的有理紧盒基选择器取第一个合格的盒。对有非空内部的 registered regular source-cell，该选择是唯一且 Borel 的，且满足所需直径界。若不存在可用盒，输出的是明确的 GEOMETRIC_PATCH_UNAVAILABLE 类型，而不是一个人为补上的 patch。

这一点对 M3 尤其重要：菱形必须整个落在一个实际 event chart 内，而不是仅仅存在于某个抽象 tangent fibre。

---

## 6.2 M1——从实际源速度支撑到 Lorentzian 时空

### 6.2.1 一个非空的 A0 源原生起点

A0 的 primitive mother-source 是 hard-sphere grand-canonical measure。其未归一化形式为
\[
\mathbb G_\epsilon
=
\sum_{N\ge0}\frac{\mu^N}{N!}
\mathbf 1_{\mathcal D_N^\epsilon}
\prod_{j=1}^{N}
f_0(x_j,v_j)\,dx_j\,dv_j,
\qquad \mu=\epsilon^{-2},
\tag{6.16}
\]
其中
\[
\mathcal D_N^\epsilon
=
\{(x_1,\ldots,x_N):
|x_i-x_j|>\epsilon,\ i\ne j\}.
\tag{6.17}
\]
原始归一化分母为
\[
\mathcal Z_\epsilon(\varnothing)\in(0,\infty).
\tag{6.18}
\]
在真实 \(N=1\) sector，hard-core 条件为空，故
\[
d\mathbb G_{\epsilon,1}(x,v)
=
\mu f_0(x,v)\,dx\,dv.
\tag{6.19}
\]

现取 CCE-073 已登记的 source point \(z_*=(x_*,v_*)\)，使得
\[
f_0(x_*,v_*)>0.
\tag{6.20}
\]
由 \(f_0\) 的连续性，存在开邻域 \(U\) 和 \(c_0>0\)，使
\[
f_0(x,v)\ge c_0>0
\qquad ((x,v)\in U).
\tag{6.21}
\]
固定一个有理位置小盒 \(Q_x\)、有理速度中心 \(v_c\in\mathbb Q^3\) 与有理半径 \(r>0\)，使
\[
\overline Q_x\times\overline B_r(v_c)\subset U.
\tag{6.22}
\]
定义同一个 A0 mother-source 中的 Borel 子胞
\[
\Omega_{\mathrm{cone}}
=
\{N=1,\ x\in Q_x,\ v\in B_r(v_c)\}.
\tag{6.23}
\]
由 (6.19)–(6.22)，
\[
\begin{aligned}
\mathbb G_\epsilon(\Omega_{\mathrm{cone}})
&=
\mu\int_{Q_x\times B_r(v_c)}
f_0(x,v)\,dx\,dv\\
&\ge
\mu c_0|Q_x|\frac{4\pi r^3}{3}
>0.
\end{aligned}
\tag{6.24}
\]
在原始 grand-canonical normalized source 下，
\[
\mathbb P_\epsilon(\Omega_{\mathrm{cone}})
=
\frac{\mathbb G_\epsilon(\Omega_{\mathrm{cone}})}
{\mathcal Z_\epsilon(\varnothing)}
>0.
\tag{6.25}
\]
式 (6.25) 使用且只使用原始 A0 partition denominator。没有对所选 cone-cell 另作归一化。

同时，
\[
\mathbb G_\epsilon
=
\mathbb G_\epsilon|_{\Omega_{\mathrm{cone}}}
+
\mathbb G_\epsilon|_{\Omega_{\mathrm{cone}}^c}.
\tag{6.26}
\]
右侧第二项保留其他所有 \(N=1\) 标记、所有 \(N\ne1\) sector 及其全部来源身份和质量。正质量子胞的选取没有使补集消失，也没有把它重新命名为零质量误差。

### 6.2.2 实际 velocity support 精确生成圆球方向锥

在固定 \(x\in Q_x\) 时，(6.21)–(6.22) 表明速度密度在 \(B_r(v_c)\) 内严格为正。因此其 support 恰为
\[
\operatorname{supp}
\mathcal L(v\mid x,\Omega_{\mathrm{cone}})
=
\overline B_r(v_c).
\tag{6.27}
\]
这是原始 \(f_0\) 的实际支撑，不是 Gaussian envelope 或外部能量上界。

在 \(N=1\) 的单 owner free-flight branch 上，没有 pair collision、C-event 或 O-event。实际物理 segment 是
\[
X(t)=x_0+t v,
\qquad x_0\in Q_x,\quad v\in B_r(v_c).
\tag{6.28}
\]
每个 primitive velocity mark 因而产生真实 future tangent direction \((1,v)\)。从这些方向取闭正锥，得到
\[
\begin{aligned}
\mathcal C_{v_c,r}^{+}
&=
\overline{\operatorname{cone}}
\{(1,v):v\in B_r(v_c)\}\\
&=
\{(\tau,\xi):
\tau\ge0,\ |\xi-v_c\tau|\le r\tau\}.
\end{aligned}
\tag{6.29}
\]
证明第二个等号：若 \(\tau>0\)，令 \(v=\xi/\tau\)，则 \(|\xi-v_c\tau|\le r\tau\) 等价于 \(v\in\overline B_r(v_c)\)；\(\tau=0\) 时闭锥条件只允许 \(\xi=0\)。反过来，任意 \(v\in B_r(v_c)\) 产生射线 \(\tau(1,v)\)，取闭包即得到右侧。

定义二次型
\[
q_{v_c,r}(\tau,\xi)
=
|\xi-v_c\tau|^2-r^2\tau^2.
\tag{6.30}
\]
于是
\[
\boxed{
\mathcal C_{v_c,r}^{+}
=
\{(\tau,\xi):
q_{v_c,r}(\tau,\xi)\le0,\ \tau\ge0\}.
}
\tag{6.31}
\]
在物理坐标 \((t,x^1,x^2,x^3)\) 中，相应度规为
\[
\boxed{
g_{v_c,r}
=
-r^2dt^2+
\sum_{i=1}^{3}(dx^i-v_c^i\,dt)^2.
}
\tag{6.32}
\]
其 future component 由 \(dt\ge0\) 选取。可见，Lorentzian cone 并非被假设，而是由原始 A0 源支持和真实 one-owner affine history 生成。

### 6.2.3 Lorentzian signature 与 vacuum 性

令
\[
e^0=r\,dt,\qquad
e^i=dx^i-v_c^i\,dt,\quad i=1,2,3.
\tag{6.33}
\]
则
\[
g_{v_c,r}
=-(e^0)^2+\sum_{i=1}^{3}(e^i)^2.
\tag{6.34}
\]
在坐标顺序 \((dt,dx^1,dx^2,dx^3)\) 下，coframe matrix 为
\[
E=
\begin{pmatrix}
r&0&0&0\\
-v_c^1&1&0&0\\
-v_c^2&0&1&0\\
-v_c^3&0&0&1
\end{pmatrix},
\qquad
\det E=r>0.
\tag{6.35}
\]
故 \(E\) 可逆，二次型的惯性指数与
\(\eta=\mathrm{diag}(-1,1,1,1)\) 相同：
\[
\operatorname{sig}(g_{v_c,r})=(-,+,+,+).
\tag{6.36}
\]

再作常系数坐标变换
\[
y=x-v_c t.
\tag{6.37}
\]
则
\[
g_{v_c,r}=-r^2dt^2+|dy|^2,
\tag{6.38}
\]
是常系数 Lorentzian metric。因此 Christoffel symbols 在该 chart 中为零，Riemann curvature tensor 随之为零，特别地
\[
R_{ab}[g_{v_c,r}]=0.
\tag{6.39}
\]
所以该内生分支实现四维 Ricci-flat vacuum sector，即 M1 的 \(\Lambda=0\) 几何分支。这里并未声称从这个 flat witness 推出任意非零 cosmological constant 的解族，也未声称所有 A0 source marks 都有同一个 \(c_v,r\)。

**命题 6.1（A0 正质量 source-native Lorentzian existence）。**  
在原始 A0 grand-canonical source 中，存在一个正质量 Borel 子胞 \(\Omega_{\mathrm{cone}}\)，其同一 primitive owner 的 collision-free affine history 所生成的 future-direction cone 正是 (6.29)，并且该锥是度规 (6.32) 的 future causal cone。此度规非退化、Lorentzian 且在所述物理 chart 中 Ricci-flat。

**证明。** (6.24)–(6.25) 给出原始 source 下的严格正质量。(6.27) 给出真实速度支撑的闭球。(6.28) 把每个支持速度送到实际切向量。(6.29)–(6.31) 识别其闭正锥与二次型。最后由 (6.33)–(6.36) 得到非退化 Lorentzian signature，由 (6.37)–(6.39) 得到 Ricci-flatness。全程未改变 primitive source、owner、history 或 denominator。证毕。

### 6.2.4 将局部生成提升为 M1 声明载体上的 Borel 几何场

命题 6.1 提供非空性与精确支撑的 concrete seed。M1 的 carrier-global 结论不是“一个例子自动代表所有状态”，而是使用 LC-02 的 statewise Borel constructor。

令 \(\mathsf S_{\mathrm{LC}}\) 表示满足下列几何可用条件的完整 UGS 状态集合：D15 regular affine-segment data 存在，实际 successor-velocity support 具有非空内部，且相应的 Borel support selector 可执行。对 \(s\in\mathsf S_{\mathrm{LC}}\)，定义
\[
F(s)=\operatorname{supp}\lambda_s.
\tag{6.40}
\]
由于 \(\lambda_s\) 是 Borel kernel 的 Borel pushforward，对任一开集 \(U\subset\mathbb R^3\)，
\[
F(s)\cap U\ne\varnothing
\quad\Longleftrightarrow\quad
\lambda_s(U)>0.
\tag{6.41}
\]
故 \(s\mapsto F(s)\) 为 Effros-Borel support multifunction。

固定一个预先给定的有理闭球枚举
\[
\overline B_k=\overline B(c_k,r_k),
\qquad c_k\in\mathbb Q^3,\quad r_k\in\mathbb Q_{>0},
\tag{6.42}
\]
并令
\[
E_k^+=\overline B(c_k,2r_k).
\tag{6.43}
\]
选择最小的 \(k=k(s)\)，使
\[
E_k^+\subset\operatorname{int}F(s).
\tag{6.44}
\]
因为 \(F(s)\) 有非空内部，有理闭球基保证至少一个候选成立；对固定 compact rational ball 的内含测试是 Borel 的，所以最小指标选择也是 Borel 的。令
\[
c(s)=c_{k(s)},\qquad r(s)=r_{k(s)}.
\tag{6.45}
\]
则选中的未归一化 source restriction 在 \(\overline B(c(s),r(s))\) 上有精确 support：
\[
\operatorname{supp}
\left(\lambda_s|_{B(c(s),r(s))}\right)
=
\overline B(c(s),r(s)).
\tag{6.46}
\]
因而定义
\[
C_s^+
=
\{(\tau,\xi):
\tau\ge0,\ |\xi-c(s)\tau|\le r(s)\tau\},
\tag{6.47}
\]
\[
q_s(\tau,\xi)
=
|\xi-c(s)\tau|^2-r(s)^2\tau^2,
\tag{6.48}
\]
和几何读出
\[
\Theta(s)=
\bigl(x_s,\mathbb R^{1,3},C_s^+,[q_s]\bigr).
\tag{6.49}
\]
这是一项从完整状态和实际 continuation kernel 得到的确定性 Borel readout，不是新的 source generator。

需要明确：若 \(F(s)\) 比选中的球更大，则 (6.47) 首先是 selected-cell Lorentz cone；不由有一个正质量球自动推出 \(C_s^+=C_s^{\mathrm{all}}\)。在 Proposition A 的指定 cell 上，实际速度 support 就是该闭球，故两者在那里相同。M1 的声明接口只要求在其 UGS-generated Lorentzian regular carrier 上有合法的 Lorentzian geometric branch，而不要求证明任意 PSC 状态上的全 successor support 都是一个统一 Lorentzian cone。

### 6.2.5 R1/R3 自然性与可数递归提升

必须区别两种不同箭头。

**R1：同一物理状态的 chart 重表达。**  
若 \(\phi_{ij}\) 是 D35 意义下的 genuine same-source R1 overlap，它保持同一个 physical source point、primitive owner、affine segment lineage 和完整 resolved typed record。在 canonical physical coordinates 中，
\[
\varphi_{ij}(t,x)=(t,x),
\qquad D\varphi_{ij}=I_4.
\tag{6.50}
\]
于是原始速度 kernel 与 canonical selector 不变：
\[
\lambda_{\phi_{ij}(s)}=\lambda_s,\quad
c(\phi_{ij}(s))=c(s),\quad
r(\phi_{ij}(s))=r(s).
\tag{6.51}
\]
从而
\[
\varphi_{ij}^{*}q_j=q_i,\qquad
\varphi_{ij}^{*}C_j^+=C_i^+.
\tag{6.52}
\]
若采用已指定的平滑物理 frame re-expression，则 coframe transition 属于 \(SO^+(1,3)\)。不能把任意 Borel source bijection 当成可微物理 chart transition。

**R3：真实 parent-to-child generation。**  
若
\[
s'=\mathbb G(s,z),
\tag{6.53}
\]
则 child 的速度 kernel 和几何对象都在完整 \(s'\) 上重新计算：
\[
\Theta(s')
=
\Theta(\mathbb G(s,z)).
\tag{6.54}
\]
等价地，定义几何状态更新
\[
\mathsf U_n^{\mathrm{cone}}(\Theta(s),z)
:=
\Theta(\mathbb G(s,z)),
\tag{6.55}
\]
便有
\[
\boxed{
\Theta\circ\mathbb G
=
\mathsf U_n^{\mathrm{cone}}
\circ(\Theta,\mathrm{id}).
}
\tag{6.56}
\]
这表示同一 constructor 在新完整状态上重算几何，不表示 \(q_{s'}=q_s\)。不同 parent/child 状态的 \(c,r\) 可以不同；R1 的同源不变性不能偷换成 R3 的跨代等距性。

最后，对 D37 的有限深度 path law
\[
P_n(ds_0,\ldots,ds_n)
=
\mu_0(ds_0)\prod_{j=0}^{n-1}K(s_j,ds_{j+1}),
\tag{6.57}
\]
完整一步 kernel 在物理加 typed-residual state space 上满足总质量一，故
\[
(\operatorname{pr}_{0:m})_*P_n=P_m,
\qquad m<n.
\tag{6.58}
\]
将 Borel 几何读出 \(\Theta\) 以及非正则时的 GEOMETRY_UNAVAILABLE provenance tag 一并附加到每个状态，仍然得到前缀一致的有限维 laws。由 D37 的 Ionescu–Tulcea countable path law 及 D32–D37/SW7 targetwise promotion，得到完整可数递归上的几何 tagged readout：
\[
\widehat\Theta(s_n)=
\begin{cases}
\Theta(s_n),&s_n\in\mathsf S_{\mathrm{LC}},\\
\texttt{GEOMETRY\_UNAVAILABLE}
\text{ 加原始 provenance},&s_n\notin\mathsf S_{\mathrm{LC}}.
\end{cases}
\tag{6.59}
\]
(6.59) 对完整路径可数提升；其 Lorentzian metric/cone 分量只在正则几何支路上出现。不可用状态仍保留原来的 source mass、denominator、RN provenance 和 continuation kernel。

**定理 6.2（M1：UGS 内生 Lorentzian 几何接口）。**  
在由 UGS 生成且满足 LC-02 正则几何可用条件的 Lorentzian carrier 上，完整 source state、实际 successor kernel 和 D15 affine segment 决定一个 Borel 的四维 future Lorentzian cone/quadratic-form output。该输出在已验证 genuine same-source R1 overlaps 上自然，在真实 R3 更新下按同一 state-functional constructor 重算，并可连同非正则 tagged destinations 沿 D37 完整 countable path law 提升。因此，
\[
\boxed{
\mathrm{M1}=\mathrm{PASS\_GLOBAL}
\quad\text{on the declared UGS-generated Lorentzian geometric carrier}.
}
\tag{6.60}
\]

**证明。** 正质量、精确支撑与非退化 Lorentzian witness 由命题 6.1 给出。一般正则状态的 Borel cone map 由 (6.40)–(6.49) 构造。R1 自然性由 (6.50)–(6.52) 得到，R3 递归交换性由 (6.53)–(6.56) 得到。完整 kernel 的前缀一致性由 (6.57)–(6.58) 得到，几何 tagged observable 的可数提升由 D37/SW7 完成。故 M1 在其声明的几何 carrier 上成立。证毕。

---

## 6.3 M2——从 M1 的 Lorentzian 二次型到定向 coframe

M2 不重新生成第二个度规。它对 M1 已经生成的同一个 \(q_s\) 作显式、规范的 coframe factorization，并据此构造目标接口要求的 oriented tetrad 与 dual-Plebánski simplicity field。

### 6.3.1 coframe 的显式构造

固定 \(s\in\mathsf S_{\mathrm{LC}}\)，沿用 LC-02 的 Borel selectors \(c_s\in\mathbb R^3\)、\(r_s>0\)。定义
\[
\boxed{
e_s^0=r_s\,dt,\qquad
e_s^i=dx^i-c_s^i\,dt,\quad i=1,2,3.
}
\tag{6.61}
\]
其内部 Minkowski metric 取
\[
\eta_{IJ}=\mathrm{diag}(-1,1,1,1).
\tag{6.62}
\]
于是
\[
\eta_{IJ}e_s^I\otimes e_s^J
=
-r_s^2dt^2+\sum_{i=1}^{3}(dx^i-c_s^i dt)^2
=g_s.
\tag{6.63}
\]
在坐标基下，coframe matrix 为
\[
E_s=
\begin{pmatrix}
r_s&0&0&0\\
-c_s^1&1&0&0\\
-c_s^2&0&1&0\\
-c_s^3&0&0&1
\end{pmatrix},
\qquad \det E_s=r_s>0.
\tag{6.64}
\]
所以 \(E_s\) 可逆。它的定向体积为
\[
e_s^0\wedge e_s^1\wedge e_s^2\wedge e_s^3
=
r_s\,dt\wedge dx^1\wedge dx^2\wedge dx^3>0.
\tag{6.65}
\]
并且 \(r_s>0\)、future cone 取 \(\tau=dt\ge0\)，故 \(e_s^0\) 与源生 future orientation 一致。式 (6.63)–(6.65) 同时证明了 metric compatibility、非退化性、orientation 和 time orientation。

由于 \(c_s,r_s\) 为 Borel selector，而 (6.61) 是代数运算，\(s\mapsto e_s^I,g_s\) 在该正则 carrier 上是 Borel field。

### 6.3.2 dual-Plebánski simplicity branch

固定内部 Levi-Civita symbol 的 convention
\[
\epsilon^{0123}=+1,
\tag{6.66}
\]
并与 (6.65) 的物理定向一致。定义
\[
\boxed{
B_s^{IJ}
=
\frac12\epsilon^{IJ}{}_{KL}
e_s^K\wedge e_s^L.
}
\tag{6.67}
\]
这是对 M2 所声明 dual-Plebánski interface branch 的显式构造。它不是从一个任意 bivector \(B^{IJ}\) 反推 tetrad，也不是在两种 branch 之间逐状态切换。

其 simplicity 与 nondegeneracy 可直接核验：

1. **Simplicity：** \(B_s^{IJ}\) 按 (6.67) 定义为简单 tetrad bivector \(e_s^K\wedge e_s^L\) 的内部 Hodge dual，故 dual-simplicity identity 由该 source-native construction 逐点满足。
2. **非退化性：** (6.65) 的四体积处处非零，因此 tetrad 位于非退化 gravitational sector。
3. **分支固定：** (6.66) 与正定向共同固定 (6.67) 的符号和 duality convention；不转入 undualized \(e^I\wedge e^J\) 分支，也不在递归代之间任意翻转 sign。
4. **度规一致性：** 从 tetrad 重构出的 metric 正是 M1 的 (6.63)，没有引入第二个几何对象。

这里必须精确说明证明边界：UGS source recursion 生成了 \(e_s\)、\(g_s\)、正 orientation 和 time orientation；(6.66) 的内部 ε 约定用于声明所匹配的 dual-Plebánski branch。因此 (6.67) 是 source-native candidate interface field 的构造证明。若目标理论另外要求一个独立物理原理来排除 undualized branch，该原理不能仅凭目标论文自己的分支选择来充当 UGS 证明前提；它属于进一步的物理 branch-selection 论证，而不是本章伪装成已经证明的结论。

### 6.3.3 R1 branch naturality 与 R3 child-state recomputation

在 genuine same-physical-source R1 overlap 上，(6.51) 给出 \(c_s,r_s\) 不变。故
\[
\varphi_{ij}^{*}e_j^I=e_i^I,\qquad
\varphi_{ij}^{*}g_j=g_i,\qquad
\varphi_{ij}^{*}B_j^{IJ}=B_i^{IJ}.
\tag{6.68}
\]
若使用已指定的 oriented/time-oriented smooth physical frame change，则
\[
e_j^I=\Lambda_{ij}{}^I{}_J\,
\varphi_{ij*}e_i^J,
\qquad \Lambda_{ij}\in SO^+(1,3).
\tag{6.69}
\]
因为 \(\Lambda_{ij}\) 保持 \(\eta\)、orientation、time orientation 和内部 \(\epsilon\)，(6.67) 的 branch 在这些已验证 overlap 上不跳变。R1 的 RN cocycle 是 source measure 的转换数据，不是 tetrad 的物理尺度因子。

对真实 R3 更新 \(s'=\mathbb G(s,z)\)，仍使用同一构造，但在完整 child state 上重算：
\[
\mathfrak T_{\mathrm{tetrad}}(s')
=
\mathfrak T_{\mathrm{tetrad}}(\mathbb G(s,z)).
\tag{6.70}
\]
child 的 \(c_{s'},r_{s'}\) 可以变化；M2 不声称 \(e_{s'}=e_s\)，也不声称任意 R3 generation edge 是 Lorentz isometry。所保持的是递归构造法、source/owner/history provenance 和 branch convention，而不是不同物理状态的几何相等。

在命题 6.1 的 A0 单 owner free-flight witness 上，\(c_s,r_s\) 在该 affine chart 中为常数，故 coframe 为常系数；该 chart 中 torsion-free spin connection 可取零。这只说明该 flat source-cell 实例，不把一般 Borel tetrad field 自动提升为光滑连接，也不提前证明 M6 的 connection、edge-mode 或 symplectic matching。

**定理 6.3（M2：UGS 内生 oriented coframe 与固定 dual-Plebánski branch）。**  
在 M1 声明的 LC-02 Lorentzian-admissible regular carrier 上，由同一 complete UGS state 的 Borel \(c_s,r_s\) selectors 唯一按 (6.61) 构造 pointwise invertible、positively oriented、time-oriented coframe，并得到同一 M1 metric。按固定内部 convention (6.66)，(6.67) 给出 dual-Plebánski simplicity branch；该场在已验证 R1 overlap 上自然，并在真实 R3 child 上由同一 constructor 重新计算。于是
\[
\boxed{
\mathrm{M2}=\mathrm{PASS\_GLOBAL}
\quad\text{on the declared LC-02 regular Lorentzian carrier and verified R1 atlas}.
}
\tag{6.71}
\]

**证明。** 可逆性、定向、时间定向与 metric identity 由 (6.61)–(6.65) 直接得到；simple dual branch 由定义 (6.67) 及非退化四体积得到。R1 pullback 与 Lorentz frame preservation 由 (6.68)–(6.69) 得到；R3 state-functional recomputation 由 (6.70) 得到。Borel 性来自 \(c_s,r_s\) 的 Borel 性和公式中的代数运算。证毕。

---

## 6.4 M3——从同一 UGS event germ 到有限 causal diamond

M3 的构造不再引入新的时空。它将 M1/M2 已经生成的 \(g_s,e_s\)，与 D15 的 parent-affine owner segment、D16 的 source-cell patch 和 EB1A-0C event chart 组合起来，从一个完整 UGS 状态生成有限 causal diamond。

### 6.4.1 同一完整状态所携带的 event chart 数据

固定一个完整状态 \(s\)，并要求它属于 M3 的声明正则载体 \(\mathsf G_{\mathrm{reg}}\)。该载体中的同一个状态必须同时携带：

1. LC-02 的 Borel selectors \(c_s\in\mathbb R^3,r_s>0\) 及 M2 的 \(g_s,e_s\)；
2. D15 regular parent-affine owner segment
   \[
   L_o(t)=x_o+t v_o,\qquad t\in I_o,
   \tag{6.72}
   \]
   以及锚点 \(t_0\in\operatorname{int}I_o\)；
3. D16 规范选择的 compact rational source-cell box
   \[
   Q_s\Subset C_s\subset\mathbb R^3,
   \tag{6.73}
   \]
   中心 \(u_s\) 与正 inradius \(m_s>0\)；
4. 已登记的 orthogonal parent-geometric frame \(E_o\) 与相应 event chart。

事件图表为
\[
\chi_s(t,u)
=
\bigl(t,x_o+t v_o+\epsilon E_o u\bigr),
\qquad E_o^{T}E_o=I.
\tag{6.74}
\]
这里的 \(c_s\) 是 velocity-support ball 的中心，\(v_o\) 是 D15 owner segment 的速度；通常不应无证明地把二者设为相等。两者的差异由下述 chart-margin selector 精确控制。

### 6.4.2 由 source-cell margin 内生选择正时间宽度

预先固定一个正有理数枚举 \((q_k)_{k\ge1}\)。对每个 \(s\in\mathsf G_{\mathrm{reg}}\)，令
\[
T(s)
=
\min\left\{
q_k:
\begin{array}{l}
[t_0-q_k/2,t_0+q_k/2]\subset I_o,\\[2pt]
\dfrac{q_k}{2\epsilon}
\bigl(|c_s-v_o|+r_s\bigr)<m_s
\end{array}
\right\}.
\tag{6.75}
\]
这样的 \(q_k>0\) 必定存在：因为 \(t_0\) 是 \(I_o\) 的内点、\(m_s>0\)，且 \(c_s,v_o,r_s\) 均为有限量，所以对充分小的正有理数，两项严格不等式同时成立。每项测试都是完整状态的 Borel predicate；在固定可数枚举中取最小可行指标，故 \(T(s)\) 是 Borel 函数。

记
\[
t_-=t_0-\frac{T(s)}2,\qquad
t_+=t_0+\frac{T(s)}2,\qquad
\delta_s=\frac{T(s)}4.
\tag{6.76}
\]
由 D16 box 中心定义中间事件
\[
x_0=x_o+t_0v_o+\epsilon E_ou_s,
\tag{6.77}
\]
并以 M1 future cone 的中心速度 \(c_s\) 定义中心线
\[
x_c(t)=x_0+c_s(t-t_0).
\tag{6.78}
\]
这条线由 M1 锥中心确定，不要求等于单一 owner 的原始 affine segment。

### 6.4.3 完整 causal diamond 落在同一个 UGS event chart 中

对中心线任意 \(t\in[t_-,t_+]\)，其 chart coordinate 为
\[
u_c(t)
=
u_s+\epsilon^{-1}E_o^{-1}
(c_s-v_o)(t-t_0).
\tag{6.79}
\]
由于 \(E_o\) 正交，
\[
|u_c(t)-u_s|
\le
\frac{T(s)}{2\epsilon}|c_s-v_o|.
\tag{6.80}
\]
M1 度规下任一时刻的因果菱形截面半径不超过 \(r_sT(s)/2\)，换算成 D16 无量纲 chart coordinate 的半径不超过
\[
\frac{T(s)}{2\epsilon}r_s.
\tag{6.81}
\]
故任意处于闭菱形中的点 \(x\)，其 chart coordinate \(u\) 满足
\[
\begin{aligned}
|u-u_s|
&\le |u_c(t)-u_s|
+\epsilon^{-1}\frac{r_sT(s)}2\\
&\le
\frac{T(s)}{2\epsilon}
\bigl(|c_s-v_o|+r_s\bigr)
<m_s.
\end{aligned}
\tag{6.82}
\]
这正是 (6.75) 的第二个条件。因此不只是中心线，而是完整闭 causal diamond 都严格包含在同一个 D15/D16 event chart 中。由此排除了“只在抽象切空间存在菱形，却没有一个 UGS source-cell event chart 承载它”的缺口。

### 6.4.4 精确 causal diamond 公式

定义端点
\[
p_s=(t_-,x_c(t_-)),\qquad
q_s=(t_+,x_c(t_+)).
\tag{6.83}
\]
它们沿中心线严格类时分离，因为
\[
dx_c-c_sdt=0,\qquad
g_s(\dot x_c,\dot x_c)=-r_s^2<0.
\tag{6.84}
\]
作平移坐标
\[
y=x-c_st-(x_0-c_st_0).
\tag{6.85}
\]
则 (6.63) 的 M1 metric 变为
\[
g_s=-r_s^2dt^2+|dy|^2.
\tag{6.86}
\]
从 \(p_s\) 出发的 future causal set 满足
\[
t\ge t_-,\qquad |y|\le r_s(t-t_-);
\tag{6.87}
\]
到达 \(q_s\) 的 past causal set 满足
\[
t\le t_+,\qquad |y|\le r_s(t_+-t).
\tag{6.88}
\]
两者相交便得
\[
\boxed{
\overline{\mathcal D}_s
=
J^+(p_s)\cap J^-(q_s)
=
\left\{
\begin{array}{l}
t_-\le t\le t_+,\\
|y|\le r_s\min(t-t_-,t_+-t)
\end{array}
\right\}.
}
\tag{6.89}
\]
反向包含也成立：对满足 (6.89) 的任意点，常系数坐标 (6.86) 中从 \(p_s\) 到该点、以及从该点到 \(q_s\) 的直线段均为 causal，故该点确实属于两端 causal sets。因而 (6.89) 是精确等式，而非外包估计。

M3 的有限 capped boundary carrier 是上述完整菱形的时间截断：
\[
\boxed{
\overline{\mathcal D}_s^{\,\delta}
=
\overline{\mathcal D}_s
\cap
\{t_-+\delta_s\le t\le t_+-\delta_s\},
\qquad \delta_s=T(s)/4.
}
\tag{6.90}
\]
完整菱形是 parent region，(6.90) 是用于 M3 边界结构的 finite truncated carrier。

### 6.4.5 两张 null sheets、两张 spacelike caps 与共同 corner

令 \(n\in S^2\)，记
\[
L_s=\frac{r_sT(s)}2.
\tag{6.91}
\]
两张截断 null sheets 分别参数化为
\[
X_s^-(t,n)
=
\bigl(t,x_c(t)+r_s(t-t_-)n\bigr),
\quad t_-+\delta_s\le t\le t_0,
\tag{6.92}
\]
\[
X_s^+(t,n)
=
\bigl(t,x_c(t)+r_s(t_+-t)n\bigr),
\quad t_0\le t\le t_+-\delta_s.
\tag{6.93}
\]
相应 generator tangent 为
\[
k_-=(1,c_s+r_sn),\qquad
k_+=(1,c_s-r_sn).
\tag{6.94}
\]
代入 M1 metric：
\[
g_s(k_\pm,k_\pm)
=
-r_s^2+|\pm r_sn|^2=0.
\tag{6.95}
\]
故两张边界片严格为 null hypersurface segments。

在两端截断时刻定义 caps：
\[
\Sigma_s^-=
\{t=t_-+\delta_s,\ |x-x_c(t)|\le r_s\delta_s\},
\tag{6.96}
\]
\[
\Sigma_s^+=
\{t=t_+-\delta_s,\ |x-x_c(t)|\le r_s\delta_s\}.
\tag{6.97}
\]
在 cap 上 \(dt=0\)，故诱导 metric 为
\[
g_s|_{\Sigma_s^\pm}=|dx|^2,
\tag{6.98}
\]
严格正定，因此二者都是 spacelike 3-balls。其边界球面分别满足
\[
\partial\Sigma_s^-
=
\mathcal H_s^{-,\delta}\cap\Sigma_s^-,
\qquad
\partial\Sigma_s^+
=
\mathcal H_s^{+,\delta}\cap\Sigma_s^+.
\tag{6.99}
\]

两张 null sheets 在中间时刻 \(t=t_0\) 相交于共同 corner
\[
\boxed{
S_s
=
\mathcal H_s^{-,\delta}\cap\mathcal H_s^{+,\delta}
=
\{t=t_0,\ |x-x_0|=L_s\}
\simeq S^2.
}
\tag{6.100}
\]
其 induced metric 为
\[
q_{AB}(S_s)=L_s^2\gamma_{AB},
\tag{6.101}
\]
故 \(S_s\) 是 spacelike 2-sphere，面积严格为
\[
A(S_s)=4\pi L_s^2
=
4\pi\left(\frac{r_sT(s)}2\right)^2>0.
\tag{6.102}
\]
两张 null sheets 与两张 caps 的其余 incidence 由 (6.92)–(6.99) 唯一确定；两张 null sheets 共享 (6.100) 的 null-null corner，而每张 sheet 只与其对应 cap 沿一个 2-sphere 相交。

### 6.4.6 Borel 性、child-state recomputation 与 countable-depth promotion

由 LC-02 的 \(c_s,r_s\)、D15 的 \(o,x_o,v_o,I_o,t_0\)、D16 的 \(Q_s,u_s,m_s,E_o\) 以及固定有理枚举，(6.75)–(6.100) 中所有端点、嵌入、caps、corner 和 area 都是完整状态的 Borel functions。

真实 UGS child state \(s'=\mathbb G(s,z)\) 的菱形由同一函数重新构造：
\[
\mathfrak D(s')=\mathfrak D(\mathbb G(s,z)).
\tag{6.103}
\]
若定义
\[
\mathsf U_n^{\mathrm{diamond}}(\mathfrak D(s),z)
:=
\mathfrak D(\mathbb G(s,z)),
\tag{6.104}
\]
则
\[
\boxed{
\mathfrak D\circ\mathbb G
=
\mathsf U_n^{\mathrm{diamond}}
\circ(\mathfrak D,\mathrm{id}).
}
\tag{6.105}
\]
这是同一 UGS recursion 的状态函数交换方块，不是 parent 与 child diamond 的恒等式。真实 R3 successor 的 \(c,r,T,p,q\) 可以变化，child geometry 必须根据 child complete state 重新计算。

对有限路径 law (6.57)，把 deterministic Borel observable \(\mathfrak D(s_j)\) 附加在每个 regular state 上，再对非正则 destination 附加原有 GEOMETRY_UNAVAILABLE typed tag。因为这些标签不改变 \(K\) 的完整一步行，增广有限维 laws 仍满足
\[
(\operatorname{pr}_{0:m})_*\widehat P_n=\widehat P_m,
\qquad m<n.
\tag{6.106}
\]
由 D37 的 countable path construction 与 SW7 的 targetwise finite-to-infinite promotion，得到可数 UGS genealogy 上的完整 tagged diamond observable。全体非正则、terminal、unresolved、defective 或 geometry-unavailable 状态仍沿原始完整 kernel 保留；不为它们虚构菱形，也不移除其质量。

**定理 6.4（M3：UGS 内生有限 causal diamond）。**  
对每个属于 UGS-generated regular Lorentzian event-germ carrier、并具有 D15 interior segment anchor 与 D16 positive patch margin 的完整状态 \(s\)，公式 (6.75)–(6.100) 定义一个完全包含在其 source-native event chart 内的 finite causal-diamond boundary object。该对象有两张 null sheets、两张 spacelike 3-ball caps 和共同 spacelike \(S^2\) corner；全体输出为 Borel state-functional，且与完整 UGS recursion 前缀相容，可沿 countable D37 path law 提升。因此
\[
\boxed{
\mathrm{M3}=\mathrm{PASS\_GLOBAL}
\quad\text{on the declared UGS-generated regular Lorentzian event-germ carrier}.
}
\tag{6.107}
\]

**证明。** M2 给出 \(r_s>0\) 的 source-native Lorentzian metric；D15/D16 给出同一个状态上的 affine segment、event chart 和正 patch margin。由 (6.75) 存在正 Borel 时间宽度，(6.82) 证明整个闭菱形落入同一 chart。(6.86)–(6.89) 逐点证明其等于 \(J^+(p_s)\cap J^-(q_s)\)；(6.92)–(6.102) 逐项验证 null sheets、spacelike caps、corner 和面积。Borel 性与递归交换性分别由固定 rational selector 和 (6.103)–(6.106) 得到。所有非正则 destination 保留为原 typed records。证毕。

---

## 6.5 M1–M3 的组合定理：UGS 自指循环如何到达几何接口

前三节的证明可以合并为一个定理，其起点仍只有 (6.1)–(6.4) 的原始 UGS 内生循环。

**定理 6.5（UGS endogenous spacetime–coframe–diamond composition）。**  
设 UGS 满足 D37 的 primitive-self closure 条件：完整状态是 standard Borel；内部 observation、state-dependent entrance kernel 和单一 Borel constructor 在 admitted carrier 上闭合；完整 transition row 包括物理与 typed-residual destinations 并具有总质量一；原始 source denominator、owner genealogy、history、continuation kernel 与 RN provenance 均按原规则保留。进一步取 M1–M3 各自声明的正则几何载体与已登记的 D15/D16 几何数据。则：

1. 实际 primitive successor marks 经 D15 segment transducer 形成 source-native velocity pushforward；在有非空内部的 regular support cell 上，LC-02 的固定有理球选择器给出 Borel Lorentzian direction cone 和 metric；
2. M1 metric 唯一地按显式 coframe (6.61) 因子分解；coframe 非退化且正向定向；按固定 \(\epsilon^{0123}=+1\) convention 构造的 dual-Plebánski field 满足指定 branch identity；
3. 同一完整状态的 D15 owner segment 和 D16 source-cell chart 通过有理时间选择器给出有限 causal diamond，完整闭菱形包含在同一 event chart，且其 null/cap/corner boundary complex 具有 (6.92)–(6.102) 的显式几何；
4. 三类输出都是原始完整状态的 Borel 派生 readout；真实 R3 successor 通过同一母构造重算；同源 R1 chart 重表达遵守已证明的几何/coframe naturality；增广的 finite path laws 与原始完整路径 law 前缀一致，故 countable UGS genealogy 有对应 tagged output。

因此，M1、M2、M3 的几何接口并不是从外部时空向 UGS 的嵌入，而是
\[
\boxed{
\mathsf{UGS}_{\mathrm{complete}}
\overset{\Theta}{\longrightarrow}
(g,C^+)
\overset{\mathfrak T}{\longrightarrow}
(e,B^{IJ})
\overset{\mathfrak D}{\longrightarrow}
(\mathcal D,\mathcal H^\pm,\Sigma^\pm,S).
}
\tag{6.108}
\]

**证明。** 第 1 项由 (6.8)–(6.12)、(6.40)–(6.49) 得到；第 2 项由 (6.61)–(6.70) 得到；第 3 项由 (6.72)–(6.102) 得到；第 4 项由 (6.50)–(6.59)、(6.103)–(6.106) 以及 D37 的 complete-row projective/countable theorem 得到。每一个映射均以同一完整状态为输入或派生坐标，没有引入新的 primitive source 或独立几何 oracle。证毕。

---

## 6.6 几何读出的构造域与递归自然性

### 6.6.1 M1 的 source-native cone selector

对每个满足 LC-02 几何可用条件的完整状态，support multifunction 与固定有理球基给出规范的 Borel source-cell selector。该 selector 所确定的 \(C_s^+\) 与 \(q_s\) 是所选 admitted source-cell 上的 Lorentzian 几何读出；当完整 successor support 具有更大支撑时，完整支撑与所选几何胞分别保留为各自的可测对象。这样既保留了实际源支持，也使每个几何读出具有唯一的 Borel 定义。

### 6.6.2 M2 coframe 与连接数据

在 LC-02 regular Lorentzian carrier 上，\(e_s\) 由 \(c_s,r_s\) 的规范选择器构造，且 \(\det E_s=r_s>0\)。固定内部 orientation convention 后，dual-Plebánski field \(B_s\) 与 coframe 的关系由代数公式逐点确定。对于 affine-flat source cell，所诱导的 torsion-free connection 可取为相应平直连接；对一般状态依赖几何，连接与其正则性由相应 smooth first-order chart 上的 M6 构造继续给出。

### 6.6.3 R1 chart naturality 与 R3 state recomputation

R1 表示同一物理 source point 的 chart/frame 重表达。在 genuine overlap 上，source、owner、segment lineage 与 resolved typed record 被保持，几何场按 pullback 自然变换。R3 则表示真实 parent-to-child 更新：
\[
s'=\mathbb G(s,z),\qquad \Theta(s')=\Theta(\mathbb G(s,z)).
\]
因此 child 的 \(c_{s'},r_{s'}\)、metric 与 coframe 由同一 state-functional constructor 重新计算。两类箭头分别对应同源重表达与真实状态演化，不能互换。

### 6.6.4 M3 有限因果菱形

M3 的几何对象是由正则 event-germ、D15 interior affine segment anchor 与 D16 positive patch margin 确定的有限 causal diamond。时间宽度 \(T(s)\) 由固定有理枚举选择，完整闭菱形位于同一 source-native event chart；边界由两张 null sheets、两张 spacelike caps 与共同 \(S^2\) corner 组成。该构造同时给出局部几何有限性与后续 M5 characteristic data 的实际承载空间。

### 6.6.5 完整 source law 与 typed destinations

几何选择是完整 UGS source row 上的 Borel restriction/readout。原始 source measure、owner genealogy、history、mother kernel、denominator 与 RN/coarea provenance保持不变。physical、terminal、no-birth、unresolved、defective、restart-pending 与 geometry-unavailable destinations 均沿原始 typed transition row 保留；几何读出不改变其质量，也不将 typed history 人为改写为 Lorentzian boundary。

## 6.7 本章结论与下一章的输入

第六章建立的数学链条可概括为：

\[
\begin{aligned}
&\text{complete UGS state and one recursive kernel}\\
&\quad\Downarrow\\
&\text{actual source velocity support on the admitted regular cell}\\
&\quad\Downarrow\\
&\text{M1: source-generated Lorentzian cone and metric}\\
&\quad\Downarrow\\
&\text{M2: oriented coframe and fixed dual-simplicity field}\\
&\quad\Downarrow\\
&\text{M3: finite source-native causal-diamond boundary complex}.
\end{aligned}
\tag{6.110}
\]

这些不是三个互不相干的几何例子，而是同一完整 UGS 状态的三个连续派生层。M1 提供因果几何，M2 提供一阶 coframe 表示，M3 将其与同源 affine history 和 source-cell event chart 组合成有限边界对象。

因此，第七章 M4–M5 的输入已经明确：M4 只能在这里构造的两张截断 null sheets 上计算 optical geometry；M5 只能从这里已经确定的 null sheets、spacelike caps、corner 与同源 characteristic data 出发组织特征初值。不得另起一个外部 null cone 或用 GBC-1A 独立 Minkowski fixture 替代 UGS 的 M1–M3 source-native chain。

---

## 本章控制性仓库文献

以下文件构成本章的定义、证明和范围裁决来源。它们的数学内容由本章重新组织成连续论证；本章不取代这些原始证明记录。

### UGS 原始递归与 source law

1. UGS-I — Primitive Self-Observation and Global Endogenous Recursion  
   CCE test/Books/UGS-I_Primitive-Self-Observation_Global-Endogenous-Recursion.md
2. UGS-II — The Measure, History and Atlas Foundations of UGS  
   CCE test/Books/UGS-II_The_Measure_History_and_Atlas_Foundations_of_UGS.md
3. UGS-001D37 — Global Endogenous Self-Recursive Closure Theorem  
   CCE test/UGS-001D37_Global_Endogenous_Self_Recursive_Closure_Theorem_2026-11-28.md
4. A0–A8 — Canonical Axiom Statements and Proof Closure Record  
   CCE test/FINAL/A0-A8_Global_Axiom_Statements_and_Proof_Closure_2026-11-28.md

### UGS 几何 germ、patch 与 countable promotion

5. UGS-001D15 / PG-3C — Canonical Parent-Geometric Germ Extraction  
   CCE test/UGS-001D15_PG3C_Canonical_Parent_Geometric_Germ_Extraction_2026-11-27.md
6. UGS-001D16 / PG-3D — Germ-to-Patch Canonical Realization  
   CCE test/UGS-001D16_PG3D_Germ_to_Patch_Canonical_Realization_2026-11-27.md
7. UGS-SW7 — Finite-to-Infinite Targetwise Promotion  
   CCE test/FINAL/UGS-SW7_Finite_to_Infinite_Targetwise_Promotion_2026-11-28.md
8. UGS D32–D37 — Countable Borel master-state and recursive closure chain  
   CCE test/UGS-001D32_Countable_Borel_Master_State_Assembly_and_Projection_Natural_Recursive_Closure_2026-11-28.md  
   CCE test/UGS-001D37_Global_Endogenous_Self_Recursive_Closure_Theorem_2026-11-28.md

### M1–M3 直接控制性证明

9. GBC-U2-EB1A-1B — Positive-Mass Source Cell with an Exact Lorentzian Support Cone  
   CCE test/gravity/GBC-U2-EB1A-1B_Exact_Source_Support_Lorentzian_Cone_Positive_Mass_Cell_2026-11-28.md
10. GBC-U2-UGS-LC-01 — Source-Native Lorentzian Existence and Finite-to-Infinite Stability  
    CCE test/gravity/GBC-U2-UGS-LC-01_Source_Native_Lorentzian_Existence_and_Global_Stable_Cone_2026-11-29.md
11. GBC-U2-UGS-LC-02 — Canonical Geometric Output Map and Countable Cone Lift  
    CCE test/gravity/GBC-U2-UGS-LC-02_Canonical_Geometric_Output_and_Countable_Cone_Lift_2026-11-29.md
12. GRAVITY-005 — UGS-to-Gravity Hierarchy and M1 Global Closure  
    CCE test/gravity/GRAVITY-005_UGS_to_Gravity_Hierarchy_and_M1_Global_Closure_2026-11-29.md
13. GBC-U2-M2A — Source-Native Oriented Tetrad and Fixed Plebánski Simplicity Branch  
    CCE test/gravity/GBC-U2-M2A_Source_Native_Oriented_Tetrad_and_Plebanski_Branch_2026-11-29.md
14. GBC-U2-M3A — Source-Native Finite Causal Diamond  
    CCE test/gravity/GBC-U2-M3A_Source_Native_Finite_Causal_Diamond_2026-11-29.md
15. GBC-U2-M3B — Global Finite-to-Infinite Causal-Diamond Promotion  
    CCE test/gravity/GBC-U2-M3B_Global_Finite_to_Infinite_Causal_Diamond_Promotion_2026-11-29.md
16. GBC-U2-M2/M3 — Mathematical Audit and Controlling Status  
    CCE test/gravity/GBC-U2-M2-M3_Mathematical_Audit_and_Global_Status_2026-11-29.md
17. UGS-FGTM-01C — M1–M5 Geometric Interface Reuse and R1/R3 Transition Audit  
    CCE test/FINAL/UGS-FGTM-01C_M1-M5_Geometric_Interface_Reuse_and_R1_R3_Transition_Audit_2026-12-03.md
18. GBC-U2-EB1A-0 — UGS Endogenous Lorentzian Cone Rigidity (stronger whole-PSC cone problem)  
    CCE test/gravity/GBC-U2-EB1A-0_UGS_Endogenous_Lorentzian_Cone_Rigidity_2026-11-28.md



---

## 6.8 修订版本 1.2：M1–M3 原始接口全局闭合状态更新（2026-12-11）

> **控制性修订说明。** 本节为修订版本 1.2 的状态与结论补充。本文前文保留的 1.1 版推导、公式和历史状态记录不作删改；如前文出现早期 `PASS_SCOPED`、`PARTIAL` 或 `OPEN` 的过渡性表述，应以本节及 2026-12-11《M1–M12 原始定义全接口交叉闭合登记》为最终控制口径。

**定理 6.8（M1–M3 在各自原始几何载体上的全局闭合）。** 在本章已声明的 UGS-generated Lorentzian geometric carrier、LC-02 Lorentzian-admissible regular carrier 及 UGS-generated regular Lorentzian event-germ carrier 上，M1、M2、M3 均为 `GLOBAL_PASS`。

证明链不变且已完整：M1 由 A0 正质量 source-native velocity cell、D15 affine segment、实际 successor-kernel pushforward 与 LC-02 的 Borel geometry readout 得到 Lorentzian 方向锥、二次型及可数递归提升；M2 在同一 admissible carrier 上给出可逆定向 coframe、时间定向与固定 dual-Plebánski simplicity branch，并满足已验证的同源 R1 overlap 自然性；M3 由 D15/D16 的实际 segment、source-cell patch margin 和可数有理时间选择器构造完整包含于同一事件图表的有限因果菱形，随后由完整状态递归与 D32–D37/SW7 提升到声明的可数递归载体。

[
oxed{M1=M2=M3=\mathrm{GLOBAL\_PASS}}
]

**量词与范围保持。** 此处 GLOBAL 不表示 whole-PSC universal cone，不表示任意 typed residual 都具有光滑时空嵌入，也不把所有 restart/graft context 强行并入一个统一正则几何图册。完整物理与 typed-residual 目的地、原始分母、母核、owner genealogy、历史及 RN/coarea provenance 均原样保留。selected positive-mass source cell 的精确锥是已证明的非空见证，不冒充所有状态的统一速度支撑。

**控制性依据：** `GRAVITY-005_UGS_to_Gravity_Hierarchy_and_M1_Global_Closure_2026-11-29.md`；`GBC-U2-M2-M3_Mathematical_Audit_and_Global_Status_2026-11-29.md`；`GBC-U2-M1-M12-ORIGINAL-DEFINITION-CROSS-INTERFACE-GLOBAL-CLOSURE-REGISTER-2026-12-11.md`。
