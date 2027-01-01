# M8 原始定理口径：仅按 Theorem 8.1 闭合，撤销额外实例化门槛

- 日期：2026-12-09
- 分支：`research/cce-088-first-connector-bridge`
- 控制原文：`GBC-U2-M8-UGS-05_Global_Tensor_Hilbert_Hamiltonian_to_Amplitude_Synthesis_2026-12-03.md` §8 及其 2026-12-04 原始定义口径纠偏；`GBC-U2-M8-UGS-04_Real_Symplectic_to_Unique_Complex_Phase_Generation_Audit_2026-12-03.md` 的同日更正；`GBC-U2-M8-UGS-04B_EXT1_W2_618D_Common_Carrier_Triple_Structure_and_Germ_Descent_2026-12-03.md` 的同日更正。
- 目的：纠正将证明路线/充分收据误列为 M8 原始闭合门槛的做法；不改动原始 H1–H5 数学内容。

---

## 0. 最终纠正

**M8 要求的是原始 M8 定理成立；不要求另行提交某个 canonical root 的具体实例化收据。**

控制文件 M8-UGS-05 §8 已经给出完整的 Theorem 8.1（UGS endogenous M8 amplitude closure），并证明其条件蕴含。更重要的是，该文件 §2026-12-04 原始定义口径纠偏明确写明：

- Theorem 8.1 已作为条件定理 CLOSED；
- **No separate canonical-root instantiation/receipt is an M8 closure condition**；
- H1–H5 只按原始数学内容判断；
- 证明可以是 direct、source-native、abstract 或任何有效构造；
- 不得因为某种可选证明路线或 canonical-root 收据未完成，就把已证明定理降为 OPEN。

因此，上一轮把 G1–G6 的具体实例化收据作为必须继续补齐的 M8 闭合缺口，是口径错误。本报告撤销该要求。旧报告中 G1–G6 的估计、拼接、defect 分解和 Fredholm 路线，可保留为可选证明工具；它们不构成六项额外公理，也不构成六项实例化验收门槛。

## 1. 原始 Theorem 8.1（按原量词重述）

设 (mathfrak D) 为一个 admitted complete D37 carrier，包含原始 source、owner genealogy、history、mother kernel、measure、denominator/RN provenance，以及 physical、terminal 和 typed-residual destinations。对原始定义所量化的 canonical physical roots，在该共同载体上考虑：

- 全局 tensor observable 及其在可微时的二阶变分；
- source Fisher form；
- PH-02 tensor/edge current 与 endpoint/M6 receiving distributions；
- source-to-on-shell-M6 tangent lift；
- reduced PH/M6 symplectic structure；
- 原始 admitted cut/gluing/diffeomorphism groupoid。

假设以下**原始五项条件**：

**(M8-1) Tensor/Fisher compatibility.** 全局 tensor observable 在 relevant carrier 上有限；若使用其可微二阶变分，则该二阶变分与同一 reduced tangent 上的 complete source Fisher form 一致。

**(M8-2) Distributional current/receiving identity.** PH-02 tensor-current/edge-current commuting identity，以及全部 endpoint/M6 boundary receiving equalities，作为分布恒等式成立。

**(M8-3) Source-to-on-shell-M6 lift.** 完整 source-to-on-shell-M6 lift 满足线性化 PH bulk、edge、corner、interface 方程与初始 ADM constraints。

**(M8-4) Positive reduced Kähler input.** Complete Fisher form 在恰好 PH gauge/null quotient 后严格正；pullback M6 symplectic form 在同一 reduced tangent 上非退化；共同 R1 naturality 成立。

**(M8-5) Prequantum/groupoid phase input.** Reduced form 满足原始 relative integrality；相应 prequantum line admits anomaly-free connection-preserving lift of the original admitted UGS cut/gluing/diffeomorphism groupoid；flat holonomy/character 在原始声明的 gauge equivalence 下固定。

则定义
[
A=G_F^{-1}Omega_{m red},qquad
J=A(-A^2)^{-1/2},
]
并由
[
G_K(u,v)=Omega_{m red}(u,Jv),qquad
F_\nabla=-\frac{i}{\hbar}\Omega_{m red}
]
得到自然 Hermitian/Kähler 结构、prequantum line 与连接。原始 admitted groupoid 的保连接提升给出 (U(1))-valued comparison cocycle；结合律给出 normalized cocycle identity。因此 amplitude sections 在原始允许的 diffeomorphism 与 cut/gluing reparenthesization 下不变，且保持 physical causal insertion order。

**结论：Theorem 8.1 的条件蕴含已经证明，状态为 (oxed{mathrm{CLOSED\_CONDITIONAL}})。**

## 2. 证明

由 (M8-1) 与 (M8-3)，source Fisher form 与 M6 reduced symplectic form 定义在同一 reduced tangent 上；(M8-4) 保证 Fisher form 正定且 symplectic form 非退化，并保证两者对 R1 传输自然。因此 (A=G_F^{-1}Omega_{m red}) 是可逆的 (G_F)-skew-adjoint 算子，其极分解给出兼容复结构 (J=A(-A^2)^{-1/2})。由标准极化恒等式，(J^2=-I)，且 (G_K=Omega_{m red}(cdot,Jcdot)) 为正 Hermitian-compatible metric。

由 (M8-5) 的 relative integrality，存在曲率为 (-iOmega_{m red}/hbar) 的 prequantum line/connection。对原始 admitted groupoid，保连接提升的复合与直接提升之差是 (U(1)) 标量；三箭头复合的两种结合方式相等，故比较标量满足 groupoid 2-cocycle identity。固定原始 gauge equivalence 下的 flat holonomy/character 后，相位歧义恰好按原始等价关系消除。

最后，(M8-2) 保证 PH tensor/edge current 与 endpoint/M6 receiving 以同一分布对象进入振幅构造；(M8-3) 保证其 field/ADM 解空间与 reduced tangent 相容；D37 source-law cut disintegration 和 R1 naturality 保证上述结构在完整历史切片与原始 admissible chart arrows 下自然。故得到原始 amplitude invariance 及因果插入顺序保持。证毕。

该证明只使用原始 Theorem 8.1 的五项 antecedents；不使用任何额外的 canonical-root numerical receipt、逐方向求逆、特定 pair-current factorization 或可选 determinant pullback。

## 3. 必须剥离的“额外实例化条件”

| 旧 G1–G6 表述 | 正确处理 | 是否为独立 M8 门槛 |
|---|---|---|
| 十个实际 DQM score、每列 (M_{1,A},M_{2,A})、逐层 conditional score-square sum | 可作为证明 complete Fisher 的一种分析路线；其他直接/抽象 Fisher 证明同样允许 | 否 |
| countable open cover、局部 RN/Gram domination、partition-of-unity 拼接 | 可作为证明分布 current identity 的一种路线；不要求指定该拼接方法 | 否 |
| 内部 pair Radon current、pair divergence、normal trace、特定 (Pi_{23}^{M6}) | 是一种可能的 H2 receiving 实现；原始要求是 PH-02 与 endpoint/M6 receiving 的分布恒等式，可直接证明 | 否 |
| 十列 (v_A)、十个 cokernel annihilation、Fredholm 求解及 (kermathbb L=mathcal G) 的逐项收据 | 是 source-to-on-shell-M6 lift 的一种充分构造；原始要求是完整 lift 满足线性化 PH/ADM 方程 | 否 |
| 在指定 (R_star) 上单独实例化共同 Fisher–PH quotient、逐项核对 null kernel | 正定 Fisher、非退化 symplectic form 和共同 R1 naturality 属于原始 (M8-4)；但指定根的数值/函数实例收据不是额外条件 | 否（原始抽象性质仍保留） |
| 计算具体 reduced-base periods、逐个列出每个箭头的 lift、使用特定 flat-character 算法 | relative integrality、原始 admitted groupoid 的保连接提升与 gauge-fixed holonomy 属于原始 (M8-5)；具体算法、(iota_{M8})、SW6-to-orbit、逐箭头枚举不是要求 | 否（原始抽象性质仍保留） |

**重要区别：** 上表最后两行中，M8-4 与 M8-5 的抽象数学性质是原始定理的 antecedents，不能删除；应删除的是把它们强制转换成某个特定 root 的额外实际数据、某种唯一构造路线或逐项收据的做法。

## 4. M8 状态口径（supersedes earlier instance-gate ledger）

| 层次 | 正确状态 |
|---|---|
| M8-UGS-05 Theorem 8.1 的条件蕴含证明 | **CLOSED_CONDITIONAL** |
| M8 原始 H1–H5 核心定理与已证明 scoped results | 按各自原声明域继承，不重开、不降级 |
| M8 原始定义是否要求另交 (R_\star) 实例化收据 | **不要求** |
| G1–G6 的具体构造路线 | OPTIONAL PROOF ROUTES，不是原始验收门槛 |
| 无条件声称五项 antecedents 已在任意具体 root 全部成立 | 本报告不作此声称；这不是本轮原始定理闭合任务 |

此前报告 `GBC-U2-M8-CORE-PASS-CORRECTED-AND-G1-G6-CONSTRUCTIVE-PROOF-ATTACK-2026-12-09.md` 中把各项“实际收据未取得”继续列成 M8 必须完成的 OPEN 门槛的表达，现由本报告 supersede。其引理与计算保留为可选证明素材；其“必须实例化才能完成 M8”的结论撤销。

同样，较早文件中 `M8_original_full=PARTIAL/OPEN` 若用于表达“尚未在某指定 (R_\star) 上逐项提交 concrete receipts”，只能作为该可选实例化工作的状态，**不得用来否定原始 Theorem 8.1 已 CLOSED 的条件性定理**。

## 5. 不变的原始约束

全程保留 UGS complete-state identity：
[
X=(source,owner,history,geometry,kernel,measure,denominator/RN,typed\ residuals).
]
不删除 residual，不清零 residual，不要求 residual 几何化；不替换母核、owner genealogy、原始 measure、context-specific denominator 或 RN/coarea provenance。R3 仍是 directed correspondence，不被误作 invertible arrow。groupoid 只按原始 admitted cut/gluing/diffeomorphism groupoid 量化。

**最终裁定：M8 原始任务按 Theorem 8.1 给出条件性全局定理即可；Theorem 8.1 已 CLOSED_CONDITIONAL。不得再把指定 canonical-root 的额外实例化、数值收据、逐箭头清单或特定 factorization 当作 M8 闭合前提。**
