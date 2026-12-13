# 第八章——M6：UGS 内生一阶相空间、Lorentz edge modes 与边界荷（修订版本 1.2）


> **Revision 1.2 — 2026-12-11 状态更新。** 本章保留修订版本 1.1 的主体结构、推导、公式与证明顺序；本版本仅增加本章末尾的最终闭合回代节。该节优先于正文中任何早期状态表述，并与 2026-12-11《M1–M12 原始定义全接口交叉闭合登记》保持一致。七章的最终状态均按各接口自己的原始定义、声明载体与 admitted domain 解释，不作超范围扩张。

**Part 3 — Endogenous Derivation of M1–M12**  
**Chapter 8 — M6: Endogenous First-Order Phase Space, Lorentz Edge Modes, and Boundary Charges**

系列：UGS Research Series · Special Edition 01  
研究分支：research/cce-088-first-connector-bridge  
前置章节：第六章 M1–M3；第七章 M4–M5。  
核心控制文件：M6-SC-001；M6A–M6F；M6 Original Proposition；M6 mathematical audit；D32–D37/UGS-SW7；M6-BASE-IDENTITY-01/02/03；SW6-M6-EDGE-LIFT-01。  
Stanford 对照：arXiv:2611.34924v1，§3.3–§3.6，特别是 (3.46)–(3.66)。

---

## 8.0.1 修订版本 1.1：从 UGS-generated boundary complex 到 M6 原始一阶 receiving 的定理

本节作为第八章的权威证明总成，明确 M6 接口的源端起点、变量类型、原始验收载体以及向 M7 的交接。M6 是第一阶相空间与边界接收接口；它本身不证明 M7 的物理解或 Newton 常数绝对归一化。

**定理 8.0（UGS 内生 Palatini–Holst 边界相空间与 M6 receiving）。** 设 \(X\) 是 D37 完整 UGS 状态，且第六、七章的正则几何读出在同一 source/owner/history record 上给出非退化 coframe \(e\)、M2 dual-Plebánski branch、M5 null/cap/corner complex 与实际 orientation/overlap。固定原始 Immirzi convention 和
\[
P_{IJ}(e)=\frac12\epsilon_{KLIJ}e^K\wedge e^L+
\gamma^{-1}e_I\wedge e_J,\qquad
L_{PH}=\frac1{2\kappa}P_{IJ}\wedge F^{IJ}(\omega).
\]
则在本章逐项声明的 regular affine/first-order domains 上，M6A–M6F 构成相容对象：bulk connection/coframe variation、extended boundary potential、Lorentz edge-frame extension、integrable corner charge、opposite-orientation joint constraint、non-flat first-order presymplectic current 与 paired-\(dY\) representative covariance。所有对象由同一个 UGS-generated \(e\)、同一 \(\omega\)、同一 M5 boundary complex 和同一原始 source record 确定。

**证明。**

第一步（coframe 到一阶动量）。由 M2 已证明的 \(e\) 及固定内部 orientation convention 定义 \(P(e)\)。这不是任意取一个 B-field；在 M2 dual-Plebánski branch 上，\(B_-=*_\eta(e\wedge e)\)，再以固定 Holst map 得到 \(P\)。M6 所用 bulk action 是在该源原生 coframe/connection 上评估的 Palatini–Holst functional。

第二步（bulk variation 与连接方程）。对
\[
S_{PH}[e,\omega]=(2\kappa)^{-1}\int_M P_{IJ}(e)\wedge F^{IJ}(\omega)
\]
作独立一阶变分：
\[
\delta S_{PH}=(2\kappa)^{-1}\int_M
\left(\delta P_{IJ}\wedge F^{IJ}
+P_{IJ}\wedge D_\omega\delta\omega^{IJ}\right).
\]
分部积分给出 bulk Euler terms \(E_I\) 与 \(D_\omega P_{IJ}\)，边界 presymplectic potential
\[
\theta_{M6}=(2\kappa)^{-1}P_{IJ}\wedge\delta\omega^{IJ}.
\]
由固定 \(\gamma\) 与非退化 coframe 分支上的 Holst map 可逆性，connection equation 与本章约定的 torsion/Cartan equation 相容。此处只在 M6 原始声明的 regular first-order carrier 上使用，不将某个 affine-flat 零曲率例子误说成任意状态上的完整平滑连接定理。

第三步（edge-frame 扩张）。边界上引入相对 Lorentz frame \(v\)，其变换为 \(v\mapsto h^{-1}v\) 并与 bulk connection 的 gauge action 同步。extended potential 是
\[
\Theta_\Sigma^{ext}
=\frac1{2\kappa}\int_\Sigma P_{IJ}\wedge\delta\omega^{IJ}
+\frac1{2\kappa}\int_{\partial\Sigma}
P_{IJ}(\delta v\,v^{-1})^{IJ}.
\]
第二项记录相对 frame 的 edge degree of freedom；\(\omega^v=v^{-1}dv\) 是 edge-frame connection，不是另造的 bulk curvature。

第四步（corner charge 与 joint）。对固定 field-independent \(\lambda\)，定义
\[
Q_S[\lambda]=-(2\kappa)^{-1}\int_S P_{IJ}\lambda^{IJ}.
\]
由 extended potential 的 contraction 直接得到该 moment map；在声明的积分性域中其 Hamiltonian variation exact，且
\[
\{Q[\lambda],Q[\mu]\}=Q[[\lambda,\mu]].
\]
两个相邻区域的共同 cut 使用同一个 pulled-back \(P\)，但诱导 orientation 相反，故
\[
Q_{S_L}[\lambda]+Q_{S_R}[\lambda]=0.
\]
这不是把两侧 charge 分别设为零，而是在 diagonal joint constraint 上作 quotient；相应约束为 first class。

第五步（一般 first-order tangent 与配对代表）。对完整的一阶变化 \((\delta e,\delta\omega)\)，
\[
\varpi(\delta_1,\delta_2)
=(2\kappa)^{-1}
(\delta_1P_{IJ}\wedge\delta_2\omega^{IJ}
-\delta_2P_{IJ}\wedge\delta_1\omega^{IJ}),
\]
在满足线性化方程的解上有 \(d\varpi=0\)。若 potential 作 admitted shift \(\theta\mapsto\theta+dY\)，则边界/edge representative 同步作 \(-\int_{\partial\Sigma}Y\) 的 paired compensation；由 Stokes 定理总 extended potential 与其 field-space exterior derivative 保持不变。未配对的 \(dY\) shift 不在本定理范围内。

第六步（递归和 provenance）。上述几何与边界输出都是完整状态上的派生读出。对真实 child \(X'=\mathbb G(X,\xi)\)，在 child complete state 上重新计算 \(e',\omega',P'\)、boundary complex 和 receiving data；不冻结 parent 几何。没有几何证书的 residual 仍保留原类型和 measure，不被解释为边界面。D37 finite-to-countable promotion 仅对相应声明 carrier 的 Borel/typed augmentation 进行。证毕。

M6 的几何、变分与边界对象在共同的 regular affine first-order carrier 上组成一个 source-native receiving package。M6A–M6E 给出 connection、edge-frame、corner 与非平坦协变 current；M6F 将固定边界代表与配对 (dY) compensation 纳入同一 extended phase space。Palatini–Holst 参数 (kappa,gamma) 按本章固定的作用量 convention 使用，并由第九章的 source-coupled variational analysis继续处理。

**向第九章的交接。** 第九章接收的具体数据是同一 source root 上的 \(e,\omega,P,F\)、source-compatible Hilbert pairing、M6 bulk/edge/corner/joint/paired-\(dY\) representative 及共同 admitted metric/first-order tangent。M7 再从原始 Gibbs source action 对同一 metric 作微分，构造 \(T_H\)，并在该同一 M6 receiving domain 上比较 source 与 geometry response。M6 自身不证明 \(T_H\) 的绝对尺度，也不以边界 charge 替代 Newton calibration。

**本章证明依据：** M2A、M5A、M6A–M6F；后文 §8.1–§8.11 展开全部定义与公式。

## 8.0 本章目标：同一 UGS 几何如何成为带边界自由度的一阶引力相空间

第六章由 UGS 完整状态递归生成 Lorentzian metric、coframe 与有限因果菱形；第七章在同一 M3 boundary complex 上生成 optical data、characteristic data、caps 与 corner。M6 现在要完成的不是再生成一套几何，而是回答：

**已由 UGS 生成的 tetrad、null boundary、caps 和 corner，如何唯一确定一个 source-native connection，并在其上建立一阶协变相空间、边界 frame 扩展、Lorentz moment map、joint matching 与固定代表的 gluing law？**

本章证明链为
\[
\boxed{
\begin{gathered}
X_n\xrightarrow{\mathbb G_n}X_{n+1}
\\
\Downarrow
\\
(e_s,\mathcal H_s^\pm,\Sigma_s^\pm,S_s)
\quad\text{由 M2/M3/M5 同一完整状态给出}
\\
\Downarrow
\\
\omega_s,\;P_s,\;F_s,\;T_s,\;\boldsymbol\theta_{\rm PH},
\;\boldsymbol\varpi_{\rm PH}
\\
\Downarrow
\\
\mathcal P_{\partial\mathcal R_s}
\ \text{与相对 Lorentz frame}\ v_s
\\
\Downarrow
\\
\Theta_{\Sigma}^{\rm ext},\ \Omega_{\Sigma}^{\rm ext},\
Q_S[\lambda],\ \mathcal J_S[\lambda]
\\
\Downarrow
\\
\text{M6 boundary closure and recursive naturality}.
\end{gathered}}
\tag{8.0}
\]

必须先说明两个基础约定。

第一，UGS 内生的是几何背景、边界载体、source/owner/history 与递归测度结构。M6 所使用的 Palatini–Holst 泛函及其常数 \(\kappa,\gamma\) 是本接口声明的第一阶引力变分数据；本章对该泛函直接变分，但不声称从 UGS 概率递归单独推导出该作用量形式或常数的数值。M2 的固定 Plebánski simplicity branch 与 coframe 给出该泛函的几何输入。

第二，M6 所说的“全局”始终相对于 UGS-generated regular Lorentzian affine carrier \(S_{\rm reg}^{\rm aff}\) 及其完整 D37 path law。不是任意 PSC 状态、所有 typed residual 或任意有限非平坦时空都被赋予同一个 Lorentzian boundary bundle。所有 residual、terminal、unresolved、restart-pending 和 geometry-unavailable 记录仍留在其原始类型与测度中。

## 8.1 从 UGS 自指递归到 M6 的共同几何背景

### 8.1.1 完整状态与唯一递归母核

仍从 D37 完整状态开始：
\[
X_n=(S_n,O_n,H_n^{\rm act},R_n^{\rm typed},
\Gamma_n,P_n,I_n,K_n,D_n).
\tag{8.1}
\]
内部观察 \(O_n\) 决定 source-conditioned entrance，而 \(\Gamma_n\) 记录 primitive owner 与 genealogy。单一步骤是
\[
X_{n+1}=\mathbb G_n(X_n,\xi_{n+1}),
\qquad
\xi_{n+1}\sim\Lambda(\mathcal O_n(X_n),d\xi),
\tag{8.2}
\]
\[
K_n(X_n,B)
=\int \mathbf1_{\{\mathbb G_n(X_n,\xi)\in B\}}
\,\Lambda(\mathcal O_n(X_n),d\xi).
\tag{8.3}
\]
M6 不引入新的随机 source、独立连接 kernel 或独立 boundary-event generator。它只把已经存在的完整状态映射为一组带类型的几何—变分 observable。

### 8.1.2 M2 coframe 与 M5 boundary complex

对声明的 regular affine carrier 中任意 \(s\)，第六章 M2 给出
\[
e_s^0=r_sdt,\qquad
e_s^i=dx^i-c_s^i\,dt,\qquad r_s>0,
\tag{8.4}
\]
以及
\[
g_s=\eta_{IJ}e_s^I\otimes e_s^J
=-r_s^2dt^2+|dx-c_sdt|^2.
\tag{8.5}
\]
这里 \(c_s,r_s\) 在每个 state 的 affine event chart 上为常量。第七章 M5 给出同一个状态上的
\[
\partial\mathcal R_s
=\mathcal H_s^-\cup\mathcal H_s^+
\cup\Sigma_s^-\cup\Sigma_s^+,
\qquad
S_s=\mathcal H_s^-\cap\mathcal H_s^+,
\tag{8.6}
\]
以及 cap/null incidence、共同 corner、orientation 和 normalized null pair
\[
\ell_-=\frac{k_-}{r_s},\qquad
\ell_+=\frac{k_+}{r_s},
\qquad
g_s(\ell_-,\ell_+)=-2.
\tag{8.7}
\]
对两侧共享的同一几何界面，M5 pullback 识别同一 induced metric、coframe 与共同 frame；区域诱导方向相反。

这是 M6 的核心输入。连接、momentum bivector、edge frame 和 corner charge 全部在 (8.4)–(8.7) 的同一 state、同一 source root 和同一 boundary incidence 上构造。

## 8.2 M6A：从 UGS coframe 推导唯一 torsion-free connection

### 8.2.1 Connection 不是外部赋值

M2 coframe 的各分量在声明 affine chart 上是常系数一形式：
\[
de_s^0=0,\qquad de_s^i=0.
\tag{8.8}
\]
torsion-free Cartan equation 为
\[
T_s^I=de_s^I+\omega_s{}^I{}_J\wedge e_s^J=0.
\tag{8.9}
\]
由于 \(e_s\) 非退化，metric-compatible torsion-free connection 唯一。由 (8.8)–(8.9) 得
\[
\boxed{\omega_s^{IJ}=0.}
\tag{8.10}
\]
故
\[
F_s^{IJ}=d\omega_s^{IJ}
+\omega_s{}^I{}_K\wedge\omega_s^{KJ}=0,
\qquad T_s^I=0.
\tag{8.11}
\]
这不是把一个方便的平坦连接独立地添加给 UGS；它是由 UGS 已生成的 M2 tetrad 经 Cartan equation 唯一决定的 Levi-Civita spin connection。

对同一 affine-family tangent，
\[
\delta_{\rm aff}e^0=(\delta r)\,dt,\qquad
\delta_{\rm aff}e^i=-(\delta c^i)\,dt,
\tag{8.12}
\]
其中 \(\delta r,\delta c^i\) 在 chart 上不依赖时空坐标。因此 \(d(\delta_{\rm aff}e^I)=0\)。对 (8.9) 作变分，并使用 \(\omega_s=0\)，有
\[
d(\delta_{\rm aff}e^I)
+\delta_{\rm aff}\omega^I{}_J\wedge e_s^J=0.
\tag{8.13}
\]
非退化 coframe 的唯一解是
\[
\boxed{\delta_{\rm aff}\omega_s^{IJ}=0.}
\tag{8.14}
\]
此结论在该限制 affine tangent family 的整个 chart 上成立。

### 8.2.2 Palatini–Holst momentum、potential 与 restricted presymplectic pullback

定义
\[
P_{IJ}(e)
=\frac12\epsilon_{KLIJ}e^K\wedge e^L
+\frac1\gamma e_I\wedge e_J,
\tag{8.15}
\]
并采用本章固定的 Palatini–Holst Lagrangian
\[
L_{\rm PH}=\frac1{2\kappa}P_{IJ}\wedge F^{IJ}.
\tag{8.16}
\]
标准 bulk potential 为
\[
\boldsymbol\theta_{\rm PH}(\delta)
=\frac1{2\kappa}P_{IJ}\wedge\delta\omega^{IJ}.
\tag{8.17}
\]
由 (8.14) 得
\[
\boldsymbol\theta_{\rm PH}|_{\mathcal V_{\rm aff}}=0.
\tag{8.18}
\]
其 field-space exterior derivative为
\[
\boldsymbol\varpi_{\rm PH}(\delta_1,\delta_2)
=\frac1{2\kappa}
\left(
\delta_1P_{IJ}\wedge\delta_2\omega^{IJ}
-\delta_2P_{IJ}\wedge\delta_1\omega^{IJ}
\right).
\tag{8.19}
\]
在 (8.12) 所声明的 fixed-frame affine family 上，
\[
\boxed{\boldsymbol\varpi_{\rm PH}|_{\mathcal V_{\rm aff}}=0.}
\tag{8.20}
\]
Palatini 与 Holst 两个部分分别满足该限制，不是通过忽略 Holst 项得到。

### 8.2.3 Restricted zero current 与 full first-order current 并不矛盾

M6A 的 (8.20) 只说明 covariant presymplectic form 在一个特定、较小的 affine-family tangent 子空间上的拉回为零。它不意味着完整引力相空间的 symplectic current 为零。

M6E 在同一个 UGS background 上考虑独立一阶变量 \((e,\omega)\) 的完整 first-order tangent。直接变分 (8.16)：
\[
\delta L_{\rm PH}
=E_I\wedge\delta e^I
-\frac1{2\kappa}DP_{IJ}\wedge\delta\omega^{IJ}
+d\boldsymbol\theta_{\rm PH}(\delta),
\tag{8.21}
\]
其中 \(E_I=0\) 是 tetrad equation，而
\[
DP_{IJ}=0
\tag{8.22}
\]
是 connection equation。在非退化 tetrad 与声明的非自对偶参数范围内，(8.22) 等价于 torsion-free branch；在线性化层面，
\[
\delta(DP_{IJ})=0,\qquad \delta E_I=0.
\tag{8.23}
\]
由 (8.19)，完整 tangent space 上保留一般非零 \(\delta\omega\)，其 current 不必为零：
\[
\boxed{
\boldsymbol\varpi_{\rm PH}(\delta_1,\delta_2)
=\frac1{2\kappa}
(\delta_1P_{IJ}\wedge\delta_2\omega^{IJ}
-\delta_2P_{IJ}\wedge\delta_1\omega^{IJ}).
}
\tag{8.24}
\]
在两组 on-shell linearized solutions 上，反对称化二次变分给出
\[
d\boldsymbol\varpi_{\rm PH}(\delta_1,\delta_2)=0.
\tag{8.25}
\]
因此 M6A 与 M6E 的关系是标准的子空间限制关系：
\[
T\mathcal V_{\rm aff}
\subset T_{\rm PH}^{(1)}(e_s,\omega_s),
\qquad
\boldsymbol\varpi_{\rm PH}|_{T\mathcal V_{\rm aff}}=0,
\tag{8.26}
\]
而完整线性化一阶切空间仍保留其非平凡 pairing。M6E 是基于该 UGS background 的 first-order tangent theorem，不是另行声称已经生成一个有限非平坦 UGS child background。

## 8.3 M6B：从 M5 normal/screen geometry 内生生成 Lorentz edge-mode bundle

### 8.3.1 Reference boundary frame 由 M2/M5 决定

在 null sheet 上由 M5 normalized pair 定义
\[
U=\frac{\ell_-+\ell_+}{2},
\qquad
N=\frac{\ell_--\ell_+}{2}.
\tag{8.27}
\]
由 (8.7) 可验证
\[
g(U,U)=-1,\qquad g(N,N)=1,\qquad g(U,N)=0.
\tag{8.28}
\]
screen plane 是 normal plane \(\operatorname{span}(U,N)\) 的正交补。对每个 regular angular chart 选 oriented orthonormal screen dyad \((E_1,E_2)\)，于是
\[
\mathcal F_{\alpha,s}=(U,N,E_{1,\alpha},E_{2,\alpha})
\tag{8.29}
\]
是一个 oriented orthonormal frame。其在 M2 internal frame 中的分量给出
\[
\Lambda_{\alpha,s}\in SO^+(1,3).
\tag{8.30}
\]
在 chart overlap 上，
\[
\Lambda_{\beta,s}
=\Lambda_{\alpha,s}h_{\alpha\beta,s},
\qquad h_{\alpha\beta,s}\in SO(2)_{\rm screen}.
\tag{8.31}
\]
这里使用的是已有 screen metric 的 frame bundle；不假设在整个球面 \(S^2\) 上存在一个全局 smooth tangent dyad。

因此 M6B 的 reference boundary-frame bundle 是 M5 已生成的 normal/screen splitting
\[
TM|_B=\mathcal N_B\oplus\mathcal S_B
\tag{8.32}
\]
的 oriented frame bundle。它不新增 metric、normal、cut、endpoint 或 boundary incidence。

### 8.3.2 Relative Lorentz frame 是相空间扩展坐标，不是新的随机 source

在 reference frame bundle 上引入 relative Lorentz frame
\[
v_{\alpha,s}:U_\alpha\cap B\longrightarrow SO^+(1,3),
\tag{8.33}
\]
并令 physical boundary frame 为
\[
\widehat\Lambda_{\alpha,s}
=\Lambda_{\alpha,s}v_{\alpha,s}.
\tag{8.34}
\]
\(v=1\) 恢复 M5-adapted reference frame；一般非恒定 \(v(x)\) 记录 boundary frame 相对 bulk frame 的真实变化。

这一点必须明确：\(\Lambda_{\alpha,s}\) 及其 transitions 是 UGS M2/M5 几何内生生成的；\(v\) 是在边界变分相空间中加入的 relative-frame coordinate。它不是新的 UGS source mark，也不被当作一个有自身 probability kernel 的随机场。这样才能同时保留 UGS 原始几何与边界 edge-mode 变分自由度。

采用 M6B 左作用约定
\[
e\mapsto ge,\qquad
\omega\mapsto g\omega g^{-1}+g\,dg^{-1},
\qquad v\mapsto gv.
\tag{8.35}
\]
定义 dressed fields
\[
e^v=v^{-1}e,\qquad
\omega^v=v^{-1}\omega v+v^{-1}dv.
\tag{8.36}
\]
在同时变换下它们不变。对 UGS affine-flat background，
\[
\boxed{\omega_s^v=v^{-1}dv,\qquad
F[\omega_s^v]=v^{-1}F[\omega_s]v=0.}
\tag{8.37}
\]
因此 relative boundary frame 可以有非平凡 Maurer–Cartan connection，即使 bulk canonical frame 中 \(\omega_s=0\)；这不等于给 bulk 添加新的 curvature source。

### 8.3.3 Extended Palatini–Holst potential

对三维 hypersurface \(\Sigma\) 与二维 corner \(S=\partial\Sigma\)，M6B 选择
\[
\boxed{
\Theta_\Sigma^{\rm ext}
=\frac1{2\kappa}\int_\Sigma P_{IJ}\wedge\delta\omega^{IJ}
+\frac1{2\kappa}\int_S
P_{IJ}(\delta v\,v^{-1})^{IJ}.
}
\tag{8.38}
\]
第二项是独立定义在二维 corner 上的 field-space 1-form；它不是将 bulk spacetime 3-form 错误地拉回二维面后积分。记
\[
\chi=\delta v\,v^{-1}.
\tag{8.39}
\]
右 Maurer–Cartan identity 给出
\[
\delta\chi=\frac12[\chi,\chi],
\tag{8.40}
\]
故 edge presymplectic contribution 为
\[
\boxed{
\Omega_S^{\rm edge}
=\frac1{2\kappa}\int_S
\left(\delta P_{IJ}\,\chi^{IJ}
+\frac12P_{IJ}[\chi,\chi]^{IJ}\right).
}
\tag{8.41}
\]
它与 bulk \(\delta P\wedge\delta\omega\) term 共同构成 extended presymplectic form。此处不要求 presymplectic form 已经非退化；edge mode 的引入是扩展相空间而非自动完成 gauge reduction。

## 8.4 M6C：Lorentz corner moment map 的可积性与代数

对 field-independent boundary parameter
\[
\lambda:S\to\mathfrak{so}(1,3)
\tag{8.42}
\]
并保持 corner embedding/orientation 固定，M6B edge action 的 moment map 为
\[
\boxed{
Q_S[\lambda]
=-\frac1{2\kappa}\int_S P_{IJ}\lambda^{IJ}.
}
\tag{8.43}
\]
变分得到
\[
\delta Q_S[\lambda]
=-\frac1{2\kappa}\int_S\delta P_{IJ}\lambda^{IJ}.
\tag{8.44}
\]
由于 \(\lambda\) 在 field space 中固定，右侧就是 (8.43) 的精确 field-space differential，因此 charge 可积。若 \(\lambda\) 依赖 \((e,\omega,v)\)，则
\[
\delta Q_S[\lambda]
=-\frac1{2\kappa}\int_S
(\delta P_{IJ}\lambda^{IJ}+P_{IJ}\delta\lambda^{IJ}),
\tag{8.45}
\]
不能省略第二项；本节的可积性命题不作 field-dependent parameter 的额外扩张。

Lorentz action 在 relative-frame bundle 上是 cotangent-lifted action，\(P\) 按 adjoint representation 变换，Lorentz pairing 不变。故
\[
\delta_\mu P=[\mu,P]
\tag{8.46}
\]
以及
\[
\delta_\mu Q_S[\lambda]
=-\frac1{2\kappa}\int_S
\langle[\mu,P],\lambda\rangle
=Q_S[[\lambda,\mu]].
\tag{8.47}
\]
于是
\[
\boxed{
\{Q_S[\lambda],Q_S[\mu]\}
=Q_S[[\lambda,\mu]].
}
\tag{8.48}
\]
在固定 M6B potential representative 下没有额外 central term。charge 同时包含 Palatini 与 Holst contribution：
\[
Q_S=Q_S^{\rm P}+Q_S^{\rm H},
\tag{8.49}
\]
\[
Q_S^{\rm P}[\lambda]
=-\frac1{4\kappa}\int_S
\epsilon_{KLIJ}e^K\wedge e^L\,\lambda^{IJ},
\tag{8.50}
\]
\[
Q_S^{\rm H}[\lambda]
=-\frac1{2\kappa\gamma}\int_S
e_I\wedge e_J\,\lambda^{IJ}.
\tag{8.51}
\]
normal-plane boost parameter 与 M5 corner area bivector 配对，因而在相应 parameter 分量非零时产生非零 corner charge；稳定子参数 annihilate the pulled-back bivector 时 charge 可为零。这是同一 \(P|_S\) 上的代数结果，不是另造一个面积泛函。

## 8.5 M6D：同源界面的 opposite-orientation joint constraint

取两个相邻区域 \(\mathcal R_L,\mathcal R_R\)，其共同界面为 \(S\)。M5 的同源 pullback 和共同 internal-frame identification 给出
\[
\iota_L^*P_{IJ}=\iota_R^*P_{IJ},
\tag{8.52}
\]
而诱导 orientation 满足
\[
\operatorname{or}(S_L)=-\operatorname{or}(S_R).
\tag{8.53}
\]
对于同一个 identified field-independent \(\lambda\)，(8.43)、(8.52) 与 (8.53) 直接推出
\[
\boxed{Q_{S_L}[\lambda]+Q_{S_R}[\lambda]=0.}
\tag{8.54}
\]
这不是令每一侧的 charge 单独为零，而是同一 momentum bivector 在两个相反诱导方向下的定向抵消。

gluing 前两侧可有独立 relative frame \(v_L,v_R\)。对角 Lorentz generator 为
\[
\mathcal J_S[\lambda]
:=Q_{S_L}[\lambda]+Q_{S_R}[\lambda].
\tag{8.55}
\]
matching constraint 是
\[
\boxed{\mathcal J_S[\lambda]=0
\quad\text{对所有 }\lambda:S\to\mathfrak{so}(1,3).}
\tag{8.56}
\]
结合两侧 M6C charge algebra，
\[
\boxed{
\{\mathcal J_S[\lambda],\mathcal J_S[\mu]\}
=\mathcal J_S[[\lambda,\mu]].
}
\tag{8.57}
\]
所以约束是 first class。施加约束并对角 quotient 后，保留的是两区域之间的 relative frame 数据。

M5 的 null-cap joints 与 null-null corner 已有同一 induced two-metric、normalized null pair 和 common internal frame，故 (8.52)–(8.57) 是实际 M3/M5 incidence 上的计算，不是一个抽象界面假设。对有限个相邻区域求和时，每个 internal interface 都成对出现、方向相反，内部 charge 项逐对抵消。

## 8.6 M6E：同一背景上的完整一阶协变 current 与守恒律

M6E 保留一阶变量 \((e,\omega)\) 独立，使用 (8.21) 的完整变分恒等式。其 field-space exterior derivative 给出 (8.24)。对两组 on-shell linearized solutions，二次变分的反对称性及 field equations (8.22)–(8.23) 导出
\[
d\boldsymbol\varpi_{\rm PH}=0.
\tag{8.58}
\]
若一个四维区域 \(\mathcal V\) 的边界由两个 homologous hypersurfaces \(\Sigma_1,\Sigma_2\) 与连接它们的 side-boundary pieces \(B\) 构成，Stokes theorem 给出
\[
\boxed{
\int_{\Sigma_2}\boldsymbol\varpi_{\rm PH}
-\int_{\Sigma_1}\boldsymbol\varpi_{\rm PH}
+\sum_{B\subset\partial\mathcal V}
\int_B\boldsymbol\varpi_{\rm PH}=0.
}
\tag{8.59}
\]
这是一条 bulk-plus-side-boundary symplectic-flux balance law。它并不要求每一个 side-boundary flux 单独为零。

还必须区分两类变分：
- M6A affine-family tangent 满足 \(\delta\omega=0\)，故 bulk current 在该子空间为零；
- M6E 的完整一阶线性化 tangent 一般有 \(\delta\omega\ne0\)，故必须保留 (8.24)，并使用 (8.58)–(8.59)。

因此 edge-mode contribution (8.41) 不是用来“修复”一个错误的零 current，而是把独立 boundary-frame degrees of freedom 加入同一一阶 variational framework；M6A、M6B、M6E 的变量范围不同而相互兼容。

## 8.7 M6F：固定边界代表与成对 \(dY\) compensation

固定 M6 variational representative：
\[
\theta_0=\frac1{2\kappa}P_{IJ}\wedge\delta\omega^{IJ},
\tag{8.60}
\]
并保留 M6B edge term (8.38)，不另加 GHY、null counterterm 或独立 corner action。考虑允许的局部 field-space 1-form \(Y\)，其值为 spacetime 2-form：
\[
\theta_Y=\theta_0+dY.
\tag{8.61}
\]
对 \(\Sigma\) 且 \(S=\partial\Sigma\)，Stokes theorem 给出
\[
\Theta_{\Sigma,Y}^{\rm bulk}
=\Theta_{\Sigma,0}^{\rm bulk}+\int_S Y.
\tag{8.62}
\]
若不配对，bulk potential 和 corner presymplectic form 都会发生变化；因此不能把任意 \(dY\) 说成天然无关。

M6F 定义配对后的 edge/corner representative：
\[
\Theta_{S,Y}^{\rm edge}
:=\Theta_{S,0}^{\rm edge}-\int_S Y.
\tag{8.63}
\]
于是
\[
\boxed{
\Theta_{\Sigma,Y}^{\rm bulk}
+\Theta_{S,Y}^{\rm edge}
=
\Theta_{\Sigma,0}^{\rm bulk}
+\Theta_{S,0}^{\rm edge}.
}
\tag{8.64}
\]
再取 field-space differential，total extended presymplectic form 也严格相等。故 (8.43)、(8.48) 与 (8.56) 的 charge/joint system 在该成对代表变换下保持不变。

若两个区域的局部代表不同，内部 interface 上的 \(Y_L-Y_R\) mismatch 正好由两侧按相反 orientation 的配对 corner terms 抵消。于是所有 finite M3 internal incidences 上都可逐面抵消，外边界只保留已经固定的 outer-boundary representative。

这条定理不覆盖 unpaired \(dY\) shift，也不宣称添加一个真正新的 boundary/corner action 后 variational problem 不变。它是在固定 action convention 下的 paired representative invariance。

## 8.8 M6 作为完整 UGS 递归的 Borel observable

### 8.8.1 完整状态上的同一构造器

把 M6 的所有对象打包为
\[
\begin{aligned}
\mathfrak C_6(s,v)=
(&e_s,g_s,\omega_s,F_s,T_s,P_s;\
\mathcal H_s^\pm,\Sigma_s^\pm,S_s,\text{orientation},\\
&\mathcal P_{\partial\mathcal R_s},v,\omega_s^v;\
\theta_{\rm PH},\varpi_{\rm PH},
\Theta^{\rm ext},\Omega^{\rm ext},Q_S,\mathcal J_S,[dY]_{\rm paired}).
\end{aligned}
\tag{8.65}
\]
其中 \(\mathcal P_{\partial\mathcal R_s}\) 的 reference section 来自 M2/M5，\(v\) 是其上的 relative-frame coordinate。每个 entry 都是已有 Borel state fields、chart maps、pullbacks、Lorentz group operations 或 compact-corner integrations 的函数。因此该 tuple 在已声明 regular carrier 上是 Borel observable。

### 8.8.2 D37 child recomputation，不冻结 parent geometry

对实际 child update
\[
s'=\mathbb G_n(s,z),
\tag{8.66}
\]
不把 parent 的 tetrad、corner、reference frame 或 connection 冻结到 child。应先从完整 child state 重新计算 M2/M3/M5，再构造 M6 tuple：
\[
\mathfrak C_6(s',v')
=\mathfrak C_6(\mathbb G_n(s,z),v').
\tag{8.67}
\]
其中 \(v'\) 通过 child boundary-reference bundle 的自然识别表达；若 child 的 owner、segment、chart 或 geometry type 已改变，则使用 child 自身的 typed destination 和实际 geometry，而不是把 parent frame 强行搬过去。

于是定义 child constructor
\[
\mathsf U_n^6(\mathfrak C_6(s,v),z)
:=\mathfrak C_6(\mathbb G_n(s,z),v'),
\tag{8.68}
\]
得到 exact recomputation identity
\[
\boxed{
\mathfrak C_6\circ\mathbb G_n
=\mathsf U_n^6\circ(\mathfrak C_6,\mathrm{id}).
}
\tag{8.69}
\]
这不是几何数据在 generations 之间保持数值不变，而是同一 source-native constructor 在每个完整 child state 上重新求值。

### 8.8.3 测度、RN 与 typed residual 不变量

由于 (8.65) 是完整状态的 deterministic Borel augmentation，加入 M6 tags 不改变原始 A0/UGS-II 源测度、state-dependent denominator、实际 continuation kernel、owner-once genealogy、first-root/history、D15 segment/pointer、RN cocycle 或 atlas provenance。有限深度 augmented laws 是原完整状态路径律的 Borel pushforwards；prefix compatibility 因确定性 augmentation 与原路径限制交换而保留。之后使用 D32–D37/UGS-SW7 已有 finite-to-countable promotion，在声明 regular carrier 上得到 countable genealogical extension。

terminal、no-birth、stopped、unresolved、defective、restart-pending、nonregular 与 geometry-unavailable destinations 不会被强行放入一个 Lorentzian boundary frame。其原始 type、owner/history、measure denominator 与正质量全部保留。M6 也不把 projected edge tuple 变成一个独立 autonomous Markov state；实际 child update 始终回到完整 D37 state。

## 8.9 Stanford v1 的逐项连接

### 8.9.1 §3.3：Edge modes、boundary frame 与 dressed observables

Stanford v1 §3.3 将边界 frame/edge variables 用于固定局部 Lorentz frame，并以沿 geodesic parallel transport 的 tetrad/connection 来定义在不同 geometry 中可比较的 observables。其 geometric purpose 是同时固定测量 event 与 polarization frame。

UGS M5 已由 null pair、caps、screen metric 与 common corner 构造 source-native reference frame；M6B 的 \(v\) 则将 relative boundary frame 从 bulk gauge quotient 中显式保留。dressed fields (8.36) 保证同时 Lorentz action 下 observable 不依赖纯 gauge frame 选择，而其 relative part 保留 boundary physical symmetry 和相应 moment map (8.43)。这为 Stanford 的 frame-dressed observable 提供 UGS 内生的 boundary bundle 与 edge coordinate。

### 8.9.2 §3.4：Reduced Hamiltonian 的 boundary-charge 输入

Stanford v1 §3.4 通过对一阶 action 作 foliation，并把 \(\omega=\omega_tdt+\omega_\Sigma\)、\(B=B_tdt+B_\Sigma\) 分解，得到 bulk symplectic potential 和 Hamiltonian；变分 temporal multipliers 后，约束成立时 Hamiltonian 化为 surface charge。其关键公式包括 (3.46)–(3.50)，并在移动 cap 情形下把 boundary displacement 的 surface term 与 canonical time evolution 区分。

M6 在 UGS 已生成的 M3/M5 boundary 上提供了与该结构匹配的几何前提：同一 tetrad 所确定的 \(P\)、同一 connection、同一边界 frame bundle、同一 corner moment map 与 oriented charge balance。M6 还明确区分固定 embedding 的 charge variation 与 moving-embedding tangent；后者不能仅由 M6C 的 fixed-corner moment map 代替。连续 Hamiltonian flow 与物理时间归一化将在 M11 中处理，本章不把离散递归深度 \(n\) 当成 Stanford 的时间参数。

### 8.9.3 §3.5：Metric reconstruction 与 frame-dressed measurement

Stanford v1 §3.5 使用 tetrad 和 spin connection 沿 geodesic transport frame，并通过 edge data 指定在何处、以何种 polarization 读取 radiative observable。其式 (3.58) 的关键结构是 geodesic deviation/variation 与 connection/tetrad variation相联系。

UGS M6 的 \((e,\omega,v)\) 正好给出这三个层次：M2 的 coframe 定义 metric；由 torsion-free condition 得到 \(\omega\)；M6B 的 \(v\) 固定 boundary-relative frame。对给定 D15 owner/segment 和 M5 corner，geodesic/event 与 frame 的 source identity 仍沿完整 state 保存，故后续可比较的 dressed tensor observable 不会只凭一个坐标标签就被当成同一物理测量。

### 8.9.4 §3.6：跨子区域 matching、opposite orientation 与 gluing

Stanford v1 §3.6 要求相邻子区域在 overlap 中匹配 parallel-transported Lorentz frames、tetrads、connections 和 null boundary data；其 (3.60)–(3.62) 给出 Lorentz transition、covariant constancy、三重 overlap cocycle 及 normal-frame/boost connection 的匹配。相邻区域对共享 cut 诱导相反 orientation，故 boundary boost charges 在 gluing 中成对抵消。随后 action 与 internal-boundary terms 按 (3.66) 一类关系组合。

UGS 的 M6D 从同一 M5 corner 的 \(P|_S\) 和 opposite induced orientations 推导 (8.54)–(8.57)；M6F 再确保不同 local potential representatives 的 \(dY\) mismatch 由 paired edge/corner term 抵消。M6B reference frame patching 与 M6D common-frame identification 提供 overlap 上的 frame transition 数据。三者共同为 Stanford 的 field matching 和 internal-boundary cancellation 建立 UGS source-native 版本。

### 8.9.5 同源递归要求

Stanford gluing 的几何 matching 不能只匹配一组 moment-map 数值。UGS 每次 genuine R3 parent-to-child update 都要在 child state 上重新计算 \((e,\omega,P,v,\Theta^{ext})\)；若某一侧进入 typed residual，不能将它伪装为已匹配的 regular Lorentzian side。这样才能同时保留：
\[
\text{same-source geometry}
+\text{same-owner incidence}
+\text{opposite orientation}
+\text{same representative}
+\text{complete-state recursion}.
\tag{8.70}
\]

## 8.10 定理汇总：M6 的同源一阶相空间与边界闭包

### 定理 8.1（UGS 内生连接与 restricted Palatini–Holst matching）

对声明的 UGS-generated regular Lorentzian affine carrier 中每个完整状态 \(s\)，M2 coframe (8.4) 唯一决定 torsion-free connection \(\omega_s=0\)、\(F_s=T_s=0\)。在 fixed internal-frame affine-family tangent 上有 \(\delta\omega_s=0\)，故 Palatini–Holst potential/current 的 restricted pullback 如 (8.18)–(8.20)。M3/M5 boundary pieces 的 connection restrictions 由同一 ambient connection 拉回，且各接口的 induced screen/normal-frame data 相容。

**证明。** 由 (8.8) 的 coframe closure 和非退化 tetrad 的 torsion-free Cartan equation (8.9)，唯一性给出 (8.10)，继而 (8.11)。对 Cartan equation 作 affine-family variation 得 (8.13)，非退化性给出 (8.14)。代入直接变分所得的 Palatini–Holst potential/current 得 (8.18)–(8.20)。因 M3/M5 pieces 是同一 spacetime embedding 的限制，各 piece connection 都是 \(\omega_s\) 的 pullback；M5 已固定的 induced frame 和 corner incidence 因而相容。证毕。

### 定理 8.2（UGS source-native Lorentz edge extension 与 corner moment map）

对同一 \(s\) 的 M5 boundary complex，(8.27)–(8.32) 唯一确定 patchwise reference boundary-frame bundle。其 relative Lorentz frame \(v\) 定义 extended field space (8.33)–(8.38)，并给出 dressed connection (8.37) 和 edge presymplectic contribution (8.41)。对 field-independent \(\lambda\) 和 fixed corner embedding/orientation，moment map (8.43) 可积并满足 Lorentz algebra (8.48)，同时保留 Palatini 与 Holst contributions。

**证明。** 由 M5 normalized null pair 与 screen geometry 构造正交 frame (8.27)–(8.31)，其 transition functions 由既有 screen frame bundle 确定。对该 reference bundle 扩展 relative Lorentz coordinate \(v\)，由 simultaneous left action 直接验证 dressed fields invariance，并由 Maurer–Cartan identity 计算 (8.41)。对 (8.43) 作 field-space variation 得 (8.44)；field-independent 参数使其 exact。cotangent-lifted Lorentz action和 adjoint covariance 给出 (8.46)–(8.48)。将 (8.15) 代入即得 (8.50)–(8.51)。证毕。

### 定理 8.3（UGS 同源 oriented joint matching 与 paired representative gluing）

若两个 M3/M5 regions 在实际 common interface 上具有同源 tetrad/momentum pullback 与相反 induced orientations，则 Lorentz charges 满足 (8.54)，diagonal constraint (8.56) 为 first class。对固定 M6 representative 的任意 admitted local \(dY\) shift，使用 paired corner compensation (8.63)，bulk-plus-edge potential 与其 field-space derivative 严格不变，故 charge/joint system 与 gluing law不变。

**证明。** (8.52)–(8.53) 代入同一个 moment map (8.43) 得 (8.54)，两侧 Lorentz algebra 相加得 (8.57)。另一方面，由 Stokes theorem 得 (8.62)，再使用 (8.63) 得恒等式 (8.64)；取 field-space exterior derivative即得 extended presymplectic invariance。内部 interfaces 上的 local representative mismatch 由 opposite orientation 与 paired corner terms 抵消。证毕。

### 定理 8.4（M6 complete-state recursive naturality）

将 M6 fields 与 boundary data 作为完整 UGS state 的 tagged Borel observable \(\mathfrak C_6\)。对每个真实 D37 child，按 (8.66)–(8.69) 从完整 child state 重算同一构造器，故 finite-depth path-law augmentation 保持 prefix consistency，并由 D32–D37/UGS-SW7 继承 countable targetwise promotion。所有原始 source/denominator/kernel/RN/owner/history/pointer 与 typed residual mass 保持不变。

**证明。** \(\mathfrak C_6\) 的组成是声明 regular charts 上的 Borel pullbacks、有限维 Lorentz operations、代数式和 compact-corner integrations，故为 Borel。child 更新后重新计算全部 M2/M5 fields、reference frame、edge mode 和 charges，定义 (8.68) 后 (8.69) 为逐项恒等。由 deterministic Borel pushforward 与原 D37 prefix restriction 交换，augmented laws 仍兼容；调用既有 D32–D37/UGS-SW7 countable promotion。typed nonregular/residual destinations不被错误赋予 regular boundary frame。证毕。

## 8.11 本章输出与第九章输入

本章从 UGS 已生成的 M2/M3/M5 geometry 出发，完成了以下同源构造：

- 由 coframe 推导唯一 torsion-free connection 与 M6A restricted presymplectic matching；
- 在同一 background 上保留完整 first-order tangent/current conservation，严格区分 restricted affine variations 与 full linearized variations；
- 从 M5 null/cap/corner normals 与 screen bundle 内生构造 Lorentz reference boundary frame；
- 以 relative-frame \(v\) 建立 extended potential 与 Lorentz edge-mode presymplectic contribution；
- 推导 field-independent corner charge 的 integrability、Lorentz algebra、opposite-orientation joint constraint 和 paired \(dY\) invariance；
- 通过完整 D37 child-state recomputation 将这些量作为 Borel observables 沿现有递归 path law 延拓。

下一章第九章 M7 将从同一 UGS 源根、已建立的 M6 boundary/phase-space pairing 和原始源响应出发，处理有限正 Newton coupling 与源—引力场的物理归一化。M6 中的 \(\kappa\) 仍是 Palatini–Holst interface functional 的声明参数；M7 必须单独给出其 source-native finite-positive coupling calibration，不能把“写下 \(G_N=\kappa/(8\pi)\)”本身当作归一化证明。

---

## 本章控制性仓库文献

### M6 原始命题与同源汇总定理
- [M6 Original Proposition — Global Closure and Independent Audit Package](../gravity/GBC-U2-M6_Original_Proposition_Global_Closure_and_Independent_Audit_Package_2026-11-30.md)
- [M6-SC-001 — Same-Source Palatini–Holst Covariant Phase-Space and Boundary Closure](../gravity/GBC-U2-M6_Same_Source_Covariant_Phase_Space_and_Boundary_Closure_2026-11-29.md)
- [M6 Mathematical Audit and Scoped Status](../gravity/GBC-U2-M6_Mathematical_Audit_and_Scoped_Status_2026-11-29.md)

### M6A–M6F 具体构造
- [M6A — Source-Native Connection and Boundary Presymplectic Matching](../gravity/GBC-U2-M6A_Source_Native_Connection_and_Boundary_Presymplectic_Matching_2026-11-29.md)
- [M6B — Source-Native Lorentz Edge-Mode Extension](../gravity/GBC-U2-M6B_Source_Native_Lorentz_Edge_Mode_Extension_2026-11-29.md)
- [M6C–M6F — Corner Charges, Joint Matching, Non-flat Variations and Boundary Compatibility](../gravity/GBC-U2-M6C_to_M6F_Corner_Charges_Joint_Matching_Nonflat_Variations_and_Boundary_Compatibility_2026-11-29.md)

### UGS source carrier、typed recursion 与边界下降
- [UGS Special Edition Part II — The Endogenous Structure of UGS](UGS-Special-Edition_Part-II_The-Endogenous-UGS-Structure_2026-12-09.md)
- [Chapter 6 — M1–M3: Endogenous Spacetime, Coframe and Causal Diamond](UGS-Special-Edition_Part-3_Chapter-6_M1-M3_Endogenous-Spacetime-Coframe-Causal-Diamond_2026-12-09.md)
- [Chapter 7 — M4–M5: Endogenous Optics and Characteristic Data](UGS-Special-Edition_Part-3_Chapter-7_M4-M5_Endogenous-Optics-Characteristic-Data_2026-12-09.md)
- [M6 BASE-IDENTITY-01 — Canonical Root to M6 Reduced Base Common-Domain Audit](../gravity/GBC-U2-M6-BASE-IDENTITY-01_Canonical_Root_to_M6_Reduced_Base_Common_Domain_Audit_2026-12-04.md)
- [M6 BASE-IDENTITY-02 — Typed Physical-Edge to M6 Boundary Descent](../gravity/GBC-U2-M6-BASE-IDENTITY-02_Canonical_Root_Typed_Physical_Edge_to_M6_Boundary_Descent_2026-12-04.md)
- [M6 BASE-IDENTITY-03 — Finite-to-Infinite Typed Carry and Geometric Promotion Obstruction](../gravity/GBC-U2-M6-BASE-IDENTITY-03_Finite_to_Infinite_Global_Typed_Carry_and_Geometric_Promotion_Obstruction_2026-12-04.md)
- [SW6-M6-EDGE-LIFT-01 — Same-Source Event/Owner-Segment to Boundary-Bundle Audit](../Final/GBC-U2-SW6-M6-EDGE-LIFT-01_SameSource_EventOwner_Segment_to_M6_BoundaryBundle_Audit_2026-12-04.md)

### Stanford v1
- Stanford, arXiv:2611.34924v1, §§3.3–3.6; especially (3.46)–(3.66), boundary frame dressing, reduced Hamiltonian surface charge, covariant symplectic current, overlap matching, orientation cancellation and gluing.


---

## 8.8 修订版本 1.2：M6 原始接口全局闭合状态更新（2026-12-11）

> **控制性修订说明。** 本节统一 1.2 版 M6 状态标签。前文对 M6A–M6F 的逐项变分、边界代表、角电荷与配对 (dY) 计算不作重算或删改；早期 aggregate `PASS_SCOPED` 仅作为历史审核用语，最终状态以本节为准。

**定理 8.8（M6 在完整声明仿射平坦正则载体上的全局闭合）。** 在 M2 affine-flat regular Lorentzian carrier 及同源 M3/M5 boundary complex 上，完整 M6 reduced two-form 及其 bulk、edge、moving-cut、corner、joint、interface 和 paired-(dY) receiving representatives 满足原始定义要求的闭性、非退化性与边界兼容性；其 D37 递归路径律上的载体全局提升成立。因此
[
oxed{M6=\mathrm{GLOBAL\_PASS}}
]
其中 GLOBAL 严格相对于完整声明的 affine-flat regular carrier 及其递归路径律。

**限定不可删去。** M6 原始闭合不要求非平坦／辐射扩展，不声称每一个形式一阶切方向都由 UGS 源生成，不把 reference-frame extension 坐标 (v) 当作 UGS 随机场，也不把 paired-(dY) 恒等式扩大为任意新增边界作用量的不变性。Palatini–Holst 泛函及其 (kappa,gamma) 仍是原始接口所声明的数据；本定理不声称从 UGS 单独推导该泛函或参数。

**控制性依据：** `GBC-U2-M6_Original_Proposition_Global_Closure_and_Independent_Audit_Package_2026-11-30.md` §9 允许的 carrier-relative strengthening，以及 2026-12-11 全接口交叉闭合登记。
