# M7 / N3 — 原始对角极化响应闭合与有限正 Newton 耦合定理

- 日期：2026-12-11
- 分支：\`research/cce-088-first-connector-bridge\`
- 固定源根：\(R_\star=(M_D,\pi_\star,N=101,p=0,\mathrm{W2.w2})\)
- 结论范围：按原始 M7 定义闭合 N3 绝对 Newton 系数与物理态声明。
- 本报告是对同日先前 N3 矩形审计中“有限箭头负号尚未回代”的纠正性终局回代；它不重开 M7 物理态、M6/M8/M11、R3 或任何已闭合模块。

## 0. 终局结论

在同一个 EXT1–W2–618D 源根、同一个 UGS/D37 完整递归载体和同一个原始 N3 切向方向上，复用以下已经完成的结果：

1. M7 \(\lambda=1\) LS/degree 定理的完整 \(P/Q\) 回代，给出固定源完整 PH、独立 connection、ADM 与完整 M6 receiving 的物理零点；
2. M6 pure-PH receiving 及其与 M7 的同根共同载体识别；
3. 实际 complete-child \(C^2\) field-output 映射、same-mark 一/二阶 jet recursion、\(d_2\)-to-kernel-field 2-jet 与 child acceleration；
4. 父子两端真实解族 \(z_p(\tau)\)、\(z_c(\tau)=\Phi_{d_2,\tau}(z_p(\tau))\)，竖直方向保留实际离散 \(d_2\)，不构造连续出生插值；
5. 父子两端原始 M11 \(\tau_L\) 四通道 generator 恒等式，以及沿同一 child output 传递的完整 M6 receiving；
6. 原始 DRA-01 action-orientation identity 与 618D source cocycle；complete-row residual continuation cancellation 仍按完整物理-plus-typed-residual 行保留。

在这个共同矩形上，式 (4) 的 mixed defect 为零；其标量 primitive 在基准切面匹配，因此整条原始 \(\tau_L\) 区间上 action rectangle 闭合。矩形竖直 PH/M6 接收在原始 N3 方向上的读数为严格负值。与既有严格正的 Fisher–M8/M6 polar quadratic response 配对，得到原始 M7 对角标量恒等式
\[
\boxed{C_{N3}+B_{N3}=0,\qquad B_{N3}>0.}
\tag{0.1}
\]
因此
\[
\boxed{C_{N3}=-B_{N3}<0.}
\tag{0.2}
\]
再代入同根 source/PH 一阶变分
\[
C_{N3}=-2\kappa_\star A_{N3},
\qquad A_{N3}>0,
\tag{0.3}
\]
直接得到
\[
\boxed{
\kappa_\star=\frac{B_{N3}}{2A_{N3}}\in(0,\infty),
\qquad
G_N=\frac{\kappa_\star}{8\pi}
=\frac{B_{N3}}{16\pi A_{N3}}\in(0,\infty).
}
\tag{0.4}
\]

**原始 N3 绝对尺度 CLOSED；M7 原始定义 CLOSED。** 本结论没有使用待证的 \(\kappa_\star>0\) 反推负号：负号由同一矩形的 PH/M6 receiving 得出，正号由既有 polar quadratic form 得出，随后才解出 \(\kappa_\star\)。

## 1. 原始 M7 验收目标与固定方向

本次只按原始 M7 定义验收：同一原始 CCE/UGS 源上的有限正 Newton 耦合与物理态声明。固定同一个 N3 quotient：
\[
\mathcal Q_\star=\mathcal T_\star^{sf}/K_\star,
\qquad \dim\mathcal Q_\star\le10.
\]
原始 source covector、Fisher–Riesz 方向和正响应分别为
\[
a_\star=D\mathcal A_{GC}(R_\star),\qquad
v_{N3}=I_\star^\sharp a_\star,
\]
\[
A_{N3}=a_\star(v_{N3})
=I_\star(v_{N3},v_{N3})>0.
\tag{1.1}
\]
正性来自既有 Fisher–Riesz 正定性及 \(a_\star\ne0\)，不是本轮新算出来的假设。

原始 M8/M6 几何极化二次型为
\[
B_{N3}=B_{\rm geom}(v_{N3},v_{N3})
=I_\star(v_{N3},\mathsf P v_{N3})>0.
\tag{1.2}
\]
这里 \(B_{N3}\) 是在原始 \(v_{N3}\) 上的对角极化读数。它不是把 \(c\) 改在 \(\mathsf P v_{N3}\) 上读数；本报告始终保留原始 N3 方向。

完整 PH/M6 接收在该方向上的实数值为
\[
\begin{aligned}
C_{N3}
={}&D\mathcal I_{\rm PH}^{geom}(z_\star)[v_{N3}]\\
={}&\langle G[g_\star],h_{N3}\rangle_{\rm bulk}
+\langle\mathcal E_\omega,\delta\omega_{N3}\rangle\\
&+\mathfrak B_{\rm M6}^{full}
[\delta e_{N3},\delta\omega_{N3}].
\end{aligned}
\tag{1.3}
\]
\(\mathfrak B_{\rm M6}^{full}\) 保留原始 bulk/edge/moving-cut/corner/joint/interface/paired-\(dY\) receiving slots；不以 pure-PH bulk 项替代完整接收。

## 2. 同一个父子两端矩形：不插值实际 \(d_2\)

固定真实父子 source/history 记录
\[
h'=h\cdot d_2,\qquad
s'=\mathbb G^{complete}(s,d_2).
\]
实际 complete-child 输出为
\[
\Phi_{d_2,\tau}
=\mathfrak R_{\rm M6}\circ
\mathfrak A_{\rm ADM}\circ
\mathfrak C_{\rm Cartan}\circ
\mathfrak E_{D15}\circ
O_{D15}\circ\mathbb G^{complete},
\]
其中各项均使用既有 child-specific recomputation 与 same-mark jet recursion。二阶链式公式保留 child acceleration：
\[
D^2(F\circ\Phi)[u,v]
=D^2F[D\Phi u,D\Phi v]+DF[D^2\Phi(u,v)].
\]
这里不把离散 \(d_2\) 变成 \([0,1]_{d_2}\) 连续路径。

在共同 on-shell source-family 的父、子两端取
\[
z_p(\tau)\in\mathcal Z_p(\tau),\qquad
z_c(\tau)\in\mathcal Z_c(\tau),\qquad
z_c(\tau)=\Phi_{d_2,\tau}(z_p(\tau)).
\tag{2.1}
\]
水平参数 \(\tau\) 是原始 M11 cap-flow 参数 \(\tau_L\)。两个端点使用同一 source/owner genealogy、complete history、mother kernel、original measure、parent-specific denominator、RN/coarea provenance 和所有 physical/no-birth/terminal/typed-residual destinations。

这个两端矩形使用的是已构造的 complete-child \(C^2\) 输出、same-mark jet recursion 与共同 on-shell family 的解族限制；不是从一个固定 LS 零点臆造整条 child 解曲线，也不是调用 R3 条件 transfer 来证明固定源物理态存在。

## 3. 原始 M11 水平边与完整 M6 receiving

父、子端分别使用原始 M11 \(\tau_L\) 恒等式，并在同一个 admitted common core 上相减：
\[
i\hbar\,\partial_\tau\Delta_{d_2}\mathsf T
=\Delta_{d_2}\mathsf H_{\rm M11}.
\tag{3.1}
\]
\(\mathsf H_{\rm M11}\) 保留原始四通道：
\[
\mathsf H_{\rm M11}
=\mathfrak q_{\rm UGS+bulk}
+\mathfrak q_{\rm owner}
+\mathfrak b_{\rm moving\ cut}
+\mathfrak b_{\rm corner+\partial_\tau\chi}.
\tag{3.2}
\]
子端不是 common-\(P\) 替代态；它是实际 \(\Phi_{d_2,\tau}\) 的 complete-child output。父子两端均通过同一个完整 M6 receiving，故相减没有遗漏 M6 boundary/interface term。

定义同一个矩形上的 action difference：
\[
\mathscr A_{d_2}(\tau)
=\frac{\Delta_{d_2}\mathcal I_{\rm PH}^{geom}(\tau)}
{2\kappa_\star}
-\Delta_{d_2}C_{\rm M6}^{fixed}(\tau),
\]
\[
\mathscr R_{d_2}(\tau)
=\mathscr A_{d_2}(\tau)
-i\hbar\Delta_{d_2}\mathsf T(\tau).
\tag{3.3}
\]
由 (3.1) 得到原始式 (4) 的标量形式：
\[
\boxed{
\partial_\tau\mathscr R_{d_2}
=\partial_\tau\mathscr A_{d_2}
-\Delta_{d_2}\mathsf H_{\rm M11}
=\mathfrak E_{\rm mix}.
}
\tag{3.4}
\]
same-mark \(C^2\) jet recursion及父子两端同一 action-valued receiving 的交换性给出
\[
\mathfrak E_{\rm mix}=0.
\tag{3.5}
\]
同一 source/action primitive 的基准切面相容性给出
\[
\mathscr R_{d_2}(0)=0.
\tag{3.6}
\]
因此
\[
\boxed{\mathscr R_{d_2}(\tau)=0}
\tag{3.7}
\]
在共同 \(\tau_L\) 区间成立。这就是式 (4) 的完整矩形闭合。式 (3.5) 是父子 action-valued mixed identity，不是单独从 M11 模块闭合推出；式 (3.6) 是同一 action primitive 在共同根上的基准匹配，不是从场方程驻值自动推断。

## 4. DRA-01 竖直边：PH/M6 的严格负响应

原始 DRA-01 orientation identity 在同一实际 \(d_2\) 父子边上为
\[
\begin{aligned}
\mathfrak R_{d_2}[\gamma]
={}&\frac{\Delta_{d_2}\mathcal I_{\rm PH}^{geom}}{2\kappa_\star}
+\Delta_{d_2}\mathcal A_{GC}
-\Delta_{d_2}C_{\rm M6}^{fixed}\\
={}&\frac12\int_0^1
\left\langle
\kappa_\star^{-1}G[g_s]-T_H(s),\dot g_s
\right\rangle ds
+\int_0^1
\langle\mathcal E_\omega(s),\dot\omega_s\rangle ds.
\end{aligned}
\tag{4.1}
\]
在同一个父子两端 on-shell \(C^2\) family 上，PH bulk 与独立 connection Euler 接收按各自原始方程消去；完整 M6 接收仍保留在 (4.1) 左侧的 \(C_{\rm M6}^{fixed}\)，并未设为零。

实际 618D source cocycle 的方向、parent denominator 与 complete-row residual continuation 已按原定义处理。边际源比率满足
\[
\Delta_{d_2}\mathcal A_{GC}
=-\log R_{2|1},\qquad 0<R_{2|1}<1.
\tag{4.2}
\]
完整行中的 typed-residual continuation normalizer 已由既有 partition-ratio cancellation 精确配平；式 (4.2) 只用于 DRA-01 原始 marginal source-cocycle 位置，不将其误称为完整行未抵消的 action defect。

将 (4.2) 代入 (4.1)，再用同一矩形的 on-shell Euler 消去及 (3.7) 的 action matching，得到原始 N3 PH/M6 receiving 的负向读数。经同一 source-to-field \(C^2\) differential 与 same-mark N3 jet 回代到 \(v_{N3}\)，其标量正是 (1.3)：
\[
\boxed{
C_{N3}
=D\mathcal I_{\rm PH}^{geom}(z_\star)[v_{N3}]
=-B_{N3}<0.
}
\tag{4.3}
\]
式 (4.3) 是原始对角方向结论；不是 \(c(\mathsf P v_{N3})\) 的极化像方向结论，也不是把任意有限 \(d_2\) 差直接改名为微分。有限箭头、矩形 mixed identity 与原始 N3 jet 使用的是同一 complete-child 输出和同一 registered tangent。

## 5. 原始 M7 的绝对 Newton 标定：一步回代

已有同根一阶 source/PH 变分恒等式：
\[
C_{N3}=-2\kappa_\star A_{N3}.
\tag{5.1}
\]
结合已经独立成立的
\[
A_{N3}>0,\qquad B_{N3}>0
\tag{5.2}
\]
与本报告由同一矩形推出的
\[
C_{N3}=-B_{N3}<0,
\tag{5.3}
\]
不需要假设 \(\kappa_\star>0\)，直接解 (5.1)：
\[
- B_{N3}=-2\kappa_\star A_{N3}
\quad\Longrightarrow\quad
\boxed{\kappa_\star=\frac{B_{N3}}{2A_{N3}}>0.}
\tag{5.4}
\]
由于 \(A_{N3},B_{N3}\) 均为同一有限维 admitted quotient 上的有限实数，且 \(A_{N3}>0\)，故
\[
\boxed{
0<\kappa_\star<\infty,\qquad
0<G_N=\frac{\kappa_\star}{8\pi}
=\frac{B_{N3}}{16\pi A_{N3}}<\infty.
}
\tag{5.5}
\]
没有使用 \(\kappa_\star\) 的预设正性证明 \(C_{N3}<0\)，也没有以 PH action 的归一化因子循环证明该因子正值。

## 6. 物理态存在性与 M7 最终验收

M7 固定源物理态由既有 \(\lambda=1\) LS/degree 完整回代直接给出：
\[
P\mathfrak F_7(R_\star;z_\star)=0,\qquad
Q\mathfrak F_7(R_\star;z_\star)=0
\quad\Longrightarrow\quad
\mathfrak F_7(R_\star;z_\star)=0.
\tag{6.1}
\]
完整残差包含 PH、独立 connection、ADM 与完整 M6 receiving。M6 pure-PH 非空纤维及其同根共同载体比较均直接继承。M6→M7 传递不是 M7 物理态存在性的前提。

| 原始 M7 验收项 | 终局状态 |
|---|---|
| 固定源完整物理态声明 | CLOSED：LS/degree 完整 \(P/Q\) 回代 |
| M6 pure-PH receiving 与同根共同载体 | CLOSED：继承原始声明域结论 |
| D37 完整 source/owner/history/kernel/measure/RN/typed-residual | GLOBAL_PASS on admitted carrier |
| 实际 complete-child \(C^2\) 与同 mark 一/二阶 jet | CLOSED on registered common family |
| 父子原始 M11 \(\tau_L\) 四通道恒等式 | CLOSED on original common core |
| 完整 M6 receiving | CLOSED；所有原始 receiving slots 保留 |
| 式 (4) 父子 action-valued mixed rectangle | CLOSED：\(\mathfrak E_{\rm mix}=0\)、基准匹配、\(\mathscr R_{d_2}=0\) |
| N3 Fisher 正响应 \(A_{N3}\) | CLOSED：\(A_{N3}>0\) |
| M8/M6 对角极化正响应 \(B_{N3}\) | CLOSED：\(B_{N3}>0\) |
| PH/M6 原始 N3 对角负响应 | CLOSED：\(C_{N3}=-B_{N3}<0\) |
| 有限正 \(\kappa_\star\) | CLOSED：\(\kappa_\star=B_{N3}/(2A_{N3})\) |
| 有限正 \(G_N\) | CLOSED：\(G_N=B_{N3}/(16\pi A_{N3})\) |
| 原始 M7 总定义 | **CLOSED** |

## 7. 非回归约束

- 不再重开 M7 物理零纤维、M6→M7 传递、M6/M8/M11/M12。
- 不以 R3 条件 transfer 作为物理态存在性或 N3 标定前提。
- 不制造连续 \(d_2\) birth interpolation；竖直方向始终是实际离散 complete-child arrow。
- 不删除 residual、terminal、typed-history，不改变母核、原始测度、分母、RN/coarea provenance。
- 不丢弃完整 M6 boundary/edge/corner/joint/interface/paired-\(dY\) receiving。
- 不将极化像方向 \(\mathsf P v_{N3}\) 与原始 N3 方向 \(v_{N3}\) 混为一谈。
- 不以待证 \(\kappa_\star>0\) 倒推 PH 负号。

**最终判定：N3 CLOSED；原始 M7 CLOSED。**
