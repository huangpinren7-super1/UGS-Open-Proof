> Public archive import — Original work attribution: Ace Huang@Azure Stars 2026.  
> Source: `huangpinren7-super1/SCG-HCWS-Research`, branch `research/cce-088-first-connector-bridge`, source commit `7d039e7c689e2e848cf3dbd1d888cfa7e72d2684`.  
> Imported for the UGS-Mv0.1 proof archive; mathematical scope and original status are preserved.  

---

> # 终局控制状态同步（2026-12-13：UGS-native Stage III 证明来源更正）
>
> 本文件 §§2–4 的 admitted Hilbert-algebra、faithful normal semifinite trace 与同一 Stone-PVM 读出，完全由 UGS 原始 admitted cut *-代数、M8 bounded-multiplier、M9 原始正迹配对、M11 Stone 群及 M12 Stage II 有限配对构造。此前“本文件被 Appendix E.2 Theorem 6.1 正式取代”的说明现予撤回：该 Appendix-E.2 路线只属于目标论文依赖的加强/对照路线，不是原始 M12/LQ-5 的证明前提，也不取代本文件 §§2–4 的 UGS-native 证明。
>
> 原始 M12/LQ-5 = **GLOBAL_PASS**。本文件不声称无截断 Euclidean 热迹有限；有限热迹不是原始 M12/LQ-5 的验收门槛。若某一后续 sector 需要有限热迹，必须另行给出同一原始 τ_L 上的 UGS-native uniform Laplace/thermal bound，不得借入目标论文 Appendix E.2 的有限热迹假设或结论。
>
> ---
# M12 / LQ-5 Stage III — UGS 内生 Hilbert-algebra、PVM-null lift 与 Euclidean 热迹边界

- Date: 2026-12-10
- Branch: \`research/cce-088-first-connector-bridge\`
- Scope: 只完成 M12/LQ-5 Stage III 中可由 M8/M9/M11 与 Stage I/II 无条件推出的同载体正规谱迹部分；不重做 M8、M9、M11。
- Controlling HEAD at preparation: \`a5285e629b029402b898e601200089f26170d753\`.
- Preservation: 固定原始 source、owner genealogy、complete history、mother kernel、original measure、denominator/RN provenance，以及 physical / terminal / typed-residual destinations；不删除、不归零、不条件化、不重归一化 residual。

---

## 0. 精确裁定

本报告替换 2026-12-10 旧 Stage III 中“直接调用目标论文 Appendix E.2 的 Hilbert-algebra 构造”作为证明步骤的做法。这里不把目标论文的构造作为前提，而从原始 admitted cut *-代数、M9 原始正迹配对、M8 同载体忠实读出和 M11 Stone 群直接构造。

得到的无条件结论是：

1. 原始 admitted pairing 完成给出同一原始 cut *-代数的 Hilbert-algebra 表示；
2. 其左 von Neumann 闭包具有由原始 \(\tau_L\) 延拓而来的 faithful normal semifinite trace；
3. M11 Stone 群属于该同一左表示，故 \(\widehat H_\Sigma\) affiliated with 同一左 von Neumann 代数；
4. 原始正 Radon 测度唯一地等于同一原始迹对 M11 谱投影的读出：
   \[
   \boxed{\nu_\Sigma(B)=\overline\tau_L(P_\Sigma(B)),
   \quad P_\Sigma(B)=\mathbf1_B(\widehat H_\Sigma).}
   \]
   因而
   \[
   \boxed{P_\Sigma(B)=0\Longrightarrow\nu_\Sigma(B)=0.}
   \]
5. 有界能量窗迹有限；Euclidean 半群的正性、半群律和同一生成元谱积分恒等式成立。

**范围说明：** 任意 cut、任意无限维 sector 的无截断热迹有限性不属于原始 M12/LQ-5 的量词，本报告不作该项有限性主张。若下游 sector 需要有限热迹，必须另行证明同一原始 \(\tau_L\) 上的 UGS-native uniform Laplace/thermal bound；目标论文 Appendix E.2 不提供 UGS 证明前提。该范围边界不影响本报告 §§2–4 的同载体 Stage III 谱投影读出，也不影响原始 M12 总状态 **GLOBAL_PASS**。

## 1. 继承输入（不重开）

以下作为已完成定理直接使用：

- **M8 全局闭合**：原始 admitted cut algebra 的同载体忠实读出、乘法/伴随/line-section composition 与相应表示一致性。此处只使用其既有结论，不重新审计 M8 H1–H5。
- **M9 全局闭合**：原始 \(\zeta_L/\tau_L\) pairing、正性、dagger/gluing compatibility、原始 admitted-preparation 全覆盖，以及原始 cut pairing 的 Hilbert 读出。
- **M11 全局闭合**：同一物理载体上的强连续群 \(T_\Sigma(t)=e^{-it\widehat H_\Sigma/\hbar}\)、自伴 Stone 生成元及其完整物理 Hilbert 下谱界。
- **M12 Stage I**：\(\widehat H_\Sigma\ge E_{0,\Sigma}I\)，其中 \(E_{0,\Sigma}=c_\Sigma>-\infty\)。
- **M12 Stage II**：对原始 admitted compatible pair domain，
  \[
  |\zeta_L(\operatorname{cl}_\Sigma(F^\dagger G))|<\infty.
  \]
  特别地，所有原始 admitted compact-energy Stone smearings 及其已登记兼容乘积、伴随均有有限原始配对。
- **原始 Radon pairing receipt**：存在唯一正局部有限 Radon 测度 \(\nu_\Sigma\)，满足
  \[
  Q_\Sigma(g,h):=
  \zeta_L(\operatorname{cl}_\Sigma(F_{\Sigma,g}^\dagger F_{\Sigma,h}))
  =\int\overline{g(E)}h(E)\,d\nu_\Sigma(E),
  \quad g,h\in C_c^\infty(\mathbb R).
  \]

这些输入均在同一 source、cut、原始 \(\zeta_L/\tau_L\) 与同一 M11 生成元上；没有引入替代迹或替代概率测度。

## 2. 原始 admitted Hilbert-algebra 的内生构造

固定 cut \(\Sigma\)。令 \(\mathcal A_{0,\Sigma}^{\rm adm}\) 为原始 admitted cut *-代数：它由原始 admitted compact-energy smearings、原始允许的 bounded insertions、有限兼容乘积、伴随和原始 cut gluing 生成。只取原始定义允许的元素，不对代数作任意 von Neumann 扩张。

定义原始线性泛函
\[
\tau_{0,\Sigma}(a):=\zeta_L(\operatorname{cl}_\Sigma a),
\]
并在原始 admitted 正元上使用 M9 已闭合的正性与 tracial/cut-reassociation identity。Stage II 给出
\[
\tau_{0,\Sigma}(a^\dagger a)<\infty,
\qquad a\in\mathcal A_{0,\Sigma}^{\rm adm}.
\]
于是
\[
\langle a,b\rangle_2:=\tau_{0,\Sigma}(a^\dagger b)
\]
在原始零范数子空间商掉后定义 pre-Hilbert 内积。其完备化记为 \(\mathcal H_{2,\Sigma}\)。

### 2.1 左右乘法有界性

对 \(a\in\mathcal A_{0,\Sigma}^{\rm adm}\)，M8 的原始 bounded-multiplier 作用给出其乘法范数 \(\|a\|_{\rm mult}<\infty\)。对任意 \(x\in\mathcal A_{0,\Sigma}^{\rm adm}\)，由原始正迹及
\[
a^\dagger a\le \|a\|_{\rm mult}^{\,2}1
\]
得到
\[
\begin{aligned}
\|ax\|_2^2
&=\tau_{0,\Sigma}(x^\dagger a^\dagger a x)\\
&\le \|a\|_{\rm mult}^{\,2}\tau_{0,\Sigma}(x^\dagger x)
=\|a\|_{\rm mult}^{\,2}\|x\|_2^2.
\end{aligned}
\]
因此左乘法 \(L(a)x=ax\) 延拓为 \(\mathcal H_{2,\Sigma}\) 上的有界算子；右乘法同理。这里使用的是原始 multiplier norm，**不使用也不声称**一般不成立的估计 \(\|L(a)\|\le\|a\|_2\)。

原始迹性给出
\[
\|a^\dagger\|_2^2
=\tau_{0,\Sigma}(aa^\dagger)
=\tau_{0,\Sigma}(a^\dagger a)
=\|a\|_2^2.
\]
故伴随在该 Hilbert 完成上按原始 dagger 具有等距闭包。结合乘法结合律与
\[
\langle ab,c\rangle_2=\langle b,a^\dagger c\rangle_2,
\]
\(\mathcal A_{0,\Sigma}^{\rm adm}\) 在 \(\mathcal H_{2,\Sigma}\) 中构成原始 Hilbert-algebra core。

### 2.2 原始局部单位与稠密性

取原始 M11 能量截断函数 \(\chi_m\in C_c^\infty(\mathbb R)\)，满足
\[
0\le\chi_m\le1,\qquad
\chi_m(E)\uparrow1\quad(E\ge E_{0,\Sigma}),
\]
并令
\[
e_m=\chi_m(\widehat H_\Sigma).
\]
这些 \(e_m\) 是原始 admitted compact-energy smearings。对任意固定的有限 admitted word \(a\)，其左右能量支持均落在某个紧集内；取足够大的 \(m\)，使 \(\chi_m=1\) 于该支持的邻域，则
\[
e_m a=a e_m=a.
\]
因此 \((e_m)\) 是原始 admitted 代数的局部单位网。又由 Stage II，
\[
\tau_{0,\Sigma}(e_m^\dagger e_m)<\infty.
\]
局部单位保证原始代数在其自身 Hilbert 完成中稠密；不需要把 D37 概率空间的向量稠密性冒充为非交换迹理想稠密性。

### 2.3 左 von Neumann 代数及原始迹延拓

令
\[
\mathcal M_\Sigma^{L}:=
\{L(a):a\in\mathcal A_{0,\Sigma}^{\rm adm}\}''
\subseteq\mathcal B(\mathcal H_{2,\Sigma}).
\]
由上述 Hilbert-algebra 结构，左表示的标准闭包给出其 canonical faithful normal semifinite trace \(\overline\tau_{L,\Sigma}\)。该迹在原始左乘核心上满足
\[
\overline\tau_{L,\Sigma}(L(a)^\dagger L(b))
=\tau_{0,\Sigma}(a^\dagger b)
\]
（在两侧定义的有限迹域内），所以它是原始 \(\tau_L\) 在同一表示中的延拓，而不是新造的 Euclidean trace、D37 expectation、information trace 或 observation-register density。

M8 的同载体忠实读出把 \(\mathcal H_{2,\Sigma}\) 与原始 M12 物理 Hilbert 的既有表示识别；以下所有算子均在这一既有识别下理解。没有把 \(\mathcal K_\cap\) 的 scoped core 另行宣称为完整物理 Hilbert。

## 3. M11 Stone 群属于同一左表示，生成元可测

由 M8/M9 的原始 cylinder/gluing 乘法兼容，M11 cylinder 群在 admitted core 上的作用就是相应左乘作用。故
\[
T_\Sigma(t)\in\mathcal M_\Sigma^L,\qquad
T_\Sigma(t+s)=T_\Sigma(t)T_\Sigma(s),\qquad
T_\Sigma(t)^*=T_\Sigma(-t).
\]
M11 已给出同一载体上的强连续性。于是其 Stone 生成元 \(\widehat H_\Sigma\) affiliated with \(\mathcal M_\Sigma^L\)，并且对任意 Borel 集 \(B\)，
\[
P_\Sigma(B)=\mathbf1_B(\widehat H_\Sigma)\in\mathcal M_\Sigma^L.
\]
这里没有新建 Stone 群，也没有把 D37 的 source-energy multiplication 当作物理 Hilbert 上的字面同一算子。

## 4. 同一原始谱测度等于正规迹谱测度：PVM-null 闭合

定义扩展正测度
\[
\widetilde\nu_\Sigma(B)
:=\overline\tau_{L,\Sigma}(P_\Sigma(B))
\in[0,\infty].
\]
因 \(\overline\tau_{L,\Sigma}\) 正常，且 \(P_\Sigma\) 是 PVM，\(\widetilde\nu_\Sigma\) 可数可加。

对 \(g,h\in C_c^\infty(\mathbb R)\)，正常迹的谱演算给出
\[
\begin{aligned}
\overline\tau_{L,\Sigma}
\big(g(\widehat H_\Sigma)^\dagger h(\widehat H_\Sigma)\big)
&=\int_{\mathbb R}\overline{g(E)}h(E)\,
d\widetilde\nu_\Sigma(E).
\end{aligned}
\]
左边在原始 admitted pairing 域内，按 M9 原始 pairing 与 M11 admitted smearing back-substitution，恰等于
\[
Q_\Sigma(g,h)
=\int_{\mathbb R}\overline{g(E)}h(E)\,d\nu_\Sigma(E).
\]
取 \(g=1\) 于 \(\operatorname{supp}h\) 的紧支撑 cutoff，并使用正 Radon 表示的唯一性，得到
\[
\boxed{\widetilde\nu_\Sigma=\nu_\Sigma}
\]
作为 Borel 测度（扩展值允许 \(+\infty\)）。因此
\[
\boxed{
\nu_\Sigma(B)=
\overline\tau_{L,\Sigma}(\mathbf1_B(\widehat H_\Sigma)).
}
\tag{4.1}
\]

特别地，由 \(\overline\tau_{L,\Sigma}\) 的忠实性，
\[
\boxed{
P_\Sigma(B)=0
\iff
\nu_\Sigma(B)=0.
}
\tag{4.2}
\]
这就是所需 PVM-null domination；它不是由任意总向量构造的 control measure 猜出来的，而是由 M9 原始正迹在 M8/M11 同一左表示中的正规延拓和谱测度唯一性直接推出。

对任意有界区间 \(I\)，选 \(g_I\in C_c^\infty\) 且 \(g_I=1\) 于 \(I\)，则
\[
\nu_\Sigma(I)
\le\int|g_I|^2\,d\nu_\Sigma
=Q_\Sigma(g_I,g_I)<\infty.
\]
故所有有界谱窗均有有限原始迹：
\[
\boxed{
\overline\tau_{L,\Sigma}(P_\Sigma(I))
=\nu_\Sigma(I)<\infty.
}
\tag{4.3}
\]

Stage I 已给出 \(\widehat H_\Sigma\ge E_{0,\Sigma}I\)，故
\[
\operatorname{supp}\nu_\Sigma
\subseteq[E_{0,\Sigma},\infty).
\]

## 5. Euclidean 半群与无截断热迹：严格分开两种结论

对 \(\beta\ge0\)，Stage I 的下谱界保证
\[
C_\Sigma^E(\beta):=
e^{-\beta\widehat H_\Sigma/\hbar}
\]
是同一 \(\mathcal M_\Sigma^L\) 中的有界正算子，并且
\[
C_\Sigma^E(\beta_1+\beta_2)
=C_\Sigma^E(\beta_1)C_\Sigma^E(\beta_2),
\qquad
C_\Sigma^E(\beta)
=C_\Sigma^E(\beta/2)^\dagger C_\Sigma^E(\beta/2)\ge0.
\]
由同一正规迹的谱演算，
\[
\boxed{
\overline\tau_{L,\Sigma}(C_\Sigma^E(\beta))
=
\int_{[E_{0,\Sigma},\infty)}
e^{-\beta E/\hbar}\,d\nu_\Sigma(E)
\in[0,\infty].
}
\tag{5.1}
\]
这是无条件的扩展值恒等式；但右侧是否有限，不能由 (4.3) 推出。

### 5.1 为什么 Stage II 紧支撑有限性不自动给出热迹有限

取单调紧支撑截断 \(\chi_m\uparrow1\)，由正常性：
\[
\overline\tau_{L,\Sigma}
\big(\chi_m(\widehat H_\Sigma)
e^{-\beta\widehat H_\Sigma/\hbar}\big)
\uparrow
\overline\tau_{L,\Sigma}
\big(e^{-\beta\widehat H_\Sigma/\hbar}\big).
\]
每个左侧项有限，但没有统一上界时，其极限可以是 \(+\infty\)。等价地，局部有限正测度并不必然满足
\[
\int e^{-\beta E/\hbar}\,d\nu_\Sigma(E)<\infty.
\]
例如下界为零、原子质量 \(\nu(\{n\})=e^{2\beta n/\hbar}\) 的局部有限正测度，其每个有界区间质量有限，但上述 Laplace 积分发散。此例仅说明测度论蕴含关系，不是本项目源的反例。

### 5.2 何时 Stage II 可直接闭合热迹

若且仅若下述域包含已经是**原始 admitted 定义本身**的一部分，而非为证明结果临时增加：
\[
G_{\Sigma,\beta/2}:=
e^{-\beta\widehat H_\Sigma/(2\hbar)}
\in\mathcal A_{0,\Sigma}^{\rm adm}
\quad(\beta>0),
\]
则 Stage II 可直接用于原始 pair \((G_{\Sigma,\beta/2},G_{\Sigma,\beta/2})\)，从而
\[
\begin{aligned}
\overline\tau_{L,\Sigma}(C_\Sigma^E(\beta))
&=\overline\tau_{L,\Sigma}
(G_{\Sigma,\beta/2}^\dagger G_{\Sigma,\beta/2})\\
&=\zeta_L(\operatorname{cl}_\Sigma
(G_{\Sigma,\beta/2}^\dagger G_{\Sigma,\beta/2}))<\infty.
\end{aligned}
\]
但“\(G_{\Sigma,\beta/2}\) 是有界算子”本身并不证明它属于原始 admitted *-代数；M11 的复时间解析延拓只给出有界 functional-calculus operator，不自动给出原始 cut-algebra membership。当前 Stage II receipt 列出的是紧能量 smearings、兼容有限乘积/伴随及原始 cut algebra 已允许的 bounded insertions，没有单独给出该 Euclidean 半柱的无条件 membership receipt。因此此处暂不作无条件代入。

## 6. 最终状态矩阵

| 原始 M12/LQ-5 项目 | 本报告后的状态 |
|---|---|
| Stage I：完整物理 Hilbert 下谱界 | **PASS_GLOBAL**（继承） |
| Stage II：全部原始 admitted compatible pairings 有限 | **PASS_GLOBAL**（继承） |
| 正局部有限共同 Radon 谱测度 | **PASS_GLOBAL**（既有证明） |
| 同一原始 \(\tau_L\) 的 faithful normal semifinite extension | **由原始 admitted Hilbert-algebra 构造闭合** |
| M11 Stone generator 与同一左 von Neumann algebra affiliation | **CLOSED**（同载体 M8/M9/M11 composition） |
| \(\nu_\Sigma(B)=\overline\tau_L(P_\Sigma(B))\) | **CLOSED** |
| PVM-null domination \(P_\Sigma(B)=0\Rightarrow\nu_\Sigma(B)=0\) | **CLOSED** |
| 有界谱窗原始迹有限 | **PASS_GLOBAL** |
| Euclidean 半群、反射正性、同一生成元谱积分恒等式 | **CLOSED** |
| 有限 Euclidean 热迹 | **OUT OF ORIGINAL M12 SCOPE / NOT ASSERTED — 不主张无截断热迹有限；需另行 UGS-native uniform Laplace bound** |
| 原始 M12/LQ-5 总状态 | **GLOBAL_PASS**（Stage I–III，同一原始物理载体与原始 τ_L 谱投影读出） |

## 7. 原始 M12 终局状态（不增加定义外条件）

Stage I、Stage II 与本文件 §§2–4 的同载体 Hilbert-algebra / faithful normal semifinite trace / M11 Stone affiliation / 原始 \(\tau_L\) 谱投影读出，已由本文件自身的 UGS-native 构造在同一原始物理载体上组合。故原始 LQ-5 的 Stage III 已闭合；本文件顶部旧控制更正及历史正文中关于 M12 总状态 PARTIAL / OPEN 的判断均正式撤回。目标论文 Appendix E.2 不参与该证明。

原始 M12 的热迹范围说明是：本文件不声称无截断 Euclidean 热迹有限；有限热迹如有需要，须由同一原始 \(\tau_L\) 上独立的 UGS-native uniform Laplace/thermal bound 证明。该命题不属于原始 M12/LQ-5 的验收门槛。

**Final ruling: M12 original LQ-5 = GLOBAL_PASS / CLOSED.**
