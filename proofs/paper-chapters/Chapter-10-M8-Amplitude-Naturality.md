# 第十章——M8：UGS 内生微分同胚协变、切割／粘合与振幅自然性（修订版本 1.2）


> **Revision 1.2 — 2026-12-11 状态更新。** 本章保留修订版本 1.1 的主体结构、推导、公式与证明顺序；本版本仅增加本章末尾的最终闭合回代节。该节优先于正文中任何早期状态表述，并与 2026-12-11《M1–M12 原始定义全接口交叉闭合登记》保持一致。七章的最终状态均按各接口自己的原始定义、声明载体与 admitted domain 解释，不作超范围扩张。


**Part 3 — Endogenous Derivation of M1–M12**  
**Chapter 10 — M8: Endogenous Diffeomorphism Covariance, Cutting/Gluing, and Amplitude Naturality**

系列：UGS Research Series · Special Edition 01  
研究分支：research/cce-088-first-connector-bridge  
前置章节：Part II UGS 内生结构；第六章 M1–M3；第七章 M4–M5；第八章 M6；第九章 M7。  
核心控制文件：M8-UGS-01、M8-UGS-03–05、M8-GEN-01A–01D、M8-GEN-02–04、D37/UGS-SW1–SW7、DRA-03、M8 H1–H5 原始定理与 2026-12-09 theorem-only corrigendum。  
Stanford 对照：arXiv:2611.34924v1，§3.6、§4.1–§4.4，(4.2d)–(4.2e)、(4.3)–(4.19)、(4.29)–(4.31)，Figures 19、28–30 与 Appendix C.1。

---

## 10.0.1 M8 原始五假设与振幅自然性定理

本节给出 M8 原始五假设、完整证明链与振幅自然性的主定理。

**定理 10.0（UGS 完整历史上的 M8 振幅自然性）。** 设 D37 给出完整状态和全目的空间条件核，R1 为同源可逆重表达，R3 为真实有向 child update。设 M1–M7 的几何、边界与源场读出在各自 admitted common domains 上自然。若在同一个 admitted carrier、同一个 reduced tangent 和相容的 boundary/current/phase domains 上满足 M8 原始 H1–H5，则：

(i) 完整 source path law 对 admitted R1/diffeomorphism arrows 自然，并对任意有限 cut decomposition 满足 disintegration/tower law 与 associative composition；
(ii) receipt-certified geometric cut 的 M5 data 经 M6 receiving 与 opposite-orientation joint / paired-\(dY\) 相容；
(iii) reduced Fisher metric \(G_F\) 与 reduced M6 symplectic form \(\Omega_{red}\) 定义共同 polar structure，给出 Kähler metric/complex structure；
(iv) H5 的 integrality 与 connection-preserving lift 给出 prequantum line 和 normalized \(U(1)\) groupoid 2-cocycle；
(v) 对固定物理 causal insertion sequence，振幅在 admitted diffeomorphism、matched cut movement、gluing reparenthesization 与 boundary chart/frame transformation 下不变。

**证明。**

第一步（完整状态自然性）。使用
\[
X_{n+1}=\mathbb G_n(X_n,\xi),\quad
X_{n+1}^{phys}\sqcup X_{n+1}^{typed}
\]
的完整递归。对 admissible R1 箭头，若 constructor、mark law、source/owner/history/denominator provenance 和 relational observable 满足 N1–N4 交换式，则对有限路径长度作归纳：初始 source law 由 N3 兼容；若深度 \(m\) 的 path pushforward 成立，则 constructor intertwining 与 mark-law pushforward 给出 \(m+1\)。因此
\[
(F_{0:m})_*\mathbb P_{0:m}=\mathbb P^f_{0:m}.
\]
D37 prefix consistency 与 SW7 将该 projectively compatible family 延拓到声明的可数 path space。R3 不被求逆：它保持有向 correspondence semantics，且在 child complete state 上重新计算派生几何/phase data。

第二步（切面 disintegration 与结合律）。对完整 history 的 measurable separator \(C_k\)，定义复合 kernel \(K_{k:n}=K_k\cdots K_{n-1}\)。条件期望 tower law 直接给出
\[
K_{k:n}=K_{k:j}K_{j:n},\qquad k<j<n.
\]
Markov-kernel composition 本身只证明 source law 的 parenthesization independence，不交换物理插入的先后次序。三段及有限多段 gluing 的 associativity 来自迭代积分结合律；不需要、也不允许额外假设核可交换。

第三步（正 RN cocycle 与量子相位的类型分离）。同一母源测度在匹配 chart overlap 上的 Radon–Nikodym chain rule 给出
\[
J_{ki}=J_{kj}\circ\Xi_{ij}\,J_{ji}.
\]
该 cocycle 取值于正实数；它不等于 \(U(1)\) phase。只有 H5 给出的 prequantum connection、实际 admitted arrow 的保连接 lift 与相容 holonomy 才把相位提升为 normalized groupoid cocycle。

第四步（实际几何 boundary receiving）。只在相同 receipt-certified M5 overlap 上比较 \(q\)、coframe、normal/characteristic data；M6 使用同一 pulled-back \(P\)，内部两侧诱导 orientation 相反，故 joint moment maps 相加为零。M6F 的 \(dY\) shift 必须配对 edge compensation 后才能得总 representative invariance。仅有历史 prefix overlap 或 D15 chart membership，不等于一个任意 event pair 已成为该 M5 diamond 的边界点。

第五步（共同 reduced polar geometry）。在 H1–H4 所要求的同一 reduced tangent quotient 上，\(G_F\) 正定且 \(\Omega_{red}\) 非退化；由
\[
A=G_F^{-1}\Omega_{red},\qquad
J=A(-A^2)^{-1/2},\qquad
G_K=\Omega_{red}(\cdot,J\cdot)
\]
得到 compatible polar structure。此步骤是 H1–H4 的条件蕴含，不把在不同子载体上分别成立的 Fisher、PH receiving 与 on-shell identity 自动拼成一个 full-domain common quotient。

第六步（prequantum phase 与振幅 sewing）。H5 的 integrality 使 prequantum line/connection 存在；connection-preserving lifts 的复合之差是 \(U(1)\) multiplier。对三个 admitted arrows 的两种复合，结合律给出 normalized 2-cocycle identity。共同 cut Hilbert fibre 上插入 identity resolution 后，Cauchy–Schwarz 与相应 unitary bounds 给出原文 (10.63) 的绝对收敛；改变中间 representative 时 \(V^{-1}V=I\)，相位与正 RN density 各自按其 cocycle 抵消。所有步骤只改变 gluing parentheses，不交换物理 causal insertions。证毕。

M8 的五层结构分别由完整历史自然性、cut disintegration、源测度的 RN cocycle、M5/M6 几何边界 receiving，以及共同 reduced phase space 上的 Fisher–symplectic polar structure组成。H1–H5 在同一个 admitted carrier 与相容的 tangent、boundary/current、phase domains 上给出 Kähler structure、prequantum line、normalized \(U(1)\) groupoid cocycle 与振幅 sewing。各层沿同一 source identity、owner genealogy、history、kernel 与 measure provenance 复合，形成从 UGS 完整递归到相位敏感振幅的统一映射。

**向第十一章与第十二章的交接。** 第十一章（修订版本 1.1）从本章实际可用的 admitted common cut inner product 与 phase-correspondence input 构造 M9 positivity/GNS 和 M10 独立不交并因子化；不能把 M8 的条件 phase theorem误读成 positivity 本身。第十二章再从 M9/M10 Hilbert assignment 与真实 M3/M5 cap-cylinder/M6 Hamiltonian 构造连续物理时间；离散 generation index \(n\) 仍非物理时间。

**控制性来源：** M8 original-definition/five-hypotheses theorem、M8-UGS-01/03–05、M8-GEN-01A–04、D37/SW1–SW7、DRA-03、M8 original-definition/five-hypotheses theorem与 D37/SW1–SW7。原章 §10.1–§10.13 保留切割、粘合、phase 与 amplitude 的详细证明。

## 10.0 本章目标：从一个完整递归母核到有相位的切割／粘合振幅

前几章已经建立了 UGS 与引力接口的连续依赖：

\[
\begin{aligned}
&\text{UGS complete self-observing recursion}
\\
&\quad\Downarrow\\
&\text{M1--M5: metric, coframe, causal diamond, null data, caps and corner}
\\
&\quad\Downarrow\\
&\text{M6: connection, first-order phase space, edge frame and corner charge}
\\
&\quad\Downarrow\\
&\text{M7: source action, Hilbert response and source-coupled physical state}.
\end{aligned}
\]

M8 要处理的是：当同一个完整 UGS history 被不同方式切开、重新组合、改变允许的坐标／frame 表示，或用微分同胚同时变换 bulk 与 relational boundary data 时，振幅如何保持不变。这里存在三层不同的数学对象，不能用一句“递归天然可粘合”将它们混为一谈：

1. **源／历史层**：由完整 D37 母核产生路径测度、条件 disintegration、prefix-compatible histories 和 source-chart RN cocycle。
2. **几何／边界层**：由 M3/M5 的实际 null sheets、caps、corner、overlap receipts 及 M6 edge/joint receiving 确定边界几何和边界荷。
3. **量子／相位层**：由共同 reduced phase space、Fisher–M6 symplectic compatibility、Kähler polar structure、prequantum line 与保连接箭头提升定义振幅及其 \(U(1)\) cocycle。

因此本章的总体映射为
\[
\boxed{
\begin{gathered}
X_n\xrightarrow{\mathbb G_n}X_{n+1}
\ \text{（同一完整 UGS 母递归）}
\\
\Downarrow
\\
\text{D37 complete path law and typed correspondence}
\\
\Downarrow
\\
\text{admissible diffeomorphism / cut / gluing arrows}
\\
\Downarrow
\\
\text{kernel disintegration + associative composition + RN cocycle}
\\
\Downarrow
\\
\text{M5 geometric overlap + M6 edge/joint receiving}
\\
\Downarrow
\\
\text{H1--H5 common reduced Kähler/prequantum structure}
\\
\Downarrow
\\
\text{normalized }U(1)\text{ groupoid cocycle and amplitude pseudofunctor}
\\
\Downarrow
\\
\text{diffeomorphism and cut/gluing-order invariant amplitudes}.
\end{gathered}}
\tag{10.0}
\]

本章的 invariance 只对原始 M8 定义中的 admitted transformations 成立：bulk、embedding、boundary frame 和 relational observables 必须同时变换；切面必须处于匹配 overlap；粘合只改变括号化而保留物理因果插入顺序。它不声称任意大微分同胚、任意拓扑手术、任意无穷求和重排或任意非因果插入交换都自动成立。

## 10.1 唯一源头：完整 D37 状态、母核与双边界读出

### 10.1.1 完整状态与一次生成规则

本章始终从 D37 的完整状态出发：
\[
X_n=
(S_n,O_n,H_n^{\rm act},R_n^{\rm typed},
\Gamma_n,P_n,I_n,K_n,D_n).
\tag{10.1}
\]
其中原始 source/母源身份由 \(S_n\) 保留，内部观察为 \(O_n\)，活动历史为 \(H_n^{\rm act}\)，typed history/residual 为 \(R_n^{\rm typed}\)，owner registry/genealogy 为 \(\Gamma_n\)，物理指针、root、segment 与 chart 为 \(P_n\)，前沿视图为 \(I_n\)，父依赖 continuation kernel 为 \(K_n\)，context-dependent measure/denominator provenance 为 \(D_n\)。

一次完整递归仍是
\[
X_{n+1}
=
\mathbb G_n(X_n,\xi_{n+1}),
\qquad
\xi_{n+1}\sim
\Lambda(\mathcal O_n(X_n),d\xi),
\tag{10.2}
\]
其完整 transition law 为
\[
K_n(X_n,B)
=
\int
\mathbf1_{\{\mathbb G_n(X_n,\xi)\in B\}}
\Lambda(\mathcal O_n(X_n),d\xi).
\tag{10.3}
\]
目的空间不是只含物理出生者，而是
\[
\mathsf X_{n+1}
=
\mathsf X_{n+1}^{\rm phys}
\sqcup
\mathsf X_{n+1}^{\rm typed},
\tag{10.4}
\]
\[
K_n(X_n,\mathsf X_{n+1}^{\rm phys})
+
K_n(X_n,\mathsf X_{n+1}^{\rm typed})=1.
\tag{10.5}
\]
因此 M8 的切面不会把没有进入某个几何 patch 的历史 mass 删除，也不会把 typed residual 重新归一化成几何态。

### 10.1.2 两种边界读出：信息历史边界与几何 incidence 边界

令完整可数深度信息／历史脊柱为
\[
\mathsf H_\infty^{\rm info}
=
\varprojlim_n(\mathsf H_n^{\rm info},p_{m,n}).
\tag{10.6}
\]
它保留完整 physical、no-birth、terminal、stopped、unresolved、defective 与 restart-pending histories。未来可观测信息可以由其条件期望、source filtration 和母核 continuation law 读取。

另一方面，几何边界必须由实际 D15/D16 parent-geometric germ、M3/M5 boundary incidence、overlap、orientation、corner 和 selector receipt 认证。记其为
\[
\mathsf B_{\rm geom}^{\rm cert}
\hookrightarrow
\mathsf H_\infty^{\rm info}.
\tag{10.7}
\]
(10.7) 是 inclusion，不是 equality。历史脊柱是完整信息载体；经 receipt 认证的几何 incidence trace 是其中可以被解释为真实几何边界的子对象。由此：
- 一个 typed residual 可以保留预测信息与后续 continuation，但不因此成为 null face；
- 一个 M5 corner 是完整历史的几何读出，不会取代其 source/owner/history；
- 不能将信息路径上的 prefix compatibility 直接当成任意几何边界的 gluing theorem。

这项区分是 M8 的源端基础：完整路径测度可以在完整状态空间中作 disintegration；几何 matching 只能在实际认证的 overlap 上进行；振幅的 cut sewing 则还需要量子相位层的兼容。

## 10.2 M8 的箭头：同源协变、可逆重表达与有向状态更新

### 10.2.1 Admissible diffeomorphism 的同时作用

令 \(f\) 是一个 admitted spacetime diffeomorphism。它不能只作用于 bulk metric，同时冻结边界 embedding 或 frame。正确变换为
\[
g\longmapsto f^*g,
\qquad
X[g]\longmapsto X[f^*g]=f^{-1}\circ X[g],
\tag{10.8}
\]
且 relational boundary geometry 同时变换。于是
\[
X[f^*g]^*(f^*g)
=
X[g]^*g.
\tag{10.9}
\]
故由该 relational embedding 诱导的边界度量、coframe 与几何可观测量在同步变换下不变。

如果只变换 bulk、却固定 \(X\) 和 physical edge frame，则 (10.9) 不再描述纯重表达；那是一个真实的 edge displacement/normal-frame variation，携带 M6 charge，必须计入物理边界响应。M8 的 diffeomorphism invariance 不得把这类物理 edge motion 错当成 gauge redundancy。

### 10.2.2 R1 与 R3 是不同类型的箭头

本章使用两类 source-native maps：

- **R1 同源重表达**：同一物理 source、owner、segment 和 geometric germ 在不同 admitted chart/frame 表示中的可逆变换。它可作为 groupoid arrow，并由 M6 frame transition、Koopman/RN unitary 与相位提升作用。
- **R3 真实状态更新**：完整递归中的 parent-to-child transition \(X'\!=\mathbb G_n(X,\xi)\)。它通常改变 owner frontier、history、kernel、metric、diamond 或 typed destination，是有向 correspondence arrow，不因写成函数就成为可逆 groupoid arrow。

因此，R1 可以出现在允许逆元的 groupoid 中；R3 作为 category/correspondence 中的方向性箭头保留。除非另有证明存在实际双向同源物理等价，不允许把 R3 形式化求逆，也不要求其诱导 unitary equivalence。

### 10.2.3 N1–N4：从 UGS 生成器得到 source-native naturality

对 admitted 同源表示变换 \(f\)，设 \(F_n\) 是完整状态上的 Borel relabelling，\(\zeta_{f,n}\) 是源 mark 的相应变换，\(G_n^f\) 是变换后同一母构造器的表示。M8-UGS-01 的 naturality conditions 是：

\[
\boxed{
F_{n+1}\bigl(\mathbb G_n(x,z)\bigr)
=
\mathbb G_n^f
\bigl(F_nx,\zeta_{f,n}(z)\bigr).
}
\tag{10.10}
\]
这表示完整 successor construction 与同步重表达交换。

源 mark 条件律满足
\[
(\zeta_{f,n})_*Q_n(x,\cdot)
=
Q_n^f(F_nx,\cdot).
\tag{10.11}
\]
同时，source/owner/history 与 measure denominator 保持匹配：
\[
\mathfrak S_{n+1}^f(F_{n+1}x')
=
F_{\mathfrak S}\mathfrak S_{n+1}(x'),
\tag{10.12}
\]
\[
\mathfrak D_n^f(F_nx)
=
\mathfrak D_n(x)
\quad\text{仅在已证明的同一 source-context / same-denominator 表示中}.
\tag{10.13}
\]
(10.13) 不是说不同 context 的 denominator 相等；它是说在合法的同源 chart 重表达中，原分母及其 RN provenance 按正确 pullback 变换。

最后，任一 admitted relational observable \(\mathcal O_n\) 满足自然性：
\[
\mathcal O_n^f(F_nx)
=
\mathcal O_n(x)
\tag{10.14}
\]
或在其非标量类型中按相应 tensor/frame pullback 变换。

### 定理 10.1（UGS 有限深度路径律的 R1 协变）

在 (10.10)–(10.14) 成立的 admitted source/chart domain 上，对每一个有限深度 \(m\)，完整路径测度按 \(F_{0:m}\) 推前后与变换后的路径律相同：
\[
(F_{0:m})_*\mathbb P_{0:m}
=
\mathbb P_{0:m}^{\,f}.
\tag{10.15}
\]
对任何有界 Borel relational observable \(\mathcal O\)，
\[
\int\mathcal O^f\,d\mathbb P_{0:m}^{\,f}
=
\int\mathcal O\,d\mathbb P_{0:m}.
\tag{10.16}
\]

**证明。** 对 \(m=0\)，(10.15) 是初始 source law 的 N3 兼容性。假设深度 \(m\) 成立；由 (10.10)，child map 与状态变换交换；由 (10.11)，条件 mark law 也按同一 pushforward 变换。因此对任意有界 Borel \(\varphi\)，
\[
\begin{aligned}
&\int\varphi(F_{m+1}x')K_m(x,dx')\,\mathbb P_{0:m}(dx)
\\
&\quad=
\int\varphi(y')K_m^f(F_mx,dy')\,\mathbb P_{0:m}(dx),
\end{aligned}
\]
再用归纳假设即得深度 \(m+1\) 的推前等式。故 (10.15) 对所有有限 \(m\) 成立。(10.16) 由 observable naturality (10.14) 与测度 pushforward 得出。证毕。

### 10.2.4 可数深度推广

设 \(\mathbb P_{0:m}\) 的有限路径律满足 D37 prefix restriction：
\[
(p_{m,n})_*\mathbb P_{0:m}
=
\mathbb P_{0:n},
\qquad m\ge n.
\tag{10.17}
\]
由于 \(F\) 同样与 prefix maps 交换，(10.15) 的有限层等式构成一个 projectively compatible family。D32–D37/UGS-SW7 的有限到可数路径定理遂给出完整 path-space 上的推前等式。该推广对完整 path law 进行；它不会先将路径限制在“成功物理出生”子集，再把缺失的 typed destinations 归一化掉。

## 10.3 Cut 作为完整历史的条件 disintegration：tower law 与位置独立性

### 10.3.1 完整核在切面上的组合

设完整 UGS 历史在第 \(k\) 层被一个 measurable separator \(C_k\) 切开。记
\[
K_{k:n}(x_k,\cdot)
=
K_kK_{k+1}\cdots K_{n-1}(x_k,\cdot),
\qquad k<n.
\tag{10.18}
\]
对任意有界 Borel 函数 \(\Phi\)，
\[
\mathbb E[\Phi(X_n)\mid X_k]
=
\int K_{k:n}(X_k,dx_n)\Phi(x_n).
\tag{10.19}
\]
若 \(k<j<n\)，条件期望 tower property 给出
\[
\boxed{
K_{k:n}
=
K_{k:j}K_{j:n}.
}
\tag{10.20}
\]
这里 (10.20) 是 Markov kernel composition 的结合律。它不要求 \(K_iK_j=K_jK_i\)，也不允许交换物理插入顺序。

### 10.3.2 切面位置变化的测度恒等式

若两个切面 \(C_k,C_j\) 分离同一个完整历史前缀与后缀，且没有改变源 context、owner genealogy、typed destination 或条件变量，则通过 (10.20) 计算的完整联合路径律一致。换言之，切面位置改变只是对同一个条件联合律采用不同的 disintegration order：
\[
\int \mathbb P(dh_{\le k})
K_{k:n}(h_k,dh_{>k})
=
\int \mathbb P(dh_{\le j})
K_{j:n}(h_j,dh_{>j}).
\tag{10.21}
\]
式 (10.21) 是源端 cut-location independence。它本身不是量子振幅 invariance；要从它得到振幅不变，还需边界 matching、同一 reduced Hilbert fibre 与相位兼容。

### 10.3.3 Parenthesization 与因果序

对三段递归 cobordism \(M_1,M_2,M_3\)，kernel associativity 给出
\[
(K_3K_2)K_1
=
K_3(K_2K_1).
\tag{10.22}
\]
因此不同的 cut-parenthesization 给出相同的完整 source/history law。若对每一段同时附加物理插入 \(F_i\)，其顺序仍为有序复合；改变括号不改变箭头次序。除非有独立的 commutation theorem，不能将不同物理插入任意交换。

### 定理 10.2（UGS 完整历史的 cut-disintegration 与 associative gluing）

对于任意有限 cut decomposition，若各 cut 是完整 D37 history carrier 上的 measurable separator，则 (10.18)–(10.22) 成立，任意两种 parenthesization 产生同一完整 source path law，且物理因果插入序保持不变。

**证明。** (10.18) 是有限多个 Markov kernels 的标准复合。对三段分解，利用条件期望 tower property 得 (10.20)，kernel composition 对有界 Borel functions 的积分定义给出结合律 (10.22)。重复此论证得到任意有限 parenthesization 的相同结果。由于证明中从未交换核或插入算子，物理因果序自然保持。证毕。

## 10.4 Source-chart RN cocycle：切面改变不等于重新归一化

在两个匹配 source charts \(U_i,U_j\) 中，令 \(\Xi_{ij}\) 是实际 chart transition，\(\nu_i,\nu_j\) 是同一母源测度在两个表示中的坐标表达。若两者互相绝对连续，则
\[
J_{ji}
=
\frac{d\nu_j}{d(\Xi_{ij})_*\nu_i}
\tag{10.24}
\]
定义对应的 RN density。对三个重叠图册 \(U_i,U_j,U_k\)，Radon–Nikodym chain rule 给出
\[
\boxed{
J_{ki}
=
J_{kj}\circ\Xi_{ij}\;J_{ji}
}
\tag{10.25}
\]
（按 \(i\to j\to k\) 的变换方向理解）。这就是 source-chart positive cocycle。

若 \(h\) 是一条跨图册的完整历史，路径密度按每一步的 RN factors 相乘；中间 chart 的 \(J_{ji}\) 与逆向表示中的因子相消。故切面在已注册 overlap 中移动或改变坐标，不会改变完整路径测度的值。

不过，正 RN cocycle 只处理 measure density。它不自动给出量子 \(U(1)\) phase、Hilbert-space unitary lift 或 prequantum connection holonomy。后者是 M8 H5 的独立结构。二者在振幅中同时出现，但类型不同：
\[
\text{positive RN cocycle}\in\mathbb R_{>0},
\qquad
\text{phase cocycle}\in U(1).
\tag{10.26}
\]
不得用 (10.25) 代替 (10.26) 的后半部分。

## 10.5 M3/M5 几何切面与 M6 receiving：从源 disintegration 到实际边界匹配

### 10.5.1 同一实际 overlap 上的几何 matching

对两个相邻几何区域 \(\mathcal R_1,\mathcal R_2\)，其共同切面 \(S\) 必须来自同一个 receipt-certified source overlap。M5 提供
\[
q^{(1)}|_S=q^{(2)}|_S,
\tag{10.27}
\]
以及同一实际 corner/normal orientation 数据。M6 把它提升为共同的 connection、momentum bivector 与 edge reference frame 的 matching。若 \(S\) 是内部界面，两个区域诱导方向相反：
\[
\operatorname{or}(S_1)=-\operatorname{or}(S_2).
\tag{10.28}
\]
由 M6D 的 joint moment-map theorem，
\[
Q_{S_1}[\lambda]+Q_{S_2}[\lambda]=0,
\tag{10.29}
\]
并且 diagonal constraint
\[
\mathcal J_S[\lambda]
=
Q_{S_1}[\lambda]+Q_{S_2}[\lambda]=0
\tag{10.30}
\]
是 first class。两侧相对 frame 在 quotient 前仍作为 edge data 保留；不是把每侧 charge 单独置零。

### 10.5.2 M6F 的 paired \(dY\) 与代表依赖

对固定的 M6 variational representative \(\theta_0\)，若局部 potential 改写为
\[
\theta_i=\theta_0+dY_i,
\tag{10.31}
\]
bulk hypersurface potential 会增加 \(\int_SY_i\)。M6F 的 paired boundary prescription 同时取
\[
\Theta_{S,i}^{\rm edge}
=
\Theta_{S,0}^{\rm edge}-\int_SY_i.
\tag{10.32}
\]
于是 bulk 与 edge 相加后严格不变，取 field-space derivative 得 extended presymplectic form 不变。相邻区域的 \(Y_1-Y_2\) mismatch 在共同 cut 上按相反诱导 orientation 抵消。这是固定代表下的 paired invariance；不允许对一个未配对的 \(dY\) shift 宣称总理论自动不变。

### 10.5.3 Swept-side flux 结果的准确范围

M8-CUT-FLUX-01 使用的 cut deformation 域是 M2 affine-flat source-family tangent，满足
\[
\delta_{\rm aff}\omega=0,
\tag{10.33}
\]
并保持 M6B physical edge section 不变：
\[
\chi=\delta v\,v^{-1}=0.
\tag{10.34}
\]
于是 M6A 的 bulk current 在该 cut tangent 上逐点为零；M6B fixed-edge contribution 也在该 transported section 上为零。M6D 的 opposite-orientation joint cancellation 与 M6F 的 paired \(dY\) 分别保留各自的作用，组合后得到这一受限域上的 cut-swept flux cancellation。

(10.33)–(10.34) 不是完整 M6E first-order tangent 的条件。对于允许独立 \(\delta\omega\)、非平坦 radiative background 或实际变化 edge frame 的变分，不能将本节的 pointwise-zero-current 结论直接外推。一般 M8 振幅 theorem 对应的更广边界 receiving 由其原始 H2 条件保证，而不是通过扩张 M8-CUT-FLUX-01 的适用域得到。

### 10.5.4 D15/M5 pullback 不是任意 event 的接收定理

N=101 注册 T/P source cells 上，D15/D16 chart 与 M3/M5 null sheets、caps、corner 有精确同源 pullback。但第七章已说明该结果不表示任意后续事件 pair 都属于该 M5 diamond；e23 pair 在已登记 selector cell 中并不落在当前 M5 causal diamond 内。故几何 glue 必须逐一满足：
- 同一 event/root 与 source identity；
- 相同 owner/segment/pointer provenance；
- 实际 M5 incidence 与 chart overlap；
- 对应的 M6 boundary receiving；
- 方向、frame、RN 与 paired representative 相容。

不能仅凭两个事件属于同一个 UGS history，就宣称它们具有一条共同的几何边界。

## 10.6 M8 原始 Theorem 8.1 的五层接口假设

D37 路径自然性与 M6 几何 matching 是振幅不变性的源端和边界端；但要把它们提升成一个具有 Hilbert 内积和复相位的 Lorentzian amplitude，还需要 M8 原始 Theorem 8.1 的五项共同接口条件。它们不是额外增设的 root-instance acceptance gate，而是原始 M8 定义本身所使用的五层数学对象。

### H1 — 全局 tensor observable 的有限性与同域 Fisher 定义

原始 tensor/Hilbert observable 必须在其 admitted physical carrier 上有限，并满足使其成为 Hilbert observable 的可测/积分条件。若采用 second variation 作为 Fisher identity，则必须在同一个 common reduced tangent 上证明完整 source Fisher form 与该 second variation 一致：
\[
G_F(u,v)
=
D^2\mathcal A_{\rm GC}^{\rm red}(u,v)
\quad
\text{（仅当证明采用此 Hessian identity 时）}.
\tag{10.35}
\]
H1 本身不强制使用 Hessian identity；例如，可由完整 score martingale 与 mean-width/tensor finiteness 直接建立相应 observable。无论采用哪条路线，都不能把 owner count、有限一阶 score 或 kinetic-energy bound 直接当成完整 Fisher form。

### H2 — 完整 source current 与 M6 endpoint receiving 的分布恒等式

H2 包含两个类型不同、但必须在同一 source/owner/root/denominator 上匹配的部分。

首先，bulk source/Hilbert tensor 对 admitted test tensor 的全支撑弱恒等式：
\[
\langle T_H,\varphi\rangle_{\rm source}
=
\langle T_H,\varphi\rangle_{\rm covariant}
\tag{10.36}
\]
必须按原始完整支持测度解释，保留实际边界通量、RN 与 coarea factors。

其次，在物理出生、terminal/endpoint 和 admitted boundary incidences 上，PH signed endpoint current 必须与 M6 matter/boundary receiving distribution 相等：
\[
\boxed{
\mathcal J_{\rm PH}^{\rm end}
=
\mathcal J_{\rm M6}^{\rm receive}
}
\tag{10.37}
\]
(10.37) 是对全部 admitted compactly supported smooth test fields 的分布恒等式，不只是总质量相等、有限点值相等或总残差抵消。不同 event、不同 source denominator 与不同 owner channel 不得混合成一个标量来替代它。

### H3 — 同根完整 source-to-on-shell-M6 tangent lift

固定同一 UGS root 的实际物理状态 \(z_\star\)，source-to-field tangent map 必须把 admitted source directions 送到一个同时满足以下方程的完整线性化 tangent：
\[
D\mathscr E_{\rm PH}(z_\star)\,\delta z=0,
\qquad
D\mathscr E_{\rm conn}(z_\star)\,\delta z=0,
\tag{10.38}
\]
\[
D\mathscr C_{\rm ADM}(z_\star)\,\delta z=0,
\qquad
D\mathscr B_{\rm M6}(z_\star)\,\delta z=0.
\tag{10.39}
\]
最后一项包括 edge/corner/interface/endpoint 与固定边界代表的完整 receiving。物理零点存在性、抽象 IFT 或一条单独的 bulk field equation，均不能单独代替这一同源 tangent lift。

### H4 — 同一约化切空间上的 Fisher–symplectic 兼容

在同一个 reduced tangent \(\mathcal T_{\rm red}\) 上，完整递归 Fisher form \(G_F\) 与 M6 reduced symplectic form \(\Omega_{\rm red}\) 必须满足：
\[
G_F(u,u)>0
\quad (u\ne0\text{ in }\mathcal T_{\rm red}),
\tag{10.40}
\]
且 Fisher-null directions 与 PH gauge/null directions完全相同：
\[
\ker G_F=\ker\Omega_{\rm PH}^{\rm presymp}
\quad\text{before quotient}.
\tag{10.41}
\]
约化后 \(\Omega_{\rm red}\) 非退化，并与 M6/R1 chart changes 自然相容。只证明一个有限维正 Gram 或某一个 orbit plane 上的曲率等式，不能代替整个共同 reduced tangent 上的 kernel/nondegeneracy statement。

### H5 — 相对积分性、prequantum line 与 admitted-arrow lifting

在共同 reduced phase base \(\mathcal B_{\rm M8}\) 上，要求相对积分条件
\[
\boxed{
\left[\frac{\Omega_{\rm red}}{2\pi\hbar}\right]
\in H^2(\mathcal B_{\rm M8};\mathbb Z).
}
\tag{10.42}
\]
于是存在 Hermitian prequantum line bundle \(L\to\mathcal B_{\rm M8}\)，带连接 \(\nabla\)，其曲率 convention 为
\[
F_\nabla=-\frac{i}{\hbar}\Omega_{\rm red}.
\tag{10.43}
\]
对每个 admitted invertible diffeomorphism/cut/chart/frame groupoid arrow \(a:x\to y\)，要求存在保连接 lift
\[
\widehat a:L_x\to L_y.
\tag{10.44}
\]
这里的 arrow 是原始 M8 定义所许可的可逆重表达／匹配变换；R3 parent-to-child 更新仍是有向 correspondence，不因 H5 而自动获得逆元。

### 定理 10.3（M8 五项原始假设蕴含 Kähler 与 prequantum amplitude structure）

设 H1–H5 在同一个 UGS source/metric/M6 common reduced domain 上成立。则：

1. \(G_F\) 与 \(\Omega_{\rm red}\) 唯一确定兼容的 polar complex structure \(J\)；
2. 在固定 root 的共同线性约化切空间／affine-Hilbert chart 上，\(J\) 为常系数复结构，故其 Nijenhuis tensor 为零，并给出正定 Kähler metric；
3. reduced phase base 具有曲率为 (10.43) 的 prequantum line；
4. 每个 admitted invertible arrow 均可在该 line 上保连接提升；
5. 多箭头复合的提升差异构成归一化 \(U(1)\) groupoid 2-cocycle。

若将不同 root 的切空间进一步拼成非线性光滑基空间，则 H1–H5 的极化部分首先给出逐纤维兼容的 almost-Kähler 结构；全局 Kähler 还要求这些 \(J\) 在基空间方向可积（例如相应 Nijenhuis tensor 为零，或有保持 \(G_F,\Omega_{\rm red}\) 的平坦仿射识别）。本章的 Kähler 结论按原始 M8 common reduced linear phase chart 的范围理解，不把逐点极化无条件扩大成任意非线性参数空间的可积性定理。

**证明。** 由 H4，\(G_F\) 在 reduced tangent 上正定，\(\Omega_{\rm red}\) 非退化且反对称。定义线性算子
\[
A=G_F^{-1}\Omega_{\rm red},
\tag{10.45}
\]
其中 \(\Omega_{\rm red}(u,v)=G_F(Au,v)\)（固定该 sign convention）。由反对称性，\(A\) 对 \(G_F\) skew-adjoint；因此 \(-A^2\) 是正自伴算子。通过连续 functional calculus 定义
\[
\boxed{
J=A(-A^2)^{-1/2}.
}
\tag{10.46}
\]
\(A\) 与 \((-A^2)^{-1/2}\) 对易，故
\[
J^2=A^2(-A^2)^{-1}=-I.
\tag{10.47}
\]
并且 \(J\) 与 \(\Omega_{\rm red}\) 相容。在固定 root 的线性约化切空间上 \(G_F,\Omega_{\rm red}\) 是该 chart 上的固定双线性形式，故 \(J\) 为常系数，Nijenhuis tensor 为零；若转到跨 root 的非线性基空间，则需另外验证上一段所述的可积性。定义
\[
G_K(u,v)=\Omega_{\rm red}(u,Jv)
\tag{10.48}
\]
（按 (10.45) 的符号 convention），可验证它对称且正定，故给出 Kähler metric。H5 的积分性定理给出 \(L,\nabla\) 及曲率 (10.43)。每一个 admitted arrow 的连接保持 lift 由 (10.44) 给出。两条不同复合路径得到的保连接线性同构相差一个保连接的 \(U(1)\) multiplier；归一化恒等箭头使单位 multiplier 为 1。三箭头复合的结合律使这些 multipliers 满足 2-cocycle identity，详见下节。证毕。

## 10.7 Amplitude groupoid：从 D37 correspondence 到 normalized \(U(1)\) cocycle

### 10.7.1 D37 complete-kernel correspondence

对一个带 cut 的完整 history segment \(\mathfrak m:x\rightsquigarrow y\)，D37 transition kernel 首先定义一个带测度的 correspondence，其两端由 source fibre 与完整 conditional kernel 确定，中间 history variable 不被 marginalize 掉。在 H1–H4 给出的共同正 Hilbert/inner-product structure 上，该 measured correspondence 才提升为 Hilbert correspondence。两个相邻 segments 的 composition 是条件 disintegration：
\[
\mathcal E_{\mathfrak m_2\circ\mathfrak m_1}
\simeq
\mathcal E_{\mathfrak m_2}
\otimes_{\mathcal H_y}
\mathcal E_{\mathfrak m_1}.
\tag{10.49}
\]
三段复合的两种括号化由同一个完整联合核给出的 canonical associator 识别，因而满足 pentagon identity。此处保留 intermediate history、typed residual、owner genealogy 和 source denominator；端点 marginal law 不是一个 unitary，也不能与完整 correspondence 混同。

### 10.7.2 Koopman/RN 与 admitted R1 unitaries

对可逆 R1 chart map \(F\)，设 \(\nu\) 与 \(\nu'\) 是源纤维在两个坐标表示中的等价参考测度，且 \(F_*\nu\sim\nu'\)。定义
\[
J_F=\frac{d(F_*\nu)}{d\nu'}.
\]
则
\[
(U_F\psi)(y)
=
J_F(y)^{1/2}\psi(F^{-1}y)
\tag{10.50}
\]
定义 \(L^2\) unitary：
\[
\begin{aligned}
\|U_F\psi\|_{L^2(\nu')}^2
&=
\int J_F(y)|\psi(F^{-1}y)|^2d\nu'(y)\\
&=
\int |\psi(x)|^2d\nu(x)
=
\|\psi\|_{L^2(\nu)}^2.
\end{aligned}
\tag{10.51}
\]
反向变换使用 reciprocal RN derivative，给出 \(U_F^{-1}=U_{F^{-1}}\)。若 \(\nu'=F_*\nu\)，则 \(J_F=1\)，公式退化为纯 pullback Koopman unitary。该 unitary 是 measure/chart naturality 的 Hilbert lift；它本身不决定一个唯一的 prequantum phase。相位必须由 H5 的连接保持 lift 加以确定。

### 10.7.3 Path-spin phase fibre 与 rotation subgroup

M6B/M6C 的 Lorentz edge-frame action在已生成 timelike normal 的稳定子上含有 rotation subgroup。其 \(SO(3)\) action 可由 \(SU(2)\) spin-\(j\) lift 表示。中心元 \(-1\in SU(2)\) 在该表示上作用为
\[
(-1)^{2j}\in U(1).
\tag{10.52}
\]
因此 rotation-enriched R1 subgroupoid 上的 phase multiplier 为归一化 projective cocycle；整数 \(j\) 时中心 multiplier 平凡，半整数 \(j\) 时出现符号因子。若由 M6 corner orbit 得到相应 KKS period，则
\[
\frac1{2\pi\hbar}\int_{\mathcal O}\Omega_{\rm KKS}\in\mathbb Z
\tag{10.53}
\]
是其 prequantum integrality condition。具体 \(j\) 由真实 corner selector/period 决定，不能只凭表示理论预先指定。

这条 rotation-subgroup construction 是 M8 phase-fibre 的具体来源之一；扩张到全部 admitted cut/gluing/diffeomorphism arrows 时，仍由 H5 的 all-admitted-arrow connection-preserving lift 条件统摄，而不是由 \(SU(2)\) 中心符号单独推出。

### 10.7.4 Normalized groupoid 2-cocycle

令 \(a:x\to y\)、\(b:y\to z\) 为 admitted invertible arrows。选定保连接 lift \(\widehat a,\widehat b,\widehat{b\circ a}\)，定义
\[
\boxed{
\widehat b\,\widehat a
=
c(b,a)\widehat{b\circ a},
\qquad c(b,a)\in U(1).
}
\tag{10.54}
\]
对三个可复合箭头 \(a,b,d\)，由线性映射复合的结合律，
\[
(\widehat d\widehat b)\widehat a
=
\widehat d(\widehat b\widehat a).
\tag{10.55}
\]
左边等于
\[
c(d,b)c(d\circ b,a)
\widehat{d\circ b\circ a},
\]
右边等于
\[
c(b,a)c(d,b\circ a)
\widehat{d\circ b\circ a}.
\]
由于共同最终 lift 可约去，
\[
\boxed{
c(d,b)c(d\circ b,a)
=
c(b,a)c(d,b\circ a).
}
\tag{10.56}
\]
恒等箭头 \(1_x\) 的 lift 取 identity，并令
\[
c(1_y,a)=c(a,1_x)=1.
\tag{10.57}
\]
(10.56)–(10.57) 就是归一化 \(U(1)\) groupoid 2-cocycle。若同曲率连接相差 flat connection，则仍可能相差 flat holonomy character；该 character 必须由 H5 的规定 holonomy/gauge choice 固定，不能只从曲率 (10.43) 推出唯一性。

### 10.7.5 Amplitude pseudofunctor

令 \(\mathcal L\) 是 prequantum phase line 上的 Hilbert completion，并将每一个 admitted cobordism/correspondence 映射为相应的 unitary 或 Hilbert correspondence operator \(\widehat U(\mathfrak m)\)。对可复合的量子箭头，
\[
\widehat U(\mathfrak m_2)
\widehat U(\mathfrak m_1)
=
c(\mathfrak m_2,\mathfrak m_1)
\widehat U(\mathfrak m_2\circ\mathfrak m_1).
\tag{10.58}
\]
于是振幅
\[
\mathcal A_{\mathfrak m}
(\psi_{\rm out},\psi_{\rm in})
=
\langle\psi_{\rm out},
\widehat U(\mathfrak m)\psi_{\rm in}\rangle
\tag{10.59}
\]
按 phase line 与边界态的自然变换规律定义。cocycle identity 保证三段或更多段的所有合法 parenthesizations 给出相同总振幅。

这里的“pseudofunctor”并不表示每个方向性 D37 R3 update 都是 unitary groupoid isomorphism。完整 history 的 kernel segment 是 correspondence；只有 admitted invertible geometric/chart arrows 及满足 H5 的量子提升才在 phase groupoid 中可逆。

## 10.8 振幅切割与绝对收敛：Stanford (4.29)–(4.31) 的 UGS 推导

### 10.8.1 一次切面的 identity resolution

令 \(M=M_2\circ_\Sigma M_1\)，其两侧在同一个实际 cut \(\Sigma\) 上匹配 M5 induced fields，并由 M6 识别共同 edge/frame 与 opposite orientation。时间合成算子满足
\[
U_M=U_{M_2}U_{M_1}.
\tag{10.60}
\]
若 \(\{|e_\alpha\rangle\}\) 是共同 cut Hilbert fibre \(\mathcal H_\Sigma\) 的完整正交基，则
\[
I_{\mathcal H_\Sigma}
=
\sum_\alpha |e_\alpha\rangle\langle e_\alpha|
\tag{10.61}
\]
以强算子意义收敛。插入 (10.61) 得
\[
\boxed{
\langle\phi|U_{M_2}U_{M_1}|\psi\rangle
=
\sum_\alpha
\langle\phi|U_{M_2}|e_\alpha\rangle
\langle e_\alpha|U_{M_1}|\psi\rangle.
}
\tag{10.62}
\]
设 \(\mathcal H_\Sigma\) 可无限维。由于 unitary evolution 保持范数，Cauchy–Schwarz 给出
\[
\begin{aligned}
&\sum_\alpha
\left|
\langle\phi|U_{M_2}|e_\alpha\rangle
\langle e_\alpha|U_{M_1}|\psi\rangle
\right|
\\
&\quad\le
\left(\sum_\alpha|\langle e_\alpha|U_{M_2}^\dagger|\phi\rangle|^2\right)^{1/2}
\left(\sum_\alpha|\langle e_\alpha|U_{M_1}|\psi\rangle|^2\right)^{1/2}
\\
&\quad=
\boxed{\|\phi\|\,\|\psi\|.}
\end{aligned}
\tag{10.63}
\]
所以 (10.62) 的 identity-resolution sum 绝对收敛，即使 cut 上有无穷多个独立中间态也成立。这是振幅层的绝对收敛，不是对所有路径积分变量、任意图展开或任意发散级数的无条件绝对收敛声明。

### 10.8.2 切面坐标／frame 变化的两侧抵消

若共同 cut 的 chart/frame 改变由 unitary \(V_{ji}\) 实现，则 incoming factor 与 outgoing factor 分别变为
\[
|\psi\rangle\longmapsto V_{ji}|\psi\rangle,
\qquad
\langle\phi|\longmapsto
\langle\phi|V_{ji}^{-1}.
\tag{10.64}
\]
若有 prequantum phase，\(V_{ji}\) 包含 H5 的保连接 lift 与 boundary-action phase。对 identity resolution，
\[
\sum_\alpha
V_{ji}|e_\alpha\rangle
\langle e_\alpha|V_{ji}^{-1}
=
V_{ji}I_{\mathcal H_\Sigma}V_{ji}^{-1}
=I_{\mathcal H_\Sigma}.
\tag{10.65}
\]
因此中间 cut 的正测度 RN 因子和相位因子分别按 (10.25)、(10.56) 组合；两端 unitary/lift 的逆变换抵消，振幅不变。

### 10.8.3 多个切面的误差恢复估计

对有限串联 cobordisms \(M_1,\ldots,M_m\)，令 \(U_j\) 是相邻 cuts 间的 unitary evolution，\(P_j\) 是已保留中间态的正交投影。把被省略的态逐面恢复时，unitarity 与 \(\|P_j\|\le1\) 给出
\[
\begin{aligned}
&\left|
\langle\phi|
\bigl(U_m\cdots U_1
-U_mP_{m-1}U_{m-1}\cdots P_1U_1\bigr)
|\psi\rangle
\right|
\\
&\qquad\le
\|\phi\|
\sum_{j=1}^{m-1}
\left\|
(I-P_j)U_jP_{j-1}U_{j-1}\cdots P_1U_1\psi
\right\|,
\qquad P_0:=I.
\end{aligned}
\tag{10.66}
\]
该不等式由逐次插入投影的 telescoping identity 得到：
\[
\begin{aligned}
&U_m\cdots U_1-U_mP_{m-1}U_{m-1}\cdots P_1U_1\\
&=\sum_{j=1}^{m-1}
U_m\cdots U_{j+1}(I-P_j)
U_jP_{j-1}U_{j-1}\cdots P_1U_1.
\end{aligned}
\]
前面的 \(U_m\cdots U_{j+1}\) 均为 unitary，故取 operator norm 后得到 (10.66)。当各投影网强收敛到 identity 时，对有限个 \(j\) 逐步归纳可知已投影的入射态收敛到未截断态，右侧每项均趋于零。因此恢复所有中间态可恢复任意有限 subdivision 的完整振幅。该结论不要求把不同 cut 上的投影或物理插入彼此交换。

## 10.9 M8 振幅自然性的四种不变性

### 10.9.1 Admitted diffeomorphism invariance

由 (10.8)–(10.16)，完整 UGS path law 与 relational observables 在同步 bulk/boundary diffeomorphism 下保持不变。H2 确保 source current 与 M6 receiving 在相同 test domain 上匹配；H3 确保同一 source root 的 on-shell field/boundary tangent 符合方程；H4–H5 则给出相应 reduced Hilbert fibre 和连接保持 phase lift。因此
\[
\mathcal A_{f(\mathfrak m)}
(f\psi_{\rm out},f\psi_{\rm in})
=
\mathcal A_{\mathfrak m}
(\psi_{\rm out},\psi_{\rm in})
\tag{10.67}
\]
对 admitted arrow 成立。

### 10.9.2 Homologous cut-location invariance

对处于相同 matched source/geometry overlap 中、分离同一完整历史的两个 homologous cuts，source measure 的 equality 来自 (10.20)–(10.21)；边界几何与 M6 charge 的 equality 来自 (10.27)–(10.32)；cut-swept flux 必须由所用 tangent domain 上的 M6 current/edge receiving 完整接收。H1–H5 在共同 reduced phase base 上保证同一 Hilbert fibre、symplectic class 和 phase transport。因此 cut 在该 homologous matched domain 内移动，不改变总振幅。

若某一 cut deformation 产生实际 swept-side flux，且该 flux 尚未包含在相应 M6 receiving 中，则不能直接调用本结论；必须把该通量作为边界响应纳入 H2/H3 的共同定义域。

### 10.9.3 Reparenthesization of gluing

对三段 cobordism，source kernel composition 由 (10.22) 结合；Hilbert correspondence composition 由 (10.49) 的 associator 和 pentagon 识别；量子 lift 的相位由 (10.56) 2-cocycle identity 保证。故
\[
(\mathfrak m_3\circ\mathfrak m_2)\circ\mathfrak m_1
\quad\text{与}\quad
\mathfrak m_3\circ(\mathfrak m_2\circ\mathfrak m_1)
\tag{10.68}
\]
得到同一总 amplitude。

该结论是切割和粘合的**括号化不变性**。它并不推出不同物理插入算子可以任意交换，也不允许打乱 physical causal insertion order。

### 10.9.4 Boundary chart/frame representative invariance

在实际同源 overlap 上改变内部 boundary chart、screen frame 或 normal-frame representative，measure 部分按 RN cocycle (10.25) 变换，phase 部分按连接保持 lift/cocycle (10.54)–(10.57) 变换，M6 opposite-orientation charge 与 paired \(dY\) 确保两侧 receiving 不留下未配对的内部 corner 项。因此中间态求和中的 \(V^{-1}V\) 抵消，振幅保持不变。

## 10.10 主定理：UGS 原始 M8 的条件性振幅不变性

### 定理 10.4（UGS 内生 diffeomorphism、cut/gluing 与振幅自然性）

设一个 UGS source-history system 满足 D37 完整状态递归与 D32–D37/SW finite-to-countable compatibility；在 admitted regular geometry domain 上满足 M1–M7 已建立的 source-native metric、M3/M5 boundary incidence、M6 edge/joint receiving 和 M7 source-to-field variational identity。若该共同 reduced domain 还满足 M8 原始 H1–H5，则：

1. 每个 admitted R1 diffeomorphism/chart/frame arrow 对完整 source path law 与 relational observables 自然；
2. 完整历史可沿任意有限 homologous cut decomposition 作条件 disintegration，cut location 和 parenthesization 不改变源路径律；
3. matched geometric cuts 上的 M5/M6 boundary data、oriented joint charges 和 paired potential representatives 相容；
4. 每个固定 root 的 common reduced linear phase chart 具有由 Fisher–M6 symplectic polar structure 定义的 Kähler geometry 与 prequantum line；若进一步拼成非线性跨 root base，则须另验证复结构可积性；
5. admitted invertible diffeomorphism/cut/gluing arrows lift 为保连接的 phase maps，其 composition multipliers 构成 normalized \(U(1)\) groupoid 2-cocycle；
6. 对任意固定物理 causal insertion sequence，Lorentzian amplitudes 在 admitted diffeomorphism、matched cut movement、gluing reparenthesization 和中间 chart/frame 变换下不变；
7. 每个切面上的 intermediate-state resolution 在 Hilbert amplitude 中绝对收敛，且有限多切面的 projection-restoration estimate 可恢复原振幅。

**证明。**

**第一步：source naturality。** 由 N1–N4 即 (10.10)–(10.14) 的归纳论证，得有限路径律 pushforward (10.15)。D37 prefix compatibility 与 D32–D37/SW countable promotion 将其延拓到完整路径空间，因此 admitted R1 diffeomorphism 不改变完整 source/history law。R3 仍保留为方向性 correspondence。

**第二步：cut disintegration。** 任意有限切面分解由完整 kernel composition (10.18) 定义，tower property 给出 (10.20)–(10.21)，故 source law 与 cut location/parenthesization 无关。该步骤不使用 kernel commutativity，也不改变插入次序。

**第三步：几何边界接收。** 在同一 receipt-certified overlap 上，M5 pullback 给出 induced metric、null/cap/corner incidence；M6 connection/edge construction 给出 reference frame 与 moment map；M6D 的 opposite-orientation identity (10.29) 抵消内部 joint charges；M6F 的 paired \(dY\) prescription 抵消局部 representative mismatch。H2/H3 保证该几何接收与源 current、on-shell field tangent 在同一共同定义域上一致。信息历史 residual 未被当成额外几何面。

**第四步：reduced Kähler/prequantum 结构。** H1–H4 给出共同 reduced tangent 上的正定 Fisher form与非退化 M6 reduced symplectic form；由 (10.45)–(10.48) 的 polar decomposition 得 Kähler structure。H5 的积分性条件给出 prequantum line 与曲率 (10.43)。

**第五步：相位群胚。** 对每个 admitted invertible arrow 使用 H5 的 connection-preserving lift；两个复合 lift 之差为 \(U(1)\) multiplier。由三个箭头复合结合律，得 (10.56) cocycle identity，并由恒等 lift 得 (10.57) normalization。结合 D37 correspondence associator 与 M6 boundary descent，形成 amplitude pseudofunctor。

**第六步：cut amplitude。** 在 matched cut Hilbert fibre 插入 identity resolution 得 (10.62)；由两侧 unitary evolution 与 Cauchy–Schwarz 得 (10.63) 的绝对收敛。代表改变按 (10.65) 抵消；多切面 projection restoration 由 (10.66) 控制。因而 cut 移动、重新括号化和中间 chart/frame 变化不改变振幅。

**第七步：causal order。** 整个论证只使用 kernel、correspondence 与 unitary operator composition 的结合律；未交换不同物理插入。因此原 causal insertion order 保持。上述各步合并即得七项结论。证毕。

### 推论 10.5（R1–R3 的正确相容性）

在定理 10.4 的域上：
- R1 chart/frame transformations 是 admitted invertible groupoid arrows，可提升为 unitary/保连接 phase maps；
- R3 parent-to-child transformations 保持完整 D37 correspondence 与 prefix naturality，但通常仍是有向箭头；
- typed residual histories 继续携带 source measure 和 continuation kernel，不会被强迫进入 R1 几何 groupoid。

**证明。** R1 的可逆性与 unitary lift由 (10.10)–(10.15)、(10.50)–(10.51) 和 H5 给出；R3 的含义是 (10.2) 的真实 successor construction，而 (10.5) 表示其目标类型可能不同，故没有逆箭头的来源。typed residual 的保留由完整 path law 与 deterministic Borel projection 保证。证毕。

## 10.11 从有限层到可数层：完整 history correspondence 的自然投射

将 M8 相关 outputs 按类型整理为五层投射：
\[
\Pi_n=
(\Pi_n^{H1},\Pi_n^{H2},\Pi_n^{H3},\Pi_n^{H4},\Pi_n^{H5}),
\tag{10.70}
\]
分别对应：
- source law differential/Fisher observable；
- bulk tensor/current 与 endpoint/M6 receiving distributions；
- physical field/ADM/M6 solution data；
- reduced Fisher–symplectic/Kähler structure；
- prequantum connection 与 phase-groupoid lift。

在共同定义域上，prefix naturality 的交换式为
\[
\boxed{
\Pi_{i,m}\circ p^{\rm UGS}_{m,n}
=
p^{(i)}_{m,n}\circ\Pi_{i,n},
\qquad m\ge n.
}
\tag{10.71}
\]
(10.71) 是 componentwise typed projection law。若某层的对象只在 receipt-certified regular carrier 上定义，其 \(p^{(i)}_{m,n}\) 也只在相应共同域上使用；不能把它扩展到所有 typed residual。完整信息历史路径仍由 \(p^{\rm UGS}_{m,n}\) 定义并保留全部质量。

对 prequantum phase，有限层 connection-preserving lifts 还必须与 inclusion/isometric embeddings 相容：
\[
\widehat\Phi_{m,n}\circ\widehat\Phi_{n,k}
=
c_{m,n,k}\widehat\Phi_{m,k},
\tag{10.72}
\]
其中 \(c_{m,n,k}\) 满足相应的 normalized cocycle relation。若要将 finite-layer phase lift 推广到完整可数箭头群胚，必须保留 line/connection/holonomy 的相容性，而不只是 \(L^2\) path law 的极限。M8-GEN-02 的 Hilbert/polar promotion 与 M8-GEN-03 的 recursive phase-generation law 正是在这一层处理这些条件。

## 10.12 与 Stanford v1 的逐项连接

### 10.12.1 §3.6：几何边界数据的匹配

Stanford v1 §3.6 要求相邻子区域在共同界面上匹配 tetrad、connection、null boundary data 和 normal frame，并区分共同 frame 的 gauge transition 与真实 edge displacement。UGS M5 提供同源 induced geometry，M6B–M6F 提供 relative edge frame、Lorentz charge、opposite-orientation joint 与 paired \(dY\) representative。由此同一界面上的匹配不是仅比较坐标，而是比较同源几何与变分接收数据。

### 10.12.2 §4.1：相对 \(S\)-矩阵和 Lorentzian path integral

Stanford v1 §4.1 使用 reference action \(I_0\)、deformation \(V\) 与 relative \(S\)-matrix
\[
R_V(F)=S_I(V)^{-1}S_I(V+F),
\tag{10.73}
\]
并通过 cap boundary phase 的 incoming/outgoing cancellation 得到 Lorentzian path integral。UGS M8 的 source-history correspondence 提供 cutwise state/measure composition；M6/M7 的共同 boundary action 与 source functional 固定 boundary-phase representative；H5 的 connection-preserving lift 使该相位可以在 admitted chart changes 中一致传输。

### 10.12.3 §4.2：GNS 表示与同一内积中的干涉

Stanford v1 以 incoming Gaussian state 给出固定面积 sector 的 Fock space，再通过 pure state extension 与 GNS construction 得到
\[
\langle a|b\rangle_\omega=\omega(a^\dagger b),
\qquad
\pi_\omega(a)|b\rangle=|ab\rangle.
\tag{10.74}
\]
其表示在相应纯态条件下生成 type-I factor，并用统一内积处理干涉和中间态求和。UGS M8 不在本章重新证明 M9 的正性和 M10 的 tensor-factor representation；本章使用 M8 H1–H5 提供的 common reduced Hilbert/phase base，使 GNS/phase correspondence 可在同一切面上比较。M9–M10 的具体构造将在第十一章完成。

### 10.12.4 §4.4：因果切割与绝对收敛

Stanford v1 §4.4 的 (4.29) 是切面上的 identity resolution，(4.30) 用 Cauchy–Schwarz 证明中间态振幅和绝对收敛，(4.31) 控制有限多切面的投影截断恢复。本章的 (10.62)–(10.66) 逐式给出同一结构在 UGS complete-kernel / M6 boundary / M8 phase-lift 上的接口。共同 cut 上的 incoming/outgoing frame unitary 与 phase lift 互逆，故中间坐标变换不改变和式。

### 10.12.5 Figure 28：切面改变与无切面振幅相等

Stanford Figure 28 明确要求同一外部态和源下，无论在哪一处切开、或完全不切开，振幅都应相等。UGS 的证明不是只依赖 Markov kernel associativity：它还使用共同 reduced Hilbert fibre、H5 保连接 phase lift、M6 joint cancellation 与 (10.63) 绝对收敛，从而把源层的 cut-disintegration 真正提升为 amplitude-level cut invariance。

## 10.13 本章结论与第十一章输入

本章已从 UGS 完整自指递归与其几何／信息双投影出发，构造并证明了 M8 所需的连续数学链：

1. D37 完整路径律在 admitted R1/source-chart relabellings 下的有限与可数自然性；
2. 完整历史上的 cut disintegration、tower law 和 kernel-associative gluing；
3. 同一 source-context 上的正 RN cocycle，且不与 \(U(1)\) phase 混同；
4. M5 实际几何 overlap、M6 opposite-orientation joint cancellation 与 paired \(dY\) representative；
5. M8 原始 H1–H5 对共同线性 reduced phase chart 的 Kähler polarization 与 prequantum structure 的蕴含（跨 root 非线性拼接时另保留可积性条件）；
6. D37 correspondences、R1 Koopman/RN unitaries、path-spin phase fibre 与 normalized \(U(1)\) groupoid cocycle；
7. 切面 identity resolution 的绝对收敛、有限多切面的 projection-restoration estimate，以及在固定因果插入序下的振幅 diffeomorphism/cut/gluing invariance。

本章明确区分：源端 cut associativity、几何边界 receiving 和量子 phase sewing 是三种不同类型的定理；M8 的振幅不变性只有在它们落于同一 admitted common domain，并具备 H1–H5 的原始数学结构时才推出。原始 M8 theorem-only formulation 已明确：无需再增加 canonical-root instance receipt 或 G1–G6 作为独立 closure axioms；本章也未将 R3 真实状态更新伪装成可逆 groupoid arrow。

**下一章第十一章 M9–M10** 将从本章统一的 reduced Hilbert/phase-correspondence 输入，继续构造正性、GNS 表示、type-I Hilbert factor、tensor/monoidal product、disjoint-union amplitude factorization 与 null quotient。它们会在 M8 已证明的同一切面内积和有序 composition 上工作，而不会把 UGS 离散递归层数当成连续物理时间，也不会用纯测度 RN cocycle 代替 Hilbert positivity。

---

## 本章控制性仓库文献

### M8 原始定义与 2026-12-09 theorem-only 修正
- [M8 Original Closure 01 — Original Definition and Five Hypotheses](../gravity/GBC-U2-M8-ORIGINAL-CLOSURE-01_Original_Definition_Five_Hypotheses_BackSubstitution_2026-12-04.md)
- [M8 Original Theorem-Only Closure and Retraction of Instance Gates](../gravity/GBC-U2-M8-ORIGINAL-THEOREM-ONLY-CLOSURE-AND-RETRACTION-OF-INSTANCE-GATES-2026-12-09.md)
- [M8 Remaining Original Theorems and H1 Closure](../gravity/GBC-U2-M8-REMAINING-ORIGINAL-THEOREMS-AND-H1-CLOSURE-2026-12-09.md)
- [M8 Current Core Closure Corrigendum and Chronological Re-audit](../gravity/GBC-U2-M8-CURRENT-CORE-CLOSURE-CORRIGENDUM-AND-THREE-DIRECTORY-CHRONOLOGICAL-REAUDIT-2026-12-09.md)

### UGS source naturality、cut/gluing 与 phase correspondence
- [M8-UGS-01 — Source-Native Diffeomorphism, Cut and Gluing Naturality](../gravity/GBC-U2-M8-UGS-01_Source_Native_Diffeomorphism_Cut_and_Gluing_Naturality_2026-12-03.md)
- [M8 — Diffeomorphism, Cut and Gluing Order Invariance](../gravity/GBC-U2-M8_Diffeomorphism_Cut_and_Gluing_Order_Invariance_2026-11-29.md)
- [M8-UGS-05 — Global Tensor–Hilbert–Hamiltonian to Amplitude Synthesis](../gravity/GBC-U2-M8-UGS-05_Global_Tensor_Hilbert_Hamiltonian_to_Amplitude_Synthesis_2026-12-03.md)
- [M8-GEN-01A — D37 Kernel-Correspondence Functor and Pentagon Theorem](../gravity/GBC-U2-M8-GEN-01A_D37_Kernel_Correspondence_Functor_and_Pentagon_Theorem_2026-12-03.md)
- [M8-GEN-01B — Path-Spin Phase-Fibre Correspondence and Rotation Cocycle](../gravity/GBC-U2-M8-GEN-01B_PathSpin_Phase_Fiber_Correspondence_and_Rotation_Cocycle_2026-12-03.md)
- [M8-GEN-01C — M6 Boundary Descent and Correspondence Naturality](../gravity/GBC-U2-M8-GEN-01C_M6_Boundary_Descent_and_Correspondence_Naturality_2026-12-03.md)
- [M8-GEN-01D — Amplitude Pseudofunctor and U(1) Groupoid Closure Theorem](../gravity/GBC-U2-M8-GEN-01D_Amplitude_Pseudofunctor_and_U1_Groupoid_Closure_Theorem_2026-12-03.md)
- [M8-GEN-02 — Finite-to-Infinite Spin/Hilbert Promotion and Groupoid Phase](../gravity/GBC-U2-M8-GEN-02_Finite_to_Infinite_Spin_Hilbert_Promotion_and_Full_Groupoid_Phase_Obstruction_2026-12-03.md)
- [M8-GEN-03 — UGS All-Arrow Finite-Layer Phase-Generation Law](../gravity/GBC-U2-M8-GEN-03_UGS_All_Arrow_Finite_Layer_Phase_Generation_Law_2026-12-03.md)
- [M8-GEN-04 — Same-Recursive-Source Response Jet and Minimal Observable](../gravity/GBC-U2-M8-GEN-04_UGS_Same_Recursive_Source_Response_Jet_and_Minimal_Observable_2026-12-03.md)

### DRA-03 topology, phase and certified boundary descent
- [DRA-03 — UGS Endogenous Stratified Homology and Bulk–Edge Index Audit](../gravity/GBC-U2-DRA-03_UGS_Endogenous_Stratified_Homology_and_Bulk_Edge_Index_Audit_2026-12-04.md)
- [DRA-03K — Residual Relative Bulk–Edge M8 Determinant Independent Audit](../gravity/GBC-U2-DRA-03K_UGS_Residual_Relative_Bulk_Edge_M8_Determinant_Independent_Audit_2026-12-04.md)
- [UGS Phase Generation 02-R — Existing Generative Theorems Full-Chain Composition](../gravity/GBC-U2-UGS-PHASE-GEN-02-R_Existing_Generative_Theorems_Full_Chain_Composition_2026-12-03.md)
- [M1–M12 to M8 Five-Layer Cross-Projection and Joint-Lift Theorems](../gravity/GBC-U2-M1-M12-TO-M8-FIVE-LAYER-CROSS-PROJECTION-AND-JOINT-LIFT-THEOREMS-2026-12-08.md)
- [UGS–M8 Five-Layer Natural Projection and Conditional Amplitude Closure](../gravity/GBC-U2-UGS-M8-FIVE-LAYER-NATURAL-PROJECTION-AND-CONDITIONAL-AMPLITUDE-CLOSURE-THEOREM-2026-12-08.md)

### M6 receiving and same-source boundary structure
- [M6 Original Proposition — Same-Source Global Closure and Independent Audit Package](../gravity/GBC-U2-M6_Original_Proposition_Global_Closure_and_Independent_Audit_Package_2026-11-30.md)
- [M6A — Source-Native Connection and Boundary Presymplectic Matching](../gravity/GBC-U2-M6A_Source_Native_Connection_and_Boundary_Presymplectic_Matching_2026-11-29.md)
- [M6B — Source-Native Lorentz Edge-Mode Extension](../gravity/GBC-U2-M6B_Source_Native_Lorentz_Edge_Mode_Extension_2026-11-29.md)
- [M6C–M6F — Corner Charges, Joint Matching, Non-flat Variations and Boundary Compatibility](../gravity/GBC-U2-M6C_to_M6F_Corner_Charges_Joint_Matching_Nonflat_Variations_and_Boundary_Compatibility_2026-11-29.md)
- [Chapter 8 — M6 Endogenous Phase Space, Edge Modes and Boundary Charges](UGS-Special-Edition_Part-3_Chapter-8_M6_Endogenous-Phase-Space-Edge-Modes-Boundary-Charges_2026-12-09.md)

### Stanford v1
- Stanford, arXiv:2611.34924v1, §3.6 and §§4.1–4.4; equations (4.2d)–(4.2e), (4.3)–(4.19), (4.29)–(4.31); Figures 19, 28–30; Appendix C.1.


---

## 10.8 修订版本 1.2：原始 M8 H1–H5 与 Theorem 8.1 的全局闭合（2026-12-11）

> **控制性修订说明。** 本节取代本章 1.1 版中将 M8 原始接口列为 `PARTIAL/OPEN` 或将指定 root 实例化作为必要门槛的过渡性结论。原始 Theorem 8.1 的假设、量词和 admitted groupoid 不变；本节只回代已完成的 H1–H5 证明。

**定理 10.8（原始 H1–H5 蕴含 M8 内生振幅闭合）。** 在原始 M8 的 admitted preparation、同一 reduced-base 和原始 admitted cut/gluing/diffeomorphism groupoid 上，五项原始假设现均已在声明域内闭合：

- **H1（完整 Fisher 结构）：** 复用已完成的 UGS/source Fisher 结构及其完整响应定义，不把某一种 score 拼接或指定数值实例化方法追加为验收条件。
- **H2（PH-02 分布恒等式）：** 复用同一 source/PH/M6 receiving 的分布恒等式；不把某一局部 pair-current 构造路线误作唯一证明方式。
- **H3（同源 on-shell PH/ADM/M6）：** 复用完整 source-coupled PH 解、ADM 数据及 M6 receiving；不以未完成的全场 R3 双射替代原始非空解要求。
- **H4（Fisher–M6 极化）：** 三核同基空间识别后，同一 reduced tangent 上的 Fisher 正定形式与完整 M6 reduced symplectic form 给出唯一兼容极化／Kähler 结构。
- **H5（预量子线与群胚相位）：** 在同一 H4 quotient 上，relative integrality、Hermitian prequantum line、完整 M6 curvature、原始 admitted groupoid 的保连接提升及归一化 (U(1)) 比较 cocycle 均闭合。

于是原始 H1–H5 合取给出
[
\boxed{H1\land H2\land H3\land H4\land H5
\Longrightarrow \text{M8 endogenous amplitude closure}.}
	ag{10.8.1}
]
在本次回代的已闭合输入下，原始五项 antecedents 均已满足，故最终结论为
[
oxed{M8=\mathrm{GLOBAL\_PASS}.}
	ag{10.8.2}
]

**不增加额外门槛。** 原始 M8 不要求另交 canonical-root 实例化、逐 owner 或逐箭头清单、特定 G1–G6 证明路线、某一唯一 Fredholm/partition-of-unity 构造或额外数值收据。H1–H5 的抽象数学性质仍是原始 Theorem 8.1 的真实假设，不能删去；被撤销的是将可选证明技术提升为原始公理或闭合门槛。Theorem 8.1 的 admitted groupoid 量词与条件结构保持原样。

**控制性依据：** `GBC-U2-M8-ORIGINAL-THEOREM-ONLY-CLOSURE-AND-RETRACTION-OF-INSTANCE-GATES-2026-12-09.md`；`GBC-U2-M8-H4-H5-FINAL-COMMON-QUOTIENT-BACKSUBSTITUTION-AND-ORIGINAL-CLOSURE-2026-12-10.md`。
