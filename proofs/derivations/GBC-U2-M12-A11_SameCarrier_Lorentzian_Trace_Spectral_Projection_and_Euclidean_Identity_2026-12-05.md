# M12-A11 — Same-carrier Lorentzian trace / Stone spectral projection identification and Euclidean trace theorem

> **最终状态对齐（2026-12-12；控制依据：** `CCE test/FINAL/GBC-U2-M1-M12-ORIGINAL-DEFINITION-CROSS-INTERFACE-GLOBAL-CLOSURE-REGISTER-2026-12-11.md` **）：**
>
> **M1–M12 已全局闭合、条件定理已正式证明成立。** M12 原始接口按其原始定义与 declared scope 为 GLOBAL_PASS。
>
> **过时结论、废弃：** 本文第 252 行将 Original M12/LQ-5 aggregate 判为 PARTIAL/OPEN 的阶段性结论已由 2026-12-10 Stage I–III 最终同载体回代取代。M12 原始 LQ-5 现为 GLOBAL_PASS；本文若要求将 M11 cylinder membership/action 扩张到更大的 full trace algebra，则仍按其超出原始 admitted domain 的独立量词保留。
>
> 更强的 cap-flow, full trace-algebra, all-arrow phase-line 或 representative-identification OPEN 项仍按自身量词保留，不得回灌为原始接口未闭合。


- Date: 2026-12-05
- Branch: \`research/cce-088-first-connector-bridge\`
- Starting HEAD: \`a5cf8a3f2e9c5b6fd57d07d80a3be7d5e9156659\`
- Scope: original M12/LQ-5 only. This report reuses M6–M11 receipts and addresses the same-original-carrier trace/spectral-projection and Euclidean/Lorentzian trace question.
- Method: reverse-read the latest M12 A1–A10, M9 E0-B/trace-density/cut-core receipts, M11 BR-01/02/03 and the M10 original-domain proof. No new numerical/local computation; no Actions/CI/runner; no frozen SCG/HCWS edits.
- Preservation: fixed EXT1–W2–618D/D37 source, owner genealogy, complete history, mother kernel, original measure, denominator/RN provenance, and every physical/terminal/typed-residual destination. No residual deletion, zeroing, redraw, conditioning or renormalization.

---

## 0. Result and correction

This report proves the exact operator-algebra theorem that identifies a Stone spectral measure with the original Lorentzian trace and derives the Euclidean heat-trace formula **provided the same-carrier representation/trace and finite heat-trace premises hold**. It also proves the exact conditional Lorentzian-to-Euclidean test-function identity.

The repository audit does **not** contain the source-native receipt that instantiates those premises on the full original M12 carrier. In particular, the newest M12-A3/A5/A7/A9/A10 and M9 E0-B reports do not establish the original faithful normal semifinite trace on a von Neumann algebra containing the full M11 Stone spectral projections, nor the actual Euclidean UGS cylinder as the functional-calculus operator in that same representation.

Therefore this pass closes the abstract same-carrier identification theorem and exacts the remaining instantiation gate. It does not promote original M12 to unconditional CLOSED.

## 1. Exact same-carrier theorem

Let \(\mathcal H_\Sigma^{phys}\) be the original Lorentzian physical Hilbert space. Let \(\mathcal M_\Sigma\subseteq\mathcal B(\mathcal H_\Sigma^{phys})\) be a von Neumann algebra and let \(\tau_L\) be a faithful normal semifinite trace on \(\mathcal M_\Sigma\). Let \(H_\Sigma\) be the actual M11 Stone generator on this same Hilbert space.

Assume:

(A) \(H_\Sigma\) is self-adjoint and affiliated with \(\mathcal M_\Sigma\). Thus every spectral projection \(P_\Sigma(B)=1_B(H_\Sigma)\) belongs to \(\mathcal M_\Sigma\).

(B) \(\tau_L\) is the original unnormalized Lorentzian closure trace/readout, not a replacement probability expectation or a different observation Riesz functional.

(C) The spectral trace measure is locally finite on bounded intervals:
\[
\nu_\Sigma(B):=\tau_L(P_\Sigma(B)),\qquad
\nu_\Sigma(I)<\infty\quad\text{for every bounded Borel interval }I.
\]

(D) There is \(E_{0,\Sigma}\in\mathbb R\) such that
\(P_\Sigma((-\infty,E_{0,\Sigma}))=0\).

Then \(\nu_\Sigma\) is a positive locally finite Borel measure and for every bounded Borel function \(f\) with compact support,
\[
\boxed{\tau_L(|f(H_\Sigma)|^2)
=\int_{\mathbb R}|f(E)|^2\,d\nu_\Sigma(E).}
\tag{1.1}
\]
Consequently, for \(g,h\in C_c(\mathbb R)\),
\[
\boxed{\tau_L(g(H_\Sigma)^*h(H_\Sigma))
=\int_{\mathbb R}\overline{g(E)}h(E)\,d\nu_\Sigma(E).}
\tag{1.2}
\]
In particular,
\[
\operatorname{supp}\nu_\Sigma\subseteq[E_{0,\Sigma},\infty),
\qquad H_\Sigma\ge E_{0,\Sigma}I.
\tag{1.3}
\]
If \(\tau_L\) is faithful, the reverse support implication also holds: vanishing of \(\nu_\Sigma\) on an open interval forces the corresponding spectral projection to vanish.

### Proof

The projection-valued spectral measure \(P_\Sigma\) is countably additive in the strong operator topology. Since \(\tau_L\) is normal, \(B\mapsto\tau_L(P_\Sigma(B))\) is a countably additive positive measure (with values in \([0,\infty]\)). Local finiteness is assumption (C).

For a nonnegative simple function \(q=\sum_{k=1}^n a_k1_{B_k}\) with disjoint bounded Borel \(B_k\), functional calculus gives \(q(H)=\sum a_kP(B_k)\), and additivity of \(\tau_L\) gives
\[
\tau_L(q(H))=\sum_ka_k\tau_L(P(B_k))=\int q\,d\nu.
\]
For nonnegative bounded compactly supported Borel \(q\), choose increasing simple \(q_n\uparrow q\). Normality of \(\tau_L\) and monotone convergence give \(\tau_L(q(H))=\int q\,d\nu\). Set \(q=|f|^2\) to obtain (1.1). Polarization gives (1.2). The support condition gives \(P((-\infty,E_0))=0\), hence the lower bound by the spectral theorem. Conversely, faithfulness converts a zero trace projection into the zero projection. \(\square\)

This theorem is the required identification, not a comparison of two measures by analogy: the measure is defined by applying the **same original \(\tau_L\)** to the **same M11 spectral projections**.

## 2. Euclidean cylinder and Lorentzian trace: exact identity

Under the hypotheses of Theorem 1.1, assume additionally:

(E1) The source-native Euclidean cylinder on the original physical Hilbert is exactly the same functional-calculus operator
\[
C_\Sigma^E(\beta)=e^{-\beta H_\Sigma/\hbar},
\qquad \beta>0,
\]
not merely an abstract positive semigroup on a different Hilbert space.

(E2) Its original trace is finite:
\[
Z_\Sigma(\beta):=\tau_L(C_\Sigma^E(\beta))<\infty.
\]
Equivalently, by (2.1) below, the Laplace integral of the same spectral trace measure is finite.

Then
\[
\boxed{
Z_\Sigma(\beta)
=\tau_L(e^{-\beta H_\Sigma/\hbar})
=\int_{[E_{0,\Sigma},\infty)}
e^{-\beta E/\hbar}\,d\nu_\Sigma(E)<\infty.
}
\tag{2.1}
\]
This is the Euclidean/Lorentzian trace identity on the same carrier. It uses the original \(\tau_L\) on both sides; no new Euclidean trace functional is introduced.

Moreover,
\[
C_\Sigma^E(\beta_1+\beta_2)
=C_\Sigma^E(\beta_1)C_\Sigma^E(\beta_2),
\qquad
C_\Sigma^E(\beta)
=C_\Sigma^E(\beta/2)^*C_\Sigma^E(\beta/2)\ge0.
\tag{2.2}
\]
Thus the Euclidean family is a positive reflection-symmetric semigroup. The Lorentzian group and Euclidean semigroup are two functional calculi of the same \(H_\Sigma\):
\[
T_\Sigma(t)=e^{-itH_\Sigma/\hbar},\qquad
C_\Sigma^E(\beta)=e^{-\beta H_\Sigma/\hbar}.
\tag{2.3}
\]

### Proof

The function \(E\mapsto e^{-\beta E/\hbar}\) is bounded on \([E_0,\infty)\) when \(E_0\) is finite, so the functional calculus defines a bounded positive operator. Apply the monotone simple-function argument from Theorem 1.1 to the nonnegative function \(e^{-\beta E/\hbar}\), first with bounded spectral cutoffs and then take an increasing limit. Normality of \(\tau_L\) yields (2.1), with both sides allowed to be \(+\infty\) before (E2). The semigroup and reflection identities follow pointwise from functional calculus. Finiteness is exactly (E2), not a consequence of positivity alone. \(\square\)

**Important:** lower boundedness plus local finiteness of \(\nu_\Sigma\) does not imply (E2). The measure may grow too quickly at high energy. A finite thermal trace requires an independent Laplace-integrability/heat-kernel estimate.

## 3. Lorentzian test-function trace and analytic continuation

For \(\varphi\in C_c(\mathbb R)\), define the original Lorentzian spectral trace distribution
\[
\mathcal Z_L(\varphi):=\tau_L(\varphi(H_\Sigma))
=\int\varphi(E)\,d\nu_\Sigma(E).
\tag{3.1}
\]
It is finite by local finiteness. If (E2) holds, the Euclidean trace is its Laplace transform:
\[
Z_E(\beta)=\int e^{-\beta E/\hbar}\,d\nu_\Sigma(E).
\tag{3.2}
\]
For compact-energy smearings \(g,h\), (1.2) is the Lorentzian pairing identity:
\[
\zeta_L(\operatorname{cl}_\Sigma(F_{\Sigma,g}^*F_{\Sigma,h}))
=\mathcal Z_L(\overline g h)
=\int\overline g h\,d\nu_\Sigma,
\tag{3.3}
\]
provided the original M12 smearing operators are identified with \(g(H_\Sigma)\) in the same representation.

This is the mathematically precise sense in which the Euclidean thermal trace is the Laplace continuation of the Lorentzian spectral trace. It does **not** assert that \(\tau_L(T_\Sigma(t))\) is finite: if \(\tau_L(1)=\infty\), the unsmeared unitary group need not be trace-class. The legitimate Lorentzian object is the compactly supported spectral-test distribution (3.1), or the original admitted smeared pairing (3.3).

## 4. Reuse of the existing M6–M11 proofs

No upstream theorem is rebuilt.

| Existing input | Direct use in this theorem | What it does not supply |
|---|---|---|
| M6 same-source boundary/cut data | Fixes the physical cut/carrier and compatible closure | A faithful normal trace on the full spectral von Neumann algebra |
| M7 source/Hilbert/edge receiving results | Supplies declared-domain source and physical response data | Full M12 spectral support or original trace derivative identity |
| M8 correspondence/pentagon and phase action | Supplies composition and cut reassociation on admitted arrows | Actual full M11 time-cylinder phase-lifted representation |
| M9-BRIDGE-03 integral identity and scoped cut-GNS | Supplies original scalar/pairing identity on its common admitted domain | Full original \(\tau_L\) trace-core exhaustion, \(h_s\), and full physical Hilbert faithfulness |
| M10 original-domain product theorem | Supplies independent finite-pairing product trace law | A single-factor semifinite trace or heat-trace finiteness |
| M11 group/inverse/Stone theorem | Supplies the self-adjoint generator on the domain where LQ-4 is instantiated | Affiliation of that generator with the full original trace algebra; lower bound or heat-trace finiteness |
| UGS D37 / complete history | Preserves same source, owner, history, kernel, denominator/RN provenance and all typed destinations | Does not identify probability expectation with unnormalized \(\tau_L\) |

The proof above is therefore a theorem-level composition of the existing chain. Its hypotheses (A)–(E2) must be instantiated; they cannot be inferred from the mere existence of the upstream objects.

## 5. Reverse audit: why the same-carrier hypotheses are not yet instantiated

The current branch HEAD was reverse-read. The following controlling files are decisive:

### 5.1 M12-A3 — Bochner and faithful detection gates

M12-A3 proves:
- an abstract M10-\(L^2\) Bochner transfer theorem;
- an abstract faithful-trace spectral-detection theorem;
- conditional positivity/local-finiteness once same-source smearing and continuity premises hold.

It explicitly leaves OPEN:
- actual \(T_\Sigma(t)\in L^2(\tau_L)\) on the original source/Hilbert;
- the weighted Bochner estimate;
- closable same-realization identification with \(g(H_\Sigma)\);
- original full-Hilbert faithful normal semifinite \(\tau_L\);
- actual \(\tau_L(P_I(H_\Sigma))=\nu_\Sigma(I)\);
- actual Euclidean cylinder trace equality.

### 5.2 M12-A5 — EXT1 representation back-substitution

M12-A5 confirms that M9 multiplication, dagger and original pairing preservation already hold on the common admitted cut *-algebra. It does not identify the M11 cylinder family as elements/multipliers of that algebra, and it does not extend the original trace to cylinder products. The actual operator kernel
\[
K_\Sigma(t,s)=\tau_L(T_\Sigma(t)^*T_\Sigma(s))
\]
is not yet established as a finite scalar function; absolute double-integrability remains open.

### 5.3 M12-A7/A9 — cylinder/core naturality

M12-A7 proves the exact necessary-and-sufficient domain/null-ideal criterion for a cylinder action on the M9 common cut core, and its unitary consequences once instantiated. It records that the actual source-native domain landing and null preservation receipts are absent.

M12-A9 proves restriction of a globally admitted naturality square to an invariant core **if** the cylinder arrow is admitted, the core is invariant, and original evaluation naturality applies. It does not assert those three instance-level facts for every EXT1 physical-time cylinder.

### 5.4 M9 E0-B / trace-density controls

The M9 trace-density reports recover the original scalar semantics as an unnormalized Lorentzian closure trace and prove finite-dimensional Riesz/inverse-density lemmas. They do not instantiate:
- the source-native operator-valued representation \(\jmath_s\) of the original noncommutative Lorentzian cut algebra on the D37 carrier;
- the full-support/faithfulness and actual affiliated density \(h_s\);
- the identity of the pre-existing M8 phase-sensitive line section with the inverse-density-corrected original trace readout;
- the original full-domain \(\tau_L\) trace ideal and trace-core exhaustion.

The observation UCP/Riesz map is not multiplicative in general; it cannot be relabelled as the missing normal *-representation. The D37 probability expectation is normalized and cannot be substituted for the unnormalized Lorentzian closure trace.

### 5.5 The older M12 lower-spectrum/Euclidean report is not an independent receipt

The 2026-11-29 M12 lower-spectrum report contains correct conditional trace/spectral and Euclidean functional-calculus estimates. Its own header and the independent circularity correction explicitly withdraw the former scoped-pass label: the argument takes LQ-5 spectral pairing/trace/finite thermal trace as inputs. Its finite causal-diamond and reflecting-AdS calculations are target-sector claims of the cited source, not a new UGS source-native proof of the full original carrier. They cannot be used to discharge (A)–(E2) without the corresponding same-source receipts.

## 6. Exact residual gates — no repeated upstream work

Only these same-carrier instantiations remain:

**Gate A — original M11 Stone generator in the original trace representation.**
Produce a source-preserving normal representation
\[
\pi_\Sigma:\mathcal A_{\Sigma,L}^{orig}\to
\mathcal M_\Sigma\subseteq\mathcal B(\mathcal H_\Sigma^{phys})
\]
such that the actual M11 cylinder action is represented by \(e^{-itH_\Sigma/\hbar}\), the generator is affiliated with \(\mathcal M_\Sigma\), and the M9 common cut core is an invariant dense core in the full original physical Hilbert (or provide an equivalent full-space separating/faithful construction). This must be a same-source assignment, not a type identification by notation.

**Gate B — original trace realization.**
Establish that the same original unnormalized \(\tau_L\) is a faithful normal semifinite trace on \(\mathcal M_\Sigma\), with the admitted M9 finite-pairing ideal trace-dense and the trace extension agreeing with the original closure scalar on all required products. This includes the actual trace-domain/cyclicity/normality receipt, not just positivity of a GNS form.

**Gate C — lower support and finite spectral windows.**
On the full physical Hilbert, establish \(\operatorname{supp}\nu_\Sigma\subseteq[E_0,\infty)\) and \(\nu_\Sigma(I)<\infty\) for bounded \(I\). Theorem 1.1 then gives \(H_\Sigma\ge E_0I\) and the exact trace/spectral projection identity. A detector dense only in \(\mathcal K_\cap\) proves only a \(\mathcal K_\cap\)-restricted statement.

**Gate D — actual Euclidean cylinder and finite heat trace.**
Prove the UGS/source-native Euclidean cylinder is exactly \(e^{-\beta H_\Sigma/\hbar}\) on the same \(\mathcal H_\Sigma^{phys}\), and give a finite estimate for
\[
\int e^{-\beta E/\hbar}\,d\nu_\Sigma(E).
\]
Then Theorem 2.1 yields the original \(\tau_L\)-trace equality and reflection-positive semigroup identities.

These gates are not new axioms or extra M12 requirements. They are the concrete same-carrier realizations of the original LQ-5 obligations.

## 7. Final status

| Statement | Status |
|---|---|
| Abstract same-\(\tau_L\) spectral projection identity (1.1)–(1.3) | PROVED |
| Abstract Euclidean/Lorentzian trace identity (2.1) with finite heat trace | PROVED CONDITIONALLY on (A)–(E2) |
| Reflection-positive Euclidean semigroup from the same Stone generator | PROVED CONDITIONALLY |
| M9 integral identity / scoped cut-GNS | CLOSED_SCOPED; reused |
| M10 original finite-pairing product law | CLOSED on original admitted domain; reused |
| M11 group/Stone implication | CLOSED CONDITIONALLY on LQ-4 continuity domain; reused |
| Full original physical \(\mathcal M_\Sigma,\tau_L\) representation | OPEN |
| Actual M11 cylinder membership/action in that full trace algebra | OPEN |
| Full-Hilbert faithful trace detection and lower support | OPEN |
| Actual finite \(\tau_L(P_I(H_\Sigma))\) on full carrier | OPEN |
| Same-source UGS Euclidean cylinder = \(e^{-\beta H_\Sigma/\hbar}\) | OPEN |
| Finite same-source heat trace / Lorentzian-Euclidean equality | OPEN |
| **Original M12/LQ-5 aggregate** | **PARTIAL / OPEN** |

**Final ruling.** The trace/spectral-projection and Euclidean/Lorentzian equalities are now proved as exact same-carrier theorems, with no substitution of probability expectation for \(\tau_L\). But the actual original carrier instantiation (full faithful normal semifinite trace, affiliation of the actual M11 generator, full-space support, and finite UGS Euclidean heat trace) is not present in the current branch receipts. Therefore the original M12 definition is not yet unconditionally closed. No missing item is being disguised as a new GNS construction, a new integral identity, or a residual census.
