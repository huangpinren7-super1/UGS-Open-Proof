# M12 — A12 原始 cut-core 组合、迹谱定理与不可由 M9/M11 单独推出的反例

> **最终状态对齐（2026-12-12；控制依据：** `CCE test/FINAL/GBC-U2-M1-M12-ORIGINAL-DEFINITION-CROSS-INTERFACE-GLOBAL-CLOSURE-REGISTER-2026-12-11.md` **及 M12 Stage I–III 最终回代**）：
>
> **M1–M12 已全局闭合、条件定理已正式证明成立。** M12 原始 LQ-5 接口为 **GLOBAL_PASS**。
>
> **过时结论、废弃：** 本文第 160 行将 M12 原始 LQ-5 aggregate 判为 PARTIAL/OPEN 的阶段性结论，已由 2026-12-10 Stage I + II + III 最终同载体回代及 2026-12-11 控制性总登记取代。M12 原始 LQ-5 现为 GLOBAL_PASS；全文局部谱投影/迹域分析保留为历史证明路径，不再作为当前原始接口缺口。
>
> 原文中超出原始 LQ-5 admitted domain 的更强算子代数、全载体或额外表示命题，可保留其独立状态，但不得用来否定原始 M12 已闭合。


- 日期：2026-12-07
- 分支：\`research/cce-088-first-connector-bridge\`
- 目的：纠正把 A12 cylinder-core intertwining 重新列为缺口的错误；给出 M9/M11/A12 可推出的最强源内生迹谱定理，并严格检验是否足以推出原始 M12 GLOBAL_PASS。

## 1. 先固定已经无条件闭合的输入

M9-UGS-CUT-GNS-REPRESENTATION-02 给出共同 cut *-algebra 上的原始迹配对及左正则表示：
\[
\langle\Psi_\cap(a),\Psi_\cap(b)\rangle
=\tau_L(a^*b),\qquad
\pi_\cap(a)\Psi_\cap(b)=\Psi_\cap(ab).
\]

M12-A12 已经无条件证明：
\[
C_\Sigma(t)\cup_\Sigma b\in\mathfrak n_\cap,\qquad
\Psi_\cap(C_\Sigma(t)\cup_\Sigma b)
=T_\Sigma(t)\Psi_\cap(b),
\]
以及 \(J_\Sigma(t)=T_\Sigma(t)|_{N_\cap}\)、群律、逆元和在 \(\mathcal K_\cap\) 上的酉延拓。M11 全域 Stone 闭合按既有项目结论继承。

因此：
- cylinder-core invariance/naturality 已 CLOSED；
- 共同 cut-Hilbert 上的同一 Stone 群已 CLOSED；
- 不得再把 A12 square、per-cylinder membership 或新的 intertwiner 列为 M12 缺口。

## 2. 可直接证明的源内生谱定理

**定理 2.1（共同 cut-Hilbert 上的 Stone 谱读出）。** 在上述输入及同一表示空间上的强连续性下，存在唯一自伴 \(H_\cap\)，使
\[
J_\Sigma(t)=e^{-itH_\cap/\hbar}.
\]
对每个 \(\xi\in\mathcal K_\cap\)，谱定理给出正有限向量谱测度
\[
\mu_\xi(B)=\langle\xi,1_B(H_\cap)\xi\rangle
\]
并有
\[
\langle\xi,g(H_\cap)^*h(H_\cap)\xi\rangle
=\int\overline g h\,d\mu_\xi.
\]
对 \(\xi=\Psi_\cap(a)\)、\(\eta=\Psi_\cap(b)\)，这正是 M9 原始 pairing 上的谱化矩阵系数；不是替代迹。

**定理 2.2（若同一原始迹代数中的 affiliation 已有，则算子迹谱积分成立）。** 若同一个 M11 生成元 \(H\) affiliated with 同一个承载原始 \(\tau_L\) 的半有限 von Neumann 代数 \(\mathcal M_\Sigma\)，且 \(\tau_L\) 是该代数上的正常半有限迹，则其谱投影 \(P_H(B)\in\mathcal M_\Sigma\)，可定义扩展正测度
\[
\nu_\Sigma(B)=\tau_L(P_H(B))\in[0,\infty].
\]
对非负 Borel 函数 \(f\)，由简单函数逼近和正常迹的单调收敛性质，
\[
\tau_L(f(H))=\int f(E)\,d\nu_\Sigma(E)
\]
作为扩展值等式成立。对可积复函数再由极化得到
\[
\tau_L(g(H)^*h(H))=\int\overline g h\,d\nu_\Sigma.
\]
这给出同一原始迹与同一 Stone 谱函数之间的源内生迹谱读出；不是向量态，也不是 D37 概率期望。

但该定理本身只给扩展值等式。它不保证 \(\nu_\Sigma\) 局部有限、不保证 \(H\) 有下界，也不保证 \(\tau_L(e^{-\beta H/\hbar})<\infty\)。

## 3. 决定性检验：M9 + M11 + A12 仍不足以推出 M12

下面给出满足上述代数配对、左正则、A12 cylinder intertwining 和 M11 Stone 条件的标准反例。

令
\[
\mathcal H=\ell^2(\mathbb N),\qquad
\mathcal M=B(\mathcal H),\qquad
\tau=\operatorname{Tr},
\]
其中 \(\operatorname{Tr}\) 是 faithful normal semifinite trace。令共同 cut algebra 为有限秩算子代数（或其自然有限迹理想），则
\[
L^2(\mathcal M,\operatorname{Tr})=\mathcal S_2(\mathcal H),
\qquad
\langle a,b\rangle_2=\operatorname{Tr}(a^*b),
\]
左正则表示为 \(\pi(x)b=xb\)。这完整满足 M9 型原始 pairing 和左正则表示。

### 反例 A：A12 与 Stone 全部成立，但谱窗迹和热迹无限

取 \(H=0\)，并令 cylinder 群 \(u(t)=e^{-itH/\hbar}=I\in\mathcal M\)。在共同 cut core 上定义 gluing 为左乘：
\[
C(t)\cup b:=u(t)b=b.
\]
于是
\[
\Psi(C(t)\cup b)=\pi(u(t))\Psi(b)=T(t)\Psi(b),
\]
A12 square、群律、逆元、酉性和强连续性全部成立；M11 Stone generator 也是同一个 \(H=0\)。

然而对任意包含 \(0\) 的有界区间 \(I\)，
\[
1_I(H)=I_{\mathcal H},\qquad
\nu(I)=\operatorname{Tr}(I_{\mathcal H})=\infty.
\]
并且对所有 \(\beta>0\)，
\[
\tau(e^{-\beta H/\hbar})
=\operatorname{Tr}(I_{\mathcal H})=\infty.
\]
因此即使 M9、M11、A12 均成立，M12 要求的有限谱窗迹与有限 Euclidean 热迹仍可能失败。

### 反例 B：M9、A12 与 Stone 也不推出能量下界

仍取 \(\mathcal M=B(\ell^2)\)、\(\tau=\operatorname{Tr}\)，令
\[
H e_n=-n e_n,\qquad
u(t)=e^{-itH/\hbar}.
\]
每个 \(u(t)\) 都是 \(\mathcal M\) 中的酉元，左乘给出 \(\mathcal S_2\) 上的强连续酉群，并满足同样的 cylinder-core intertwining。其 Stone 生成元却无下界。因此单凭 M9 pairing、M11 Stone 群及 A12 自然性，也不能推出 M12 的正能量下界。

这两个反例不是关于本项目物理模型的反证；它们是逻辑反例，证明从 M9/M11/A12 的抽象闭合输入到 M12 原始谱窗有限、下谱界和热迹有限之间，不存在无条件推理。

## 4. 原始 M12 的唯一闭合定理

**定理 4.1（M12 原始 trace–spectral–Euclidean global closure）。** 固定同一原始源、同一 cut \(\Sigma\)、同一 M11 Stone 生成元 \(\widehat H_\Sigma\)、同一 M9 原始 \(\zeta_L\) 与 \(\tau_L\)。若对原始 M12 规定的所有测试函数，实际证明
\[
\boxed{
\begin{gathered}
\zeta_L\!\left(
\operatorname{cl}_\Sigma(F_{\Sigma,g}^{*}F_{\Sigma,h})
\right)
=\tau_L(g(\widehat H_\Sigma)^*h(\widehat H_\Sigma))
=\int\overline g h\,d\nu_\Sigma,\\
\nu_\Sigma(B)=\tau_L(1_B(\widehat H_\Sigma))\geq0,\qquad
\operatorname{supp}\nu_\Sigma\subseteq[E_{0,\Sigma},\infty),\\
\nu_\Sigma(I)=\tau_L(1_I(\widehat H_\Sigma))<\infty
\quad(I\text{ 有界}),\\
\tau_L(C_\Sigma^E(\beta))
=\tau_L(e^{-\beta\widehat H_\Sigma/\hbar})
=\int e^{-\beta E/\hbar}\,d\nu_\Sigma(E)<\infty,
\end{gathered}}
\]
则原始 M12 的全部谱、有限迹和 Euclidean 要求同时成立，故
\[
\boxed{\mathrm{M12}=\texttt{GLOBAL\_PASS}.}
\]
证明：第一行给出原始 Lorentzian quadratic pairing 的同一生成元谱表示；第二行给出正性与能量下界；第三行给出全部有界谱窗的原始迹有限性；第四行给出同一生成元的 Euclidean 半群及有限热迹，并与原始 Lorentzian trace 相等。这些正是原始 M12 的全部要求。证毕。

## 5. 最终审计结论

已闭合并直接继承：
- M9 原始 admitted-preparation \(\zeta_L/\tau_L\) pairing；
- M9 common cut-GNS pairing 和左正则表示；
- M11 全域 Stone generator；
- M12-A12 对 cylinder family 的无条件 common-core restriction/intertwining；
- 同一 \(\mathcal K_\cap\) 上的 Stone 向量谱测度。

可由正常半有限迹和 affiliation 定理推出：
- 同一原始迹对同一 Stone functional calculus 的扩展值谱迹积分恒等式。

不能由这些输入单独推出：
- 谱窗迹局部有限；
- Stone 生成元有统一下界；
- Euclidean 热算子具有有限原始迹。

上述反例证明这些结论不是 M9/M11/A12 的逻辑后果。当前若无新的、针对本项目原始源的正能量与有限迹热核定理，M12 不能严谨标为 GLOBAL_PASS。

**状态：M9 = GLOBAL_PASS；M11 = GLOBAL_PASS；A12 = CLOSED；M12 = PARTIAL / OPEN。** 这不是增加 M12 验收项目，而是忠实保留原始 M12 本身已经要求的下谱界、有限谱窗和有限 Euclidean trace；任何声称已闭合的证明必须实际推出它们。
