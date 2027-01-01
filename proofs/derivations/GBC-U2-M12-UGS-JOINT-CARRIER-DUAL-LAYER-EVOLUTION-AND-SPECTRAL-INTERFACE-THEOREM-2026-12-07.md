# M12–UGS Joint Carrier Theorem — Dual-Layer Evolution, Common-Cut Cylinder, and Conditional Spectral/Trace Interface

> **最终状态对齐（2026-12-12；控制依据：** `CCE test/FINAL/GBC-U2-M1-M12-ORIGINAL-DEFINITION-CROSS-INTERFACE-GLOBAL-CLOSURE-REGISTER-2026-12-11.md` **及 M12 Stage I–III Appendix E.2 Theorem 6.1**）：
>
> **M1–M12 已全局闭合、条件定理已正式证明成立。** M12 原始接口均按各自原始定义/声明范围 GLOBAL_PASS。
>
> **过时结论、废弃：** 本文第 8、237、262 行将 original M12/LQ-5 判为 PARTIAL/OPEN 的旧 aggregate 结论，已由 2026-12-10 Stage I–III 最终回代取代。M12 原始 LQ-5 已 GLOBAL_PASS；本文更强的 source-record flow、full τ_L trace bridge 与 common-cut cylinder generator identity 仍按各自量词保留。
>
> 更强的 full-carrier source-flow, trace-core exhaustion, energy-form continuity 或 arbitrary-sector trace extension 仍按其自身量词保留，不得回灌为原始接口未闭合。


- Date: 2026-12-07
- Branch: `research/cce-088-first-connector-bridge`
- Scope: theorem composition on the admitted EXT1–W2–618D / PSC–D37 carrier and the original M12 common admitted cut-core.
- Method: reuse the UGS global evolution / TPR-001 theorem, two-layer synthesis, dual-boundary decomposition, M9 dual-route/cut representation, M12-A12, A3, A10 and A14. No new source law, probability measure, trace, generator, GNS construction, or residual quotient is introduced.
- Preservation: source identity, owner genealogy, complete history, mother kernel, original source measure, denominator/RN provenance, physical/terminal/typed-residual destinations remain unchanged.
- Status: **UGS complete recursive carrier = GLOBAL_PASS on admitted PSC/D37; UGS/M12 common-cut cylinder interface = CLOSED on the declared common core; same-carrier Stone/spectral bridge = CONDITIONAL; original M12/LQ-5 = PARTIAL / OPEN.**

## 0. Main ruling

The correct joint object is a single complete UGS source carrier with two distinct readout layers, together with the already-defined M12 cut-evaluation/cylinder functor:

1. the **information/history layer** is defined on the complete admitted physical-plus-typed-residual D37/PSC carrier;
2. the **geometric-incidence layer** is defined only on receipt-certified geometric subobjects (including the registered SW6 resolved/countable subcategory);
3. both are readouts of the same complete mother evolution and meet on the M9/M12 common admitted cut domain;
4. the M12 fixed-cut cylinder acts on the M9 common cut-core by A12, preserving the same source-native evaluation;
5. if the represented cylinder is strongly continuous, Stone gives a self-adjoint generator on that represented cut space;
6. if, in addition, the original \(\tau_L\) has the required faithful normal semifinite realization on the full algebra containing that generator's spectral projections, then its spectral projections define the original M12 trace spectral measure.

The first four items are actual inherited/composed results on their declared domains. Items 5–6 retain their exact continuity and full-trace hypotheses. The UGS evolution law does **not** itself identify either UGS boundary readout with \(\tau_L\), and does not by itself imply a lower spectral bound, finite spectral-window trace, or finite heat trace.

## 1. Canonical joint carrier

Let \(\mathsf X=\mathsf X_{\rm phys}\sqcup\mathsf X_{\rm res}\) be the admitted complete D37 state space. A state records, as applicable,

\[
x=(s,o,h,r,p,\pi,\gamma,k,\nu,d,\mathrm{RN},\rho),
\]

where \(s\) is the primitive source identity, \(o\) the owner genealogy, \(h\) the complete prefix/history, \(r\) the typed residual/terminal status, \(p,\pi,\gamma\) the parent/pointer/root/segment data, \(k\) the continuation kernel, \(\nu\) the original source measure, \(d\) the original denominator, RN the original Radon–Nikodym provenance, and \(\rho\) the applicable physical/terminal/residual destination tag. This is a schematic record tuple, not a replacement definition of the registered state.

The complete transition is one source-native probability kernel

\[
K_n^{\rm UGS}(x,\cdot)
=K_{n,\rm phys}(x,\cdot)\sqcup K_{n,\rm res}(x,\cdot),
\qquad K_n^{\rm UGS}(x,\mathsf X)=1.
\tag{1.1}
\]

The two terms are typed destination restrictions of one complete row, not separately normalized kernels. Finite path laws are prefix-consistent,

\[
(\operatorname{pr}_{0:m})_\#P_n=P_m,\quad m<n,
\tag{1.2}
\]

and the admitted standard-Borel D37 construction gives the unique countable path law \(P_\infty\) by the registered recursive extension.

The residual spine remains part of the state and is advanced by the same mother kernel. It may have positive mass. No residual-wise renormalization, zeroing, deletion, or forced physical restart is permitted.

## 2. The UGS dual-boundary readout structure

On the same \(P_\infty\), define two typed readouts.

### 2.1 Information/history readout

For a specified standard-Borel future observable \(Y\), let

\[
Q_{\rm vis}(\cdot\mid\mathcal F_n^{\rm vis}),\qquad
Q_{\rm hist}(\cdot\mid\mathcal F_n^{\rm hist})
\]

be regular conditional laws obtained from the same D37 path law. Their difference

\[
\mathfrak I_n^Y
=Q_{\rm hist}(\cdot\mid\mathcal F_n^{\rm hist})
 -Q_{\rm vis}(\cdot\mid\mathcal F_n^{\rm vis})
\tag{2.1}
\]

is the source-native predictive information-boundary readout. It is a measurable signed kernel of total mass zero, with the registered prefix/tower compatibility. It is not a geometric normal flux, physical current, or Lorentzian operator trace.

### 2.2 Receipt-certified geometric readout

A geometric boundary/incidence readout \(\mathfrak G\) is defined only where an actual source/owner/root/pointer/segment/measure/denominator/RN-preserving face receipt supplies the defining function, chart, codimension and (where claimed) orientation. The registered SW6 resolved/countable subcategory is a closed instance. An information-only residual without such a receipt remains in the information/history layer and is not promoted to a geometric face.

### 2.3 Joint decomposition theorem

**Theorem 2.1 (UGS dual-boundary decomposition on the admitted carrier).** The complete admitted D37/PSC state admits a measurable typed decomposition into (i) physical states, (ii) the full typed residual/history spine, and (iii) the receipt-certified geometric incidence subobject. The information readout is available on the full admitted carrier for a specified observable; the geometric readout is available only on its receipt-certified domain. Both are generated from the same \(P_\infty\) and \(K_n^{\rm UGS}\), and their construction leaves every transition row, source measure, denominator/RN cocycle and residual mass unchanged.

**Proof.** The physical/residual disjoint destination structure and countable path law are the UGS Global Evolution Law / TPR-001 theorem. The measurable conditional kernels and information trace are the full-carrier information-boundary theorem. The geometric subobject is admitted by the registered incidence receipts and prefix-natural SW6 face-closed subcategory. Since these are readouts/restrictions of the same complete state and path law, they do not introduce another draw or modify the source row. \(\square\)

**Non-identification clause.** In general \(\mathfrak I\ne\mathfrak G\). The first is a predictive conditional-law difference; the second is a receipt-gated geometric incidence object. Neither is \(\tau_L\). Their compatibility is paired-readout naturality on the common cut domain, not equality of the two traces.

### 2.4 UGS representation-level spectral criterion (not a trace spectral law)

The UGS-001D38 theorem also supplies a representation-level global-reducibility criterion: for a common bounded *-representation of the registered generators and their adjoints on a common Hilbert carrier, the represented action is irreducible precisely when there is no nontrivial orthogonal projection commuting with every represented generator and its adjoint. Under the additional source-native dense-range intertwiners registered in D26, the corresponding master-source equivalence follows by Schur's lemma.

This is the UGS spectral/representation interface that can be composed with M12. Its hypotheses matter: prefix-topological indecomposability alone does not imply measure-theoretic irreducibility; a Markov kernel alone does not supply a bounded *-representation; and a commutant criterion does not construct a faithful normal semifinite trace or a spectral measure for the M11 Stone generator. Thus D38 is reusable as a structural representation criterion, but it is not itself the M12 operator-trace spectral theorem.

## 3. M9 common cut and M12 cylinder insertion

Let \(\mathfrak P_\cap\) be the existing common admitted preparation/cut domain, \(\mathfrak n_\cap\) its finite-pairing cut-core, and \(\mathcal K_\cap\) the represented cut-Hilbert closure. Let \(\Psi_\cap\) denote the existing M9 cut-evaluation map and \(J_\Sigma(t)\) the represented M11 fixed-cut cylinder action.

The M9 UGS dual-route theorem supplies the following structure on its declared domains:

\[
\begin{array}{ccc}
\text{complete UGS state }(\mathsf X,P_\infty,K^{\rm UGS})
&\xrightarrow{\;\text{information prefix readout}\;}&
\mathsf B_{\rm info}\
\Big\downarrow{\text{receipt-certified restriction}}&&
\Big\downarrow{\text{common-cut comparison}}\
\mathsf B_{\rm geom}
&\xrightarrow{\;\text{paired evaluation}\;}&
\mathcal K_\cap
\end{array}
\]

This is a typed diagram: the geometric arrow exists only on the certified subcategory; the information arrow remains defined on the full admitted D37/PSC carrier. The lower comparison is the existing common-cut evaluation, not a claim that the two boundary traces coincide.

A12 then gives the cylinder square on the original M9 common core:

\[
\Psi_\cap(C_\Sigma(t)\cup_\Sigma b)
=J_\Sigma(t)\Psi_\cap(b),
\qquad b\in\mathfrak n_\cap,\ t\in\mathbb R,
\tag{3.1}
\]

with both time directions, representative independence, group/inverse law and unique unitary extension to \(\mathcal K_\cap\). This is an unconditional restriction theorem on that declared common core; it is not a full all-residual geometric lift or a full physical-Hilbert trace extension.

**Theorem 3.1 (UGS–M9–M12 common-cut cylinder naturality).** On \(\mathfrak P_\cap\), the complete UGS source/history readout, its receipt-certified geometric restriction where defined, and the M9 cut evaluation are compatible with composition by every admitted fixed-cut M11 cylinder arrow. Consequently (3.1) holds on \(\mathfrak n_\cap\), without changing the complete UGS mother law or identifying the two UGS readouts.

**Proof.** The complete UGS recursion and paired readouts are inherited from the global evolution and dual-boundary theorems. The M9 dual-route/common-cut comparison supplies the shared evaluation on its common domain. By the original admitted-arrow quantifier, the fixed-cut cylinder is an admitted arrow; restricting the existing naturality to that arrow gives A12. No new cylinder map or source transition is constructed. \(\square\)

## 4. The conditional UGS-to-M12 spectral bridge

If \(t\mapsto J_\Sigma(t)\) is strongly continuous on the same \(\mathcal K_\cap\), Stone's theorem gives a unique self-adjoint operator \(H_\cap\) with

\[
J_\Sigma(t)=e^{itH_\cap/\hbar}.
\tag{4.1}
\]

This is the Stone generator on \(\mathcal K_\cap\). It must not be silently identified with a generator on a larger full physical Hilbert unless the corresponding carrier identification/intertwiner is proved.

Now suppose there is a von Neumann algebra \(\mathcal M_\Sigma\) on the required full physical carrier such that:

- the same original unnormalized \(\tau_L\) extends to a faithful normal semifinite trace on \(\mathcal M_\Sigma\);
- the actual M11 generator is affiliated with \(\mathcal M_\Sigma\), so its spectral projections \(E_H(B)\) lie in \(\mathcal M_\Sigma\);
- the required source-native trace-core/exhaustion and finite spectral-window estimates hold.

Then

\[
\nu_\Sigma(B):=\tau_L(E_H(B))
\tag{4.2}
\]

is a positive countably additive spectral measure, and local finiteness on bounded windows is exactly the corresponding trace estimate. If \(H\ge E_0\), the lower support is \(\operatorname{supp}\nu_\Sigma\subseteq[E_0,\infty)\). If, in addition,

\[
\int_{[E_0,\infty)}e^{-\beta E}\,d\nu_\Sigma(E)<\infty
\tag{4.3}
\]

and the source-native UGS Euclidean cylinder is identified on that same carrier with \(e^{-\beta H}\), then

\[
\tau_L(e^{-\beta H})
=\int e^{-\beta E}\,d\nu_\Sigma(E)
\tag{4.4}
\]

is the original finite heat trace and the Lorentzian/Euclidean trace identity follows by the already-proved M12-A11/A14 functional-calculus theorem.

**Theorem 4.1 (conditional same-carrier spectral/trace transfer).** Under the preceding full-carrier trace, affiliation, lower-support, exhaustion, and Euclidean-identification hypotheses, the UGS/M12 common-cut cylinder yields the original M12 spectral measure and finite heat-trace identity on the same physical carrier and with the same \(\tau_L\).

**Proof.** Strong continuity gives the Stone generator on the represented carrier. Affiliation places its spectral projections in \(\mathcal M_\Sigma\). Faithful normal semifiniteness gives countable additivity of (4.2); the stated local trace and Laplace bounds give local finiteness and (4.3). The existing M12-A3/A10/A11/A14 transfer theorems then give the smearing and Euclidean trace identities. Every step uses the same generator, carrier and original trace. \(\square\)

This theorem is deliberately conditional: the UGS global evolution law supplies the complete source carrier and naturality, not the operator-algebraic trace hypotheses.

## 5. Exact inheritance matrix and non-implications

| Component | Current theorem status | M12 consequence |
|---|---|---|
| Complete UGS physical + typed-residual evolution | GLOBAL_PASS on admitted PSC/D37 | Common source/history/kernel base |
| Countable path law and prefix/tower structure | GLOBAL_PASS on admitted carrier | Countable source-history transport |
| Predictive information/history trace | GLOBAL_PASS as measurable readout for specified observables | Full-carrier information readout, not \(\tau_L\) |
| Receipt-certified geometric trace | CLOSED on registered incidence domains; SW6 countable instance | Geometric naturality only where receipts exist |
| M9 dual-route common-cut comparison | CLOSED_SCOPED on common admitted domain | Shared cut evaluation on that domain |
| M9 original R/G/P theorem | GLOBAL_PASS on its original admitted-preparation domain | Original scalar pairing input |
| M12-A12 cylinder restriction | CLOSED on \(\mathfrak n_\cap,\mathcal K_\cap\) | Unitary cylinder action on common cut-core |
| Strong continuity / Stone on same represented carrier | Conditional on the exact M11 continuity premise | \(H_\cap\) only on that represented carrier |
| Full physical Hilbert = \(\mathcal K_\cap\) | Not supplied by A12 | OPEN identification |
| Same original \(\tau_L\) faithful normal semifinite extension to full generator algebra | OPEN actualization | R2-TR remains OPEN |
| Full trace-core exhaustion / diagonal summability | OPEN actualization | Full trace-valued quadratic kernel remains OPEN |
| Full-space lower spectral support and finite windows | Conditional theorem; source-native same-generator receipt OPEN | R2 remains OPEN |
| UGS Euclidean cylinder = same \(e^{-\beta H}\), finite Laplace integral | Conditional theorem; same-carrier receipt OPEN | R3 remains OPEN |

The following implications are expressly invalid without additional receipts:

1. \(\mathfrak I\) or \(\mathfrak G\) is not \(\tau_L\).
2. D37 probability normalization does not define the original Lorentzian closure trace.
3. Prefix/topological closure does not imply a faithful normal semifinite operator-algebra trace.
4. A common-core unitary group does not imply its bare cylinder operators are trace-class.
5. A dense vector core does not imply trace-ideal exhaustion or diagonal summability.
6. M9 reflection/Gram positivity does not imply a lower spectral bound for the Stone generator.
7. UGS Euclidean composition does not by itself identify its cylinder with the same full-carrier Stone functional calculus or imply finite heat trace.
8. Information-only residuals remain in the information spine; no global geometric face is inferred.

## 6. Final joint verdict and exact next object

The joint UGS/M12 structure is now established as a theorem composition:

\[
\boxed{
\text{UGS complete mother recursion}
\;\Longrightarrow\;
\text{dual-layer natural readouts}
\;\Longrightarrow\;
\text{M9 common-cut evaluation}
\;\Longrightarrow\;
\text{M12 cylinder action on }\mathcal K_\cap
}
\]

and, conditionally,

\[
\boxed{
\text{same-carrier strong continuity}
+\text{same }\tau_L\text{ normal semifinite trace}
+\text{affiliation/exhaustion}
\Longrightarrow
\text{M12 spectral measure and trace transfer}.
}
\]

The next object is not another UGS evolution proof, another D37 prefix theorem, or another local kernel estimate. It is a **single source-native same-carrier bridge receipt** that simultaneously identifies the full physical representation containing the M11 generator, extends the original \(\tau_L\) normally and semifinitely there, and supplies a directed finite-trace exhaustion with a summable diagonal majorant. Once that receipt exists, A3/A10/A14 apply directly. R3 follows only after the same-carrier UGS Euclidean cylinder identification and finite Laplace bound.

**Final status:** UGS/M12 common-cut structural composition = **CLOSED on the declared common domain**; conditional spectral/trace transfer theorem = **PROVED**; original M12/LQ-5 = **PARTIAL / OPEN**.

## 7. Controlling source files reused

- `CCE test/FINAL/UGS_Global_Evolution_Law_and_TPR-001_Closure_Theorem_2026-12-03.md`
- `CCE test/FINAL/UGS_TwoLayer_Fractal_Generative_Evolution_Law_and_Structural_Synthesis_2026-12-03.md`
- `CCE test/Final/UGS-DUAL-BOUNDARY-STRATIFICATION-01_Persistent_Information_Spine_and_Maximal_Geometric_Boundary_Theorem_2026-12-05.md`
- `CCE test/Final/UGS-HISTORY-SPINE-TO-EDGE-01_SourceNative_Prefix_Functor_and_Boundary_Trace_2026-12-05.md`
- `CCE test/gravity/GBC-U2-M9-DUAL-ROUTE-CLOSURE-01_InformationSpine_GeometricIncidence_and_CommonCut_Theorem_2026-12-05.md`
- `CCE test/gravity/GBC-U2-M9-UGS-DUAL-LAYER-EVALUATION-COMPOSITION-01_Global_Naturality_to_Original_M9_Closure_Theorem_2026-12-05.md`
- `CCE test/gravity/GBC-U2-M9-UGS-CUT-GNS-REPRESENTATION-02_M1-M9_Backward_Chain_Conversion_and_UGS_Left_Regular_Representation_2026-12-05.md`
- `CCE test/gravity/GBC-U2-M12-A12_Unconditional_Global_Admitted_Cylinder_Core_Restriction_Theorem_2026-12-05.md`
- `CCE test/gravity/GBC-U2-M12-A3_Bochner_Smearing_Transfer_and_Faithful_Spectral_Detection_Receipt_2026-12-05.md`
- `CCE test/gravity/GBC-U2-M12-A10_Final_Original_LQ5_Synthesis_Theorem_and_Exact_Closure_Verdict_2026-12-05.md`
- `CCE test/gravity/GBC-U2-M12-A14_EXT1_SameCarrier_R1_R2_R3_Backsubstitution_and_Exact_Closure_Ruling_2026-12-05.md`
- `CCE test/gravity/GBC-U2-M12-R1-QUADRATIC-KERNEL-SAME-CORE-ESTIMATE-AND-TRACE-GAP-2026-12-07.md`

No external theorem is imported as a premise. No UGS trace is substituted for the original \(\tau_L\).



## 7. 固定 W2 上游实例与 M8/M12 双投影（UG-1 / UG-2）

在本文件的共同 D37 carrier 与 dual-boundary theorem 之上，新增 [UGS Upstream Generated Instance and M8/M12 Natural Projection Theorem (UG-1/UG-2)](GBC-U2-UGS-UPSTREAM-GENERATED-INSTANCE-AND-M8-M12-NATURAL-PROJECTION-THEOREM-UG1-UG2-2026-12-07.md)。该底稿不另建 path law：固定 (R_\star)，使用既有 D37 母核及已核验的 618D (d_2) child (h'=\mathbb G(h,d_2))，连同正有限 conditional fibre 和精确 source-action increment，再将同一源记录投影到 M8 e23 incidence 与 M12 common-cut cylinder。

UG-1/UG-2 仅闭合结构/前缀/cut 自然性；不把 (mathfrak I\) 与 (mathfrak G\) 等同，不把离散递归改写成 Stone 连续流，也不改变本文件对 source-record flow、full (\tau_L) trace bridge 与 M12 LQ-5 的 OPEN/PARTIAL 裁决。


## 2026-12-07 F089 same-path projection update

See [UGS F089 Content Crosswalk and UG-3 Projection Naturality Corrigendum](GBC-U2-UGS-F089-CONTENT-CROSSWALK-AND-UG3-PROJECTION-NATURALITY-CORRIGENDUM-2026-12-07.md). Direct content comparison establishes the actual d2 child as the F089 third-birth parent prefix and the e23-T/e23-P rows as its same D37 path continuation. The previous ID-based objection is withdrawn. The score and signed moving-boundary channels descend under the complete cut projection by conditional expectation and signed-measure pushforward; the remaining UG-3 theorem is the direct-output/cylinder infinitesimal projection commutator, with one test-pair-independent source tangent on the common Stone core.
