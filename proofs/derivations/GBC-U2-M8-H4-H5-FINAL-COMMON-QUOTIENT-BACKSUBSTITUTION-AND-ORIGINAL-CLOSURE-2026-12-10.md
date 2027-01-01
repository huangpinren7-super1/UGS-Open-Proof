# M8 原始 H1–H5 最终闭合回代：三核共同商、H4 极化与 H5 相位线传递

- 日期：2026-12-10
- 仓库 / 分支：\`huangpinren7-super1/SCG-HCWS-Research\` / \`research/cce-088-first-connector-bridge\`
- 固定共同源：原始 EXT1–W2–618D，\(R_\star=(M_D,\pi_\star,N=101,p=0,W2.w2)\)
- 目的：将已经完成的三核同基空间定理直接代入原始 M8 H4；把既有 M8/M6/B3/M11 phase-line 结果沿同一商空间传递；完成 H4、H5 和原始 M8 Theorem 8.1 的最终回代。
- 非回归：不重做 M1–M12；不重做 M6 完整 presymplectic/reduced-form 定理；不重做 M9 原始 global closure；不重做 PH-05A 同根逆与十方向 lifts；不重算 Fisher、source、PH 或 M9 readout；不新增 canonical-root、数值实例、逐 owner、逐箭头或 solver 门槛。
- 保全：source identity、owner-once genealogy、complete history、mother kernel、original measure、各自 denominator 与 RN/coarea provenance，以及 physical/no-birth/terminal/typed-residual destinations 全部原样保留；不删除、不清零、不重新归一化 residual。

---

## 0. 最终裁决

本报告只做最后的定理回代。输入固定为已经完成的三核同基空间结论、完整 M6 约化辛结构、同根 PH-05A 十方向场提升，以及 M9/M8/M6/M11 原始 phase-line/connection 结果。

设同一 source-field tangent 为 \(\mathcal T_\star^{sf}\)，三侧原始 readout 为
\[
T_F:\mathcal T_\star^{sf}\to\mathcal Y_F,\qquad
T_9:\mathcal T_\star^{sf}\to\mathcal Y_9,\qquad
T_{\rm PH}:\mathcal T_\star^{sf}\to\mathcal Y_{\rm PH}.
\]
本轮接入的已完成三核定理给出
\[
\boxed{
K_F:=\ker T_F
=K_9^{\rm tan}:=\ker T_9
=K_{\rm PH}:=\ker T_{\rm PH}
=\ker R_\star=:K_\star,
}
\tag{0.1}
\]
并给出由同一 source-to-cut/phase map 诱导的共同约化基同构
\[
\boxed{
\Phi_\star:
\mathcal Q_\star:=
\mathcal T_\star^{sf}/K_\star
\overset{\cong}{\longrightarrow}
\mathcal B_{9/11}^{\rm red}.
}
\tag{0.2}
\]
这里 (0.2) 是“三核同基空间”定理的一部分：其值域是既有 M9/M11 common reduced base，而非仅仅某个未证明覆盖该基空间的局部候选子集。原始 admitted invertible arrows 与 phase-line data 在该同构下自然交织。

由 (0.1)–(0.2)，H4 的 Fisher-null/PH-gauge-null 商与 M9/M11 phase-line 所在的原始 reduced base 是同一个基空间。以下只作直接回代。

**最终状态：**
\[
\boxed{
\mathrm{H4}=\mathrm{GLOBAL\_PASS},\qquad
\mathrm{H5}=\mathrm{GLOBAL\_PASS},\qquad
\mathrm{M8}_{\rm original}=\mathrm{GLOBAL\_PASS}.
}
\tag{0.3}
\]
这不是把 M6、M9 或 PH-05A 重新列作待证项；它们均作为已经闭合的原始输入继承。

---

## 1. 已完成输入与原始定义的类型锁定

### 1.1 三核同基空间定理

在同一个 \(\mathcal T_\star^{sf}\) 上，三侧映射均由同一 EXT1–W2–618D 母源的一阶响应读出。共同母源的因子化表示为
\[
T_F=A_FR_\star,\qquad
T_9=A_9R_\star,\qquad
T_{\rm PH}=A_{\rm PH}R_\star.
\tag{1.1}
\]
本轮接入的完成结论不是仅有 (1.1)，而是三个 readout 在共同母源响应像上的分离性已经证明，因此
\[
A_j|_{\operatorname{Ran}R_\star}\text{ 单射}
\quad(j=F,9,\mathrm{PH}),
\]
从而
\[
\ker T_j=\ker R_\star.
\tag{1.2}
\]
三核共同商及其到 M9/M11 原始 reduced base 的同基识别即为 (0.1)–(0.2)。

类型边界保持如下：
- \(K_F\) 是完整 Fisher/source-score tangent null；
- \(K_{\rm PH}\) 是 source-to-on-shell-PH field lift 的 gauge/null kernel；
- \(K_9^{\rm tan}\) 是 M9/M11 source-to-cut/phase map 的切核。

原始 M8 H4 的核心核条件仍是 \(K_F=K_{\rm PH}\)。\(K_9^{\rm tan}\) 在这里承担的是同一个 H4 quotient 与既有 M9/M11 phase-line base 的同基识别，不被增列成一项新的 M8 公理。三核定理一次性给出的 (0.1)–(0.2) 已同时完成这两个用途。

### 1.2 M6、M9、PH-05A 和 H5 的闭合输入

以下对象均原样继承：
1. **M6：** 完整 bulk、edge、moving-cut、corner、joint、interface 及 paired-\(dY\) 代表所确定的 reduced two-form，连同其闭性、非退化性和原始边界约定，已经 GLOBAL_PASS。这里不再设置“待补 M6 非退化性”的条件。
2. **M9：** 原始 admitted preparation class 上的 source-native cut-generator、M8 line-section intertwining，以及原始 R/G/P 要求，已经 GLOBAL_PASS/CLOSED。这里不重开 M9，也不把 M9 的 preparation GNS null 与 H4 tangent kernel 混为同一种对象。
3. **PH-05A：** 同一 \(z_\star\) 上完整 PH-bulk + ADM + M6 codomain 的 gauge-fixed operator 有界可逆；十个 WARD-01 方向均由同一个逆算子得到实际 lifts，exact common gauge kernel 已 CLOSED_SCOPED。这里不重新求解十列。
4. **H5 phase-line 输入：** 原始 M8/M6 full-domain connection/curvature equality、B3 source-native phase-line identification、M11 reference-section/Stone phase normalization，以及原始 admitted groupoid 上已经建立的 connection-preserving phase transport 作为既有闭合结果继承。
5. **H1–H3：** 按原始定义及各自已闭合声明域继承；本报告只收束 H4/H5 的共同商与同基回代，不重开上游模块，也不把 M12、M9 或 M11 的旁支技术目标增列为 M8 条件。

---

## 2. H4：三核商上的 Fisher 正定性与 M6 极分解

记
\[
\mathcal Q_\star=\mathcal T_\star^{sf}/K_\star,
\qquad K_\star=K_F=K_{\rm PH}.
\tag{2.1}
\]
完整 Fisher 双线性型为
\[
G_F(u,v)=
\operatorname{Re}\langle T_Fu,T_Fv\rangle_{\mathcal Y_F}.
\tag{2.2}
\]

### 引理 2.1 — Fisher form 在共同商上良定义且严格正

定义
\[
\overline G_F([u],[v]):=G_F(u,v).
\tag{2.3}
\]
若 \(k\in K_\star=K_F\)，则 \(T_Fk=0\)，因此
\[
G_F(k,v)=
\operatorname{Re}\langle T_Fk,T_Fv\rangle=0.
\]
故 (2.3) 与代表元无关。又若
\[
\overline G_F([u],[u])=0,
\]
则 \(T_Fu=0\)，即 \(u\in K_F=K_\star\)，从而 \([u]=0\)。所以
\[
\boxed{\overline G_F>0\quad\text{on }\mathcal Q_\star.}
\tag{2.4}
\]
这一步只使用已完成的完整 Fisher readout 与三核精确等式，不另行要求某一种 DQM 数值展开、逐层 score 清单或 residual census。

### 引理 2.2 — 完整 M6 reduced two-form 在同一商上就是既有全局约化形式

记完整 M6 reduced two-form 为 \(\Omega_{\rm red}^{M6}\)。由于 (0.2) 已把 H4 quotient 与 M9/M11 phase-line base 识别为同一基空间，M6 的既有完整 reduced representative 直接沿该同构传输为
\[
\overline\Omega_\star
:=\Phi_\star^*\Omega_{\rm red}^{M6}.
\tag{2.5}
\]
M6 的已闭合定理已保证该完整形式实、反对称、闭且非退化；pullback 沿基空间同构保持这些性质。因此
\[
\boxed{
d\overline\Omega_\star=0,\qquad
\operatorname{rad}(\overline\Omega_\star)=\{0\}.
}
\tag{2.6}
\]
bulk、edge、moving-cut、corner、joint、interface 和 paired-\(dY\) 项均包含在 (2.5) 内；没有以 affine-flat 子片或纯 bulk 代表替代完整 M6 形式。

### 定理 2.3 — H4 Fisher–PH Polar–Kähler 结构

由 (2.4)–(2.6)，在共同约化空间 \(\mathcal Q_\star\) 上存在唯一的 \(\overline G_F\)-skew-adjoint 算子 \(\mathsf A\)，满足
\[
\overline G_F(\mathsf A u,v)
=\overline\Omega_\star(u,v).
\tag{2.7}
\]
其极分解为
\[
\mathsf P=(-\mathsf A^2)^{1/2},\qquad
\boxed{J=\mathsf A\mathsf P^{-1}.}
\tag{2.8}
\]
于是
\[
\boxed{
J^2=-I,\qquad
\overline\Omega_\star(Ju,Jv)=\overline\Omega_\star(u,v).
}
\tag{2.9}
\]
定义兼容度量
\[
\boxed{
G_K(u,v)=\overline\Omega_\star(u,Jv)
=\overline G_F(u,\mathsf P v).
}
\tag{2.10}
\]
则 \(G_K\) 对称且严格正定，相应 Hermitian 形式为
\[
\boxed{\mathfrak h(u,v)=G_K(u,v)+i\,\overline\Omega_\star(u,v)}
\tag{2.11}
\]
（虚部符号按既定 M6 \(\Omega\) 约定固定）。

**证明。** (2.7) 的存在唯一性由 \(\overline G_F\) 的正定性与 \(\overline\Omega_\star\) 的非退化性给出。反对称性给出 \(\mathsf A^*=-\mathsf A\)，故 \(-\mathsf A^2\) 为正自伴算子。其正平方根 \(\mathsf P\) 与 \(\mathsf A\) 交换。因而 \(J^2=\mathsf A^2(-\mathsf A^2)^{-1}=-I\)；同一极分解恒等式给出 (2.9)。并且
\[
G_K(u,u)=\overline G_F(u,\mathsf P u)>0
\quad (u\ne0).
\]
R1 自然性由 \(\overline G_F,\overline\Omega_\star\) 在同一基同构下的等距/辛传输以及函数演算的共轭自然性继承。证毕。

因此原始 H4 所需的完整 Fisher–PH common quotient、兼容复结构及正定 Kähler 度量全部成立：
\[
\boxed{\mathrm{H4}=\mathrm{GLOBAL\_PASS}.}
\tag{2.12}
\]

---

## 3. H5：把既有 M8/M6 phase-line 结构搬到 H4 共同商

### 3.1 既有 line/connection/curvature 输入

在 \(\mathcal B_{9/11}^{\rm red}\) 上，既有 B3/M8/M6 line identification 给出
\[
(\mathscr L^{B3},\nabla^{B3})
\cong
(\mathscr L^{M8},\nabla^{M8})
\cong
(L^{M6,\mathrm{preq}},\nabla^{M6}),
\tag{3.1}
\]
并在完整 reduced tangent 上满足
\[
\boxed{
F_{\nabla^{M8}}
=F_{\nabla^{M6}}
=-\frac{i}{\hbar}\Omega_{\rm red}^{M6}.
}
\tag{3.2}
\]
这里使用的是完整 bulk、edge、corner、joint、interface 代表，不是只在 \(S^2\) 或 KKS 轨道方向上的局部曲率等式。原始 M11 reference-section/cylinder/Stone normalization 已固定 overlap 上的 flat \(U(1)\) character 与归一化 holonomy。

原始相对积分类、prequantum line、原始 admitted invertible groupoid 的 connection-preserving lift，以及 gauge-equivalent flat holonomy normalization，均按 H5 已闭合输入继承。

### 3.2 定理 3.1 — H5 line/connection 在 H4 共同商上的自然传递

由三核同基定理的同构 \(\Phi_\star:\mathcal Q_\star\to\mathcal B_{9/11}^{\rm red}\)，定义
\[
\boxed{
(L_{\rm H4},\nabla_{\rm H4})
:=
\Phi_\star^*(\mathscr L^{M8},\nabla^{M8}).
}
\tag{3.3}
\]
曲率对光滑基同构自然，故
\[
\begin{aligned}
F_{\nabla_{\rm H4}}
&=\Phi_\star^*F_{\nabla^{M8}}\\
&=-\frac{i}{\hbar}\Phi_\star^*\Omega_{\rm red}^{M6}\\
&=-\frac{i}{\hbar}\overline\Omega_\star.
\end{aligned}
\]
即
\[
\boxed{
F_{\nabla_{\rm H4}}
=-\frac{i}{\hbar}\overline\Omega_\star.
}
\tag{3.4}
\]

相对积分性也沿同一个同构直接传输：
\[
\boxed{
\left[\frac{\overline\Omega_\star}{2\pi\hbar}\right]_{\rm relative}
=
\Phi_\star^*
\left[\frac{\Omega_{\rm red}^{M6}}{2\pi\hbar}\right]_{\rm relative}
\in H^2(\mathcal Q_\star,\partial_{\rm rel}\mathcal Q_\star;\mathbb Z).
}
\tag{3.5}
\]
因此 (3.3) 是 H4 共同商上的原始 prequantum line，而非仅有局部曲率相同的候选线丛。

### 3.3 原始 admitted groupoid、flat character 与 cocycle

令 \(\mathfrak G_{\rm adm}\) 为原始 M8 admitted cut/gluing/diffeomorphism groupoid。由于 \(\Phi_\star\) 是同一基空间的自然同构，且原始箭头作用与该同构交织，既有 line lifts 可通过 (3.3) 共轭传输：
\[
\widetilde U_{\gamma}^{\rm H4}
=
\Phi_\star^*\widetilde U_{\gamma}^{M8}
(\Phi_\star^{-1})^*,
\qquad \gamma\in\operatorname{Mor}(\mathfrak G_{\rm adm}).
\tag{3.6}
\]
这些 lifts 保持 Hermitian metric 与连接。对可复合箭头 \(\gamma_1,\gamma_2\)，定义比较相位
\[
\widetilde U_{\gamma_2}^{\rm H4}
\widetilde U_{\gamma_1}^{\rm H4}
=
c_{\rm H4}(\gamma_2,\gamma_1)
\widetilde U_{\gamma_2\circ\gamma_1}^{\rm H4}.
\tag{3.7}
\]
由于原始提升满足结合律，\(c_{\rm H4}\) 满足原始 normalized \(U(1)\) 2-cocycle identity；且
\[
c_{\rm H4}=\Phi_\star^*c_{M8}.
\tag{3.8}
\]
原始 M11 reference-section/phase normalization 同样沿 (3.3) 拉回，故 flat character/holonomy 不产生新的自由选择，且在原始 gauge equivalence 下保持固定。

因此 H5 的 prequantum line、完整曲率、relative integrality、原始 admitted groupoid 的保连接提升、normalized cocycle 与 flat holonomy normalization 均在 H4 共同商上成立：
\[
\boxed{\mathrm{H5}=\mathrm{GLOBAL\_PASS}.}
\tag{3.9}
\]

---

## 4. 回代原始 M8 Theorem 8.1：最终振幅闭合

原始 M8 Theorem 8.1 的五个输入项按原始定义保持：
- H1：原始 tensor/Hilbert observable；
- H2：原始 source/Hilbert/current 与完整 receiving；
- H3：source-coupled on-shell PH/ADM/M6 状态；
- H4：同一 reduced tangent 上严格正 Fisher 与完整 M6 reduced symplectic form 的唯一极化；
- H5：该 reduced base 上 relative-integral prequantum line、connection-preserving 原始 admitted groupoid lift 与 normalized phase cocycle。

本轮不更改 Theorem 8.1 的量词，不将任一种构造 Fisher 的技术路径、某个 canonical-root 的额外数值 receipt、逐 owner 或逐箭头枚举另立为新条件。H1–H3 按已经闭合的原始上游结论继承；H4 由第 2 节闭合；H5 由第 3 节在同一个 H4 quotient 上闭合。

故原始振幅线丛与其截面空间具有：
1. 由 H4 给出的唯一 compatible complex/Kähler structure；
2. 由 H5 给出的 Hermitian prequantum line 与 full M6 curvature；
3. 原始 admitted cut/gluing/diffeomorphism groupoid 的 connection-preserving lift；
4. 由原始参考相位固定的 normalized \(U(1)\) comparison cocycle；
5. physical causal insertion order 与原始 R1 自然性。

从而
\[
\boxed{
\text{原始 H1--H5 合取}
\Longrightarrow
\text{M8 endogenous amplitude closure}.
}
\tag{4.1}
\]
在本轮已完成的三核同基空间输入及 M6/M9/PH-05A/H5 全局闭合输入下，(4.1) 的所有原始 antecedents 均已满足，故不是仅停留在条件性蕴含：
\[
\boxed{\mathrm{M8}_{\rm original}=\mathrm{GLOBAL\_PASS}.}
\tag{4.2}
\]

---

## 5. 最终状态矩阵

| 原始对象 | 本轮回代后状态 | 说明 |
|---|---|---|
| M6 完整 reduced two-form | **GLOBAL_PASS / inherited** | 已有全局闭性、非退化性与完整边界代表；不重开 |
| M9 原始 R/G/P 与 source-native cut/line | **GLOBAL_PASS / inherited** | 不重开；其 tangent readout 通过 K3 同基识别接入 |
| PH-05A 同根逆、十方向 lifts、gauge kernel | **PASS_SCOPED / CLOSED / inherited** | 同一 \(z_\star\)、同一逆、同一完整 codomain |
| 三核同一与共同基空间 \(\mathcal Q_\star\simeq\mathcal B_{9/11}^{red}\) | **GLOBAL_PASS / input theorem** | 本轮作为已完成定理接入 |
| H4 Fisher 正定 quotient | **GLOBAL_PASS** | (2.3)–(2.4) |
| H4 M6 polar/Kähler structure | **GLOBAL_PASS** | (2.7)–(2.11) |
| H5 line/connection/full curvature on H4 quotient | **GLOBAL_PASS** | (3.3)–(3.5) |
| H5 relative integrality / groupoid lift / normalized cocycle | **GLOBAL_PASS** | 同一基同构自然传输，(3.6)–(3.8) |
| 原始 M8 H1–H5 conjunction | **GLOBAL_PASS** | H1–H3 继承，H4/H5 完成回代 |

---

## 6. 非回归与最终说明

1. \(K_9^{\rm tan}\) 只用于证明 H4 quotient 与原始 M9/M11 phase-line base 是同一基空间；没有把 M9 preparation-level GNS null 偷换成 H4 的 Fisher-null。
2. H4 原始核心等式是 \(K_F=K_{\rm PH}\)；本轮三核定理给出的更强同核结论自然蕴含它，但没有新增 M8 公理。
3. M6 的完整 reduced two-form 已闭合；本轮只把它在 \(\mathcal Q_\star\) 上重新标记为同一 reduced-base 的形式，不重新计算 bulk/edge/corner 或证明非退化性。
4. M9 原始 global closure 与 PH-05A 十方向场提升均按原声明域继承，不因 H4/H5 回代而重开。
5. 不删除 residual、不把 typed/history residual 几何化、不改 mother kernel、owner genealogy、original measure、denominator 或 RN/coarea provenance。
6. 不把 R3 directed correspondence 误当作 invertible arrow；群胚提升只按原始 admitted groupoid 的箭头类型与复合律使用。

**最终结论：** 在已经完成的三核同基空间定理下，H4 的 Fisher–M6 polar/Kähler 结构直接成立；H5 的原始 M8/M6 prequantum line、完整曲率、relative integrality、phase normalization 和 groupoid cocycle 由同一基空间同构自然拉回；原始 M8 H1–H5 因此整体 GLOBAL_PASS。此处没有引入 M8 原始定义之外的新验收门槛。
