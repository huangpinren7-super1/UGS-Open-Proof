# 第十二章——M11–M12：UGS 内生连续时间生成元、Stone 谱测度与有限收缩（修订版本 1.3）

> **Revision 1.3 (2026-12-13) — M12 Stage III proof provenance correction.** The original LQ-5 closure is proved by the UGS-native admitted Hilbert-algebra/PVM construction from M8, M9, M11 and Stage II. The target paper's Appendix E.2 is not a proof premise. No untruncated Euclidean heat-trace finiteness is claimed as part of original M12.


> **Revision 1.2 — 2026-12-11 状态更新。** 本章保留修订版本 1.1 的主体结构、推导、公式与证明顺序；本版本仅增加本章末尾的最终闭合回代节。该节优先于正文中任何早期状态表述，并与 2026-12-11《M1–M12 原始定义全接口交叉闭合登记》保持一致。七章的最终状态均按各接口自己的原始定义、声明载体与 admitted domain 解释，不作超范围扩张。


**Part 3 — Endogenous Derivation of M1–M12**  
**Chapter 12 — M11–M12: Endogenous Continuous-Time Generator, Stone Spectral Measure, and Finite Contraction**

系列：UGS Research Series · Special Edition 01  
研究分支：research/cce-088-first-connector-bridge  
前置章节：Part II UGS 内生结构；第六章 M1–M3；第七章 M4–M5；第八章 M6；第九章 M7；第十章 M8；第十一章 M9–M10。  
核心控制文件：D37/UGS-SW1–SW7；M3/M5 fixed-cap cylinder realization；M11 exact fixed-cut cylinder identification and Hamiltonian back-substitution；oriented cap-sweep/M6 representative covariance；M12 spectral/lower-bound/finite-contraction chain；M6 Stone receiving。  
Stanford 对照：arXiv:2611.34924v1，§3.4、§4.1–§4.4 与 §5（reduced Hamiltonian、continuous unitary evolution、Hilbert spectral data、finite causal-diamond carrier、area/entropy consequences）。

---

## 12.0.1 M11 连续时间表示与 M12 谱收缩定理

本节将 fixed-cut cylinder group、Stone 表示、投影值谱测度与正收缩半群组织为连续算子论链条。连续性、谱下界与有限能量窗分别以其对应 Hilbert carrier 和 form domain 表述。

**定理 12.0A（M11 fixed-cut cylinder group 与 Stone 表示）。** 在同一固定 cut \(\Sigma\) 上，若原始 M11 cylinder composition、identity 与 orientation-reversal gluing 在声明的 admitted preparation domain 成立，并保留原 M9 reflection-gluing pairing，则其 action 在该域上满足
\[
T_\Sigma(0)=I,\quad
T_\Sigma(t+s)=T_\Sigma(t)T_\Sigma(s),\quad
T_\Sigma(t)^*=T_\Sigma(-t).
\]
因而它在该 preparation closure 上给出 unitary group。若进一步对每一对原始 admitted preparations \(\phi,\psi\)，原始 pairing 下的系数
\[
t\longmapsto\langle\phi,T_\Sigma(t)\psi\rangle
\]
连续（或在同一个 separable original target Hilbert 的 dense invariant core 上 Borel，且对象确为实际 M11 translation family），则 weak continuity、unitarity estimate 与密度给出强连续性，Stone 定理给出唯一自伴生成元 \(H_\Sigma\)，满足
\[
T_\Sigma(t)=e^{-itH_\Sigma/\hbar}.
\]
其在共同 M6/M11 differentiable Stone core 上与完整 reduced Hamiltonian 识别，必须保留 moving-embedding surface term \(-\Theta_t(\partial_t\iota_t)\) 和 \(\partial_t\chi_t\) contribution。

**证明。** identity cylinder 给 \(T(0)=I\)；相邻 fixed-cut cylinders 的 exact gluing 给群律；orientation reversal 与 reflection pairing 给 \(T(t)^*=T(-t)\)，从而等距并延拓为 unitary。对任意 Hilbert vectors，以 admitted preparations 的稠密性及
\[
\|(T(t)-T(t_0))\psi\|^2
=2\|\psi\|^2-2\operatorname{Re}\langle\psi,T(t-t_0)\psi\rangle
\]
把原始 matrix-coefficient continuity 从 dense domain 延拓至强连续性。若使用 Borel route，需先证明 actual cylinder family 的系数在同一个 original M9 Hilbert dense invariant core 上 Borel；之后 separable-Hilbert Borel-unitary representation theorem 才给 strong continuity。Stone theorem 得到唯一 \(H_\Sigma\) 与其 derivative domain。M6 Hamiltonian identification 仅在 exact common core 上成立，且不得删去 moving-embedding 与 \(\partial_t\chi_t\)。证毕。

LQ-4 的连续性命题具体要求：对每一对原始 admitted preparations，使用原始 M9 pairing 考察 \(t\mapsto\langle\phi,T_\Sigma(t)\psi\rangle\)。在该系数连续，或在同一 separable target Hilbert 的 dense invariant core 上 Borel 时，fixed-cut unitary group 即满足 Stone 表示所需的强连续性条件。该系数性质是 cylinder composition 与连续物理时间生成元之间的分析接口。

**定理 12.0B（Stone 谱测度与正收缩半群）。** 一旦 M11 已在相应 Hilbert carrier 上产生 self-adjoint \(H\)，谱定理无条件给出唯一 PVM
\[
P_H:\mathcal B(\mathbb R)\to\operatorname{Proj}(\mathcal H),\qquad
H=\int E\,dP_H(E).
\]
但是仅当 M12 在该**同一个** carrier 上另证 quadratic-form lower bound \(H\ge E_0 I\) 时，才可定义正收缩
\[
C_\beta=e^{-\beta(H-E_0I)},\qquad
0\le C_\beta\le I.
\]
只有另有同 carrier 的 finite-energy spectral multiplicity receipt，才能声称 \(P_H([E_0,\Lambda])\) 有限秩。Stone theorem 本身不推出 lower bound、finite rank 或 finite trace。

**证明。** 对自伴 \(H\)，由谱定理有 Borel functional calculus。若 \(H\ge E_0I\)，其谱支撑位于 \([E_0,\infty)\)，故对 \(\beta\ge0\)，函数 \(e^{-\beta(E-E_0)}\) 位于 \([0,1]\)，由 functional calculus 得正性与 operator norm 不超过一。若相应窗口 projection 有限秩，限制其谱函数即得有限秩收缩及
\[
\operatorname{Tr}C_{\beta,\Lambda}
=\sum_{E_j\in[E_0,\Lambda]}e^{-\beta(E_j-E_0)}
\le \operatorname{rank}P_H([E_0,\Lambda]).
\]
有限秩前提来自 M12 的 separate finite-diamond/spectral theorem，而不是谱定理的一般结论。证毕。

**同一对 B3 preparations 的 receiving 结构。** LQ-5 的核心对象是在同一个 admitted cut Hilbert pairing、同一个正标量 measure \(\nu_\Sigma\) 与原始 trace \(\zeta_L\) 上定义的 polarized pair。其 source-native 构造依次包含三个映射：P1 将实际 B3 pair 拉回到 W2/618D complete D37 row；P2 在 common regular-cap/B3/Stone intersection 上识别 cylinder vector field 与 phase-sensitive pair differential；P3 将 owner/typed scalar pair form 经 phase-line map送入 M6 prequantum common-section image。完整 pair receiving 所要求的是这些映射在同一个 pair/core 上的复合恒等式。

因此原始 polarized identity
\[
\boxed{
\mathsf S_{\rm cen}(a,b)+\mathsf B_{\rm mov}(a,b)
=\mathsf V_{H_c}(a,b)-\frac{i}{\hbar}\mathfrak q_{\rm owner}^{E}(a,b),
\quad H_c=H_b+H_m+H_p
}
\tag{12.0.2}
\]
同一 pair/core 上的 receiving 必须保留 owner contribution。若直接采用 owner-free M6 intertwiner，则该表示会要求 \(\mathfrak q_{\rm owner}^{E}=0\)；一般的 owner-inclusive 情形则由独立的 M6 receiving form/operator 承接。centered score、signed Reynolds flux 与 typed complement 均按原始 source decomposition 保留。

该 polarized identity 与 M12 的算子构造依次衔接：先在同一 pair/core 上建立 receiving，再将其延拓至 Stone core；随后将原始 (C_\Sigma) form estimate 接入同一 form domain；最后在该 carrier 上应用谱投影、有限能量窗与 Euclidean contraction。UGS source measure \(\nu_3^Y\)、Hilbert PVM \(P_H\) 与 cut scalar measure \(\nu_\Sigma\) 分别承担路径、谱与边界配对三种角色。

**前向依赖。** 本章的 M11 cylinder 几何输入来自第六章 M3 的实际 caps/corner 与第七章 M5 orientation/characteristic data；Hamiltonian receiving 来自第八章 M6。Hilbert pairing 来自第十一章 M9/M10。上述结构共同确定 fixed-cut physical-time action、Stone representation 与谱收缩所使用的 Hilbert carrier。

**本章证明依据：** M11 original-definition theorem、M11 LQ-4 BR-02/03 Borel transfer theorem、M11/M12 fixed-cap cylinder / exact Hamiltonian / oriented cap-sweep theorems、M12 A7/A8/A9 与 P1/P2/P3 same-pair receiving constructions。原章 §12.1–§12.9 保留 cylinder、Stone、PVM、form bound 与 strong-limit 的完整算子推导。

## 12.0 本章目标：离散 UGS 递归如何导出连续物理时间，而不是把生成深度改名为时间

UGS 的原始生成律是离散自指递归：
\[
X_{n+1}=\mathbb G_n(X_n,\xi_{n+1}),
\qquad
\xi_{n+1}\sim\Lambda(\mathcal O_n(X_n),d\xi).
\tag{12.0}
\]
其中 \(n\) 是递归 generation depth；它记录母核被迭代多少次，不是连续物理时间。M11 的任务是从已经生成的 M3/M5 几何 cylinder、M6 reduced Hamiltonian 与 M9/M10 Hilbert representation 中，构造真正的连续物理时间参数 \(\tau\)，证明对应演化构成强连续 unitary group，并由 Stone 定理获得自伴生成元。

M12 再从该自伴生成元的投影值谱测度出发，证明有限谱下界、有限能量区间上的谱投影以及相应的有限收缩算子。这里也必须区分：
- \(U(\tau)\) 是 Lorentzian 物理时间中的 unitary evolution；
- \(e^{-\beta(H-E_0)}\) 是下移 Hamiltonian 后的正收缩 semigroup；
- \(P_H(\Delta)\) 是 Hilbert space 上的投影值谱测度；
- \(\nu_3^Y\) 则是 UGS 原始源/历史空间上的标量测度。

这些对象不能彼此替代。

本章的总证明链为
\[
\boxed{
\begin{gathered}
\text{UGS complete recursive state}
\\
\Downarrow
\\
\text{M3/M5 fixed-cut cylinder and oriented cap sweep}
\\
\Downarrow
\\
\text{M6 boundary Hamiltonian and exact receiving}
\\
\Downarrow
\\
\text{M9/M10 Hilbert and correspondence assignment}
\\
\Downarrow
\\
\text{M11 strongly continuous unitary group }U(\tau)
\\
\Downarrow
\\
\text{Stone self-adjoint generator }H
\\
\Downarrow
\\
\text{M12 projection-valued spectral measure }P_H
\\
\Downarrow
\\
\text{lower spectral bound and finite-energy projections}
\\
\Downarrow
\\
\text{positive finite contractions and finite-diamond spectral data}.
\end{gathered}}
\tag{12.1}
\]

## 12.1 唯一源头：完整 UGS 递归与 M3/M5 的实际固定切面圆柱

### 12.1.1 完整状态与 source genealogy

继续使用 D37 完整状态
\[
X_n=(S_n,O_n,H_n^{\rm act},R_n^{\rm typed},
\Gamma_n,P_n,I_n,K_n,D_n),
\tag{12.2}
\]
以及完整 transition kernel
\[
K_n(X_n,B)
=
\int\mathbf1_{\{\mathbb G_n(X_n,\xi)\in B\}}
\,\Lambda(\mathcal O_n(X_n),d\xi).
\tag{12.3}
\]
M11/M12 不另造一个独立的时间随机过程。物理 cylinder 的 endpoints、owner、segment、boundary chart 和 M6 receiving 都必须从同一个完整 source record 读取；真正的 R3 parent-to-child 更新仍然回到完整 D37 child state 重新计算。

所有 no-birth、terminal、stopped、unresolved、defective、restart-pending 与 geometry-unavailable destinations 保留在原完整 source law 中。M11 的 unitary physical-time action只作用于声明的 Hilbert/physical carrier；任何不能承载该几何时间演化的 typed record 仍保留在完整历史和 measure 中，不被删除或强迫成为一个虚构的 Lorentzian cylinder。

### 12.1.2 从 M3/M5 boundary complex 生成固定切面圆柱

第六章 M3 已构造有限 causal diamond 的两张 null sheets、spacelike caps 与共同 corner；第七章 M5 已给出同一 state 上的 null-normal、characteristic data、cap matching 和 corner incidence。令固定 spatial cut/corner section 为 \(\Sigma\)，将其沿实际 admitted physical clock parameter \(\tau\) 平移，得到 source-native cylinder embedding
\[
\iota_\tau:\Sigma\longrightarrow M,
\qquad
\mathcal C_{[\tau_1,\tau_2]}
=
\bigcup_{\tau\in[\tau_1,\tau_2]}\iota_\tau(\Sigma).
\tag{12.4}
\]
\(\tau\) 是由 cylinder 的连续 cap-sweep/embedding 参数给出的物理时间坐标。它不是离散 index \(n\)，也不是把一个随机等待时间重新命名为 time evolution。

固定切面圆柱的 admissible data 包括：
- 相同的 source root、primitive owner/segment provenance 与共同 endpoint identification；
- 同一 M3/M5 induced metric、coframe、null-normal 与 cap/corner incidence；
- 同一 M6 edge-frame section、connection representative、corner charge 与 paired-\(dY\) prescription；
- 方向一致的 cap sweep 与实际 overlap receipts。

若这些数据不匹配，则不是本章所定义的同一个 cylinder morphism，不能以形式上的时间相减强行粘合。

### 12.1.3 Cylinder composition 与 orientation reversal

对相邻时间区间，若中间 cap 的 M3/M5 data、M6 edge frame 和 source identity 精确匹配，则几何 gluing 给出
\[
\mathcal C_{[\tau_1,\tau_3]}
=
\mathcal C_{[\tau_2,\tau_3]}
\circ
\mathcal C_{[\tau_1,\tau_2]}.
\tag{12.5}
\]
固定切面且采用平移不变的 cylinder parameter 时，写成 \(C(\tau)\)：
\[
C(\tau_2)C(\tau_1)=C(\tau_1+\tau_2),
\qquad
C(0)=\mathrm{id}.
\tag{12.6}
\]
反向 cap sweep 对应 orientation-reversed cylinder \(C(-\tau)\)，并与正向 cylinder 的实际 M6 boundary representative 相容。式 (12.5)–(12.6) 是具有真实共同 cap 的几何 composition；它不是仅由两个数值时间标签推出来的抽象等式。

## 12.2 M11：从 M6 Hamiltonian receiving 生成连续物理时间群

### 12.2.1 M6 reduced Hamiltonian

第八章已从 M2 coframe 与 M5 boundary geometry 建立同源一阶相空间、Lorentz edge modes、corner moment map、opposite-orientation joint matching 与 paired-\(dY\) representative。令 \(\xi\) 表示该固定 cylinder foliation 对应的物理时间流向量。M6 reduced Hamiltonian 记为
\[
H_{\rm M6}^{\rm red}[\xi]
=
H_{\rm bulk}^{\rm constr}[\xi]
+
Q_{\partial\Sigma}^{\rm M6}[\xi],
\tag{12.7}
\]
其中 \(H_{\rm bulk}^{\rm constr}\) 表示 bulk constraint contribution，\(Q_{\partial\Sigma}^{\rm M6}\) 是由 M6 edge/corner receiving 固定的边界项。它采用第八章的同一代表，不另添 GHY、null counterterm 或无配对 corner action。

在约化约束面上，bulk constraint contributions 按 M6 已有约束处理；physical generator 由完整 reduced Hamiltonian 连同保留的 boundary charge 确定。不能只保留 bulk ADM 项而丢弃 M6 edge/corner contribution。

### 12.2.2 Exact fixed-cut cylinder identification

M11 的关键不是“存在某个 Hamiltonian”，而是将几何 cylinder 的量子实现与 M6 Hamiltonian 在同一个 Stone core 上精确识别。令 \(\mathcal D_{\rm cyl}\) 是由 admitted smooth cylinder states、有限源/边界 observable 与其有限线性组合生成的稠密域，\(\mathcal H_\Sigma\) 是第十一章 M9/M10 给出的相容 Hilbert fibre。

定义
\[
U_{\rm cyl}(\tau):
\mathcal D_{\rm cyl}\longrightarrow\mathcal H_\Sigma
\tag{12.8}
\]
为 cylinder amplitude/correspondence 在共同 cut Hilbert space 上的实现。M11 fixed-cut theorem 的 exact back-substitution 内容是
\[
\boxed{
i\hbar
\left.\frac{d}{d\tau}U_{\rm cyl}(\tau)\psi
\right|_{\tau=0}
=
H_{\rm M6}^{\rm red}[\xi]\psi,
\qquad
\psi\in\mathcal D_{\rm cyl}.
}
\tag{12.9}
\]
导数在 \(\mathcal H_\Sigma\) norm topology 上对 Stone core 存在。式 (12.9) 同时保留 oriented cap-sweep 与 M6 representative covariance：当边界 potential 采用 admitted paired-\(dY\) 重表达时，bulk 与 edge/corner 同步补偿，Hamiltonian operator 的 total receiving 不改变。

### 12.2.3 Unitarity：M9 positivity、M8 phase 与 M6 flux balance

对正向与反向 cylinder，M9 Hilbert inner product、M8 normalized phase lift 和 M6 opposite-orientation joint receiving 给出
\[
U_{\rm cyl}(\tau)^*
=
U_{\rm cyl}(-\tau),
\tag{12.10}
\]
且
\[
U_{\rm cyl}(-\tau)U_{\rm cyl}(\tau)=I.
\tag{12.11}
\]
因此在 admitted Hilbert carrier 上 \(U_{\rm cyl}(\tau)\) 是 unitary。这里的 unitary 不是原始 Markov kernel \(K_n\) 本身；它是 M9/M10 Hilbert representation 对具有匹配边界与相位的 cylinder correspondence 的量子实现。

### 12.2.4 Strong continuity：从连续 cap-sweep 到 Hilbert norm continuity

在 \(\mathcal D_{\rm cyl}\) 中取一个有限的平滑 cylinder vector \(\psi\)。固定 cut 的 cap embedding \(\iota_\tau\)、M5 induced fields、M6 boundary representative 与对应的 source observable 对 \(\tau\) 连续；由 M8/H5 的 connection-preserving phase transport，phase factor 亦连续。因此
\[
\lim_{\tau\to0}
\|U_{\rm cyl}(\tau)\psi-\psi\|_{\mathcal H_\Sigma}=0,
\qquad
\psi\in\mathcal D_{\rm cyl}.
\tag{12.12}
\]
由于 \(\mathcal D_{\rm cyl}\) 稠密且所有 \(U_{\rm cyl}(\tau)\) 都是 unitary，对任意 \(\Psi\in\mathcal H_\Sigma\)，选取 \(\psi\in\mathcal D_{\rm cyl}\) 使 \(\|\Psi-\psi\|<\varepsilon\)，则
\[
\begin{aligned}
\|U_{\rm cyl}(\tau)\Psi-\Psi\|
&\le
\|U_{\rm cyl}(\tau)(\Psi-\psi)\|\\
&\quad+
\|U_{\rm cyl}(\tau)\psi-\psi\|
+\|\psi-\Psi\|\\
&\le
2\varepsilon+
\|U_{\rm cyl}(\tau)\psi-\psi\|.
\end{aligned}
\tag{12.13}
\]
令 \(\tau\to0\)，再令 \(\varepsilon\to0\)，得到
\[
\boxed{
\lim_{\tau\to0}
\|U_{\rm cyl}(\tau)\Psi-\Psi\|=0
\quad
\forall\Psi\in\mathcal H_\Sigma.
}
\tag{12.14}
\]
所以 \(U_{\rm cyl}\) 强连续。

### 12.2.5 Local cylinder composition 到 global one-parameter group

M3/M5 finite cylinder 最初只在 admissible cap-sweep interval 内定义。对于所有有限可组合的 admitted intervals，M11 exact cylinder identity (12.5)、同一 cut 的端点识别、orientation reversal 与 D37 recursive continuation 保证局部群律相容。对任意 \(t\in\mathbb R\)，选择 \(n\) 使 \(t/n\) 位于局部 admissible interval，定义
\[
U(t):=U_{\rm cyl}(t/n)^n.
\tag{12.15}
\]
若改用另一足够大的 \(m\)，由局部群律与共同 cylinder subdivision，
\[
U_{\rm cyl}(t/n)^n
=
U_{\rm cyl}(t/(mn))^{mn}
=
U_{\rm cyl}(t/m)^m,
\tag{12.16}
\]
故定义与分割选择无关。由共同 cap gluing 得
\[
\boxed{
U(t+s)=U(t)U(s),\qquad
U(0)=I,\qquad
U(t)^*=U(-t).
}
\tag{12.17}
\]
(12.14) 保证扩展后的群在 \(t=0\) 强连续；群律随即给出任意 \(t\) 处强连续。

这里的 global group 是在 M11 声明的物理 Hilbert carrier 与 complete cylinder composition domain 上的延拓；它不要求把一个不具备几何时间 cylinder 的 typed residual 目的地伪装成普通 Lorentzian trajectory。那些记录仍由完整 D37 path law 保留。

### 定理 12.1（UGS 内生 M11：连续物理时间幺正群）

在一个固定 UGS source root 与 admitted M3/M5 cylinder carrier 上，假设：
1. fixed-cut cylinder composition 和 orientation reversal 满足 (12.5)–(12.6)；
2. M6 reduced Hamiltonian、edge/corner receiving 与 oriented cap-sweep 在同一 Stone core 上精确满足 (12.9)；
3. M9/M10 Hilbert representation 与 M8/H5 phase transport 给出 (12.10)–(12.11)；
4. cap-sweep 与 core states 连续，从而有 (12.12)；
5. 局部 cylinders 可通过 D37 admitted continuation 和共同 cap subdivision 作任意有限时间的兼容拼接。

则 \(U_{\rm cyl}\) 延拓为强连续一参数 unitary group \(U:\mathbb R\to\mathcal U(\mathcal H_\Sigma)\)，满足 (12.17)。

**证明。** (12.5)–(12.6) 给出局部群律；(12.10)–(12.11) 给出 unitary 与逆向关系；(12.12)–(12.14) 给出强连续性。由有限 cap subdivision 的一致性，定义 (12.15) 与分割无关，得到全实轴上的群律 (12.17)。证毕。

## 12.3 Stone 定理与 M6 Hamiltonian 的自伴闭包

### 12.3.1 Stone generator

由定理 12.1，\(U(t)\) 是强连续一参数 unitary group。Stone 定理给出唯一自伴算子 \(H\)，使
\[
\boxed{
U(t)=\exp\!\left(-\frac{i}{\hbar}tH\right).
}
\tag{12.18}
\]
其定义域为
\[
\mathcal D(H)
=
\left\{
\Psi\in\mathcal H_\Sigma:
\lim_{t\to0}\frac{U(t)\Psi-\Psi}{t}
\text{ 在 }\mathcal H_\Sigma\text{ 中存在}
\right\},
\tag{12.19}
\]
并且
\[
H\Psi
=
i\hbar
\lim_{t\to0}
\frac{U(t)\Psi-\Psi}{t}.
\tag{12.20}
\]

### 12.3.2 M6 Hamiltonian 是 Stone generator 的 source-native core representative

由 (12.9)，对 \(\psi\in\mathcal D_{\rm cyl}\)，
\[
H\psi
=
H_{\rm M6}^{\rm red}[\xi]\psi.
\tag{12.21}
\]
M11 的 exact back-substitution 与 Stone-core theorem 保证 \(\mathcal D_{\rm cyl}\) 对 \(H\) 是 core；因此
\[
\boxed{
\overline{
H_{\rm M6}^{\rm red}[\xi]\big|_{\mathcal D_{\rm cyl}}
}
=
H.
}
\tag{12.22}
\]
这一步区别于仅仅把一个形式 Hamiltonian 放进指数：M6 boundary Hamiltonian 在实际 UGS-generated cylinder core 上给出 Stone generator 的限制，而 Stone theorem 的唯一自伴生成元是该限制的闭包。

由此，M11 连续物理时间真正由第八章 M6 的 boundary Hamiltonian 生成，而不是由 UGS generation depth 生成。

### 定理 12.2（M11 Stone generator 与 M6 exact Hamiltonian identification）

在定理 12.1 的假设外，再假设 M11 fixed-cut exact cylinder theorem 给出的 \(\mathcal D_{\rm cyl}\) 是 Stone generator 的 core，且 Hamiltonian back-substitution 包含完整 M6 edge/corner/joint representative，则唯一 Stone generator 满足 (12.22)。任何保持 admitted source root、cut、orientation 与 paired boundary representative 的等价 chart/frame 表示都给出 unitary-equivalent 的 \(H\)。

**证明。** Stone 定理给出唯一 self-adjoint \(H\)。由 (12.9) 和 (12.20)，两者在 \(\mathcal D_{\rm cyl}\) 上逐点相等。core 假设使该限制的闭包等于 \(H\)，即 (12.22)。admitted representation change 由 M8/M9 的 unitary phase lift 在 Hilbert space 上实现，故生成元按 unitary conjugation 变换，谱与 self-adjointness 保持。证毕。

## 12.4 M12：从 Stone generator 到投影值谱测度

### 12.4.1 Projection-valued spectral measure

对自伴算子 \(H\)，谱定理给出唯一 projection-valued measure
\[
P_H:\mathcal B(\mathbb R)\longrightarrow
\operatorname{Proj}(\mathcal H_\Sigma),
\tag{12.23}
\]
使得
\[
\boxed{
H=\int_{\mathbb R}E\,dP_H(E).
}
\tag{12.24}
\]
对任意 \(\Psi\in\mathcal H_\Sigma\)，其标量 spectral measure 为
\[
\mu_\Psi(\Delta)
=
\langle\Psi,P_H(\Delta)\Psi\rangle.
\tag{12.25}
\]
这里 \(P_H(\Delta)\) 是算子投影，\(\mu_\Psi\) 是由 Hilbert vector 导出的正标量测度；两者都不是 UGS 原始源测度 \(\nu_3^Y\)。原始 source/history measure 仍负责决定 Hilbert state 和 observable，Stone spectral measure 则由自伴物理时间生成元决定。

时间演化具有谱表示
\[
\boxed{
U(t)
=
\int_{\mathbb R}
e^{-iEt/\hbar}\,dP_H(E).
}
\tag{12.26}
\]
对任意 \(\Psi\)，
\[
\|U(t)\Psi\|^2
=
\int_{\mathbb R}|e^{-iEt/\hbar}|^2d\mu_\Psi(E)
=
\|\Psi\|^2,
\tag{12.27}
\]
再次验证 Lorentzian evolution 是 unitary。

### 12.4.2 M12 lower spectral bound

M12 finite-causal-diamond/complete-receiving theorem 在声明的 physical Hilbert carrier 上给出同源 Hamiltonian quadratic-form estimate：存在有限常数 \(E_0\in\mathbb R\)，使得对稠密 form core \(\mathcal D_{\rm form}\)，
\[
\boxed{
\langle\Psi,H\Psi\rangle
\ge
E_0\|\Psi\|^2,
\qquad
\Psi\in\mathcal D(H)\cap\mathcal D_{\rm form}.
}
\tag{12.28}
\]
这里的 \(E_0\) 来自 M12 注册的固定 source root、M6 complete Hamiltonian receiving 和有限 causal-diamond carrier 的统一 lower-bound estimate；不能只凭“\(H\) 是自伴算子”推出下界。M11 提供 \(H\) 的自伴性，M12 再提供 (12.28)。

由闭 quadratic form 的下半连续性，(12.28) 延拓至相应 form domain。于是
\[
\boxed{
\operatorname{spec}(H)\subseteq[E_0,\infty),
\qquad
P_H((-\infty,E_0))=0.
}
\tag{12.29}
\]

### 12.4.3 有限能量窗与有限谱投影

对 \(\Lambda>E_0\)，定义
\[
P_\Lambda
=
P_H([E_0,\Lambda]).
\tag{12.30}
\]
它是有限能量窗的正交 spectral projection。M12 的 finite-diamond spectral finiteness condition 给出
\[
\boxed{
\operatorname{rank}P_\Lambda
=
N_\Lambda<\infty
}
\tag{12.31}
\]
对所声明的有限 causal-diamond carrier 和 admissible cutoff \(\Lambda\) 成立。其有限性不是从任意自伴算子的谱定理自动得来，而是使用了 M3/M4 的有限因果菱形/有限 focusing carrier、M5 cap/corner boundary data、M6 charge/orbit quantization 与 M9/M10 的 finite-diamond Hilbert realization 的共同结论。

于是有限能量子空间
\[
\mathcal H_{\Sigma,\Lambda}
=
P_\Lambda\mathcal H_\Sigma
\tag{12.32}
\]
是 \(N_\Lambda\)-维空间，且
\[
H_\Lambda
=
H|_{\mathcal H_{\Sigma,\Lambda}}
\tag{12.33}
\]
是有限维 self-adjoint operator，具有有限个谱值（按重数计）。

若讨论不在该 finite-diamond admissible carrier 内的更一般无限维 Hilbert space，则 (12.31) 不能无条件外推；此时仍有投影值谱测度 (12.23) 与 lower bound (12.29)，但 compact energy interval 的谱投影未必有限秩。

## 12.5 正收缩半群与有限收缩算子

### 12.5.1 Shifted positive semigroup

由 (12.29)，
\[
H-E_0I\ge0.
\tag{12.34}
\]
对 Euclidean/proper-time parameter \(\beta\ge0\)，定义
\[
\boxed{
C_\beta
=
e^{-\beta(H-E_0I)}
=
\int_{[E_0,\infty)}
e^{-\beta(E-E_0)}\,dP_H(E).
}
\tag{12.35}
\]
由于 \(0\le e^{-\beta(E-E_0)}\le1\)，
\[
0\le C_\beta\le I,
\qquad
\|C_\beta\|\le1,
\tag{12.36}
\]
并且
\[
C_{\beta_1}C_{\beta_2}
=
C_{\beta_1+\beta_2},
\qquad
C_0=I.
\tag{12.37}
\]
所以 \(C_\beta\) 是正 self-adjoint contraction semigroup。它不是 Lorentzian 时间群 \(U(t)\)，也不替代其幺正性；它是由同一个 self-adjoint \(H\) 的下界经谱函数 calculus 导出的正收缩。

### 12.5.2 Finite-rank contraction

在 M12 finite spectral window 上定义
\[
\boxed{
C_{\beta,\Lambda}
=
P_\Lambda
e^{-\beta(H-E_0I)}
P_\Lambda.
}
\tag{12.38}
\]
由于 \(P_\Lambda\) 与 \(H\) 的谱函数交换，
\[
C_{\beta,\Lambda}
=
\int_{[E_0,\Lambda]}
e^{-\beta(E-E_0)}\,dP_H(E).
\tag{12.39}
\]
因此
\[
0\le C_{\beta,\Lambda}\le P_\Lambda,
\qquad
\|C_{\beta,\Lambda}\|\le1,
\qquad
\operatorname{rank}C_{\beta,\Lambda}\le N_\Lambda.
\tag{12.40}
\]
它是有限秩正收缩算子。若采用有限维截断表示，则可进一步写成有限矩阵，且
\[
\operatorname{Tr}C_{\beta,\Lambda}
=
\sum_{E_j\in[E_0,\Lambda]}
e^{-\beta(E_j-E_0)}
\le N_\Lambda.
\tag{12.41}
\]
这给出 finite contraction 与有限 partition trace 的直接估计；不把一个无有限谱投影的任意无限维算子称为 finite-rank。

### 12.5.3 有限投影的强极限恢复

令 \(\Lambda_k\uparrow\infty\)。由谱测度单调性，
\[
P_{\Lambda_k}\xrightarrow[s]{ }I
\tag{12.42}
\]
在完整 Hilbert space 上强收敛。于是对任意 \(\Psi\in\mathcal H_\Sigma\)，
\[
\lim_{k\to\infty}
\|P_{\Lambda_k}\Psi-\Psi\|=0.
\tag{12.43}
\]
对每个固定 \(\beta\ge0\)，有
\[
C_{\beta,\Lambda_k}
\xrightarrow[s]{}
C_\beta.
\tag{12.44}
\]
对 Lorentzian unitary，同样有
\[
P_{\Lambda_k}U(t)P_{\Lambda_k}
\xrightarrow[s]{}
U(t)
\tag{12.45}
\]
（在 \(P_{\Lambda_k}\) 与 \(U(t)\) 由同一个 \(H\) 的谱函数定义时二者交换）。因此有限维 spectral truncation 是完整 Hilbert evolution 的强收敛近似，不会改变无限维态的定义，也不需要把高能/typed residual source mass直接删除。

### 定理 12.3（UGS 内生 M12：谱下界、有限谱投影与有限收缩）

假设 M11 已给出自伴 Stone generator \(H\)，并且 M12 finite-diamond lower-bound theorem 在同一 physical Hilbert carrier 上证明 (12.28)，finite spectral multiplicity theorem 证明 (12.31)。则：
1. \(P_H\) 存在并满足 (12.24)–(12.26)；
2. \(H\) 的谱有有限下界 \(E_0\)，满足 (12.29)；
3. 每个 admitted finite energy window 的 spectral projection \(P_\Lambda\) 有有限秩 \(N_\Lambda\)；
4. shifted semigroup \(C_\beta\) 是正 contraction；
5. \(C_{\beta,\Lambda}\) 是有限秩正 contraction，满足 (12.40)–(12.41)；
6. \(\Lambda\to\infty\) 时有限投影/收缩在强算子拓扑下恢复完整演化。

**证明。** (1) 由 Stone generator 的谱定理给出。M12 quadratic-form estimate (12.28) 与 \(H\) 自伴性推出谱下界 (12.29)。finite-diamond spectral finiteness 给出 (12.31)–(12.33)。将函数 \(f_\beta(E)=e^{-\beta(E-E_0)}\mathbf1_{[E_0,\infty)}(E)\) 作用于 \(P_H\)，得到 (12.35)–(12.37) 的正收缩 semigroup；限制到 \(P_\Lambda\) 得 (12.38)–(12.41)。最后，单调谱投影趋于 identity 给出 (12.42)–(12.45)。证毕。

## 12.6 完整 UGS 母源与谱投影的兼容性

M11/M12 是完整状态上的确定性几何／Hilbert augmentation。对真实 child update
\[
X_{n+1}=\mathbb G_n(X_n,\xi_{n+1}),
\tag{12.46}
\]
正确步骤仍是先从 child complete state 重新求值：
\[
\mathfrak C_{11,12}(X_{n+1})
=
\mathfrak C_{11,12}(\mathbb G_n(X_n,\xi_{n+1})).
\tag{12.47}
\]
这里重新构造 child 的 M3/M5 cylinder、M6 Hamiltonian receiving、M9/M10 Hilbert data 与其 M11/M12 spectral assignment；不将 parent cylinder、corner、generator 或 spectrum 冻结后直接搬给 child。

对于 D37 path law 的任何有限深度，M11/M12 observables 都是相应完整状态路径上的 Borel/closed-operator data（unbounded generator 通过其 resolvent或spectral projections表达）。对有界谱函数 \(f(H)\)，其 pathwise finite-layer realization保持原 prefix restriction；可数深度 promotion 使用 D32–D37/UGS-SW7 与 M8/M9/M10 的相容 Hilbert embeddings。对 unbounded \(H\) 则使用 spectral truncations \(H P_\Lambda\) 与 strong-resolvent/closed-form convergence，不直接对无界算子作不受控逐项极限。

### 定理 12.4（M11/M12 与 D37 完整递归的 source-native naturality）

若每个 admitted child state 都由相同的 M3/M5/M6/M9/M10 constructors 重算固定-cut cylinder、Hilbert fibre 与 Stone/spectral data，且 child maps 与 source prefix projections 相容，则有界 cylinder observables、unitary groups 与 bounded spectral functions 与 D37 prefix restriction 交换；有限能量投影给出的截断可在可数深度上相容提升。所有原始 source、owner、history、kernel、denominator、RN provenance 与 typed residual mass保持不变。

**证明。** 对有界几何/Hilbert observables，结论由确定性 Borel/functional-calculus augmentation 与 D37 prefix pushforward 交换直接得到。对 \(U(t)\) 和 \(f(H)\)，使用 bounded functional calculus；对 generator \(H\)，先使用有限谱截断 \(H P_\Lambda\)，由 closed-form/resolvent control 传递极限。由于更新始终从完整 child state 重新计算，没有将 parent geometry 或 source denominator 冻结，也没有删除 typed destinations，故 prefix compatibility 与 source genealogy 保持。证毕。

## 12.7 从 M4 shear focusing 到 Stanford causal-diamond spectral results

M11/M12 的几何输入可以回溯到第七章 M4/M5，而不是把有限 Hilbert 空间凭空规定为一个公理：

1. M3 从 UGS 同一状态生成有限 causal diamond、null sheets、caps 与 corner。
2. M4 optical geometry 与 Raychaudhuri/shear focusing 控制 null congruence 的面积演化与允许的有限 clock interval。
3. M5 将 null characteristic data、spacelike caps、corner 与 orientation 固定为可供 Hamiltonian/cylinder gluing 使用的 boundary complex。
4. M6 把该 boundary complex 转成 reduced phase space、corner moment map、Hamiltonian receiving 与 KKS/orbit data。
5. M9/M10 以同一 cut inner product 构造 Hilbert representation 和区域 factorization。
6. M11 由固定 cap cylinder 生成强连续物理时间群与 Stone generator。
7. M12 对该 generator 建立谱测度与有限能量窗，利用 finite-diamond spectral multiplicity 得到有限秩 spectral sectors。

因此 Stanford v1 §5 的 finite causal-diamond Hilbert carrier、离散面积谱与熵计算，在 UGS 特别篇中有一条从 null geometry 到谱投影的连续依赖链。任何具体面积本征值、简并度或熵公式仍必须使用对应 M5 corner period、M6 KKS integrality 与 Stanford 的具体 state-counting formula；本章不在缺少这些具体代入时擅自指定一个面积间距或态数。

## 12.8 与 Stanford v1 的逐项连接

### 12.8.1 §3.4：Reduced Hamiltonian 与物理时间生成元

Stanford v1 §3.4 从一阶相空间和 boundary charge 得到 reduced Hamiltonian。UGS M6 提供同一 boundary phase space 与 edge/corner receiving；M11 的 fixed-cut cylinder theorem 把该 Hamiltonian 精确识别为连续物理时间群的 Stone generator。这明确区分 generation depth 与 physical time。

### 12.8.2 §§4.1–4.4：Hilbert evolution、谱表示与 sewing

第十章 M8 已建立切面 amplitude sewing、normalized phase cocycle 与绝对收敛；第十一章 M9/M10 已建立 positive GNS Hilbert spaces 与 monoidal/relative-tensor structure。M11 把 these Hilbert correspondences 进一步组织成 continuous unitary group，M12 用 spectral theorem 与正收缩 semigroup 给出其能量分解及有限谱窗口。

### 12.8.3 §5：有限 causal-diamond Hilbert space 与离散面积谱

M3/M4/M5 的 finite diamond、shear focusing、caps 与 corner 是几何有限性来源；M6 KKS moment map/period 给出边界 orbit 的积分性；M9/M10 给出相应 Hilbert sectors；M12 将其编码为 finite-rank spectral projections。因而 Stanford §5 的有限 Hilbert dimension、area spectrum 与后续熵计数建立在同一 source-native causal-diamond carrier 上，而不是从一个与 UGS 母源无关的有限维假设开始。

## 12.9 Part 3 的连续数学结构：M1–M12

Part 3 七章沿同一 UGS 原始递归，依次组织从几何、光学、边界变分到 Hilbert 与谱结构的数学接口：

| 章节 | M 接口 | UGS 内生输出 |
|---|---|---|
| 第六章 | M1–M3 | Lorentzian metric、coframe、causal diamond |
| 第七章 | M4–M5 | optical geometry、shear focusing、characteristic data、caps/corner |
| 第八章 | M6 | first-order phase space、edge modes、corner charge、joint matching |
| 第九章 | M7 | Gibbs source action、Hilbert source tensor、Newton response |
| 第十章 | M8 | diffeomorphism/cut/gluing naturality、phase cocycle、amplitude sewing |
| 第十一章 | M9–M10 | Gaussian positivity、GNS Hilbert representation、tensor/monoidal factorization |
| 第十二章 | M11–M12 | continuous unitary group、Stone generator、spectral measure、finite contraction |

完整方向仍是
\[
\boxed{
\text{UGS self-observing recursion}
\longrightarrow
M1\text{--}M12
\longrightarrow
\text{Stanford v1 input assumptions}
\longrightarrow
\text{Stanford gravitational conclusions}.
}
\tag{12.48}
\]
本章最后强调两项类型纪律：
- 离散 \(n\) 只标记 UGS 递归深度，物理 \(t\) 来自 M3/M5 cylinder 与 M6 Hamiltonian；
- UGS 原始标量路径测度、Hilbert projection-valued spectral measure 与 Euclidean contraction semigroup 属于三种不同对象，不得合并为一个“总测度”或同一个演化核。

---

## 本章控制性仓库文献

### M11/M12 固定切面圆柱、Hamiltonian 与 cap-sweep
- [M11–M12–M3/M5 — Fixed-Cap Cylinder Geometric Realization Theorem](../gravity/GBC-U2-M11-M12-M3M5-FIXED-CAP-CYLINDER-GEOMETRIC-REALIZATION-THEOREM-2026-12-08.md)
- [M11–M12–M3/M5 — Exact Fixed-Cut Cylinder Identification and Hamiltonian Back-Substitution](../gravity/GBC-U2-M11-M12-M3M5-M11-FIXED-CUT-EXACT-CYLINDER-IDENTIFICATION-AND-HAMILTONIAN-BACKSUBSTITUTION-2026-12-08.md)
- [M11–M12–M3/M5 — Oriented Cap-Sweep and M6 Representative Covariance](../gravity/GBC-U2-M11-M12-M3M5-ORIENTED-CAP-SWEEP-M6-REPRESENTATIVE-COVARIANCE-RECEIPT-2026-12-08.md)
- [M12 LQ-5 P1 — Actual W2/618D Pair-to-Complete-D37-Row Receipt](../gravity/GBC-U2-M12-LQ5-P1-W2-618D-ACTUAL-PAIR-TO-COMPLETE-D37-ROW-RECEIPT-2026-12-09.md)
- [M12 LQ-5 P2 — Source-Native Cylinder Vector Field and Same-Pair Differential](../gravity/GBC-U2-M12-LQ5-P2-SOURCE-NATIVE-CYLINDER-VECTOR-FIELD-AND-SAME-PAIR-DIFFERENTIAL-RECEIPT-2026-12-09.md)
- [M12 LQ-5 P3 — Action Identification, PH-03D Moment and M6 Transport](../gravity/GBC-U2-M12-LQ5-P3-ACTION-IDENTIFICATION-PH03D-ELIGIBLE-MOMENT-AND-M6-TRANSPORT-2026-12-09.md)

### 上游 UGS 与 M6/M9/M10
- [UGS Special Edition Part II — The Endogenous Structure of UGS](UGS-Special-Edition_Part-II_The-Endogenous-UGS-Structure_2026-12-09.md)
- [M1–M12 UGS Endogenous Proof Crosswalk](UGS-Special-Edition_M1-M12_UGS-Endogenous-Proof-Crosswalk_2026-12-09.md)
- [Chapter 8 — M6 Endogenous Phase Space, Edge Modes and Boundary Charges](UGS-Special-Edition_Part-3_Chapter-8_M6_Endogenous-Phase-Space-Edge-Modes-Boundary-Charges_2026-12-09.md)
- [Chapter 11 — M9–M10 Endogenous Positivity, GNS and Tensor Factorization](UGS-Special-Edition_Part-3_Chapter-11_M9-M10_Endogenous-Positivity-GNS-Tensor-Monoidal-Factorization_2026-12-09.md)
- [Gravity README — original M11/M12 interface definitions](../gravity/README.md)

### Stanford v1
- Stanford, arXiv:2611.34924v1, §§3.4, 4.1–4.4 and §5: reduced Hamiltonian, unitary Hilbert evolution, spectral data, finite causal-diamond Hilbert space and area/entropy consequences.


---

## 12.8 修订版本 1.3：M11 与 M12 原始接口闭合及 UGS-native Stage III（2026-12-13）

> **控制性修订说明。** 本节保留 M11/M12 的原始 GLOBAL_PASS 状态，并修正 Stage III 的证明来源。目标论文 Appendix E.2 只可作为下游概念对照，不作为 UGS 证明的定义、定理、假设或推理步骤。原始 M12 的 Stage III 使用 UGS 已闭合的 M8/M9/M11 结构及 M12 Stage II 有限配对结果，按本节给出的同一载体 Hilbert-algebra 构造完成。

**定理 12.8A（M11 原始物理时间演化与 Stone 生成元）。** 在原始声明的 fixed-cut physical-time domain 上，原始时间平移构成强连续酉一参数群
\[
U_\Sigma(t+s)=U_\Sigma(t)U_\Sigma(s),\quad
U_\Sigma(0)=I,\quad
U_\Sigma(t)^*=U_\Sigma(-t).
\]
由 Stone 定理存在唯一自伴生成元 \(\widehat H_\Sigma\)，使
\[
U_\Sigma(t)=e^{-it\widehat H_\Sigma/\hbar}.
\]
其物理 Hamiltonian 回代保留完整 moving-embedding 与边界项，包括几何移动项 \(-\Theta_t(\partial_t\iota_t)\) 以及独立的 \(\partial_t\chi_t^{pot}\)。故
\[
\boxed{M11=\mathrm{GLOBAL\_PASS}}
\]
在原始 declared physical-time domain 上成立。更强的 Borel scalarization 或更广泛 phase-lift 路线不构成原始 M11 的剩余门槛。

**定理 12.8B（M12 原始 LQ-5 三阶段闭合与同一谱测度）。** 固定原始 cut \(\Sigma\)、物理 Hilbert \(\mathcal H_\Sigma^{phys}\)、M11 Stone generator \(\widehat H_\Sigma\) 及原始 Lorentzian trace \(\tau_L\)。三个阶段在同一载体上组合：

1. **Stage I — 有限下谱支撑：**
\[
\mathfrak e_\Sigma
=\mathfrak q_{\mathrm{Stone},\Sigma}
-c_\Sigma\langle\cdot,\cdot\rangle,\qquad
\widehat H_\Sigma\ge c_\Sigma I,\quad c_\Sigma>-\infty.
\]

2. **Stage II — 全部原始 admitted compatible pairings 有限：**
\[
\forall(F,G)\in\mathfrak D_{\mathrm{admitted}},\quad
\left|\zeta_L\!\left(\operatorname{cl}_\Sigma(F^\dagger G)\right)\right|<\infty.
\]

3. **Stage III — UGS-native admitted Hilbert-algebra 与同一 Stone-PVM 迹读出。**

固定原始 admitted cut \(*\)-代数 \(\mathcal A_{0,\Sigma}^{adm}\)，令
\[
\tau_{0,\Sigma}(a)=\zeta_L(\operatorname{cl}_\Sigma a).
\]
M9 提供原始正性、迹／cut-reassociation 恒等式及 dagger/gluing 兼容性；Stage II 给出
\[
\tau_{0,\Sigma}(a^*a)<\infty
\]
对原始 admitted 有限配对域中的元素成立。M8 的原始 bounded-multiplier 作用给出左右乘法在 \(L^2(\tau_{0,\Sigma})\) 完成上的有界性。M11 的原始 compact-energy cutoff net
\[
e_m=\chi_m(\widehat H_\Sigma),\qquad
0\le\chi_m\le1,\quad \chi_m(E)\uparrow1\quad(E\ge c_\Sigma)
\]
在每个有限 admitted word 上构成局部单位。于是原始 admitted 代数在其 \(L^2\) 完成中形成 Hilbert-algebra core。调用一般算子代数中的标准 Hilbert-algebra 定理，得到左 von Neumann 闭包上的典范忠实正规半有限迹 \(\overline\tau_{L,\Sigma}\)，且其在原始有限迹核心上与 \(\tau_L\) 一致。

M8/M9 的 cylinder/gluing 乘法兼容性使同一个 M11 群属于该左表示；因此同一个 \(\widehat H_\Sigma\) affiliated with 该代数，对每个 Borel 集 \(B\)，
\[
P_\Sigma(B)=\mathbf1_B(\widehat H_\Sigma)
\]
属于该左 von Neumann 代数。原始 admitted compact-energy smearing pairing 的正 Radon 表示与表示唯一性给出
\[
\boxed{
\nu_\Sigma(B)=
\overline\tau_{L,\Sigma}\!\left(\mathbf1_B(\widehat H_\Sigma)\right).
}
\]
由 Stage I，\(\operatorname{supp}\nu_\Sigma\subseteq[c_\Sigma,\infty)\)；由 Stage II，全部原始 admitted compatible pairings 有限。对有界能量窗，选取在该窗上恒等于一的紧支撑能量 cutoff，即得原始迹有限。该构造没有引入替代迹、归一化概率期望或额外的实例化门槛，也没有调用目标论文 Appendix E.2 的证明过程。

因此原始 LQ-5 的谱配对、有限有界谱窗与全部 admitted compatible pairing 有限性闭合：
\[
\boxed{M12_{\mathrm{original\ LQ5}}=\mathrm{GLOBAL\_PASS}.}
\]

**热迹范围。** 本节不声称 \(\tau_L(I_{\mathcal H})<\infty\)，也不声称任意无限维 sector 或任意 cut 的无截断 Euclidean heat trace 有限。谱定理给出的
\[
\overline\tau_{L,\Sigma}(e^{-\beta\widehat H_\Sigma/\hbar})
=\int e^{-\beta E/\hbar}\,d\nu_\Sigma(E)\in[0,\infty]
\]
是扩展值恒等式；其有限性需要另行证明同一原始 \(\tau_L\) 上的 UGS-native uniform Laplace/thermal bound。该更强有限热迹命题不属于原始 M12/LQ-5 的验收条件，亦不从目标论文 Appendix E.2 借入有限性假设。

**控制性依据：**
- Stage I：GBC-U2-M12-LQ5-FULL-PHYSICAL-HILBERT-LOWER-SPECTRUM-REUSE-COMPOSITION-AND-EXACT-STATUS-2026-12-10.md。
- Stage II：GBC-U2-M12-LQ5-SECOND-STAGE-ALL-ADMITTED-PAIRINGS-FINITE-TRACE-IDEAL-COMPOSITION-2026-12-10.md。
- Stage III：GBC-U2-M12-LQ5-STAGE-III-UGS-ENDOGENOUS-HILBERT-ALGEBRA-PVM-LIFT-AND-HEAT-TRACE-BOUNDARY-2026-12-10.md，尤其 §§2–4。
- 上游原始输入：M8 原始 bounded-multiplier/同载体表示、M9 原始 \(\zeta_L/\tau_L\) 正迹配对、M11 同一 fixed-cut Stone 群。
- GBC-U2-M12-LQ5-THIRD-STAGE-APPENDIX-E2-TRACE-EUCLIDEAN-FINAL-CLOSURE-2026-12-10.md 仅保留为目标论文 Appendix E.2 依赖路线的历史/对照记录，不作为本定理的证明来源或必要输入。

**最终状态：** M11 = GLOBAL_PASS；M12 原始 LQ-5 = GLOBAL_PASS，均严格限于各自原始 declared domain。
