# 第七章——M4–M5：UGS 内生光学几何、剪切聚焦与特征初值（修订版本 1.2）


> **Revision 1.2 — 2026-12-11 状态更新。** 本章保留修订版本 1.1 的主体结构、推导、公式与证明顺序；本版本仅增加本章末尾的最终闭合回代节。该节优先于正文中任何早期状态表述，并与 2026-12-11《M1–M12 原始定义全接口交叉闭合登记》保持一致。七章的最终状态均按各接口自己的原始定义、声明载体与 admitted domain 解释，不作超范围扩张。

**Part 3 — Endogenous Derivation of M1–M12**  
**Chapter 7 — M4–M5: Endogenous Optical Geometry, Shear Focusing, and Characteristic Initial Data**

系列：UGS Research Series · Special Edition 01  
研究分支：research/cce-088-first-connector-bridge  
本章范围：从第六章已生成的 UGS Lorentzian metric、coframe、有限 causal diamond 和边界复形，继续内生构造 M4 光学数据与 M5 特征初值、caps 和 corner。  
核心控制文件：M3A/M3B、M4A、M4 Mathematical Audit、M5A、M5 Mathematical Audit、D15–D18、D32–D37/UGS-SW7。  
剪切敏感的补充构造：M6E-3D、M6E-3E、M6E-3F、M6E-3G、M6E-3H、M7-2D4。  
Stanford 对照：arXiv:2611.34924v1，§3.2，(3.20)–(3.28)，Figures 9–10；§3.6；Appendix A。

---

## 7.0.1 修订版本 1.1：M4–M5 的共同 UGS 生成链与双几何分支定理

本节统一本章中 affine-flat M4/M5 主分支与 shear-sensitive 非平坦补充分支的类型和量词；两类结果不相互替代。后文原始计算保留。

**定理 7.0（UGS 完整递归上的光学—特征几何派生）。** 在第六章 M1–M3 已声明的 regular Lorentzian event-germ carrier 上，令完整状态与完整条件核为
\[
X_{n+1}=\mathbb G_n(X_n,\xi_{n+1}),\qquad
K_n(X_n,d\xi)=\mathbb G_n(X_n,\cdot)_*
\Lambda(\mathcal O_n(X_n),d\xi).
\]
M4 的 optical tuple 与 M5 的 characteristic tuple 是该完整状态、source genealogy 和已认证 M3 boundary embedding 的确定性 Borel 派生读出；它们不是新的 primitive source，也不是替代完整递归的充分统计状态。则：

1. 对第六章生成的两张截断 null sheets，M4A 给出明确 screen metric、area density、expansion、shear、Raychaudhuri/Jacobi data，并在保留的截断段上证明正面积和无 caustic；
2. 对 M2 affine-flat class，M5A 从同一 null/cap/corner complex 构造完整 characteristic data、null-normal/transverse data、spacelike cap、corner normalization 和 matching，并在该声明解类内完成唯一重建；
3. 独立的 618D event-position Palm selected component 产生非零 Weyl tidal anisotropy，进而给出局部非零 optical shear 与正的 shear-history clock contribution；这个结果不是 M4A 的 zero-shear branch，也不是 full-parent metric 或完整 M3/M5/D37 extension；
4. R1 同源图册变换下派生几何自然变换；R3 child state 上重算；D15–D18/D37/SW7 的有限到可数提升保持原始 source measure 与全部 typed residual mass。

**证明。**

第一步（光学量由 M3 null sheets 直接诱导）。固定状态 \(s\) 和 \(n\in S^2\)，在 M3 两张截断 null sheets 上令
\[
R_-(t)=r_s(t-t_-),\qquad R_+(t)=r_s(t_+-t).
\]
由 M1 metric 的平移坐标表达及球面参数化，screen pullback 是
\[
q^\pm_{AB}=R_\pm^2\gamma_{AB},\qquad \varrho_\pm=R_\pm.
\]
对 null generator \(\ell=k_\pm\)，由 \(B_{AB}=\frac12\mathcal L_\ell q_{AB}\) 得
\[
\theta_\pm=\frac{d}{dt}\log R_\pm^2,\qquad \sigma_{AB}=0
\]
（符号由两支的 future orientation 与参数方向固定）。在本章固定的 affine normalization 下，代入 Raychaudhuri identity
\[
\frac{d\theta}{d\lambda}
=-\frac12\theta^2-\sigma_{AB}\sigma^{AB}
-R_{\mu\nu}k^\mu k^\nu
\]
并使用该 affine-flat M2 branch 的 \(R_{\mu\nu}=0\)，得到该 branch 的光学约束。截断区间满足 \(R_\pm\ge r_s\delta_s>0\)，所以 area density 不退化，Jacobi determinant 在保留区间不为零；这证明的是 M3 实际截断 sheets 上的 caustic exclusion，而不是任意长 null geodesic 的全局无 caustic 结论。

第二步（剪切的独立内生来源）。M4A 的零剪切来自规范 affine-flat metric；若要证明 shear-sensitive clock，必须使用仓库中独立构造的 source-conditioned non-flat geometry。M6E-3F 对 618D \(d_2\) 的 current-event-position fibre 直接作 coarea disintegration，使用 \(s_t\) 作为真实 current time，且不把它与 M7-2D5A 的 fixed-birth-position conditioning 混同。对该 narrow Palm selected subcell，精确速度盒与 Löwner ellipsoid 给出
\[
Q_{\rm ev}=3\lambda^2\delta^2
\operatorname{diag}(1,s_t^{-2},s_t^{-2}),\qquad
r_{\rm vol}^{\rm ev}=\lambda\delta(6/\pi)^{1/3}s_t^{-2/3}.
\]
将两者代入原 source-native metric constructor，并使用其自身时间变量，得到局部 Bianchi-I scale factors
\[
a_x(\tau)\propto\tau^{-2},\qquad
a_y(\tau)=a_z(\tau)\propto\tau^4.
\]
在该选定条件分量上，直接曲率计算给出
\[
R=60/\tau^2,\qquad C_{\mu\nu\rho\sigma}C^{\mu\nu\rho\sigma}=432/\tau^4,
\]
且相应 null direction 与 screen basis 的 Weyl tidal matrix 是
\[
[C(E_A,k,E_B,k)]
=\tau^{-2}\begin{pmatrix}-9&0\\0&9\end{pmatrix}.
\]
Jacobi 方程 \(D''=-\mathcal R D\)、顶点条件 \(D(0)=0,D'(0)=I\) 给出
\[
D(\eta)=\eta I-\frac{\eta^3}{6}\mathcal R_0+O(\eta^4),\quad
\sigma^A{}_B
=\frac{\eta}{\tau_0^2}
\begin{pmatrix}3&0\\0&-3\end{pmatrix}
+O(\eta^2)\ne0.
\]
该论证显示非零 optical shear 是由四维 Weyl tidal tensor 产生，而非把速度纤维的 boundary derivative 直接改名为 spacetime shear。

第三步（M5 characteristic package）。M5 输入不是抽象 null data，而是第六章实际 \(e_s,g_s,\mathcal H_s^\pm,\Sigma_s^\pm,S_s\) 及已认证 orientation/normalization。对每张 null sheet，null generator、transverse null vector、inaffinity、normal-bundle connection 和 screen data按其嵌入定义；caps 上的 induced metric positive definite；共同 corner 的两个 null normals 使用固定 \(g(\ell_-,\ell_+)=-2\) normalization。两侧 matching 通过同一实际 induced fields 和相反诱导 orientation 进行。M5A 的 completeness/reconstruction 使用 M2 affine-flat class 的显式 characteristic family，故在该 class 内可以从完整 characteristic package 反演其 \((c_s,r_s)\) 几何参数；此唯一性不等于任意非线性 vacuum/radiative Einstein 解空间的存在唯一性定理。

第四步（递归相容与残余保持）。对真实 child state \(s'=\mathbb G(s,z)\)，重新计算 \(\mathfrak O_4(s')\) 与 \(\mathfrak C_5(s')\)，不从 parent 的 optical tuple 推断 child 的 metric 或 corner 相同。D15–D18 在同一个 registered source atlas 上生成 regular patch 与 geometry residual 的不交分解：
\[
D_3(Y)=\nu_3^Y(\Omega_{\rm patch}^Y)+\mathcal R_3^Y,
\qquad \mathcal R_3^Y\ge0.
\]
该式是同一个母源测度的可加性，残余不因几何 selector 穷尽而归零。D37/SW7 对已声明的完整 path law 作有限到可数 promotion。证毕。

M4 与 M5 的几何构造由第六章给出的 UGS-generated regular Lorentzian event-germ carrier 承载。M4A 在 affine-flat source branch 上给出两张 M3 null sheets 的 optical geometry；M5A 在同一几何类中给出完整 characteristic/cap/corner package及其重建。618D current-event-position (d_2) Palm fibre 则提供非平坦 source-conditioned 几何、非零 Weyl shear 与 shear-history clock contribution。fixed-birth-position 与 current-event-position 分别由其原始条件分布描述，所有输出均保持各自 source provenance。D15 pullback、e23 incidence 与 SW6 frontier 按各自实际几何对象的定义使用。

**向第八章的交接。** 本章交付给 M6 的是：同一 source-root 上的 \(e,\omega\) 几何输入、M5 null/cap/corner boundary complex、诱导 orientation、null-normal/boost normalization、characteristic fields 与 overlap data。M6 在这些边界对象上构造一阶作用量、presymplectic current、edge frame、moment map、corner charge 与 joint matching。

**本章证明依据：** M3A/M3B、M4A 与 M4 audit、M5A 与 M5 audit、D15–D18、FGTM-01C、M6E-3D/3E/3F/3G/3H 及 M8-H2 pullback/e23 incidence corrections；原章 §7.1–§7.7 提供全部完整表达式。

## 7.0 本章目标与证明方向

第六章已经从 UGS 原始自观察循环出发，证明了同一个完整状态如何产生 source-native Lorentzian cone、M2 coframe、D15/D16 event chart，以及 M3 有限因果菱形。第七章不另起背景时空，也不把 Stanford 论文的 null cone 或 characteristic data 作为输入。现在要完成的推导是：

\[
\boxed{
\begin{gathered}
\text{UGS 完整状态递归}
\\
\Downarrow
\\
\text{M2 source-native metric/coframe}
+
\text{M3 两张截断 null sheets、两张 caps 和共同 corner}
\\
\Downarrow
\\
\text{M4 screen metric、area、expansion、shear、Jacobi 与 focusing}
\\
\Downarrow
\\
\text{M5 完整 null characteristic package、cap/corner matching 与重建}
\\
\Downarrow
\\
\text{Stanford v1 的 null-data 与 shear-sensitive clock 输入}.
\end{gathered}}
\tag{7.0}
\]

本章的光学与特征几何由两组相互补充的源原生构造组成。M4A 在规范 affine-flat branch 上给出两张 M3 截断 null sheet 的 screen geometry、面积密度、expansion、zero shear 与 caustic exclusion；M6E-3D/3F 则从 618D source-conditioned fibres 得到非零 Weyl tidal anisotropy，并经 Sachs/Jacobi 方程给出 nonzero optical shear。fixed-birth-position 与 current-event-position 分别保留其原始条件变量及 coarea 表达。M5A 使用同一 M2/M3 几何生成 null characteristic package、caps、corner 与 matching，并在 affine-flat characteristic class 中给出参数重建。

## 7.1 UGS 递归到光学几何：共同源、共同 owner、共同 event chart

### 7.1.1 从完整状态到 null generator 的来源

沿用 D37 的完整状态：
\[
X_n=
(S_n,O_n,H_n^{\rm act},R_n^{\rm typed},
\Gamma_n,P_n,I_n,K_n,D_n).
\tag{7.1}
\]
其一步生成仍是
\[
X_{n+1}=\mathbb G_n(X_n,\xi_{n+1}),
\qquad
\xi_{n+1}\sim\Lambda(\mathcal O_n(X_n),d\xi),
\tag{7.2}
\]
以及
\[
K_n(X_n,B)=
\int
\mathbf 1_{\{\mathbb G_n(X_n,\xi)\in B\}}
\,\Lambda(\mathcal O_n(X_n),d\xi).
\tag{7.3}
\]
本章没有添加第二个随机源。M4/M5 几何字段是完整状态及其真实 source-native continuation kernel 的可测派生量。

对已经在第六章确定的 regular carrier，D15 给出同一 primitive owner 的 parent-affine segment
\[
L_o(t)=x_o+t\,v_o,\qquad t\in I_o,
\tag{7.4}
\]
D16 给出其 source-cell chart
\[
\chi_s(t,u)=
\bigl(t,x_o+t\,v_o+\epsilon E_o u\bigr),
\qquad E_o^{T}E_o=I.
\tag{7.5}
\]
第六章的 M1/M2 几何场在该 carrier 上写作
\[
g_s=-r_s^2dt^2+|dx-c_sdt|^2,
\qquad r_s>0,
\tag{7.6}
\]
\[
e_s^0=r_sdt,\qquad
e_s^i=dx^i-c_s^i dt.
\tag{7.7}
\]
这里 \(v_o\) 是 D15 owner segment 的真实速度，而 \(c_s\) 是由完整 successor velocity support 生成的 Lorentz cone 中心。通常不允许未经证明地令 \(v_o=c_s\)。M3 的 rational-margin selector 正是通过
\[
\frac{T_s}{2\epsilon}
\bigl(|c_s-v_o|+r_s\bigr)<m_s
\tag{7.8}
\]
保证整个 diamond 落在同一 D16 source-cell chart 内。

因此，null generator 并非附加在外部流形上的任意曲线：它由 (7.6) 的因果边界和 M3 的实际嵌入共同决定。若 \(n\in S^2\)，M3 两张 future-oriented generator 为
\[
k_-=(1,c_s+r_sn),\qquad
k_+=(1,c_s-r_sn).
\tag{7.9}
\]
它们满足
\[
g_s(k_\pm,k_\pm)
=-r_s^2+|\,\pm r_sn\,|^2=0.
\tag{7.10}
\]
在平移坐标 \(y=x-x_c(t)\) 中，
\[
g_s=-r_s^2dt^2+|dy|^2,
\tag{7.11}
\]
故每条 generator 都由同一个 UGS 完整状态给定，且 \(t\) 是其 affine parameter。

### 7.1.2 三层类型不能混同

为了使后面的投影与递归论证成立，先固定三个不同的映射层次：

- 完整 UGS 状态和母核是源层；
- M2/M3 几何字段与边界嵌入是几何投影层；
- M4 optical tuple 和 M5 characteristic tuple 是几何载体上的派生观测层。

特别地，M4 optical tuple 不被宣称为 D37 完整转移的充分统计量。对真实 parent-to-child 更新 \(s'=\mathbb G(s,z)\)，正确的重新计算是
\[
\mathfrak O_4(s')=\mathfrak O_4(\mathbb G(s,z)),
\tag{7.12}
\]
而不是假设存在一个仅以 \(\mathfrak O_4(s)\) 为输入的 autonomous optical kernel。M5 同样在完整 child state 上重算。这样，光学与特征数据的递归兼容性来自 UGS 本身的完整状态递归，而不是把其派生数据错误地当作一个独立 Markov state。

## 7.2 M4：由 M3 null sheets 内生生成的 screen geometry 与 caustic exclusion

### 7.2.1 两张 null sheet 的显式嵌入

固定任意 \(s\in\mathsf G_{\rm reg}\)，其中 \(\mathsf G_{\rm reg}\) 是第六章 M3/M4 所声明的 UGS-generated regular Lorentzian event-germ carrier。令
\[
t_\pm=t_0\pm\frac{T_s}{2},
\qquad
\delta_s=\frac{T_s}{4},
\qquad
L_s=\frac{r_sT_s}{2}.
\tag{7.13}
\]
第六章已经生成的两张截断 null sheets 为
\[
X_s^-(t,n)=
\bigl(t,x_c(t)+r_s(t-t_-)n\bigr),
\quad
t_-+\delta_s\le t\le t_0,
\tag{7.14}
\]
\[
X_s^+(t,n)=
\bigl(t,x_c(t)+r_s(t_+-t)n\bigr),
\quad
t_0\le t\le t_+-\delta_s,
\tag{7.15}
\]
其中 \(n\in S^2\)。其 future-oriented tangents 正是 (7.9)。

记 \(R_-(t)=r_s(t-t_-)\)、\(R_+(t)=r_s(t_+-t)\)。取单位球面度量 \(\gamma_{AB}\)，沿角坐标拉回 (7.6)，立即得到两张 screen metric：
\[
q^-_{AB}=R_-^2\gamma_{AB},\qquad
q^+_{AB}=R_+^2\gamma_{AB}.
\tag{7.16}
\]
因此
\[
\varrho_-(t)=R_-(t),\qquad
\varrho_+(t)=R_+(t),
\tag{7.17}
\]
\[
q^\pm_{AB}=\varrho_\pm^2\bar q^\pm_{AB},
\qquad
\bar q^\pm_{AB}=\gamma_{AB}.
\tag{7.18}
\]
若用面积密度记号，则
\[
\rho_\pm=\varrho_\pm^2,
\qquad
dA_\pm=\rho_\pm\,d\Omega.
\tag{7.19}
\]
这一区分使 UGS 的面积密度 \(\rho_\pm\) 与 Stanford 的面积尺度变量 \(\varrho\) 不会因记号相似而被混用。

### 7.2.2 deformation tensor、expansion 与 shear

对 null generator \(\ell=k_\pm\)，定义
\[
B_{AB}=E_B{}^\mu\nabla_A\ell_\mu,
\qquad
\Theta(\ell)=q^{AB}B_{AB},
\tag{7.20}
\]
\[
\sigma_{AB}
=B_{AB}-\frac12\Theta(\ell)q_{AB}.
\tag{7.21}
\]
由于角向切向量是球面嵌入的导数，而平移坐标中的 ambient metric 是常系数 Minkowski 型形式，直接计算 Lie derivative 得
\[
B^-_{AB}
=\frac12\mathcal L_{k_-}q^-_{AB}
=\frac{1}{t-t_-}q^-_{AB},
\tag{7.22}
\]
\[
B^+_{AB}
=\frac12\mathcal L_{k_+}q^+_{AB}
=-\frac{1}{t_+-t}q^+_{AB}.
\tag{7.23}
\]
取二维 screen trace：
\[
\boxed{
\Theta_-=\frac{2}{t-t_-}>0,\qquad
\Theta_+=-\frac{2}{t_+-t}<0.
}
\tag{7.24}
\]
因为 (7.22)–(7.23) 都是纯 trace tensor，得到
\[
\boxed{\sigma^-_{AB}=0,\qquad \sigma^+_{AB}=0.}
\tag{7.25}
\]
这里零 shear 是该 M2 affine-flat solution class 的精确几何结论，不是将 radiative degrees of freedom 从一般 null initial-data 问题中删除。M5 将明确记录 shear 的值；在本支路上，这个值恰为零。

### 7.2.3 Raychaudhuri identity 与 M4 的光学约束

由于 \(t\) 是 affine parameter，
\[
\nabla_{k_\pm}k_\pm=0.
\tag{7.26}
\]
M2 metric 的 Riemann tensor 为零，因此
\[
R_{ab}k_\pm^ak_\pm^b=0.
\tag{7.27}
\]
由 (7.24) 直接微分：
\[
\frac{d\Theta_-}{dt}
=-\frac{2}{(t-t_-)^2}
=-\frac12\Theta_-^2,
\tag{7.28}
\]
\[
\frac{d\Theta_+}{dt}
=-\frac{2}{(t_+-t)^2}
=-\frac12\Theta_+^2.
\tag{7.29}
\]
结合 shear-free、twist-free 和 Ricci-null contraction，Raychaudhuri 方程
\[
\mathcal L_\ell\Theta
=-\frac12\Theta^2-\sigma_{AB}\sigma^{AB}
-R_{ab}\ell^a\ell^b
\tag{7.30}
\]
在两张 sheet 上逐项成立。

同样，(7.18) 中的 conformal metric 沿 generator 不变：
\[
\mathcal L_{k_\pm}\bar q^\pm_{AB}=0.
\tag{7.31}
\]
代入 Stanford 的 null constraint 形式
\[
\frac{d^2\varrho}{du^2}
+\frac{\varrho}{8}
(\partial_u\bar q)^{AB}\partial_u\bar q_{AB}=0
\tag{7.32}
\]
可见第二项为零，而 \(\varrho_\pm\) 对 \(t\) 是线性的，故第一项也为零。M4A 因此不只是给出面积或 expansion 的形式匹配，而是满足完整的 affine null optical constraint。

### 7.2.4 正面积密度与 caustic exclusion

M3 将两端 tips 截去 \(\delta_s=T_s/4>0\)。在保留的 generator 参数区间上，
\[
\varrho_\pm(t)\ge r_s\delta_s>0,
\tag{7.33}
\]
\[
\rho_\pm(t)=\varrho_\pm(t)^2
\ge r_s^2\delta_s^2>0.
\tag{7.34}
\]
相应的 screen Gram determinant 为
\[
\det q^- =r_s^4(t-t_-)^4\det\gamma,
\qquad
\det q^+ =r_s^4(t_+-t)^4\det\gamma.
\tag{7.35}
\]
因此，在两段保留的 null sheet 上，
\[
\det q^\pm\ge r_s^4\delta_s^4\det\gamma>0.
\tag{7.36}
\]
角 Jacobi fields 始终秩为二，面积不消失；固定 \(t\) 的球面映射在正半径下也是单射。因此两张保留的 sheet 均无 caustic/conjugate point。这里排除的是截断后边界复形中的 caustic；完整 null cone tips 被明确排除，M4 不声称未截断顶点处不存在常规 focusing。

### 定理 7.1（UGS 正则载体上的 M4 光学构造）

对每一个 \(s\in\mathsf G_{\rm reg}\)，第六章 M3 生成的两张截断 null sheets (7.14)–(7.15) 唯一地诱导：

1. 屏幕度量 \(q^\pm\) 及 conformal cuts \([\bar q^\pm]=[\gamma]\)；
2. 正面积尺度 \(\varrho_\pm\) 与面积密度 \(\rho_\pm\)；
3. future-oriented expansions (7.24)；
4. shear-free tensor (7.25)；
5. affine generator normalization (7.26)；
6. 保留区间上的严格面积下界 (7.33)–(7.36)。

该光学 tuple 是完整 UGS 状态的 Borel observable，并沿 D37 countable genealogy 作为 tagged observable 延拓。

**证明。** (7.14)–(7.15) 是 M3 的同状态嵌入，(7.16) 是 M2 metric 的直接拉回。对其作一次 Lie derivative 得 (7.22)–(7.23)，取 trace 与 tracefree part 得 (7.24)–(7.25)。常系数平移度规给出 affine identity 与零 Riemann contraction，从而得到 (7.28)–(7.30)。M3 的正截断宽度给出 (7.33)–(7.36)。所有式子均为 \(r_s,T_s,t_0\) 和固定球面图册的代数或光滑组合，而这些字段在声明载体上均为 Borel，故光学 tuple 是 Borel observable。对 child \(s'=\mathbb G(s,z)\)，在完整 child state 上重新计算同一公式； finite-depth path laws 的 prefix restriction 因确定性 Borel pushforward 而保持不变，再由 D32–D37/UGS-SW7 作 countable targetwise promotion。证毕。

## 7.3 剪切聚焦：从 UGS 的 source-conditioned metric 到非零 Weyl shear

### 7.3.1 为什么必须将“光学 shear”与“速度纤维边界 shear”分开

仓库中至少出现两种都被称为 shear 的对象，但它们不是同一个数学量：

- M4 的 optical shear 是 null screen deformation tensor 的 tracefree part \(\sigma_{AB}\)，是二维 screen 上的对称无迹张量；
- M7-2D4 的 fresh-\(d_2\) velocity-fibre boundary shear 是固定物理 birth-position 条件下，实际 source velocity fibre 的移动边界导数，例如
  \[
  \frac{d v_{d_2,x}^{\,\pm}}{d x_{d_2,x}}
  =-\frac{\lambda}{\epsilon s_\pm}\ne0.
  \tag{7.37}
  \]
  它证明新 primitive owner 产生非平凡 source-velocity response，但它本身不是 spacetime null optical tensor，也不能直接代替 Weyl screen shear。

M7-2D4 的价值是锁定真实 \(d_2\) owner、incoming-root chart 和同一 parent-conditioned source measure；M6E-3D/3F 再研究如何把相应的 source-conditioned velocity geometry提升成四维 event metric 及其 curvature/optics。

### 7.3.2 Stanford null constraint 的 shear-sensitive 形式

Stanford v1 §3.2 从 conformal cut metric
\[
q_{AB}=\varrho^2\bar q_{AB},
\qquad
\det\bar q=1
\tag{7.38}
\]
出发。由 torsionless null geometry，
\[
K_{AB}=E_B{}^\mu\nabla_A\ell_\mu,
\qquad
\Theta=q^{AB}K_{AB},
\qquad
\sigma_{AB}=K_{AB}-\frac12\Theta q_{AB}.
\tag{7.39}
\]
其约束等价写为
\[
\mathcal L_\ell\Theta
=-K_{AB}K^{AB}-R_{ab}\ell^a\ell^b,
\tag{7.40}
\]
\[
\mathcal L_\ell q_{AB}=2\sigma_{AB}+\Theta q_{AB},
\qquad
\Theta=\frac{2\mathcal L_\ell\varrho}{\varrho},
\tag{7.41}
\]
\[
\sigma_{AB}
=\frac{\varrho^2}{2}\mathcal L_\ell\bar q_{AB}.
\tag{7.42}
\]
在 affine、vacuum、twist-free 分支中，\(R_{ab}\ell^a\ell^b=0\)，并可化成
\[
\boxed{
\frac{d^2\varrho}{du^2}
+\frac{\varrho}{8}
(\partial_u\bar q)^{AB}\partial_u\bar q_{AB}=0.
}
\tag{7.43}
\]
设
\[
v=\frac{\varrho}{\varrho_S(y)},\qquad
v\in[\epsilon,1],
\tag{7.44}
\]
且初始斜率
\[
p_{\epsilon,y}=
\left.\partial_u\varrho\right|_{v=\epsilon}>0.
\tag{7.45}
\]
则 Stanford v1 (3.26a)–(3.26d) 给出
\[
\partial_v\log(\partial_u\varrho)
=-\frac{v}{8}
(\partial_v\bar q)^{AB}\partial_v\bar q_{AB},
\tag{7.46}
\]
\[
\partial_u\varrho=p_{\epsilon,y}e^{-\Xi_y(v)},
\tag{7.47}
\]
\[
\Xi_y(v)=
\frac18\int_\epsilon^v
s(\partial_s\bar q)^{AB}\partial_s\bar q_{AB}\,ds,
\tag{7.48}
\]
\[
p_{\epsilon,y}\,[u(v,y)-u(\epsilon,y)]
=\varrho_S(y)\int_\epsilon^v e^{\Xi_y(s)}\,ds.
\tag{7.49}
\]
由于 \(\bar q\) 是正定二维单位行列式度量，
\[
(\partial_v\bar q)^{AB}\partial_v\bar q_{AB}\ge0,
\qquad
\Xi_y(v)\ge0.
\tag{7.50}
\]
于是归一化 affine clock
\[
\boxed{
u_*(y)=p_{\epsilon,y}[u(1,y)-u(\epsilon,y)]
=\varrho_S(y)\int_\epsilon^1 e^{\Xi_y(v)}\,dv
}
\tag{7.51}
\]
会随 shear history 增大。若 conformal metric 在一个正长度区间内发生非平凡变化，则该区间对 \(\Xi\) 有正贡献；即使 shear 在后续区间消失，先前累积的 \(\Xi\) 仍保留在此后 clock 读数中。这正是 Stanford Figure 9 所强调的历史累积效应。

在 M4A 的 affine-flat round branch 上，\(\partial_u\bar q=0\)，因而 \(\Xi=0\)；非零 shear delay 则由本章的非平坦 source-conditioned geometry 产生。两种几何读出分别对应无剪切基线与剪切历史累积机制。

### 7.3.3 从 UGS 的 618D event-position fibre 得到局部 Bianchi-I metric

M6E-3E 先确定 618D \(d_2\) 的真实 owner 是 \(a_{99}\)，其 post-\(p_{99}\) affine segment 进入 D15 chart。它还修正并区分了两种条件化：

- M7-2D5A 的固定 birth-position fibre，以 \(\bar\ell_2\) 为条件；
- M6E-3F 的 event-position fibre，以 D15 当前自由飞行时刻 \(t\) 和 event coordinate \(u(t)\) 为条件。

两者的 conditioning sigma-fields 不同。M6E-3E 已给出正确物理时间和 coarea 转换，但也明确指出不能仅凭 coordinate map 就把 fixed-birth-position KKT kernel 认作 event-position conditional kernel。M6E-3F 因此直接在独立 current time 上重新作条件分解。

在其注册的 \(N=100\)、\(618=606+6+6\)、\(H_*\)、\(d_2\) narrow Palm source subcell 内，定义
\[
s_t=s_{99}+\frac{\lambda}{\epsilon}t,
\tag{7.52}
\]
\[
u(t)=\bar\ell_2+s_t(q_2-v_{99}^+)
+s_{99}(v_{99}^+-v_{99}^-),
\tag{7.53}
\]
而 future root vector 为
\[
r_2=u(t)+(s_2-s_t)(q_2-v_{99}^+),
\qquad |r_2|=1.
\tag{7.54}
\]
除非 \(s_t=s_2\)，否则 \(u(t)\ne r_2\)。将 root time 当作 current chart time 会改变所用的物理投影；M6E-3F 已将这两种时间分开。

其 event-position 条件速度支持在一个显式开 chart patch 上是一个仿射盒：
\[
\mathcal V^{\rm sub}_{t,u}
=v_*+\lambda\left(
[q_0-\delta,q_0+\delta]
\times[q_y^c-\delta/s_t,q_y^c+\delta/s_t]
\times[q_z^c-\delta/s_t,q_z^c+\delta/s_t]
\right),
\tag{7.55}
\]
其中 \(\delta=10^{-50}\)，\(q_y^c=(u_y-0.1)/s_t\)，\(q_z^c=u_z/s_t\)。其事件位置条件密度由原始插入密度经精确 coarea/Jacobian 因子推送：
\[
w_{h,t,u}^{\rm ev}(q)
=
\frac{w_h(\ell_2(q),q,s_2(q))}
{\Delta(q)\,\partial_{s_2}q_x(q)}
\mathbf1_{\mathcal V^{\rm sub}_{t,u}}(q),
\qquad
\Delta=s_2-s_t>0.
\tag{7.56}
\]
这里 \(w_h\) 保留原始 \(f_0\)、hard-core、D-star indicators 和 \(R_{2|1}\)；父级 Palm normalizer 仍为 \(\lambda_E(h)\)。事件位置 disintegration 的 coarea 因子不是新的 Palm normalizer。

盒的精确 outer Löwner ellipsoid 为
\[
Q_{\rm ev}(t,u)
=3\lambda^2\delta^2
\operatorname{diag}(1,s_t^{-2},s_t^{-2}),
\tag{7.57}
\]
八个角均为接触点，外 Löwner 乘子均为 \(3/8\)。相应 support-volume scale 是
\[
r_{\rm vol}^{\rm ev}(t,u)
=\lambda\delta\left(\frac6\pi\right)^{1/3}s_t^{-2/3}.
\tag{7.58}
\]
将 (7.57)–(7.58) 及 event-position centre \(c_{\rm ev}\) 代入同一类 source-generated metric constructor，
\[
g_{\rm ev}
=(r_{\rm vol}^{\rm ev})^2
\left[
-dt^2+
(dX-c_{\rm ev}dt)^TQ_{\rm ev}^{-1}
(dX-c_{\rm ev}dt)
\right],
\tag{7.59}
\]
再用其原生时间/坐标变换，得到 Bianchi-I 形式。令
\[
k_0=\left(\frac6\pi\right)^{1/3},
\qquad
\tau=3\epsilon\delta k_0s_t^{1/3},
\tag{7.60}
\]
则三向 scale factors 满足
\[
a_x(\tau)\propto\tau^{-2},
\qquad
a_y(\tau)=a_z(\tau)\propto\tau^4.
\tag{7.61}
\]
这不是人为指定的 lapse/shift：每个系数均由 (7.55)–(7.58) 的 source-conditioned centre、shape 和 support-volume scale 导出。

### 7.3.4 Weyl tidal tensor 导出非零 optical shear

M6E-3F 对 (7.59) 的四维曲率作显式计算：
\[
R^{(4)}_{\rm ev}=\frac{60}{\tau^2}>0,
\tag{7.62}
\]
\[
R_{\mu\nu}R^{\mu\nu}=\frac{1800}{\tau^4},
\qquad
R_{\mu\nu\rho\sigma}R^{\mu\nu\rho\sigma}
=\frac{2832}{\tau^4},
\qquad
C_{\mu\nu\rho\sigma}C^{\mu\nu\rho\sigma}
=\frac{432}{\tau^4}.
\tag{7.63}
\]
取局部正交 frame 中的 null direction
\[
k=e_{\hat0}+e_{\hat y},
\qquad
E_1=e_{\hat x},\quad E_2=e_{\hat z},
\tag{7.64}
\]
则 screen tidal matrix 为
\[
\boxed{
\bigl[C(E_A,k,E_B,k)\bigr]_{A,B}
=
\frac1{\tau^2}
\begin{pmatrix}
-9&0\\[2pt]0&9
\end{pmatrix}\ne0.
}
\tag{7.65}
\]
对由 regular vertex 发出的 twist-free null pencil，Jacobi matrix 满足
\[
D''(\eta)=-\mathcal R(\eta)D(\eta),
\qquad
D(0)=0,\quad D'(0)=I_2.
\tag{7.66}
\]
其顶点展开为
\[
D(\eta)=\eta I_2-\frac{\eta^3}{6}\mathcal R_0+O(\eta^4),
\tag{7.67}
\]
\[
B=D'D^{-1}
=\frac1\eta I_2-\frac{\eta}{3}\mathcal R_0+O(\eta^2).
\tag{7.68}
\]
取 tracefree part 并使用 Ricci contribution 在 screen 上为纯 trace，得
\[
\boxed{
\sigma^A{}_B(\eta)
=-\frac{\eta}{3}
\bigl[C^A{}_{kBk}\bigr]^{TF}
+O(\eta^2)
=
\frac{\eta}{\tau_0^2}
\begin{pmatrix}3&0\\0&-3\end{pmatrix}
+O(\eta^2)\ne0.
}
\tag{7.69}
\]
因为 \(D(\eta)=\eta(I+O(\eta^2))\)，其 screen determinant 在足够短的正 \(\eta\) 区间严格为正。因此存在一个局部开、caustic-free、且具有非零 shear 的 null patch。这一推导使用实际 Weyl tidal tensor，而不是把 velocity-fibre boundary derivative 直接命名为 spacetime shear。

M6E-3D 给出独立的 complementary calculation：在 fixed-birth-position 618D KKT fibre 的 leading support-volume/Löwner field 上构造非平坦四维 metric，得到非零 tracefree Weyl screen matrix和经修正归一化的 Sachs shear 展开。其 actual-root high-precision replay 保持非零 Weyl eigenvalues；但该文件同时明确限定：full KKT \(C^2\) outward interval enclosure、fixed-birth 与 D15 event-position conditional kernel identity、以及新 null pencil 的同源 M3/M5 pullback仍未由该计算本身给出。因此 M6E-3D 是独立固定出生位置几何计算，不能替代 M6E-3F 的独立时间 event-position disintegration。

M6E-3G/3H 则对固定厚度 D-star component 的两个可能 \(\delta_z\) 区间分别计算 Bianchi-I optical data。该文件没有给出 \(\delta_z\) 的数值，且后续 complete-parent envelope audit 已证明选定 D-star contact planes 不能直接充当完整 parent support 的 active faces。因此本章只把它作为条件性的局部补充，不用它建立 full-parent shear theorem。

### 7.3.5 非零 shear 对 Stanford clock 的实际作用

由 (7.42)，若 (7.69) 在一个正长度 null interval 上非零，则 \(\partial_u\bar q\) 在该区间不能恒等为零。于是 (7.48) 在该区间有严格正的积分贡献：
\[
\Xi_y(v_2)-\Xi_y(v_1)
=
\frac18\int_{v_1}^{v_2}
s(\partial_s\bar q)^{AB}\partial_s\bar q_{AB}\,ds>0
\tag{7.70}
\]
（沿相应 generator 的光滑正则参数化，且区间不包含 coordinate breakdown）。继而 (7.51) 的 integrand \(e^{\Xi_y}\) 严格增大，表示达到同一 cut-area element 需要更大的 affine clock。该贡献会继续保留在之后的 cut 上，即使后续局部 shear 回到零。

因此，UGS 已有的 source-conditioned non-flat optical calculation 给出 Stanford shear-to-clock mechanism 的几何核心：source-generated metric → nonzero Weyl screen anisotropy → nonzero null optical shear → positive shear-history term → increased affine clock。这里的推导没有将递归深度 \(n\) 改称为 affine time \(u\)：\(u\) 是由实际 null geodesic 的 affine normalization 定义，UGS generation index 仍然只是离散递归层。

本节的 event-position Bianchi-I 几何由以下三个相互衔接的数据层次描述：

1. (7.55) 的盒是注册 narrow Palm subcell 的精确条件支持，而不是已证明的完整 \(\mathsf I_{2|1}\) parent-conditioned event-position support。完整条件核可能含其它 source components，必须保留其混合质量并计算全体支持的闭包/凸包，不能把子分量盒当成整个母核。
2. event-position metric 的 source-derived Hilbert/Palatini–Holst response 与 M6 receiving 按同一 source-conditioned tangent 和 boundary data进行比较。
3. 在该非平坦 metric 上，M3 caps/corner、M5 joint data 与 D37 countable augmentation 分别由其实际嵌入、induced orientation 与完整 source kernel 定义。

上述数据分别对应 source-conditioned metric、field-equation receiving 与 characteristic-boundary realization，并由后续章节沿同一 source provenance 衔接。

M7-2D6E-H2-5D 对上述“局部条件纤维”与“完整 parent envelope”的区分给出了更强的定量复核。M7-2D4 的 fresh-\(d_2\) velocity-boundary derivative
\[
\frac{dv_{d_2,x}^{\pm}}{dx_{d_2,x}}
=-\frac{\lambda}{\epsilon s_\pm}
\]
与 M7-2D5B 在同一窄 Palm slice 上的 Löwner-centre derivative，经独立 \(1/s_2\) 区间比较后数值一致；但同一报告又从实际 \(f_0\)-positive broad 618D collar 构造了完整 regular support 的下界，证明窄 D-star 子盒的八个 outer-contact planes 在八个测试方向上都被严格超过：
\[
H_{\rm full}(h,0,u_0;n_\sigma)
\ge H_{D_*}(h,0,u_0;n_\sigma)
+\lambda\,(3.535530298618693\times10^{-13}) .
\tag{7.70a}
\]
因此，窄子盒上的 KKT 接触点和导数虽是正确的 selected-fibre 结果，却不能被赋值给完整 parent support envelope 的活动接触系统。完整 regular envelope 是对可数 first-root/C-O word cells 的 Borel support supremum；其 maximizing word cell/sequence、统一上界及 envelope derivative 仍须由完整源纤维论证确定。这里的结论不是否认非零 shear，而是准确说明：**局部非零 shear 几何已构造，完整母源上的统一非平坦度规/光学场不能由窄条件分量的 KKT 导数直接替代。**

## 7.4 M5：从同一 M2/M3/M4 几何生成完整 characteristic/cap/corner data

### 7.4.1 完整 characteristic package

M5 不引入新 null cone。它把 M2 coframe/metric、M3 boundary complex 和 M4 optical fields 组合成一个完整 package。对任意 \(s\in\mathsf G_{\rm reg}\)，定义
\[
\begin{aligned}
\mathfrak C_5(s)=
\bigl(&\mathcal H^-_s,\mathcal H^+_s,
\Sigma^-_s,\Sigma^+_s,S_s;\
q^\pm,\varrho_\pm,\Theta_\pm,\sigma^\pm,
\kappa_\pm,\zeta^\pm,\underline\chi^\pm,\\
&h^\pm,K^\pm,u^\pm,\nu^\pm;\
q_S,\ell_-,\ell_+,\text{frame},\text{orientation},\text{incidence}\bigr).
\end{aligned}
\tag{7.71}
\]
其中 \(\kappa_\pm\) 是 generator inaffinity，\(\zeta^\pm\) 是 null normal-bundle connection，\(\underline\chi^\pm\) 是 transverse null second fundamental form；这些字段都由同一 M2/M3 affine-flat geometry 算出，而不是被略去。

### 7.4.2 两张 null sheets 的 null-normal 与 transverse data

在平移坐标中，定义归一化 future null pair
\[
\ell_-=\frac{k_-}{r_s},
\qquad
\ell_+=\frac{k_+}{r_s}.
\tag{7.72}
\]
其内积为
\[
g_s(\ell_-,\ell_+)=-2.
\tag{7.73}
\]
由于 \(c_s,r_s\) 在同一 state 的 affine chart 上为常数且 \(n\) 沿 generator 不变，
\[
\kappa_\pm=0,\qquad
\nabla_{k_\pm}k_\pm=0.
\tag{7.74}
\]
由球面恒等式 \(n\cdot\partial_A n=0\) 与常系数连接，null normal-bundle one-form 为
\[
\zeta_A^\pm=0.
\tag{7.75}
\]
对 opposite null direction 求角向导数可得 transverse null second fundamental forms；其 trace 在 minus sheet 为 \(-2/R_-\)，在 plus sheet 为 \(+2/R_+\)，相应张量均为纯 trace。故 transverse data 也已固定，不存在未指定的 null normal derivative。

两张 sheet 的 Raychaudhuri constraint 已由 (7.28)–(7.30) 验证；ambient Riemann tensor 为零，故 Gauss、Codazzi 和 cross-null curvature constraints 同时成立。球面 cut 的 intrinsic scalar curvature 为
\[
{}^{(2)}R_\pm=\frac{2}{R_\pm^2},
\tag{7.76}
\]
与 (7.16) 一致。

### 7.4.3 Spacelike caps 与 null-cap matching

M3 的两张 spacelike caps 是
\[
\Sigma^-_s=
\{t=t_-+\delta_s,\ |x-x_c(t)|\le r_s\delta_s\},
\tag{7.77}
\]
\[
\Sigma^+_s=
\{t=t_+-\delta_s,\ |x-x_c(t)|\le r_s\delta_s\}.
\tag{7.78}
\]
其 future unit normal 和边界 outward spatial unit normal 为
\[
u=r_s^{-1}(\partial_t+c_s^i\partial_{x^i}),
\qquad
\nu=n^i\partial_{x^i}.
\tag{7.79}
\]
直接代入 (7.6) 得
\[
g_s(u,u)=-1,\qquad
g_s(\nu,\nu)=1,\qquad
g_s(u,\nu)=0.
\tag{7.80}
\]
caps 的 induced metric 与 extrinsic curvature 为
\[
h^\pm_{ij}=\delta_{ij},\qquad
K^\pm_{ij}=0.
\tag{7.81}
\]
每张 cap 的边界 sphere 半径均为 \(r_s\delta_s\)，于是
\[
q_{\partial\Sigma^-}
=r_s^2\delta_s^2\gamma
=q^-|_{t=t_-+\delta_s},
\tag{7.82}
\]
\[
q_{\partial\Sigma^+}
=r_s^2\delta_s^2\gamma
=q^+|_{t=t_+-\delta_s}.
\tag{7.83}
\]
null generator 与 cap normal frame 的匹配为
\[
k_-=r_s(u+\nu)
\quad\text{on }\partial\Sigma^-,
\tag{7.84}
\]
\[
k_+=r_s(u-\nu)
\quad\text{on }\partial\Sigma^+.
\tag{7.85}
\]
cap boundary 的 Euclidean mean curvature
\[
H=\frac{2}{r_s\delta_s}
\tag{7.86}
\]
与 null expansions 满足
\[
r_sH=\Theta_-|_{\partial\Sigma^-}
=\frac2{\delta_s},
\qquad
-r_sH=\Theta_+|_{\partial\Sigma^+}
=-\frac2{\delta_s}.
\tag{7.87}
\]
因此 null-cap matching 同时包含第一基本形式、extrinsic/normal data 和正确的 orientation sign，不是仅凭面积相等得出。

### 7.4.4 共同 null-null corner 与 boost normalization

共同 corner 为
\[
S_s=\{t=t_0,\ |x-x_0|=L_s\},
\qquad L_s=\frac{r_sT_s}{2}.
\tag{7.88}
\]
两张 null sheets 在此诱导相同的二维度量：
\[
q^-_{AB}|_{S_s}
=q^+_{AB}|_{S_s}
=L_s^2\gamma_{AB}.
\tag{7.89}
\]
因此
\[
A(S_s)=4\pi L_s^2.
\tag{7.90}
\]
共同 null pair 保留的 boost normalization 是
\[
g_s(\ell_-,\ell_+)=-2.
\tag{7.91}
\]
它连同 corner embedding、angular frame、orientation 和 incidence 一起作为 M5 数据保留，不在 M5 中提前 quotient out。由于 \(\delta_s=T_s/4\)，cap-boundary 与 corner area ratio 自动为
\[
\frac{A(\partial\Sigma^\pm)}{A(S_s)}
=
\frac{(r_s\delta_s)^2}{(r_sT_s/2)^2}
=\frac14.
\tag{7.92}
\]
这是 M3 selector 产生的几何恒等式，不是从独立 Minkowski fixture 搬来的参数。

### 7.4.5 M5 characteristic completeness：在声明解空间内的唯一重建

在 M2 affine-flat class 中，两张 sheet 的共同标记 generator velocities 为
\[
\vec k_-=c_s+r_sn,\qquad
\vec k_+=c_s-r_sn.
\tag{7.93}
\]
因为 M3 两张 sheet 使用相同的 angular label \(n\)，由两式相加、相减可恢复
\[
\boxed{
c_s=\frac12(\vec k_-+\vec k_+),\qquad
r_sn=\frac12(\vec k_--\vec k_+),\qquad
r_s=\left|\frac12(\vec k_--\vec k_+)\right|.
}
\tag{7.94}
\]
于是完整 characteristic pair 唯一确定
\[
g_s=-r_s^2dt^2+|dx-c_sdt|^2.
\tag{7.95}
\]
caps 和 corner 记录再确定截断位置、边界 incidence、orientation、normal frame 和 boost normalization。因此若两个 M2 affine-flat states 有相同的完整 M5 characteristic package，它们先由 (7.94) 具有相同的 \(c_s,r_s\)，再由 (7.95) 具有相同的 metric，且其 cap/corner embeddings 与 normal data 也相同。故重建映射在声明解空间上是 injective。

这个结论并不声称任意非零 radiative free data 都由零 shear characteristic package 反推出；在此 affine-flat class 内，两个 radiative polarizations 的确切值就是零，且该值已作为 characteristic data 显式记录。

### 7.4.6 M5 corner 到 M6 moment map 的精确输入

M8-UGS-09/10 将同一 M5 corner 与 M6B rotation charge 作了 source-root back-substitution。在注册的 N=101 \(R_\star=(M_D,\pi_\star,N=101,p=0,W2.w2)\) T/P branch 上，M3 selector 给出的 corner radius 和面积为
\[
L_\sigma=\frac{r_\star T_\sigma}{2}
=\frac{\lambda T_\sigma}{20000},
\qquad
A_\sigma=4\pi L_\sigma^2
=\frac{\pi\lambda^2T_\sigma^2}{10^8},
\quad \sigma\in\{T,P\}.
\tag{7.95a}
\]
将 M6B 的 Palatini–Holst corner moment map 作用于该 M5 corner，得到
\[
Q_{S_\sigma}[\lambda_N]
=-\frac{A_\sigma}{\kappa\gamma_H}
=-\frac{\pi\lambda^2T_\sigma^2}
{10^8\kappa\gamma_H}.
\tag{7.95b}
\]
相应 KKS orbit radius、period 和 spin selector 为
\[
\|\mathbf J_\sigma\|
=\frac{A_\sigma}{\kappa|\gamma_H|},
\qquad
\mathcal P_\sigma
=\frac{4\pi^2\lambda^2T_\sigma^2}
{10^8\kappa|\gamma_H|},
\tag{7.95c}
\]
\[
j_\sigma
=\frac{\pi\lambda^2T_\sigma^2}
{10^8\kappa|\gamma_H|\hbar},
\qquad 2j_\sigma\in\mathbb Z_{\ge0}.
\tag{7.95d}
\]
这说明 M5 的 corner 并不是只有一个拓扑交线：它携带后续 M6 charge/orbit construction 所需的面积、frame、orientation 和共同 corner embedding。

不过该 same-root audit 也精确保留选择器的未实例化部分：目前记录了 branchwise 的 M3 least-rational 时间 selector 公式及中心严格上界，却没有同时提供冻结的有理数枚举与数值 \(\epsilon/\lambda\) 来求出实际 \(k_\sigma,T_\sigma\)。故不能从上述公式擅自指定 \(A_\sigma\)、\(\mathcal P_\sigma\) 或具体整数/半整数 spin label，也不能未经 \(T_T=T_P\) 或 branch intertwiner 就指定一个共同 T/P spin sector。M6D 的 opposite-orientation joint cancellation 与 M6F 的 paired-\(dY\) representative rule 可在相应已登记 M5 boundary complex 上直接使用；这属于 M6 的后续边界输入，不是本章对完整一阶相空间的替代证明。

### 定理 7.2（UGS 内生 M5 特征—cap—corner 完备性）

对每一个 \(s\in\mathsf G_{\rm reg}\)，由第六章的 M2/M3 构造和本章 M4 optical fields 所定义的 \(\mathfrak C_5(s)\)，在 M2 affine-flat solution class 上满足：

1. 两张 null sheets 的 conformal cut、面积尺度、expansion、shear、affine normalization、inaffinity、normal-bundle connection 和 transverse null data 全部确定；
2. 两张 spacelike caps 的 \(h,K,u,\nu\) 全部确定，并与 null sheets 精确匹配；
3. 共同 corner 的 \(q_S\)、embedding、frame、orientation、boost normalization 与 incidence 精确匹配；
4. 特征数据到 \((c_s,r_s,g_s)\) 的重建映射 injective；
5. 整个 package 是完整状态的 Borel observable，并有 countable UGS genealogy extension。

**证明。** (7.71)–(7.76) 由 (7.14)–(7.25) 和常系数 M2 metric 直接计算；(7.77)–(7.87) 是 M3 cap embeddings 与 M2 metric 的拉回和法向分解；(7.88)–(7.92) 来自 M3 两 sheet 的共同中截面与 \(\delta_s=T_s/4\)；(7.93)–(7.95) 给出在指定 affine-flat solution class 中的显式逆映射。所有构造量都是完整状态字段和已建立的 Borel least-rational selector 的代数/光滑函数，故 package 是 Borel。child state \(s'=\mathbb G(s,z)\) 上从完整 \(s'\) 重新计算 \(\mathfrak C_5(s')\)，不要求 parent-child metric、diamond 或 characteristic tuple 相等；有限深度 prefix consistency 和 D32–D37/UGS-SW7 的 countable targetwise extension 因而适用。证毕。

## 7.5 完整 UGS 递归、测度与 residual 的不变量

M4/M5 的派生几何不改变其 primitive source record。特别地：

1. 原始 A0 source measure 与每个 context-specific denominator 保持原样；
2. actual continuation kernel 与 conditional law 不被 optical/characteristic map 替换；
3. primitive owner identity、owner-once genealogy、first-root history、D15 pointer/segment lineage 均保持；
4. D16 chart provenance、M2 coframe、M3 selector/endpoints 和 RN cocycle 不改变；
5. M4/M5 的 finite-depth geometric observables 是完整 D37 path 的 deterministic Borel augmentation；
6. terminal、no-birth、stopped、unresolved、defective、restart-pending、nonregular 和 geometry-unavailable destinations 都保留原始 type、mass、owner/history 和 denominator provenance。

对每一个 finite depth，向完整 path law 添加 \(\mathfrak O_4(X_j)\) 或 \(\mathfrak C_5(X_j)\) 只是确定性 Borel pushforward。其 prefix restriction 自动与原 D37 path measure 交换。之后应用 D32–D37/UGS-SW7 的 finite-to-countable promotion，得到沿 countable genealogy 的 tagged optical/characteristic fields。此处不声称 optical 或 characteristic package 单独形成 autonomous Markov chain，也不把 residual 作为失败分支删除或归零。

### 7.5.1 Parent-geometric germ、规范 patch 与 source-atlas residual

M4/M5 的几何载体并不是对一个抽象“事件点”随意指定邻域。UGS-001D15–D18 已经给出从共同 parent source geometry 生成局部几何 germ、再从该 germ 与实际 source-cell chart 生成唯一 patch 的完整路线。它使第六章 D15/D16 chart 与本章 M4/M5 optical/characteristic fields 之间具有规范的 source-native carrier，而不是由 T/P occurrence 各自选择一个方便的几何窗口。

令 \(\alpha_{\rm src,n}\) 表示共同 source quotient 所保留的 parent physical marks、primitive owner 及 ordered genealogy、branch-invariant physical-line/segment pointers、source context 与 generation depth。由同一 parent affine geometry 得到
\[
\mathscr L_n(\alpha_{\rm src,n})
=
\{L_{j,r}(\alpha;t)=a_{j,r}(\alpha)+tV_{j,r}(\alpha)\}_{(j,r)\in I_n}.
\tag{7.96a}
\]
对任意 source-native unordered segment pair \(e=(L,L')\)，令
\[
r_e=a_L-a_{L'},\qquad w_e=V_L-V_{L'},
\qquad
P_e(\alpha,t)=|r_e(\alpha)+tw_e(\alpha)|^2-\epsilon^2.
\tag{7.96b}
\]
在 regular incoming-root stratum 上，判别式、lower-root branch、incoming flux、slab membership 和 first-root ordering 给出带 source-ID 标签的 Borel 约束族；forbidden-set balls 及其 primitive owner provenance 也来自同一个 parent state。它们共同确定 regular source cell
\[
\mathcal C_n(\tau,\Gamma)
=
\{\alpha:\text{parent hard-core、first-root、incoming-root、
owner/segment-lineage 及当前 history-prefix 约束成立}\}.
\tag{7.96c}
\]

令 \(o(\tau)\) 为 ordered owner genealogy 指定的 anchor owner，\(x_o(\alpha)\) 为其共同物理位置；固定其余共同 source coordinates 后，取该 cell 的物理位置截面 \(\mathcal S_n(\alpha,\tau,\Gamma)\)。UGS-001D15 的规范 germ 是
\[
\boxed{
\kappa_n
=
\operatorname{Germ}_{0}
\left[
\epsilon^{-1}
\bigl(\mathcal S_n(\alpha,\tau,\Gamma)-x_o(\alpha)\bigr)
\right].
}
\tag{7.96d}
\]
D15 的定理是在已登记 regular finite semialgebraic source context 上成立：parent affine coefficients、anchor owner、forbidden-set centers 和约束系数为共同 source quotient 的 Borel functions 时，germ extractor 是 Borel；若 quotient 的每个纤维还固定上述 source/owner/segment lineage，则 germ 对该 quotient fibre 不变。若粗 quotient 删除了 parent physical mark、owner genealogy、segment pointer 或 forbidden-set provenance，现有定理不允许宣称同样的 fibre invariance；该部分保留为 typed geometric residual。

接下来不能把抽象 germ 单独当成固定尺度的 patch。D16 的引理 2.1 已证明：两个集合可以有相同的 anchor germ，却在任何预先指定的较大半径处有不同截面。因此 patch 的唯一性必须同时使用实际 parent chart/carrier。令 \(C_n(\alpha)\) 是 source chart 中承载同一 germ 的 regular cell，并令 \(\mathscr Q=(Q_1,Q_2,\ldots)\) 是全理论预先固定、无重复枚举、直径小于 \(1\) 的有理紧盒基。定义
\[
k_n(\alpha)=
\min\{k:Q_k\subset C_n(\alpha)\},
\qquad
A_n(\alpha)=a_n(\alpha)+\epsilon E_n(\alpha)Q_{k_n(\alpha)}.
\tag{7.96e}
\]
对 D16 声明的 regular finite-cell hypotheses（非空开 source-cell、Borel chart/anchor/frame 与有限个连续多项式严格符号约束），每个可行性谓词 \(Q_k\subset C_n(\alpha)\) 都是 Borel；可行集合非空时，自然数良序给出唯一最小 index。故
\[
A_n\text{ is Borel and unique},\qquad
\operatorname{diam}A_n(\alpha)
=\epsilon\operatorname{diam}Q_{k_n(\alpha)}<\epsilon.
\tag{7.96f}
\]
若不存在 admissible rational box，不伪造 patch，而是输出 GEOMETRIC_PATCH_UNAVAILABLE typed residual。

这里必须区分两种“least selector”：第六章 M3 的 least-rational \(T_s\) 选择的是因果菱形的时间/截断尺度；D16 的 \(\mathsf{Sel}_{\rm rat}\) 选择的是 parent source-cell 中的局部紧盒。前者决定 M3 null sheets/caps/corner 的参数，后者决定几何 germ 的规范承载 patch；它们都可数且 Borel，但目标空间、输入约束与输出类型不同，不能互相替代。

UGS-001D17 把 D16 从单个 regular cell 推广到可数 registered source atlas。将 cell family \(\{C_j\}\) 依固定 enumeration 作 disjointization，得到两两不交 Borel cells \(\widehat C_j\)。每个 cell 细分为 regular stratum \(R_j\) 与非正则/缺少 regular germ 的 \(N_j\)；在 \(R_j\) 中再依 selector 是否成功分为 patch-success \(S_j\) 与 geometric residual \(G_j\)。于是
\[
\Omega_{\rm atlas}
=
\underbrace{\bigsqcup_jS_j}_{\Omega_{\rm patch}}
\sqcup
\underbrace{\bigsqcup_j(G_j\sqcup N_j)}_{\Omega_{\rm geo-res}},
\tag{7.96g}
\]
并在原始共同第三代源测度上有精确 restriction identity
\[
\nu_3^Y|_{\Omega_{\rm atlas}}
=
\nu_3^Y|_{\Omega_{\rm patch}}
+
\nu_3^Y|_{\Omega_{\rm geo-res}}.
\tag{7.96h}
\]
这是同一个 \(\nu_3^Y\) 的可加性，不是对 patch 与 residual 分别归一化，也不要求 residual mass 为零。

UGS-001D18 在固定 common mother fibre、M-skeleton/\(\pi_*\)、有限标签与有限 slab 的 source atlas 上，使用 CCE-077/162A/255 的 word-free finite first-root recursor 和 D16 geometry selector，将 decorated W-history 分成几何 patch、regular receipt/geometry 数据与 typed defect 三类互斥 destination，且
\[
\boxed{
D_3(Y)
=
\nu_3^Y(\Omega_{\rm patch}^Y)
+\mathcal R_3^Y,
\qquad
\mathcal R_3^Y
=
\nu_3^Y\bigl((\Omega_{\rm patch}^Y)^c\bigr)\ge0.
}
\tag{7.96i}
\]
\(\mathcal R_3^Y\) 是同一母源同一 \(D_3(Y)\) 下保留的 residual mass；它不因“抽象 W-language 已穷尽”而变成零。跨不同 M-base、partition、graft 和 restart 的 mother atlas 仍须满足 G1–G5 的真实 overlap、endpoint、measure、selector/suffix 与 cocycle 兼容，不能把各 fibre 的 \(D_3(Y)\) 直接相加或称为已经完成一个 global mother-source gluing。

对 M4/M5 而言，这组 D15–D18 定理给出严格的规则：只在已有 regular source-cell、parent chart 与 receipt gate 上构造 optical/characteristic geometry；未认证、非正则、chart-unavailable 或 atlas-uncovered 的 source mass 保留在原 typed history/residual channel。M4/M5 的字段是完整 D37 source record 的确定性 Borel geometric augmentation，不会替换 \(K_n\)、改变 \(\nu_3^Y\)、引入新的分母，或把 residual 改名为一个 fictitious null face。

### 7.5.2 R1 frame transition 与 R3 state update

对同一 physical point 的 genuine R1 chart re-expression，M2A 已有 coframe pullback identity；其 frame transition 属于 \(SO^+(1,3)\)，保持 metric、orientation、time orientation 和所选 bivector branch。M4/M5 的 screen tensor、expansion、shear 与 characteristic tuple 按相应 pullback 自然变换。

对真实 R3 parent-to-child update，\(c_{s'}\)、\(r_{s'}\)、\(T_{s'}\) 和 boundary package 都可能变化。正确语句是：
\[
\mathfrak O_4(s')=\mathfrak O_4(\mathbb G(s,z)),
\qquad
\mathfrak C_5(s')=\mathfrak C_5(\mathbb G(s,z)).
\tag{7.96}
\]
这表示在完整 child state 上使用同一个 canonical constructor 重算，并不表示
\[
g_{s'}=g_s,\quad
\mathcal D_{s'}=\mathcal D_s,\quad
\mathfrak C_5(s')=\mathfrak C_5(s).
\tag{7.97}
\]
FGTM-01C 的 R1/R3 审计明确区分同源图册重表达与真实状态更新。故本章只使用 R1 上的 metric/frame naturality 与 R3 上的 full-state recursive recomputation，不虚构跨 generation isometry。

### 7.5.3 D15-to-M5 pullback 与 SW6 frontier 的非同一性

对注册的 N=101 T/P source cells，M8-H2 的 D15/M5 direct-pullback audit 证明：M3 selector margin 使整条 M5 null/cap/corner boundary 落在同一个 D15/D16 chart 中，且两个 null sheets 的 D15 preimage 有精确公式。这个结果是同一源状态上的几何 pullback，不是把任意 SW6 frontier 当成 M5 边界。

但 M8-H1–H4 第四阶段与 e23 pair-to-M5 incidence audit 同时给出明确的反向边界：在当前登记的 selector cell 上，实际 \(e_{23}\) contact pair 与该 M5 diamond 在时间上错开，空间中心相距 \(\epsilon\)，而已登记 causal diamond 的空间直径仅为 \(10^{-12}\epsilon\) 量级。因此，该 \(e_{23}\) pair 不属于这个 M5 boundary complex。换言之，**D15/M5 pullback 定理证明的是 M5 已有边界在 D15 chart 中的精确表示；它不证明任意后续 event pair 都由该 M5 边界接收。** 若某个接收/端点论证需要 \(e_{23}\) 作为实际 boundary input，必须另有 same-event、source-preserving 的 M6 boundary realization；不能把当前 M5 diamond 强行延伸来覆盖该 pair。

D15 relative-position point 与 SW6 的 \(d_2\)-centre point 由 D16 relative mark \(\epsilon u\) 联系。Q2 hard-core worldtube 的三维 frontier 与 M5 null sheet、constant-time cap 和二维 corner 分别具有不同维数与 incidence type；它们在 open patch 上保持各自的几何类型，M5 boundary complex 则由 M3 的内生 diamond 生成。

## 7.6 与 Stanford v1 的逐项接口

### 7.6.1 对应 §3.2：Null initial data

Stanford v1 §3.2 的 (3.20)–(3.25) 先定义 \(K_{AB}\)、\(\Theta\)、\(\sigma_{AB}\)，再用 Raychaudhuri 约束确定 \(\varrho\) 的沿线演化。本章的 (7.20)–(7.30) 是在 UGS 已生成的 M3 sheets 上直接得到的相同数据。其 (3.25f) 的二阶方程由 (7.32) 明确匹配。

Stanford 的 shear-sensitive integral (3.26)–(3.27) 则由本章 (7.46)–(7.51) 给出。M4A 的 affine-flat branch 对应 \(\bar q=\gamma\)、\(\Xi=0\) 的基线；M6E-3F 的 event-position non-flat selected-component geometry 提供局部非零 Weyl shear，并通过 (7.70) 产生正 shear-history contribution。两者共同说明 UGS 几何生成器有可区分的 shear-free 与 shear-sensitive 几何分支，且没有将其混作一支。

### 7.6.2 对应 §3.2 的 caustic 与相邻 diamond 机制

Stanford v1 §3.2 与 Figure 10 说明：当某个 null congruence 在到达目标 cut 前发生 focusing/caustic 时，可以用相邻 causal diamond 和新的截断边界接续局部几何描述。本章 M4A 的 (7.33)–(7.36) 给出每一个保留 M3 segment 的正面积与 no-caustic 结果；若实际 null geodesic 在更长的 shear-sensitive 延拓中出现 caustic，UGS 不会把已失去 regular embedding 的 segment 伪装为同一 regular chart，而是按完整状态类型和 source/history provenance 另取可用 event germ，或保留 geometry-unavailable/residual tag。相邻 patch 的实际接续仍要求同源 chart/frame/overlap receipt，不是仅凭两个 patch 名称相同就宣称 gluing。

### 7.6.3 对应 §3.6：Matching fields across subregions

本章 M5 的 null sheets、caps 和 corner 提供了 §3.6 所需的边界几何承载体：两侧要比较的对象是同一实际 cut/overlap 上的 pulled-back metric/coframe、connection 和相容的 characteristic data。M5 的同一 corner 归一化 \(g(\ell_-,\ell_+)=-2\) 及 cap/null matching (7.82)–(7.91) 是几何输入。

但不能将 M5 geometry existence 单独等同于所有子区域连接变量、edge-mode symplectic form、Hamiltonian boundary charge 和量子 gluing law。那些是 M6 及以后章节的证明对象；本章只建立它们所作用的 null/cap/corner carrier 与初始数据。

### 7.6.4 结果依赖顺序

本章在 Stanford 论文中的角色是建立以下 classical-input chain：
\[
\boxed{
\text{M2 metric/coframe}
\to
\text{M3 diamond and boundary complex}
\to
\text{M4 optical constraints}
\to
\text{M5 characteristic/cap/corner package}.
}
\tag{7.98}
\]
Stanford v1 后续 reduced phase space、edge-mode symplectic structure、Hamiltonian、observable algebra、Hilbert representation 和 amplitude finiteness 并未在本章预先使用；它们分别由后续 M6–M12 章节处理。

## 7.7 本章结论与下一章输入

本章已经从 UGS 完整递归链推出 M4 与 M5 所需的几何对象：

1. 从 M2 metric 和 M3 两张 null sheets 得到 M4 screen metric、area、expansion、shear、Raychaudhuri equation 与截断段上的 caustic exclusion；
2. 从同一 source-conditioned geometry 得到 M5 的 null normal、inaffinity、normal-bundle connection、transverse null data、spacelike caps、null-cap matching 和 common corner；
3. 在 M2 affine-flat class 中从完整 characteristic generators 反演 \((c_s,r_s)\)，证明该类中的 metric reconstruction injective；
4. 通过完整 child-state recomputation、Borel pushforward 和 D32–D37/UGS-SW7 得到 finite-to-countable recursive carry；
5. 以独立的 618D event-position selected-component metric 显示 UGS 源条件几何可产生 nonzero Weyl tidal shear，并按 Stanford v1 (3.26)–(3.27) 产生正 shear-history clock effect。
6. 由 D15–D18 将共同 parent source-cell germ、规范有理 patch、registered-atlas Borel 分解和固定母源 residual-mass identity 连接到 M4/M5 的实际几何载体；
7. 将 M5 corner 的面积与 frame/orientation 数据准确传递给 M6B charge/KKS 公式，同时保留 branchwise selector 数值与共同 spin-sector 的原始限制。

同时保留了必须明确的数学范围：M4A/M5A 的全载体量词是 UGS-generated regular Lorentzian event-germ carrier；M5 completeness 限定 M2 affine-flat class；M6E-3F 的非零 shear 是 selected Palm component 的 local geometric witness，而非完整 parent kernel 的 global metric 或其完整 M5/D37 extension；D15–D18 的全源残余身份只在固定母源/声明的 source-atlas 假设内成立，跨母源 G1–G5 gluing 另需真实 overlap；N=101 的 M5 pullback 不会自动接收 e23 pair。不同 conditioning sigma-fields、不同 source denominators 和全部 typed residual masses均保持原状。

**下一章，第八章 M6** 将从本章 M5 已给出的 \(e,\omega\)、两张 null sheets、caps、corner、normalization 和 characteristic data 出发，构造 first-order phase space、edge modes、presymplectic/symplectic structure、boundary current 与 corner charges。M6 不从 UGS 离散 generation index 直接定义 Hamiltonian time；其连续物理演化必须在对应的边界 Hamiltonian 和后续 Stone generator 中建立。

---

## 本章控制性仓库文献

### UGS 原始递归与几何载体
- [UGS Special Edition Part II — The Endogenous Structure of UGS](UGS-Special-Edition_Part-II_The-Endogenous-UGS-Structure_2026-12-09.md)
- [M1–M12 UGS Endogenous Proof Crosswalk](UGS-Special-Edition_M1-M12_UGS-Endogenous-Proof-Crosswalk_2026-12-09.md)
- [Chapter 6 — M1–M3: Endogenous Spacetime, Coframe and Causal Diamond](UGS-Special-Edition_Part-3_Chapter-6_M1-M3_Endogenous-Spacetime-Coframe-Causal-Diamond_2026-12-09.md)

### M3/M4/M5 直接控制性证明
- [GBC-U2-M3A — Source-Native Finite Causal Diamond](../gravity/GBC-U2-M3A_Source_Native_Finite_Causal_Diamond_2026-11-29.md)
- [GBC-U2-M3B — Global Finite-to-Infinite Causal-Diamond Promotion](../gravity/GBC-U2-M3B_Global_Finite_to_Infinite_Causal_Diamond_Promotion_2026-11-29.md)
- [GBC-U2-M4A — Global Null-Sheet Optics and Caustic Exclusion](../gravity/GBC-U2-M4A_Global_Null_Sheet_Optics_and_Caustic_Exclusion_2026-11-29.md)
- [GBC-U2-M4 — Mathematical Audit and Controlling Global Status](../gravity/GBC-U2-M4_Mathematical_Audit_and_Global_Status_2026-11-29.md)
- [GBC-U2-M5A — Global Characteristic, Cap and Corner Data Closure](../gravity/GBC-U2-M5A_Global_Characteristic_Cap_Corner_Data_Closure_2026-11-29.md)
- [GBC-U2-M5 — Mathematical Audit and Controlling Global Status](../gravity/GBC-U2-M5_Mathematical_Audit_and_Global_Status_2026-11-29.md)

### UGS source-native shear 与非平坦 optical extensions
- [GBC-U2-M7-2D4 — 618D Fresh-d2 Owner Velocity-Fibre Shear](../gravity/GBC-U2-M7_2D4_618D_Fresh_d2_Owner_Velocity_Fibre_Shear_2026-11-29.md)
- [GBC-U2-M7-2D6E-H2-5D — d2 Shear Reconciliation and Complete-Envelope Branch Gate](../gravity/GBC-U2-M7-2D6E-H2-5D_618D_d2_Shear_Reconciliation_and_Complete_Envelope_Branch_Gate_2026-12-01.md)
- [GBC-U2-M6E-3D — Leading 4D Curvature, Weyl Tidal Matrix and Local Optical-Shear Calculation](../gravity/GBC-U2-M6E-3D_Leading_4D_Curvature_Weyl_Tidal_and_Optical_Shear_2026-11-30.md)
- [GBC-U2-M6E-3E — d2 to D15 Event-Chart Pushforward and Conditional-Kernel Matching](../gravity/GBC-U2-M6E-3E_618D_d2_to_D15_EventChart_Pushforward_and_ConditionalKernel_Matching_2026-11-30.md)
- [GBC-U2-M6E-3F — Event-Position Conditional Box, Exact Löwner Ellipsoid and Bianchi-I Spacetime](../gravity/GBC-U2-M6E-3F_618D_EventPosition_Conditional_Box_Lowner_and_BianchiI_Field_2026-11-30.md)
- [GBC-U2-M6E-3G — Fixed-Thickness D-star Event Fibre and Curvature](../gravity/GBC-U2-M6E-3G_618D_FixedThickness_Dstar_EventFibre_Piecewise_Lowner_and_Curvature_2026-11-30.md)
- [GBC-U2-M6E-3H — D-star Event Metric Null-Boundary Optical Data](../gravity/GBC-U2-M6E-3H_Dstar_EventMetric_NullBoundary_OpticalData_and_CausticFreePatch_2026-11-30.md)

### D15–D18 source-geometric carrier, selector 与 residual-atlas theorems
- [UGS-001D15 — Canonical Parent-Geometric Germ Extraction](../UGS-001D15_PG3C_Canonical_Parent_Geometric_Germ_Extraction_2026-11-27.md)
- [UGS-001D16 — Germ-to-Patch Canonical Realization](../UGS-001D16_PG3D_Germ_to_Patch_Canonical_Realization_2026-11-27.md)
- [UGS-001D17 — All-Cell Regular/Residual Geometric Exhaustion](../UGS-001D17_PG3E_All_Cell_Regular_Residual_Geometric_Exhaustion_2026-11-27.md)
- [UGS-001D18 — Source-Atlas Exhaustion and Residual Mass Identification](../UGS-001D18_PG3F_Source_Atlas_Exhaustion_and_Residual_Mass_Identification_2026-11-27.md)

### R1/R3、D15 pullback 与 M5 boundary scope audits
- [UGS-FGTM-01C — M1–M5 Geometric Interface Reuse and R1/R3 Transition Audit](../FINAL/UGS-FGTM-01C_M1-M5_Geometric_Interface_Reuse_and_R1_R3_Transition_Audit_2026-12-03.md)
- [M8-H2 — D15/M5 Direct Pullback and SW6 Anchor Mismatch](../gravity/GBC-U2-M8-H2-EXT1-D15-M5-DIRECT-PULLBACK-AND-SW6-ANCHOR-MISMATCH-01_2026-12-06.md)
- [M6-BASE-IDENTITY-04B — SW6 Q2 Hard-Core Worldtube versus the M5 Boundary Complex](../gravity/GBC-U2-M6-BASE-IDENTITY-04B_SW6_Q2_HardCore_vs_M5_Boundary_Geometric_Nonidentification_2026-12-04.md)
- [M8 H1–H4 — Common-Kernel Domain and D15/M5 Receiving Fourth-Stage Back-Substitution](../gravity/GBC-U2-M8-H1-H4-KERNEL-DOMAIN-AND-D15-M5-RECEIVING-FOURTH-STAGE-01_2026-12-06.md)
- [M8-H2 — e23 Pair-to-M5 Incidence No-Go](../gravity/GBC-U2-M8-H2-EXT1-E23-PAIR-TO-M5-INCIDENCE-NOGO-01_2026-12-06.md)
- [M8-UGS-09 — Canonical-Root M5/M6 Charge Substitution and Spin-Selection Audit](../gravity/GBC-U2-M8-UGS-09_Canonical_Root_M5_M6_Charge_Substitution_and_Spin_Selection_Audit_2026-12-03.md)
- [M8-UGS-10 — N=101 D15/D16 Corner Selector and M6 Joint Substitution](../gravity/GBC-U2-M8-UGS-10_N101_D15_D16_Corner_Selector_and_M6_Joint_Substitution_2026-12-03.md)

### 后续 M11/M12 对 M3/M5 caps 的 source-native geometric reuse
- [M11–M12–M3/M5 Fixed-Cap Cylinder — Geometric Realization Theorem](../gravity/GBC-U2-M11-M12-M3M5-FIXED-CAP-CYLINDER-GEOMETRIC-REALIZATION-THEOREM-2026-12-08.md)
- [M11–M12–M3/M5 — Exact Fixed-Cut Cylinder Identification and Hamiltonian Back-Substitution](../gravity/GBC-U2-M11-M12-M3M5-M11-FIXED-CUT-EXACT-CYLINDER-IDENTIFICATION-AND-HAMILTONIAN-BACKSUBSTITUTION-2026-12-08.md)
- [M11–M12–M3/M5 — Oriented Cap-Sweep and M6 Representative Covariance](../gravity/GBC-U2-M11-M12-M3M5-ORIENTED-CAP-SWEEP-M6-REPRESENTATIVE-COVARIANCE-RECEIPT-2026-12-08.md)

### Stanford v1
- Stanford, arXiv:2611.34924v1, §3.2, equations (3.20)–(3.28), Figures 9–10; §3.6; Appendix A. The paper is treated here as the target-interface specification, not as a premise in the UGS derivations.


---

## 7.8 修订版本 1.2：M4–M5 原始接口全局闭合状态更新（2026-12-11）

> **控制性修订说明。** 本节为修订版本 1.2 的状态与结论补充。原 1.1 版光学计算、特征数据构造、边界匹配和公式全部保留；较早状态表若与本节不同，以本节及 2026-12-11 全接口交叉闭合登记为准。

**定理 7.8（M4–M5 的正则载体全局光学与特征边界闭合）。** 对 M3 所生成的 regular Lorentzian event-germ carrier 上两段截断 null sheets，M4 的 statewise Borel optical constructor、光学标量与剪切读出、caustic/conjugate-point exclusion 及 countable-depth promotion 对声明载体中的每个 admitted 状态成立，故 M4 为 `GLOBAL_PASS`。在 M2 affine-flat solution class 与精确 M3-truncated null-sheet/spacelike-cap/common-corner boundary complex 上，M5 的 characteristic/cap/corner package、匹配条件、声明类中的完备性与唯一性以及完整状态 Borel/递归提升均闭合，故 M5 为 `GLOBAL_PASS`。

[
oxed{M4=M5=\mathrm{GLOBAL\_PASS}}
]

**依赖与非扩张。** M4 接收本书第六章已经生成的同一度规、coframe、事件图表与截断 null-sheet segments；M5 接收 M2/M3/M4 的同源几何和精确 null/cap/corner 复形。此处不宣称任意 PSC 状态上的光滑光学结构、不宣称任意非零辐射自由数据或任意非线性真空 Einstein 特征问题的存在唯一性，也不把全局双曲性或 M6–M12 结论提前纳入 M4/M5。GBC-1A 独立 Minkowski fixture 不作为 UGS 内生证明的循环输入。

**控制性依据：** `GBC-U2-M4_Mathematical_Audit_and_Global_Status_2026-11-29.md`；`GBC-U2-M5_Mathematical_Audit_and_Global_Status_2026-11-29.md`；2026-12-11 全接口交叉闭合登记。
