# M12 LQ-5 — Stage II: Global Finiteness of All Original Admitted Compatible Pairings
- Date: 2026-12-10
- Repository: \`huangpinren7-super1/SCG-HCWS-Research\`
- Branch: \`research/cce-088-first-connector-bridge\`
- Scope: original M12/LQ-5 Stage II only:
  \[
  \forall (F,G)\in\mathfrak D_{\rm admitted},\qquad
  \left|\zeta_L\!\left(\operatorname{cl}_{\Sigma}(F^\dagger G)\right)\right|<\infty.
  \]
- Upstream status accepted without reopening: M9 original pairing/positivity, M10 original independent-product theorem, M11 physical-time group/Stone generator, M11 energy-form stability, and the already-closed Stone compact-smearing class.
- Preservation: the same source identity, owner genealogy, complete history, mother kernel, original measure, denominator/RN provenance, and every physical, terminal, and typed-residual destination are retained. No residual is removed, zeroed, conditioned away, or renormalized.

---

## 0. Final ruling

\[
\boxed{\text{Stage II — all original admitted compatible pairings: PASS\_GLOBAL.}}
\]

The required finiteness follows by direct composition of three already-established facts:

1. **M9 global pairing:** every original admitted preparation is mapped into the original finite-pairing cut core, and the original Lorentzian scalar is exactly the inner product of the corresponding cut-Hilbert vectors.
2. **M11 Stone-smearing closure:** every original compact-energy Stone smearing, and every compatible finite linear combination, product, and adjoint in the declared M12 class, belongs to the original admitted closure. The M9 pairing therefore applies to the smeared pair itself; no time-by-time cylinder membership argument is needed.
3. **Trace-ideal estimates and M10 multiplication:** Cauchy–Schwarz in the existing finite-pairing Hilbert ideal gives the mixed-pair bound; bounded admitted insertions preserve the corresponding \(L^2\)-ideal with the standard multiplier bound; M10 multiplies already-finite component pairings on its original independent literal-disjoint domain.

This is a result about **inserted compatible pairings** \(F^\dagger G\). It is not a claim that a bare unitary cylinder \(T_\Sigma(t)\), or a bare product \(T_\Sigma(t)^\dagger T_\Sigma(s)\) without admitted preparation insertions, has finite operator trace. That different assertion is neither needed nor part of the displayed Stage-II quantifier.

## 1. Exact original domain and the reusable receipts

Let \(\mathfrak P_{M9}^{\rm adm}\) be the original M9 admitted preparation class. Let \(\mathfrak P_{M9,\Sigma}^{\rm Stone,comp}\) denote its already-registered M11 Stone compact-smearing closure at the same cut \(\Sigma\). The original M12 admitted pair domain \(\mathfrak D_{\rm admitted}\) consists of the original allowed compact-energy smearings, finite linear combinations, compatible products and adjoints, and the bounded insertions/closed pairings admitted by the original cut algebra. No enlarged class is introduced here.

### 1.1 M9: full original admitted-preparation pairing

Reuse:

- \`GBC-U2-M9-ORIGINAL-GLOBAL-CLOSURE-01_SourceNative_CutGenerator_M8LineSection_and_OriginalTauL_Theorem_2026-12-05.md\`, §§1–2.
- \`GBC-U2-M9-UGS-CUT-GNS-REPRESENTATION-02_M1-M9_Backward_Chain_Conversion_and_UGS_Left_Regular_Representation_2026-12-05.md\`.

The controlling M9 map is
\[
J_{s,\Sigma}:\mathfrak P_{M9}^{\rm adm}\longrightarrow
\mathfrak n_\Sigma\subset\mathcal A_\Sigma^0,
\]
with the already-established full admitted-preparation coverage, source/owner/history/kernel/denominator/RN naturality, and dagger/gluing compatibility. The original scalar identity is
\[
\zeta_L(M_1^\dagger\cup_\Sigma M_2)
=
\tau_L\!\left(J_{s,\Sigma}(M_1)^\dagger
J_{s,\Sigma}(M_2)\right),
\tag{1.1}
\]
and the original cut-core representation gives
\[
\tau_L(a^\dagger b)
=
\left\langle\Psi_\Sigma(a),\Psi_\Sigma(b)\right\rangle_{\mathcal K_\Sigma}.
\tag{1.2}
\]
Theorem 2.1 of the M9 global-closure receipt quantifies over every original admitted preparation and every finite family of such preparations. In particular, every corresponding Gram entry is a finite scalar and the Gram matrix is positive semidefinite.

### 1.2 M11: the registered Stone-smearing closure

Reuse:

- \`GBC-U2-M12-ADMITTED-STONE-SMEARING-CLASS-CLOSURE-BACKSUBSTITUTION-2026-12-07.md\`, §§0–2 and Theorem 5.1.
- \`GBC-U2-M12-M9-A12-BOCHNER-SMEARING-LIFT-AND-EXACT-TRACE-DISTINCTION-2026-12-07.md\`, §§1–3 and Theorem 5.1.

For \(g,h\in C_c^\infty(\mathbb R)\), the already-registered class contains
\[
F_{\Sigma,g}:=\int_{\mathbb R}\check g(t)T_\Sigma(t)\,dt
=g(\widehat H_\Sigma),
\qquad
F_{\Sigma,h}=h(\widehat H_\Sigma),
\tag{1.3}
\]
and their compatible products and adjoints. The 2026-12-07 admitted-class back-substitution explicitly applies the M9 global pairing to the smeared pair itself and records
\[
\boxed{
\zeta_L\!\left(
\operatorname{cl}_{\Sigma}(F_{\Sigma,g}^{\dagger}F_{\Sigma,h})
\right)
=
\tau_L\!\left(
g(\widehat H_\Sigma)^\dagger h(\widehat H_\Sigma)
\right).
}
\tag{1.4}
\]
Equation (1.4) is an original-pairing identity on the declared admitted smearing domain. It is not an assertion that the associated scalar/vector spectral measure is already the normal operator-trace measure on every full-carrier spectral projection.

### 1.3 M10: original product/trace theorem

Reuse:

- \`GBC-U2-M10-ORIGINAL-DOMAIN-BACKSUBSTITUTION-02_UGS_Product_Law_M9_Trace_Readout_2026-12-05.md\`, §§3–7.
- \`GBC-U2-M10_Disjoint_Union_Amplitude_Factorization_2026-11-29.md\`, §§4, 6 and 11.

For independent literal-disjoint admitted components in the original finite-closed-pairing domain, M10 gives the tensor-product operator assignment and
\[
\zeta_L\!\left(
\operatorname{cl}_{\Sigma_A\sqcup\Sigma_B}
\big((F_A\otimes F_B)^\dagger(G_A\otimes G_B)\big)
\right)
=
\zeta_L\!\left(\operatorname{cl}_{\Sigma_A}(F_A^\dagger G_A)\right)
\zeta_L\!\left(\operatorname{cl}_{\Sigma_B}(F_B^\dagger G_B)\right).
\tag{1.5}
\]
The finite-pairing domain and all component/product closure traces in (1.5) are part of M10's original quantifier. This theorem is used only in that domain; it is not extended to correlated components, connected fillings with disconnected boundary, or arbitrary non-trace-class closures.

## 2. The global finite-pairing theorem

Define the original admitted sesquilinear pairing
\[
B_\Sigma(F,G):=
\zeta_L\!\left(\operatorname{cl}_{\Sigma}(F^\dagger G)\right),
\qquad (F,G)\in\mathfrak D_{\rm admitted}.
\tag{2.1}
\]
By the already-closed M9 source-native map and the M11 admitted Stone-smearing closure, both \(F\) and \(G\) lie in the same original admitted pairing completion. Applying (1.1)–(1.2), with the original cut product/closure identification, gives
\[
B_\Sigma(F,G)
=
\left\langle
\Psi_\Sigma(J_{s,\Sigma}F),
\Psi_\Sigma(J_{s,\Sigma}G)
\right\rangle_{\mathcal K_\Sigma}.
\tag{2.2}
\]
In particular, the diagonal values are
\[
\begin{aligned}
\|F\|_{2,L,\Sigma}^{\,2}
&:=B_\Sigma(F,F)\\
&=\tau_L\!\left(J_{s,\Sigma}F^\dagger J_{s,\Sigma}F\right)\\
&=\left\|\Psi_\Sigma(J_{s,\Sigma}F)\right\|_{\mathcal K_\Sigma}^{2}
<\infty.
\end{aligned}
\tag{2.3}
\]
The finiteness in (2.3) is exactly the M9 finite-pairing/finite-Gram conclusion applied to the admitted element \(F\). It is not inferred from source probability mass.

### Theorem 2.1 — all original admitted compatible pairings are finite

For every pair \((F,G)\in\mathfrak D_{\rm admitted}\),
\[
\boxed{
\left|
\zeta_L\!\left(\operatorname{cl}_{\Sigma}(F^\dagger G)\right)
\right|
\le
\left[
\zeta_L\!\left(\operatorname{cl}_{\Sigma}(F^\dagger F)\right)
\right]^{1/2}
\left[
\zeta_L\!\left(\operatorname{cl}_{\Sigma}(G^\dagger G)\right)
\right]^{1/2}
<\infty.
}
\tag{2.4}
\]

**Proof.** Equation (2.2) identifies the original Lorentzian pairing with an inner product in the existing cut Hilbert space. Hilbert-space Cauchy–Schwarz gives
\[
\begin{aligned}
|B_\Sigma(F,G)|
&=
\left|
\left\langle\Psi_\Sigma(JF),\Psi_\Sigma(JG)\right\rangle
\right|\\
&\le
\|\Psi_\Sigma(JF)\|\,\|\Psi_\Sigma(JG)\|\\
&=
B_\Sigma(F,F)^{1/2}B_\Sigma(G,G)^{1/2}.
\end{aligned}
\]
Both diagonal terms are finite by (2.3), because \(F\) and \(G\) themselves belong to the original admitted closure. This proves (2.4) for every pair in the original quantifier. \(\square\)

The theorem is global on \(\mathfrak D_{\rm admitted}\), not merely on a selected finite-dimensional sector or on a single example. The finite-family version follows at once from the M9 finite-Gram theorem and needs no new Gram/GNS construction.

## 3. Compatible bounded insertions and the exact trace-ideal scope

The global finiteness statement does not need a new operator-norm estimate for every multiplier. It follows directly from Theorem 2.1 as soon as the relevant products remain in the original admitted domain.

Let \(A,B,C\) be bounded insertions admitted by the original cut algebra, and suppose the products displayed below are among the original compatible products (this is the original domain-closure clause, not a new hypothesis). Then \(AF\), \(BG\), and \(CG\) are themselves original admitted preparations. Applying Theorem 2.1 to those pairs gives
\[
\left|
\zeta_L\!\left(
\operatorname{cl}_{\Sigma}\big((AF)^\dagger(BG)\big)
\right)
\right|
\le
\|AF\|_{2,L,\Sigma}\,\|BG\|_{2,L,\Sigma}
<\infty,
\tag{3.1}
\]
and
\[
\left|
\zeta_L\!\left(\operatorname{cl}_{\Sigma}(F^\dagger C G)\right)
\right|
=
|B_\Sigma(F,CG)|
\le
\|F\|_{2,L,\Sigma}\,\|CG\|_{2,L,\Sigma}
<\infty.
\tag{3.2}
\]
The finiteness of the diagonal terms on the right follows from the original M9 global finite-pairing theorem applied to the admitted products \(AF\), \(BG\), and \(CG\). Thus every original compatible bounded-insertion contraction is finite; no bound on \(\tau_L(I)\), and no bare-cylinder trace-class assertion, is being used.

There is also an existing **scoped** trace-ideal estimate which may be reused wherever its operator representation is already available. The M9 cut-GNS/left-regular representation theorem
\`GBC-U2-M9-UGS-CUT-GNS-REPRESENTATION-02_M1-M9_Backward_Chain_Conversion_and_UGS_Left_Regular_Representation_2026-12-05.md\`, Theorem 3.1 and §3.4, proves bounded left multiplication on its declared common admitted *-subalgebra:
\[
\|\lambda_\cap(a)\|\le \|a\|.
\tag{3.3}
\]
On that represented common-domain ideal, the usual left/right \(L^2(\tau_L)\)-module inequalities and Hilbert–Schmidt/trace-ideal inequalities may be applied exactly as stated in their source receipts. The right-action estimate is used only where the corresponding right action and traciality are part of the declared domain. This report does **not** extend (3.3), a right regular action, or a normal semifinite trace representation to a larger full von Neumann algebra than the source receipts establish.

Finite linear combinations follow by the triangle inequality. Finite products and adjoints are covered by the original admitted-algebra closure and Theorem 2.1. In particular, the compact-energy factors \(g(\widehat H_\Sigma)\) and their admitted compatible products/adjoints have finite original pairings by (1.4) and (2.4).

These are **inserted-pairing/finite-ideal conclusions on the original admitted domain**. They establish exactly the finiteness asked for in Stage II. They do not assert that a bare cylinder unitary is itself in \(L^1(\tau_L)\) or \(L^2(\tau_L)\), or that all original admitted multipliers have already been extended to a full normal representation.

## 4. M10 tensor-product composition

For an admitted independent literal-disjoint pair, (1.5) applies to the finite component pairings already established by Theorem 2.1. Thus the product scalar is finite. For \(n\) independent admitted components, induction gives
\[
B_{\Sigma_1\sqcup\cdots\sqcup\Sigma_n}
\left(\bigotimes_{k=1}^{n}F_k,\bigotimes_{k=1}^{n}G_k\right)
=
\prod_{k=1}^{n}B_{\Sigma_k}(F_k,G_k),
\tag{4.1}
\]
and every factor on the right is finite by (2.4), so the product is finite. The empty object retains M10's already-established one-dimensional unit normalization.

No extension is claimed beyond M10's original independent literal-disjoint finite-closed-pairing domain.

## 5. Why the old bare-cylinder trace gap is not this Stage-II target

The distinction is a difference of operator expression and domain, not a weakening of M9 or M11.

The Stage-II expression is an **inserted pairing**
\[
\tau_L\!\left(J(F)^\dagger J(G)\right)
=
\langle\Psi(JF),\Psi(JG)\rangle,
\tag{5.1}
\]
where \(F,G\) are original admitted preparations (including the registered Stone compact smearings and compatible products/adjoints). Both entries have finite pairing norm, so (5.1) is finite by Cauchy–Schwarz.

By contrast, the bare-cylinder expression
\[
\tau_L\!\left(T_\Sigma(t)^\dagger T_\Sigma(s)\right)
\tag{5.2}
\]
has no admitted finite-norm preparation insertions. Unitarity or finite matrix coefficients alone do not make (5.2) finite in an infinite-dimensional semifinite trace. The older R1/bare-multiplier audits correctly refused that inference. They do not contradict (2.4), because (5.2) is not the original Stage-II quantifier.

Similarly, this report does not infer \(\tau_L(I)<\infty\), a full normal semifinite extension on every operator of a full von Neumann closure, or trace-classness of the entire physical-time group. None is needed for the finiteness of the original admitted inserted pairings.

## 6. Exact status matrix

| Original item | Result after this proof | Status |
|---|---|---|
| M9 original \(\zeta_L/\tau_L\) admitted pairing | Used verbatim on its full original admitted-preparation quantifier | INHERITED GLOBAL_PASS |
| M11 compact-energy smearing belongs to original admitted closure | Directly reused from the registered Stone-smearing closure | INHERITED CLOSED |
| Every original admitted diagonal pairing \(B_\Sigma(F,F)\) | M9 finite-pairing identity / cut-Hilbert norm | CLOSED |
| Every mixed pairing \(B_\Sigma(F,G)\) | Cut-Hilbert Cauchy–Schwarz, (2.4) | **PASS_GLOBAL** |
| Original admitted bounded insertions | The inserted products remain admitted; M9 Cauchy–Schwarz gives finite pairings. Operator-norm trace-ideal estimates are reused only on the already represented common subdomain, (3.3). | **PASS_GLOBAL for finiteness on the original compatible domain** |
| Finite admitted sums, products and adjoints | Original admitted algebra closure + ideal estimates | **PASS_GLOBAL on the original compatible domain** |
| M10 independent disjoint product pairings | Original M10 multiplicativity after finite component pairings | CLOSED on original M10 domain |
| Bare cylinder \(T(t)^\dagger T(s)\) trace without preparation insertions | Not part of the Stage-II quantifier | NOT CLAIMED |
| Full normal trace-core exhaustion / all bare cylinder trace-classness | Not implied or needed by this result | NOT CLAIMED |
| Full M12/LQ-5 aggregate, including Stage III Euclidean trace | Not decided by Stage II alone | REMAINS SEPARATE |

## 7. Composition with Stage I and handoff to Stage III

The first stage is already recorded as
\[
\widehat H_\Sigma\ge E_{0,\Sigma}I,
\qquad
E_{0,\Sigma}=c_\Sigma>-\infty,
\]
on the complete original physical Hilbert; see
\`GBC-U2-M12-LQ5-FULL-PHYSICAL-HILBERT-LOWER-SPECTRUM-REUSE-COMPOSITION-AND-EXACT-STATUS-2026-12-10.md\`.

Combining that Stage-I lower bound with the present Stage-II finite-pairing theorem supplies the original compact-energy input on one fixed cut and the same original \(\zeta_L/\tau_L\) pairing. The associated positive scalar/vector spectral measure and its compact-window integrals are therefore available on the already-declared represented smearing domain. The remaining Stage-III operation is to use the original Appendix E.2 Hilbert-algebra/trace construction and its actual source-scope hypotheses to identify the required operator-trace spectral measure and inherit the Euclidean cylinder conclusion.

The handoff must preserve the distinction:
- positive scalar/vector spectral measure from the admitted pairing;
- operator-trace spectral measure \(\nu_\Sigma(B)=\tau_L(\mathbf1_B(\widehat H_\Sigma))\), when the original same-carrier normal-trace identification is in force;
- actual Euclidean cylinder trace.

This proof does not silently identify these three objects. It gives Stage III the exact two inputs requested—full physical-Hilbert lower support and globally finite original admitted compatible pairings—without adding ownerwise, instantiation, or residual-elimination requirements.

## 8. Controlling repository receipts

1. \`CCE test/gravity/GBC-U2-M9-ORIGINAL-GLOBAL-CLOSURE-01_SourceNative_CutGenerator_M8LineSection_and_OriginalTauL_Theorem_2026-12-05.md\` — §§1–2, equations (1.1)–(1.2), Theorem 2.1.
2. \`CCE test/gravity/GBC-U2-M12-ADMITTED-STONE-SMEARING-CLASS-CLOSURE-BACKSUBSTITUTION-2026-12-07.md\` — §§0–2, equations (0.1)–(0.3), Theorem 5.1.
3. \`CCE test/gravity/GBC-U2-M12-M9-A12-BOCHNER-SMEARING-LIFT-AND-EXACT-TRACE-DISTINCTION-2026-12-07.md\` — §§1–3, Theorem 5.1; inserted-pairing/vector-spectral conclusion and its operator-trace scope lock.
4. \`CCE test/gravity/GBC-U2-M10-ORIGINAL-DOMAIN-BACKSUBSTITUTION-02_UGS_Product_Law_M9_Trace_Readout_2026-12-05.md\` — §§3–7; original finite-pairing product/trace multiplicativity.
5. \`CCE test/gravity/GBC-U2-M10_Disjoint_Union_Amplitude_Factorization_2026-11-29.md\` — §§4, 6, 11; trace-class/finite-pairing tensor theorem and final original-domain back-substitution.
6. \`CCE test/gravity/GBC-U2-M12_Lower_Bounded_Spectrum_Finite_Trace_and_Compatible_Contractions_2026-11-29.md\` — §3; existing bounded-insertion and Hilbert–Schmidt/trace-ideal inequalities, reused only on the domains where their trace-finiteness hypotheses are supplied.
7. \`CCE test/gravity/GBC-U2-M12-LQ5-FULL-PHYSICAL-HILBERT-LOWER-SPECTRUM-REUSE-COMPOSITION-AND-EXACT-STATUS-2026-12-10.md\` — Stage-I full physical-Hilbert lower bound and inherited M11/M12 form/cutoff inputs.

**Final Stage-II ruling:**
\[
\boxed{
\forall(F,G)\in\mathfrak D_{\rm admitted},\quad
\left|\zeta_L(\operatorname{cl}_\Sigma(F^\dagger G))\right|<\infty,
\qquad \mathrm{PASS\_GLOBAL}.
}
\]
