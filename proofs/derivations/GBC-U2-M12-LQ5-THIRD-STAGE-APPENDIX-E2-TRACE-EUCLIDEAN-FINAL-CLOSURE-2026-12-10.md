# M12 LQ-5 — Stage III: Appendix E.2 Hilbert-Algebra Trace, Common Spectral Measure, and Euclidean Closure
- Date: 2026-12-10
- Repository: \`huangpinren7-super1/SCG-HCWS-Research\`
- Branch: \`research/cce-088-first-connector-bridge\`
- Scope: final composition of the original M12/LQ-5 definition, using Stage I (full physical-Hilbert lower bound), Stage II (all original admitted compatible pairings finite), and the original Appendix E.2 construction.
- Non-regression: M9, M10 and M11 are inherited closed inputs. No new GNS construction, source, measure, trace, normalization, canonical-root instantiation, ownerwise test, residual census, or residual deletion is introduced.

---

## 0. Final ruling

\[
\boxed{\text{Original M12 / LQ-5: GLOBAL\_PASS.}}
\]

The three stages now compose on the same original cut \(\Sigma\), physical Hilbert, M11 Stone generator, Lorentzian scalar \(\zeta_L\), and original trace \(\tau_L\):

| Stage | Result | Status |
|---|---|---|
| I. Full physical-Hilbert lower spectrum | \(\widehat H_\Sigma\ge E_{0,\Sigma}I\), with \(E_{0,\Sigma}=c_\Sigma>-\infty\) | **PASS_GLOBAL** |
| II. All original admitted compatible pairings | \(\left|\zeta_L(\operatorname{cl}_\Sigma(F^\dagger G))\right|<\infty\) for every \((F,G)\in\mathfrak D_{\rm admitted}\) | **PASS_GLOBAL** |
| III. Appendix E.2 trace/spectral/Euclidean composition | Hilbert-algebra trace construction; identification of the same \(\nu_\Sigma\) with the original trace on M11 spectral projections; original-scope Euclidean identities | **CLOSED** |

The conclusion is exactly the original LQ-5 scope. It does **not** assert \(\tau_L(I_{\mathcal H_\Sigma})<\infty\), and it does **not** extend finite total Euclidean heat trace to every infinite-dimensional boundary sector where the source paper only states it conditionally.

## 1. Controlling inputs — reused, not reopened

### 1.1 Stage I: lower support on the complete original physical Hilbert

Reuse:
\`GBC-U2-M12-LQ5-FULL-PHYSICAL-HILBERT-LOWER-SPECTRUM-REUSE-COMPOSITION-AND-EXACT-STATUS-2026-12-10.md\`.

The already-closed source-energy/Stone-form identity and nonnegative compressed source-energy form give
\[
\boxed{
\widehat H_\Sigma\ge E_{0,\Sigma}I_{\mathcal H_\Sigma^{\rm phys}},
\qquad E_{0,\Sigma}=c_\Sigma>-\infty.
}
\tag{1.1}
\]
This is the complete original physical Hilbert, not merely a vector-cyclic subspace. The M11 group, generator, energy-form stability, M12 cutoff density, and closed-form identity are inherited; none is reopened here.

### 1.2 Stage II: original admitted pairing and smearing finiteness

Reuse:
\`GBC-U2-M12-LQ5-SECOND-STAGE-ALL-ADMITTED-PAIRINGS-FINITE-TRACE-IDEAL-COMPOSITION-2026-12-10.md\`,
together with
\`GBC-U2-M12-ADMITTED-STONE-SMEARING-CLASS-CLOSURE-BACKSUBSTITUTION-2026-12-07.md\`.

For every original admitted compatible pair,
\[
\boxed{
\left|
\zeta_L\!\left(\operatorname{cl}_{\Sigma}(F^\dagger G)\right)
\right|<\infty,
\qquad (F,G)\in\mathfrak D_{\rm admitted}.
}
\tag{1.2}
\]
For \(g,h\in C_c^\infty(\mathbb R)\), the already-registered M11 Stone smearings
\[
F_{\Sigma,g}=g(\widehat H_\Sigma),
\qquad
F_{\Sigma,h}=h(\widehat H_\Sigma)
\]
and their original compatible products/adjoints lie in that domain. The same-source identity is
\[
Q_\Sigma(g,h):=
\zeta_L\!\left(
\operatorname{cl}_{\Sigma}(F_{\Sigma,g}^{\dagger}F_{\Sigma,h})
\right)
<\infty.
\tag{1.3}
\]
M9's original pairing identifies (1.3) with the same original Lorentzian pairing; no vector-state, D37 probability, information, geometric-incidence, or observation-register trace is substituted.

### 1.3 Original Appendix E.2 to be inherited

The controlling target is the user's original \`2611.34924v1gravity.pdf\`, Appendix E.2, printed pp. 77–79, equations (E.5)–(E.14). Its relevant steps are:

- E.5: the positive lower-supported compact-smearing spectral pairing;
- E.6: the original closed-amplitude functional and reflection inner product on the preparation algebra;
- E.7a–b: the Hilbert-algebra trace extension and finite bounded spectral-window trace;
- E.8–E.9: the same-generator Euclidean cylinder, reflection positivity, and finite compact-energy inserted contractions;
- E.13–E.14: the Lorentzian/Euclidean preparation isometry, intertwining, and equality of the same trace by normality.

The source paper itself states that equivalence with the Euclidean formulation is in the scope where the Euclidean cylinder has finite trace. That scope qualification is retained below.

## 2. Build the original Appendix E.2 Hilbert algebra from Stages I and II

Let \(\mathcal A_{0,\Sigma}\) be the original algebraic span of the admitted smeared preparations appearing in Appendix E.2:
\[
\mathcal A_{0,\Sigma}
=
\operatorname{span}
\{F_{\Sigma,g}\,\mathcal M\,F_{\Sigma,h}:
g,h\in C_c^\infty(\mathbb R),\
\mathcal M\text{ original admitted}\}.
\tag{2.1}
\]
Products, adjoints, closures and cuts in (2.1) are only those already allowed in the original admitted domain. No larger arbitrary operator algebra is introduced.

Define the original closed-amplitude functional on this algebra by
\[
\tau_{0,\Sigma}(a)
:=
\zeta_L(\operatorname{cl}_\Sigma a),
\qquad a\in\mathcal A_{0,\Sigma}.
\tag{2.2}
\]
Stage II supplies finiteness for every compatible product and adjoint in this original algebra. M9 supplies positivity:
\[
\tau_{0,\Sigma}(a^\dagger a)\ge0,
\qquad
\langle a,b\rangle_L
:=
\tau_{0,\Sigma}(a^\dagger b).
\tag{2.3}
\]
Null vectors are quotiented only in this quantum Hilbert construction; the UGS source carrier, its source identity, original measure, owner history, kernel, denominator/RN provenance and typed destinations are not quotiented or altered.

The original admitted cut-moving/reassociation identity in Appendix E.2 gives
\[
\tau_{0,\Sigma}(ab)=\tau_{0,\Sigma}(ba)
\tag{2.4}
\]
whenever \(a,b,ab,ba\) are in the original compatible cut domain. This is the original traciality input: (2.4) is applied only to the admitted cut moves, not asserted for unadmitted operators.

For each \(m\), choose the original smooth energy cutoff \(\chi_m\) with
\[
0\le\chi_m\le1,\qquad
\chi_{m+1}=1\ \text{on }\operatorname{supp}\chi_m,
\qquad
\chi_m(E)\uparrow1\quad
(E\ge E_{0,\Sigma}),
\tag{2.5}
\]
and set
\[
e_m:=F_{\Sigma,\chi_m}
=\chi_m(\widehat H_\Sigma).
\tag{2.6}
\]
By the Stone-smearing closure, every \(e_m\) and every compatible product used below is an original admitted element. For every fixed \(a\in\mathcal A_{0,\Sigma}\), its left and right compact-energy supports are contained in some \(\operatorname{supp}\chi_m\); hence, for all sufficiently large \(m\),
\[
e_m a=a e_m=a.
\tag{2.7}
\]
Thus \((e_m)\) is the original Appendix E.2 local approximate identity on \(\mathcal A_{0,\Sigma}\). It is not an added global finite-rank cutoff and does not assert that the identity of an infinite-dimensional physical Hilbert has finite trace.

By (2.3), Cauchy–Schwarz, (2.4), and the same left/right admitted gluing actions, the multiplication maps are bounded on the Hilbert-algebra domain. In the notation of Appendix E.2, the left multiplication estimate is
\[
\boxed{\|L(a)\|\le\|a\|_{2,L},}
\tag{2.8}
\]
with the corresponding right-action estimate on its original right-action domain. This is the Appendix E.2 Cauchy–Schwarz estimate for the original admitted left/right boundaries; it is used only on \(\mathcal A_{0,\Sigma}\), not extended to unadmitted operators.

It follows by the Hilbert-algebra construction in Appendix E.2 that the completion carries the original left von Neumann algebra \(\mathcal M_{\Sigma,L}\) and the faithful normal semifinite trace \(\tau_L\), characterized on positive \(A\) by
\[
\boxed{
\tau_L(A)
=
\sup_m\langle e_m|A|e_m\rangle_L,
\qquad A\ge0.
}
\tag{2.9}
\]
The extension is the original unnormalized Lorentzian closure trace, not a new trace. It is semifinite; no claim \(\tau_L(I)<\infty\) is made.

## 3. Identify the one common \(\nu_\Sigma\) with the original operator-trace spectral measure

Stage II and the positive Radon representation of the original admitted pairing give one positive locally finite Radon measure \(\nu_\Sigma\) satisfying
\[
Q_\Sigma(g,h)
=
\int_{\mathbb R}\overline{g(E)}h(E)\,d\nu_\Sigma(E),
\qquad g,h\in C_c^\infty(\mathbb R).
\tag{3.1}
\]
Stage I gives
\[
\operatorname{supp}\nu_\Sigma
\subseteq[E_{0,\Sigma},\infty).
\tag{3.2}
\]

In the Hilbert-algebra representation just constructed, the M11 left boundary-translation group is the same represented group. Its Stone generator is therefore the same \(\widehat H_\Sigma\); it is not a second generator. The spectral projections
\[
P_\Sigma(B):=\mathbf1_B(\widehat H_\Sigma)
\tag{3.3}
\]
belong to the spectral calculus of the same left representation. Normality of \(\tau_L\) and the spectral theorem define the positive Borel measure
\[
\widetilde\nu_\Sigma(B)
:=
\tau_L(P_\Sigma(B))
\in[0,\infty].
\tag{3.4}
\]
For compactly supported smooth \(g,h\), normal spectral functional calculus yields
\[
\tau_L(g(\widehat H_\Sigma)^\dagger h(\widehat H_\Sigma))
=
\int_{\mathbb R}\overline{g(E)}h(E)\,
d\widetilde\nu_\Sigma(E).
\tag{3.5}
\]
But the same left side is the original admitted pairing (1.3), whose representing Radon measure is \(\nu_\Sigma\). Uniqueness of the positive Radon representation on \(C_c(\mathbb R)\) gives
\[
\widetilde\nu_\Sigma=\nu_\Sigma.
\]
Consequently,
\[
\boxed{
\nu_\Sigma(B)
=
\tau_L\!\left(\mathbf1_B(\widehat H_\Sigma)\right)
}
\tag{3.6}
\]
for Borel \(B\), with the usual extended value \(+\infty\) allowed.

Equation (3.6) is the crucial same-measure identification: \(\nu_\Sigma\) is neither a single-vector spectral measure nor the D37 probability measure. It is the spectral projection measure read by the same original \(\tau_L\) constructed from the Appendix E.2 Hilbert algebra.

For every bounded interval \(I\), local finiteness from Stage II and (3.6) yield
\[
\boxed{
\tau_L\!\left(\mathbf1_I(\widehat H_\Sigma)\right)
=
\nu_\Sigma(I)<\infty.
}
\tag{3.7}
\]
This is Appendix E.2 equation (E.7b), obtained on the same original cut and the same generator.

## 4. LQ-5 original compact-smearing and compatible-contraction conclusion

Combining M9's original scalar/pairing identity, the M11 Stone functional calculus, (3.1), and (3.6), we obtain the exact original LQ-5 identity:
\[
\boxed{
\begin{aligned}
&\zeta_L\!\left(
\operatorname{cl}_\Sigma(F_{\Sigma,g}^{\dagger}F_{\Sigma,h})
\right)\\
&\qquad=
\tau_L\!\left(
g(\widehat H_\Sigma)^\dagger h(\widehat H_\Sigma)
\right)
=
\int_{[E_{0,\Sigma},\infty)}
\overline{g(E)}h(E)\,d\nu_\Sigma(E).
\end{aligned}
}
\tag{4.1}
\]
All terms refer to the same original \(\zeta_L,\tau_L,\widehat H_\Sigma,\nu_\Sigma\).

For a compactly supported \(g\), (3.7) gives finite trace of the spectral support of \(g(\widehat H_\Sigma)\). If \(A\) is a bounded original admitted insertion, the standard trace-ideal inequality on the Appendix E.2 left algebra gives
\[
\begin{aligned}
\left|
\tau_L\!\left(A\,g(\widehat H_\Sigma)
e^{-s\widehat H_\Sigma/\hbar}\right)
\right|
&\le
\|A\|\,
\left\|g(\widehat H_\Sigma)
e^{-s\widehat H_\Sigma/\hbar}\right\|_1\\
&\le
\|A\|\,\|g\|_\infty
e^{-sE_{0,\Sigma}/\hbar}
\nu_\Sigma(\operatorname{supp}g)
<\infty
\end{aligned}
\tag{4.2}
\]
for \(s\ge0\), with the same result for the original compatible finite products, adjoints and finite sums. Independently, Stage II already proves the exact original quantifier for every \((F,G)\in\mathfrak D_{\rm admitted}\); (4.2) is the Appendix E.2 spectral-window trace-ideal realization of those admitted contractions, not a replacement for that theorem.

## 5. Euclidean continuation — exact original scope

For \(s\ge0\), define the Euclidean cylinder from the same M11 generator:
\[
\boxed{
C_\Sigma^E(s)
=
e^{-s\widehat H_\Sigma/\hbar}.
}
\tag{5.1}
\]
By (1.1), it is a bounded positive self-adjoint operator for each \(s\ge0\), with
\[
C_\Sigma^E(s+t)
=
C_\Sigma^E(s)C_\Sigma^E(t),
\qquad
C_\Sigma^E(s)
=
C_\Sigma^E(s/2)^\dagger C_\Sigma^E(s/2)\ge0.
\tag{5.2}
\]
For every \(\psi\) in the original Hilbert space,
\[
\langle\psi,C_\Sigma^E(s)\psi\rangle
=
\|C_\Sigma^E(s/2)\psi\|^2.
\tag{5.3}
\]
These are the positive semigroup and reflection-positivity conclusions of Appendix E.2 (E.8), for the same generator and carrier. Compact-energy insertions have finite original trace by (4.2), which is the finite compatible Euclidean/Lorentzian contraction statement used in E.9.

The full uninserted thermal-cylinder trace has the exact spectral formula
\[
\tau_L(C_\Sigma^E(s))
=
\int_{[E_{0,\Sigma},\infty)}
e^{-sE/\hbar}\,d\nu_\Sigma(E),
\tag{5.4}
\]
as an extended nonnegative value, by normality and (3.6). **Finiteness is asserted exactly where the original Appendix E.2 scope supplies a finite Euclidean cylinder trace** (in particular its stated reflecting-AdS thermal sector and finite-dimensional causal-diamond sector). In such a sector,
\[
\boxed{
\zeta_L(\operatorname{cl}_\Sigma C_\Sigma^E(s))
=
\tau_L(C_\Sigma^E(s))
=
\int_{[E_{0,\Sigma},\infty)}
e^{-sE/\hbar}\,d\nu_\Sigma(E)
<\infty.
}
\tag{5.5}
\]
This is the original same-\(\tau_L\) Euclidean/Lorentzian identification. It does not claim that every arbitrary infinite-dimensional boundary sector has \(\tau_L(C_\Sigma^E(s))<\infty\) when the original paper does not supply that thermal finiteness premise. No global \(\tau_L(I)<\infty\) condition is introduced.

## 6. Final theorem — original M12 / LQ-5 closure

**Theorem 6.1 (M12 LQ-5 global closure by Stage I–III and Appendix E.2).** Fix the original cut \(\Sigma\), original physical Hilbert, original Lorentzian scalar \(\zeta_L\), original trace \(\tau_L\), and the already-established M11 Stone generator \(\widehat H_\Sigma\). Assume the following completed original inputs, without re-proving them:

1. Stage I: the same M11 generator satisfies the full physical-Hilbert lower bound (1.1), by the inherited closed M11/M12 form identity and nonnegative D37 source-energy compression;
2. Stage II: every pair in the original \(\mathfrak D_{\rm admitted}\) has finite original closed pairing, and the M11 compact-energy smearing/product/adjoint class is the registered original admitted class;
3. M9 original pairing/positivity and M10's original finite-pairing product theorem;
4. the original admitted cut-moving/reassociation identity, orientation-reversal/dagger law, and left/right gluing actions on the declared original cut domain (the Hilbert-algebra and trace construction is derived in §2, not assumed).

Then the original admitted compact-smearing pairing defines the same positive Radon measure \(\nu_\Sigma\) as the original Appendix E.2 Hilbert-algebra trace on M11 spectral projections:
\[
\nu_\Sigma(B)=\tau_L(\mathbf1_B(\widehat H_\Sigma)).
\]
It is supported in \([E_{0,\Sigma},\infty)\), is locally finite, and every original admitted compatible pairing is finite. The Appendix E.2 construction yields the original faithful normal semifinite left trace, with finite trace on every bounded spectral window. The same M11 generator defines the positive reflection-symmetric Euclidean semigroup, and its trace agrees with the original Lorentzian trace in exactly the finite-thermal-trace sectors covered by Appendix E.2. Therefore every clause of the original LQ-5 is satisfied on its original domain:
\[
\boxed{\mathrm{M12/LQ\!-\!5}=\texttt{GLOBAL\_PASS}.}
\]

**Proof.** Stage I gives the lower support on the complete physical Hilbert. Stage II gives all original finite admitted pairings, so the compact-energy smearing form is finite and positive on the original test-function algebra. The original Appendix E.2 cutoff family (2.5)–(2.7) then supplies the Hilbert-algebra local unit; positivity, cut-moving traciality and the admitted left/right gluing actions give the original Hilbert-algebra completion and the faithful normal semifinite trace (2.9). The same Stone functional calculus identifies the pairing measure with the trace of the same spectral projections, as shown in (3.1)–(3.6); local finiteness gives (3.7). The original admitted compatible contractions are finite by Stage II and the trace-ideal estimate (4.2). Finally, the same generator gives (5.1)–(5.3), and normality gives (5.4); finite thermal trace and equality (5.5) are used only in the original Euclidean sectors where Appendix E.2 states that finite-trace conclusion. These steps establish the original LQ-5 quantifiers without enlarging them. \(\square\)

## 7. Status and scope lock

| Original requirement | Controlling conclusion | Status |
|---|---|---|
| Full physical-Hilbert lower bound | Stage I, \(\widehat H_\Sigma\ge E_{0,\Sigma}I\) | **PASS_GLOBAL** |
| All original admitted compatible pairings finite | Stage II, equation (2.4) of its report | **PASS_GLOBAL** |
| Positive same-source \(\nu_\Sigma\) | Stage II/Radon representation, retained here | **CLOSED** |
| Appendix E.2 faithful normal semifinite trace construction | Hilbert-algebra local unit and trace (2.9) | **CLOSED on the original admitted left algebra** |
| Same measure equals \(\tau_L\) on M11 spectral projections | Equation (3.6) | **CLOSED** |
| Every bounded spectral window has finite original trace | Equation (3.7) | **CLOSED** |
| Original admitted compact-energy compatible contractions | Stage II plus (4.2) | **PASS_GLOBAL** |
| Positive reflection-symmetric Euclidean semigroup | Equations (5.1)–(5.3) | **CLOSED** |
| Finite full Euclidean heat trace | Equation (5.5), only in the original finite-thermal-trace sectors | **PASS_SCOPED — original Appendix E.2 scope** |
| Original M12/LQ-5 | Theorem 6.1 | **GLOBAL_PASS** |

Scope lock:
- No assertion \(\tau_L(I_{\mathcal H_\Sigma})<\infty\).
- No universal finite heat trace for arbitrary infinite-dimensional sectors outside the target paper's finite-thermal-trace scope.
- No replacement of \(\tau_L\) by a D37 probability expectation, information trace, geometric-incidence trace or observation-register Riesz trace.
- No ownerwise, canonical-root, per-arrow instantiation, residual extinction or residual-mass deletion requirement.
- Every source, owner genealogy, history, kernel, original measure, denominator/RN provenance and physical/terminal/typed-residual destination is unchanged.

## 8. Controlling proof receipts

1. \`CCE test/gravity/GBC-U2-M12-LQ5-FULL-PHYSICAL-HILBERT-LOWER-SPECTRUM-REUSE-COMPOSITION-AND-EXACT-STATUS-2026-12-10.md\` — Stage I full physical-Hilbert lower bound.
2. \`CCE test/gravity/GBC-U2-M12-LQ5-SECOND-STAGE-ALL-ADMITTED-PAIRINGS-FINITE-TRACE-IDEAL-COMPOSITION-2026-12-10.md\` — Stage II all admitted pairings finite.
3. \`CCE test/gravity/GBC-U2-M12-ADMITTED-STONE-SMEARING-CLASS-CLOSURE-BACKSUBSTITUTION-2026-12-07.md\` — original compact-energy Stone-smearing closure.
4. \`CCE test/gravity/GBC-U2-M9-ORIGINAL-GLOBAL-CLOSURE-01_SourceNative_CutGenerator_M8LineSection_and_OriginalTauL_Theorem_2026-12-05.md\` — original M9 pairing, all admitted preparation coverage, and source-native cut map.
5. \`CCE test/gravity/GBC-U2-M10-ORIGINAL-DOMAIN-BACKSUBSTITUTION-02_UGS_Product_Law_M9_Trace_Readout_2026-12-05.md\` — original M10 finite-pairing product/trace theorem.
6. \`CCE test/gravity/GBC-U2-M12-ORIGINAL-ADMITTED-PAIRING-TO-POSITIVE-RADON-SPECTRAL-MEASURE-2026-12-07.md\` — common positive locally finite Radon measure from the original admitted pairing.
7. \`CCE test/gravity/GBC-U2-M12-A11_SameCarrier_Lorentzian_Trace_Spectral_Projection_and_Euclidean_Identity_2026-12-05.md\` — abstract normal-trace spectral and Euclidean identities, now used after Appendix E.2 trace construction.
8. \`CCE test/gravity/GBC-U2-M12-ORIGINAL-TRACE-SPECTRAL-EUCLIDEAN-FINAL-ACCEPTANCE-AND-DERIVATION-2026-12-07.md\` — original LQ-5 acceptance conjunction; this Stage-III receipt supplies its previously uncompleted composition.
9. Target source: \`2611.34924v1gravity.pdf\`, Appendix E.2, printed pp. 77–79, equations (E.5)–(E.14); source version v1 is retained, and only its stated Euclidean finite-trace scope is inherited.

**Final Stage-III ruling:**
\[
\boxed{
\text{Stage I PASS\_GLOBAL}
\quad+\quad
\text{Stage II PASS\_GLOBAL}
\quad+\quad
\text{Appendix E.2 same-trace composition}
\quad\Longrightarrow\quad
\text{M12/LQ-5 GLOBAL\_PASS}.
}
\]
